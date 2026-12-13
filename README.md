# Biological linear models in R

Three exercises from Statistics for Biologists using R at the University of Göttingen. I used the files supplied for coursework. I did not collect the observations. These examples demonstrate model interpretation, not verified findings about a particular wild population.

## Data notes

I compared all three CSVs against the original course copies. The rows and headers match. Each file has an identifier column. The course copies do not establish original authorship, a publication, species, sampling design, or whether the values are simulated.

| File in `data/` | Rows | Response and predictors |
| --- | ---: | --- |
| beetle_age_first_rep_data.csv | 500 | Age at first reproduction (days), horn length (mm), mass (g per the course tutorial's axis label) |
| fid_data.csv | 200 | Flight initiation distance (units unspecified), sex and dominance |
| fid_sex_season_int.csv | 200 | Flight initiation distance (units unspecified), sex and season |

## Interpretation and checks

In the interaction exercise, the fitted female-minus-male difference was +8.43 in spring and −4.11 in autumn. The change between seasons was −12.54 (95% model-based interval −13.09 to −12.00). The additive and interaction models are compared using a nested F test. The plotted lines show the direction of the pattern. They cannot establish significance on their own.

All three reports now use the magnitude of signed DFFITS, with a screening threshold of `2 * sqrt(p/n)` where p is the model rank including the intercept. They use `dfbetas()` for standardized coefficient changes, screened at `2 / sqrt(n)`. Flags identify observations to inspect, not records to remove. The checks flagged 29, 12 and 13 observations by DFFITS respectively. No flagged rows were removed.

## Reproduce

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
