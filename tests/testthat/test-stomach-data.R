# Digestive tract observation status, prey counts, masses and eligibility.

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

test_that("empty digestive tracts are identifiable without excluding source fish", {
  x <- chopin.data::soles_stomach
  empty_ids <- unique(x$sample_TAG[x$status == "empty"])
  expect_length(empty_ids, 6L)
  expect_true(all(x$status[x$sample_TAG %in% empty_ids] == "empty"))
  expect_false(any(x$eligible_prey[x$sample_TAG %in% empty_ids]))
  expect_false(anyNA(x$N_tract[x$eligible_prey]))
})
