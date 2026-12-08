test_that("build keys distinguish tissue records", {
  keys <- chopin.data:::build_keys()
  x <- tibble::tibble(matrix = "sole", sample_TAG = "fish", sample_type = c("rest", "liver"))
  expect_silent(chopin.data:::assert_key(x, keys$sample, "fish tissues"))
  expect_error(chopin.data:::assert_key(rbind(x, x[1, ]), keys$sample, "fish tissues"), "duplicate")
  expect_identical(chopin.data:::harmonize_sample_type(c(" WB ", "rest")), c("whole body", "rest"))
  expect_identical(chopin.data:::harmonize_season(c("june", "october")), c("spring", "autumn"))
})

test_that("the local analytical builder preserves positive, censored and missing values", {
  raw <- tibble::tibble(matrix = "sediment", sample_TAG = c("a", "b", "c"),
    sample_type = "sediment", source_sheet = "sediment", source_row = 2:4,
    PFBA_ng_gdw = c(0, 0.02, NA_real_))
  info <- tibble::tibble(chemical = "PFBA", family = "PFAS", sub_family = "PFCAs",
    LOQ_sediment = 0.04, LOQ_biote = 36.06)
  out <- chopin.data:::prepare_contamination_long(raw, info, "sediment", NULL)
  expect_equal(out$reported_value, c(0, 0.02, NA_real_))
  expect_equal(out$concentration, c(NA_real_, 0.02, NA_real_))
  expect_identical(out$censored, c(TRUE, FALSE, NA))
  expect_identical(out$estimated, c(FALSE, TRUE, NA))
  expect_equal(out$loq, rep(0.04, 3))
  expect_error(chopin.data:::prepare_contamination_long(raw, info, "sole", NULL), "matrix")
  info$LOQ_sediment <- 0
  expect_error(chopin.data:::prepare_contamination_long(raw, info, "sediment", NULL), "valid LOQ")
})

test_that("individual HBCDD limits are reimported exactly", {
  path <- system.file("extdata", "CHOPIN_general_DB.xlsx", package = "chopin.data", mustWork = TRUE)
  ref <- chopin.data:::read_hbcdd_loq(path)
  expect_equal(ref, chopin.data::hbcdd_loq)
})
