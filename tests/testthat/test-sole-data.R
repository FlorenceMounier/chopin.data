# Sole age classes, pool membership, dissection and mass reconstruction.

test_that("G0 and G2 metadata preserve sampling units", {
  s <- chopin.data::soles_samples
  g0 <- s[s$class == "G0", ]; g2 <- s[s$class == "G2", ]
  expect_equal(nrow(g0), 16L)
  expect_equal(sum(g0$n_fish), 303)
  expect_equal(g0$mass_mean_ind_gww, g0$mass_mean_recorded_gww, tolerance = 1e-6)
  expect_true(all(is.na(g0$mass_tot_gww)))
  expect_equal(nrow(g2), 33L)
  expect_equal(length(unique(g2$sample_TAG)), 11L)
  expect_false(anyNA(g2$taxa))
  expect_true(all(g2$species == "Solea_solea"))
  expect_false(any(grepl("_ng_gdw$", names(s))))
})

test_that("G0 individual biometrics are consistently recorded", {
  x <- chopin.data::soles_G0_pools_biometrics
  expect_equal(nrow(x), 303L)
  # ---- Wet mass variables ----

  mass_cols <- c(
    "mass_tot_gww",
    "mass_liver_gww",
    "mass_tract_gww",
    "mass_eviscerated_gww"
  )

  for (col in mass_cols) {
    expect_type(x[[col]], "double")

    values <- x[[col]][!is.na(x[[col]])]
    expect_true(all(is.finite(values)))
    expect_true(all(values > 0))

  }

  # Total wet masses are available for all individuals
  expect_false(anyNA(x$mass_tot_gww))

  # Expected number of available organ measurements
  expect_equal(
    sum(!is.na(x$mass_liver_gww)),
    184L
  )
  expect_equal(
    sum(!is.na(x$mass_tract_gww)),
    269L
  )
  expect_equal(
    sum(!is.na(x$mass_eviscerated_gww)),
    269L
  )

  # ---- Sampling programmes ----
  expect_false(anyNA(x$program))
  expect_setequal(
    unique(x$program),
    c("CHOPIN", "CAPES+", "P2000")
  )
  expect_equal(sum(x$program == "CHOPIN"), 230L)
  expect_equal(sum(x$program == "CAPES+"), 66L)
  expect_equal(sum(x$program == "P2000"), 7L)

  # Autumn programme assignments

  autumn <- x |>
    dplyr::filter(season == "autumn")
  expect_equal(nrow(autumn), 98L)
  expect_equal(sum(autumn$program == "CAPES+"), 33L)
  expect_equal(sum(autumn$program == "CHOPIN"), 65L)

  # ---- Otolith collection and storage status ----
  expect_type(x$otolith, "character")
  expect_false(anyNA(x$otolith))
  expect_setequal(
    unique(x$otolith),
    c("stored", "not collected")
  )
  expect_equal(
    sum(x$otolith == "stored"),
    61L
  )
  expect_equal(
    sum(x$otolith == "not collected"),
    242L
  )
})

test_that("Sole sample preparation and concentration basis are explicitly documented", {
  x <- chopin.data::soles_samples
  expect_false(anyNA(x$sample_preparation))

  g0 <- dplyr::filter(x, class == "G0")
  g1 <- dplyr::filter(x, class == "G1")
  g2 <- dplyr::filter(x, class == "G2")
  expect_equal(nrow(g0), 16L)
  expect_equal(nrow(g1), 25L)
  expect_equal(nrow(g2), 33L)
  expect_true(all(g0$sample_type == "pool"))
  expect_true(all(g1$sample_type == "whole body"))
  expect_true(all(
    g0$sample_preparation == "pooled eviscerated fish"
  ))
  expect_true(all(
    g1$sample_preparation == "individual eviscerated fish"
  ))
  expect_setequal(
    unique(g2$sample_preparation),
    c(
      "eviscerated body excluding liver and gonads",
      "isolated liver",
      "isolated gonads"
    )
  )
  expect_true(all(g2$sex == "F"))

  # ---- Concentration reporting basis ----
  expect_type(x$concentration_basis, "character")
  expect_false(anyNA(x$concentration_basis))
  expect_true(all(g0$concentration_basis == "whole fish before dissection"))
  expect_true(all(g1$concentration_basis == "whole fish before dissection"))
  expect_equal(g2$concentration_basis, g2$sample_type)
  expect_setequal(
    unique(x$concentration_basis),
    c(
      "whole fish before dissection",
      "liver",
      "gonads",
      "rest"
    )
  )
})

test_that("G0 biometric quality-control decisions are preserved", {
  x <- chopin.data::soles_G0_pools_biometrics

  # ---- Invalid eviscerated wet mass ----

  excluded <- x |>
    dplyr::filter(
      fish_TAG == "4-10-17/FN1-Sole-G0/5"
    )
  expect_equal(nrow(excluded), 1L)
  expect_true(is.na(excluded$mass_eviscerated_gww))

  # Other measurements must be retained
  expect_equal(excluded$mass_tot_gww, 10.1215)
  expect_equal(excluded$mass_liver_gww, 0.310)
  expect_equal(excluded$mass_tract_gww, 1.385)
  expect_false(is.na(excluded$observations))

  # ---- Verify preservation of the original invalid value ----

  path <- system.file(
    "extdata",
    "CHOPIN_general_DB.xlsx",
    package = "chopin.data",
    mustWork = TRUE
  )

  raw <- readxl::read_excel(
    path,
    sheet = "solesG0pools"
  ) |>
    dplyr::filter(
      fish_TAG == "4-10-17/FN1-Sole-G0/5"
    )
  expect_equal(nrow(raw), 1L)
  expect_equal(raw$mass_eviscerated_gww, 30.4)
})

