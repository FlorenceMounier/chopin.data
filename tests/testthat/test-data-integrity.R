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

test_that("Geographic coordinates are harmonised and traceable", {

  s <- chopin.data::sediment_samples
  i <- chopin.data::isotopes

  # ---- Coordinate types and geographical bounds ----

  for (x in list(s, i)) {

    expect_true(all(
      c("lat", "lon", "lat_raw", "lon_raw") %in% names(x)
    ))

    expect_type(x$lat, "double")
    expect_type(x$lon, "double")

    expect_type(x$lat_raw, "character")
    expect_type(x$lon_raw, "character")

    expect_true(all(
      is.na(x$lat) |
        (is.finite(x$lat) & abs(x$lat) <= 90)
    ))

    expect_true(all(
      is.na(x$lon) |
        (is.finite(x$lon) & abs(x$lon) <= 180)
    ))

    # No coordinates lost during conversion
    expect_identical(
      is.na(x$lat),
      is.na(x$lat_raw)
    )

    expect_identical(
      is.na(x$lon),
      is.na(x$lon_raw)
    )
  }

  # ---- Reference CHOPIN coordinate conversion ----

  ref <- s[
    s$sample_TAG == "6EM29",
  ]

  expect_equal(nrow(ref), 1L)

  expect_equal(
    ref$lat,
    49 + 28.004 / 60,
    tolerance = 1e-10
  )

  expect_equal(
    ref$lon,
    5.372 / 60,
    tolerance = 1e-10
  )

  # ---- CAPES coordinates remain unchanged ----

  capes <- i[i$source == "CAPES", ]

  expect_equal(
    capes$lat,
    as.numeric(capes$lat_raw),
    tolerance = 1e-10
  )

  expect_equal(
    capes$lon,
    as.numeric(capes$lon_raw),
    tolerance = 1e-10
  )

  # ---- Sediment coordinates propagated to isotopes ----

  iso_sed <- i[
    i$source == "CHOPIN" & i$matrix == "sediment",
  ]

  idx <- match(iso_sed$sample_TAG, s$sample_TAG)

  expect_equal(nrow(iso_sed), 24L)
  expect_false(anyNA(idx))

  expect_equal(iso_sed$lat, s$lat[idx])
  expect_equal(iso_sed$lon, s$lon[idx])

  expect_identical(
    iso_sed$lat_raw,
    s$lat_raw[idx]
  )

  expect_identical(
    iso_sed$lon_raw,
    s$lon_raw[idx]
  )
})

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

test_that("Digestive tract status and prey eligibility are consistent", {

  x <- chopin.data::soles_stomach

  # All observations have an explicitly recorded status
  expect_false(anyNA(x$status))

  expect_setequal(
    unique(x$status),
    c("prey", "waste", "parasite", "empty")
  )

  # Historical prey selection
  expected <- x$status %in% "prey" &
    !is.na(x$species) &
    x$species != "Ponte_nd"

  expect_equal(x$eligible_prey, expected)

  # Empty digestive tracts are excluded
  expect_false(any(
    x$eligible_prey[x$status == "empty"]
  ))

  # Fish eggs remain prey but are not eligible
  eggs <- x$species %in% "Ponte_nd"

  expect_true(all(x$status[eggs] == "prey"))
  expect_false(any(x$eligible_prey[eggs]))

})

test_that("Digestive tract counts are internally consistent", {

  x <- chopin.data::soles_stomach

  # Convert only for validation purposes.
  # Original observation codes remain unchanged.

  n_stomach <- suppressWarnings(as.numeric(x$N_stomach))
  n_gut <- suppressWarnings(as.numeric(x$N_gut))
  n_tract <- suppressWarnings(as.numeric(x$N_tract))

  # Select records with three available numerical counts

  valid <- is.finite(n_stomach) &
    is.finite(n_gut) &
    is.finite(n_tract)

  expect_gt(sum(valid), 0L)

  expect_equal(
    n_tract[valid],
    n_stomach[valid] + n_gut[valid]
  )

  # Numerical counts cannot be negative

  for (counts in list(n_stomach, n_gut, n_tract)) {

    expect_true(all(counts[!is.na(counts)] >= 0))

  }

})

test_that("Digestive tract content masses are non-negative", {

  x <- chopin.data::soles_stomach

  for (col in c(
    "mass_stomach_content_g",
    "mass_gut_content_g"
  )) {

    values <- x[[col]]

    expect_true(all(values[!is.na(values)] >= 0))

  }

})

