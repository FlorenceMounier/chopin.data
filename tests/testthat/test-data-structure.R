# Cross-table keys, source record identity and analytical sample linkage.

test_that("the rebuilt analytical table retains the workbook contract", {
  x <- chopin.data::contaminant_concentrations
  keys <- c("matrix", "sample_TAG", "sample_type", "compound")
  expect_equal(nrow(x), 7744L)
  expect_equal(anyDuplicated(x[, keys]), 0L)
  expect_false(anyNA(x[, keys]))
  expect_true(all(x$unit == "ng_gdw"))
  expect_identical(x$censored, ifelse(is.na(x$reported_value), NA, x$reported_value == 0))
  expect_equal(sum(x$censored %in% TRUE), 2936L)
  expect_equal(sum(x$censored %in% TRUE & x$family == "PFAS"), 2780L)
  expect_equal(sum(x$censored %in% TRUE & x$family == "HBCDD"), 156L)
  expect_true(all(is.finite(x$loq[x$censored %in% TRUE]) & x$loq[x$censored %in% TRUE] > 0))
  expect_true(all(is.na(x$concentration[!(x$censored %in% FALSE)])))
  expect_equal(x$concentration[x$censored %in% FALSE], x$reported_value[x$censored %in% FALSE])
  expect_equal(sum(x$censored %in% FALSE & !is.na(x$loq) & x$concentration < x$loq, na.rm = TRUE), 152L)
  expect_true(all(x$censored[x$loq_source %in% "INFO_LOQ_HBCDD_biota"]))
  s <- dplyr::bind_rows(lapply(list(chopin.data::sediment_samples, chopin.data::benthos_samples,
                                 chopin.data::soles_samples), function(z) z[, keys[1:3]]))
  expect_equal(nrow(s), 148L)
  expect_equal(anyDuplicated(s), 0L)
  expect_equal(nrow(dplyr::anti_join(x, s, by = keys[1:3])), 0L)
  expect_equal(nrow(dplyr::anti_join(s, x, by = keys[1:3])), 0L)
})

test_that("all source dietary records and isotope identifiers are retained", {
  s <- chopin.data::soles_stomach
  expect_equal(nrow(s), 3373L)
  expect_equal(length(unique(s$sample_TAG)), 568L)
  expect_equal(sum(s$eligible_prey), 2373L)
  expect_equal(length(unique(s$sample_TAG[s$eligible_prey])), 552L)
  expect_setequal(unique(s$species[s$eligible_prey]), chopin.data::species_classif$scientific_name)

  i <- chopin.data::isotopes
  expect_equal(nrow(i), 307L)
  expect_equal(anyDuplicated(i[, c("source_sheet", "source_row")]), 0L)
  expect_equal(sum(i$sample_TAG == "NEPTCIR_12_D1566"), 1L)
  expect_equal(sum(i$sample_TAG == "Solea_solea_CF5-C6_C0806"), 1L)
  expect_equal(anyDuplicated(i[, c("source", "matrix", "sample_TAG")]), 0L)
})
