# Supplement to "One Sample, Different Strata: MAIHDA, Path Models, and Structural Equation Models of Socioeconomic Status, Opportunity to Learn, and Achievement in US PISA 2012"

Qiu Wang (Syracuse University) · Version 1.0.1 · January 2027 · Code and results: https://doi.org/10.5281/zenodo.25858569

Symbols and abbreviations are those of the report. Achievement is in PISA points divided by 10. Intervals are 95% confidence intervals. Tables are numbered by section, and figures are numbered consecutively. The references are in the report.

## S1 Formulas

**Change of *b* and *c*′.** For the variables *U* and *V*, let *T*<sub>UV</sub>, *W*<sub>UV</sub>, and *B*<sub>UV</sub> be the weighted total, within-stratum, and between-stratum sums of squares and products. They satisfy *T*<sub>UV</sub> = *W*<sub>UV</sub> + *B*<sub>UV</sub>. Let **T**, **W**, and **B** be the 2 × 2 matrices of these sums for SES and OTL, and let β = (*c*′, *b*) be the slopes of achievement on both predictors. With the subscripts of Equation 7 of the report,

```math
\beta_w - \beta_{pool} = -\mathbf{T}^{-1}\mathbf{B}\,(\beta_S - \beta_w). \qquad (\text{S1})
```

The proof uses the normal equations of the two regressions, **T**β<sub>pool</sub> = **W**β<sub>w</sub> + **B**β<sub>S</sub>, and **W** = **T** − **B**. The weight **T**<sup>−1</sup>**B** is the matrix that Mundlak (1978, pp. 74–75) gave for the pooled least-squares slopes. Equation 7 is the case of one predictor, where this matrix is η². Because the weight is a matrix, a difference in one slope also affects the change of the other slope. The change of *b* can therefore differ in size and sign from the change that the difference in *b* alone would give.

**Stratum mean in place of the indicators.** Suppose that the one-level model, fitted by weighted least squares, contains the weighted stratum mean of SES of the same students instead of the stratum indicators. The slope of SES is again the slope within strata, and the coefficient of the mean is π = *c*<sub>S</sub> − *c*<sub>w</sub> (Mundlak, 1978, p. 73, Equation 3.3). Equation 7 then becomes *c*<sub>w</sub> − *c*<sub>pool</sub> = −η²π. Adding strata thus lowers the slope by the contextual coefficient of SES multiplied by the share of SES between strata. This holds for *c* and *a*. For *c*′ and *b*, the stratum means of both SES and OTL are needed, and the weight is the matrix of Equation S1. In a random-intercept model with strata of unequal size, the slope of SES is still the slope within strata, but the coefficient of the mean differs from π.

**Change of *ab*.** In each least-squares fit, *c* = *c*′ + *ab*. The change of *ab* is therefore the change of *c* minus the change of *c*′.

**Expected additive share when stratum means vary at random.** Let *p* be the number of coefficients of the model with main effects, including the intercept. If the means of large strata of equal size vary at random, unrelated to the variables that define the strata, the main effects still absorb *p* − 1 of the *J* − 1 degrees of freedom between strata, and the expected *PCV* under ML is approximately (*p* − 1)/(*J* − 1). This is .56, .40, and .35 for 10, 16, and 21 strata. REML corrects for these degrees of freedom. An ML estimate of zero for the remaining variance therefore does not show that this variance is absent.

**Explained share.** If *R*² is the explained share between strata from the SEM and *q* is the number of predictors (one for OTL, two for achievement), the adjusted value is 1 − (1 − *R*²)(*J* − 1)/(*J* − *q* − 1).

## S2 Simulation

**Aims.** The simulation examined whether the 95% intervals from replicate weights cover the true values of the SEM and the path model with 10 and 21 strata, whether the estimates are biased, and whether the standard errors are accurate.

**Data-generating mechanism.** The strata, with their shares, mean SES, and residuals, were fixed over datasets. For each dataset, 160 schools with the school sizes of the PISA file (4,975 students) were drawn, and with them the stratum of each student, SES, OTL, achievement, sampling weights, and 35% of OTL values missing completely at random. The values of the paths came from a cross-classified model of mathematics in the US PISA 2012 data. The variance of achievement between strata that SES and OTL do not explain was set to 7.1, close to the estimates of 7.0 to 7.3 in the PISA data. Eighty Fay replicate weights were formed from 80 pairs of schools. SES differed more between the 10 generated strata than between the 10 strata in the PISA data (*VPC* of .23 and .13), and the other shares were close to those in the PISA data.

**Estimands.** The true values are those of the models in very large populations with the same fixed strata (means over 20 populations of 48,000 schools). Between strata, all strata have equal weight. Within strata, all students have equal weight.

**Methods.** The SEM and the path model were estimated in Mplus as in the report, with student weights and all 80 replicate weights. For each number of strata, 120 datasets were generated, which gives 38,880 model fits.

**Performance measures.** Table S2 gives the relative bias, the ratio of the mean standard error to the standard deviation of the estimates, and the coverage of the 95% intervals. The Monte Carlo standard error of coverage is approximately .02 with 10 strata and .03 to .04 for the quantities between 21 strata with low coverage. The widening factor of a quantity with coverage below .925 is the 95th percentile of |estimate − true value| / *SE*, divided by 1.96.

**Table S2**

*Results of the Simulation*

|Quantity|True, 10|Bias, 10|SE ratio, 10|Coverage, 10|True, 21|Bias, 21|SE ratio, 21|Coverage, 21|
|:---------|-----:|-----:|-----:|-----:|-----:|-----:|-----:|-----:|
|**SEM**|||||||||
|*IND* within|0.81|1.4%|0.98|.942|0.81|0.4%|1.02|.917|
|*a* between|0.44|−1.4%|0.99|.942|0.45|−8.7%|1.07|.917|
|*b* between|5.50|−3.5%|1.08|.967|5.49|−13.9%|0.93|.858|
|*c*′ between|4.21|3.7%|1.09|.958|4.28|4.9%|0.87|.892|
|*c* between|6.66|0.4%|1.06|.975|6.75|−4.7%|0.91|.900|
|*IND* between|2.45|−5.2%|1.08|.942|2.47|−21.3%|0.99|.817|
|*PM* between|0.37|−5.4%|1.10|.942|0.37|−16.9%|0.95|.825|
|Δ*IND*|1.63|−8.5%|1.05|.933|1.66|−31.9%|0.97|.808|
|Δ*PM*|0.11|−22.9%|1.06|.942|0.10|−60.0%|0.95|.842|
|**Path model**|||||||||
|*IND* within|0.81|1.4%|0.98|.942|0.81|0.2%|1.02|.925|
|*a* between|0.44|−0.3%|1.03|.958|0.45|−5.6%|1.01|.933|
|*b* between|5.50|−3.6%|1.03|.958|5.49|−15.8%|0.93|.867|
|*c*′ between|4.21|2.5%|1.07|.958|4.28|3.1%|0.87|.917|
|*c* between|6.66|0.0%|1.07|.983|6.75|−5.5%|0.94|.883|
|*IND* between|2.45|−4.3%|1.09|.917|2.47|−20.5%|0.98|.850|
|*PM* between|0.37|−4.1%|1.08|.925|0.37|−15.1%|0.94|.842|
|Δ*IND*|1.63|−7.2%|1.07|.933|1.66|−30.5%|0.97|.817|
|Δ*PM*|0.11|−18.1%|1.05|.933|0.10|−53.4%|0.94|.858|

