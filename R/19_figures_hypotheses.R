# Two figures of the hypotheses from the saved results. No student data are needed. Width 6.5 in., text at least 8 pt, 400 dpi.
# figure4_evidence.png: Figure 4 of the report, the estimates behind the levels of support. figure_hypotheses_readme.png: figure of the README, what each hypothesis compares.
# The script stops if a file or a value is missing or if two saved values do not agree. Output: results/figures/*.png, or the folder given as argument
need <- paste0("results/", c("strata_sizes", "simulation_stratum_shares", "variance_between_strata", "mplus_estimates_widened", "slope_reduction"), ".csv")
if (!all(file.exists(need))) stop("missing file: ", paste(need[!file.exists(need)], collapse = ", "))
D <- setNames(lapply(need, read.csv), c("size", "share", "variance", "paths", "slopes"))
one <- function(d, ...) { k <- list(...); for (n in names(k)) d <- d[d[[n]] == k[[n]], ]; if (nrow(d) != 1) stop("not exactly one row for: ", paste(unlist(k), collapse = ", ")); d }
variance <- function(s, v, q) one(D$variance, set = s, variable = v, method = "REML", quantity = q)
path <- function(q, s = "J10", o = "MAT") one(D$paths, set = s, model = "sem3", outcome = o, quantity = q)
slope <- function(q, o = "MAT") one(D$slopes, weights = "student", sample = "own", set = "J10", outcome = o, quantity = q)
num <- function(x, d = 2, lead = TRUE) { s <- sprintf(paste0("%.", d, "f"), x); s <- sub("^-(0\\.?0*)$", "\\1", s); if (!lead) s <- sub("^(-?)0\\.", "\\1.", s); sub("^-", "\u2212", s) }
int <- function(r, d = 2, lead = TRUE, wide = FALSE) { l <- if (wide) r$lo_widened else r$lo; h <- if (wide) r$hi_widened else r$hi; if (is.na(l) || is.na(h)) stop("interval missing"); paste0("[", num(l, d, lead), ", ", num(h, d, lead), "]") }
ci <- function(r, ...) paste(num(r$est, ...), int(r, ...)); sets <- c("J10", "J16im", "J16lang", "J21"); outcomes <- c(MAT = "Mathematics", REA = "Reading", SCI = "Science", CRE = "Digital reading", CMA = "Computer-based math.", CPR = "Problem solving")
ink <- "#222222"; rule <- "#8c8c8c"; small <- .92

# Values that both figures use, with checks
e <- sapply(c("a_W", "b_W", "IND_W", "a_B", "b_B", "IND_B", "DIND", "PM_W", "PM_B", "cp_W", "cp_B", "TOT_W", "TOT_B"), function(q) path(q)$est)
stopifnot(num(e["a_B"] * e["b_B"]) == num(e["IND_B"]), num(e["a_W"] * e["b_W"]) == num(e["IND_W"]), abs(e["IND_B"] - e["IND_W"] - e["DIND"]) < .005, abs(e["IND_W"] + e["cp_W"] - e["TOT_W"]) < .005, abs(e["IND_B"] + e["cp_B"] - e["TOT_B"]) < .005)
s <- list(w = slope("strata c")$est, B = slope("between strata c")$est, p = slope("pooled c")$est, eta = slope("eta2 SES", "all")$est); stopifnot(abs((1 - s$eta) * s$w + s$eta * s$B - s$p) < 1e-8)   # Equation 7
G <- sapply(sets, function(k) sapply(names(outcomes), function(o) { r <- path("DIND", k, o); stopifnot(r$est > 0, !is.na(r$lo_widened)); (r$lo > 0) + (r$lo_widened > 0) })); stopifnot(all(G %in% 0:2))   # 0 = includes zero, 1 = above zero as computed, 2 = also after widening
below <- function(q) { d <- D$slopes; d <- d[d$weights == "student" & d$sample == "own" & d$set %in% sets & d$quantity == q, ]; stopifnot(nrow(d) == if (grepl(" a$", q)) 4 else 24); paste(sum(d$hi < 0), "of", nrow(d)) }