test_that("G0 eviscerated wet masses are correctly reconstructed", {
  b <- chopin.data::soles_G0_pools_biometrics

  g0 <- chopin.data::soles_samples |>
    dplyr::filter(class == "G0")

  # ---- Individual mass harmonisation ----

  # Liver weighed separately
  separate_liver <- !is.na(b$mass_liver_gww) &
    !is.na(b$mass_eviscerated_gww)
  expect_equal(
    b$mass_eviscerated_with_liver_gww[separate_liver],
    b$mass_eviscerated_gww[separate_liver] +
      b$mass_liver_gww[separate_liver]
  )

  # Liver already included in the eviscerated mass
  included_liver <- is.na(b$mass_liver_gww) &
    !is.na(b$mass_eviscerated_gww)
  expect_equal(
    b$mass_eviscerated_with_liver_gww[included_liver],
    b$mass_eviscerated_gww[included_liver]
  )

  # Missing eviscerated mass cannot be reconstructed
  missing_mass <- is.na(b$mass_eviscerated_gww)
  expect_true(all(
    is.na(b$mass_eviscerated_with_liver_gww[missing_mass])
  ))

  # Harmonisation must not change mass availability
  expect_equal(
    sum(!is.na(b$mass_eviscerated_with_liver_gww)),
    sum(!is.na(b$mass_eviscerated_gww))
  )

  # Independently reconstruct pool-level metadata
  ref <- b |>
    dplyr::group_by(sample_TAG) |>
    dplyr::summarise(

      n_expected = dplyr::n(),

      n_available = sum(
        !is.na(mass_eviscerated_with_liver_gww)
      ),

      mass_expected = if (
        anyNA(mass_eviscerated_with_liver_gww)
      ) {
        NA_real_
      } else {
        sum(mass_eviscerated_with_liver_gww)
      },

      .groups = "drop"
    )

  matched <- g0 |>
    dplyr::left_join(
      ref,
      by = "sample_TAG",
      relationship = "one-to-one"
    )
  expect_equal(nrow(matched), 16L)
  expect_equal(
    matched$n_fish,
    matched$n_expected
  )
  expect_equal(
    matched$n_fish_eviscerated_mass,
    matched$n_available
  )
  expect_equal(
    matched$eviscerated_mass_completeness,
    matched$n_available / matched$n_expected
  )
  expect_equal(
    matched$mass_pool_eviscerated_gww,
    matched$mass_expected
  )

  # No partial pool mass is reported as a complete pool mass
  incomplete_pool <- matched$n_available < matched$n_expected
  expect_true(all(
    is.na(matched$mass_pool_eviscerated_gww[incomplete_pool])
  ))

  # Harmonised eviscerated mass cannot exceed total wet mass

  valid <- !is.na(b$mass_eviscerated_with_liver_gww) &
    !is.na(b$mass_tot_gww)
  expect_true(all(
    b$mass_eviscerated_with_liver_gww[valid] <=
      b$mass_tot_gww[valid]
  ))
})

test_that("Individual organ masses do not exceed total wet mass", {
  x <- chopin.data::soles_G0_pools_biometrics

  for (col in c(
    "mass_liver_gww",
    "mass_tract_gww",
    "mass_eviscerated_gww"
  )) {
    valid <- !is.na(x[[col]]) &
      !is.na(x$mass_tot_gww)
    expect_true(
      all(x[[col]][valid] <= x$mass_tot_gww[valid])
    )

  }
})

test_that("G2 eviscerated wet masses are correctly reconstructed", {
  x <- chopin.data::soles_samples |>
    dplyr::filter(class == "G2")
  expect_equal(nrow(x), 33L)
  expect_equal(
    dplyr::n_distinct(x$sample_TAG),
    11L
  )
  expect_true(all(x$sex == "F"))
  expect_true(all(
    is.finite(x$mass_tissue_gww) &
      x$mass_tissue_gww > 0
  ))

  ref <- x |>
    dplyr::group_by(sample_TAG) |>
    dplyr::summarise(

      n_tissue = dplyr::n(),

      complete_panel = setequal(
        sample_type,
        c("rest", "liver", "gonads")
      ),

      mass_expected = sum(mass_tissue_gww),

      n_mass_values = dplyr::n_distinct(
        mass_G2_eviscerated_gww
      ),

      mass_reconstructed = dplyr::first(
        mass_G2_eviscerated_gww
      ),

      .groups = "drop"
    )
  expect_equal(nrow(ref), 11L)
  expect_true(all(ref$n_tissue == 3L))
  expect_true(all(ref$complete_panel))
  expect_true(all(ref$n_mass_values == 1L))
  expect_false(anyNA(ref$mass_reconstructed))
  expect_equal(
    ref$mass_reconstructed,
    ref$mass_expected
  )
  expect_equal(
    range(ref$mass_reconstructed),
    c(145.290, 256.863),
    tolerance = 1e-6
  )
})

test_that("G0 fish and pool identifiers are complete and unique", {
  b <- chopin.data::soles_G0_pools_biometrics
  g0 <- dplyr::filter(chopin.data::soles_samples, class == "G0")
  expect_false(anyNA(b$fish_TAG))
  expect_equal(anyDuplicated(b$fish_TAG), 0L)
  expect_setequal(unique(b$sample_TAG), g0$sample_TAG)
  expect_equal(sum(!is.na(b$mass_eviscerated_with_liver_gww)), 269L)
  expect_equal(sum(!is.na(g0$mass_pool_eviscerated_gww)), 11L)
})
