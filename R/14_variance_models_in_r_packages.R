# The 512 random-intercept models of script 12 in two R packages: MAIHDA (WeMix with student weights, lme4 with ML without) and lavaan (two-level model, ML) = 1,024 fits.
# Data: the files written by script 12, so students, weights and main effects are the same in all programs. Needs lavaan 0.7-4 or later.
# Usage: Rscript R/14_variance_models_in_r_packages.R [processes]. Output: results/variance_r_packages.csv
source("R/functions.R"); library(parallel); lib <- if (exists("r_library")) r_library; .libPaths(c(lib, .libPaths())); stopifnot(packageVersion("lavaan") >= "0.7.4", requireNamespace("MAIHDA"))
np <- commandArgs(TRUE); np <- if (length(np)) as.integer(np[1]) else 4; dir <- file.path(work_dir, "mplus_variance_strict"); q <- read.csv(file.path(dir, "queue.csv")); names(q)[names(q) == "folder"] <- "set"
one <- function(j) { t <- readLines(file.path(dir, j$set, paste0(j$name, ".inp"))); cn <- strsplit(trimws(sub(";", "", paste(t[(grep("NAMES ARE", t) + 1):(grep("MISSING ARE", t) - 1)], collapse = " "))), "\\s+")[[1]]
  x <- read.table(file.path(dir, j$set, paste0(j$variable, ".dat")), col.names = cn); D <- setdiff(cn, c("STR", "V", "W1", "W2")); main <- j$model == "main"; w <- j$weights == "w"
  run <- function() if (j$program == "lavaan") { m <- paste0("level: 1\n V ~~ s2*V\n level: 2\n ", if (main) paste0("V ~ ", paste(D, collapse = " + "), "\n "), "V ~~ t2*V")
      f <- do.call(lavaan::sem, c(list(m, data = x, cluster = "STR", estimator = "ML", fixed_x = TRUE, se = "none", test = "none"), if (w) list(sampling_weights = "W1", sampling_weights_scaling = "none"))); c(lavaan::coef(f)[c("t2", "s2")], lavaan::lavInspect(f, "converged")) }
    else { x$stratum <- factor(x$STR); m <- as.formula(paste("V ~", if (main) paste(D, collapse = " + ") else "1", "+ (1 | stratum)"))
      if (w) c(MAIHDA::fit_maihda(m, data = x, engine = "wemix", sampling_weights = "W1")$model$varDF$vcov[1:2], 1) else c(as.data.frame(lme4::VarCorr(MAIHDA::fit_maihda(m, data = x, engine = "lme4", REML = FALSE)$model))$vcov[1:2], 1) }
  sec <- system.time(r <- tryCatch(suppressWarnings(suppressMessages(run())), error = function(e) c(NA, NA, 0)))[[3]]
  data.frame(j[c("program", "set", "variable", "weights", "model")], N = nrow(x), J = length(unique(x$STR)), tau2 = r[[1]], sigma2 = r[[2]], converged = r[[3]] == 1, seconds = round(sec, 1)) }
jobs <- rbind(cbind(program = "lavaan", q[order(q$model), ]), cbind(program = "MAIHDA", q))
cl <- makeCluster(np); clusterExport(cl, c("lib", "dir")); invisible(clusterEvalQ(cl, .libPaths(c(lib, .libPaths()))))
A <- do.call(rbind, parLapplyLB(cl, split(jobs, seq_len(nrow(jobs))), one, chunk.size = 1)); stopCluster(cl); write.csv(A, "results/variance_r_packages.csv", row.names = FALSE)
cat("fits", nrow(A), "\n"); print(xtabs(~ program + model + converged, A))   # lavaan does not converge when the variance between strata is zero
