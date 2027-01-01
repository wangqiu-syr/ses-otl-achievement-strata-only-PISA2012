# Mplus inputs for two further analyses. Nothing is run here.
# 1. SEM3 without student weights: four sets, six outcomes, five plausible values, base and 80 replicates = 9,720 runs. Weights are 1; in a replicate each student has only the factor (replicate weight / final weight).
# 2. Random-intercept models without and with the main effects of the variables that define the strata, for SES, OTL and 30 plausible values, with and without student weights = 512 runs.
#    Written twice: mplus_variance_strict has the strict convergence criteria and gives the published results; mplus_variance has the defaults of Mplus and is only used to compare the two settings.
# Output: work_dir/mplus_unweighted, work_dir/mplus_variance_strict, work_dir/mplus_variance (outside the repository), and the example input mplus/variance.inp
source("R/functions.R"); source("R/functions_mplus.R"); S <- read_students(); d <- S$d; main <- names(sets)[1:4]
write_data <- function(x, f) fwrite(round(x, 8), f, sep = " ", col.names = FALSE, na = "-999", scipen = 50)
names_text <- function(v) paste0("  NAMES ARE\n", paste(strwrap(paste0(paste(v, collapse = " "), ";"), width = 70, prefix = "    "), collapse = "\n"))

# 1. SEM3 without student weights
A <- file.path(work_dir, "mplus_unweighted"); nm <- names_text(c("STR", "SESR", "OTLR", "W1", "W2", pv_names))
q <- rbindlist(lapply(main, function(set) { dir.create(file.path(A, set), recursive = TRUE, showWarnings = FALSE); k <- kept_stratum(d, sets[[set]]); i <- which(!is.na(k) & !is.na(d$ses)); g <- as.integer(factor(k[i]))
  for (b in 0:80) write_data(data.table(g, d$ses[i], d$otl[i], S$w[i, b + 1] / S$w[i, 1], 1, S$y[i, ]), file.path(A, set, sprintf("d_b%02d.dat", b)))
  q <- CJ(b = 0:80, outcome = names(outcomes), pv = 1:5, sorted = FALSE); q[, name := sprintf("sem3u_%s_%s_pv%d_b%02d", set, outcome, pv, b)]
  for (r in seq_len(nrow(q))) writeLines(input_text("sem3", q$name[r], sprintf("d_b%02d.dat", q$b[r]), nm, paste0("DEFINE:\n  Y = ", q$outcome[r], q$pv[r], ";\n"), paste0(if (q$b[r] == 0) "TECH1 TECH3 ", "STANDARDIZED;")), file.path(A, set, paste0(q$name[r], ".inp")))
  data.table(folder = set, q) }))
q <- q[order(b > 0, match(folder, main), b)]; fwrite(q, file.path(A, "queue.csv")); cat("SEM3 without student weights:", nrow(q), "inputs\n")

# 2. Random-intercept models. Students and weight constant are those of 02_variance_between_strata.R for each variable
X <- cbind(SES = d$ses, OTL = d$otl, S$y); strict <- "  CONVERGENCE = 0.000000001;\n  MCONVERGENCE = 0.000000001;\n  MITERATIONS = 5000;\n"
variance_input <- function(n, v, columns, use, weighted, strict) paste0("TITLE: ", n, ";\nDATA:\n  FILE = \"", v, ".dat\";\nVARIABLE:\n", names_text(columns), "\n  MISSING ARE ALL (-999);\n  USEVARIABLES = V ", paste(use, collapse = " "), ";\n", if (length(use)) paste0("  BETWEEN = ", paste(use, collapse = " "), ";\n"),
  "  CLUSTER = STR;\n", if (weighted) "  WEIGHT = W1; BWEIGHT = W2;\n  WTSCALE = UNSCALED; BWTSCALE = UNSCALED;\n", "ANALYSIS:\n  TYPE = TWOLEVEL;\n  ESTIMATOR = MLR;\n", strict,
  "MODEL:\n  %WITHIN%\n  V (s2);\n  %BETWEEN%\n", if (length(use)) paste0("  V ON ", paste(use, collapse = " "), ";\n"), "  V (t2);\nMODEL CONSTRAINT:\n  NEW(vpc);\n  vpc = t2 / (t2 + s2);\nOUTPUT: TECH1;\nSAVEDATA:\n  RESULTS ARE ", n, ".res;")
for (folder in c("mplus_variance_strict", "mplus_variance")) { B <- file.path(work_dir, folder); q <- list()
  for (set in main) { dir.create(file.path(B, set), recursive = TRUE, showWarnings = FALSE); k <- kept_stratum(d, sets[[set]])
    for (v in colnames(X)) { i <- which(!is.na(k) & !is.na(X[, v])); g <- as.integer(factor(k[i]))
      D <- do.call(cbind, lapply(sets[[set]], function(z) { l <- sort(unique(d[i, z]))[-1]; m <- sapply(l, function(u) as.numeric(d[i, z] == u)); colnames(m) <- paste0(toupper(substr(z, 1, 3)), l); m }))
      write_data(data.table(g, X[i, v], S$w[i, 1] * length(i) / sum(S$w[i, 1]), 1, D), file.path(B, set, paste0(v, ".dat")))
      for (wt in c("w", "u")) for (mod in c("null", "main")) { n <- paste(mod, wt, set, v, sep = "_")
        writeLines(variance_input(n, v, c("STR", "V", "W1", "W2", colnames(D)), if (mod == "main") colnames(D), wt == "w", if (folder == "mplus_variance_strict") strict), file.path(B, set, paste0(n, ".inp")))
        q[[length(q) + 1]] <- data.table(folder = set, variable = v, weights = wt, model = mod, N = length(i), J = max(g), name = n) } } }
  q <- rbindlist(q); fwrite(q, file.path(B, "queue.csv")); cat(folder, nrow(q), "inputs\n") }
file.copy(file.path(work_dir, "mplus_variance_strict", "J10", "main_w_J10_MAT1.inp"), "mplus/variance.inp", overwrite = TRUE)
