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

frame_(c(-2, 11.3), c(.4, 4.8), c(4, 5, 2.8, .5)); head_("G. Difference in the indirect effect in the\nfour sets (H2b, H4)"); axis(1, c(-2, 0, 2, 4, 6), c("\u22122", "0", "2", "4", "6")); mtext("Between minus within strata", 1, 1.5, at = 2.5, cex = small); segments(0, .4, 0, 4.4, col = rule); y <- c(3.75, 2.75, 1.75, .8)
for (i in 1:4) { r <- path("DIND", sets[i]); segments(r$lo_widened, y[i], r$hi_widened, y[i], lwd = .9, col = ink); segments(r$lo, y[i], r$hi, y[i], lwd = 2.6, col = ink); points(r$est, y[i], pch = 16, cex = 1.3, col = ink); tx(9.3, y[i], paste(sum(G[, i] == 2), "of 6")) }
axis(2, y, c("10 strata", "16, immigrant\nstatus", "16, home\nlanguage", "21 strata"), las = 1, tick = FALSE, line = -.5, cex.axis = small); tx(2.5, 4.55, "Mathematics"); tx(9.3, 4.55, "Above zero"); foot("Thin lines and counts of outcomes: widened intervals.", 2.75)
invisible(dev.off())

# ---------------------------------------------------------------- 2. Report: green = between strata, gray = within strata, as in Figures 1 to 3, with lighter tints; dark = comparison
B <- "#2a7a5b"; B2 <- "#c3dccb"; W <- "#444444"; W2 <- "#dcdad4"
open_png("figure4_evidence.png", 6.45); layout(matrix(1:6, 3, byrow = TRUE), heights = c(2.1, 2.05, 2.3)); set_par()

frame_(c(0, .56), c(.45, 7.5), c(3, 4.6, 2.8, .4)); head_("A. Variance between strata and its additive\npart (H1a, H1b)"); axis(1, c(0, .1, .2, .3), c("0", ".1", ".2", ".3")); mtext(expression("Share of variance (" * italic(VPC) * ")"), 1, 1.5, at = .15, cex = small)
rect(c(0, .12), 7, c(.018, .138), 7.35, col = c(B, B2), border = NA); tx(c(.024, .144), 7.15, c("additive", "remaining"), adj = 0); tx(.325, 7.15, "Additive share", adj = 0, font = 2)
k <- data.frame(s = rep(c("J10", "J21"), 3), v = rep(c("SES", "OTL", "MAT"), each = 2), y = c(6.1, 5.3, 4, 3.2, 1.9, 1.1))
for (i in 1:6) { V <- variance(k$s[i], k$v[i], "VPC1"); P <- variance(k$s[i], k$v[i], "PCV"); y <- k$y[i]; a <- V$est * min(P$est, 1); rect(a, y - .3, V$est, y + .3, col = B2, border = NA); rect(0, y - .3, a, y + .3, col = B, border = NA); segments(V$lo, y, V$hi, y, lwd = 1.3, col = ink); tx(.325, y, ci(P, 2, FALSE), adj = 0) }
mtext(sub("J", "", k$s), 2, .4, at = k$y, las = 1, cex = small, col = ink); mtext(c("SES", "OTL", "Math."), 2, 1.9, at = c(5.7, 3.6, 1.5), las = 1, cex = small, col = ink); segments(0, .7, 0, 6.5)

inch <- function(h, top) { par(mar = c(0, 0, top, 0)); plot(NA, xlim = c(0, 3.25), ylim = c(0, h - par("mai")[3]), axes = FALSE, xlab = "", ylab = "", xaxs = "i", yaxs = "i") }   # panel with coordinates in inches
tc <- function(x, y, t, col = ink, adj = .5, ...) text(x, y, t, adj = c(adj, .4), cex = small, col = col, ...)
inch(2.1, 2.8); head_("B. Single paths, 10 strata (RQ2)"); rect(c(.45, 1.75), 1.5, c(.55, 1.85), 1.6, col = c(B, W), border = NA); tx(c(.6, 1.9), 1.55, c("between strata", "within strata"), adj = 0)
arrows(c(.52, 1.9, .62), c(.54, 1.13, .42), c(1.35, 2.73, 2.63), c(1.13, .54, .42), length = .07, lwd = 1.4, col = ink); rect(c(.1, 1.35, 2.63), c(.3, 1.08, .3), c(.62, 1.9, 3.15), c(.54, 1.32, .54), col = "white", border = ink, lwd = 1.2); text(c(.36, 1.625, 2.89), c(.42, 1.2, .42), c("SES", "OTL", "Math."), adj = c(.5, .4), col = ink)
for (i in 1:3) { q <- c("a", "b", "cp")[i]; x <- c(.9, 2.29, 1.625)[i]; y <- c(1.2, 1.2, .51)[i]; ad <- c(1, 0, .5)[i]; text(x, y, c(expression(italic(a)), expression(italic(b)), expression(italic(c) * minute))[i], adj = c(ad, .4), col = ink)
  for (l in c("B", "W")) { r <- path(paste0(q, "_", l)); tc(x, c(1.065, 1.065, .3)[i] - if (l == "W") .135 else 0, paste(num(r$est), int(r, wide = TRUE)), if (l == "B") B else W, ad, font = if (l == "B") 2 else 1) } }

