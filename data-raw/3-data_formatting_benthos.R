# Benthos preparation
# One analytical unit per pooled sample. Join curated biological traits only after separating measured concentrations.
# Inputs and outputs are local to the build environment in 00_RUN_ALL_FROM_SCRATCH.R.

benthos_raw <- read_source_sheet(source_path, "benthos", "sample_TAG") |>
  mutate(matrix = "benthos", sample_type = "pool", season = harmonize_season(season))

# Simplified CHOPIN trait assignments based on CSLN expertise; do not infer missing traits.
benthos_info <- tribble(
  ~species, ~labels, ~taxa, ~feeding_mode, ~mobility,
  "Abra_alba", "Abra a.", "Bivalves", "Susp.Dep.sur.", "Low mobility",
  "Cerastoderma_edule", "Cerastoderma e.", "Bivalves" , "Susp.Dep.sur.", "Low mobility",
  "Limecola_balthica", "Limecola b.", "Bivalves", "Susp.Dep.sur.", "Low mobility",
  "Scrobicularia_plana", "Scrobicularia p.", "Bivalves", "Susp.Dep.sur.", "Low mobility",
  "Corophium_volutator",  "Corophium v.", "Crustaceans", "Susp.Dep.sur.", "Low mobility",
  "Lanice_conchilega", "Lanice c.", "Polychaetes", "Susp.Dep.sur.", "Sedentary",
  "Owenia_fusiformis" , "Owenia f.", "Polychaetes", "Susp.Dep.sur.", "Sedentary",
  "Corbula_gibba", "Corbula g.", "Bivalves", "Susp.", "Sedentary",
  "Donax_vittatus", "Donax v.", "Bivalves", "Susp.", "Mobile",
  "Ensis_directus", "Ensis d.", "Bivalves", "Susp.", "Mobile",
  "Spisula_subtruncata", "Spisula s.", "Bivalves", "Susp.", "Mobile",
  "Nucula_nitidosa", "Nucula n.", "Bivalves", "Dep.sur.", "Mobile",
  "Lagis_koreni", "Lagis k.", "Polychaetes", "Dep.sub.", "Sedentary",
  "Nephtys_sp", "Nephtys sp.", "Polychaetes", "Omnivore", "Mobile",
  "Hediste_diversicolor", "Hediste d.", "Polychaetes", "Omnivore", "Mobile",
  "Crangon_crangon", "Crangon c.", "Crustaceans", "Omnivore", "Mobile"
)


# Ensure a many-to-one taxon join; any unmatched taxon is an explicit build failure.
assert_key(benthos_info, "species", "benthos traits")
benthos_contam_long <- prepare_contamination_long(benthos_raw, contam_info, "benthos", hbcdd_loq)
benthos_samples <- sample_metadata(benthos_raw) |>
  left_join(benthos_info, by = "species", relationship = "many-to-one")
if (anyNA(benthos_samples$taxa)) stop("Missing benthos traits")
