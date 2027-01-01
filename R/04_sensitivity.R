# Sensitivity of two results, students with OTL, 80 replicate weights, five plausible values. Part 1 with and without student weights, part 2 with student weights.
# Without student weights, each replicate keeps only its factor (replicate weight / final weight).
# Part 1: indirect effect between strata and its difference from the effect within, by least squares on stratum means.
#         Strata count equally or by size; all strata, or without the strata of one race/ethnicity group. This is regression and not the two-level model of 05 to 07.
# Part 2: change of the total slope c when strata are added, corrected for an assumed reliability of SES within strata.
# Output: results/sensitivity_strata.csv, results/sensitivity_ses_reliability.csv
source("R/functions.R"); library(parallel); S <- read_students(); d <- S$d; cc <- !is.na(d$ses) & !is.na(d$otl)
groups <- c("none", "White", "Black", "Hispanic", "Asian", "Multiracial or other"); lambda <- c(1, .90, .85, .80, .75, .70)
indirect <- function(P) { B <- solve(P[1:2, 1:2], P[1:2, -(1:2)]); P[1, 2] / P[1, 1] * B[2, ] }
one <- function(job) { w0 <- if (job$weights == "none") S$w / S$w[, 1] else S$w; k <- kept_stratum(d, sets[[job$set]]); i <- which(cc & !is.na(k) & d$race5 != job$drop); f <- factor(k[i]); V <- cbind(d$ses[i], d$otl[i], S$y[i, ]); G <- model.matrix(~ f - 1)
  est <- function(w) { nj <- colSums(G * w); M <- crossprod(G, V * w) / nj; W <- crossprod((V - M[as.integer(f), ]) * sqrt(w)); T0 <- crossprod(sweep(V, 2, colSums(V * w) / sum(w)) * sqrt(w))
    iw <- indirect(W); eq <- indirect(crossprod(sweep(M, 2, colMeans(M)))); sz <- indirect(T0 - W)
    # error variance of SES from the reliability within strata; constants for weighted sums of squares
    dW <- sum(nj - colSums(G * w^2) / nj); dT <- sum(w) - sum(w^2) / sum(w); cy <- function(P) P[1, -(1:2)]
    rel <- sapply(lambda, function(l) cy(W) / (W[1, 1] * l) - cy(T0) / (T0[1, 1] - (1 - l) * W[1, 1] * dT / dW)); c(iw, eq, sz, eq - iw, sz - iw, rel) }
  Q <- sapply(1:81, function(r) est(w0[i, r] / mean(w0[i, r]))); lab <- c("IND within", "IND between, strata equal", "IND between, strata by size", "delta-IND, strata equal", "delta-IND, strata by size", paste("change of c, reliability", format(lambda, nsmall = 2)))
  do.call(rbind, lapply(seq_along(lab), function(b) do.call(rbind, lapply(seq_along(outcomes), function(o) { q <- Q[(b - 1) * 30 + (o - 1) * 5 + 1:5, ]
    data.frame(weights = job$weights, set = job$set, without = groups[job$drop + 1], strata = nlevels(f), students = length(i), outcome = names(outcomes)[o], quantity = lab[b], t(pool_rubin(q[, 1], brr_var(q)))) })))) }
jobs <- expand.grid(drop = 0:5, set = names(sets)[1:4], weights = c("student", "none"), stringsAsFactors = FALSE)
cl <- makeCluster(min(6, detectCores() - 1)); clusterExport(cl, c("S", "d", "cc", "sets", "outcomes", "groups", "lambda", "stratum", "kept_stratum", "indirect", "brr_var", "pool_rubin")); A <- do.call(rbind, parLapplyLB(cl, split(jobs, seq_len(nrow(jobs))), one)); stopCluster(cl); rownames(A) <- NULL
s <- grepl("^change", A$quantity); A1 <- A[!s, ]; A2 <- A[s & A$without == "none" & A$weights == "student", ]; A2$reliability <- as.numeric(sub(".* ", "", A2$quantity)); A2$quantity <- "change of c"
write.csv(A1, "results/sensitivity_strata.csv", row.names = FALSE); write.csv(A2[, c("set", "strata", "students", "outcome", "quantity", "reliability", "est", "se", "lo", "hi")], "results/sensitivity_ses_reliability.csv", row.names = FALSE)
cat("Intervals above zero, of 24\n"); print(xtabs((lo > 0) ~ factor(without, groups) + quantity + weights, A1)); cat("Change of c: intervals below zero, of 6\n"); print(xtabs((hi < 0) ~ reliability + set, A2))
