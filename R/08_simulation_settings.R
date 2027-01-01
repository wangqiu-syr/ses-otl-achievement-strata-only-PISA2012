# Settings of the simulation. Parts: counts (needs the student file), calibration, truth, shares. Usage: 08_simulation_settings.R <part>; without a part, all run in this order.
# counts:      school sizes (the 160 largest of 162 schools) and shares of the strata -> simulation_school_sizes.csv, simulation_stratum_shares.csv
# calibration: variances of SES between schools and strata and the sorting that give the shares of the real file -> simulation_calibration.csv
#              J = 21 is searched here. J = 10 has the values of an earlier search by the same procedure; a new search ends close to them (.182, .081, .595).
# truth:       true values, mean over 20 populations of 48,000 schools -> simulation_truth.csv
# shares:      variance between strata in 60 generated data sets -> simulation_variance_shares.csv
source("R/functions.R"); source("R/functions_simulation.R"); library(parallel); part <- commandArgs(TRUE); if (!length(part)) part <- c("counts", "calibration", "truth", "shares")
if ("counts" %in% part) { d <- read_students()$d; n <- sort(as.numeric(table(d$school)), decreasing = TRUE)[1:n_schools]; write.csv(data.frame(n = n), "results/simulation_school_sizes.csv", row.names = FALSE)
  s <- do.call(rbind, lapply(J_values, function(J) { t <- sort(table(kept_stratum(d, sets[[paste0("J", J)]])[!is.na(d$ses)]), decreasing = TRUE); data.frame(J = J, stratum = seq_along(t), share = as.numeric(t) / sum(t)) })); write.csv(s, "results/simulation_stratum_shares.csv", row.names = FALSE) }
if ("calibration" %in% part) { target <- list("10" = c(.264, .165, .71), "21" = c(.264, .199, .669)); cl <- makeCluster(2)
  x <- parLapply(cl, J_values, function(J, target) { source("R/functions_simulation.R"); fx <- fixed_strata(J); n <- school_sizes(); g <- target[[as.character(J)]]
    m <- function(p, R, seed) { set.seed(seed); rowMeans(sapply(seq_len(R), function(i) { d <- generate(J, p, fx, n); ses_shares(d$SES, d$SCH, d$STR) })) }
    v <- if (J == 10) c(.1773, .0866, .5782) else round(exp(optim(log(c(.1571, .0789, .5651)), function(p) sum(((m(exp(p), 15, 11) - g) / c(.01, .01, .02))^2), control = list(maxit = 90, reltol = 1e-6))$par), 4)
    r <- m(v, 150, 321)
    data.frame(J = J, v_ses_school = v[1], v_ses_stratum = v[2], sorting = v[3], target_schools = g[1], reached_schools = r[1], target_strata = g[2], reached_strata = r[2], target_overlap = g[3], reached_overlap = r[3]) }, target); stopCluster(cl)
  x <- do.call(rbind, x); write.csv(x, "results/simulation_calibration.csv", row.names = FALSE); print(x, digits = 3) }
if ("truth" %in% part) { cl <- makeCluster(4); x <- do.call(rbind, lapply(J_values, function(J) { V <- do.call(cbind, parLapplyLB(cl, 1:20, function(s, J) { source("R/functions_simulation.R"); fx <- fixed_strata(J); set.seed(s); true_values(generate(J, calibration(J), fx, rep(school_sizes(), 300))) }, J)); data.frame(J = J, quantity = rownames(V), truth = rowMeans(V), mc_se = apply(V, 1, sd) / sqrt(20)) })); stopCluster(cl)
  write.csv(x, "results/simulation_truth.csv", row.names = FALSE); print(x, digits = 4, row.names = FALSE) }
if ("shares" %in% part) { cl <- makeCluster(2); x <- do.call(rbind, parLapply(cl, J_values, function(J) { source("R/functions_simulation.R"); fx <- fixed_strata(J); p <- calibration(J); vpc <- function(y, g) { v <- as.data.frame(lme4::VarCorr(suppressMessages(lme4::lmer(y ~ 1 + (1 | g)))))$vcov; v[1] / sum(v) }
    M <- sapply(1:60, function(i) { set.seed(21900000 + J * 10000 + i); d <- draw_sample(J, p, fx, school_sizes()); o <- tabulate(d$STR[!is.na(d$OTL)], J); c(ses_shares(d$SES, d$SCH, d$STR), VPC_SES = vpc(d$SES, d$STR), VPC_OTL = vpc(d$OTL, d$STR), VPC_Y = vpc(d$Y, d$STR), smallest_stratum = min(tabulate(d$STR, J)), smallest_with_otl = min(o)) })
    data.frame(J = J, quantity = rownames(M), mean = rowMeans(M), min = apply(M, 1, min), max = apply(M, 1, max)) })); stopCluster(cl); write.csv(x, "results/simulation_variance_shares.csv", row.names = FALSE); print(x, digits = 3, row.names = FALSE) }
