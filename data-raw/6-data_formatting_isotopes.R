# ============================================================
# Stable isotope records
# ============================================================
# Combine CAPES and CHOPIN stable isotope records.
# Harmonise total length measurements to centimetres while
# preserving original numerical values and source units.
#
# Retain unresolved historical conflicts for manual review.
# Source worksheet and row number identify each isotope record.
#
# Inputs and outputs are local to the build environment
# defined in 00_RUN_ALL_FROM_SCRATCH.R.


# ---- CAPES benthic invertebrates ----------------------------

benthos_isotopes_CAPES <- read_source_sheet(
  source_path,
  "isotopes_benth_CAPES",
  "sample_TAG"
) |>
  mutate(
    source = "CAPES",
    matrix = "benthos",
    species_raw = species,
    species = if_else(
      species %in% c(
        "Nepthys",
        "Nephtys",
        "Nepthys_sp",
        "Nephtys_assimilis",
        "Nephtys_caeca",
        "Nephtys_cirrosa",
        "Nephtys_hombergii"
      ),
      "Nephtys_sp",
      species
    )
  ) |>
  left_join(
    benthos_info,
    by = "species",
    relationship = "many-to-one"
  )


# ---- CAPES common sole --------------------------------------
# CAPES sole records are kept independently of contamination
# sample identity.
# Original lengths are expressed in mm and converted to cm.

soles_isotopes_CAPES <- read_source_sheet(
  source_path,
  "isotopes_fish_CAPES",
  "sample_TAG"
) |>
  mutate(
    source = "CAPES",
    matrix = "sole",
    species_raw = species
  ) |>
  left_join(
    soles_info,
    by = "species",
    relationship = "many-to-one"
  ) |>
  mutate(
    length_TL_source = length_TL_mm,
    length_TL_source_unit = if_else(
      !is.na(length_TL_mm),
      "mm",
      NA_character_
    ),
    length_TL_cm = length_TL_mm / 10
  ) |>
  select(-length_TL_mm)


# ---- CHOPIN stable isotope records ---------------------------
# Select relevant sample metadata and retain records with
# at least one available stable isotope measurement.

iso_cols <- c(
  "year", "season",
  "zone", "site",
  "lat", "lon", "lat_raw", "lon_raw",
  "species",
  "labels",
  "taxa",
  "feeding_mode",
  "mobility",
  "sample_TAG",
  "lip_dw_percent",
  "delta13C",
  "delta15N",
  "matrix", "sample_type",
  "source_sheet",
  "source_row",
  "class",
  "length_TL_cm",
  "species_raw"
)


# CHOPIN total lengths are already expressed in cm.
# Preserve original values and units for traceability.

# ---- Harmonise CHOPIN isotope records ----

chopin_iso <- function(x) {

  x <- x |>
    filter(
      !is.na(delta13C) | !is.na(delta15N)
    ) |>
    select(any_of(c(iso_cols, "length_TL_cm")))

  # Ensure length column exists for all matrices
  if (!"length_TL_cm" %in% names(x)) {
    x$length_TL_cm <- rep(NA_real_, nrow(x))
  }

  x |>
    mutate(
      source = "CHOPIN",

      # Preserve original length measurements
      length_TL_source = length_TL_cm,

      length_TL_source_unit = if_else(
        is.na(length_TL_cm),
        NA_character_,
        "cm"
      ),

      # Analytical protocol
      isotope_protocol = case_when(
        matrix == "sediment" ~ "CHOPIN_sediment",
        matrix %in% c("sole", "benthos") ~ "CHOPIN_biota",
        TRUE ~ NA_character_
      ),

      # Analyst
      isotope_analyst = "Marine Gallien",

      # Lipid treatment
      isotope_lipid_treatment = case_when(
        matrix == "sediment" ~ "not applicable",
        matrix %in% c("sole", "benthos") ~ "solvent extraction",
        TRUE ~ NA_character_
      ),

      # Material subjected to isotope analysis
      isotope_material = case_when(
        matrix == "sole" ~ "eviscerated fish homogenate",
        matrix == "benthos" ~ "benthic biological material",
        matrix == "sediment" ~ "sediment",
        TRUE ~ NA_character_
      ),

      # Carbon isotope value status
      delta13C_value_type = case_when(
        is.na(delta13C) ~ NA_character_,
        matrix == "sediment" ~ "measured after acidification",
        matrix %in% c("sole", "benthos") ~
          "measured after solvent extraction",
        TRUE ~ NA_character_
      )
    )
}

# ---- Document CAPES isotope analytical protocols ----

capes_iso <- function(x) {

  if (!"lat" %in% names(x)) {
    x$lat <- rep(NA_real_, nrow(x))
  }

  if (!"lon" %in% names(x)) {
    x$lon <- rep(NA_real_, nrow(x))
  }

  x |>
    mutate(
      source = "CAPES",
      year = 2019L,

      # GPS positions
      lat_raw = as.character(lat),
      lon_raw = as.character(lon),
      lat = as.numeric(lat),
      lon = as.numeric(lon),

      # Analytical protocol
      isotope_protocol = "CAPES_biota",

      # Analyst
      isotope_analyst = "Louise Day",

      # Lipid treatment
      isotope_lipid_treatment =
        "mathematical normalization if C:N > 3.5",

      # Material subjected to isotope analysis
      isotope_material = case_when(
        matrix == "sole" ~ "white dorsal muscle",
        matrix == "benthos" ~ "benthic biological material",
        TRUE ~ NA_character_
      ),

      # Carbon isotope value status
      delta13C_value_type = if_else(
        is.na(delta13C),
        NA_character_,
        "final value after lipid normalization protocol"
      )
    )
}

# ---- Assemble isotope records ----

isotopes <- list(
  capes_iso(benthos_isotopes_CAPES),
  capes_iso(soles_isotopes_CAPES),
  chopin_iso(sediment_samples),
  chopin_iso(benthos_samples),
  chopin_iso(soles_samples)) |>
  bind_rows()

# ---- Validate source record identity ------------------------
# Each record must be uniquely identified by its original
# worksheet and row number.

assert_key(
  isotopes,
  c("source_sheet", "source_row"),
  "isotope source records"
)

# ---- Validate isotope protocol metadata ----

if (
  anyNA(isotopes$isotope_protocol) ||
  anyNA(isotopes$isotope_analyst) ||
  anyNA(isotopes$isotope_lipid_treatment) ||
  anyNA(isotopes$isotope_material) ||
  any(
    !is.na(isotopes$delta13C) &
    is.na(isotopes$delta13C_value_type)
  )
) {
  stop("Incomplete isotope protocol metadata")
}

# ---- Identify unresolved isotope conflicts ------------------
# Preserve repeated sample identifiers for manual review.
# Never silently deduplicate conflicting historical records.
#
# This diagnostic object is exported by the main build script
# to data-raw/validation/isotope_conflicts.csv.

isotope_conflicts <- isotopes |>
  group_by(source, matrix, sample_TAG) |>
  filter(n() > 1L) |>
  ungroup()
