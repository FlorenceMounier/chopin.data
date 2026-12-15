test_that("substitution is explicit and preserves source records", {
  x <- tibble::tibble(concentration = c(2, NA, NA), censored = c(FALSE, TRUE, NA),
                      loq = c(.2, .4, NA), reported_value = c(2, 0, NA))
  expect_error(substitute_censored(x))
  expect_equal(substitute_censored(x, "LB")$concentration_used, c(2, 0, NA))
  expect_equal(substitute_censored(x, "MB")$concentration_used, c(2, .2, NA))
  expect_equal(substitute_censored(x, "UB")$concentration_used, c(2, .4, NA))
  expect_identical(substitute_censored(x, "UB")$reported_value, x$reported_value)
  x$loq[2] <- NA_real_
  expect_error(substitute_censored(x, "UB"), "LOQ")
})

test_that("strict sums, partial sums and profiles have a consistent NA policy", {
  x <- tibble::tibble(matrix = "benthos", sample_type = "pool", unit = "ng_gdw",
    substitution_method = "LB", sample_TAG = rep(c("missing", "partial", "zero", "positive"), each = 3),
    compound = rep(c("a", "b", "c"), 4), concentration_used = c(NA, NA, NA, 1, NA, 3, 0, 0, 0, 1, 2, 3))
  out <- sum_contamination(x, c("a", "b", "c"))
  out <- out[match(c("missing", "partial", "zero", "positive"), out$sample_TAG), ]
  expect_equal(out$sum_strict, c(NA, NA, 0, 6))
  expect_equal(out$sum_partial, c(NA, 4, 0, 6))
  expect_equal(out$n_available, c(0L, 2L, 3L, 3L))
  expect_equal(out$completeness, c(0, 2/3, 1, 1))
  profile <- contamination_profile(x, c("a", "b", "c"))
  expect_true(all(is.na(profile$relative_contribution[profile$sample_TAG != "positive"])))
  expect_equal(sum(profile$relative_contribution[profile$sample_TAG == "positive"]), 1)
  expect_identical(contamination_profile(profile, c("a", "b", "c")), profile)
  expect_true(all(is.na(sum_contamination(x[x$compound != "c", ], c("a", "b", "c"))$sum_strict)))
  expect_error(sum_contamination(rbind(x, x[1, ]), c("a", "b", "c")), "Duplicate")
  expect_error(sum_contamination(x, c("a", "a")), "panel")
  expect_error(sum_contamination(x, c("a", "b"), group_vars = "sample_TAG"), "aggregation")
})

test_that("conversion handles invalid percentages and preserves reported units", {
  x <- tibble::tibble(concentration = rep(10, 5), loq = rep(.1, 5),
    concentration_used = rep(10, 5), reported_value = rep(10, 5), unit = "ng_gdw",
    lip_dw_percent = c(10, 0, -5, 120, NA))
  expect_warning(y <- convert_conc_long(x, "lip_dw_percent", target_unit = "ng_glw", operation = "divide"), "invalid normalization")
  expect_equal(y$concentration, c(100, NA, NA, NA, NA))
  expect_equal(y$loq, c(1, NA, NA, NA, NA))
  expect_equal(y$concentration_used, y$concentration)
  expect_identical(y$reported_value, x$reported_value)
  expect_true(all(y$reported_unit == "ng_gdw"))
  expect_error(convert_conc_long(y, "lip_dw_percent", target_unit = "ng_glw"), "source unit")
  x$dry_content_percent <- rep(10, nrow(x))
  expect_equal(convert_conc_long(x[1, ], "dry_content_percent", target_unit = "ng_gww", operation = "multiply")$concentration, 1)
  expect_error(convert_conc_long(x[1, ], "lip_dw_percent", target_unit = "ng_gww", operation = "multiply"), "Incompatible")
  expect_equal(convert_conc_long(y[1, ], "lip_dw_percent", source_unit = "ng_glw", target_unit = "ng_gdw", operation = "multiply")$concentration, 10)
})

# Changing units or substitution invalidates any previously derived totals.
test_that("new scenarios do not retain stale derived sums", {
  x <- tibble::tibble(concentration = 1, censored = FALSE, loq = 0.1,
    unit = "ng_gdw", lip_dw_percent = 10, sum_strict = 999, relative_contribution = 1)
  z <- substitute_censored(x, "UB")
  expect_false(any(c("sum_strict", "relative_contribution") %in% names(z)))
  z$sum_strict <- 999
  y <- convert_conc_long(z, "lip_dw_percent", target_unit = "ng_glw", operation = "divide")
  expect_false("sum_strict" %in% names(y))
  expect_equal(y$concentration, 10)
})


test_that("substitution before conversion preserves missing normalisation", {
  x <- tibble::tibble(matrix = "benthos", sample_TAG = "example", sample_type = "pool",
    compound = c("a", "b"), unit = "ng_gdw", concentration = c(2, NA_real_),
    censored = c(FALSE, TRUE), loq = c(0.1, 0.4), reported_value = c(2, 0),
    lip_dw_percent = c(10, NA_real_))
  y <- convert_conc_long(substitute_censored(x, "UB"), "lip_dw_percent",
    target_unit = "ng_glw", operation = "divide")
  expect_equal(y$concentration_used, c(20, NA_real_))
  expect_equal(y$censored, x$censored)
  expect_equal(y$reported_value, x$reported_value)
  z <- sum_contamination(y, c("a", "b"))
  expect_equal(z$sum_partial, 20)
  expect_true(is.na(z$sum_strict))
  expect_equal(z$completeness, 0.5)
})
