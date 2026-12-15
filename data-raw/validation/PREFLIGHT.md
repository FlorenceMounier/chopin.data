# Review preflight — 2026-12-14

The supplied archive was independently inspected before editing. All 49 SHA-256 entries in its original build manifest matched. All 29 R data objects were decoded read-only; 7,744 reported concentration entries matched the workbook, including zeros and missing values. The 29 data files remain byte-identical. No analytical values were edited. Only 23 metadata cells in INFO_BDD were corrected in the workbook. All other worksheet content and formulas were preserved.

The original build_manifest.tsv and sessionInfo.txt document the previous R build, not a new execution. Source metadata and line-ending changes can invalidate their input hashes; review_manifest.tsv records the actual reviewed files separately. The CSV archive is a read-only export of the supplied R objects. R was unavailable during review: the independent rebuild, tests, R CMD check, locked environment restore and manuscript compilation remain to be executed in R. See REBUILD_NOTES.md.
