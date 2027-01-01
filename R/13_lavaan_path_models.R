# PM3 and SEM3 in lavaan, 760 fits: with student weights the base fits of both models (4 sets, 6 outcomes, 5 plausible values) and the 80 replicates of SEM3 for mathematics with 10 strata; without student weights the base fits of SEM3.
# Needs lavaan 0.7-4 or later (sampling weights in two-level models). Weights have mean 1 and are not rescaled, a stratum has weight 1, full-information maximum likelihood for missing OTL.
# Usage: Rscript R/13_lavaan_path_models.R [processes]. Output: results/lavaan_runs.csv
source("R/functions.R"); library(parallel); lib <- if (exists("r_library")) r_library; .libPaths(c(lib, .libPaths())); stopifnot(packageVersion("lavaan") >= "0.7.4")
np <- commandArgs(TRUE); np <- if (length(np)) as.integer(np[1]) else 4; S <- read_students(); d <- S$d
model <- list(sem3 = "level: 1\n otl ~ aw*ses\n Y ~ bw*otl + cw*ses\n level: 2\n otl ~ ab*ses\n Y ~ bb*otl + cb*ses", pm3 = "level: 1\n otlw ~ aw*sesw\n Y ~ bw*otlw + cw*sesw\n level: 2\n otlb ~ ab*sesb\n Y ~ bb*otlb + cb*sesb")
group_mean <- function(x, g, w) { ok <- !is.na(x); as.numeric((tapply(x[ok] * w[ok], g[ok], sum) / tapply(w[ok], g[ok], sum))[as.character(g)]) }
one <- function(j) { k <- kept_stratum(d, sets[[j$set]]); i <- which(!is.na(k) & !is.na(d$ses)); i <- i[order(k[i])]; g <- as.integer(factor(k[i])); w <- S$w[i, j$b + 1] * length(i) / sum(S$w[i, 1])
  x <- data.frame(STR = g, ses = d$ses[i], otl = d$otl[i], Y = S$y[i, paste0(j$outcome, j$pv)], W = w); x$sesb <- group_mean(x$ses, g, w); x$sesw <- x$ses - x$sesb; x$otlb <- group_mean(x$otl, g, w); x$otlw <- x$otl - x$otlb
  arg <- list(model[[j$model]], data = x, cluster = "STR", estimator = "MLR", missing = "ml", fixed_x = j$model == "pm3", se = "none", test = "none"); if (j$weights == "student") arg <- c(arg, list(sampling_weights = "W", sampling_weights_scaling = "none"))
  sec <- system.time(f <- suppressWarnings(do.call(lavaan::sem, arg)))[[3]]; p <- as.list(lavaan::coef(f)[c("aw", "bw", "cw", "ab", "bb", "cb")]); r2 <- lavaan::lavInspect(f, "r2"); r2 <- r2[[length(r2)]]
  data.frame(j, students = nrow(x), converged = lavaan::lavInspect(f, "converged"), logLik = as.numeric(lavaan::logLik(f)), seconds = round(sec, 1),
    with(p, data.frame(a_W = aw, b_W = bw, cp_W = cw, TOT_W = aw * bw + cw, IND_W = aw * bw, a_B = ab, b_B = bb, cp_B = cb, TOT_B = ab * bb + cb, IND_B = ab * bb, DIND = ab * bb - aw * bw)), R2.OTL_B = r2[[grep("^otl", names(r2))]], R2.Y_B = r2[["Y"]]) }
G <- function(...) expand.grid(..., stringsAsFactors = FALSE)
jobs <- rbind(G(weights = "student", set = names(sets)[1:4], model = c("sem3", "pm3"), outcome = names(outcomes), pv = 1:5, b = 0), G(weights = "none", set = names(sets)[1:4], model = "sem3", outcome = names(outcomes), pv = 1:5, b = 0), G(weights = "student", set = "J10", model = "sem3", outcome = "MAT", pv = 1:5, b = 1:80))
cl <- makeCluster(np); clusterExport(cl, c("lib", "S", "d", "sets", "outcomes", "model", "stratum", "kept_stratum", "group_mean")); invisible(clusterEvalQ(cl, .libPaths(c(lib, .libPaths()))))
A <- do.call(rbind, parLapplyLB(cl, split(jobs, seq_len(nrow(jobs))), one, chunk.size = 1)); stopCluster(cl); write.csv(A, "results/lavaan_runs.csv", row.names = FALSE)
cat("fits", nrow(A), " converged", sum(A$converged), "\n"); print(aggregate(seconds ~ model + weights + (b > 0), A, mean))
