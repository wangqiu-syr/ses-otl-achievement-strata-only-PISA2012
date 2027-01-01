# Data-generating model of the simulation: students in schools and in fixed strata, SES, OTL and achievement. No student data are needed.
# Reads results/simulation_school_sizes.csv and results/simulation_stratum_shares.csv (counts written by 08_simulation_settings.R).
source("R/functions_mplus.R")
# Paths and variances. Student, school and stratum values: cross-classified model of the same data, mathematics.
# v_y_str (achievement between strata not explained by SES and OTL): 7.1, from the fits of PM3 and SEM3 for mathematics (7.0 to 7.3).
par <- list(a = .155, b = 3.491, cp = 1.766, ses_otl_sch = .245, otl_y_sch = 6.488, ses_y_sch = 1.687, ses_otl_str = .273, otl_y_str = 5.508, ses_y_str = 2.933,
            v_ses = .70, v_otl = .835, v_y = 42.913, v_otl_sch = .049, v_y_sch = 2.591, v_otl_str = .069, v_y_str = 7.1, mean_y = 48.251, mean_otl = .075)
J_values <- c(10, 21); n_replicates <- 80; n_schools <- 160; seed_of <- function(J, r) 21000000 + J * 10000 + r
school_sizes <- function() read.csv("results/simulation_school_sizes.csv")$n
calibration <- function(J) { x <- read.csv("results/simulation_calibration.csv"); as.numeric(x[x$J == J, c("v_ses_school", "v_ses_stratum", "sorting")]) }

# Fixed strata: SES component z, residuals of the stratum means of OTL and achievement (orthogonal, with the exact variances), shares.
# This function sets the seed: call it before the seed of a data set is set.
fixed_strata <- function(J) { set.seed(20261209 + J); z <- as.numeric(scale(rnorm(J)))
  eo <- resid(lm(rnorm(J) ~ z)); eo <- eo / sqrt(sum(eo^2) / J) * sqrt(par$v_otl_str); ey <- resid(lm(rnorm(J) ~ z + eo)); ey <- ey / sqrt(sum(ey^2) / J) * sqrt(par$v_y_str)
  s <- read.csv("results/simulation_stratum_shares.csv"); list(z = z, eo = eo, ey = ey, share = s$share[s$J == J]) }
# One population or sample. cal: variances of SES between schools and strata, and the sorting of strata over schools; n: school sizes
generate <- function(J, cal, fx, n) { K <- length(n); w <- rnorm(K, 0, sqrt(cal[1])); t <- sqrt(cal[2]) * fx$z
  P <- exp(cal[3] * outer(w / sqrt(cal[1]), fx$z)) * rep(fx$share, each = K); P <- P / rowSums(P); cnt <- t(sapply(seq_len(K), function(k) rmultinom(1, n[k], P[k, ])[, 1]))
  sch <- rep(seq_len(K), n); str <- unlist(lapply(seq_len(K), function(k) rep(seq_len(J), cnt[k, ]))); N <- length(sch)
  x <- w[sch] + t[str] + rnorm(N, 0, sqrt(par$v_ses)); gm <- mean(x); xk <- tapply(x, sch, mean) - gm; x <- x - gm
  uo <- par$ses_otl_sch * xk + rnorm(K, 0, sqrt(par$v_otl_sch)); uy <- par$mean_y + par$otl_y_sch * uo + par$ses_y_sch * xk + rnorm(K, 0, sqrt(par$v_y_sch))
  so <- par$ses_otl_str * t + fx$eo; sy <- par$otl_y_str * so + par$ses_y_str * t + fx$ey
  m <- par$a * x + rnorm(N, 0, sqrt(par$v_otl)); y <- par$b * m + par$cp * x + rnorm(N, 0, sqrt(par$v_y))
  data.frame(STR = str, SCH = sch, SES = x, OTL = par$mean_otl + uo[sch] + so[str] + m, Y = uy[sch] + sy[str] + y) }
# One data set: sampling weights, 80 pairs of schools for the replicate weights, 35% of OTL missing completely at random.
# The school weights are drawn before the students; a change of this order changes all data sets.
draw_sample <- function(J, cal, fx, n) { K <- length(n); sw <- exp(rnorm(K, 0, .30)); d <- generate(J, cal, fx, n); w <- sw[d$SCH] * exp(rnorm(nrow(d), 0, .15)); d$w1 <- w * nrow(d) / sum(w)
  p <- sample(K); zone <- integer(K); zone[p] <- rep(1:80, each = 2); first <- logical(K); first[p[seq(1, K, by = 2)]] <- TRUE; d$zone <- zone[d$SCH]; d$first <- first[d$SCH]
  d$OTL[runif(nrow(d)) < .35] <- NA; d }
# Hadamard matrix of order 80 (Paley); replicate weight = weight times .5 or 1.5
hadamard80 <- local({ q <- 79; sq <- (1:39)^2 %% q; chi <- function(a) { a <- a %% q; ifelse(a == 0, 0, ifelse(a %in% sq, 1, -1)) }; Q <- outer(0:78, 0:78, function(i, j) chi(j - i)); diag(80) + rbind(c(0, rep(1, q)), cbind(-1, Q)) })
replicate_factor <- function(d, r) ifelse((hadamard80[r, d$zone] == 1) == d$first, 1.5, .5)
# Adjusted shares of the variance of SES explained by schools, by strata and by both
ses_shares <- function(y, sch, str) { N <- length(y); X1 <- model.matrix(~ factor(sch))[, -1]; X2 <- model.matrix(~ factor(str))[, -1]; r2 <- function(X) { r <- lm.fit(cbind(1, X), y)$residuals; 1 - sum(r^2) / sum((y - mean(y))^2) * (N - 1) / (N - ncol(X) - 1) }
  s <- r2(X1); t <- r2(X2); c(schools = s, strata = t, overlap = (s + t - r2(cbind(X1, X2))) / t) }
derive <- function(aw, bw, cw, ab, bb, cb) { iw <- aw * bw; ib <- ab * bb; tw <- iw + cw; tb <- ib + cb; setNames(c(aw, bw, cw, tw, iw, iw / tw, ab, bb, cb, tb, ib, ib / tb, ib - iw, ib / tb - iw / tw), quantities) }
# True values: between = least squares on the J stratum means, each stratum once; within = least squares on deviations from the stratum means
true_values <- function(d) { m <- as.data.table(d)[, .(x = mean(SES), m = mean(OTL), y = mean(Y)), keyby = STR]; i <- match(d$STR, m$STR)
  s <- function(x, m, y) { q <- sum(x^2) * sum(m^2) - sum(x * m)^2; c(sum(x * m) / sum(x^2), (sum(x^2) * sum(m * y) - sum(x * m) * sum(x * y)) / q, (sum(m^2) * sum(x * y) - sum(x * m) * sum(m * y)) / q) }; ce <- function(v) v - mean(v)
  w <- s(d$SES - m$x[i], d$OTL - m$m[i], d$Y - m$y[i]); b <- s(ce(m$x), ce(m$m), ce(m$y)); derive(w[1], w[2], w[3], b[1], b[2], b[3]) }
