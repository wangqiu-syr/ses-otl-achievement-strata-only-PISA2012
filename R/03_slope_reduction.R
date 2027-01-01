# Change of the paths a, b, c', ab, c and of PM = ab/c when stratum indicators are added, without and with school indicators in the model.
# Least squares, students with SES and OTL. Student weights (main) or none. Samples: own = students of the kept strata of each set; common = the students of the J21 set in all four sets.
# Intervals: 80 replicate weights for all results, Rubin's rules over five plausible values. Without student weights, each replicate keeps only its factor of .5 or 1.5.
# Output: results/slope_reduction.csv
source("R/functions.R"); library(parallel); S <- read_students(); d <- S$d; cc <- !is.na(d$ses) & !is.na(d$otl)
ginv0 <- function(M) { e <- eigen(M, symmetric = TRUE); k <- e$values > max(e$values) * 1e-9; e$vectors[, k, drop = FALSE] %*% (t(e$vectors[, k, drop = FALSE]) / e$values[k]) }
# P: sums of products of SES, OTL and the outcomes after the indicators are removed
paths <- function(P) { a <- P[1, 2] / P[1, 1]; yy <- P[1:2, -(1:2), drop = FALSE]; B <- solve(P[1:2, 1:2], yy); c <- yy[1, ] / P[1, 1]; rbind(a = a, b = B[2, ], cp = B[1, ], ab = a * B[2, ], c = c, PM = a * B[2, ] / c) }
slopes <- function(Z, w, school, iv, id) {
  R <- crossprod(Z * w, Z); m <- rowsum(Z * w, school); T0 <- R - tcrossprod(R[, 1]) / R[1, 1]; W0 <- R - crossprod(m / sqrt(m[, 1]))   # deviations from the overall and from the school means
  hold <- function(M) M[iv, iv] - M[iv, id] %*% ginv0(M[id, id]) %*% M[id, iv]
  Tw <- hold(T0); Wb <- hold(W0); pool <- paths(T0[iv, iv]); str <- paths(Tw); sch <- paths(W0[iv, iv]); both <- paths(Wb); Bt <- T0[iv, iv] - Tw; g <- function(v) rep(v, length.out = ncol(pool))
  e <- rbind(pool, str, sch, both, str - pool, both - sch, (str - pool) - (both - sch), 100 * (str - pool) / pool, 100 * (both - sch) / sch, g(Bt[1, 1] / T0[iv, iv][1, 1]), g(Bt[1, 2] / Bt[1, 1]), Bt[1, -(1:2)] / Bt[1, 1])
  rownames(e) <- c(paste(rep(c("pooled", "strata", "schools", "both", "change without schools", "change with schools", "difference of changes", "percent change without schools", "percent change with schools"), each = 6), rownames(pool)),
                   "eta2 SES", "between strata a", "between strata c"); e }
one <- function(job) { set <- job$set; k <- kept_stratum(d, sets[[set]]); if (job$sample == "common") k <- ifelse(is.na(kept_stratum(d, sets$J21)), NA, stratum(d, sets[[set]]))
  i <- which(cc & !is.na(k)); f <- factor(k[i]); Z <- cbind(1, d$ses[i], d$otl[i], S$y[i, ], sapply(levels(f)[-1], function(l) as.numeric(f == l))); W <- S$w[i, ]; if (job$weights == "none") W <- W / W[, 1]; W <- sweep(W, 2, colMeans(W), "/")
  Q <- vapply(1:81, function(r) slopes(Z, W[, r], d$school[i], 2:33, 34:ncol(Z)), matrix(0, 57, 30)); nm <- rownames(slopes(Z, W[, 1], d$school[i], 2:33, 34:ncol(Z)))
  # identities: change of a slope = -eta2 (slope between - slope within); c = c' + ab
  e <- Q[, , 1]; rownames(e) <- nm; err <- max(abs(e["change without schools a", ] + e["eta2 SES", ] * (e["between strata a", ] - e["strata a", ])), abs(e["change without schools c", ] + e["eta2 SES", ] * (e["between strata c", ] - e["strata c", ])), abs(e["both c", ] - e["both cp", ] - e["both ab", ])); stopifnot(err < 1e-10)
  out <- do.call(rbind, lapply(seq_along(nm), function(q) { no_y <- grepl(" a$|^eta2", nm[q])   # a and eta2 do not involve achievement
    do.call(rbind, lapply(if (no_y) "all" else names(outcomes), function(o) { p <- if (no_y) 1 else match(paste0(o, 1:5), pv_names); data.frame(outcome = o, quantity = nm[q], t(pool_rubin(Q[q, p, 1], brr_var(matrix(Q[q, p, ], length(p)))))) })) }))
  data.frame(weights = job$weights, sample = job$sample, set = set, J = nlevels(f), N = length(i), out, row.names = NULL) }
jobs <- expand.grid(set = names(sets)[1:4], sample = c("own", "common"), weights = c("student", "none"), stringsAsFactors = FALSE)
cl <- makeCluster(min(6, detectCores() - 1)); clusterExport(cl, c("S", "d", "cc", "sets", "outcomes", "pv_names", "stratum", "kept_stratum", "ginv0", "paths", "slopes", "brr_var", "pool_rubin")); res <- do.call(rbind, parLapplyLB(cl, split(jobs, seq_len(nrow(jobs))), one)); stopCluster(cl)
write.csv(res, "results/slope_reduction.csv", row.names = FALSE)
x <- res[grepl("^change", res$quantity), ]; x$n <- x$hi < 0; print(xtabs(n ~ quantity + paste(weights, sample), x))
