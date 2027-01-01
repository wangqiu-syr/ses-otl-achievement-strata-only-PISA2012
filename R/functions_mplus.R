# Mplus input text and output reader for PM3 (observed stratum means) and SEM3 (latent stratum means). Sourced by scripts 05, 07, 09 and 10.
suppressMessages(library(data.table))
path_text <- function(sw, ow, sb, ob) paste0("MODEL:\n  %WITHIN%\n  ", ow, " ON ", sw, " (aw);\n  Y ON ", ow, " (bw);\n  Y ON ", sw, " (cw);\n  %BETWEEN%\n  ", ob, " ON ", sb, " (ab);\n  Y ON ", ob, " (bb);\n  Y ON ", sb, " (cb);\n")
constraint_text <- "MODEL CONSTRAINT:\n  NEW(ind_w ind_b tot_w tot_b pm_w pm_b dind dpm);\n  ind_w = aw * bw;\n  ind_b = ab * bb;\n  tot_w = aw * bw + cw;\n  tot_b = ab * bb + cb;\n  pm_w = aw * bw / (aw * bw + cw);\n  pm_b = ab * bb / (ab * bb + cb);\n  dind = ab * bb - aw * bw;\n  dpm = ab * bb / (ab * bb + cb) - aw * bw / (aw * bw + cw);\n"
# names: the NAMES statement; define: optional DEFINE block; output: OUTPUT options
input_text <- function(model, title, dat, names, define = "", output = "STANDARDIZED;") paste0("TITLE: ", title, ";\nDATA:\n  FILE = \"", dat, "\";\nVARIABLE:\n", names, "\n  MISSING ARE ALL (-999);\n",
  if (model == "pm3") "  USEVARIABLES = SESW OTLW SESB OTLB Y;\n  WITHIN = SESW OTLW;\n  BETWEEN = SESB OTLB;\n" else "  USEVARIABLES = SESR OTLR Y;\n",
  "  CLUSTER = STR;\n  WEIGHT = W1; BWEIGHT = W2;\n  WTSCALE = UNSCALED; BWTSCALE = UNSCALED;\n", define, "ANALYSIS:\n  TYPE = TWOLEVEL;\n  ESTIMATOR = MLR;\n",
  if (model == "pm3") path_text("SESW", "OTLW", "SESB", "OTLB") else path_text("SESR", "OTLR", "SESR", "OTLR"), constraint_text, "OUTPUT: ", output)
# weighted mean of x in each group, for every student
group_mean <- function(x, g, w) { ok <- !is.na(x); as.numeric((tapply(x[ok] * w[ok], g[ok], sum) / tapply(w[ok], g[ok], sum))[as.character(g)]) }

quantities <- c("a_W", "b_W", "cp_W", "TOT_W", "IND_W", "PM_W", "a_B", "b_B", "cp_B", "TOT_B", "IND_B", "PM_B", "DIND", "DPM")   # W = within, B = between strata
# One output file to one row: convergence, messages, estimates and MLR standard errors (.se)
read_output <- function(file) {
  t <- trimws(readLines(file, warn = FALSE)); at <- function(p) grep(p, t)[1]
  results <- at("^MODEL RESULTS"); end <- at("^THE MODEL ESTIMATION TERMINATED NORMALLY"); u <- at("^UNIVARIATE HIGHER-ORDER")
  msg <- if (is.na(end)) t[(u + 1):length(t)] else t[u:(end - 1)]; msg <- paste(msg[grepl("[A-Z]{3,} [A-Z]{2,}", msg) & !grepl("[0-9]{2,}\\.[0-9]{3}|VIF|UNIVARIATE|/", msg)], collapse = " ")
  last <- function(p) as.integer(sub(".*\\s", "", grep(p, t, value = TRUE)[1]))
  v <- list(normal = !is.na(end), ended = any(grepl("Ending Time", t)), more_parameters_than_clusters = grepl("MORE PARAMETERS THAN", msg), other_message = trimws(sub("THE STANDARD ERRORS OF THE MODEL.*NUMBER OF PARAMETERS\\.?", "", msg)),
            warning = paste(unique(grep("\\*\\*\\* (WARNING|ERROR)", t, value = TRUE)), collapse = " "), students = last("^Number of observations"), clusters = last("^Number of clusters"))
  if (is.na(results)) return(as.data.table(v))
  short <- c(SESW = "SES", SESB = "SES", SESR = "SES", OTLW = "OTL", OTLB = "OTL", OTLR = "OTL", Y = "Y"); level <- block <- ""
  read <- function(rows, pre) for (l in t[rows]) {
    if (l == "Within Level") level <<- "W" else if (l == "Between Level") level <<- "B" else if (grepl("^New/Additional", l)) { level <<- "N"; block <<- "" }
    else if (grepl("\\sON$", l)) block <<- paste0(short[[sub("\\s+ON$", "", l)]], ".")
    else if (l %in% c("Means", "Intercepts", "Variances", "Residual Variances")) block <<- c(Means = "mean.", Intercepts = "int.", Variances = "var.", "Residual Variances" = "res.")[[l]]
    else { p <- strsplit(l, "\\s+")[[1]]; if (length(p) == 5 && all(grepl("^-?[0-9]*\\.[0-9]+$", p[2:5]))) { k <- if (level == "N") p[1] else paste0(pre, block, short[[p[1]]], "_", level); v[[k]] <<- as.numeric(p[2]); v[[paste0(k, ".se")]] <<- as.numeric(p[3]) } } }
  read(results:at("^QUALITY OF NUMERICAL"), ""); block <- ""; r2 <- at("^R-SQUARE"); read(r2:min(length(t), r2 + 25), "R2."); v <- as.data.table(v)
  old <- c("OTL.SES_W", "Y.OTL_W", "Y.SES_W", "OTL.SES_B", "Y.OTL_B", "Y.SES_B"); new <- c("a_W", "b_W", "cp_W", "a_B", "b_B", "cp_B"); setnames(v, c(old, paste0(old, ".se")), c(new, paste0(new, ".se"))); v }
# All outputs of a queue (columns folder and name), in parallel
read_queue <- function(dir, q) { f <- file.path(dir, q$folder, paste0(q$name, ".out")); cl <- parallel::makeCluster(6); on.exit(parallel::stopCluster(cl)); parallel::clusterExport(cl, c("read_output")); parallel::clusterEvalQ(cl, library(data.table))
  R <- rbindlist(parallel::parLapply(cl, split(f, cut(seq_along(f), min(length(f), 60), labels = FALSE)), function(x) rbindlist(lapply(x, read_output), fill = TRUE)), fill = TRUE); cbind(q, R) }