*Note.* Columns are grouped by the number of strata, 10 and 21. SE ratio = mean standard error divided by the standard deviation of the estimates. Coverage from .925 to .975 counted as adequate.

**Bias with 21 strata.** ML gives a small stratum less weight than the definition of the true value does. With the generated stratum sizes, the value that the SEM estimates for *IND* between strata is therefore 2.01 and not 2.47. Relative to 2.01, the bias is −3.5% and the coverage is .892. No widening factor is based on this value.

**Limits.** The simulation had one outcome without plausible values, one set of fixed strata for each number of strata, weights unrelated to the outcome, and no setting with a true effect of zero.

## S3 Other Definitions of the Strata

The set of 23 strata separates the multiracial group from the other group. The sets of 39 and 45 strata contain every stratum with at least one student, without the minimum of 10 students. Table S3 shows that the variance shares are similar to those of the set of 21. For the paths, the set of 23 strata gives a positive Δ*IND* for all six outcomes (2.31 to 3.97, with student weights). The interval is above zero for all six outcomes as computed and for one after widening (`results/mplus_estimates_widened.csv`).

**Table S3**

*Variance Shares With 21, 23, 39, and 45 Strata, With Student Weights*

|Variable|21 strata|23 strata|All 39 strata|All 45 strata|
|:----------|---------:|---------:|---------:|---------:|
|***VPC***|||||
|SES|.22 [.16, .27]|.20 [.15, .26]|.23 [.15, .30]|.22 [.15, .29]|
|OTL|.10 [.03, .16]|.11 [.04, .18]|.09 [.02, .16]|.11 [.03, .18]|
|Mathematics|.21 [.16, .27]|.21 [.16, .27]|.22 [.15, .29]|.22 [.15, .29]|
|Reading|.17 [.12, .21]|.18 [.14, .22]|.18 [.11, .24]|.19 [.12, .27]|
|Science|.17 [.13, .22]|.18 [.13, .22]|.18 [.12, .25]|.19 [.12, .26]|
|Digital reading|.18 [.14, .23]|.19 [.15, .23]|.21 [.14, .29]|.22 [.15, .30]|
|Computer-based mathematics|.20 [.14, .26]|.20 [.14, .25]|.22 [.15, .30]|.23 [.15, .31]|
|Problem solving|.19 [.13, .26]|.19 [.12, .25]|.19 [.11, .27]|.19 [.12, .27]|
|***PCV***|||||
|SES|.69 [.52, .87]|.69 [.51, .87]|.76 [.59, .92]|.75 [.57, .93]|
|OTL|.92 [.55, 1.30]|.93 [.64, 1.23]|.93 [.56, 1.30]|.93 [.65, 1.22]|
|Mathematics|.96 [.86, 1.05]|.96 [.87, 1.05]|.96 [.86, 1.06]|.97 [.90, 1.04]|
|Reading|.91 [.78, 1.04]|.92 [.81, 1.04]|.92 [.78, 1.06]|.95 [.87, 1.03]|
|Science|.93 [.80, 1.06]|.93 [.82, 1.05]|.94 [.81, 1.08]|.96 [.87, 1.05]|
|Digital reading|.96 [.84, 1.07]|.96 [.85, 1.06]|.97 [.88, 1.06]|.97 [.90, 1.05]|
|Computer-based mathematics|.96 [.86, 1.06]|.96 [.86, 1.06]|.97 [.86, 1.07]|.97 [.90, 1.05]|
|Problem solving|.95 [.86, 1.04]|.95 [.86, 1.04]|.95 [.86, 1.05]|.96 [.88, 1.03]|

*Note.* REML. For OTL, the set of 45 has 44 strata, because one stratum has no student with an OTL value. The sets of 21 and 23 strata have 4,614 students with a value of SES, and the sets of 39 and 45 have 4,749. Limits of the *PCV* above 1 have no meaning.

## S4 One Group Omitted

Table S4 gives the estimates behind Table 5 of the report for mathematics. The file `results/sensitivity_strata.csv` of the repository gives all six outcomes.

**Table S4**

*Indirect Effect Between Strata When One Group Is Omitted: Mathematics*

*10 strata, with student weights*

|Group omitted|Strata|*IND* between, equal|*IND* between, by size|Δ*IND*, equal|Δ*IND*, by size|
|:---|---:|---:|---:|---:|---:|
|None (all strata)|10|4.34 [2.25, 6.43]|1.98 [0.66, 3.30]|3.56 [1.49, 5.62]|1.20 [−0.11, 2.52]|
|White|8|6.95 [2.36, 11.54]|4.28 [0.69, 7.87]|6.30 [1.75, 10.84]|3.62 [0.07, 7.17]|
|Black|8|2.85 [0.92, 4.78]|0.91 [−0.28, 2.10]|2.02 [0.13, 3.90]|0.08 [−1.07, 1.23]|
|Hispanic|8|6.54 [2.11, 10.97]|3.00 [0.64, 5.36]|5.70 [1.28, 10.12]|2.16 [−0.20, 4.52]|
|Asian|8|1.69 [−0.40, 3.79]|1.04 [−1.05, 3.13]|0.96 [−1.16, 3.07]|0.30 [−1.81, 2.41]|
|Multiracial or other|8|4.60 [2.43, 6.78]|2.08 [0.63, 3.53]|3.82 [1.66, 5.97]|1.29 [−0.16, 2.74]|

*16 strata (immigrant status), with student weights*

