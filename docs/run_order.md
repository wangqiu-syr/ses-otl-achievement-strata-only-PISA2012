# Run Order

Run every script from the repository root. Copy `config.example.R` to `config.R` and `config.example.ps1` to `config.ps1`, and edit the paths. Student data and Mplus files are written outside the repository.
Output files without a folder are in `results/`.

**Without student data or Mplus.** Scripts 17 to 19 make all tables and figures from the files in `results/`. The parts `calibration`, `truth` and `shares` of script 08, script 09, script 10 with the argument `scores`, and script 11 also need only these files.

**Without Mplus.** Script 13 fits the path models in lavaan (0.7-4 or later), and script 14 fits the variance models in MAIHDA and lavaan. Script 14 needs the data files of script 12.

## Part A. PISA 2012

| Script | Purpose | Input | Output |
|---|---|---|---|
| `R/01_prepare_data.R` | Analysis file and sets of strata | Public PISA 2012 file | `students.rds` (outside), `strata_sizes.csv` |
| `R/02_variance_between_strata.R` | Variance between strata (VPC) and its additive part (PCV), with and without student weights | `students.rds` | `variance_between_strata.csv` |
| `R/03_slope_reduction.R` | Change of the slopes when strata are added, without and with schools, with and without student weights | `students.rds` | `slope_reduction.csv` |
| `R/03b_main_effects_slopes.R` | Change of the slope *c* when the strata variables enter as main effects only, with and without student weights | `students.rds` | `main_effects_slopes.csv` |
| `R/04_sensitivity.R` | Strata weighted equally or by size, each race/ethnicity group left out in turn, with and without student weights; within-stratum reliability of SES | `students.rds` | `sensitivity_strata.csv`, `sensitivity_ses_reliability.csv` |
| `R/05_mplus_inputs.R` | Data and inputs for 24,300 Mplus runs | `students.rds` | Mplus files (outside) |
| `R/06_run_mplus.ps1 -Folder mplus_main` | 24,300 runs: 5 sets, 2 models, 6 outcomes, 5 plausible values, 81 weights | Script 05 | Mplus outputs (outside) |
| `R/07_mplus_results.R` | Estimates and intervals of PM3 and SEM3 with student weights | Mplus outputs | `mplus_runs.csv`, `mplus_estimates.csv` |
| `R/12_mplus_inputs_unweighted_variance.R` | Inputs for SEM3 without student weights (9,720) and for the variance models (512, written with strict and with default convergence criteria) | `students.rds` | Mplus files (outside) |
| `R/06_run_mplus.ps1` with `-Folder mplus_unweighted`, `mplus_variance_strict`, `mplus_variance` | 9,720, 512 and 512 runs | Script 12 | Mplus outputs (outside) |
| `R/13_lavaan_path_models.R` | PM3 and SEM3 in lavaan, 760 fits | `students.rds` | `lavaan_runs.csv` |
| `R/14_variance_models_in_r_packages.R` | The 512 variance models in MAIHDA and in lavaan | Script 12 | `variance_r_packages.csv` |
| `R/15_unweighted_sem3.R` | Estimates and intervals of SEM3 without student weights; explained shares | Mplus outputs, `mplus_runs.csv`, `mplus_estimates_widened.csv` (part B) | `mplus_runs_unweighted.csv`, `mplus_estimates_unweighted.csv`, `explained_shares.csv` |
| `R/16_compare_programs.R` | Agreement of the R code of script 02, MAIHDA, lavaan and Mplus | `students.rds`, outputs of scripts 07 and 12 to 15 | `variance_by_program.csv`, `program_agreement.csv` |
| `R/17_tables.R` | Tables of the report and the supplement; differences between the levels for the single paths, with intervals | Files in `results/`, also from part B | `tables/`, `level_differences.csv` |
| `R/18_figures.R` | Figures 1 to 3 of the report and the figures of the supplement | Files in `results/`, also from part B | `figures/` |
| `R/19_figures_hypotheses.R` | Figure 4 of the report and the figure of the README | Files in `results/`, also from part B | `figures/figure4_evidence.png`, `figures/figure_hypotheses_readme.png` |

## Part B. Simulation

The settings come from the PISA results of part A. The widened intervals of part A come from this simulation, so script 10 runs before scripts 15 to 19.

| Script | Purpose | Input | Output |
|---|---|---|---|
| `R/08_simulation_settings.R` | Settings and true values of the simulation | `students.rds` (part `counts` only) | `simulation_school_sizes.csv`, `simulation_stratum_shares.csv`, `simulation_calibration.csv`, `simulation_truth.csv`, `simulation_variance_shares.csv` |
| `R/09_simulation_inputs.R` | 240 simulated data sets and 38,880 inputs | Script 08 | Mplus files (outside, about 8 GB) |
| `R/06_run_mplus.ps1 -Folder mplus_simulation` | 38,880 runs | Script 09 | Mplus outputs (outside) |
| `R/10_simulation_results.R` | Bias, standard errors, coverage, widened intervals of the real results | Mplus outputs, `mplus_estimates.csv` | `simulation_runs.csv`, `simulation_scores.csv`, `mplus_estimates_widened.csv` |
| `R/11_simulation_second_target.R` | Value that SEM3 aims at when strata are small | Scripts 08 and 10 | `simulation_second_target.csv` |

## Notes

Scripts 01 to 04 and 11 take about one minute each. Scripts 13 and 14 take the number of processes as an argument (4 if none is given) and need 5 to 15 minutes with 10 processes. Finished Mplus runs are skipped, so script 06 can be restarted. All random seeds are set in the scripts. The PowerShell script needs Windows. If Windows blocks it, use `powershell -ExecutionPolicy Bypass -File R/06_run_mplus.ps1 -Folder mplus_main`, which applies to that one call only.

`mplus/` holds example inputs for 10 strata and the first plausible value of mathematics: `pm3.inp` and `sem3.inp` with the final student weight, and `variance.inp`, the variance model with main effects. Under its default criteria Mplus stops early in the variance models. In the models without main effects, the variance between strata was then up to 1.8% larger on average over the five plausible values, so `variance.inp` sets strict convergence criteria.