frame_(c(0, 20.5), c(-.2, 9), c(3, 4.1, 1.7, .4)); head_("C. Indirect effect (H2a, H2b, H2c)"); axis(1, c(0, 2, 4, 6, 8)); mtext("10 PISA points", 1, 1.5, at = 4, cex = small)
rect(c(0, 3.9), 8.35, c(.6, 4.5), 8.75, col = c(B, B2), border = NA); tx(c(.8, 4.7), 8.55, expression(italic(IND), italic(c) * minute), adj = 0); tx(9, 8.55, expression(bolditalic(IND)), adj = 0); tx(18.2, 8.55, expression(bolditalic(PM)), adj = 0)
for (i in 1:2) { k <- c("J10", "J21")[i]; y0 <- c(7.5, 3.25)[i]; text(0, y0, c("10 strata", "21 strata, widened intervals")[i], adj = 0, font = 2, cex = small, col = ink)
  for (l in c("W", "B")) { y <- y0 - if (l == "W") .9 else 1.75; I <- path(paste0("IND_", l), k); C <- path(paste0("TOT_", l), k)$est; stopifnot(abs(I$est + path(paste0("cp_", l), k)$est - C) < .005); rect(I$est, y - .32, C, y + .32, col = if (l == "W") W2 else B2, border = NA); rect(0, y - .32, I$est, y + .32, col = if (l == "W") W else B, border = NA); tx(9, y, paste(num(I$est), int(I, wide = TRUE)), adj = 0); tx(18.2, y, num(path(paste0("PM_", l), k)$est, 2, FALSE), adj = 0); mtext(if (l == "W") "Within" else "Between", 2, .3, at = y, las = 1, cex = small, col = ink) }
  d <- path("DIND", k); m <- path("DPM", k); mtext(bquote(Delta * italic(IND) * " " * .(paste(num(d$est), int(d, wide = TRUE))) * ",  " * Delta * italic(PM) * " " * .(paste(num(m$est, 2, FALSE), int(m, 2, FALSE, wide = TRUE)))), 2, at = y0 - 2.65, las = 1, line = 3.9, adj = 0, cex = small, col = ink) }

frame_(c(-.03, 1.05), c(1.6, 6.7), c(3, 3, 1.7, .4)); head_("D. Pooled slope as a weighted mean (H3a)"); box(bty = "l"); axis(1, c(0, .5, 1), c("0", ".5", "1")); axis(2, 3:6, las = 1); xl(expression("Share of SES variation between strata, " * eta^2), 1.6); mtext("Slope of mathematics on SES", 2, 1.5, at = 3.7, cex = small)
change <- slope("change without schools c")$est; stopifnot(abs(-s$eta * (s$B - s$w) - change) < 1e-6, abs(s$w - s$p - change) < 1e-6)   # Equation 7
segments(0, s$w, 1, s$B, lwd = 1.6, col = ink); segments(0, s$w, s$eta, s$w, lty = 3, col = rule); arrows(s$eta, s$p - .07, s$eta, s$w + .02, length = .05, lwd = 1.3, col = ink); segments(s$eta, 1.6, s$eta, s$w - .1, lty = 3, col = rule); points(c(0, 1), c(s$w, s$B), pch = 16, cex = 1.5, col = c(W, B), xpd = NA); points(s$eta, s$p, pch = 16, cex = 1.5, col = ink)
tx(.94, s$B + .1, bquote("Across strata, " * italic(c)[S] == .(num(s$B))), adj = 1); tx(s$eta + .05, 3.5, bquote("Pooled, " * italic(c)[pool] == .(num(s$p))), adj = 0); tx(s$eta + .05, 3.03, bquote("Within strata, " * italic(c)[w] == .(num(s$w))), adj = 0)
tx(s$eta + .05, 2.38, expression(italic(c)[w] - italic(c)[pool] == -eta^2 * (italic(c)[S] - italic(c)[w])), adj = 0); tx(s$eta + .05, 1.85, paste0("\u2212", num(s$eta, 3, FALSE), " \u00d7 (", num(s$B), " \u2212 ", num(s$w), ") = ", num(change)), adj = 0)