test_that("Non-numerical abundance codes are restricted to waste", {

  x <- chopin.data::soles_stomach

  for (col in c("N_stomach", "N_gut", "N_tract")) {

    values <- as.character(x[[col]])

    numeric_values <- suppressWarnings(
      as.numeric(values)
    )

    non_numeric <- !is.na(values) &
      is.na(numeric_values)

    # The only non-numerical count code is "+"
    expect_true(all(
      values[non_numeric] == "+"
    ))

    # Presence codes apply only to waste
    expect_true(all(
      x$status[non_numeric] == "waste"
    ))

  }

})

test_that("Degradation scores follow the documented coding system", {

  x <- chopin.data::soles_stomach

  for (col in c(
    "degradation_stage_stomach",
    "degradation_stage_gut"
  )) {

    values <- as.character(x[[col]])

    values <- trimws(values[!is.na(values)])

    # Allow single scores or combined scores
    expect_true(all(
      grepl("^[1-3]([/-][1-3])*$", values)
    ))

  }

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

test_that("all current analytical panels can be aggregated without invalid profiles", {
  x <- chopin.data::contaminant_concentrations
  for (m in unique(x$matrix)) for (f in unique(x$family)) for (method in c("LB", "MB", "UB")) {
    sub <- x[x$matrix == m & x$family == f, ]
    panel <- unique(sub$compound)
    used <- substitute_censored(sub, method)
    res <- contamination_profile(used, panel)
    expect_false(any(is.infinite(res$relative_contribution) | is.nan(res$relative_contribution)))
    expect_true(all(is.na(res$relative_contribution[is.na(res$sum_strict) | res$sum_strict == 0])))
    pos <- res[is.finite(res$sum_strict) & res$sum_strict > 0, ]
    check <- dplyr::summarise(dplyr::group_by(pos, sample_TAG, sample_type),
                              total = sum(relative_contribution), .groups = "drop")
    expect_equal(check$total, rep(1, nrow(check)), tolerance = 1e-10)
  }
})


test_that("reported values equal all source concentration cells", {
  path <- system.file("extdata", "CHOPIN_general_DB.xlsx", package = "chopin.data", mustWork = TRUE)
  x <- chopin.data::contaminant_concentrations
  for (sheet in c("sediment", "benthos", "soles", "soles_G2_organotr")) {
    raw <- readxl::read_excel(path, sheet = sheet, trim_ws = TRUE, .name_repair = "minimal", guess_max = 100000L, na = c("", "NA"))
    names(raw) <- trimws(names(raw))
    raw$source_row <- seq_len(nrow(raw)) + 1L
    raw <- raw[!is.na(raw$sample_TAG), ]
    cols <- grep("_ng_gdw$", names(raw), value = TRUE)
    for (col in cols) {
      z <- x[x$source_sheet == sheet & x$compound == sub("_ng_gdw$", "", col), ]
      expect_equal(nrow(z), nrow(raw))
      expect_equal(z$reported_value[match(raw$source_row, z$source_row)], as.numeric(raw[[col]]))
    }
  }
})

test_that("Sediment carbon and nitrogen units are consistent", {

  x <- chopin.data::sediment_samples

  # Expected number of sediment samples and variables
  expect_equal(nrow(chopin.data::sediment_samples), 24L)
  expect_equal(ncol(chopin.data::sediment_samples), 37L)

  # Expected harmonised variable names
  expect_true(all(
    c(
      "Corg_percent",
      "N_percent",
      "Corg_mg_g",
      "Norg_mg_g",
      "Corg_mol_g",
      "Norg_mol_g",
      "C_over_N_mol"
    ) %in% names(x)
  ))

  # Obsolete variable names
  expect_false(any(
    c(
      "Corg_ng_g",
      "Corg_mol",
      "Norg_mol"
    ) %in% names(x)
  ))

  # Mass concentrations: percent to mg/g
  expect_equal(
    x$Corg_mg_g,
    x$Corg_percent * 10
  )

  expect_equal(
    x$Norg_mg_g,
    x$N_percent * 10
  )

  # Molar concentrations: mg/g to mol/g
  expect_equal(
    x$Corg_mol_g,
    x$Corg_mg_g / 1000 / 12
  )

  expect_equal(
    x$Norg_mol_g,
    x$Norg_mg_g / 1000 / 14
  )

  # Molar carbon-to-nitrogen ratio
  expect_equal(
    x$C_over_N_mol,
    x$Corg_mol_g / x$Norg_mol_g
  )

})

test_that("Estimated concentrations preserve source information", {

  x <- chopin.data::contaminant_concentrations

  # Logical variable
  expect_type(x$estimated, "logical")

  # Number of estimated concentrations
  expect_equal(sum(x$estimated %in% TRUE), 152L)
  expect_equal(sum(x$estimated %in% TRUE & x$family == "PCB"), 9L)
  expect_equal(sum(x$estimated %in% TRUE & x$family == "PFAS"), 123L)
  expect_equal(sum(x$estimated %in% TRUE & x$family == "HBCDD"), 20L)

  # Extract estimated concentrations
  z <- x[x$estimated %in% TRUE, ]

  # Estimated concentrations are positive
  expect_true(all(z$concentration > 0))

  # Estimated concentrations are below reference LOQ
  expect_true(all(z$concentration < z$loq))

  # Estimated values remain unchanged
  expect_equal(z$concentration, z$reported_value)

  # Estimated values are not left-censored
  expect_true(all(z$censored %in% FALSE))

  # Missing observations have an unknown estimation status
  expect_true(all(is.na(x$estimated[is.na(x$reported_value)])))

  # Censored observations are not numerical estimates
  expect_true(all(x$estimated[x$censored %in% TRUE] %in% FALSE))

  # Sediment PFOS isomers share the same reference LOQ

  pfos_sed <- with(
    x,
    matrix == "sediment" &
      compound %in% c("L.PFOS", "Br.PFOS") &
      censored %in% FALSE
  )
  expect_equal(sum(pfos_sed), 48L)
  expect_true(all(x$loq[pfos_sed] == 0.04))
  expect_equal(sum(x$estimated[pfos_sed] %in% TRUE), 10L)

  # Biological HBCDD concentrations confirmed above LOQ
  hbcdd_biota <- with(
    x,
    matrix %in% c("benthos", "sole") & family == "HBCDD" & censored %in% FALSE)
  expect_equal(sum(hbcdd_biota), 139L)
  expect_true(all(is.na(x$loq[hbcdd_biota])))
  expect_true(all(x$estimated[hbcdd_biota] %in% FALSE))

  # All positive concentrations have a known analytical status
  expect_false(
    any(is.na(x$estimated[x$censored %in% FALSE]))
  )

  # Substitution methods preserve estimated concentrations
  for (method in c("LB", "MB", "UB")) {
    result <- substitute_censored(z, method)
    expect_equal(
      result$concentration_used,
      z$concentration
    )
  }
})

test_that("Sample-specific HBCDD LOQs match analytical records", {

  ref <- chopin.data::hbcdd_loq
  x <- chopin.data::contaminant_concentrations

  keys <- c("matrix", "sample_TAG", "sample_type", "compound")

  expect_equal(nrow(ref), 125L)

  expect_false(anyNA(ref[, keys]))

  expect_equal(anyDuplicated(ref[, keys]), 0L)

  expect_true(all(ref$unit == "ng_gdw"))

  expect_true(all(is.finite(ref$loq) & ref$loq > 0))

  # Select corresponding analytical observations

  z <- x |>
    dplyr::filter(
      loq_source == "INFO_LOQ_HBCDD_biota"
    )

  expect_equal(nrow(z), nrow(ref))

  expect_equal(
    nrow(dplyr::anti_join(ref, z, by = keys)),
    0L
  )

  expect_equal(
    nrow(dplyr::anti_join(z, ref, by = keys)),
    0L
  )

  matched <- dplyr::inner_join(
    ref,
    z,
    by = keys,
    suffix = c("_ref", "_data"),
    relationship = "one-to-one"
  )

  expect_equal(
    matched$loq_ref,
    matched$loq_data
  )

  expect_true(all(matched$censored %in% TRUE))

})


test_that("PFBA non-detections and missing records are preserved", {

  x <- chopin.data::contaminant_concentrations

  pfba <- x |>
    dplyr::filter(compound == "PFBA")

  expect_equal(nrow(pfba), 148L)

  expect_equal(
    sum(pfba$censored %in% TRUE),
    134L
  )

  expect_equal(
    sum(is.na(pfba$reported_value)),
    14L
  )

  expect_false(
    any(pfba$censored %in% FALSE)
  )

  expect_true(
    all(pfba$loq[pfba$matrix == "sediment"] == 0.04)
  )

  expect_true(
    all(pfba$loq[pfba$matrix != "sediment"] == 36.06)
  )

})

test_that("each analytical sample has the expected matrix panel", {
  x <- chopin.data::contaminant_concentrations
  sizes <- x |> dplyr::count(matrix, sample_TAG, sample_type)
  expect_true(all(sizes$n[sizes$matrix == "sediment"] == 54L))
  expect_true(all(sizes$n[sizes$matrix != "sediment"] == 52L))
  expect_equal(sum(is.na(x$reported_value)), 738L)
  expect_equal(sum(x$censored %in% FALSE & x$estimated %in% FALSE), 3918L)
  meta <- chopin.data::contam_info
  expect_equal(nrow(meta), 54L)
  expect_setequal(unique(x$compound), meta$chemical)
  expect_true(all(x$loq[x$compound %in% c("L.PFOS", "Br.PFOS") & x$matrix != "sediment"] == 0.73))
})

test_that("Censoring thresholds are complete and correctly assigned", {

  x <- chopin.data::contaminant_concentrations

  z <- x |>
    dplyr::filter(censored %in% TRUE)

  # All source non-quantifications are left-censored at LOQ
  expect_equal(nrow(z), 2936L)
  expect_true(all(z$reported_value == 0))
  expect_true(all(is.na(z$concentration)))
  expect_true(all(z$estimated %in% FALSE))

  # Every censored observation has a valid numerical threshold
  expect_true(all(is.finite(z$loq) & z$loq > 0))
  expect_false(anyNA(z$loq_source))

  # No left-censored PCB observations
  expect_setequal(unique(z$family), c("PFAS", "HBCDD"))

  # PFAS: compound- and matrix-specific LOQs
  pfas <- z |>
    dplyr::filter(family == "PFAS")

  expect_equal(nrow(pfas), 2780L)
  expect_true(all(pfas$loq_source == "INFO_contam"))

  # HBCDD: sediment-specific reference LOQs
  hbcdd_sed <- z |>
    dplyr::filter(
      family == "HBCDD",
      matrix == "sediment"
    )

  expect_equal(nrow(hbcdd_sed), 31L)
  expect_true(all(hbcdd_sed$loq_source == "INFO_contam"))

  # HBCDD: sample-specific biological LOQs
  hbcdd_biota <- z |>
    dplyr::filter(
      family == "HBCDD",
      matrix %in% c("benthos", "sole")
    )

  expect_equal(nrow(hbcdd_biota), 125L)

  expect_true(all(
    hbcdd_biota$loq_source == "INFO_LOQ_HBCDD_biota"
  ))

  # Compare matrix-specific censoring thresholds
  # with the chemical metadata
  ref <- dplyr::bind_rows(pfas, hbcdd_sed) |>
    dplyr::left_join(
      chopin.data::contam_info |>
        dplyr::select(
          chemical,
          LOQ_sediment,
          LOQ_biote
        ),
      by = c("compound" = "chemical"),
      relationship = "many-to-one"
    ) |>
    dplyr::mutate(
      expected_loq = dplyr::if_else(
        matrix == "sediment",
        LOQ_sediment,
        LOQ_biote
      )
    )

  expect_equal(nrow(ref), 2811L)
  expect_false(anyNA(ref$expected_loq))
  expect_equal(ref$loq, ref$expected_loq)

  # Verify substitution scenarios
  lb <- substitute_censored(z, method = "LB")
  mb <- substitute_censored(z, method = "MB")
  ub <- substitute_censored(z, method = "UB")

  expect_equal(lb$concentration_used, rep(0, nrow(z)))
  expect_equal(mb$concentration_used, z$loq / 2)
  expect_equal(ub$concentration_used, z$loq)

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

test_that("empty digestive tracts are identifiable without excluding source fish", {
  x <- chopin.data::soles_stomach
  empty_ids <- unique(x$sample_TAG[x$status == "empty"])
  expect_length(empty_ids, 6L)
  expect_true(all(x$status[x$sample_TAG %in% empty_ids] == "empty"))
  expect_false(any(x$eligible_prey[x$sample_TAG %in% empty_ids]))
  expect_false(anyNA(x$N_tract[x$eligible_prey]))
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
