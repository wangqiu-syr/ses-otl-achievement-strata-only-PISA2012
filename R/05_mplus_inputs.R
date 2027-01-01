# Mplus inputs and data for PM3 (observed stratum means) and SEM3 (latent stratum means), strata as level 2: five sets, six outcomes, five plausible values, final weight and 80 replicate weights = 24,300 runs.
# All students with SES; full-information maximum likelihood for missing OTL; student weights with mean 1; level-2 weight 1. In PM3 the stratum means are recomputed with each replicate weight.
# Output: work_dir/mplus_main (outside the repository) and one example input per model in mplus/. Nothing is run here.
source("R/functions.R"); source("R/functions_mplus.R"); S <- read_students(); d <- S$d; out <- file.path(work_dir, "mplus_main"); dir.create(out, showWarnings = FALSE, recursive = TRUE)
columns <- c("STR", "SESR", "OTLR", "SESW", "SESB", "OTLW", "OTLB", "W1", "W2", pv_names)
names_text <- paste0("  NAMES ARE\n", paste(strwrap(paste0(paste(columns, collapse = " "), ";"), width = 70, prefix = "    "), collapse = "\n"))
write_set <- function(set) { dir.create(file.path(out, set), showWarnings = FALSE); k <- kept_stratum(d, sets[[set]]); i <- which(!is.na(k) & !is.na(d$ses)); g <- as.integer(factor(k[i])); ses <- d$ses[i]; otl <- d$otl[i]; W <- S$w[i, ] * length(i) / sum(S$w[i, 1])
  for (b in 0:80) { w <- W[, b + 1]; sb <- group_mean(ses, g, w); ob <- group_mean(otl, g, w)
    fwrite(round(data.table(g, ses, otl, ses - sb, sb, otl - ob, ob, w, 1, S$y[i, ]), 8), file.path(out, set, sprintf("d_b%02d.dat", b)), sep = " ", col.names = FALSE, na = "-999", scipen = 50) }
  q <- CJ(b = 0:80, model = c("pm3", "sem3"), outcome = names(outcomes), pv = 1:5, sorted = FALSE); q[, name := sprintf("%s_%s_%s_pv%d_b%02d", model, set, outcome, pv, b)]
  for (r in seq_len(nrow(q))) writeLines(input_text(q$model[r], q$name[r], sprintf("d_b%02d.dat", q$b[r]), names_text, paste0("DEFINE:\n  Y = ", q$outcome[r], q$pv[r], ";\n"), paste0(if (q$b[r] == 0) "TECH1 TECH3 ", "STANDARDIZED;")), file.path(out, set, paste0(q$name[r], ".inp")))
  data.table(folder = set, q) }
q <- rbindlist(lapply(names(sets), write_set)); q <- q[order(b > 0, match(folder, names(sets)), b)]; fwrite(q, file.path(out, "queue.csv")); cat("inputs:", nrow(q), "\n"); dir.create("mplus", showWarnings = FALSE)
for (m in c("pm3", "sem3")) file.copy(file.path(out, "J10", sprintf("%s_J10_MAT_pv1_b00.inp", m)), file.path("mplus", paste0(m, ".inp")), overwrite = TRUE)
