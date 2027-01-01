# Variance between strata (VPC) and the part of it that is additive (PCV) for SES, OTL and six outcomes.
# Random-intercept models of students in strata, student weights. Model 1: intercept. Model 2: main effects of the variables that define the strata.
# VPC = tau2 / (tau2 + sigma2) in Model 1. PCV = 1 - tau2 of Model 2 / tau2 of Model 1. REML and ML from weighted sums per stratum.
# Intervals: 80 replicate weights, strata fixed, Rubin's rules. Without student weights, each replicate keeps only its factor (replicate weight / final weight). Output: results/variance_between_strata.csv
source("R/functions.R"); library(parallel); S <- read_students(); d <- S$d; V <- cbind(SES = d$ses, OTL = d$otl, S$y)
defs <- c(sets, list(all39 = sets$J21, all45 = sets$J23))   # the last two: all strata, without the cell rule
key <- c(lapply(sets, kept_stratum, d = d), lapply(sets[c("J21", "J23")], stratum, d = d)); names(key) <- names(defs)

run <- function(set) do.call(rbind, lapply(colnames(V), function(v) {
  i <- which(!is.na(key[[set]]) & !is.na(V[, v])); f <- factor(key[[set]][i]); y <- V[i, v] - mean(V[i, v]); X2 <- main_effects(levels(f)); X1 <- X2[, 1, drop = FALSE]
  W <- cbind(S$w[i, ], S$w[i, ] / S$w[i, 1]); W <- sweep(W, 2, colSums(W) / length(i), "/"); n <- rowsum(W, f); sy <- rowsum(W * y, f); syy <- colSums(W * y^2)   # columns 82 to 162: no student weights
  do.call(rbind, lapply(c("REML", "ML"), function(method) {
    e <- sapply(1:162, function(r) { a <- fit(n[, r], sy[, r], syy[r], X1, method == "REML"); b <- fit(n[, r], sy[, r], syy[r], X2, method == "REML")
      c(VPC1 = a[[1]] / sum(a), VPC2 = b[[1]] / sum(b), PCV = 1 - b[[1]] / a[[1]], tau2_1 = a[[1]], tau2_2 = b[[1]], sigma2_1 = a[[2]]) })
    data.frame(set, J = nlevels(f), v, method, quantity = rownames(e), N = length(i), smallest = min(table(f)), est = e[, 1], u = brr_var(e[, 1:81]), unweighted = e[, 82], u0 = brr_var(e[, 82:162]), row.names = NULL) })) }))
cl <- makeCluster(min(7, detectCores() - 1)); clusterExport(cl, c("key", "V", "S", "fit", "main_effects", "brr_var")); A <- do.call(rbind, parLapplyLB(cl, names(defs), run)); stopCluster(cl)
A$variable <- ifelse(A$v %in% c("SES", "OTL"), A$v, substr(A$v, 1, 3))
res <- do.call(rbind, lapply(split(A, list(A$set, A$variable, A$method, A$quantity), drop = TRUE), function(x)
  data.frame(x[1, c("set", "J", "variable", "method", "quantity", "N", "smallest")], t(pool_rubin(x$est, x$u)), setNames(as.list(pool_rubin(x$unweighted, x$u0)), c("unweighted", "unweighted_se", "unweighted_lo", "unweighted_hi")), row.names = NULL)))
res <- res[order(match(res$set, names(defs)), match(res$variable, c("SES", "OTL", names(outcomes))), res$method != "REML", res$quantity), ]
write.csv(res, "results/variance_between_strata.csv", row.names = FALSE); cat("rows", nrow(res), "\n")