open_png <- function(name, h) { ragg::agg_png(file.path(out, name), width = 6.5, height = h, units = "in", res = 400, pointsize = 9, background = "white") }
set_par <- function() par(family = "Arial", cex = 1, mgp = c(1.8, .45, 0), tcl = -.25, col.axis = ink, col.lab = ink, fg = ink)
frame_ <- function(x, y, mar) { par(mar = mar); plot(NA, xlim = x, ylim = y, axes = FALSE, xlab = "", ylab = "", xaxs = "i", yaxs = "i") }
at0 <- function(x = .012) grconvertX(grconvertX(0, "nfc", "inches") + 3.25 * x, "inches", "user"); head_ <- function(t) mtext(t, 3, .45, at = at0(), adj = 0, font = 2, col = ink); foot <- function(t, line) mtext(t, 1, line, at = at0(.02), adj = 0, cex = small, col = ink)
xl <- function(t, line = 1.5) mtext(t, 1, line, cex = small, col = ink); tx <- function(x, y, t, adj = .5, ...) text(x, y, t, adj = c(adj, .4), cex = small, col = ink, ...)
out <- commandArgs(TRUE); if (!length(out)) out <- "results/figures"

# ---------------------------------------------------------------- 1. README: teal = between strata, terracotta = within strata, dark = comparison
B <- "#0f7c86"; B2 <- "#a6d3d6"; W <- "#c4622d"; W2 <- "#f0cdb9"
open_png("figure_hypotheses_readme.png", 9.2); layout(rbind(c(1, 1), c(2, 3), c(4, 5), c(6, 7)), heights = c(1.75, 2.45, 2.4, 2.5)); set_par()

frame_(c(-.17, 1.23), c(0, 3.5), c(.2, .5, 1.5, .5)); head_("A. One sample in 10, 16, or 21 strata (RQ4)"); n10 <- one(D$size, set = "J10")$students
for (i in 1:2) { J <- c(10, 21)[i]; y <- c(1.78, .1)[i]; z <- one(D$size, set = paste0("J", J)); w <- D$share$share[D$share$J == J]; stopifnot(length(w) == J, abs(sum(w) - 1) < 1e-6, round(min(w) * z$students) == z$smallest); x <- c(0, cumsum(w)) * z$students / n10
  rect(x[-(J + 1)], y, x[-1], y + .52, col = B2, border = "white", lwd = 1.3); text(-.015, y + .26, paste(J, "strata"), adj = 1, font = 2, col = ink); tx(1.015, y + .26, paste0(format(z$students, big.mark = ","), " students,\nsmallest: ", z$smallest), adj = 0) 
  tx(0, y + .74, c("Gender and race/ethnicity", "Gender, race/ethnicity, immigrant status, and home language")[i], adj = 0) }
text(-.015, 1.3, "16 strata", adj = 1, font = 2, col = ink); tx(0, 1.3, "Two sets: immigrant status added, or home language added (no bar shown)", adj = 0); tx(1.015, 1.3, paste("smallest:", one(D$size, set = "J16im")$smallest, "or", one(D$size, set = "J16lang")$smallest), adj = 0)
points(c(0, .3, .59), rep(3.18, 3), pch = 15, cex = 1.5, col = c(B, W, ink)); tx(c(.02, .32, .61), 3.18, c("Between strata", "Within strata", "Comparison of levels or models"), adj = 0)

