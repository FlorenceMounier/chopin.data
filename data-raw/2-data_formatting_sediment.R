# Sediment preparation
# Assign sample identity, harmonize seasonal labels, build the long concentration table and separate sediment characteristics.
# Inputs and outputs are local to the build environment in 00_RUN_ALL_FROM_SCRATCH.R.

sediment_raw <- read_source_sheet(source_path, "sediment", "sample_TAG") |>
  mutate(matrix = "sediment", sample_type = "sediment", season = harmonize_season(season))

# Convert raw measurements without substitution; retain blanks and source zeros.
sed_contam_long <- prepare_contamination_long(sediment_raw, contam_info, "sediment", hbcdd_loq)

# Keep sample descriptors separate to avoid repeating sediment properties for every analyte.
sediment_samples <- sample_metadata(sediment_raw)

# =====================================================
# Geographic coordinate harmonisation
# =====================================================

# ---- Convert degrees and decimal minutes to decimal degrees ----

ddm_to_dd <- function(x) {

  x <- stringr::str_trim(as.character(x))

  parts <- stringr::str_match(
    x,
    "^([NSEW])\\s*(\\d{1,3})\\s*°\\s*(\\d+(?:[.,]\\d+)?)\\s*['′]?$"
  )

  degrees <- as.numeric(parts[, 3])

  minutes <- as.numeric(
    stringr::str_replace(parts[, 4], ",", ".")
  )

  hemisphere <- parts[, 2]

  dd <- degrees + minutes / 60

  dd[hemisphere %in% c("S", "W")] <-
    -dd[hemisphere %in% c("S", "W")]

  invalid <- !is.na(x) & (
    is.na(dd) | minutes >= 60
  )

  if (any(invalid)) {
    stop(
      "Invalid geographic coordinates: ",
      paste(unique(x[invalid]), collapse = ", ")
    )
  }

  dd
}

# ---- Preserve and harmonise geographic coordinates ----

sediment_samples <- sediment_samples |>
  mutate(
    lat_raw = as.character(lat),
    lon_raw = as.character(lon),
    lat = ddm_to_dd(lat_raw),
    lon = ddm_to_dd(lon_raw)
  )

# ---- Validate geographic coordinates ----

stopifnot(
  all(is.na(sediment_samples$lat) |
        abs(sediment_samples$lat) <= 90),

  all(is.na(sediment_samples$lon) |
        abs(sediment_samples$lon) <= 180),

  identical(
    is.na(sediment_samples$lat),
    is.na(sediment_samples$lat_raw)
  ),

  identical(
    is.na(sediment_samples$lon),
    is.na(sediment_samples$lon_raw)
  )
)
