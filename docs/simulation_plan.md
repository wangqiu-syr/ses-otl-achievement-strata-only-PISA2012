# Plan of the Simulation

This plan was written before any model of the simulation was fitted. The results of both models for the real data were known. One setting was changed after a test with two data sets per number of strata and before the full run (see "Change before the full run"). This is an edited copy: the values below are those of the full run, and the wording was shortened. The rules for scoring and interpretation are unchanged.

## Aims

1. Do the 95% intervals from the replicate weights cover the true values of PM3 (observed stratum means) and SEM3 (latent stratum means) with 10 and with 21 strata?
2. Are the estimates biased, and are the standard errors of the right size?

SEM3 is the main model. The main quantities are IND, c' and c between strata, and delta-IND. All others are secondary.

## Data-Generating Mechanism

| | J = 10 | J = 21 |
|---|---|---|
| Strata | Gender x race/ethnicity (5) | + immigrant status + home language |
| Stratum shares | Real file | Real file |
| Share of SES between schools: target / reached | .264 / .269 | .264 / .262 |
| Share of SES between strata: target / reached | .165 / .176 | .199 / .199 |
| Overlap of schools and strata: target / reached | .71 / .708 | .669 / .669 |

- **Fixed over data sets:** the strata, with their shares, SES means and residuals.
- **Drawn for each data set:** 160 schools with real school sizes (4,975 students), the stratum of each student, SES, OTL, achievement, sampling weights, and 35% of OTL missing completely at random.
- **Replicate weights:** 80 Fay replicates (k = .5) from 80 pairs of schools.
- The paths come from a cross-classified model of the same data for mathematics.

Variance partition coefficients of the strata, 60 generated data sets against the real data (mathematics):

| | J = 10: generated / real | J = 21: generated / real |
|---|---|---|
| SES | .23 / .13 | .21 / .22 |
| OTL | .12 / .09 | .11 / .10 |
| Achievement | .24 / .23 | .21 / .21 |

At J = 21 the smallest stratum has 11 to 31 students, 7 to 21 of them with OTL. All 21 strata are kept, so the cell rule of the real analysis is not applied.

## Estimands

The true values are the values of the models in a very large population with the same fixed strata: means over 20 populations of 48,000 schools.

- **Between strata:** least squares on the J stratum means. Each stratum counts once.
- **Within strata:** least squares on the deviations of students from their stratum means. Each student counts once.
- c = ab + c', PM = ab / c, delta = between minus within.

The true values are the same for PM3 and SEM3. The models differ in how they treat the sampling error of a stratum mean, and this error disappears when strata are very large.

| Between strata | a | b | c' | c | IND | PM | delta-IND | delta-PM |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| J = 10 | .444 | 5.50 | 4.21 | 6.66 | 2.45 | .368 | 1.63 | .105 |
| J = 21 | .449 | 5.49 | 4.28 | 6.75 | 2.47 | .365 | 1.66 | .104 |

## Methods

PM3 and SEM3 with the Mplus model text of the real analysis: TYPE = TWOLEVEL, MLR, full information maximum likelihood for OTL, student weight, level-2 weight of 1. In PM3 the stratum means are computed again with each replicate weight. Both models use the same data sets. The variance is the sum of the 80 squared deviations divided by 20. The interval is the estimate +/- 1.96 SE.

120 data sets for each J give a Monte Carlo standard error (MCSE) of .020 for a coverage of .95. In total 2 x 2 x 120 x 81 = 38,880 fits.

## Performance Measures

| Measure | Limit | MCSE |
|---|---|---|
| Coverage of the 95% interval | Adequate from .925 to .975 | .020 |
| Mean SE / SD of the estimates | Adequate from .90 to 1.10 | About .065 |
| Bias | Acceptable up to half an SD of the estimates | SD / 11 |
| Share of intervals above zero | Reported, no limit | Up to .046 |

If the true coverage is .95, about 1 in 10 results falls below .925 by chance. A fit that does not end normally is not used. A data set needs its base fit and at least 40 of the 80 replicates. Standard errors from MLR are scored for comparison only.

## Rules for the Real Results

The rules apply to each quantity and model separately. Results at J = 10 apply to the set of 10 strata, and results at J = 21 to the sets of 21 and 23. For the two sets of 16, the less favorable result applies.

1. **Coverage of .925 or higher:** the real intervals are read as they are. If coverage is above .975, the text says that they are wide.
2. **Coverage below .925:** each real interval is widened by a factor, and both intervals are reported. The factor is the 95th percentile of |estimate - true value| / SE, divided by 1.96, and never below 1. A result counts as above zero only if the widened interval is above zero.
3. **Coverage below .90 for a main quantity of SEM3:** the abstract and the conclusions state that the intervals are too narrow.
4. **Bias above the limit:** its direction and size are reported beside the real estimate, which is not corrected.
5. **One model adequate and the other not:** SEM3 stays the main model, and the difference is reported.

## Seeds

Data set r of J strata: 21,000,000 + 10,000 x J + r, with r = 1 to 120. Fixed strata: 20,261,209 + J. True values: 1 to 20.

## Change Before the Full Run

The variance of achievement between strata that SES and OTL do not explain was changed from 12.993 to 7.1. The fits for mathematics in the real data give 7.0 to 7.3. The test had shown the difference. Two data sets per number of strata give no information on bias or coverage, so the choice does not rest on them. This value was therefore taken from the results of PM3 and SEM3, and all other paths and variances were not. The true values between strata changed by less than .01.

## Analysis Added After the Results

The true value counts each stratum once. Two-level maximum likelihood gives less weight to small strata, so SEM3 aims at a different value when strata are small. `R/11_simulation_second_target.R` computes that value. It was added after the results were known, it does not replace the true value, and no factor was computed from it.

## Limits

- One outcome on the scale of mathematics and no plausible values.
- The true effects are smaller than the real estimates, so the share of intervals above zero is not the power of the real analysis.
- No setting has a true effect of zero or a direct path near zero.
- The sampling weights are unrelated to the outcome, and OTL is missing completely at random.
- One set of fixed strata for each J. The intervals do not cover a sampling of strata.
- SES differs more between the 10 generated strata than between the 10 real strata.
- At J = 21 the generated files have 4,975 students and the real set has 4,614.
