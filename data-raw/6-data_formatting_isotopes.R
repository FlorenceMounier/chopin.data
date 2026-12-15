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
  "year",
  "season",
  "zone",
  "site",
  "lat",
  "lon",
  "species",
  "labels",
  "taxa",
  "feeding_mode",
  "mobility",
  "sample_TAG",
  "lip_dw_percent",
  "delta13C",
  "delta15N",
  "matrix",
  "sample_type",
  "source_sheet",
  "source_row",
  "class",
  "length_TL_cm",
  "species_raw"
)


# CHOPIN total lengths are already expressed in cm.
# Preserve original values and units for traceability.

chopin_iso <- function(x) {

  out <- x |>
    filter(!is.na(delta13C) | !is.na(delta15N)) |>
    select(any_of(iso_cols)) |>
    mutate(source = "CHOPIN")

  if ("length_TL_cm" %in% names(out)) {

    out <- out |>
      mutate(
        length_TL_source = length_TL_cm,
        length_TL_source_unit = if_else(
          !is.na(length_TL_cm),
          "cm",
          NA_character_
        )
      )

  }

  out
}


# ---- Combine isotope datasets -------------------------------

# ---- Combine isotope datasets ----

isotopes <- list(
  benthos_isotopes_CAPES,
  soles_isotopes_CAPES,
  chopin_iso(sediment_samples),
  chopin_iso(benthos_samples),
  chopin_iso(soles_samples)
) |>
  lapply(function(x) {
    x |>
      mutate(
        across(
          any_of(c("lat", "lon")),
          as.character
        )
      )
  }) |>
  bind_rows()


# ---- Validate source record identity ------------------------
# Each record must be uniquely identified by its original
# worksheet and row number.

assert_key(
  isotopes,
  c("source_sheet", "source_row"),
  "isotope source records"
)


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