frame_(c(0, .56), c(.45, 5.5), c(4, 4.3, 2.8, .5)); head_("B. Variance between strata and its additive\npart (H1a, H1b)"); axis(1, c(0, .1, .2, .3), c("0", ".1", ".2", ".3")); mtext(expression("Share of variance (" * italic(VPC) * ")"), 1, 1.5, at = .15, cex = small, col = ink)
k <- data.frame(s = c("J10", "J21", "J10", "J21"), v = c("MAT", "MAT", "SES", "SES"), y = c(4, 3.25, 1.7, .95)); tx(.335, 5.15, "Additive share", adj = 0, font = 2)
for (i in 1:4) { V <- variance(k$s[i], k$v[i], "VPC1"); P <- variance(k$s[i], k$v[i], "PCV"); y <- k$y[i]; a <- V$est * min(P$est, 1); rect(a, y - .25, V$est, y + .25, col = B2, border = NA); rect(0, y - .25, a, y + .25, col = B, border = NA); segments(V$lo, y, V$hi, y, lwd = 1.3, col = ink); text(.006, y, num(V$est, 2, FALSE), col = "white", adj = 0, cex = small, font = 2); tx(.335, y, ci(P, 2, FALSE), adj = 0) }
mtext(paste(sub("J", "", k$s), "strata"), 2, .4, at = k$y, las = 1, cex = small, col = ink); tx(0, c(4.55, 2.25), c("Mathematics", "SES"), adj = 0)
foot("Dark = additive part, pale = remaining part.", 2.75)

frame_(c(0, .56), c(0, 9.4), c(4, 3.1, 2.8, .5)); head_(expression(bold("C. Indirect effect = ") * bolditalic(a) %*% bolditalic(b) * bold(" (H2a, H2b)"))); axis(1, c(0, .2, .4), c("0", ".2", ".4")); axis(2, c(0, 3, 6, 9), las = 1); xl(expression("Slope of OTL on SES, " * italic(a))); mtext(expression("Mathematics on OTL, " * italic(b)), 2, 1.5, cex = small)
rect(0, 0, e["a_B"], e["b_B"], col = B2, border = B, lwd = 1.5); rect(0, 0, e["a_W"], e["b_W"], col = W2, border = W, lwd = 1.5)
tx(.258, c(7.6, 6.7, 5.7), c("Between strata, 10 strata", paste(num(e["a_B"], 3), "\u00d7", num(e["b_B"], 3), "=", num(e["IND_B"])), int(path("IND_B"))), font = 1); tx(.109, c(2.85, 2, 1.1), c("Within strata", paste(num(e["a_W"], 3), "\u00d7", num(e["b_W"], 3)), paste("=", num(e["IND_W"]), int(path("IND_W")))))
foot(paste("Difference between the areas:", ci(path("DIND"))), 2.75)

frame_(c(0, 9), c(.45, 2.9), c(4, 4.3, 1.7, .5)); head_("D. Proportion mediated (H2c)"); axis(1, c(0, 2, 4, 6, 8)); xl("Slope of mathematics on SES (10 PISA points)")
for (i in 1:2) { l <- c("B", "W")[i]; y <- c(2.15, .95)[i]; I <- e[paste0("IND_", l)]; C <- e[paste0("TOT_", l)]; rect(I, y - .25, C, y + .25, col = c(B2, W2)[i], border = NA); rect(0, y - .25, I, y + .25, col = c(B, W)[i], border = NA); tx(0, y + .45, paste0(num(I), " / ", num(C), " = ", num(path(paste0("PM_", l))$est, 2, FALSE), " of the total slope"), adj = 0); stopifnot(abs(I / C - e[paste0("PM_", l)]) < .005) }
text(e["IND_B"] / 2, 2.15, "through OTL", col = "white", cex = small); tx((e["IND_B"] + e["TOT_B"]) / 2, 2.15, "direct"); tx((e["IND_W"] + e["TOT_W"]) / 2, .95, "direct"); mtext(c("Between\nstrata", "Within\nstrata"), 2, .4, at = c(2.15, .95) - .1, las = 1, cex = small, col = ink)
foot(paste0("Difference: ", ci(path("DPM"), 2, FALSE), ". Dark = through OTL (10 strata)."), 2.75)

