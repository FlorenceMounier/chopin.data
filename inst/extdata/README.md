# Source materials and variable metadata

- `CHOPIN_general_DB.xlsx`: harmonised source workbook for the R data build. `INFO_BDD` includes historical project metadata and selected current definitions; some fields describe earlier datasets, not current analytical units. The reviewed dictionary corrects clear naming/count inconsistencies without altering observation sheets, formulas, or calculated values.
- `WoRMS_species_classif_snapshot.rda`: frozen historical taxonomic reference for eligible prey. Retrieval date, AphiaIDs and accepted-name provenance require confirmation; no live query is used in the build.
- `data_dictionary.csv`: machine-readable variable definitions for the 12 principal R tables, including the observed R storage types, units where documented, key roles and provenance. The R help pages remain the source of detailed methodological definitions. Raw coordinate notation and the unknown/undocumented bases of some historical variables are retained rather than silently inferred.
- `RR-CHOPIN.pdf`, `Tout-sexplique-nourricerie-et-transfert-trophique.pdf`, `map_seine.jpg`: supplied project reference materials. Redistribution permissions and map attribution must be confirmed before a public release.

The MIT licence covers the software. Scientific data and third-party material have separate reuse terms that must be agreed with the rights holders. This file does not grant a data licence.