|Group omitted|Strata|*IND* between, equal|*IND* between, by size|Δ*IND*, equal|Δ*IND*, by size|
|:---|---:|---:|---:|---:|---:|
|None (all strata)|16|3.54 [0.77, 6.30]|1.68 [0.25, 3.10]|2.76 [0.03, 5.49]|0.90 [−0.50, 2.30]|
|White|12|5.03 [1.99, 8.07]|3.03 [0.57, 5.49]|4.40 [1.38, 7.42]|2.40 [−0.04, 4.84]|
|Black|12|2.38 [−0.26, 5.03]|0.87 [−0.28, 2.02]|1.54 [−1.05, 4.12]|0.03 [−1.07, 1.13]|
|Hispanic|12|6.39 [0.33, 12.44]|2.71 [0.39, 5.02]|5.58 [−0.45, 11.61]|1.90 [−0.41, 4.21]|
|Asian|14|1.47 [−0.38, 3.31]|0.81 [−0.69, 2.31]|0.72 [−1.12, 2.56]|0.06 [−1.43, 1.55]|
|Multiracial or other|14|3.81 [0.85, 6.76]|1.74 [0.19, 3.29]|3.01 [0.10, 5.93]|0.95 [−0.58, 2.48]|

*16 strata (home language), with student weights*

|Group omitted|Strata|*IND* between, equal|*IND* between, by size|Δ*IND*, equal|Δ*IND*, by size|
|:---|---:|---:|---:|---:|---:|
|None (all strata)|16|3.47 [1.01, 5.94]|1.68 [0.27, 3.08]|2.69 [0.26, 5.11]|0.89 [−0.49, 2.27]|
|White|12|4.69 [1.78, 7.60]|3.12 [0.55, 5.69]|4.04 [1.16, 6.91]|2.47 [−0.08, 5.01]|
|Black|14|2.37 [−0.17, 4.92]|0.62 [−0.57, 1.82]|1.53 [−0.95, 4.01]|−0.22 [−1.38, 0.93]|
|Hispanic|12|4.53 [0.61, 8.46]|2.84 [0.59, 5.10]|3.71 [−0.20, 7.61]|2.02 [−0.23, 4.27]|
|Asian|12|1.01 [−1.13, 3.16]|0.89 [−0.94, 2.71]|0.26 [−1.86, 2.38]|0.13 [−1.69, 1.95]|
|Multiracial or other|14|3.59 [1.04, 6.15]|1.77 [0.24, 3.30]|2.79 [0.29, 5.30]|0.97 [−0.54, 2.48]|

*21 strata, with student weights*

|Group omitted|Strata|*IND* between, equal|*IND* between, by size|Δ*IND*, equal|Δ*IND*, by size|
|:---|---:|---:|---:|---:|---:|
|None (all strata)|21|3.42 [1.02, 5.82]|1.68 [0.32, 3.05]|2.65 [0.28, 5.03]|0.92 [−0.43, 2.27]|
|White|18|4.36 [1.57, 7.16]|2.82 [0.53, 5.11]|3.74 [0.95, 6.53]|2.20 [−0.09, 4.49]|
|Black|17|2.71 [0.51, 4.91]|0.80 [−0.34, 1.94]|1.88 [−0.28, 4.03]|−0.03 [−1.13, 1.06]|
|Hispanic|13|3.83 [0.05, 7.61]|2.89 [0.77, 5.02]|3.05 [−0.73, 6.83]|2.11 [−0.03, 4.25]|
|Asian|17|0.23 [−1.66, 2.11]|0.76 [−0.96, 2.49]|−0.51 [−2.39, 1.38]|0.03 [−1.69, 1.75]|
|Multiracial or other|19|3.63 [1.17, 6.09]|1.76 [0.30, 3.23]|2.85 [0.41, 5.28]|0.98 [−0.48, 2.43]|

*10 strata, without student weights*

|Group omitted|Strata|*IND* between, equal|*IND* between, by size|Δ*IND*, equal|Δ*IND*, by size|
|:---|---:|---:|---:|---:|---:|
|None (all strata)|10|4.47 [2.38, 6.56]|1.91 [0.57, 3.25]|3.71 [1.62, 5.81]|1.15 [−0.20, 2.49]|
|White|8|7.03 [2.92, 11.15]|4.69 [1.95, 7.43]|6.37 [2.25, 10.50]|4.03 [1.25, 6.81]|
|Black|8|2.98 [0.88, 5.09]|0.87 [−0.24, 1.98]|2.16 [0.05, 4.26]|0.05 [−1.06, 1.16]|
|Hispanic|8|5.35 [0.77, 9.93]|2.44 [0.30, 4.58]|4.56 [−0.02, 9.13]|1.65 [−0.48, 3.77]|
|Asian|8|1.25 [−0.89, 3.38]|0.65 [−1.59, 2.89]|0.51 [−1.64, 2.66]|−0.08 [−2.33, 2.16]|
|Multiracial or other|8|4.92 [2.57, 7.27]|2.09 [0.65, 3.54]|4.17 [1.81, 6.52]|1.34 [−0.12, 2.79]|

*16 strata (immigrant status), without student weights*

|Group omitted|Strata|*IND* between, equal|*IND* between, by size|Δ*IND*, equal|Δ*IND*, by size|
|:---|---:|---:|---:|---:|---:|
|None (all strata)|16|3.90 [2.01, 5.78]|1.88 [0.76, 3.00]|3.15 [1.26, 5.04]|1.13 [0.01, 2.26]|
|White|12|5.37 [3.00, 7.74]|3.37 [1.57, 5.18]|4.74 [2.37, 7.12]|2.74 [0.90, 4.59]|
|Black|12|2.96 [1.27, 4.66]|1.05 [0.15, 1.95]|2.14 [0.46, 3.83]|0.23 [−0.66, 1.12]|
|Hispanic|12|5.74 [1.28, 10.20]|2.60 [0.68, 4.52]|4.98 [0.51, 9.45]|1.84 [−0.08, 3.75]|
|Asian|14|1.09 [−1.32, 3.51]|0.78 [−0.98, 2.53]|0.36 [−2.07, 2.80]|0.05 [−1.71, 1.80]|
|Multiracial or other|14|4.27 [2.20, 6.33]|2.03 [0.81, 3.24]|3.51 [1.45, 5.58]|1.27 [0.05, 2.49]|

*16 strata (home language), without student weights*

