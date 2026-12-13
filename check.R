# Run from the repository root with Rscript check.R. No add-on packages needed.
for (path in list.files("scripts", pattern = "[.]Rmd$", full.names = TRUE)) {
  lines <- readLines(path, warn = FALSE, encoding = "UTF-8")
  # Exercise the actual model and diagnostic expressions without rendering plots.
  statements <- grep("^(df_|mod1 <-|signed_dffits <-|dffits_limit <-|mod1_dfbetas <-|which[(]abs[(]signed_dffits)", lines, value = TRUE)
  local({
    read.csv <- function(file) utils::read.csv(sub("^../data/", "data/", file, fixed = FALSE))
    flags <- NULL
    for (line in statements) {
      value <- eval(parse(text = line))
      if (startsWith(line, "which(")) flags <- value
    }
    stopifnot(isTRUE(all.equal(mod1_dfbetas, stats::dfbetas(mod1))),
              identical(flags, which(abs(stats::dffits(mod1)) > 2 * sqrt(mod1$rank/nobs(mod1)))),
              all(is.finite(mod1_dfbetas)), nrow(mod1_dfbetas) == nobs(mod1))
    cat(path, nobs(mod1), "observations,", length(flags), "DFFITS flags\n")
    if (startsWith(basename(path), "03")) {
      print(confint(mod1)[4, ])
      stopifnot(confint(mod1)[4, 2] < 0)
    }
  })
}

