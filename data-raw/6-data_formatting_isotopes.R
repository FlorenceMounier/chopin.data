# Stable isotope records
# Retain the source CAPES and CHOPIN records; keep conflicts for manual adjudication. Source row, not sample_TAG alone, identifies an isotope record.
# Inputs and outputs are local to the build environment in 00_RUN_ALL_FROM_SCRATCH.R.

benthos_isotopes_CAPES <- read_source_sheet(source_path, "isotopes_benth_CAPES", "sample_TAG") |>
  mutate(source = "CAPES", matrix = "benthos", species_raw = species,
         species = if_else(species %in% c("Nepthys", "Nephtys", "Nepthys_sp",
          "Nephtys_assimilis", "Nephtys_caeca", "Nephtys_cirrosa", "Nephtys_hombergii"),
          "Nephtys_sp", species)) |>
  left_join(benthos_info, by = "species", relationship = "many-to-one")

# CAPES sole records are kept independently of contamination sample identity.
soles_isotopes_CAPES <- read_source_sheet(source_path, "isotopes_fish_CAPES", "sample_TAG") |>
  mutate(source = "CAPES", matrix = "sole", species_raw = species) |>
  left_join(soles_info, by = "species", relationship = "many-to-one")

# Select isotope-related CHOPIN metadata before concatenation. Preserve available ratios.
iso_cols <- c("season", "zone", "species", "labels", "taxa", "feeding_mode", "mobility",
              "sample_TAG", "lip_dw_percent", "delta13C", "delta15N", "matrix", "sample_type",
              "source_sheet", "source_row", "class", "length_TL_cm", "species_raw")
chopin_iso <- function(x) x |>
  filter(!is.na(delta13C) | !is.na(delta15N)) |>
  select(any_of(iso_cols)) |>
  mutate(source = "CHOPIN")
isotopes <- bind_rows(benthos_isotopes_CAPES, soles_isotopes_CAPES,
                      chopin_iso(benthos_samples), chopin_iso(soles_samples))
assert_key(isotopes, c("source_sheet", "source_row"), "isotope source records")
# Preserve both unresolved historical conflicts; never silently deduplicate.
isotope_conflicts <- isotopes |>
  group_by(source, matrix, sample_TAG) |>
  filter(n() > 1L) |>
  ungroup()