frame_(c(-1.45, 1.45), c(-7.4, 9), c(4, 3.1, 1.7, .5)); head_("E. Pooled slope as a weighted mean (H3a)"); box(bty = "l"); axis(1, -1:1, c("\u22121", "0", "1")); xl("SES"); mtext("Mathematics (10 PISA points)", 2, .6, cex = small)
m <- c(-.7, -.25, .2, .65); for (g in m) { t <- seq(0, 2 * pi, length.out = 100); u <- .52 * cos(t); polygon(g + u, g * s$B + u * s$w + 1.15 * sin(t), col = "#faebe3", border = NA) }
segments(-1.02, -1.02 * s$B, 1.02, 1.02 * s$B, col = B, lwd = 2.4); segments(-1.3, -1.3 * s$p, 1.3, 1.3 * s$p, lwd = 2, lty = 2, col = ink); for (g in m) { segments(g - .47, g * s$B - .47 * s$w, g + .47, g * s$B + .47 * s$w, col = W, lwd = 2); points(g, g * s$B, pch = 16, col = B, cex = 1.2) }
legend("topleft", c(paste("Across strata:", num(s$B)), paste("Pooled students:", num(s$p)), paste("Within strata:", num(s$w))), col = c(B, ink, W), lty = c(1, 2, 1), lwd = 2, bty = "n", cex = small, text.col = ink, seg.len = 1.8, inset = c(0, -.03)); text(1.42, -6.6, "Four example strata, positions schematic", adj = 1, cex = small, font = 3, col = ink)
foot(paste(num(1 - s$eta, 3, FALSE), "\u00d7", num(s$w), "+", num(s$eta, 3, FALSE), "\u00d7", num(s$B), "=", num(s$p), " (10 strata, no schools)"), 2.75)

frame_(c(0, 165), c(.4, 4.8), c(4, 7.3, 2.8, .5)); head_("F. Slopes that remain when strata are added,\nwithout schools (H3a, H3b)"); axis(1, c(0, 50, 100), c("0", "50%", "100%")); mtext("Percent of the pooled slope", 1, 1.5, at = 50, cex = small, col = ink); tx(138, 4.62, "Slope", font = 2)
lab <- expression("Total, " * italic(c), "Direct, " * italic(c) * minute, "SES to OTL, " * italic(a), "Indirect, " * italic(ab))
for (i in 1:4) { p <- c("c", "cp", "a", "ab")[i]; o <- if (p == "a") "all" else "MAT"; r <- slope(paste("change without schools", p), o); b <- slope(paste("pooled", p), o)$est; w <- slope(paste("strata", p), o)$est; stopifnot(b > 0, w > 0, abs(w - b - r$est) < 1e-8); y <- c(3.9, 3, 1.8, .9)[i]   # the interval is that of the change, in percent of the pooled slope
  rect(0, y - .27, 100 * w / b, y + .27, col = "#d9d9d9", border = NA); segments(100 + 100 * r$lo / b, y, 100 + 100 * r$hi / b, y, lwd = 2.2, col = ink); points(100 * w / b, y, pch = 16, cex = 1.3, col = ink); tx(5, y, paste0(num(100 * w / b, 0), "%"), adj = 0); tx(138, y, paste(num(b), "\u2192", num(w))); mtext(lab[i], 2, .3, at = y, las = 1, cex = small, col = ink) }
segments(100, .4, 100, 4.45, col = ink, lty = 2); mtext(c("H3a", "H3b"), 2, 6.9, at = c(4.55, 2.35), las = 1, font = 2, cex = small, adj = 0, col = ink); foot("Mathematics, 10 strata. Dashed line: slope without strata.", 2.75)

frame_(c(-2, 11.3), c(.4, 4.8), c(4, 5, 2.8, .5)); head_("G. Results in the four sets (H4)"); axis(1, c(-2, 0, 2, 4, 6), c("\u22122", "0", "2", "4", "6")); mtext("Difference in the indirect effect", 1, 1.5, at = 2.5, cex = small); segments(0, .4, 0, 4.4, col = rule); y <- c(3.75, 2.75, 1.75, .8)
for (i in 1:4) { r <- path("DIND", sets[i]); segments(r$lo_widened, y[i], r$hi_widened, y[i], lwd = .9, col = ink); segments(r$lo, y[i], r$hi, y[i], lwd = 2.6, col = ink); points(r$est, y[i], pch = 16, cex = 1.3, col = ink); tx(9.3, y[i], paste(sum(G[, i] == 2), "of 6")) }
axis(2, y, c("10 strata", "16, immigrant\nstatus", "16, home\nlanguage", "21 strata"), las = 1, tick = FALSE, line = -.5, cex.axis = small); tx(2.5, 4.55, "Mathematics"); tx(9.3, 4.55, "Above zero"); foot("Thin lines and counts of outcomes: widened intervals.", 2.75)
invisible(dev.off())

