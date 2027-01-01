# Shared settings and helpers. Sourced by every script; run scripts from the repository root.
config <- Sys.getenv("STRATA_CONFIG", "config.R"); if (file.exists(config)) source(config)   # local paths, see config.example.R

outcomes <- c(MAT = "Mathematics", REA = "Reading", SCI = "Science", CRE = "Digital reading",
              CMA = "Computer-based mathematics", CPR = "Problem solving")
pv_names <- unlist(lapply(names(outcomes), paste0, 1:5))

# Sets of strata. J10, J16im, J16lang and J21 are the main sets; J23 (six race/ethnicity groups) is a check.
sets <- list(J10 = c("gender", "race5"), J16im = c("gender", "race5", "immigrant"), J16lang = c("gender", "race5", "language"),
             J21 = c("gender", "race5", "immigrant", "language"), J23 = c("gender", "race6", "immigrant", "language"))

# Student file written by 01_prepare_data.R (outside the repository). d: variables; y: plausible values / 10; w: final weight and 80 replicate weights
read_students <- function() readRDS(file.path(data_dir, "students.rds"))

# Stratum of each student; NA if a defining variable is missing
stratum <- function(d, v) ifelse(complete.cases(d[, v]), do.call(paste, c(d[v], sep = "_")), NA)
# Cell rule: strata with at least 10 students who have OTL and SES
kept_stratum <- function(d, v, min_n = 10) {
  k <- stratum(d, v); n <- table(k[!is.na(d$otl) & !is.na(d$ses)])
  ifelse(k %in% names(n)[n >= min_n], k, NA)
}

# Sampling variance from 80 Fay replicates (k = .5). q: matrix, first column = final weight, other columns = replicates
brr_var <- function(q) rowSums((q[, -1, drop = FALSE] - q[, 1])^2) / 20

# Rubin's rules: estimates and sampling variances of M plausible values. One value (no plausible values): normal limits
pool_rubin <- function(est, u) {
  M <- length(est)
  if (M == 1) return(c(est = est, se = sqrt(u), lo = est - qnorm(.975) * sqrt(u), hi = est + qnorm(.975) * sqrt(u)))
  U <- mean(u); B <- var(est); V <- U + (1 + 1 / M) * B
  nu <- if (B > 0) max(3, (M - 1) * (1 + U / ((1 + 1 / M) * B))^2) else Inf
  k <- qt(.975, nu) * sqrt(V)
  c(est = mean(est), se = sqrt(V), lo = mean(est) - k, hi = mean(est) + k)
}

# Random-intercept model from weighted sums per stratum: n = sum of weights, sy = sum of y, syy = total sum of y^2, X = predictors of the strata. Returns tau2 and sigma2 (REML or ML)
fit <- function(n, sy, syy, X, reml) {
  N <- sum(n); p <- ncol(X)
  dev <- function(lt, all = FALSE) {
    th <- if (is.finite(lt)) exp(lt) else 0; q <- 1 / (1 + th * n)
    A <- crossprod(X * (n * q), X); r <- crossprod(X, sy * q); b <- solve(A, r); rss <- syy - sum(th * q * sy^2) - sum(b * r); m <- if (reml) N - p else N
    if (all) return(c(tau2 = th * rss / m, sigma2 = rss / m))
    m * log(rss / m) - sum(log(q)) + if (reml) as.numeric(determinant(A)$modulus) else 0
  }
  g <- seq(-14, 2, by = 1); k <- which.min(vapply(g, dev, 0)); o <- optimize(dev, c(g[max(1, k - 1)], g[min(length(g), k + 1)]), tol = 1e-7)
  dev(if (dev(-Inf) <= o$objective + 1e-9) -Inf else o$minimum, TRUE)
}
# Main effects of the variables that define the strata, from the stratum names
main_effects <- function(st) { L <- do.call(rbind, strsplit(st, "_")); X <- matrix(1, length(st), 1)
  for (j in seq_len(ncol(L))) for (k in sort(unique(L[, j]))[-1]) X <- cbind(X, as.numeric(L[, j] == k)); X }
