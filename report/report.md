# One Sample, Different Strata: MAIHDA, Path Models, and Structural Equation Models of Socioeconomic Status, Opportunity to Learn, and Achievement in US PISA 2012

[Qiu Wang](https://orcid.org/0000-0003-1635-8050) (Syracuse University) · Version 1.0.1 · January 2027 · Code and results: https://doi.org/10.5281/zenodo.25858569

## Abstract

Multilevel analysis of individual heterogeneity and discriminatory accuracy (MAIHDA) quantifies how much of the variance in an outcome lies between intersectional strata. This study extends MAIHDA to the associations among socioeconomic status (SES), opportunity to learn (OTL), and achievement. Students in the US sample of the 2012 Programme for International Student Assessment (PISA) were divided into 10, 16, or 21 strata by gender, race/ethnicity, immigrant status, and home language. MAIHDA estimated the variance between strata, and path models and structural equation models estimated the pathways within and between strata for six outcomes. A simulation assessed the confidence intervals, and those with low coverage were widened. With student weights, strata accounted for 17% to 23% of achievement variance, and main effects explained 89% to 98% of this between-stratum variance. The indirect association of SES with achievement through OTL was positive and statistically significant within strata in every estimate and between strata in most. It was larger between strata in every estimate, but the evidence for this difference was limited, weaker with student weights than without them, and dependent on a few small strata. In a model without schools, adding strata reduced the slope of achievement on SES by 9% to 19% with student weights, and main effects accounted for almost all of this decrease. Finer strata accounted for more of the variance in SES (22% with 21 strata, 13% with 10), but in the simulation the intervals for the indirect association between strata were adequate with 10 strata and too narrow with 21. Research on SES, OTL, and achievement should distinguish pathways within and between strata and report how strata are defined and how estimates depend on their number and size. These findings are associational. The code and summary results are public in a software archive.

*Keywords:* socioeconomic status, opportunity to learn, achievement, intersectional strata, MAIHDA, multilevel mediation, structural equation modeling, survey weights, PISA 2012

## 1 Introduction

Students differ simultaneously across multiple social characteristics. Intersectional research examines the groups formed when these characteristics are combined. Two questions follow: How large are the differences between these groups, and how are learning conditions linked to achievement within and between them? The first question has an established multilevel framework, whereas the second has received less attention.

This study examines the triangle of socioeconomic status (SES), opportunity to learn (OTL), and achievement. SES is associated with OTL, OTL is associated with achievement, and SES may also have a direct association with achievement. Schmidt et al. (2015) estimated this pathway structure across countries using data from the Programme for International Student Assessment (PISA) 2012, and Zhang and Wang (2020) examined it using data from the Trends in International Mathematics and Science Study. Wang and Zhang (2026a, 2026c) studied US PISA 2012 data with students nested in schools, and the indirect association through OTL was larger between schools than within schools (Wang & Zhang, 2026c). These studies grouped students by country or school. Students also belong to demographic groups, however, and the associations among SES, OTL, and achievement may differ within and between intersectional strata.

Multilevel analysis of individual heterogeneity and discriminatory accuracy (MAIHDA) treats intersectional strata as the second level of a multilevel model (Evans et al., 2018; Merlo, 2018). It estimates both the share of an outcome's variance that lies between strata and the share of this between-stratum variance explained by the main effects of the defining characteristics, which is called the *additive share*. Keller et al. (2023) applied MAIHDA to the German PISA 2018 sample. Forty strata accounted for 15.9% of the variance in reading, and main effects explained 91.1% of that between-stratum variance. Published studies commonly report additive shares above 80% (Evans, Borrell, et al., 2024). MAIHDA is descriptive, so its results do not support causal interpretations (Bennett et al., 2026).

Three gaps remain. First, MAIHDA has primarily been used to describe a single outcome. The MAIHDA tutorial states that the framework had not been developed or applied to investigate mediation (Evans, Leckie, et al., 2024). Second, multilevel mediation models distinguish indirect effects within groups from indirect effects between groups (Preacher et al., 2010; Zhang et al., 2009), but they have typically been illustrated with groups such as classes and teams. In work reviewed by Preacher et al. (2010, p. 223), bias increased substantially with fewer than 20 groups. Demographic strata are often fewer than 20 and are fixed by the variables used to define them. Third, prior work has examined how the definition of the strata affects variance shares, whereas its effect on estimated pathways has received little attention. Humbert (2024) compared 255 combinations of eight characteristics and found no relationship between the number of strata and the between-stratum variance share.

The choice of strata matters because a survey contains a fixed number of students. Adding characteristics divides the same students into more and smaller strata. This study divides one sample into 10, 16, or 21 intersectional strata and uses two complementary approaches. The first is MAIHDA, and the second is a path model or structural equation model with pathways estimated within and between strata. The approaches share a common index: the share of variance between strata. The study examines what each approach contributes, how the slopes of pooled students change when strata are added, and how the information and the certainty of the results change as strata become finer.

## 2 Method

### 2.1 Research Questions and Hypotheses

RQ1 asks how much of the variance in SES, OTL, and achievement lies between intersectional strata, how much of this variance is additive, and whether the two approaches yield the same answer. RQ2 asks whether the pathways in the SES–OTL–achievement triangle within strata differ from those between strata. RQ3 asks how the slopes of pooled students change when strata are added. RQ4 asks how the information and the certainty of these results change when the same students are divided into 10, 16, or 21 strata. *Information* refers to the variance shares that the strata describe, and *certainty* refers to the width and the coverage of the intervals. Table 1 lists the hypotheses.

**Table 1**

*Hypotheses and the Results That Count as Support*

|Hypothesis|Statement|Result that counts as support|
|:-----|:-----------------|:-------------|
|H1a (RQ1)|SES, OTL, and achievement vary between strata|Interval of the *VPC* above zero|
|H1b (RQ1)|The differences between strata are mostly additive|Lower limit of the *PCV* above .50, and interval of the remaining *VPC* includes zero|
|H2a (RQ2)|The indirect effect is positive within strata and between strata|Interval of *IND* above zero|
|H2b (RQ2)|The indirect effect is larger between strata than within strata|Interval of Δ*IND* above zero|
|H2c (RQ2)|The proportion mediated is larger between strata than within strata|Interval of Δ*PM* above zero|
|H3a (RQ3)|The total slope *c* and the direct slope *c*′ become smaller when strata are added to the one-level model without schools|Interval of the change below zero|
|H3b (RQ3)|The slope *a* and the indirect effect *ab* become smaller in the same model|Interval of the change below zero|
|H4 (RQ4)|The answers hold across the four sets of strata|Same sign of the estimate, and same conclusion from the interval|

*Note.* Intervals are 95% confidence intervals. The hypotheses were written after results from the same data were known (Wang & Zhang, 2026a, 2026c) and were not preregistered. The single paths (RQ2) and the change in *b* (RQ3) have no hypothesis and are reported descriptively. *Strong* = at least 90% of the intervals meet the criterion after the widening of Section 2.7. *Moderate* = at least 90% meet it as computed and at least half after widening. *Partial* = all intervals meet it in some sets of strata and not in others, or more than half but fewer than 90% meet it. *Weak* = the estimates have the expected sign, no set meets the criterion in full, and at most half of the intervals meet it. *VPC* = variance partition coefficient. *PCV* = proportional change in variance. *IND* = indirect effect. *PM* = proportion mediated. Δ = between strata minus within strata. SES = socioeconomic status. OTL = opportunity to learn. Other tables and figures use the same abbreviations.

### 2.2 Data and Measures

The public US PISA 2012 file includes 4,978 students in 162 schools (Organisation for Economic Co-operation and Development [OECD], 2014). *SES* is the average of at least two of three standardized components: highest parental education, books at home, and home possessions. The resulting measure is standardized with student weights to have a mean of 0 and a standard deviation of 1. *OTL* is the PISA index of familiarity with mathematical concepts (variable FAMCONC), adjusted for overclaiming of fictitious concepts. Approximately 36% of students lack an OTL value, mainly because the OTL questions belonged to a rotated questionnaire. PISA 2012 does not provide an OTL measure for science or reading, so the mathematics index serves as the mediator for all outcomes, as in earlier analyses (Wang & Zhang, 2026b, 2026c). *Achievement* is measured in six domains: mathematics, reading, science, digital reading, computer-based mathematics, and problem solving. Each domain includes five plausible values (OECD, 2014), which are divided by 10 so that a slope of 1 represents 10 PISA points.

### 2.3 Strata

Strata are the groups formed by crossing demographic variables (Evans, Leckie, et al., 2024). Four variables were available: gender; race/ethnicity (White, Black, Hispanic, Asian, and multiracial or other); immigrant status (native, or immigrant of the first or second generation); and home language (English or another language). Table 2 presents the four sets of strata. A stratum was retained if at least 10 of its students had valid SES and OTL values. Because the number of students is fixed by the file, each added variable divides nearly the same sample into more and smaller strata. The sets represent different definitions of the strata rather than a single series in which only the number of strata changes.

**Table 2**

*Sets of Intersectional Strata and Samples*

|Variables that define the strata|Strata|Students|Students with OTL|Smallest stratum|Smallest stratum, students with OTL|
|:------------------|---:|----:|----:|----:|------:|
|Gender, race/ethnicity|10|4,905|3,189|113|73|
|Gender, race/ethnicity, immigrant status|16|4,751|3,091|24|13|
|Gender, race/ethnicity, home language|16|4,800|3,123|17|10|
|Gender, race/ethnicity, immigrant status, home language|21|4,614|3,009|23|10|

*Note.* Students have a value of SES. Each set includes the students of its retained strata. The two-level models use the students in the third column, and the one-level models use those in the fourth. The variance models use all students in these strata with a value of the variable (in the order of the rows, 4,911, 4,752, 4,804, and 4,615 for achievement, and 3,191, 3,092, 3,125, and 3,010 for OTL).

Supplement S3 compares further definitions: 23 strata that separate the multiracial group from the other group, and all 39 or 45 strata that contain students, without the minimum of 10.

### 2.4 Approach 1: Variance Between Strata

The first approach is MAIHDA. For each variable, a random-intercept model places student *i* in stratum *s*:

```math
y_{is} = \beta_0 + u_s + e_{is}, \qquad u_s \sim N(0, \tau^2), \quad e_{is} \sim N(0, \sigma^2). \qquad (1)
```

A second model adds to Equation 1 the main effects of the variables that define the strata. The variance partition coefficient (*VPC*) is the share of variance lying between strata. The proportional change in variance (*PCV*) is the portion of between-stratum variance explained by these main effects (Evans, Leckie, et al., 2024):

```math
VPC = \frac{\tau_1^2}{\tau_1^2 + \sigma_1^2}, \qquad PCV = \frac{\tau_1^2 - \tau_2^2}{\tau_1^2}. \qquad (2)
```

Subscripts 1 and 2 denote models without and with main effects, respectively. A *PCV* near 1 indicates that differences between strata are largely additive. This quantity is the additive share. The *remaining VPC* is the variance partition coefficient from the model with main effects. If the means of strata of equal size varied at random, without a systematic additive pattern, the expected *PCV* under maximum likelihood (ML) would still be approximately .56 with 10 strata, .40 with 16, and .35 with 21, because the main effects absorb degrees of freedom between strata (Supplement S1). Restricted maximum likelihood (REML) corrects for these degrees of freedom and is therefore used to evaluate H1a and H1b.

### 2.5 Approach 2: Paths Within and Between Strata

The second approach is a two-level mediation model with students at level 1 and strata at level 2 (Figure 1; Preacher et al., 2010). It has two versions. The *structural equation model* (SEM) uses latent stratum means (Lüdtke et al., 2008). For SES (*X*), OTL (*M*), and achievement (*Y*), it is

```math
\begin{gathered}
M_{is} = \mu^{M}_{s} + a_W (X_{is} - \mu^{X}_{s}) + e^{M}_{is}, \cr
Y_{is} = \mu^{Y}_{s} + b_W (M_{is} - \mu^{M}_{s}) + c'_W (X_{is} - \mu^{X}_{s}) + e^{Y}_{is},
\end{gathered} \qquad (3)
```

```math
\begin{gathered}
\mu^{M}_{s} = \alpha^{M} + a_B\, \mu^{X}_{s} + \zeta^{M}_{s}, \cr
\mu^{Y}_{s} = \alpha^{Y} + b_B\, \mu^{M}_{s} + c'_B\, \mu^{X}_{s} + \zeta^{Y}_{s}.
\end{gathered} \qquad (4)
```

In Equations 3 and 4, μ denotes a latent stratum mean, α an intercept, and *e* and ζ residual terms. The subscripts W and B denote paths within and between strata. A latent mean accounts for sampling error in the stratum mean but not for measurement error in students' SES or OTL values. The *path model* replaces the latent means of SES and OTL with observed weighted means and includes both the deviations and the means as predictors (Zhang et al., 2009). The stratum mean of achievement remains latent. At each level *k* = W, B, the quantities of interest are

```math
\begin{gathered}
IND_k = a_k b_k, \qquad c_k = c'_k + a_k b_k, \qquad PM_k = \frac{IND_k}{c_k}, \cr
\Delta IND = IND_B - IND_W, \qquad \Delta PM = PM_B - PM_W.
\end{gathered} \qquad (5)
```

**Figure 1**

*Two-Level Mediation Model of Students in Strata*

![Figure 1](../results/figures/figure1_path_model.png)

*Note.* The SEM is shown. In the path model, observed stratum means replace the latent means of SES and OTL. Ellipses are latent stratum means and rectangles are observed variables. Gray = within strata, green = between strata.

The SEM is the primary model. The path model serves as a robustness check based on the observed stratum means of SES and OTL. Both approaches share the *VPC* because the two-level model also separates each variable into within-stratum and between-stratum components. They describe the between-stratum variance in different ways. The additive share indicates how much of this variance the demographic variables explain as main effects. The *explained share* is the proportion of the between-stratum variance that SES explains for OTL, and that SES and OTL together explain for achievement. Because the explained share is an *R*² calculated from only 10 to 21 stratum means, the adjusted value is reported. When the direct path is negative and the indirect and total effects are positive, the proportion mediated exceeds 1 and is not a share. It should therefore be interpreted together with *IND* and *c*′. Neither model includes school variables, so a within-stratum path is not equivalent to a within-school path (as in Wang & Zhang, 2026c). The indirect effect represents an association, not a causal effect.

### 2.6 Change of the Slopes When Strata Are Added

RQ3 compares two one-level models, both without school variables. The pooled model regresses OTL on SES, and achievement on SES and OTL. The total slope *c* comes from the regression of achievement on SES alone. The second model adds an indicator variable for each stratum, so its slopes are within-stratum slopes. This is the within, or fixed-effects, estimator (Mundlak, 1978, p. 75). A third model replaces the stratum indicators with the main effects of the demographic variables and indicates how much of the change is additive. All three models are fitted by least squares, with and without student weights. For a model with one predictor, the change can be expressed exactly. Let *w*<sub>i</sub> denote the student weight, *W*<sub>s</sub> the sum of weights in stratum *s*, and *x̄*<sub>s</sub> and *x̄* the weighted stratum and overall means of SES. The share of SES variation lying between strata is

```math
\eta^2 = \frac{\sum_s W_s (\bar{x}_s - \bar{x})^2}{\sum_i w_i (x_i - \bar{x})^2}. \qquad (6)
```

Let *c*<sub>w</sub> denote the within-stratum slope, *c*<sub>S</sub> the slope across stratum means weighted by *W*<sub>s</sub>, and *c*<sub>pool</sub> the pooled slope. Then

```math
c_{pool} = (1 - \eta^2)\, c_w + \eta^2 c_S, \qquad c_w - c_{pool} = -\eta^2 (c_S - c_w). \qquad (7)
```

The same form applies to *a*. The pooled slope is therefore a weighted combination of the slope within strata and the slope across strata. Mundlak (1978, pp. 74–75) expressed pooled least-squares slopes in this form using a weight matrix and showed that they are generally biased for within-group slopes when group effects are related to the predictors. A slope decreases when strata differ in SES and the slope across strata is steeper than the slope within strata. The relevant weight is η², not the *VPC*, because η² weights strata by size. For *b* and *c*′, the weights are matrices, and the change in *ab* equals the change in *c* minus the change in *c*′ (Supplement S1). The slopes *a*<sub>w</sub> and *c*<sub>w</sub> are estimated from the students with an OTL value. They are not identical to *a*<sub>W</sub> and *c*<sub>W</sub> from the SEM, which uses all students. In Equation 7, each student counts by the student weight, so the one-level slopes describe students. In Equation 4, each stratum has approximately the same weight, with less weight for small strata, so the between-stratum paths of the SEM describe strata.

### 2.7 Weights, Intervals, and Simulation

Results with student weights describe the US student population, whereas results without weights describe the sample. Standard errors use PISA's 80 replicate weights, which follow Fay's method with a factor of .5 (OECD, 2014). The sampling variance of an estimate θ is

```math
Var(\hat{\theta}) = \frac{1}{20} \sum_{r=1}^{80} (\hat{\theta}_r - \hat{\theta})^2. \qquad (8)
```

Without student weights, each replicate retains only the ratio of the replicate weight to the final weight. Differences, products, and ratios were calculated within each replicate and plausible value, and the estimates and the variances from Equation 8 were combined across the five plausible values using Rubin's (1987) rules. Strata are treated as fixed. The intervals therefore account for the sampling of schools and students but not for a sampling of strata.

A simulation examined whether these intervals remain accurate with few strata. Supplement S2 reports it using the ADEMP structure: aims, data-generating mechanism, estimands, methods, and performance measures (Morris et al., 2019; Siepe et al., 2024). The SEM and the path model were estimated with student and replicate weights in 120 generated datasets with 10 strata and 120 with 21 strata. Coverage between .925 and .975 was considered adequate. For quantities with lower coverage, the intervals in the PISA data were widened by a factor from the simulation, and both intervals are reported, as computed (before widening) and after widening. For the two sets of 16 strata, the less favorable of the two simulated results applies. For estimates without weights, the widening factors are approximations.

### 2.8 Programs and Settings

The variance models were estimated with R code written for this study (R 4.5.1, REML and ML) and with the R package MAIHDA 0.3.1 (Bulut, 2026), which uses WeMix 4.0.3 for weighted models (Bailey et al., 2023). The SEM and the path model were estimated in Mplus 9.1 (Muthén & Muthén, 1998–2017) and in the R package lavaan 0.7-4 (Rosseel, 2012), using ML and a weight of 1 for each stratum. Full-information maximum likelihood retained students without an OTL value. Student weights were scaled to a mean of 1 because unscaled weights affect between-stratum estimates. Supplement S6 provides the settings and the program comparisons.

### 2.9 Sensitivity Analyses

Two analyses examined how sensitive the between-stratum paths are to the strata. Both used least squares on weighted stratum means and students with an OTL value. The first weighted strata by size instead of equally. The second omitted one race/ethnicity group at a time to examine how strongly the results depend on single groups. This analysis examines influence and does not imply that any group should be excluded. A third analysis repeated the test of the change in *c*, assuming a within-stratum reliability of SES between .70 and .90 (Supplement S7).

## 3 Results

### 3.1 Variance Between Strata (RQ1)

SES, OTL, and achievement all vary between strata (Table 3 and Figure 2). The *VPC* (Equation 2) is above zero for all eight variables in all four sets of strata, with and without student weights. With weights, the *VPC* ranges from .13 to .22 for SES, .09 to .10 for OTL, and .17 to .23 for achievement.

**Table 3**

*Variance Between Strata and Its Additive Share*

|Variable|10|16, immigrant status|16, home language|21|
|:--------|--------:|--------:|--------:|--------:|
|***VPC*, with weights**|||||
|SES|.13 [.10, .17]|.16 [.12, .21]|.20 [.14, .25]|.22 [.16, .27]|
|OTL|.09 [.03, .15]|.10 [.04, .17]|.09 [.03, .16]|.10 [.03, .16]|
|Mathematics|.23 [.19, .28]|.20 [.15, .25]|.22 [.17, .28]|.21 [.16, .27]|
|Six outcomes, range|.19 to .23|.17 to .20|.18 to .22|.17 to .21|
|***VPC*, without weights**|||||
|SES|.14 [.11, .18]|.17 [.14, .21]|.20 [.16, .24]|.22 [.18, .27]|
|OTL|.09 [.03, .15]|.08 [.03, .14]|.09 [.03, .15]|.09 [.03, .16]|
|Mathematics|.23 [.19, .28]|.19 [.15, .24]|.22 [.16, .27]|.21 [.16, .27]|
|Six outcomes, range|.19 to .23|.16 to .19|.17 to .22|.16 to .21|
|***PCV*, with weights**|||||
|SES|1.00 [.95, 1.05]|.70 [.53, .87]|.92 [.67, 1.17]|.69 [.52, .87]|
|OTL|.90 [.63, 1.18]|.69 [.26, 1.12]|.94 [.47, 1.41]|.92 [.55, 1.30]|
|Mathematics|.98 [.95, 1.01]|.92 [.80, 1.03]|.98 [.93, 1.03]|.96 [.86, 1.05]|
|Six outcomes, range|.96 to .98|.89 to .96|.95 to .98|.91 to .96|
|***PCV*, without weights**|||||
|SES|1.00 [.97, 1.02]|.74 [.60, .89]|.99 [.83, 1.14]|.77 [.63, .92]|
|OTL|.98 [.87, 1.08]|.93 [.66, 1.19]|.99 [.87, 1.10]|.97 [.72, 1.22]|
|Mathematics|.98 [.95, 1.01]|.94 [.84, 1.04]|.98 [.95, 1.02]|.96 [.89, 1.04]|
|Six outcomes, range|.97 to .99|.91 to .98|.97 to .99|.93 to .97|

*Note.* Estimates with 95% confidence intervals, REML. Columns are the sets of strata. Ranges are the smallest and largest estimates of the six outcomes. Limits of the *PCV* above 1 have no meaning. Supplement S5 gives all outcomes.

Differences in achievement are almost entirely additive. With weights, main effects explain 89% to 98% of between-stratum achievement variance, and the interval for the remaining *VPC* includes zero in all 24 estimates. SES differs from this pattern. Main effects explain nearly all of its between-stratum variance with 10 strata but only approximately 70% in the two sets that include immigrant status, for which the remaining *VPC* is above zero (.055 and .078). The additive share of OTL has wide intervals with weights and meets the criterion in two of four sets, compared with four of four sets without weights. With 10 strata, only four degrees of freedom remain between strata after the main effects, so an additive share near 1 describes these strata and should not be generalized. Definitions with 39 and 45 strata produce similar shares (Supplement S3).

**Figure 2**

*Variance Between Strata, Additive Share, and Explained Share, With Student Weights*

![Figure 2](../results/figures/figure2_shares.png)

*Note.* Estimates with 95% confidence intervals. The explained share is the adjusted *R*² between strata from the SEM: SES explains OTL, and SES and OTL explain achievement. SES has no explained share because it is the predictor. Limits above 1 have no meaning.

The programs of both approaches give the same variance shares for the same model. With ML, the *VPC* and *PCV* estimates from MAIHDA, lavaan, and Mplus, averaged over the plausible values, agree within approximately .003 (Supplement S6). The approaches then add different information about the same between-stratum variance. SES explains 28% to 38% of between-stratum OTL variance, and SES and OTL together explain 36% to 85% of between-stratum achievement variance (Figure 2). Without weights, the ranges are 35% to 47% and 42% to 86% (Supplement S5, Figure S1).

### 3.2 Paths Within and Between Strata (RQ2)

Within strata, students with higher SES report more OTL, and students with more OTL have higher achievement. The indirect effect (*IND*, Equation 5) is above zero in all 24 estimates, with and without weights. With weights, it ranges from 0.62 to 0.83, equivalent to approximately 6 to 8 PISA points per standard deviation of SES and 22% to 26% of the within-stratum total slope.

Between strata, the indirect effect is three to eight times as large as within strata. For mathematics with 10 strata, it is 4.34 [2.35, 6.33] between strata and 0.77 [0.62, 0.92] within strata (Table 4 and Figure 3). With weights, the between-stratum interval is above zero in all 24 estimates before widening and in 16 after widening. Without weights, it is above zero in 24 and 23 estimates, respectively. The difference Δ*IND* is positive in all 24 estimates. Its interval is above zero in 22 estimates with weights (10 after widening) and in 24 without weights (17 after widening). All six outcomes meet the criterion with 10 strata, for which the interval of Δ*IND* is not widened. The estimates of Δ*IND* with and without weights differ by at most 21%.

**Table 4**

*Paths for Pooled Students, Within Strata, and Between Strata: Mathematics*

|Path|Pooled|Within strata|Between strata|
|:-------------|---------:|--------------:|----------------:|
|**10 strata, with weights**||||
|*a*, SES to OTL|0.24 [0.20, 0.28]|0.22 [0.18, 0.25]|0.52 [0.30, 0.73]|
|*b*, OTL to achievement|3.66 [3.27, 4.05]|3.53 [3.19, 3.87]|8.42 [3.84, 12.99]|
|*ab*, indirect|0.87 [0.69, 1.05]|0.77 [0.62, 0.92]|4.34 [2.35, 6.33]|
|*c*′, direct|2.83 [2.52, 3.15]|2.42 [2.18, 2.67] [2.17, 2.68]|3.85 [1.03, 6.66]|
|*c*, total|3.70 [3.36, 4.04]|3.20 [2.93, 3.46] [2.90, 3.49]|8.19 [6.14, 10.24]|
|**21 strata, with weights**||||
|*a*, SES to OTL|0.23 [0.19, 0.27]|0.21 [0.17, 0.25]|0.45 [0.29, 0.60] [0.28, 0.61]|
|*b*, OTL to achievement|3.62 [3.24, 4.01]|3.50 [3.21, 3.80]|8.49 [3.39, 13.59] [1.73, 15.25]|
|*ab*, indirect|0.84 [0.66, 1.02]|0.75 [0.60, 0.89] [0.59, 0.90]|3.78 [1.65, 5.91] [0.14, 7.42]|
|*c*′, direct|2.85 [2.52, 3.17]|2.42 [2.18, 2.67]|1.50 [−0.88, 3.88] [−1.39, 4.39]|
|*c*, total|3.69 [3.33, 4.05]|3.17 [2.89, 3.45]|5.28 [3.81, 6.74] [3.40, 7.16]|
|**10 strata, without weights**||||
|*a*, SES to OTL|0.24 [0.20, 0.27]|0.21 [0.18, 0.25]|0.52 [0.35, 0.69]|
|*b*, OTL to achievement|3.70 [3.39, 4.01]|3.60 [3.34, 3.87]|8.30 [3.52, 13.09]|
|*ab*, indirect|0.87 [0.73, 1.01]|0.77 [0.64, 0.91]|4.34 [2.37, 6.31]|
|*c*′, direct|2.78 [2.49, 3.07]|2.37 [2.13, 2.60] [2.12, 2.61]|4.01 [1.60, 6.43]|
|*c*, total|3.65 [3.33, 3.97]|3.14 [2.88, 3.40] [2.85, 3.42]|8.35 [6.95, 9.76]|
|**21 strata, without weights**||||
|*a*, SES to OTL|0.23 [0.19, 0.27]|0.21 [0.17, 0.24]|0.45 [0.30, 0.60] [0.29, 0.61]|
|*b*, OTL to achievement|3.65 [3.32, 3.97]|3.56 [3.29, 3.84]|8.85 [3.58, 14.13] [1.86, 15.84]|
|*ab*, indirect|0.84 [0.69, 0.99]|0.74 [0.60, 0.88] [0.59, 0.89]|4.01 [2.19, 5.82] [0.91, 7.10]|
|*c*′, direct|2.79 [2.50, 3.09]|2.40 [2.16, 2.65]|1.57 [−0.38, 3.52] [−0.80, 3.94]|
|*c*, total|3.63 [3.31, 3.96]|3.14 [2.87, 3.42]|5.58 [4.41, 6.74] [4.08, 7.07]|

*Note.* Achievement is in PISA points divided by 10. Pooled = one-level regression without strata, students with an OTL value. Within and between = SEM, all students with SES. The first bracket is the 95% confidence interval as computed. The second bracket, where present, is widened by the factor from the simulation. Supplement S5 gives all outcomes and sets.

The single paths show the source of this difference (Table 4, Figure 3, and Supplement S5). The slope of OTL on SES is approximately twice as steep between strata as within them, and the interval for this difference is above zero in all 24 estimates. The slope of achievement on OTL is also steeper between strata in every estimate, but the interval is above zero in only 11 estimates (12 without weights). The total slope *c* is also larger between strata in every estimate, and the interval of the difference is above zero in 22 estimates (24 without weights). For the direct slope *c*′, this interval is above zero in only 1 estimate (2 without weights). The indirect effect accounts for more than half of the difference in the total slope in every estimate except science with 10 strata (41% with and 40% without weights).

**Figure 3**

*Paths Within and Between Strata for Mathematics, With Student Weights*

![Figure 3](../results/figures/figure3_paths.png)

*Note.* SEM estimates with 95% confidence intervals. Thick lines are intervals as computed, and thin lines are widened intervals. *a* = slope of OTL on SES, *b* = slope of achievement on OTL, *ab* = indirect effect, *c*′ = direct slope, *c* = total slope. Achievement is in PISA points divided by 10.

The evidence for a direct path between strata varies by outcome (Supplement S5, Figure S3). With weights, it is above zero for science in all four sets of strata and for mathematics, computer-based mathematics, and problem solving only with 10 strata. For reading and digital reading, it is not distinguishable from zero in any set, and the proportion mediated is correspondingly large (.75 to 1.04). It exceeds 1 for reading with 21 strata, where the estimated direct path is negative. The difference in the proportion mediated is positive in every estimate, with intervals above zero in 12 estimates with weights (8 after widening) and 17 without weights (13 after widening).

The magnitude of the difference depends on which strata are compared and how they are weighted (Table 5). When strata are weighted by size, the interval for Δ*IND* is above zero in 7 of 24 estimates (9 without student weights). When strata are weighted equally and one race/ethnicity group is omitted, the number of intervals above zero ranges from 2 to 24 with student weights, compared with 16 for all strata. The omission of either of two groups with small strata lowers Δ*IND* in all 24 estimates, with and without student weights. The omission of a third group raises most estimates but reduces their precision, so fewer intervals are above zero. For mathematics with 10 strata, Δ*IND* is 3.56 [1.49, 5.62] with all strata and between 0.96 and 6.30 when one group is omitted (Supplement S4). The larger between-stratum indirect effect thus depends on a few small strata, and it is not established when strata are weighted by their number of students.

**Table 5**

*Number of Estimates (of 24) With an Interval Above Zero When One Group Is Omitted*

|Group omitted|*IND* between, equal|*IND* between, by size|Δ*IND*, equal|Δ*IND*, by size|
|:---------|------:|------:|------:|------:|
|**With weights**|||||
|None (all strata)|22|23|16|7|
|White|24|24|24|11|
|Black|12|8|5|4|
|Hispanic|18|18|5|7|
|Asian|2|7|2|5|
|Multiracial or other|22|23|17|7|
|**Without weights**|||||
|None (all strata)|24|24|24|9|
|White|24|24|24|24|
|Black|22|10|13|8|
|Hispanic|18|15|11|8|
|Asian|6|8|2|8|
|Multiracial or other|24|24|24|9|

*Note.* Least squares on weighted stratum means, students with an OTL value, four sets of strata and six outcomes. Strata count equally or by size. Intervals are not widened. The numbers are not comparable with those from the SEM, which uses all students and latent means. Supplement S4 gives estimates for mathematics.

### 3.3 Change of the Slopes When Strata Are Added (RQ3)

The slopes of achievement on SES decrease when strata are added to the one-level model (Table 6). With weights, the total slope *c* decreases by 9% to 19%, and all 24 intervals are below zero. The direct slope *c*′ decreases by 7% to 23%, with 23 of 24 intervals below zero. The exception is reading with 21 strata. Without weights, all 48 intervals for *c* and *c*′ are below zero. For mathematics with 10 strata, *c* decreases from 3.70 to 3.22, or by approximately 5 PISA points per standard deviation of SES.

**Table 6**

*Change of the Slopes When Strata Are Added to the One-Level Model*

|Slope|10|16, immigrant status|16, home language|21|Below zero, all outcomes|
|:-------|----------:|----------:|----------:|----------:|-----:|
|**With weights**||||||
|*a*|−0.019 [−0.041, 0.003]|−0.016 [−0.042, 0.010]|−0.015 [−0.044, 0.014]|−0.014 [−0.043, 0.014]|0 of 4|
|*b*|−0.11 [−0.22, 0.00]|−0.11 [−0.26, 0.04]|−0.09 [−0.23, 0.04]|−0.11 [−0.26, 0.05]|10 of 24|
|*ab*|−0.09 [−0.19, 0.00]|−0.08 [−0.20, 0.03]|−0.08 [−0.20, 0.05]|−0.08 [−0.20, 0.05]|5 of 24|
|*c*′|−0.39 [−0.58, −0.20]|−0.37 [−0.57, −0.17]|−0.41 [−0.62, −0.20]|−0.36 [−0.58, −0.15]|23 of 24|
|*c*|−0.48 [−0.70, −0.27]|−0.45 [−0.67, −0.24]|−0.49 [−0.71, −0.26]|−0.44 [−0.67, −0.21]|24 of 24|
|*c*, main effects|−0.48 [−0.70, −0.27]|−0.43 [−0.64, −0.22]|−0.49 [−0.71, −0.27]|−0.44 [−0.67, −0.22]|24 of 24|
|**Without weights**||||||
|*a*|−0.025 [−0.043, −0.006]|−0.022 [−0.042, −0.003]|−0.021 [−0.043, 0.000]|−0.022 [−0.043, −0.001]|3 of 4|
|*b*|−0.11 [−0.21, −0.01]|−0.11 [−0.22, −0.01]|−0.10 [−0.21, 0.01]|−0.11 [−0.23, 0.01]|13 of 24|
|*ab*|−0.11 [−0.19, −0.04]|−0.11 [−0.18, −0.03]|−0.10 [−0.19, −0.01]|−0.10 [−0.19, −0.02]|24 of 24|
|*c*′|−0.45 [−0.60, −0.29]|−0.40 [−0.56, −0.24]|−0.43 [−0.60, −0.26]|−0.38 [−0.55, −0.21]|24 of 24|
|*c*|−0.56 [−0.74, −0.38]|−0.50 [−0.68, −0.33]|−0.53 [−0.71, −0.34]|−0.48 [−0.67, −0.29]|24 of 24|
|*c*, main effects|−0.56 [−0.74, −0.39]|−0.49 [−0.67, −0.32]|−0.53 [−0.72, −0.35]|−0.48 [−0.66, −0.30]|24 of 24|

*Note.* Slope within strata minus pooled slope, with 95% confidence intervals. Columns 2 to 5 refer to mathematics. The row for main effects gives the change of *c* when the demographic variables enter as main effects only. The last column counts the intervals below zero for all outcomes and sets. The slope *a* does not involve achievement, so it has four results. A limit shown as 0.00 or 0.000 can lie on either side of zero. Achievement is in PISA points divided by 10. Supplement S5 gives all outcomes.

Equation 7 shows the source of the change. With 10 strata and weights, 16.7% of SES variation lies between strata (η², Equation 6), and the slope of mathematics achievement on SES is 6.11 across strata and 3.22 within strata. The product of the between-stratum share and the slope difference gives a change of −0.48. With 21 strata, the between-stratum share rises to 20.9%, but the slope across strata decreases to 5.34, so the change is −0.44. A larger number of strata therefore does not necessarily produce a larger change.

Main effects alone produce nearly the same change (Table 6). Replacing the 10 stratum indicators with gender and race/ethnicity as main effects also gives a mathematics *c* of 3.22. Across all sets and outcomes, main effects account for 93% to 104% of the change in *c* (97% to 102% without weights), and the interval of the difference between the model with main effects and the model with stratum indicators includes zero in all 24 results. The decrease in *c* therefore reflects additive differences between demographic groups and is not evidence of an interaction among the defining variables.

The changes in the remaining slopes are less certain (Table 6 and Supplement S5). With weights, *a* decreases by 6% to 8%, and all four intervals include zero. The indirect effect *ab* decreases in all 24 estimates, with 5 intervals below zero. Without weights, the intervals are below zero in 3 of 4 estimates for *a* and in all 24 estimates for *ab*. The slope *b* decreases by 2% to 8%. Its interval is below zero in all eight estimates for reading and digital reading and in 2 of the remaining 16 estimates (5 without weights).

Two conditions qualify this finding. First, the models do not include schools. When an indicator variable for each school is added to both one-level models, all slopes are slopes within schools, and the change refers to students of the same school. The decreases in *c* and *c*′ are then smaller in all 48 comparisons. With weights, the decrease in *c* is smaller by 63% to 96%, *c*′ no longer decreases in three results, and only 10 of 24 intervals for *c* and 3 of 24 for *c*′ remain below zero (Supplement S5). For *a* and *ab*, the percentage decreases with schools are similar to those without schools (7% to 10% for *a* and 8% to 15% for *ab*, with weights), and the intervals are below zero in 1 of 4 and 12 of 24 results, respectively. Second, SES may contain measurement error. The interval for the change in *c* would be below zero in all 24 estimates if the within-stratum reliability of SES were .90, in 23 at .85, in 19 at .80, and in 12 at .70 (Supplement S7). In a model without schools, the association of SES with achievement therefore partly reflects differences between demographic strata, provided that SES is measured with a within-stratum reliability of approximately .85 or higher.

### 3.4 Results With 10, 16, and 21 Strata (RQ4)

The direction of the findings is consistent across all four sets of strata. Table 7 compares the information and the certainty of the results across the sets.

**Table 7**

*Results With 10, 16, and 21 Strata*

|Result|10|16, immigrant status|16, home language|21|
|:-----------|------:|------:|------:|------:|
|Students|4,905|4,751|4,800|4,614|
|Smallest stratum|113|24|17|23|
|*VPC*, SES|.13|.16|.20|.22|
|*VPC*, six outcomes|.19 to .23|.17 to .20|.18 to .22|.17 to .21|
|Additive share, SES|1.00|.70|.92|.69|
|Additive share, six outcomes|.96 to .98|.89 to .96|.95 to .98|.91 to .96|
|η² of SES|.167|.194|.194|.209|
|Change of *c*, mathematics|−0.48|−0.45|−0.49|−0.44|
|Δ*IND*, mathematics (SEM)|3.57|2.80|3.01|3.03|
|*IND* between above zero, of 6|6 / 6|6 / 1|6 / 5|6 / 4|
|The same, without weights|6 / 6|6 / 6|6 / 6|6 / 5|
|Δ*IND* above zero, of 6|6 / 6|4 / 0|6 / 2|6 / 2|
|The same, without weights|6 / 6|6 / 4|6 / 4|6 / 3|
|Δ*IND* above zero, of 6, path model|6 / 6|3 / 0|6 / 0|6 / 1|
|Coverage of Δ*IND* in the simulation|.933|–|–|.808|

*Note.* Results are with student weights unless noted. Numbers of results are given as computed / after widening. η² refers to the students with an OTL value. The simulation had 10 and 21 strata.

More defining variables provide more detail about SES (Table 7). The *VPC* of SES increases from .13 with 10 strata to .22 with 21, and a nonadditive part of SES is detected only when immigrant status defines the strata. For achievement, the *VPC* and the additive share change little. The finer sets have smaller strata, and the smallest stratum decreases from 113 students to between 17 and 24. The between-stratum indirect effect also becomes less certain. After widening, the intervals of *IND* and Δ*IND* between strata are, with student weights, approximately 1.7 times as wide with 21 strata as with 10, whereas the intervals of *a* and *c* between strata are not wider. The interval of Δ*IND* is then above zero for all six outcomes with 10 strata but for no more than two outcomes with 16 or 21 strata (three or four without weights). For Δ*IND*, the path model (with weights) and the set of 23 strata agree with the SEM in direction in every estimate, although fewer intervals remain above zero after widening (7 of 24 in Table 7 and 1 of 6 in Supplement S3).

The simulation shows the accuracy of these intervals and is the basis for the widening (Supplement S2, Table S2). With 10 strata, the SEM intervals for between-stratum *IND*, *c*′, *c*, and Δ*IND* had coverage of .942, .958, .975, and .933, with Monte Carlo standard errors of approximately .02. With 21 strata, coverage was .817, .892, .900, and .808 (Monte Carlo standard errors of approximately .03 to .04), so these intervals are too narrow. Estimates of *IND* and Δ*IND* were then 21% and 32% below their true values, largely because ML gives small strata less weight than the definition of the true value does. The simulated standard errors were smaller than those in the PISA data, so coverage in the PISA data may be lower. The between-stratum indirect effect is therefore estimated more accurately with 10 strata than with 21. Finer strata support its direction more clearly than its magnitude.

### 3.5 Summary of the Hypotheses

Table 8 summarizes the support for each hypothesis. Figure 4 shows the corresponding estimates and, in Panel B, the single paths. Four findings are strong with and without weights. Strata differ in SES, OTL, and achievement, and the differences in achievement are mostly additive (Figure 4, Panel A). The indirect effect within strata is positive (Panel C). The slopes *c* and *c*′ decrease when strata are added to a model without schools (Panels D and E). The positive indirect effect between strata is moderately supported with weights and strongly supported without them (Panel C). Its larger magnitude between strata has weaker support (Panel F) and depends on the strata being compared (Table 5).

**Table 8**

*Level of Support for the Hypotheses, With and Without Student Weights*

|Hypothesis|With weights|Without weights|
|:-------------|:-----------------|:-----------------|
|H1a. Variance between strata|Strong, 32 of 32|Strong, 32 of 32|
|H1b. Mostly additive|Achievement strong, 24 of 24. SES partial, 2 of 4. OTL partial, 2 of 4|Achievement strong, 24 of 24. SES partial, 2 of 4. OTL strong, 4 of 4|
|H2a. Positive indirect effect|Within strong, 24 of 24. Between moderate, 24 / 16|Within strong, 24 of 24. Between strong, 24 / 23|
|H2b. Larger indirect effect between strata|Partial, 22 / 10|Moderate, 24 / 17|
|H2c. Larger proportion mediated between strata|Weak, 12 / 8|Partial, 17 / 13|
|H3a. Decrease of *c* and *c*′, without schools|Strong. *c* 24 of 24, *c*′ 23 of 24|Strong. *c* 24 of 24, *c*′ 24 of 24|
|H3b. Decrease of *a* and *ab*, without schools|Weak. *a* 0 of 4, *ab* 5 of 24|*a* partial, 3 of 4. *ab* strong, 24 of 24|
|H4. Same answers across sets|Direction strong, certainty partial|Direction strong, certainty partial|

*Note.* Numbers are intervals that meet the criterion of Table 1. Two numbers with a slash are as computed / after widening, of 24. H2a between strata and H2b refer to all strata, weighted approximately equally. Fewer of these intervals are above zero when one of three race/ethnicity groups is omitted (Table 5). For H4, direction refers to the sign of the estimates, and certainty refers to the conclusions from the intervals. The results are not independent, because the outcomes and the sets share the same students, so the number of intervals describes consistency and is not a test.

**Figure 4**

*Evidence for the Hypotheses, With Student Weights*

![Figure 4](../results/figures/figure4_evidence.png)

*Note.* Panels A to E refer to mathematics unless another variable is named. Achievement is in PISA points divided by 10. Brackets and lines are 95% confidence intervals. Green = between strata, gray = within strata, black = comparisons. (A) Bars are the *VPC* with 10 and 21 strata, and the additive share is the *PCV* (REML). The light part is *VPC* × (1 − *PCV*) and not the remaining *VPC*. Limits of the *PCV* above 1 have no meaning. (B) Slopes from the SEM between strata (green) and within strata (gray). The slope *b* holds SES constant, and *c*′ holds OTL constant. The interval of *c*′ within strata is widened (Section 2.7). (C) Bars are the total slope *c*, divided into *IND* (dark) and *c*′ (light). With 21 strata, the intervals shown are widened, because they were too narrow in the simulation (Section 2.7). With 10 strata, they are not widened. (D) Equation 7 with 10 strata. The arrow is the change of *c*, −0.48 [−0.70, −0.27]. The slope across strata weights strata by size. It is not the between-stratum slope of the SEM in Panel C (8.19), in which strata count approximately equally. (E) Change with 10 strata in percent of the slope without strata, in models without and with an indicator variable for each school. H3a and H3b refer to the model without schools. Intervals are those of the change, divided by the slope without strata. A value below zero means a smaller slope, not a negative one. All slopes remain positive. The right column counts the intervals below zero for all outcomes and sets. (F) Each circle describes the 95% confidence interval of Δ*IND* from the SEM for one outcome. Widening multiplies the width of an interval by a factor from the simulation (Section 2.7). A half-filled circle means that the interval is above zero before widening and includes zero after widening. With 10 strata, these intervals needed no widening. The last two rows count the intervals above zero. imm. = with immigrant status. lang. = with home language. Subscripts: B = between strata, W = within strata (SEM), S = across strata, w = within strata (one-level model), pool = pooled students.

## 4 Discussion

**Strata differ in achievement, and the differences are mostly additive.** The between-stratum share of achievement variance and its additive share (Table 3) are similar to those Keller et al. (2023) reported for reading in Germany. An additive pattern does not imply small differences, because additive differences accumulate in strata that combine several characteristics. A high additive share does not exclude an interaction within a particular stratum, because the share summarizes all strata (Evans, Leckie, et al., 2024). SES was an exception. Its between-stratum differences were not fully additive when immigrant status was included, which suggests that the SES difference between immigrant and native students varies across gender and race/ethnicity groups.

**The indirect association is larger between strata, but this result depends on the strata.** Strata with higher mean SES also have higher mean OTL, and strata with higher mean OTL have higher mean achievement at the same mean SES. The first association is approximately twice as steep between strata as within strata. The second is also steeper in every estimate, but its difference is less certain. A few small strata contribute most to this pattern (Table 5). The pattern therefore describes these strata as units and does not support a general statement about demographic groups. It also includes differences among the schools attended by the students in these strata. In an analysis that crossed 10 strata with schools, the contextual indirect effect at the stratum level, which is based on the slope between strata minus the slope within strata, was indistinguishable from zero for every outcome, with wide intervals (Wang, 2026).

**In a model without schools, the slope of achievement on SES partly reflects differences between demographic groups.** In this model, adding strata decreases *c* and *c*′ in every set of strata, and main effects alone produce nearly the same change (Table 6). A regression for pooled students therefore combines the within-group slope with a steeper between-group slope, the source of bias from omitted group effects that Mundlak (1978) described for panel data. Including schools removes most of the decrease in *c* (Section 3.3), which is consistent with the overlap of schools and strata in the variance of SES (Wang, 2026). Measurement error in SES may also contribute to the change.

**Finer strata add detail but reduce certainty about the indirect association.** For achievement, variance shares change little with the number of strata (Table 7), consistent with Humbert (2024). The number and size of the strata matter more for the between-stratum indirect effect. In the simulation with 21 strata, intervals were too narrow and indirect effects were underestimated (Supplement S2), the latter largely because small strata receive less weight. Dividing the same students into more strata therefore does not necessarily provide more information about the paths.

**Recommendations.** The methods and results support six recommendations for studies that use intersectional strata in a single survey.

1. Define strata from the research question, and report both the number of strata and the size of the smallest stratum (Table 2).
2. Report variance shares and additive shares for each definition of the strata. When the number of strata is small, use REML. If a program offers only ML, compare the additive share with its expected value for strata that differ at random (Section 2.4 and Supplement S1).
3. Use a path model or structural equation model when the question concerns associations among variables and not only the level of an outcome (Section 3.2).
4. Scale student weights to a mean of 1, and report results with and without weights (Section 2.8 and Table 8).
5. Omit one group at a time, weight strata by size, and report how the between-stratum paths change (Table 5).
6. State explicitly what the strata cannot establish. With approximately 20 strata of unequal size, the direction of between-stratum paths is better supported than their magnitude (Section 3.4).

MAIHDA, lavaan, and Mplus gave consistent results for the same model. The choice of the program is therefore secondary, and the choice of the approach depends on the research question.

**Limitations.** The strata are fixed, so the findings may not generalize to other definitions of the strata. SES and OTL were assumed to be measured without error, except for SES in Supplement S7. The six outcomes and four sets of strata share the same students, so their results are not independent. The models do not include schools. The simulation used student weights, one outcome, and no setting with a true effect of zero, and its standard errors were smaller than those in the PISA data. The widened intervals for unweighted results are approximate. OTL is limited to mathematics. The hypotheses were developed and the SEM was designated as the primary model after results from these data were known. Because the data are observational, the findings do not support causal conclusions.

**Future studies** should examine whether the larger between-stratum indirect association appears in other PISA cycles and countries, whether the result of joint models of schools and strata (Wang, 2026) recurs in other data, and how many strata of what size are needed for accurate intervals.

## 5 Conclusion

In US PISA 2012, intersectional strata differed in SES, OTL, and achievement, and achievement differences were mostly additive. The indirect association of SES with achievement through OTL was positive within and between strata. Its larger magnitude between strata was partially supported with student weights and moderately supported without them, and it depended on a few small strata. In a model without schools, the slope of achievement on SES decreased when strata were added, and main effects accounted for almost all of this decrease. In the simulation with 21 strata, intervals for the between-stratum indirect association were too narrow. Ten strata provided less detail about SES but greater certainty about the indirect association between strata.

## Data and Code Availability

The PISA 2012 data are publicly available from the OECD. The code, example Mplus inputs, simulation settings, and summary results are available on GitHub (https://github.com/wangqiu-syr/ses-otl-achievement-strata-only-PISA2012) and are archived on Zenodo (https://doi.org/10.5281/zenodo.25858569). No student data are included.

## AI Assistance

Claude (Anthropic) assisted with code and manuscript development under the author's direction. The author designed the study, made all substantive decisions, verified the results, and retains responsibility for the content.

## References

Bailey, P., Webb, B., Kelley, C., Nguyen, T., & Huo, H. (2023). *WeMix: Weighted mixed-effects models using multilevel pseudo maximum likelihood estimation* (Version 4.0.3) [R package]. https://cran.r-project.org/package=WeMix

Bennett, N. C., Bell, A., Griffith, G. J., Leckie, G., & Evans, C. R. (2026). Examining inequalities: Cautions and considerations when shifting intersectional MAIHDA from a descriptive to a causal inference framework. *Annals of Epidemiology*, Article 110314. https://doi.org/10.1016/j.annepidem.2026.110314

Bulut, H. (2026). *MAIHDA: Multilevel analysis of individual heterogeneity and discriminatory accuracy* (Version 0.3.1) [R package]. https://cran.r-project.org/package=MAIHDA

Evans, C. R., Borrell, L. N., Bell, A., Holman, D., Subramanian, S. V., & Leckie, G. (2024). Clarifications on the intersectional MAIHDA approach: A conceptual guide and response to Wilkes and Karimi (2024). *Social Science & Medicine, 350*, Article 116898. https://doi.org/10.1016/j.socscimed.2024.116898

Evans, C. R., Leckie, G., Subramanian, S. V., Bell, A., & Merlo, J. (2024). A tutorial for conducting intersectional multilevel analysis of individual heterogeneity and discriminatory accuracy (MAIHDA). *SSM - Population Health, 26*, Article 101664. https://doi.org/10.1016/j.ssmph.2024.101664

Evans, C. R., Williams, D. R., Onnela, J.-P., & Subramanian, S. V. (2018). A multilevel approach to modeling health inequalities at the intersection of multiple social identities. *Social Science & Medicine, 203*, 64–73. https://doi.org/10.1016/j.socscimed.2017.11.011

Humbert, A. L. (2024). Methodological insights into multilevel analysis of individual heterogeneity and discriminatory accuracy: An empirical examination of the effects of strata configurations on between-stratum variance and of fixed effects across hierarchical levels. *PLOS ONE, 19*(3), Article e0297561. https://doi.org/10.1371/journal.pone.0297561

Keller, L., Lüdtke, O., Preckel, F., & Brunner, M. (2023). Educational inequalities at the intersection of multiple social categories: An introduction and systematic review of the multilevel analysis of individual heterogeneity and discriminatory accuracy (MAIHDA) approach. *Educational Psychology Review, 35*, Article 31. https://doi.org/10.1007/s10648-023-09733-5

Lüdtke, O., Marsh, H. W., Robitzsch, A., Trautwein, U., Asparouhov, T., & Muthén, B. (2008). The multilevel latent covariate model: A new, more reliable approach to group-level effects in contextual studies. *Psychological Methods, 13*(3), 203–229. https://doi.org/10.1037/a0012869

Merlo, J. (2018). Multilevel analysis of individual heterogeneity and discriminatory accuracy (MAIHDA) within an intersectional framework. *Social Science & Medicine, 203*, 74–80. https://doi.org/10.1016/j.socscimed.2017.12.026

Morris, T. P., White, I. R., & Crowther, M. J. (2019). Using simulation studies to evaluate statistical methods. *Statistics in Medicine, 38*(11), 2074–2102. https://doi.org/10.1002/sim.8086

Mundlak, Y. (1978). On the pooling of time series and cross section data. *Econometrica, 46*(1), 69–85. https://doi.org/10.2307/1913646

Muthén, L. K., & Muthén, B. O. (1998–2017). *Mplus user's guide* (8th ed.). Muthén & Muthén.

Organisation for Economic Co-operation and Development. (2014). *PISA 2012 technical report*. OECD Publishing. https://www.oecd.org/content/dam/oecd/en/about/programmes/edu/pisa/publications/technical-report/PISA-2012-technical-report-final.pdf

Preacher, K. J., Zyphur, M. J., & Zhang, Z. (2010). A general multilevel SEM framework for assessing multilevel mediation. *Psychological Methods, 15*(3), 209–233. https://doi.org/10.1037/a0020141

Rosseel, Y. (2012). lavaan: An R package for structural equation modeling. *Journal of Statistical Software, 48*(2), 1–36. https://doi.org/10.18637/jss.v048.i02

Rubin, D. B. (1987). *Multiple imputation for nonresponse in surveys*. Wiley.

Schmidt, W. H., Burroughs, N. A., Zoido, P., & Houang, R. T. (2015). The role of schooling in perpetuating educational inequality: An international perspective. *Educational Researcher, 44*(7), 371–386. https://doi.org/10.3102/0013189X15603982

Siepe, B. S., Bartoš, F., Morris, T. P., Boulesteix, A.-L., Heck, D. W., & Pawel, S. (2024). Simulation studies for methodological research in psychology: A standardized template for planning, preregistration, and reporting. *Psychological Methods*. Advance online publication. https://doi.org/10.1037/met0000695

Wang, Q. (2026). *Schools and demographic strata in the association of socioeconomic status, opportunity to learn, and achievement: A cross-classified analysis of US PISA 2012* (Version 1.0.1) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.25778867

Wang, Q., & Zhang, Y. (2026a). *Do school ICT resources bend the within-school socioeconomic gradient? A two-level test with US PISA 2012* [Preprint]. EdArXiv. https://doi.org/10.35542/osf.io/et2vp_v1

Wang, Q., & Zhang, Y. (2026b). *Opportunity to learn, socioeconomic status and school ICT in US achievement: From TIMSS 2011 to PISA 2012* [Preprint]. EdArXiv. https://osf.io/preprints/edarxiv/xsv5g_v1

Wang, Q., & Zhang, Y. (2026c). *Where opportunity to learn is sorted: A two-level iron triangle of SES, OTL and achievement in US PISA 2012* [Preprint]. EdArXiv. https://doi.org/10.35542/osf.io/2zm94_v1

Zhang, Y., & Wang, Q. (2020). Content learning opportunities, computer-based instruction, and students' mathematics and science achievement. *International Journal of Mathematical Education in Science and Technology, 51*(8), 1164–1180. https://doi.org/10.1080/0020739X.2020.1717659

Zhang, Z., Zyphur, M. J., & Preacher, K. J. (2009). Testing multilevel mediation using hierarchical linear models: Problems and solutions. *Organizational Research Methods, 12*(4), 695–719. https://doi.org/10.1177/1094428108327450

