# Candidate open-format data archive

Prepared for data deposit; publication and reuse terms require rights-holder approval. The MIT licence covers software, not automatically scientific data or third-party material.

## Contents

- `tables/`: 12 data tables in UTF-8 CSV format.
- `vectors/`: 17 reference vectors and palettes; `index` preserves order and `name` preserves labels where available.
- `data_dictionary.csv`: definitions, units, provenance, keys and missingness conventions for 252 table variables.
- `inventory.csv`, `missingness.csv` and `coverage_isotopes.csv`: dataset dimensions, missing fields and isotope record coverage, not total campaign effort.
- `related_publications.csv`: related reports, theses and scientific publications.
- `manifest.tsv`: SHA-256 fingerprints of the CSV files.

## Data representation and interpretation

- Empty fields represent R `NA`, not measured zeros; logical values are retained as `TRUE` and `FALSE`. Chemical zero in `reported_value` denotes left-censoring. Use the `censored`, `estimated` and `loq` fields to interpret observations.
- Date-time fields use ISO 8601 for stored POSIXct values. Sampling dates and times refer to local time in metropolitan France (Europe/Paris); UTC storage and Excel reference dates are not actual UTC sampling timestamps. Original text and time intervals are retained where applicable.
- `lat` and `lon` are decimal degrees; WGS84 (EPSG:4326) is assumed. `lat_raw` and `lon_raw` preserve source representations.
- Chemical sampling keys, observation-level keys and taxonomic identifiers are not interchangeable. Consult the data dictionary and R documentation. Sediment isotope values appearing in two tables are the same measurements.

Regenerate these files from validated R objects using `source("data-raw/validation/export_archive.R")` in the complete source repository. The exporter updates CSV files and their manifest, not this README. Do not edit exported analytical values manually.
