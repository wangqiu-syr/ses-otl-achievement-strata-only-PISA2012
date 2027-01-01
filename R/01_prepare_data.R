# Builds the student-level file from the public US file of PISA 2012 and counts strata.
# Input: data_sav.  Output: data_dir/students.rds (never in the repository), results/strata_sizes.csv
source("R/functions.R"); suppressMessages(library(haven))
num <- function(x) suppressWarnings(as.numeric(as.character(zap_labels(x))))
domain <- c(MAT = "MATH", REA = "READ", SCI = "SCIE", CRE = "CREA", CMA = "CMAT", CPR = "CPRO")
pvs <- unlist(lapply(domain, function(o) paste0("PV", 1:5, o)), use.names = FALSE)
s <- read_sav(data_sav, col_select = all_of(c("SCHOOLID", "ST04Q01", "RACETHC", "ST28Q01", "HISCED", "HOMEPOS", "FAMCONC", "IMMIG", "LANGN",
                                              "W_FSTUWT", paste0("W_FSTR", 1:80), pvs)))
w0 <- num(s$W_FSTUWT)
wz <- function(x) { m <- weighted.mean(x, w0, na.rm = TRUE); (x - m) / sqrt(weighted.mean((x - m)^2, w0, na.rm = TRUE)) }

# SES: weighted z scores of books at home, highest parental education and home possessions; mean of at least two of the three; standardized again
parts <- cbind(books = wz(num(s$ST28Q01)), education = wz(num(s$HISCED)), possessions = wz(num(s$HOMEPOS)))
ses <- wz(ifelse(rowSums(!is.na(parts)) >= 2, rowMeans(parts, na.rm = TRUE), NA))
race6 <- num(s$RACETHC); im <- num(s$IMMIG); la <- num(s$LANGN)
d <- data.frame(school = as.integer(factor(as.character(s$SCHOOLID))), gender = num(s$ST04Q01),   # gender: 1 = female, 2 = male
                race5 = ifelse(race6 %in% 5:6, 5, race6), race6 = race6,                           # 1 White, 2 Black, 3 Hispanic, 4 Asian, 5 multiracial (and 6 other)
                immigrant = ifelse(im == 1, 0, ifelse(im %in% 2:3, 1, NA)),                        # 1 = first or second generation
                language = ifelse(is.na(la), NA, as.integer(la != 313)),                           # 1 = other language than English at home
                ses = ses, otl = num(s$FAMCONC))                                                   # OTL: familiarity with mathematical concepts, corrected for overclaiming
y <- sapply(pvs, function(v) num(s[[v]]) / 10); colnames(y) <- pv_names
w <- cbind(w0, sapply(1:80, function(k) num(s[[paste0("W_FSTR", k)]])))
dir.create(data_dir, showWarnings = FALSE, recursive = TRUE); dir.create("results", showWarnings = FALSE)
saveRDS(list(d = d, y = y, w = w, parts = parts), file.path(data_dir, "students.rds"))

size <- do.call(rbind, lapply(names(sets), function(set) {
  k <- kept_stratum(d, sets[[set]]); i <- !is.na(k) & !is.na(d$ses); o <- i & !is.na(d$otl)
  data.frame(set = set, possible = prod(sapply(sets[[set]], function(v) length(unique(na.omit(d[[v]]))))), J = length(unique(k[i])), students = sum(i), students_with_otl = sum(o),
             smallest = min(table(k[i])), smallest_with_otl = min(table(k[o])), schools = length(unique(d$school[i])), schools_with_otl = length(unique(d$school[o]))) }))
write.csv(size, "results/strata_sizes.csv", row.names = FALSE); print(size, row.names = FALSE)
