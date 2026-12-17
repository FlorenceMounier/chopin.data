# Coordinate harmonisation and traceability across datasets.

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