# ---------------------------------------------------------------- 2. Report: green = between strata, gray = within strata, as in Figures 1 to 3, with lighter tints; dark = comparison
B <- "#2a7a5b"; B2 <- "#c3dccb"; W <- "#444444"; W2 <- "#dcdad4"
open_png("figure4_evidence.png", 6.8); layout(rbind(c(1, 1, 2, 3), c(4, 4, 5, 5), c(6, 6, 7, 7)), heights = c(2.2, 2.2, 2.4)); set_par()

frame_(c(0, .56), c(.45, 7.5), c(3, 4.6, 2.8, .4)); head_("A. Variance between strata and its additive\npart (H1a, H1b)"); axis(1, c(0, .1, .2, .3), c("0", ".1", ".2", ".3")); mtext(expression("Share of variance (" * italic(VPC) * ")"), 1, 1.5, at = .15, cex = small)
rect(c(0, .12), 7, c(.018, .138), 7.35, col = c(B, B2), border = NA); tx(c(.024, .144), 7.15, c("additive", "remaining"), adj = 0); tx(.325, 7.15, "Additive share", adj = 0, font = 2)
k <- data.frame(s = rep(c("J10", "J21"), 3), v = rep(c("SES", "OTL", "MAT"), each = 2), y = c(6.1, 5.3, 4, 3.2, 1.9, 1.1))
for (i in 1:6) { V <- variance(k$s[i], k$v[i], "VPC1"); P <- variance(k$s[i], k$v[i], "PCV"); y <- k$y[i]; a <- V$est * min(P$est, 1); rect(a, y - .3, V$est, y + .3, col = B2, border = NA); rect(0, y - .3, a, y + .3, col = B, border = NA); segments(V$lo, y, V$hi, y, lwd = 1.3, col = ink); tx(.325, y, ci(P, 2, FALSE), adj = 0) }
mtext(sub("J", "", k$s), 2, .4, at = k$y, las = 1, cex = small, col = ink); mtext(c("SES", "OTL", "Math."), 2, 1.9, at = c(5.7, 3.6, 1.5), las = 1, cex = small, col = ink); segments(0, .7, 0, 6.5)

for (j in 1:2) { q <- c("a", "b")[j]; b <- path(paste0(q, "_B")); w <- path(paste0(q, "_W")); u <- c(.85, 13)[j]; frame_(c(-1.35, 1.35), c(-u, u), c(4.2, if (j == 1) 2.9 else 2.6, 2.8, .3)); box(bty = "l"); axis(1, -1:1, c("\u22121", "0", "1"), cex.axis = small); at <- list(c(-.5, 0, .5), c(-10, 0, 10))[[j]]; axis(2, at, sub("-", "\u2212", sub("0\\.", ".", at)), las = 1, cex.axis = small); xl(c("SES", "OTL")[j], 1.35); mtext(c("OTL", "Mathematics")[j], 2, 1.7, cex = small)
  if (j == 1) { head_("B. Single paths, 10 strata (RQ2)"); legend("topleft", c("between", "within"), col = c(B, W), lwd = 2, bty = "n", cex = small, text.col = ink, seg.len = 1, inset = c(-.02, -.03)) }; segments(-1.2, -1.2 * b$est, 1.2, 1.2 * b$est, col = B, lwd = 2.2); for (g in c(-.8, -.27, .27, .8)) { segments(g - .42, g * b$est - .42 * w$est, g + .42, g * b$est + .42 * w$est, col = W, lwd = 1.8); points(g, g * b$est, pch = 16, col = B, cex = 1.1) }
  f <- if (j == 1) expression(italic(a)[B], italic(a)[W]) else expression(italic(b)[B], italic(b)[W]); for (i in 1:2) { mtext(f[i], 1, c(2.35, 3.25)[i], at = at0(.05), adj = 0, cex = small, col = ink); mtext(ci(list(b, w)[[i]]), 1, c(2.35, 3.25)[i], at = at0(.13), adj = 0, cex = small, col = ink) } }

