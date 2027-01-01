# Intersectional Strata in the SES–OTL–Achievement Triangle (US PISA 2012): Code and Results

**Report:** *One Sample, Different Strata: MAIHDA, Path Models, and Structural Equation Models of Socioeconomic Status, Opportunity to Learn, and Achievement in US PISA 2012*

[Qiu Wang](https://orcid.org/0000-0003-1635-8050), Syracuse University · Version 1.0.1 · January 2027 · DOI [10.5281/zenodo.25858569](https://doi.org/10.5281/zenodo.25858569) · **[Read the report](https://github.com/wangqiu-syr/ses-otl-achievement-strata-only-PISA2012/blob/main/report/report.md)** ([PDF](https://github.com/wangqiu-syr/ses-otl-achievement-strata-only-PISA2012/blob/main/report/report.pdf)) · [Supplement](https://github.com/wangqiu-syr/ses-otl-achievement-strata-only-PISA2012/blob/main/report/supplement.md) ([PDF](https://github.com/wangqiu-syr/ses-otl-achievement-strata-only-PISA2012/blob/main/report/supplement.pdf))

The report is on GitHub only and is not part of the Zenodo software archive. The manuscript of record is the preprint, which will be posted on EdArXiv.

![R 4.5.1](https://img.shields.io/badge/R-4.5.1-276DC3?logo=r&logoColor=white)
![Mplus 9.1](https://img.shields.io/badge/Mplus-9.1-6f42c1)
![lavaan 0.7-4](https://img.shields.io/badge/lavaan-0.7--4-276DC3)
![MAIHDA 0.3.1](https://img.shields.io/badge/MAIHDA-0.3.1-276DC3)
![WeMix 4.0.3](https://img.shields.io/badge/WeMix-4.0.3-276DC3)
![Data: PISA 2012, OECD](https://img.shields.io/badge/data-PISA_2012,_OECD-0969da)
[![Code license: MIT](https://img.shields.io/badge/code-MIT-2E7D32)](LICENSE)
[![Report license: CC BY 4.0](https://img.shields.io/badge/report-CC_BY_4.0-A0522D)](LICENSE-report)

This repository is the replication package for the report. It has two parts:

- **The study.** A survey contains a fixed number of students, so each additional demographic variable divides the same students into more and smaller intersectional strata. The study divides the US students of the 2012 Programme for International Student Assessment (PISA) into 10, 16, or 21 strata and uses two approaches. Multilevel analysis of individual heterogeneity and discriminatory accuracy (MAIHDA) estimates how much of the variance in socioeconomic status (SES), opportunity to learn (OTL), and achievement lies between strata. Path models and structural equation models (SEM) estimate the associations of SES with achievement, directly and through OTL, within and between strata.
- **The code.** R scripts and Mplus inputs for the variance shares, the path models, the change of the slopes, and a simulation. The path model and the SEM can also be estimated in lavaan, without Mplus. The figures and the numbers in the result tables can be reproduced from the saved results, without the student data.

**Go to:** [Key findings](#key-findings) · [Hypotheses](#what-each-hypothesis-compares) · [Recommendations](#recommendations) · [Results](#results) · [Data](#data) · [Requirements](#computational-requirements) · [Reproduce](#reproduce) · [How to cite](#how-to-cite)

## Key findings

- 🟢 **Strata differ in achievement, and the differences are mostly additive.** With student weights, strata account for 17% to 23% of the variance in achievement. Main effects of the demographic variables explain 89% to 98% of this between-stratum variance.
- 🟢 **In a model without schools, the slope of achievement on SES decreases when strata are added.** With student weights, it decreases by 9% to 19%, and main effects account for almost all of this decrease. When schools are included in the model, most of the decrease is no longer present.
- 🟡 **The indirect association through OTL is larger between strata than within them, with limited certainty.** The difference is positive in every estimate. The support is partial with student weights and moderate without them (levels defined under [Results](#results)), and it depends on a few small strata.
- 🟡 **Finer strata add detail and reduce certainty about the indirect association.** In a simulation, the intervals for the indirect association between strata were adequate with 10 strata and too narrow with 21.

🟢 strong support in these data · 🟡 limited certainty

All results are associational. The term *indirect effect* refers to a component of a statistical decomposition and does not imply that SES or OTL causes achievement.

## What each hypothesis compares

<p align="center"><img src="results/figures/figure_hypotheses_readme.png" width="700" alt="Seven panels: one sample in 10, 16, or 21 strata, variance between strata, the indirect effect as an area, the proportion mediated, the pooled slope as a weighted mean, the part of each slope that remains when strata are added, and the difference in the indirect effect in four sets of strata"></p>

Mathematics, with student weights. SES = socioeconomic status, OTL = opportunity to learn. Achievement is in PISA points divided by 10. Brackets and lines are 95% confidence intervals. The symbols are *a* = slope of OTL on SES, *b* = slope of achievement on OTL with SES held constant, *ab* = indirect effect, *c*′ = direct slope of achievement on SES, and *c* = total slope.

- **A. One sample.** The bars show students, and each segment is one stratum. Additional variables divide nearly the same students into more and smaller strata. Research question 4 (RQ4) asks how the results and their certainty change with the number of strata.
- **B. Variance between strata.** The bar is the share of variance between strata (*VPC*). Its dark part is what the main effects of the demographic variables explain. The additive share (*PCV*) is this part divided by the whole bar. For SES with 21 strata, part of the variance between strata is not additive. Limits of the additive share above 1 have no meaning.
- **C. Indirect effect.** The area of each rectangle is the indirect effect, *a* × *b*. The area is larger between strata than within strata.
- **D. Proportion mediated.** Each bar is the total slope of achievement on SES. Its dark part is the indirect effect, and the proportion mediated is this part divided by the whole bar.
- **E. Pooled slope.** The slope for pooled students is a weighted mean of the slope within strata and the slope across strata. The weight .167 is the share of SES variation between the 10 strata. The slope across strata weights strata by size and is not the between-stratum slope in Panel D, in which strata count approximately equally.
- **F. Strata added.** In a model without schools, all slopes remain positive when strata are added, and they are smaller. Each bar shows the slope with strata as a percentage of the pooled slope. For *c* and *c*′, the interval lies below 100%. For *a* and *ab*, the interval includes 100%, so a decrease is not established.
- **G. Four sets.** The difference in the indirect effect is positive in all four sets. Thick lines are the original intervals. Thin lines are widened intervals, because the original intervals were too narrow in the simulation. With 10 strata, no widening was needed. The right column counts the outcomes with a widened interval above zero.

The hypotheses are listed under [Results](#results). Figure 4 of the [report](https://github.com/wangqiu-syr/ses-otl-achievement-strata-only-PISA2012/blob/main/report/report.md) shows the estimates for all of them.

## Recommendations

These recommendations are for studies that use intersectional strata in a single survey. Sections and tables refer to the [report](https://github.com/wangqiu-syr/ses-otl-achievement-strata-only-PISA2012/blob/main/report/report.md).

1. **Define the strata from the research question.** Report the number of strata and the size of the smallest stratum (Table 2).
2. **Report the variance share and the additive share for each definition of the strata.** Use restricted maximum likelihood (REML) when the number of strata is small. If a program offers only maximum likelihood, compare the additive share with its expected value for strata that differ at random (Section 2.4 and Supplement S1).
3. **Use a path model or SEM when the question concerns associations among variables** and not only the level of an outcome (Section 3.2).
4. **Scale the student weights to a mean of 1,** and report results with and without weights (Section 2.8 and Table 8).
5. **Omit one group at a time and weight strata by size.** Report how the between-stratum paths change (Table 5).
6. **State explicitly what the strata cannot establish.** With approximately 20 strata of unequal size, the direction of between-stratum paths is better supported than their magnitude (Section 3.4).

## Results

Level of support for each hypothesis (Table 8 of the [report](https://github.com/wangqiu-syr/ses-otl-achievement-strata-only-PISA2012/blob/main/report/report.md)). The hypotheses were written after results from the same data were known and were not preregistered.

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

*Note.* Numbers are counts of 95% confidence intervals that meet the criterion in Table 1 of the report. Two numbers separated by a slash are counts before and after widening, of 24. Intervals that were too narrow in the simulation are widened by a factor from the simulation. *Strong*, *moderate*, *partial*, and *weak* are defined in the note to Table 1 of the report. For H4, direction refers to the sign of the estimates, and certainty refers to the conclusions from the intervals. The results share the same students and are not independent.

## Data

**No student data are in this repository.** The PISA 2012 data are public. The US data files are available from the [National Center for Education Statistics](https://nces.ed.gov/surveys/pisa/datafiles.asp) (NCES 2014-028), and the international files are available from the [OECD](https://www.oecd.org/en/data/datasets/pisa-2012-database.html). **The US files are required,** because race/ethnicity (`RACETHC`) is a US variable and is not in the international files. The scripts read one SPSS file with the US students, and `config.R` contains its local path. The script `R/01_prepare_data.R` lists all variables that are read.

SES, OTL, and the strata are defined in Sections 2.2 and 2.3 of the report. The file `results/simulation_school_sizes.csv` contains the number of tested students in 160 schools, without identifiers.

## Repository layout

<details>
<summary>Show the files and folders</summary>

```
README.md                 this file: the replication guide
CITATION.cff              citation metadata
LICENSE                   MIT, for the code
LICENSE-report            CC BY 4.0, for the report text and figures
config.example.R          local paths for R: copy to config.R
config.example.ps1        local paths for Mplus: copy to config.ps1
R/
  01_prepare_data.R       analysis file and sets of strata
  02, 03, 03b             variance shares; change of the slopes; change with main effects only
  04                      sensitivity: one group omitted, strata by size, within-stratum reliability of SES
  05 to 07                Mplus inputs, runs, and estimates of the path model and the SEM
  08 to 11                simulation
  12 to 16                analyses without student weights; lavaan and MAIHDA; comparison of programs
  17_tables.R             result tables, and the differences between the levels
  18_figures.R            Figures 1 to 3 of the report and figures of the supplement
  19_figures_hypotheses.R Figure 4 of the report and the figure of this README
  functions*.R            functions used by the scripts
mplus/                    one example input per model
results/                  saved summaries (.csv), tables/, figures/
report/                   report and supplement (.md and .pdf), on GitHub only
docs/
  run_order.md            every script with input and output
  simulation_plan.md      plan of the simulation
  session_info.txt        software versions
```

</details>

## Computational requirements

<details>
<summary>Show software, runtime, seeds and storage</summary>

- **Software.** R 4.5.1 on Windows, with the packages and versions in [docs/session_info.txt](docs/session_info.txt). Scripts 13 and 14 require lavaan 0.7-4 or later. The intervals of the path model and the SEM require Mplus 9.1, a commercial program. Script 06 is a PowerShell script and requires Windows.
- **Runtime.** Scripts 01 to 04 and 11 take approximately one minute each. Scripts 13 and 14 take 5 to 15 minutes with 10 processes. The full analysis requires 73,924 Mplus runs: 24,300 with student weights, 9,720 without them, 1,024 for the variance models, and 38,880 for the simulation.
- **Randomness.** All seeds are set in the scripts.
- **Storage.** Student data and Mplus files are written outside the repository and are not posted. The Mplus files of the simulation require approximately 8 GB.
- **Restart.** Script 06 skips completed runs.

</details>

## Reproduce

**Tables and figures only.** Student data and Mplus are not required. From the repository root:

```sh
Rscript R/17_tables.R      # result tables -> results/tables/
Rscript R/18_figures.R     # Figures 1 to 3 and S1 to S4 -> results/figures/
Rscript R/19_figures_hypotheses.R     # Figure 4 and the figure of this README
```

The tables contain the numbers of the report. Some tables contain additional rows or use a different layout. Tables 1, 2, and 8 of the report contain text or counts and are not produced by a script.

**Without Mplus.** After script 01, script 13 gives the estimates of the path model and the SEM in lavaan. Intervals from replicate weights were run in lavaan only for the SEM of mathematics with 10 strata, so the other intervals require Mplus. Script 14 fits the variance models in MAIHDA and lavaan and requires the data files of script 12.

**Full analysis.** Copy `config.example.R` to `config.R` and `config.example.ps1` to `config.ps1`, enter the local paths, and run the scripts in the following order. The simulation precedes step 4, because the widened intervals use its results.

```sh
# 1. Data, variance shares, slopes and sensitivity
Rscript R/01_prepare_data.R
Rscript R/02_variance_between_strata.R
Rscript R/03_slope_reduction.R
Rscript R/03b_main_effects_slopes.R
Rscript R/04_sensitivity.R

# 2. Path model and SEM in Mplus, with student weights
Rscript R/05_mplus_inputs.R
powershell -ExecutionPolicy Bypass -File R/06_run_mplus.ps1 -Folder mplus_main               # 24,300 runs
Rscript R/07_mplus_results.R

# 3. Simulation
Rscript R/08_simulation_settings.R
Rscript R/09_simulation_inputs.R
powershell -ExecutionPolicy Bypass -File R/06_run_mplus.ps1 -Folder mplus_simulation         # 38,880 runs
Rscript R/10_simulation_results.R
Rscript R/11_simulation_second_target.R

# 4. Without student weights, and comparison of programs
Rscript R/12_mplus_inputs_unweighted_variance.R
powershell -ExecutionPolicy Bypass -File R/06_run_mplus.ps1 -Folder mplus_unweighted         # 9,720 runs
powershell -ExecutionPolicy Bypass -File R/06_run_mplus.ps1 -Folder mplus_variance_strict    # 512 runs
powershell -ExecutionPolicy Bypass -File R/06_run_mplus.ps1 -Folder mplus_variance           # 512 runs, default criteria
Rscript R/13_lavaan_path_models.R 10                # 10 = number of processes
Rscript R/14_variance_models_in_r_packages.R 10
Rscript R/15_unweighted_sem3.R
Rscript R/16_compare_programs.R

# 5. Tables and figures: scripts 17 to 19, as above
```

Inputs and outputs of every script are in [docs/run_order.md](docs/run_order.md).

## Names in the code

<details>
<summary>Show code names and report names</summary>

| Code | Report |
|---|---|
| J10, J16im, J16lang, J21 | Sets of 10 strata, 16 with immigrant status, 16 with home language, and 21 strata |
| J23, all39, all45 | Further definitions of the strata (Supplement S3) |
| pm3, PM3 | Path model (observed stratum means of SES and OTL) |
| sem3, SEM3 | SEM (latent stratum means) |
| VPC1, PCV, VPC2 | *VPC*, *PCV*, and remaining *VPC* |
| `_W`, `_B` | Within strata, between strata |
| IND, TOT, cp, DIND, DPM | *ab*, *c*, *c*′, Δ*IND*, Δ*PM* |
| MAT, REA, SCI, CRE, CMA, CPR | Mathematics, reading, science, digital reading, computer-based mathematics, problem solving |

</details>

## Related repositories

- [ses-otl-achievement-school-strata-PISA2012](https://github.com/wangqiu-syr/ses-otl-achievement-school-strata-PISA2012): schools and strata in one cross-classified model (Wang, 2026).
- [ses-otl-achievement-two-level-PISA2012](https://github.com/wangqiu-syr/ses-otl-achievement-two-level-PISA2012): the same triangle with students nested in schools (Wang & Zhang, 2026c).
- [ses-x-ict-otl-achievement-multilevel-PISA2012](https://github.com/wangqiu-syr/ses-x-ict-otl-achievement-multilevel-PISA2012): school ICT resources and the slope of achievement on SES (Wang & Zhang, 2026a).
- [ses-olt-achievement-TIMSS2011vsPISA2012](https://github.com/wangqiu-syr/ses-olt-achievement-TIMSS2011vsPISA2012): school-level models in TIMSS 2011 and PISA 2012 (Wang & Zhang, 2026b).

## Acknowledgment

The analyses use the PISA 2012 data of the OECD and the US data files of NCES. These organizations bear no responsibility for the analyses or their interpretation.

## AI assistance

Claude (Anthropic) assisted with code and manuscript development under the author's direction. The author designed the study, made all substantive decisions, verified the results, and retains responsibility for the content.

## How to cite

Code and results: Wang, Q. (2027). *Intersectional strata in the SES–OTL–achievement triangle (US PISA 2012): Code and results* (Version 1.0.1) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.25858569 (all versions)

Report: Wang, Q. (2027). *One sample, different strata: MAIHDA, path models, and structural equation models of socioeconomic status, opportunity to learn, and achievement in US PISA 2012* (Version 1.0.1). GitHub. https://github.com/wangqiu-syr/ses-otl-achievement-strata-only-PISA2012/blob/main/report/report.pdf (please cite the EdArXiv preprint instead once it is posted)

Citation metadata are in [CITATION.cff](CITATION.cff). Please also cite the earlier studies of the triangle:

> Wang, Q. (2026). *Schools and demographic strata in the association of socioeconomic status, opportunity to learn, and achievement: Code and results* (Version 1.0.1) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.25778867
>
> Wang, Q., & Zhang, Y. (2026a). *Do school ICT resources bend the within-school socioeconomic gradient? A two-level test with US PISA 2012* [Preprint]. EdArXiv. https://doi.org/10.35542/osf.io/et2vp_v1
>
> Wang, Q., & Zhang, Y. (2026b). *Opportunity to learn, socioeconomic status and school ICT in US achievement: From TIMSS 2011 to PISA 2012* [Preprint]. EdArXiv. https://osf.io/preprints/edarxiv/xsv5g_v1
>
> Wang, Q., & Zhang, Y. (2026c). *Where opportunity to learn is sorted: A two-level iron triangle of SES, OTL and achievement in US PISA 2012* [Preprint]. EdArXiv. https://doi.org/10.35542/osf.io/2zm94_v1
>
> Zhang, Y., & Wang, Q. (2020). Content learning opportunities, computer-based instruction, and students' mathematics and science achievement. *International Journal of Mathematical Education in Science and Technology, 51*(8), 1164–1180. https://doi.org/10.1080/0020739X.2020.1717659

## License

Code: MIT ([LICENSE](LICENSE)). Report text and figures: CC BY 4.0 ([LICENSE-report](LICENSE-report)).
