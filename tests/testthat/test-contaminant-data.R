# Source values, analytical panels, LOQs, censoring and aggregation.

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