frame_(c(0, 20.5), c(-.2, 9), c(3, 4.1, 1.7, .4)); head_("C. Indirect effect (H2a, H2b, H2c)"); axis(1, c(0, 2, 4, 6, 8)); mtext("10 PISA points", 1, 1.5, at = 4, cex = small)
rect(c(0, 3.9), 8.35, c(.6, 4.5), 8.75, col = c(B, B2), border = NA); tx(c(.8, 4.7), 8.55, expression(italic(IND), italic(c) * minute), adj = 0); tx(9, 8.55, expression(bolditalic(IND)), adj = 0); tx(18.2, 8.55, expression(bolditalic(PM)), adj = 0)
for (i in 1:2) { k <- c("J10", "J21")[i]; y0 <- c(7.5, 3.25)[i]; text(0, y0, c("10 strata", "21 strata, widened intervals")[i], adj = 0, font = 2, cex = small, col = ink)
  for (l in c("W", "B")) { y <- y0 - if (l == "W") .9 else 1.75; I <- path(paste0("IND_", l), k); C <- path(paste0("TOT_", l), k)$est; stopifnot(abs(I$est + path(paste0("cp_", l), k)$est - C) < .005); rect(I$est, y - .32, C, y + .32, col = if (l == "W") W2 else B2, border = NA); rect(0, y - .32, I$est, y + .32, col = if (l == "W") W else B, border = NA); tx(9, y, paste(num(I$est), int(I, wide = TRUE)), adj = 0); tx(18.2, y, num(path(paste0("PM_", l), k)$est, 2, FALSE), adj = 0); mtext(if (l == "W") "Within" else "Between", 2, .3, at = y, las = 1, cex = small, col = ink) }
  d <- path("DIND", k); m <- path("DPM", k); mtext(bquote(Delta * italic(IND) * " " * .(paste(num(d$est), int(d, wide = TRUE))) * ",  " * Delta * italic(PM) * " " * .(paste(num(m$est, 2, FALSE), int(m, 2, FALSE, wide = TRUE)))), 2, at = y0 - 2.65, las = 1, line = 3.9, adj = 0, cex = small, col = ink) }

frame_(c(-.03, 1.05), c(2.3, 6.7), c(3, 3, 1.7, .4)); head_("D. Pooled slope as a weighted mean (H3a)"); box(bty = "l"); axis(1, c(0, .5, 1), c("0", ".5", "1")); axis(2, 3:6, las = 1); xl(expression("Share of SES variation between strata, " * eta^2), 1.6); mtext("Slope of mathematics on SES", 2, 1.5, cex = small)
segments(0, s$w, 1, s$B, lwd = 1.6, col = ink); segments(0, s$w, s$eta, s$w, lty = 3, col = rule); arrows(s$eta, s$p - .07, s$eta, s$w + .02, length = .05, lwd = 1.3, col = ink); segments(s$eta, 2.3, s$eta, s$w - .1, lty = 3, col = rule); points(c(0, 1), c(s$w, s$B), pch = 16, cex = 1.5, col = c(W, B), xpd = NA); points(s$eta, s$p, pch = 16, cex = 1.5, col = ink)
tx(.94, s$B + .1, bquote("Across strata, " * italic(c)[S] == .(num(s$B))), adj = 1); tx(s$eta + .05, s$p - .08, bquote("Pooled, " * italic(c)[pool] == .(num(s$p))), adj = 0); tx(s$eta + .05, s$w + .02, bquote("Within strata, " * italic(c)[w] == .(num(s$w))), adj = 0); tx(s$eta + .05, s$w - .32, paste("Change", ci(slope("change without schools c"))), adj = 0); tx(s$eta + .03, 2.48, bquote(eta^2 == .(num(s$eta, 3, FALSE))), adj = 0)

