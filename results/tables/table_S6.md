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
