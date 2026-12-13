# Biological linear models in R

Three exercises from *Statistics for Biologists using R* at the University of Göttingen. I used course data to compare continuous predictors, categorical predictors and an interaction between sex and season.

**To read the results**, download the [repository ZIP](https://github.com/yazalj/BioData-Linear-Models/archive/refs/heads/main.zip), extract it and open any HTML file in `scripts/` with a browser. The reports include the code, model output and figures. You can also [jump to the results](#results) below.

## Analyses

| Question | R Markdown | Plot |
| --- | --- | --- |
| How do horn length and mass relate to age at first reproduction in beetles? | [01 · Continuous predictors](scripts/01_Continuous_Regression.Rmd) | [Effects](plots/01_continuous_model.png) |
| How does flight initiation distance vary with sex and dominance? | [02 · Categorical predictors](scripts/02_Categorical_Regression.Rmd) | [Group estimates](plots/02_categorical_model.png) |
| Does the difference between sexes change with season? | [03 · Interaction](scripts/03_Interaction_Effects.Rmd) | [Interaction](plots/03_interaction_plot.png) |

Flight initiation distance is the distance at which an animal begins to flee as something approaches.

## Installation and usage

### 1. Get the files

Extract the ZIP above or run these commands in a terminal.

```bash
git clone https://github.com/yazalj/BioData-Linear-Models.git
cd BioData-Linear-Models
```

Keep `data/`, `scripts/` and `plots/` together. All three input CSVs are included.

### 2. Check the models with base R

From the folder containing [check.R](check.R), run this command in a terminal with R installed.

```bash
Rscript check.R
```

The check fits the three models, verifies their influence diagnostics and refits them after omitting each flagged observation individually. It prints results to the terminal and leaves the reports unchanged.

| Exercise | Rows | DFFITS flags |
| --- | ---: | ---: |
| Continuous | 500 | 29 |
| Categorical | 200 | 12 |
| Interaction | 200 | 13 |

The last lines should give a 95% confidence interval of approximately **−13.09 to −12.00** for the interaction. If nothing prints, check that you started in the folder containing `check.R`.

### 3. Install the reporting packages

For the full reports, use RStudio with R installed, or R with Pandoc available. In RStudio, set the working directory to the folder containing `check.R` using **Session → Set Working Directory → Choose Directory**. Run the remaining commands in the **R console**.

```r
install.packages(c("rmarkdown", "knitr", "pacman", "car", "ggpubr",
                   "effects", "psych", "lmtest"))
```

The reports load packages with automatic installation disabled. Install the packages above once before rendering.

### 4. Generate the reports and plots

To run one exercise, open its `.Rmd` file in RStudio and select **Knit**. To run all three, use the following code from the repository root.

```r
stopifnot(file.exists("check.R"), rmarkdown::pandoc_available())
for (f in list.files("scripts", pattern = "[.]Rmd$", full.names = TRUE)) {
  rmarkdown::render(f, envir = new.env())
}
```

Each report replaces the matching HTML file in `scripts/` and PNG in `plots/`. Open the HTML files locally to inspect the results. The reports use paths relative to their own folder, so use Knit or `render()` to run them.

## Results

- **Continuous predictors.** At the same mass, each additional millimetre of horn length was associated with an estimated 3.35 more days to first reproduction.
- **Categorical predictors.** With males and subordinate animals as the reference groups, the estimated female–male difference was 15.13 distance units. The dominant–subordinate difference was close to zero (−0.02).
- **Interaction.** The estimated female–male difference was +8.43 in spring and −4.11 in autumn. The change between seasons was −12.54 (95% confidence interval −13.09 to −12.00). The third report compares the interaction model with an additive model using a nested F test.

![Estimated flight initiation distance by sex in spring and autumn](plots/03_interaction_plot.png)

### Influence checks

All three reports flag observations when absolute DFFITS exceeds `2 * sqrt(p/n)` or absolute standardized DFBETAS exceeds `2 / sqrt(n)`, where `p` is the model rank and `n` is the number of observations. The main models retain all rows.

When I omitted one DFFITS-flagged row at a time, the horn-length coefficient changed by at most 0.27 days per mm. The small dominance estimate moved by up to 0.029, so its direction is sensitive to individual observations. The interaction estimate changed by less than 0.06 in every refit.

## Data notes

I compared all three CSVs against the original course copies. The rows and headers match. Each file has an identifier column. The course copies do not establish original authorship, a publication, species, sampling design, or whether the values are simulated.

| File in `data/` | Rows | Response and predictors |
| --- | ---: | --- |
| beetle_age_first_rep_data.csv | 500 | Age at first reproduction (days), horn length (mm), mass (g per the course tutorial's axis label) |
| fid_data.csv | 200 | Flight initiation distance (units unspecified), sex and dominance |
| fid_sex_season_int.csv | 200 | Flight initiation distance (units unspecified), sex and season |

These exercises describe the supplied observations. The missing study details limit wider biological interpretation.

### Tested environment

Environment checked with R 4.5.2 on Windows, rmarkdown 2.31, knitr 1.51, pacman 0.5.1, car 3.1-5, ggpubr 1.0.0, effects 4.2-5, psych 2.6.5 and lmtest 0.9-40.