|Group omitted|Strata|*IND* between, equal|*IND* between, by size|Δ*IND*, equal|Δ*IND*, by size|
|:---|---:|---:|---:|---:|---:|
|None (all strata)|16|4.20 [2.24, 6.15]|1.85 [0.57, 3.13]|3.43 [1.48, 5.38]|1.08 [−0.21, 2.37]|
|White|12|5.63 [2.81, 8.46]|3.65 [1.63, 5.67]|4.97 [2.14, 7.81]|2.99 [0.92, 5.05]|
|Black|14|3.07 [0.93, 5.20]|0.79 [−0.23, 1.81]|2.24 [0.11, 4.37]|−0.04 [−1.06, 0.98]|
|Hispanic|12|5.74 [1.45, 10.04]|2.62 [0.43, 4.81]|4.97 [0.67, 9.27]|1.85 [−0.35, 4.04]|
|Asian|12|1.21 [−0.72, 3.13]|0.84 [−1.16, 2.84]|0.46 [−1.47, 2.39]|0.10 [−1.91, 2.11]|
|Multiracial or other|14|4.40 [2.35, 6.46]|2.03 [0.65, 3.40]|3.63 [1.58, 5.68]|1.25 [−0.13, 2.64]|

*21 strata, without student weights*

|Group omitted|Strata|*IND* between, equal|*IND* between, by size|Δ*IND*, equal|Δ*IND*, by size|
|:---|---:|---:|---:|---:|---:|
|None (all strata)|21|3.83 [1.84, 5.81]|1.84 [0.62, 3.05]|3.09 [1.10, 5.08]|1.10 [−0.12, 2.32]|
|White|18|5.14 [2.61, 7.67]|3.32 [1.59, 5.05]|4.52 [2.00, 7.04]|2.70 [0.93, 4.47]|
|Black|17|3.06 [1.28, 4.84]|0.95 [0.01, 1.89]|2.26 [0.49, 4.03]|0.15 [−0.78, 1.08]|
|Hispanic|13|4.94 [0.27, 9.62]|2.71 [0.60, 4.83]|4.21 [−0.48, 8.90]|1.98 [−0.14, 4.10]|
|Asian|17|0.12 [−1.92, 2.16]|0.76 [−1.15, 2.67]|−0.60 [−2.66, 1.46]|0.04 [−1.88, 1.96]|
|Multiracial or other|19|4.03 [1.97, 6.10]|1.97 [0.67, 3.27]|3.28 [1.21, 5.35]|1.23 [−0.08, 2.53]|

*Note.* Regression on weighted stratum means, students with an OTL value. Achievement is in PISA points divided by 10. The file sensitivity_strata.csv gives all six outcomes.

## S5 All Outcomes and Sets

Figures S1 and S2 correspond to Figures 2 and 3 of the report, without student weights. Figures S3 and S4 show the paths for all six outcomes, with and without student weights. The estimates behind Figures 3, S2, S3, and S4 are in Table S5a, which is a file of the repository (`results/tables/table_S5a.md`) because of its length. The intervals of the differences between the two levels for the single paths are in `results/level_differences.csv`. They are computed in the same way as those of Δ*IND*. Table S5b gives the change of every slope, and Table S5c gives the variance shares of all variables. Table S5d gives the change of *c*, *c*′, *ab*, and *a* when an indicator variable for each school is in both one-level models, so that all slopes are slopes within schools. The decreases in *c* and *c*′ are then smaller, and with student weights *c*′ no longer decreases in three results.

**Table S5b**

*Change of the Slopes When Strata Are Added: All Sets*

*With student weights*

|Path|Outcome|10 strata|16 strata (immigrant status)|16 strata (home language)|21 strata|
|:---|:---|---:|---:|---:|---:|
|*a* (SES to OTL)|(no outcome)|−0.019 [−0.041, 0.003]|−0.016 [−0.042, 0.010]|−0.015 [−0.044, 0.014]|−0.014 [−0.043, 0.014]|
|*b* (OTL to achievement)|Mathematics|−0.11 [−0.22, 0.00]|−0.11 [−0.26, 0.04]|−0.09 [−0.23, 0.04]|−0.11 [−0.26, 0.05]|
||Reading|−0.27 [−0.37, −0.17]|−0.28 [−0.40, −0.16]|−0.26 [−0.37, −0.16]|−0.28 [−0.40, −0.16]|
||Science|−0.09 [−0.20, 0.02]|−0.09 [−0.24, 0.05]|−0.07 [−0.21, 0.06]|−0.09 [−0.24, 0.06]|
||Digital reading|−0.26 [−0.36, −0.16]|−0.23 [−0.37, −0.08]|−0.23 [−0.36, −0.11]|−0.24 [−0.37, −0.10]|
||Computer-based mathematics|−0.11 [−0.22, 0.00]|−0.07 [−0.23, 0.08]|−0.10 [−0.22, 0.03]|−0.09 [−0.24, 0.06]|
||Problem solving|−0.13 [−0.26, −0.01]|−0.12 [−0.29, 0.05]|−0.11 [−0.27, 0.05]|−0.13 [−0.30, 0.05]|
|*ab* (indirect)|Mathematics|−0.09 [−0.19, 0.00]|−0.08 [−0.20, 0.03]|−0.08 [−0.20, 0.05]|−0.08 [−0.20, 0.05]|
||Reading|−0.13 [−0.24, −0.03]|−0.12 [−0.24, −0.01]|−0.12 [−0.25, 0.01]|−0.12 [−0.24, 0.01]|
||Science|−0.09 [−0.19, 0.01]|−0.08 [−0.20, 0.04]|−0.07 [−0.20, 0.06]|−0.07 [−0.20, 0.06]|
||Digital reading|−0.12 [−0.20, −0.04]|−0.10 [−0.20, 0.00]|−0.10 [−0.21, 0.01]|−0.10 [−0.20, 0.01]|
||Computer-based mathematics|−0.09 [−0.18, 0.00]|−0.07 [−0.18, 0.04]|−0.07 [−0.19, 0.04]|−0.07 [−0.18, 0.05]|
||Problem solving|−0.08 [−0.17, 0.00]|−0.07 [−0.17, 0.03]|−0.07 [−0.18, 0.04]|−0.07 [−0.18, 0.04]|
|*c*′ (direct)|Mathematics|−0.39 [−0.58, −0.20]|−0.37 [−0.57, −0.17]|−0.41 [−0.62, −0.20]|−0.36 [−0.58, −0.15]|
||Reading|−0.26 [−0.43, −0.08]|−0.20 [−0.37, −0.03]|−0.25 [−0.44, −0.06]|−0.19 [−0.39, 0.01]|
||Science|−0.64 [−0.82, −0.45]|−0.65 [−0.85, −0.46]|−0.67 [−0.89, −0.44]|−0.65 [−0.87, −0.43]|
||Digital reading|−0.31 [−0.57, −0.06]|−0.33 [−0.61, −0.05]|−0.42 [−0.72, −0.12]|−0.36 [−0.66, −0.05]|
||Computer-based mathematics|−0.38 [−0.60, −0.17]|−0.40 [−0.62, −0.18]|−0.40 [−0.63, −0.17]|−0.38 [−0.61, −0.14]|
||Problem solving|−0.42 [−0.64, −0.21]|−0.45 [−0.68, −0.21]|−0.50 [−0.75, −0.25]|−0.46 [−0.71, −0.20]|
|*c* (total)|Mathematics|−0.48 [−0.70, −0.27]|−0.45 [−0.67, −0.24]|−0.49 [−0.71, −0.26]|−0.44 [−0.67, −0.21]|
||Reading|−0.39 [−0.61, −0.17]|−0.32 [−0.55, −0.10]|−0.37 [−0.60, −0.14]|−0.31 [−0.54, −0.07]|
||Science|−0.73 [−0.94, −0.51]|−0.73 [−0.95, −0.52]|−0.74 [−0.98, −0.50]|−0.72 [−0.96, −0.49]|
||Digital reading|−0.43 [−0.72, −0.15]|−0.43 [−0.74, −0.13]|−0.52 [−0.83, −0.20]|−0.46 [−0.78, −0.13]|
||Computer-based mathematics|−0.47 [−0.72, −0.22]|−0.47 [−0.72, −0.22]|−0.47 [−0.73, −0.22]|−0.45 [−0.71, −0.18]|
||Problem solving|−0.51 [−0.75, −0.27]|−0.52 [−0.77, −0.27]|−0.57 [−0.83, −0.31]|−0.53 [−0.79, −0.26]|

