# Estimates of PM3 and SEM3 with intervals from the 80 replicate weights and Rubin's rules over five plausible values.
# Input: outputs in work_dir/mplus_main.  Output: results/mplus_runs.csv (one row per run), results/mplus_estimates.csv
source("R/functions.R"); source("R/functions_mplus.R"); dir <- file.path(work_dir, "mplus_main"); q <- fread(file.path(dir, "queue.csv")); R <- read_queue(dir, q); setnames(R, "folder", "set"); R[, usable := normal & ended & !is.na(DPM)]
Q <- c(quantities, "R2.OTL_B", "R2.Y_B"); R[, name := NULL]; fwrite(R[, c("set", "model", "outcome", "pv", "b", "usable", "more_parameters_than_clusters", "other_message", "students", "clusters", "res.OTL_B", "res.Y_B", Q), with = FALSE], "results/mplus_runs.csv")
long <- melt(R[usable == TRUE], id.vars = c("set", "model", "outcome", "pv", "b"), measure.vars = Q, variable.name = "quantity"); se <- melt(R[b == 0], id.vars = c("set", "model", "outcome", "pv"), measure.vars = paste0(Q, ".se"), variable.name = "quantity", value.name = "mlr"); se[, quantity := sub("\\.se$", "", quantity)]
V <- merge(long[b > 0], long[b == 0, .(set, model, outcome, pv, quantity, base = value)], by = c("set", "model", "outcome", "pv", "quantity"))[, .(base = base[1], u = sum((value - base)^2) / 20 * 80 / .N, replicates = .N), by = .(set, model, outcome, pv, quantity)]
V[, quantity := as.character(quantity)]; V <- merge(V, se, by = c("set", "model", "outcome", "pv", "quantity"))
P <- V[, c(as.list(pool_rubin(base, u)), list(se_mlr = sqrt(mean(mlr^2) + 1.2 * var(base)), replicates = min(replicates))), by = .(set, model, outcome, quantity)]
P <- P[order(match(set, names(sets)), model, match(outcome, names(outcomes)), match(quantity, Q))]; fwrite(P, "results/mplus_estimates.csv")
cat("runs", nrow(R), "usable", sum(R$usable), "\n"); print(dcast(P[quantity %in% c("IND_B", "cp_B", "TOT_B", "DIND", "PM_B", "DPM") & set != "J23", .(n = sum(lo > 0)), by = .(model, quantity)], quantity ~ model, value.var = "n"))