frame_(c(-.82, .42), c(-.6, 8.3), c(3, 3.2, 2.8, .4)); head_("E. Change when strata are added, without\nand with schools (H3a, H3b)"); tx(.27, 7.75, "Below zero", font = 2); points(c(-.76, -.3), c(7.75, 7.75), pch = c(16, 21), bg = "white", cex = 1.3, col = ink); tx(c(-.73, -.27), 7.75, c("without schools", "with schools"), adj = 0)
Q <- data.frame(p = c("c", "c", "cp", "cp", "ab"), m = c("without", "with", "without", "with", "without"), y = c(6.7, 5.95, 5, 4.25, 3.3)); segments(0, 2.75, 0, 7.1, col = rule); segments(0, .05, 0, 1.15, col = rule)
bar <- function(r, y, solid, k = 1) { segments(k * r$lo, y, k * r$hi, y, lwd = if (solid) 2.4 else 1.2, col = ink); points(k * r$est, y, pch = if (solid) 16 else 21, bg = "white", cex = 1.3, col = ink) }
for (i in 1:5) { q <- paste("change", Q$m[i], "schools", Q$p[i]); bar(slope(q), Q$y[i], Q$m[i] == "without"); tx(.27, Q$y[i], below(q)) }
axis(1, c(-.8, -.6, -.4, -.2, 0), c("\u2212.8", "\u2212.6", "\u2212.4", "\u2212.2", "0"), pos = 2.75, cex.axis = small, mgp = c(1, .3, 0)); bar(slope("change without schools a", "all"), .6, TRUE, 10); tx(.27, .6, below("change without schools a")); axis(1, c(-.8, -.6, -.4, -.2, 0), c("\u2212.08", "\u2212.06", "\u2212.04", "\u2212.02", "0"), pos = .05, cex.axis = small, mgp = c(1, .3, 0))
mtext(expression(italic(c), italic(c) * minute, italic(ab), italic(a)), 2, .2, at = c(6.3, 4.6, 3.3, .6), las = 1, col = ink); mtext(c("H3a", "H3b"), 2, 1.5, at = c(5.45, 1.95), las = 1, font = 2, cex = small, col = ink); foot(expression("Upper axis: mathematics, 10 PISA points. Lower axis: OTL (" * italic(a) * ")."), 1.55)

frame_(c(-.3, 4.4), c(-3.4, 7.5), c(.4, 8.6, 2.8, .4)); head_("F. Results in the four sets (H4)"); mark <- function(x, y, v, r = .15) { asp <- (par("pin")[1] / diff(par("usr")[1:2])) / (par("pin")[2] / diff(par("usr")[3:4])); t <- seq(0, 2 * pi, length.out = 60); polygon(x + r * cos(t), y + r * asp * sin(t), col = if (v == 2) ink else "white", border = ink, lwd = 1.1, xpd = NA); if (v == 1) { t <- seq(pi / 2, 3 * pi / 2, length.out = 30); polygon(x + r * cos(t), y + r * asp * sin(t), col = ink, border = NA, xpd = NA) } }
for (j in 1:4) { for (i in 1:6) mark(j - .5, 6 - i, G[i, j]); tx(j - .5, 6.55, c("10", "16\nimm.", "16\nlang.", "21")[j]); tx(j - .5, -1, paste(sum(G[, j] > 0), "/", sum(G[, j] == 2))) }
mtext(c(outcomes, "Above zero, of 6"), 2, .1, at = c(5:0, -1), las = 1, cex = small, col = ink); mtext(expression(Delta * italic(IND) * ", strata:"), 2, .1, at = 6.55, las = 1, cex = small, col = ink)
x0 <- at0(.05); mark(x0, -2.15, 2); mark(x0, -3.0, 1); mark(2.15, -3.0, 0); tx(x0 + .3, -2.15, "Interval above zero, also after widening", adj = 0, xpd = NA); tx(x0 + .3, -3.0, "Above zero only as computed", adj = 0, xpd = NA); tx(2.45, -3.0, "Includes zero", adj = 0, xpd = NA)
invisible(dev.off())
cat("done\n")
