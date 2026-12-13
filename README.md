# Biological linear models in R

Three exercises from Statistics for Biologists using R at the University of Göttingen. I used the files supplied for coursework. I did not collect the observations. These examples demonstrate model interpretation, not verified findings about a particular wild population.

## Data notes

I compared all three CSVs against the original course copies. The rows and headers match. Each file has an identifier column. The course copies do not establish original authorship, a publication, species, sampling design, or whether the values are simulated.

| File in `data/` | Rows | Response and predictors |
| --- | ---: | --- |
| beetle_age_first_rep_data.csv | 500 | Age at first reproduction (days), horn length (mm), mass (g per the course tutorial's axis label) |
| fid_data.csv | 200 | Flight initiation distance (units unspecified), sex and dominance |
| fid_sex_season_int.csv | 200 | Flight initiation distance (units unspecified), sex and season |

## What the models show

1. **Continuous predictors.** At the same mass, an extra millimetre of horn length was associated with an estimated 3.35 additional days to first reproduction. This is a comparison between observations in the course file.
2. **Categorical predictors.** With males and subordinate animals as the reference groups, the estimated female–male difference was 15.13 distance units. The estimated dominant–subordinate difference was close to zero (−0.02). The file does not identify the unit.
3. **Interaction.** A single sex coefficient would obscure a reversal between seasons. The interaction estimates how much the contrast changes.

## Interpretation and checks

In the interaction exercise, the fitted female-minus-male difference was +8.43 in spring and −4.11 in autumn. The change between seasons was −12.54 (95% model-based interval −13.09 to −12.00). The additive and interaction models are compared using a nested F test. The plotted lines show the direction of the pattern. They cannot establish significance on their own.

All three reports now use the magnitude of signed DFFITS, with a screening threshold of `2 * sqrt(p/n)` where p is the model rank including the intercept. They use `dfbetas()` for standardized coefficient changes, screened at `2 / sqrt(n)`. Flags identify observations to inspect, not records to remove. The checks flagged 29, 12 and 13 observations by DFFITS respectively. No flagged rows were removed.

### Sensitivity to individual observations

[check.R](check.R) also omits each DFFITS-flagged observation in turn and refits the same model. The largest absolute change in the horn-length coefficient was 0.2693 days per mm. In the categorical model the dominance estimate moved by up to 0.0288, more than its absolute size. I would give little weight to its direction. In the interaction model no single flagged row shifted the interaction coefficient by more than 0.060. This check addresses individual rows only. The reported models use every observation.

## Reproduce

Environment checked with R 4.5.2 on Windows, rmarkdown 2.31, knitr 1.51, pacman 0.5.1, car 3.1-5, ggpubr 1.0.0, effects 4.2-5, psych 2.6.5 and lmtest 0.9-40.


From the repository root, run `Rscript check.R` for base R checks. To regenerate the HTML reports and plots, use R with Pandoc available (or RStudio). Install the following packages once and then render in R.

```r
install.packages(c("rmarkdown", "knitr", "pacman", "car", "ggpubr", "effects", "psych", "lmtest"))
for (f in list.files("scripts", pattern = "[.]Rmd$", full.names = TRUE)) {
  rmarkdown::render(f, envir = new.env())
}
```

<table>
  <tr>
    <td align="center">
      <img src="plots/01_continuous_model.png" width="100%" alt="Continuous Variables Plot" />
      <br />
      <sub><b>Continuous Variables</b></sub>
    </td>
    <td align="center">
      <img src="plots/02_categorical_model.png" width="100%" alt="Categorical Variables Plot" />
      <br />
      <sub><b>Categorical Variables</b></sub>
    </td>
    <td align="center">
      <img src="plots/03_interaction_plot.png" width="100%" alt="Interaction Effects Plot" />
      <br />
      <sub><b>Interactions</b></sub>
    </td>
  </tr>
</table>