*Without student weights*

|Path|Outcome|10 strata|16 strata (immigrant status)|16 strata (home language)|21 strata|
|:---|:---|---:|---:|---:|---:|
|*a* (SES to OTL)|(no outcome)|−0.025 [−0.043, −0.006]|−0.022 [−0.042, −0.003]|−0.021 [−0.043, 0.000]|−0.022 [−0.043, −0.001]|
|*b* (OTL to achievement)|Mathematics|−0.11 [−0.21, −0.01]|−0.11 [−0.22, −0.01]|−0.10 [−0.21, 0.01]|−0.11 [−0.23, 0.01]|
||Reading|−0.26 [−0.35, −0.17]|−0.27 [−0.36, −0.18]|−0.26 [−0.35, −0.16]|−0.26 [−0.35, −0.17]|
||Science|−0.10 [−0.20, 0.01]|−0.10 [−0.21, 0.01]|−0.09 [−0.21, 0.02]|−0.10 [−0.22, 0.02]|
||Digital reading|−0.25 [−0.35, −0.16]|−0.24 [−0.34, −0.14]|−0.23 [−0.33, −0.14]|−0.23 [−0.33, −0.13]|
||Computer-based mathematics|−0.12 [−0.22, −0.02]|−0.10 [−0.21, 0.01]|−0.11 [−0.22, 0.00]|−0.10 [−0.22, 0.02]|
||Problem solving|−0.13 [−0.25, −0.01]|−0.13 [−0.26, −0.01]|−0.12 [−0.25, 0.01]|−0.13 [−0.27, 0.01]|
|*ab* (indirect)|Mathematics|−0.11 [−0.19, −0.04]|−0.11 [−0.18, −0.03]|−0.10 [−0.19, −0.01]|−0.10 [−0.19, −0.02]|
||Reading|−0.15 [−0.23, −0.07]|−0.14 [−0.23, −0.06]|−0.14 [−0.23, −0.05]|−0.14 [−0.23, −0.05]|
||Science|−0.11 [−0.19, −0.03]|−0.11 [−0.19, −0.02]|−0.10 [−0.19, −0.01]|−0.10 [−0.19, −0.01]|
||Digital reading|−0.13 [−0.20, −0.06]|−0.12 [−0.19, −0.05]|−0.12 [−0.19, −0.04]|−0.12 [−0.19, −0.04]|
||Computer-based mathematics|−0.11 [−0.18, −0.04]|−0.10 [−0.17, −0.02]|−0.10 [−0.18, −0.02]|−0.10 [−0.18, −0.02]|
||Problem solving|−0.10 [−0.16, −0.04]|−0.09 [−0.16, −0.03]|−0.09 [−0.16, −0.01]|−0.09 [−0.16, −0.02]|
|*c*′ (direct)|Mathematics|−0.45 [−0.60, −0.29]|−0.40 [−0.56, −0.24]|−0.43 [−0.60, −0.26]|−0.38 [−0.55, −0.21]|
||Reading|−0.31 [−0.45, −0.17]|−0.24 [−0.39, −0.10]|−0.28 [−0.43, −0.12]|−0.22 [−0.38, −0.06]|
||Science|−0.67 [−0.83, −0.51]|−0.66 [−0.82, −0.51]|−0.67 [−0.85, −0.49]|−0.65 [−0.84, −0.47]|
||Digital reading|−0.37 [−0.56, −0.18]|−0.36 [−0.57, −0.15]|−0.42 [−0.64, −0.21]|−0.38 [−0.61, −0.15]|
||Computer-based mathematics|−0.46 [−0.66, −0.27]|−0.47 [−0.67, −0.26]|−0.44 [−0.65, −0.24]|−0.44 [−0.66, −0.22]|
||Problem solving|−0.46 [−0.67, −0.25]|−0.44 [−0.67, −0.22]|−0.48 [−0.70, −0.26]|−0.44 [−0.67, −0.20]|
|*c* (total)|Mathematics|−0.56 [−0.74, −0.38]|−0.50 [−0.68, −0.33]|−0.53 [−0.71, −0.34]|−0.48 [−0.67, −0.29]|
||Reading|−0.47 [−0.64, −0.30]|−0.39 [−0.56, −0.22]|−0.42 [−0.60, −0.24]|−0.36 [−0.54, −0.18]|
||Science|−0.78 [−0.96, −0.61]|−0.77 [−0.94, −0.60]|−0.77 [−0.96, −0.58]|−0.76 [−0.95, −0.57]|
||Digital reading|−0.50 [−0.71, −0.29]|−0.48 [−0.70, −0.25]|−0.54 [−0.77, −0.31]|−0.49 [−0.74, −0.25]|
||Computer-based mathematics|−0.58 [−0.79, −0.36]|−0.56 [−0.79, −0.34]|−0.54 [−0.76, −0.32]|−0.53 [−0.77, −0.30]|
||Problem solving|−0.56 [−0.78, −0.34]|−0.54 [−0.78, −0.30]|−0.57 [−0.80, −0.34]|−0.53 [−0.77, −0.29]|

