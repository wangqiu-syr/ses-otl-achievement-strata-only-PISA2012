# Change of the slope c when the strata variables enter as main effects only: one-level slopes of achievement on SES, (1) pooled, (2) with the main effects of the strata variables, (3) with all stratum indicators.
# Least squares, students with SES and OTL, no schools, 80 replicate weights, Rubin's rules, with and without student weights. Without student weights, each replicate keeps only its factor of .5 or 1.5.
# Output: results/main_effects_slopes.csv
source("R/functions.R"); S <- read_students(); d <- S$d; cc <- !is.na(d$ses) & !is.na(d$otl); out <- list()
for (set in names(sets)[1:4]) for (wt in c("student", "none")) { k <- kept_stratum(d, sets[[set]]); i <- which(cc & !is.na(k)); W <- S$w[i, ]; if (wt == "none") W <- W / W[, 1]
  f <- factor(k[i]); D2 <- model.matrix(~ ., data.frame(lapply(d[i, sets[[set]]], factor))); D3 <- model.matrix(~ f); Y <- S$y[i, ]; x <- d$ses[i]
  slope <- function(D, w) { r <- lm.wfit(D, x, w)$residuals; colSums(w * r * Y) / sum(w * r * x) }
  Q <- sapply(1:81, function(r) { w <- W[, r]; a <- slope(D3[, 1, drop = FALSE], w); b <- slope(D2, w); c <- slope(D3, w); c(a, b, c, b - a, c - a, c - b) })
  lab <- c("pooled", "main effects", "all strata", "main effects - pooled", "all strata - pooled", "all strata - main effects")
  for (q in 1:6) for (o in names(outcomes)) { p <- (q - 1) * 30 + match(paste0(o, 1:5), pv_names); out[[length(out) + 1]] <- data.frame(weights = wt, set, outcome = o, quantity = lab[q], t(pool_rubin(Q[p, 1], brr_var(Q[p, ])))) } }
A <- do.call(rbind, out); write.csv(A, "results/main_effects_slopes.csv", row.names = FALSE)
g <- function(q) A[A$quantity == q, ]; s <- g("main effects - pooled"); s$share <- 100 * s$est / g("all strata - pooled")$est; z <- g("all strata - main effects")
cat("Share of the change of c reached with main effects, %\n"); print(aggregate(share ~ set + weights, s, function(v) round(range(v))))
cat("Main effects - pooled: intervals below zero, of 24\n"); print(tapply(s$hi < 0, s$weights, sum)); cat("All strata - main effects: intervals that exclude zero, of 24\n"); print(tapply(z$lo > 0 | z$hi < 0, z$weights, sum))
