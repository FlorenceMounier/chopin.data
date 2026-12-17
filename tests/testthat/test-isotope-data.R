# Sampling years, lengths, isotope provenance, coverage and analytical protocols.

test_that("CAPES sampling year is preserved", {
  x <- chopin.data::isotopes

  capes <- x[x$source == "CAPES", ]
  expect_equal(nrow(capes), 274L)
  expect_false(anyNA(capes$year))
  expect_true(all(capes$year == 2019))
  expect_setequal(
    unique(capes$season),
    c("spring", "autumn")
  )
})

test_that("CAPES and CHOPIN total lengths are correctly harmonised", {
  x <- chopin.data::isotopes

  # Expected dataset dimensions
  expect_equal(nrow(x), 307L)
  expect_equal(ncol(x), 36L)

  # CAPES sole measurements
  capes <- x |>
    dplyr::filter(
      source == "CAPES",
      matrix == "sole"
    )
  expect_equal(nrow(capes), 174L)
  expect_true(all(capes$length_TL_source_unit == "mm"))
  expect_equal(
    capes$length_TL_cm,
    capes$length_TL_source / 10
  )
  expect_equal(
    range(capes$length_TL_source),
    c(36, 253)
  )
  expect_equal(
    range(capes$length_TL_cm),
    c(3.6, 25.3)
  )

  # Age-specific length ranges
  expect_equal(
    range(capes$length_TL_cm[capes$class == "G0"]),
    c(3.6, 16.5)
  )
  expect_equal(
    range(capes$length_TL_cm[capes$class == "G1"]),
    c(12.5, 25.3)
  )

  # CHOPIN lengths were already expressed in cm
  chopin <- x |>
    dplyr::filter(
      source == "CHOPIN",
      !is.na(length_TL_cm)
    )
  expect_gt(nrow(chopin), 0L)
  expect_true(all(chopin$length_TL_source_unit == "cm"))
  expect_equal(
    chopin$length_TL_cm,
    chopin$length_TL_source
  )

  # Original CAPES values must match the source workbook
  path <- system.file(
    "extdata",
    "CHOPIN_general_DB.xlsx",
    package = "chopin.data",
    mustWork = TRUE
  )

  raw <- readxl::read_excel(
    path,
    sheet = "isotopes_fish_CAPES"
  ) |>
    dplyr::mutate(source_row = dplyr::row_number() + 1L)
  expect_equal(
    capes$length_TL_source,
    raw$length_TL_mm[
      match(capes$source_row, raw$source_row)
    ]
  )

  # Length measurements are not applicable to
  # sediment or benthic invertebrate records.

  non_fish <- x |>
    dplyr::filter(matrix %in% c("sediment", "benthos"))
  expect_true(all(is.na(non_fish$length_TL_cm)))
  expect_true(all(is.na(non_fish$length_TL_source)))
  expect_true(all(is.na(non_fish$length_TL_source_unit)))
})

test_that("isotope source values and coverage are preserved", {
  x <- chopin.data::isotopes
  expect_setequal(unique(x$matrix), c("sediment", "benthos", "sole"))
  expect_equal(sum(x$source == "CAPES" & x$matrix == "benthos"), 100L)
  expect_equal(sum(x$source == "CAPES" & x$matrix == "sole"), 174L)
  expect_equal(sum(x$source == "CHOPIN" & x$matrix == "benthos"), 8L)
  expect_equal(sum(x$source == "CHOPIN" & x$matrix == "sole"), 1L)
  expect_equal(sum(x$source == "CHOPIN" & x$matrix == "sediment"), 24L)
  p <- system.file("extdata", "CHOPIN_general_DB.xlsx", package = "chopin.data", mustWork = TRUE)
  for (sheet in unique(x$source_sheet)) {
    raw <- readxl::read_excel(p, sheet = sheet, guess_max = 100000L, na = c("", "NA"))
    z <- x[x$source_sheet == sheet, ]
    for (col in c("delta13C", "delta15N")) {
      expect_equal(z[[col]], as.numeric(raw[[col]][z$source_row - 1L]))
    }
  }
})

test_that("Isotope analytical protocols are explicitly documented", {
  x <- chopin.data::isotopes
  expect_type(x$isotope_protocol, "character")
  expect_type(x$isotope_analyst, "character")
  expect_type(x$isotope_lipid_treatment, "character")
  expect_false(anyNA(x$isotope_protocol))
  expect_false(anyNA(x$isotope_lipid_treatment))
  expect_setequal(
    unique(x$isotope_protocol),
    c(
      "CHOPIN_biota",
      "CHOPIN_sediment",
      "CAPES_biota"
    )
  )

  chopin_biota <- x |>
    dplyr::filter(
      source == "CHOPIN",
      matrix %in% c("sole", "benthos")
    )

  capes_biota <- x |>
    dplyr::filter(source == "CAPES")

  sediments <- x |>
    dplyr::filter(matrix == "sediment")
  expect_equal(nrow(chopin_biota), 9L)
  expect_equal(nrow(capes_biota), 274L)
  expect_equal(nrow(sediments), 24L)
  expect_true(all(chopin_biota$isotope_protocol == "CHOPIN_biota"))
  expect_true(all(chopin_biota$isotope_analyst == "Marine Gallien"))
  expect_true(all(chopin_biota$isotope_lipid_treatment == "solvent extraction"))
  expect_true(all(capes_biota$isotope_protocol == "CAPES_biota"))
  expect_true(all(capes_biota$isotope_analyst == "Louise Day"))
  expect_true(all(
    capes_biota$isotope_lipid_treatment ==
      "mathematical normalization if C:N > 3.5"
  ))
  expect_true(all(
    sediments$isotope_protocol == "CHOPIN_sediment"
  ))
  expect_true(all(
    sediments$isotope_lipid_treatment == "not applicable"
  ))
})

test_that("Sediment isotope measurements are consistently distributed", {
  s <- chopin.data::sediment_samples
  i <- chopin.data::isotopes |>
    dplyr::filter(
      source == "CHOPIN",
      matrix == "sediment"
    )
  expect_equal(nrow(s), 24L)
  expect_equal(nrow(i), 24L)

  # All sediment samples have both isotope signatures
  expect_false(anyNA(s$delta13C))
  expect_false(anyNA(s$delta15N))
  expect_false(anyNA(i$delta13C))
  expect_false(anyNA(i$delta15N))

  # Sampling years
  expect_equal(sum(i$year == 2017), 16L)
  expect_equal(sum(i$year == 2018), 8L)

  # Verified source ranges
  expect_equal(range(i$delta13C), c(-26.4, -24.6))
  expect_equal(range(i$delta15N), c(6.4, 7.5))

  # Sample identity
  expect_setequal(i$sample_TAG, s$sample_TAG)
  expect_equal(anyDuplicated(i$sample_TAG), 0L)
  expect_true(all(i$sample_type == "sediment"))
  expect_true(all(i$source_sheet == "sediment"))

  # Isotope values must be identical across both datasets
  idx <- match(i$sample_TAG, s$sample_TAG)
  expect_equal(i$delta13C, s$delta13C[idx])
  expect_equal(i$delta15N, s$delta15N[idx])
  expect_equal(i$year, s$year[idx])

  # Taxonomic information is not applicable
  expect_true(all(is.na(i$species)))
  expect_true(all(is.na(i$class)))
})