*Note.* Slope with stratum indicators minus pooled slope, one-level regression without schools, students with an OTL value. Achievement is in PISA points divided by 10. The slope *a* does not involve achievement, so it has 4 results and the others have 24. A limit shown as 0.00 can lie on either side of zero. The results share the same students and are not independent.

**Table S5c**

*Variance Between Strata and Its Additive Share: All Variables*

*VPC, with student weights*

|Variable|10|16, immigrant status|16, home language|21|
|:---|---:|---:|---:|---:|
|SES|.13 [.10, .17]|.16 [.12, .21]|.20 [.14, .25]|.22 [.16, .27]|
|OTL|.09 [.03, .15]|.10 [.04, .17]|.09 [.03, .16]|.10 [.03, .16]|
|Mathematics|.23 [.19, .28]|.20 [.15, .25]|.22 [.17, .28]|.21 [.16, .27]|
|Reading|.19 [.15, .24]|.17 [.12, .22]|.18 [.13, .23]|.17 [.12, .21]|
|Science|.19 [.15, .23]|.17 [.12, .21]|.18 [.14, .22]|.17 [.13, .22]|
|Digital reading|.20 [.16, .25]|.17 [.12, .21]|.20 [.16, .25]|.18 [.14, .23]|
|Computer-based mathematics|.22 [.17, .27]|.19 [.14, .24]|.20 [.14, .26]|.20 [.14, .26]|
|Problem solving|.22 [.16, .27]|.19 [.14, .25]|.20 [.14, .26]|.19 [.13, .26]|

*VPC, without student weights*

|Variable|10|16, immigrant status|16, home language|21|
|:---|---:|---:|---:|---:|
|SES|.14 [.11, .18]|.17 [.14, .21]|.20 [.16, .24]|.22 [.18, .27]|
|OTL|.09 [.03, .15]|.08 [.03, .14]|.09 [.03, .15]|.09 [.03, .16]|
|Mathematics|.23 [.19, .28]|.19 [.15, .24]|.22 [.16, .27]|.21 [.16, .27]|
|Reading|.19 [.14, .23]|.16 [.11, .20]|.17 [.12, .21]|.16 [.11, .21]|
|Science|.19 [.15, .22]|.16 [.12, .20]|.17 [.14, .21]|.17 [.13, .21]|
|Digital reading|.21 [.17, .25]|.16 [.12, .20]|.19 [.15, .24]|.18 [.14, .22]|
|Computer-based mathematics|.22 [.17, .27]|.19 [.13, .24]|.20 [.14, .25]|.20 [.13, .26]|
|Problem solving|.21 [.16, .27]|.19 [.13, .25]|.19 [.13, .25]|.19 [.12, .26]|

*PCV, with student weights*

|Variable|10|16, immigrant status|16, home language|21|
|:---|---:|---:|---:|---:|
|SES|1.00 [.95, 1.05]|.70 [.53, .87]|.92 [.67, 1.17]|.69 [.52, .87]|
|OTL|.90 [.63, 1.18]|.69 [.26, 1.12]|.94 [.47, 1.41]|.92 [.55, 1.30]|
|Mathematics|.98 [.95, 1.01]|.92 [.80, 1.03]|.98 [.93, 1.03]|.96 [.86, 1.05]|
|Reading|.96 [.91, 1.01]|.90 [.78, 1.02]|.95 [.85, 1.05]|.91 [.78, 1.04]|
|Science|.98 [.95, 1.02]|.89 [.74, 1.04]|.97 [.91, 1.04]|.93 [.80, 1.06]|
|Digital reading|.98 [.94, 1.02]|.92 [.78, 1.06]|.97 [.88, 1.06]|.96 [.84, 1.07]|
|Computer-based mathematics|.98 [.94, 1.02]|.96 [.87, 1.05]|.97 [.89, 1.06]|.96 [.86, 1.06]|
|Problem solving|.97 [.92, 1.01]|.92 [.82, 1.02]|.97 [.91, 1.02]|.95 [.86, 1.04]|

*PCV, without student weights*

|Variable|10|16, immigrant status|16, home language|21|
|:---|---:|---:|---:|---:|
|SES|1.00 [.97, 1.02]|.74 [.60, .89]|.99 [.83, 1.14]|.77 [.63, .92]|
|OTL|.98 [.87, 1.08]|.93 [.66, 1.19]|.99 [.87, 1.10]|.97 [.72, 1.22]|
|Mathematics|.98 [.95, 1.01]|.94 [.84, 1.04]|.98 [.95, 1.02]|.96 [.89, 1.04]|
|Reading|.97 [.92, 1.01]|.92 [.81, 1.03]|.97 [.90, 1.03]|.93 [.82, 1.04]|
|Science|.98 [.95, 1.02]|.91 [.77, 1.05]|.98 [.94, 1.03]|.94 [.83, 1.05]|
|Digital reading|.99 [.95, 1.02]|.94 [.79, 1.09]|.99 [.93, 1.04]|.97 [.88, 1.06]|
|Computer-based mathematics|.99 [.95, 1.02]|.98 [.89, 1.06]|.99 [.95, 1.03]|.97 [.88, 1.06]|
|Problem solving|.97 [.93, 1.01]|.94 [.86, 1.02]|.97 [.92, 1.02]|.96 [.89, 1.03]|

*Note.* Columns are the sets of strata. *VPC* = share of the variance between strata in the model without main effects. *PCV* = additive share: part of the variance between strata that the main effects of the variables explain. Restricted maximum likelihood. Intervals are symmetric, and limits of the *PCV* above 1 have no meaning. SES = socioeconomic status. OTL = opportunity to learn.

**Table S5d**

*Change of c, c′, ab, and a When Strata Are Added, Without and With School Indicators in the Model: Mathematics*