inch(2.3, 1.7); head_("E. Change when strata are added (H3a, H3b)"); px <- function(v) 1.1 + 1.36 * (v + 25) / 30; rect(0, 1.17, 3.2, 1.9, col = "#f3f3f1", border = NA); segments(px(0), .4, px(0), 1.88, col = rule); tx(2.85, 1.97, "Below zero", font = 2)
for (m in 1:2) { y0 <- c(1.82, 1.08)[m]; k <- c("without", "with")[m]; base <- c("pooled", "schools")[m]; tx(.04, y0, paste("Model", k, "schools"), adj = 0, font = 2)
  for (i in 1:4) { p <- c("c", "cp", "ab", "a")[i]; o <- if (p == "a") "all" else "MAT"; q <- paste("change", k, "schools", p); r <- slope(q, o); b <- slope(paste(base, p), o)$est; stopifnot(b > 0, b + r$est > 0, r$hi < r$est + b); y <- y0 - .145 * i   # the interval is that of the change, divided by the slope without strata
    segments(px(100 * r$lo / b), y, px(100 * r$hi / b), y, lwd = c(2.4, 1.3)[m], col = ink, lend = 1); points(px(100 * r$est / b), y, pch = c(16, 21)[m], bg = "white", cex = 1.2, col = ink); tx(1.05, y - .012, c(expression("total, " * italic(c)), expression("direct, " * italic(c) * minute), expression("indirect, " * italic(ab)), expression("SES to OTL, " * italic(a)))[i], adj = 1); tx(2.85, y, below(q)); if (m == 1) tx(.04, y, c("H3a", "H3a", "H3b", "H3b")[i], adj = 0, font = 2) } }
segments(px(-25), .4, px(5), .4, col = ink); segments(px(c(-20, -10, 0)), .4, px(c(-20, -10, 0)), .365, col = ink); tx(px(c(-20, -10, 0)), .28, c("\u221220%", "\u221210%", "0")); tx(px(-10), .1, "Change in percent of the slope without strata")

inch(2.3, 1.7); mtext(expression(bold("F. \u0394") * bolditalic("IND") * bold(" in the four sets of strata (H2b, H4)")), 3, .3, at = at0(), adj = 0, col = ink); X <- c(1.6, 2.05, 2.5, 2.95)
mark <- function(x, y, v, r = .052) { t <- seq(0, 2 * pi, length.out = 60); polygon(x + r * cos(t), y + r * sin(t), col = if (v == 2) ink else "white", border = ink, lwd = 1.1); if (v == 1) { t <- seq(pi / 2, 3 * pi / 2, length.out = 30); polygon(x + r * cos(t), y + r * sin(t), col = ink, border = NA) } }
tx(1.38, 1.9, "Strata:", adj = 1); tx(1.38, 1.68 - .145 * 0:5, outcomes, adj = 1); tx(1.38, c(.77, .63), c("Before widening, of 6", "After widening, of 6"), adj = 1); segments(.05, .86, 3.15, .86, col = rule, lwd = .7)
for (j in 1:4) { text(X[j], 1.9, c("10", "16\nimm.", "16\nlang.", "21")[j], cex = small, col = ink); for (i in 1:6) mark(X[j], 1.68 - .145 * (i - 1), G[i, j]); tx(X[j], .77, sum(G[, j] > 0)); tx(X[j], .63, sum(G[, j] == 2)) }
for (i in 1:3) { mark(.12, c(.4, .25, .1)[i], 3 - i); tx(.25, c(.4, .25, .1)[i], c("Above zero before and after widening", "Above zero before widening only", "Includes zero")[i], adj = 0) }
invisible(dev.off())
cat("done\n")
