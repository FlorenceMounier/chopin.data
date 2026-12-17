# Machine-readable metadata coverage and key integrity.

test_that("machine-readable dictionary covers every distributed table column", {
  p <- system.file(
    "extdata",
    "data_dictionary.csv",
    package = "chopin.data",
    mustWork = TRUE
  )

  d <- readr::read_csv(p, show_col_types = FALSE)

  # ---- Check dictionary structure ----

  expected_columns <- c(
    "dataset",
    "variable",
    "r_type",
    "unit",
    "description",
    "key_role",
    "provenance",
    "missing_convention",
    "allowed_values"
  )
  expect_named(d, expected_columns)

  # Stop further checks if the CSV structure is invalid
  if (!all(expected_columns %in% names(d))) {
    return(invisible(NULL))
  }

  # ---- Check dictionary keys ----
  expect_false(anyNA(d$dataset))
  expect_false(anyNA(d$variable))
  expect_equal(anyDuplicated(d[, c("dataset", "variable")]), 0L)
  expect_equal(length(unique(d$dataset)), 12L)

  # ---- Check variable coverage ----

  for (nm in unique(d$dataset)) {
    obj <- getExportedValue("chopin.data", nm)
    expect_setequal(d$variable[d$dataset == nm], names(obj))
  }
})