|Change|10|16, immigrant status|16, home language|21|Below zero, all outcomes|
|:---------|--------:|--------:|--------:|--------:|-----:|
|**With weights**||||||
|*c*, without schools|−0.48 [−0.70, −0.27]|−0.45 [−0.67, −0.24]|−0.49 [−0.71, −0.26]|−0.44 [−0.67, −0.21]|24 of 24|
|*c*, with schools|−0.12 [−0.24, 0.00]|−0.06 [−0.19, 0.08]|−0.09 [−0.24, 0.05]|−0.04 [−0.19, 0.12]|10 of 24|
|*c*′, without schools|−0.39 [−0.58, −0.20]|−0.37 [−0.57, −0.17]|−0.41 [−0.62, −0.20]|−0.36 [−0.58, −0.15]|23 of 24|
|*c*′, with schools|−0.07 [−0.19, 0.05]|−0.02 [−0.15, 0.12]|−0.05 [−0.19, 0.10]|0.00 [−0.16, 0.16]|3 of 24|
|*ab*, with schools|−0.05 [−0.09, −0.01]|−0.04 [−0.09, 0.01]|−0.05 [−0.10, 0.01]|−0.04 [−0.09, 0.01]|12 of 24|
|*a*, with schools|−0.015 [−0.027, −0.004]|−0.012 [−0.028, 0.004]|−0.014 [−0.029, 0.002]|−0.011 [−0.026, 0.005]|1 of 4|
|**Without weights**||||||
|*c*, without schools|−0.56 [−0.74, −0.38]|−0.50 [−0.68, −0.33]|−0.53 [−0.71, −0.34]|−0.48 [−0.67, −0.29]|24 of 24|
|*c*, with schools|−0.16 [−0.26, −0.05]|−0.09 [−0.22, 0.03]|−0.12 [−0.25, 0.01]|−0.07 [−0.21, 0.06]|12 of 24|
|*c*′, without schools|−0.45 [−0.60, −0.29]|−0.40 [−0.56, −0.24]|−0.43 [−0.60, −0.26]|−0.38 [−0.55, −0.21]|24 of 24|
|*c*′, with schools|−0.11 [−0.22, −0.01]|−0.06 [−0.18, 0.06]|−0.08 [−0.20, 0.04]|−0.04 [−0.17, 0.09]|9 of 24|
|*ab*, with schools|−0.04 [−0.08, 0.00]|−0.03 [−0.08, 0.01]|−0.04 [−0.08, 0.01]|−0.04 [−0.08, 0.01]|12 of 24|
|*a*, with schools|−0.012 [−0.023, −0.002]|−0.009 [−0.023, 0.005]|−0.011 [−0.024, 0.002]|−0.010 [−0.024, 0.003]|1 of 4|

*Note.* Slope with stratum indicators minus slope without them. The last column counts the intervals below zero for all outcomes and sets. The slope *a* does not involve achievement, so it has four results. The changes of *ab* and *a* without schools are in Table 6 of the report. A limit shown as 0.00 can lie on either side of zero. The difference between the changes with and without schools has an interval that excludes zero in all 48 comparisons of *c* and *c*′, with and without student weights.

**Figure S1**

*Variance Between Strata, Additive Share, and Explained Share, Without Student Weights*

![Figure S1](../results/figures/figure_S1_shares_without_weights.png)

*Note.* See the note to Figure 2 of the report.

**Figure S2**

*Paths Within and Between Strata for Mathematics, Without Student Weights*

![Figure S2](../results/figures/figure_S2_paths_without_weights.png)

*Note.* See the note to Figure 3 of the report. The widened intervals use factors from a simulation with student weights.

**Figure S3**

*Paths Within and Between Strata for All Outcomes, With Student Weights*

![Figure S3](../results/figures/figure_S3_paths_all_outcomes.png)

*Note.* See the note to Figure 3 of the report. Each panel has its own scale.

**Figure S4**

*Paths Within and Between Strata for All Outcomes, Without Student Weights*

![Figure S4](../results/figures/figure_S4_paths_all_outcomes_without_weights.png)

*Note.* See the note to Figure S2. Each panel has its own scale.

## S6 Programs and Settings

**Agreement.** Table S6 compares the programs on the same data. For the variance models (512 per program), the *VPC* and *PCV* of MAIHDA and lavaan, averaged over the five plausible values, agree with those of the R code of this study within .0001, and those of Mplus within .0033. For the SEM and the path model, the estimates of lavaan and Mplus differ by at most .038 of a standard error. The replicate standard errors, compared for the SEM of mathematics with 10 strata and student weights, differ by at most 0.14%.

**Settings.** The following settings are needed to reproduce the results.

- *Weights.* Student weights have a mean of 1 and are not rescaled within strata. In lavaan, this is `sampling_weights_scaling = "none"`. A stratum has a weight of 1.
- *lavaan.* Version 0.7-4 or later, `missing = "ml"`, and `fixed_x = FALSE` for the SEM and `TRUE` for the path model.
- *MAIHDA.* One outcome at a time, with ML in the weighted models. Intervals require a separate fit for each replicate weight.
- *Mplus.* `CONVERGENCE = 1e-9` and `MCONVERGENCE = 1e-9` for the variance models. With the default criteria, the variance between strata in the models without main effects was up to 1.8% larger on average over the five plausible values.
- *Replicate weights and plausible values.* Each replicate and each plausible value is a separate fit.
- *OTL and achievement.* The two equations are estimated jointly. Two separate mixed models do not reproduce the path model.
- *Variances of zero.* In 71 of 256 ML models with main effects, the estimate of the remaining variance is zero in MAIHDA and in the R code of this study. In lavaan, 68 of these 71 models did not converge, and 3 gave a variance at or below zero. In Mplus, 15 of these 71 models did not end normally.

**Table S6**

*Comparison of the Programs*

*Panel A. Variance between strata, with student weights*

|Strata|Variable|*VPC*, own code|*VPC*, MAIHDA|*VPC*, lavaan|*VPC*, Mplus|*PCV*, own code|*PCV*, MAIHDA|*PCV*, lavaan|*PCV*, Mplus|
|:---|:---|---:|---:|---:|---:|---:|---:|---:|---:|
|10|SES|.121|.121|.121|.121|1.000|1.000|1.000|1.000|
|10|OTL|.081|.081|.081|.081|1.000|1.000|1.000|.997|
|10|Mathematics|.215|.215|.215|.215|.997|.997|.997|.997|
|16, immigrant status|SES|.154|.154|.154|.154|.840|.840|.840|.840|
|16, immigrant status|OTL|.098|.098|.098|.098|.935|.935|.935|.935|
|16, immigrant status|Mathematics|.188|.188|.188|.188|.969|.969|.969|.969|
|16, home language|SES|.185|.185|.185|.185|1.000|1.000|1.000|.999|
|16, home language|OTL|.088|.088|.088|.088|1.000|1.000|1.000|.998|
|16, home language|Mathematics|.211|.211|.211|.211|.995|.995|.995|.995|
|21|SES|.207|.207|.207|.207|.835|.835|.835|.835|
|21|OTL|.091|.091|.091|.091|1.000|1.000|1.000|.997|
|21|Mathematics|.206|.206|.206|.206|.989|.989|.989|.989|

