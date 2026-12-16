# Candidate open-format data archive

Private preparation for deposit; no new data licence is granted. Confirm permission and repository metadata before public release. The package MIT licence covers software, not automatically the underlying data or third-party materials.

The 12 tables and 17 vectors were exported directly from the 29 existing R data objects by a read-only independent decoder. No values were recalculated. 
CSV uses UTF-8, an empty field for R NA, TRUE/FALSE for logicals, and ISO-8601 UTC for stored POSIXct timestamps (this does not establish sampling timezone). 
The index preserves vector order; name is empty for unnamed vectors. 

- `data_dictionary.csv` describes all 239 table columns. 
- `missingness.csv` counts missing fields; `coverage_isotopes.csv` describes actual records, not total campaign effort. The original source workbook is in `inst/extdata/` of the package.
- `manifest.tsv` records these CSV bytes. Reproduce exports from R with `source("data-raw/validation/export_archive.R")` after validation. The R exporter may change CSV formatting while preserving semantic values.
- `related_publications.csv`: scientific publications,
  doctoral theses and research reports associated with
  the original research programmes and previous
  scientific applications of the distributed data.

### Data representation and interpretation

- Empty CSV fields represent missing values (`NA` in R), not numerical zeros.
- Logical variables retain their `TRUE` and `FALSE` values.
- Original observation codes and categorical values are retained and described in the data dictionary.
- Date-time variables are exported using the ISO 8601 representation of their stored values. Sampling dates and times refer to local time in metropolitan France (Europe/Paris). UTC storage conventions and Excel reference dates should not be interpreted as actual UTC sampling timestamps.
- Geographic coordinates are harmonised to decimal degrees, with WGS84 (EPSG:4326) assumed. Original coordinate representations are retained where available.
- Dataset-specific keys and relationships are described in the data dictionary. Chemical sampling units, individual observations and taxonomic identifiers are not interchangeable.

All CSV exports are generated from the R datasets using `data-raw/validation/export_archive.R` after a validated data rebuild.
