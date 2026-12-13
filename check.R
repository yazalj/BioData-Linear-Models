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
    # Refit after dropping each flagged observation separately, as a diagnostic only.
    estimates <- coef(mod1)
    changes <- vapply(flags, function(i) {
      coef(lm(formula(mod1), data = model.frame(mod1)[-i, , drop = FALSE])) - estimates
    }, numeric(length(estimates)))
    stopifnot(all(is.finite(changes)))
    cat("Largest absolute change from omitting a single flagged row:\n")
    print(round(cbind(estimate = estimates, max_change = apply(abs(changes), 1, max)), 4))

    if (startsWith(basename(path), "03")) {
      print(confint(mod1)[4, ])
      stopifnot(confint(mod1)[4, 2] < 0)
    }
  })
}