*Panel B. Variance between strata, without student weights*

|Strata|Variable|*VPC*, own code|*VPC*, MAIHDA|*VPC*, lavaan|*VPC*, Mplus|*PCV*, own code|*PCV*, MAIHDA|*PCV*, lavaan|*PCV*, Mplus|
|:---|:---|---:|---:|---:|---:|---:|---:|---:|---:|
|10|SES|.130|.130|.130|.130|1.000|1.000|1.000|1.000|
|10|OTL|.081|.081|.081|.081|1.000|1.000|1.000|.999|
|10|Mathematics|.214|.214|.214|.214|.999|.999|.999|.999|
|16, immigrant status|SES|.164|.164|.164|.164|.863|.863|.863|.863|
|16, immigrant status|OTL|.079|.079|.079|.079|1.000|1.000|1.000|.998|
|16, immigrant status|Mathematics|.184|.184|.184|.184|.982|.982|.982|.982|
|16, home language|SES|.190|.190|.190|.190|1.000|1.000|1.000|.999|
|16, home language|OTL|.082|.082|.082|.082|1.000|1.000|1.000|.999|
|16, home language|Mathematics|.207|.207|.207|.207|.998|.998|.998|.998|
|21|SES|.215|.215|.215|.215|.887|.887|.887|.887|
|21|OTL|.089|.089|.089|.089|1.000|1.000|1.000|.998|
|21|Mathematics|.204|.204|.204|.204|.993|.993|.993|.993|

*Panel C. SEM for mathematics, with student weights*

|Quantity|10 strata, lavaan|10 strata, Mplus|21 strata, lavaan|21 strata, Mplus|
|:---|---:|---:|---:|---:|
|*a* within|0.218|0.218|0.213|0.213|
|*b* within|3.531|3.531|3.505|3.505|
|*ab* within|0.771|0.770|0.747|0.746|
|*c*′ within|2.425|2.425|2.423|2.423|
|*c* within|3.195|3.195|3.169|3.169|
|*a* between|0.516|0.516|0.445|0.445|
|*b* between|8.415|8.416|8.494|8.488|
|*ab* between|4.340|4.341|3.780|3.779|
|*c*′ between|3.847|3.846|1.495|1.497|
|*c* between|8.187|8.188|5.275|5.275|
|Explained share between, OTL (adjusted)|0.284|0.284|0.381|0.381|
|Explained share between, achievement (adjusted)|0.519|0.519|0.543|0.543|

*Panel D. SEM for mathematics, without student weights*

|Quantity|10 strata, lavaan|10 strata, Mplus|21 strata, lavaan|21 strata, Mplus|
|:---|---:|---:|---:|---:|
|*a* within|0.214|0.214|0.208|0.208|
|*b* within|3.605|3.605|3.563|3.563|
|*ab* within|0.773|0.773|0.740|0.740|
|*c*′ within|2.365|2.365|2.404|2.404|
|*c* within|3.138|3.138|3.145|3.144|
|*a* between|0.523|0.523|0.452|0.452|
|*b* between|8.300|8.302|8.871|8.851|
|*ab* between|4.341|4.342|4.011|4.006|
|*c*′ between|4.013|4.012|1.563|1.569|
|*c* between|8.354|8.354|5.575|5.576|
|Explained share between, OTL (adjusted)|0.368|0.369|0.469|0.469|
|Explained share between, achievement (adjusted)|0.557|0.557|0.579|0.578|

*Note.* Maximum likelihood in all programs, so *PCV* is larger than in Table 3 (restricted maximum likelihood). Means over five plausible values. Own code = the R code of this repository. MAIHDA uses WeMix with weights and lme4 without weights. It fits models for one outcome, so it has no entries in Panels C and D. Mplus: strict convergence criteria for the variance models. Mplus prints its path estimates with three decimals.

## S7 Measurement Error in SES

Random error in SES flattens the slope within strata more than the slope across stratum means, because errors partly cancel in a mean. Part of a decrease of *c* can therefore result from measurement error. Table S7 repeats the test of the change of *c* with SES corrected for an assumed reliability *r* within strata. With the sums of Section S1, the corrected slopes are

```math
c_w = \frac{W_{XY}}{r\,W_{XX}}, \qquad c_{pool} = \frac{T_{XY}}{T_{XX} - (1 - r)\,W_{XX}\,d_T/d_W}. \qquad (\text{S2})
```

In Equation S2, the factors *d*<sub>W</sub> and *d*<sub>T</sub> are the degrees of freedom of the two weighted sums of squares,

```math
d_W = \sum_s \Bigl( W_s - \frac{\sum_{i \in s} w_i^2}{W_s} \Bigr), \qquad d_T = \sum_i w_i - \frac{\sum_i w_i^2}{\sum_i w_i}, \qquad (\text{S3})
```

where *W*<sub>s</sub> is the sum of the weights in stratum *s*. Their ratio is 1.003 to 1.008 in the four sets. The correction assumes that the errors are independent across students, have the same variance for all students, and are unrelated to SES, achievement, and the weights.

**Table S7**

*Change of* c *When Strata Are Added, by Assumed Reliability of SES*

|Reliability of SES within strata|Change of *c*, mathematics, 10 strata|10|16, immigrant status|16, home language|21|All (of 24)|
|:-------|---------:|---:|----:|----:|---:|---:|
|1.00 (no error)|−0.48 [−0.70, −0.27]|6|6|6|6|24|
|.90|−0.46 [−0.70, −0.23]|6|6|6|6|24|
|.85|−0.45 [−0.69, −0.20]|6|6|6|5|23|
|.80|−0.42 [−0.67, −0.17]|6|4|5|4|19|
|.75|−0.39 [−0.65, −0.12]|5|4|5|3|17|
|.70|−0.34 [−0.62, −0.07]|4|2|4|2|12|

*Note.* With student weights, students with an OTL value. The last five columns count the intervals below zero, of 6 outcomes for each set of strata.
