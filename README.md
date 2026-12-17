
<!-- README.md is generated from README.Rmd. Edit README.Rmd, not README.md. -->

# chopin.data

<!-- badges: start -->

[![R-CMD-check](https://github.com/FlorenceMounier/chopin.data/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/FlorenceMounier/chopin.data/actions/workflows/R-CMD-check.yaml)
[![Code license:
MIT](https://img.shields.io/badge/code%20license-MIT-blue.svg)](LICENSE.md)
<!-- badges: end -->

## Associated scientific documentation

The datasets distributed through `chopin.data` are described in an
associated Data Descriptor and its Supplementary Information.

| Document | Description | Download |
|----|----|----|
| **Data Descriptor** | Dataset description, sampling design, data processing, technical validation and usage notes. | [R Markdown source](manuscript/CHOPIN_data_paper.Rmd) |
| **Supplementary Information** | Detailed analytical protocols, quality-control results and complementary tables. | [R Markdown source](manuscript/CHOPIN_data_paper_SI.Rmd) |

> **Manuscript status — Pre-peer-review versions**
>
> These documents are working versions prepared for submission to
> *Scientific Data*. They have not yet undergone peer review and may be
> updated following editorial assessment and reviewer comments. They
> should not be considered final published versions.
>
> Links to the final peer-reviewed publication and its Supplementary
> Information will be provided upon publication.

## Overview

`chopin.data` is an R data package providing **an integrated, documented
dataset of organohalogenated contaminants and trophic interactions in
the Seine estuary common sole nursery** (France). It brings together
observations collected within the CHOPIN research project, commissioned
by GIP Seine-Aval and coordinated by Pierre Labadie, as well as
complementary biological observations from the CAPES project.

The dataset covers three contaminant families: polychlorinated biphenyls
(PCBs), hexabromocyclododecane (HBCDD) diastereoisomers, and per- and
polyfluoroalkyl substances (PFAS). It combines sediment chemistry and
physicochemical characteristics, benthic invertebrate chemistry and
traits, common sole (*Solea solea*) chemistry and biometrics, stable
isotope measurements, and digestive-tract observations.

CHOPIN sampling covered June 2017, October 2017 and October–November
2018; complementary CAPES isotope records cover spring and autumn 2019.
The dataset includes juvenile sole from three age classes (G0, G1 and
G2), pooled G0 samples, and tissue-specific measurements in G2 fish.

The package is designed to support research on contaminant occurrence,
accumulation and trophic exposure while preserving the original
numerical observations and their analytical context. **It distributes
source observations and supporting metadata, rather than a single
analytical interpretation.**

The repository also contains the complete data-preparation workflow and
the source documents for the associated Data Descriptor and
Supplementary Information (SI).

### Scientific scope

``` mermaid
flowchart LR
    S["Surface sediments<br/>Contaminants and sediment properties"]
    B["Benthic invertebrates<br/>Contaminants and biological traits"]
    F["Common sole<br/>Contaminants, biometrics and tissues"]
    I["Stable isotopes"]
    D["Digestive-tract observations"]
    S --> B --> F
    I -. Trophic context .-> B
    I -. Trophic context .-> F
    D -. Diet information .-> F
```

The arrows show ecological relationships of interest, not demonstrated
contaminant-transfer pathways or measured transfer efficiencies.

### Research programmes and previous publications

The datasets distributed through `chopin.data` originate primarily from
two complementary research programmes supported by GIP Seine-Aval:

**CHOPIN** investigated the occurrence and trophic transfer of
historical and emerging organohalogenated contaminants in the Seine
estuary common sole nursery, providing chemical concentrations and
associated environmental and biological observations.

**CAPES** (CApacité trophique des nourriceries de Poissons de l’Estuaire
de Seine) investigated the trophic functioning and carrying capacity of
juvenile fish nursery habitats. Complementary CAPES dietary and stable
isotope records were integrated into `chopin.data` to support the
analysis of trophic interactions and contaminant transfer.

Previous scientific applications of CAPES data are described in:

- Brind’Amour et al. (2021). [CAPES final research
  report](https://archimer.ifremer.fr/doc/00710/82164/).
- Day (2020). [Fonctionnement et capacité trophique des nourriceries
  côtières et estuariennes : exemple de la
  Seine](https://theses.fr/2020AGROH115). PhD thesis.
- Day et al. (2021). Contribution of Estuarine and Coastal Habitats
  Within Nursery to the Diets of Juvenile Fish in Spring and Autumn.
  *Estuaries and Coasts*, 44, 1100–1117.
  [DOI](https://doi.org/10.1007/s12237-020-00823-z).

The CHOPIN source datasets and complementary CAPES records are archived
in Recherche Data Gouv:

<https://doi.org/10.57745/BWBTQ1>

The `chopin.data` package provides a reproducible framework for
harmonising, documenting and distributing these datasets. It does not
constitute an exhaustive release of the original CAPES datasets.

## Installation and requirements

### Use the distributed datasets

R \>= 4.1 and `dplyr` \>= 1.1.1 are required. During development,
install the current review branch from GitHub (use the exact release tag
or commit for published analyses):

``` r
# install.packages("pak")
pak::pak("FlorenceMounier/chopin.data@refactor-long-format")
```

``` r
library(chopin.data)
```

The package includes the final R data objects and their documentation. A
standard installation does not require the user to rebuild the datasets
or query the World Register of Marine Species (WoRMS).

For publication-grade analyses, install the exact archived release or
Git commit used in the study, rather than relying on a moving default
branch. The current development version is defined in
[`DESCRIPTION`](DESCRIPTION); the final archival identifier and DOI will
be added when available.

### Obtain the complete source repository

To reproduce the dataset preparation or render the manuscripts, clone or
download the **complete repository**, rather than relying on an
installed package alone:

``` bash
git clone --branch refactor-long-format https://github.com/FlorenceMounier/chopin.data.git
cd chopin.data
```

Open `chopin.data.Rproj` in RStudio, or run the commands below from the
repository root (the directory containing `DESCRIPTION`). The build
scripts, development flat files and manuscript sources are excluded from
standard package builds through `.Rbuildignore`.

## Dataset inventory

The package contains 29 R data objects, including 12 main datasets and
reference tables, 14 chemical selection/classification vectors and three
plotting palettes.

### Main datasets and reference tables

| Dataset | Records | Unit of observation / purpose |
|:---|---:|:---|
| `contaminant_concentrations` | 7,744 | One analytical sampling unit × compound; long-format chemistry. |
| `sediment_samples` | 24 | Sediment sampling units and physicochemical metadata. |
| `benthos_samples` | 50 | Benthic analytical sampling units and associated metadata. |
| `soles_samples` | 74 | Sole analytical sampling units (41 G0/G1 and 33 G2 tissue records). |
| `contam_info` | 54 | Chemical identifiers, families, properties and reference LOQs. |
| `hbcdd_loq` | 125 | Sample-specific HBCDD LOQs for censored biological observations. |
| `benthos_info` | 16 | Benthic taxa and selected biological traits. |
| `soles_info` | 1 | Common sole biological traits. |
| `soles_G0_pools_biometrics` | 303 | Individual biometrics of fish allocated to G0 pools. |
| `isotopes` | 307 | Carbon and nitrogen stable isotope records from sediment, benthos and common sole. |
| `soles_stomach` | 3,373 | Digestive-tract observations from 568 fish, including records not selected for diet reconstruction. |
| `species_classif` | 162 | Frozen taxonomic reference for eligible prey taxa. |

The counts refer to the current dataset contract (version 0.1.0
development series). They describe records, not necessarily independent
individuals or valid numerical measurements. In particular, 33 G2 tissue
records correspond to 11 fish, and 16 G0 pools contain 303 fish. The
`soles_stomach` dataset retains the original observation structure;
2,373 records from 552 fish meet the `eligible_prey` criterion. Six fish
have an explicitly empty digestive tract. The isotope table includes 100
CAPES benthos, 174 CAPES sole, eight CHOPIN benthos and one CHOPIN sole
record. Of the 303 G0 fish, 269 have an eviscerated wet mass including
liver; 11 of the 16 pools can be reconstructed completely.

### Chemical selection vectors and plotting palettes

| Object(s) | Purpose |
|:---|:---|
| `PCB`, `HBCDD` | PCB congeners and HBCDD diastereoisomers. |
| `PFAS_ALL`, `PFAS` | Full sediment PFAS panel and biological PFAS panel, respectively. |
| `sub_family_ALL`, `sub_family` | PFAS subclass labels, aligned with the corresponding selection vectors. |
| `PFCAs`, `PFSAs`, `FOSAAs`, `FOSAs_ALL`, `FOSAs`, `FTSAs`, `diPAP`, `other_PFAS` | Chemical subgroup selection vectors. |
| `PALETTE_PFAS_sed`, `PALETTE_PFAS_benthos`, `PALETTE_PFAS_soles` | Colours for PFAS visualisations by compartment. |

Use the R help pages for variable definitions, units and additional
details:

``` r
help(package = "chopin.data")
?contaminant_concentrations
?soles_samples
?hbcdd_loq
?soles_stomach
```

## Data architecture

### Relational structure

The canonical contaminant table uses a **long format**. The chemical
record key is the combination of `matrix`, `sample_TAG`, `sample_type`
and `compound`. The sample metadata tables use the same key without
`compound`. Chemical reference information is linked through `compound`
= `contam_info$chemical`.

``` mermaid
flowchart TD
    W["Source workbook"] --> C["contaminant_concentrations"]
    W --> M["sediment_samples / benthos_samples / soles_samples"]
    W --> Q["contam_info"]
    W --> H["hbcdd_loq"]
    M ---|"matrix + sample_TAG + sample_type"| C
    Q ---|"chemical = compound"| C
    H ---|"sample key + compound"| C
    W --> A["Biometrics / isotopes / stomach observations"]
    T["Frozen WoRMS snapshot"] --> P["species_classif"]
    A -. "Prey taxon (eligible records)" .-> P
```

`sample_TAG` alone is not a universal join key. In particular, multiple
tissues from the same G2 sole share an individual identifier. Other data
domains (isotopes, stomach contents, individual biometrics) have their
own observation structures; consult their documentation and verify the
intended join cardinality before linking them to chemical measurements.

Sole sample preparation is explicitly described in `soles_samples`. G0
and G1 chemical measurements refer to eviscerated fish including the
liver, whereas G2 measurements refer to three separately analysed
compartments from female sole: liver, gonads and the remaining
eviscerated body. Reconstructed eviscerated wet masses are provided for
G0 pools with complete individual biometric records and for G2
individuals. These masses are distinct from measured tissue masses and
analytical extraction masses.

Stable isotope records from CAPES and CHOPIN are combined in the
`isotopes` dataset. Total lengths are harmonised to centimetres
(`length_TL_cm`), with original values and units retained in
`length_TL_source` and `length_TL_source_unit`. CAPES sole lengths were
originally recorded in millimetres, whereas CHOPIN lengths were recorded
in centimetres.

The former wide-format chemistry objects (`sed_contam`,
`benthos_contam`, `soles_contam`) and their wide-format utilities are no
longer part of the current data architecture. Users of earlier versions
should adapt their code to the canonical long table and sample metadata
tables.

### Analytical panels

| Compartment | PCBs | HBCDD | PFAS | Total compounds | Analytical units |
|:------------|-----:|------:|-----:|----------------:|-----------------:|
| Sediment    |   19 |     3 |   32 |              54 |               24 |
| Benthos     |   19 |     3 |   30 |              52 |               50 |
| Sole G0/G1  |   19 |     3 |   30 |              52 |               41 |
| Sole G2     |   19 |     3 |   30 |              52 |               33 |

MeFOSA and EtFOSA are sediment-only compounds in the distributed panel.
Linear and branched PFOS are retained as separate chemical records.
Cross-compartment comparisons should use a common panel and
concentration basis.

## Analytical conventions

All source concentrations and numerical LOQs are expressed in ng/g dry
weight (`ng_gdw`). The canonical table preserves the original
measurements and separates the observation status from the numerical
reference threshold.

| Variable | Meaning |
|:---|:---|
| `reported_value` | Numerical value in the harmonised source workbook; zero denotes a measurement below its applicable LOQ, not a measured zero concentration. |
| `censored` | `TRUE` for observations below their applicable LOQ and coded as zero in the source workbook, `FALSE` for positive source values, and `NA` for missing measurements. |
| `loq` | Compound- and matrix-specific reference LOQ or sample-specific HBCDD LOQ. For left-censored observations, this value is the applicable censoring threshold. |
| `loq_source` | Worksheet supplying the numerical LOQ and, for left-censored observations, the corresponding censoring threshold. |
| `unit` | Concentration basis; `ng_gdw` in the canonical table. |
| `source_sheet`, `source_row` | Original worksheet and row identifiers for traceability. |

### Sole sample preparation and concentration reporting basis

The `soles_samples` dataset distinguishes the biological material
prepared for chemical analysis (`sample_preparation`) from the
biological reference mass used to express contaminant concentrations
(`concentration_basis`).

| Age class | Analysed biological material | Concentration reporting basis |
|:---|:---|:---|
| G0 | Pooled eviscerated fish, including liver | Total pooled fish mass before dissection |
| G1 | Individual eviscerated fish, including liver | Total individual fish mass before dissection |
| G2 | Liver, gonads or remaining eviscerated body | Respective analysed body compartment |

For G0 and G1, reference dry and lipid masses were estimated by applying
the dry matter and lipid fractions measured in the eviscerated
homogenate to the total wet mass before dissection.

The digestive tract was excluded from chemical analysis in all age
classes. Concentrations reported on a whole-fish mass basis therefore do
not include contaminants present in the excluded digestive tract.

Conversions between dry-weight, wet-weight and lipid-weight
concentrations preserve the original concentration reporting basis.

Users should consider this distinction when comparing concentrations
across age classes, body compartments or external datasets.

See `?soles_samples` and the supplementary methods of the Data
Descriptor for further details.

Stable isotope observations from the CHOPIN and CAPES projects were
obtained using distinct sample preparation and analytical protocols.

| Protocol | Material | Lipid treatment |
|:---|:---|:---|
| CHOPIN_biota | Benthos and eviscerated sole homogenate | Solvent extraction before δ¹³C and δ¹⁵N measurements |
| CAPES_biota | Benthos and sole dorsal muscle | C:N-based mathematical δ¹³C normalization described in Day et al. (2021) |
| CHOPIN_sediment | Sediment | Not applicable; acidification before δ¹³C measurements |

The `isotopes` dataset provides `isotope_protocol`, `isotope_analyst`,
`isotope_lipid_treatment`, `isotope_material` and `delta13C_value_type`
to document these differences.

Original isotope values are retained without additional normalization or
inter-protocol adjustment. CAPES δ¹³C values already incorporate the
original protocol; do not normalize them again. Consider tissue
selection and lipid treatment before combining projects.

See `?isotopes` and the Supplementary Information of the Data Descriptor
for further details.

### Observation status

| Status                                    | `censored` | `estimated` |   Records |
|:------------------------------------------|:----------:|:-----------:|----------:|
| Positive, not flagged below reference LOQ |  `FALSE`   |   `FALSE`   |     3,918 |
| Positive, below reference LOQ             |  `FALSE`   |   `TRUE`    |       152 |
| Left-censored source record               |   `TRUE`   |   `FALSE`   |     2,936 |
| Missing measurement                       |    `NA`    |    `NA`     |       738 |
| **Total**                                 |            |             | **7,744** |

The 152 flagged positive observations comprise 9 PCB, 123 PFAS and 20
HBCDD records. The flag is a **comparison with the available reference
LOQ**, not an independently validated sample-specific laboratory
qualifier for every record. Positive values are retained without
substitution.

### Analytical thresholds

- Compound- and matrix-specific reference LOQs are taken from
  `INFO_contam` in the workbook. PCB reference LOQs use the upper bounds
  of the laboratory-reported ranges.
- The same reference LOQ is assigned to linear and branched PFOS within
  each matrix: 0.04 ng/g dw in sediment and 0.73 ng/g dw in biota.
- Sediment HBCDD reference LOQs are 0.34, 0.85 and 0.43 ng/g dw for
  alpha-, beta- and gamma-HBCDD, respectively.
- For biological HBCDD observations, individual LOQs are available for
  the 125 censored records and distributed in `hbcdd_loq`. Positive
  biological HBCDD concentrations were confirmed above their individual
  LOQs; their numerical LOQs remain missing.

PFAS matrix-specific LOQs follow the procedural-blank rule documented in
the SI: when a compound was detected in procedural blanks, the reported
LOQ was retained; otherwise, the LOQ was defined as three times the LOD.

The data producers confirmed that all source zeros for PFAS and HBCDD
represent concentrations below their applicable LOQs. These censoring
thresholds are available for every left-censored observation: compound-
and matrix-specific LOQs for PFAS and sediment HBCDD measurements, and
sample-specific LOQs for biological HBCDD measurements.

The 2,936 left-censored observations therefore have complete numerical
censoring-threshold information, allowing their direct use in
likelihood-based censored-data models. Observation-specific LODs are not
available, and reference LOQs should not be interpreted as verified
individual analytical limits for all positive observations.

PFBA is retained despite having no positive records (134 censored
observations and 14 missing). PFECHS is also retained, with a single
positive benthic observation. Compound selection for statistical
analyses is a separate decision and is not imposed by the data package.

## Getting started

### Inspect the data and analytical status

``` r
library(chopin.data)
library(dplyr)

contaminant_concentrations |>
  count(matrix, family, censored, estimated)

contaminant_concentrations |>
  filter(estimated %in% TRUE) |>
  select(matrix, sample_TAG, sample_type, compound, concentration, loq)
```

### Join chemistry to sample metadata

``` r
benthos_hbcdd <- contaminant_concentrations |>
  filter(matrix == "benthos", family == "HBCDD") |>
  left_join(
    benthos_samples |>
      select(matrix, sample_TAG, sample_type, lip_dw_percent),
    by = c("matrix", "sample_TAG", "sample_type"),
    relationship = "many-to-one"
  )
```

### Apply an explicit censoring scenario

The package does not substitute censored concentrations when building
the source datasets. The user must explicitly select a scenario:

| Method              | Value used for censored records |
|:--------------------|:--------------------------------|
| `LB` (lower bound)  | 0                               |
| `MB` (middle bound) | LOQ / 2                         |
| `UB` (upper bound)  | LOQ                             |

``` r
benthos_ub <- benthos_hbcdd |>
  substitute_censored(method = "UB")
```

`concentration_used` contains the analysis values; `substitution_method`
records the selected scenario. Apply substitution to the original
dry-weight table **before** concentration conversion. A missing or
invalid normalising percentage leaves converted values missing even
though the original censoring flag is unchanged. Do not reapply
substitution to such a converted table; restart from the canonical
dry-weight observations. Positive records (including those flagged
`estimated`) and missing observations remain unchanged by substitution.
These are deterministic reference-LOQ scenarios, not fitted
concentration distributions or statistical confidence intervals.

### Convert the concentration basis

``` r
benthos_lipid <- benthos_ub |>
  convert_conc_long(
    norm_var = "lip_dw_percent",
    source_unit = "ng_gdw",
    target_unit = "ng_glw",
    operation = "divide"
  )
```

| Target unit (from dry weight)  | Normalising variable  | Operation            |
|:-------------------------------|:----------------------|:---------------------|
| `ng_glw` (lipid weight)        | `lip_dw_percent`      | Divide by fraction   |
| `ng_gww` (wet weight, sole)    | `dry_content_percent` | Multiply by fraction |
| `ng_gww` (wet weight, benthos) | `mass_dry_percent`    | Multiply by fraction |
| `ng_gCorg` (organic carbon)    | `Corg_percent`        | Divide by fraction   |

The fraction equals the recorded percentage divided by 100. Reverse
conversions return to `ng_gdw` with the opposite operation. Conversion
updates concentrations, LOQs and analysis values where present;
`reported_value` remains in its original unit, recorded as
`reported_unit`. Missing or invalid normalising percentages lead to
missing converted values. Organic carbon normalisation uses
`Corg_percent`. Organic carbon mass and molar concentrations are also
available in `Corg_mg_g` and `Corg_mol_g`, respectively.

### Compute contaminant sums and profiles

``` r
hbcdd_sums <- sum_contamination(benthos_lipid, compounds = HBCDD)
hbcdd_profiles <- contamination_profile(benthos_lipid, compounds = HBCDD)
```

`sum_contamination()` returns strict and partial sums, the expected and
available compound counts, and completeness. A strict sum is available
only if every compound in the specified panel has an analysis value. A
partial sum is not interchangeable with a complete total.

`contamination_profile()` returns compound contributions as fractions
(multiply by 100 for percentages). Profiles are undefined for missing or
zero strict totals. Changing the substitution scenario or converting
units removes previously calculated sums and profiles; recalculate them
after either operation. Do not mix units, compound panels or
substitution scenarios inadvertently.

### Spatial, temporal and taxonomic metadata

**Geographic coordinates**

Geographic coordinates in `sediment_samples` and `isotopes` are
harmonised to decimal degrees (`lat` and `lon`). Original coordinate
representations are retained in `lat_raw` and `lon_raw`.

CHOPIN sediment coordinates were originally recorded in degrees and
decimal minutes, whereas CAPES fish coordinates were already expressed
in decimal degrees.

A WGS84 geographic coordinate reference system (EPSG:4326) is assumed
for both programmes. The original geodetic datum was not explicitly
documented. Coordinate harmonisation involved a change in notation only,
without transformation between geodetic reference systems.

**Temporal metadata**

CAPES samples were collected during spring and autumn 2019. Exact
sampling dates are not available in the distributed CAPES records.

CHOPIN sampling dates and times refer to local time in metropolitan
France (Europe/Paris). Original temporal representations are retained.
UTC-based computer storage and Excel reference dates should not be
interpreted as actual UTC sampling timestamps.

**Taxonomic metadata**

The taxonomic classification distributed in `species_classif` is based
on the World Register of Marine Species (WoRMS). The frozen reference
snapshot, uploaded on 15 October 2026, is retained to ensure
reproducibility.

No live taxonomic query is performed during the data rebuild.

**Benthic functional traits**

Feeding-mode and mobility categories provided in `benthos_info` follow a
simplified functional classification developed for the CHOPIN project,
based on the scientific expertise of the Cellule de Suivi du Littoral
Normand (CSLN). The original taxon-level assignments are retained
unchanged.

## Package development and maintenance

### Repository contents

| Path | Purpose |
|:---|:---|
| `DESCRIPTION`, `NAMESPACE`, `R/`, `data/`, `man/` | Package metadata, generated functions, final data objects and R documentation. |
| `inst/extdata/CHOPIN_general_DB.xlsx` | Canonical harmonised source workbook. |
| `inst/extdata/WoRMS_species_classif_snapshot.rda` | Frozen taxonomic reference; no live query during rebuild. |
| `00_RUN_ALL_FROM_SCRATCH.R` | Main entry point for rebuilding all package datasets. |
| `data-raw/0-color_palettes.R` | Plotting palettes. |
| `data-raw/1-data_formatting_contaminants.R` | Chemical metadata, panels and individual HBCDD LOQs. |
| `data-raw/2-data_formatting_sediment.R` | Sediment sampling metadata and chemistry preparation. |
| `data-raw/3-data_formatting_benthos.R` | Benthic sampling metadata and chemistry preparation. |
| `data-raw/4-data_formatting_soles.R` | Sole metadata, chemistry and G0 biometrics. |
| `data-raw/5-data_formatting_contamination.R` | Combined long-format chemistry and validation diagnostics. |
| `data-raw/6-data_formatting_isotopes.R` | Stable isotope records and conflict diagnostics. |
| `data-raw/7-data_formatting_stomach_content.R` | Digestive-tract observations and taxonomic reference. |
| `data-raw/validation/` | Diagnostic reports, build manifest, session information, independent rebuild comparison and archive export scripts. |
| `archive-data/` | Candidate open-format data exports and metadata; not part of the installed package. |
| `dev/flat_build.Rmd` | Canonical source of internal data-build helpers. |
| `dev/flat_utils.Rmd` | Canonical source of public analytical functions. |
| `dev/0-dev_history.Rmd` | Operational development notebook (not intended to be rendered). |
| `tests/testthat/` | Automated data-contract and function tests. |
| `manuscript/` | Data Descriptor and SI sources, bibliography, Word templates and supporting files. |
| `01_RENDER_MANUSCRIPT.R` | Validates installed data against local data and renders both manuscripts. |
| `.github/workflows/` | R CMD check and pkgdown workflows. |
| `README.Rmd`, `README.md`, `NEWS.md`, `REBUILD_NOTES.md` | Documentation, version history and rebuild instructions. |

### Fusen-based development

The flat files in `dev/` are the source of truth for reusable R
functions. Modify the appropriate flat file and inflate it; do not edit
the generated R files by hand. Data-preparation scripts remain explicit
orchestration scripts, and dataset documentation in
`R/data_documentation.R` is maintained directly. Generated `.Rd` files
and `NAMESPACE` are updated through roxygen2.

``` mermaid
flowchart TD
    A["dev/flat_build.Rmd"] -->|fusen inflation| B["Internal helpers in R/"]
    U["dev/flat_utils.Rmd"] -->|fusen inflation| V["Public functions in R/"]
    W["Source workbook + frozen taxonomy"] --> R["00_RUN_ALL_FROM_SCRATCH.R"]
    B --> R
    R --> S["data-raw scripts 0–7"]
    S --> D["Final .rda datasets + diagnostics"]
    D --> T["Documentation, tests and R CMD check"]
    V --> T
    T --> I["Install rebuilt package"]
    I --> M["Data Descriptor + SI"]
    I --> G["README rendering and GitHub release workflow"]
```

The rebuild sources the internal R helpers directly from the checkout.
It does not depend on a previously installed copy of `chopin.data`.

### Development dependencies

In a fresh R session, install missing dependencies as appropriate for
the task:

``` r
install.packages(c(
  "dplyr", "tidyr", "tibble", "readxl", "readr", "digest", "rlang", "stringr",
  "devtools", "testthat", "roxygen2", "fusen", "renv", "pkgdown",
  "rmarkdown", "knitr", "officedown", "officer", "flextable", "tidyverse"
))
```

Pandoc is required for rendering. Use an existing validated `renv.lock`,
if available, with `renv::restore()` rather than upgrading dependencies
during archival reproduction.

### Maintenance workflow according to modification type

| Type of modification | Fusen inflation | Data rebuild | Documentation | Tests and check | Install package | Manuscript rendering | README update |
|:---|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| Source Excel workbook | — | Yes | If needed | Yes | Yes | Yes | If needed |
| `flat_build.Rmd` | Yes | Yes | Yes | Yes | Yes | Yes | If needed |
| `flat_utils.Rmd` | Yes | Depends | Yes | Yes | Yes | Depends | If needed |
| `data-raw` scripts | — | Yes | If needed | Yes | Yes | Yes | If needed |
| Roxygen2 documentation | — | — | Yes | Yes | Yes | Depends | If needed |
| Manuscript Rmd files | — | — | — | — | — | Yes | If needed |
| `README.Rmd` only | — | — | — | — | — | — | Yes |

**Yes:** required; **If needed:** when the relevant content is affected;
**Depends:** according to downstream impact; **—:** normally not
required. README update means edit the source as necessary and
regenerate `README.md`. If multiple files change, apply the union of
their required steps. Perform the complete validation workflow for a new
release, regardless of modification type.

### Full data rebuild and validation

From the repository root, start a fresh session. If a flat file changed,
inflate the corresponding file first (run the following for a full
refresh):

``` r
for (flat in c("dev/flat_build.Rmd", "dev/flat_utils.Rmd")) {
  fusen::inflate(
    flat_file = flat, vignette_name = NA,
    check = FALSE, document = FALSE, overwrite = TRUE,
    open_vignette = FALSE, clean = FALSE
  )
}
fusen::check_not_registered_files()
```

Review registration and generated-file differences before proceeding.
See the [development notebook](dev/0-dev_history.Rmd) for detailed
precautions.

``` r
source("00_RUN_ALL_FROM_SCRATCH.R")
devtools::document()
devtools::test()
devtools::check()
```

The rebuild runs scripts 0–7 in dependency order, checks analytical keys
and compound panels, joins thresholds and sample metadata, and saves the
final objects under `data/`. The source workbook and frozen taxonomy are
required inputs, not disposable build outputs. Do not edit `.rda` files
or diagnostic CSVs by hand.

Restart R before installing the rebuilt package, then restart again
before loading it for manuscript rendering (particularly under Windows):

``` r
devtools::install(upgrade = FALSE, build = TRUE)
```

### Validation and provenance

The rebuild writes these files to `data-raw/validation/`:

| File | Purpose |
|:---|:---|
| `concentrations_below_loq.csv` | Positive concentrations below the reference LOQ; diagnostic, not automatic recensoring. |
| `isotope_conflicts.csv` | Repeated isotope identifiers for review; currently header only. |
| `build_manifest.tsv` | SHA-256 fingerprints of build inputs/code and final data objects, with object dimensions. |
| `sessionInfo.txt` | Computational environment used for rebuilding. |

Censoring counts are printed during rebuild. The two diagnostic CSVs are
repository-level review outputs, not additional package datasets. The
test suite checks source-cell preservation, analytical keys, sample
coverage, censoring, LOQ matching, sample metadata, dietary records and
analytical utility behaviour.

For a release, run `Rscript data-raw/validation/verify_rebuild.R` from
the repository root. It reconstructs the datasets in a temporary
directory, compares all 29 R objects with the committed objects
(including attributes) and leaves the working data untouched. The
compatibility CI uses this check without activating renv. The manual
reproducibility workflow restores the locked environment separately. The
lockfile contains development and rendering dependencies; a clean
restoration must still be demonstrated. Record the exact Git commit,
source fingerprints, R and dependency versions, and Pandoc version.
Freeze a successfully tested environment using `renv` and verify
restoration from a clean checkout. Binary fingerprints may depend on the
serialization environment; object equality is a separate check. A
successful package check is not a substitute for scientific review or an
independently reproduced build.

### Render the Data Descriptor and SI

After installation and restart, run:

``` r
source("01_RENDER_MANUSCRIPT.R")
```

Alternatively, in a terminal from the repository root:

``` bash
Rscript 01_RENDER_MANUSCRIPT.R
```

The launcher compares the installed package version and selected data
objects to the current checkout before rendering
`manuscript/CHOPIN_data_paper.Rmd` and
`manuscript/CHOPIN_data_paper_SI.Rmd`. Review both generated Word
documents, including references, tables, figures, cross-references and
author metadata. The manuscript files are not rendered by the data
rebuild itself. Generated Word manuscripts are intentionally excluded
from the reviewed source archive; regenerate them after installation.
The Word templates are retained.

### Update the GitHub README

`README.Rmd` is the editable source of this document. Do not edit the
generated `README.md` independently.

``` r
devtools::build_readme()
```

Commit both files. The tables in this README are native Markdown to
remain readable on GitHub (including in dark mode); the diagrams use
GitHub’s Mermaid support. Update the published record counts whenever
the dataset contract changes, and verify them against the rebuilt data
and tests.

### GitHub workflow and releases

Use the existing Git checkout; do not reinitialise Git during routine
maintenance. In the terminal, verify the default branch and synchronise
with the remote (replace `main` if necessary):

``` bash
git status
git switch main
git pull --ff-only origin main
git switch -c review/chopin-maintenance
```

After making and validating the changes, review the diff before staging.
Retain the source workbook, frozen reference, final datasets, flat
files, generated code and documentation, tests, validation records and
manuscript sources. Exclude credentials, caches, temporary builds and
local compiled manuscripts. Only redistribute material for which
permissions are established.

``` bash
git status --short
git diff --check
git diff --stat
git diff
git add -A
git diff --cached --check
git diff --cached --stat
git commit -m "Update CHOPIN data and documentation"
git push -u origin review/chopin-maintenance
```

Open a pull request, review the diff, and merge once the relevant GitHub
Actions and scientific review are complete. Before publishing, set the
intended version in `DESCRIPTION` and `NEWS.md`, perform the full
validation workflow, and verify the package installation from the exact
release revision. Create a version-matched annotated tag only after
approval (example for version 0.1.0):

``` bash
git switch main
git pull --ff-only origin main
git status
# Only after approval of the release and with a clean tree:
# git tag -a v0.1.0 -m "CHOPIN data release 0.1.0"
# git push origin v0.1.0
```

After rights and scientific approval, create the GitHub Release, archive
the exact software version in Software Heritage and register it in HAL
(INRAE workflow). Deposit the data separately in a suitable data
repository and record the dataset DOI, software SWHID/HAL identifier,
version and reuse terms in the manuscript and citation metadata. Never
overwrite a published tag. See
[`dev/0-dev_history.Rmd`](dev/0-dev_history.Rmd) and
[`REBUILD_NOTES.md`](REBUILD_NOTES.md) for the operational details.

## Methodological scope and limitations

The data support investigations of contamination across matrices,
benthic organisms and juvenile sole tissues, trophic exposure, and
associations with biological or environmental characteristics. Users
should account for differences in sampling coverage, age classes, pooled
and individual samples, and the availability of analytical measurements.

- Analytical performance is compound- and matrix-dependent. Particular
  limitations were identified for PFBA in biological samples and
  gamma-HBCDD in sediment. Users should consult the analytical
  quality-control results in the Supplementary Information before
  selecting compounds for quantitative analyses.
- All original analytical records are retained. No additional
  recovery-based correction or study-specific compound exclusion is
  applied during dataset preparation.
- All original left-censored observations have an applicable numerical
  LOQ. Positive values flagged below reference LOQs require separate
  consideration. The substitution utilities do not perform
  maximum-likelihood estimation or infer individual LODs.
- Mean individual G0 wet mass, reconstructed eviscerated pool mass and
  measured extraction mass are distinct quantities. Reconstructed G2
  eviscerated wet mass excludes the digestive tract and must not be
  interpreted as total wet mass before dissection.
- The stomach-content records include observations that are not eligible
  prey for diet reconstruction. Use `eligible_prey` when appropriate; do
  not equate prey counts with biomass without additional assumptions.
- The isotope dataset covers sediment, benthic organisms and common
  sole. Both carbon and nitrogen stable isotope signatures are available
  for all 24 CHOPIN sediment samples.
- CHOPIN and CAPES isotope measurements used distinct preparation
  protocols (eviscerated sole homogenate and solvent extraction versus
  dorsal muscle and C:N-based carbon isotope normalization). CAPES δ¹³C
  values are final values after the original normalization protocol; do
  not normalize them again.
- Sediment isotope signatures are provided in both `sediment_samples`
  and `isotopes`. These are the same analytical measurements, not
  independent observations.
- The prey taxonomy uses a frozen WoRMS snapshot uploaded on 15 October
  2026; the original query date and AphiaID provenance are not
  documented.

Refer to the Data Descriptor and SI for detailed sampling design,
analytical methods, QA/QC and the scope of the distributed data.
Outstanding analytical and editorial questions should be resolved before
archival release.

Study-specific compound selection criteria, modelling assumptions,
prey-mass estimates and trophic-transfer calculations belong to
individual research workflows rather than the canonical dataset. Users
are encouraged to document their analytical choices and record the exact
version and Git commit of `chopin.data` used in their analyses.

## Open-format data and metadata

The machine-readable variable dictionary is provided in
`inst/extdata/data_dictionary.csv`. The `archive-data/` directory
contains UTF-8 CSV exports of all 29 R data objects, with a record
inventory, missingness and coverage summaries. These exports complement
the source data deposit in Recherche Data Gouv
(<https://doi.org/10.57745/BWBTQ1>).

Regenerate the exports from the current `.rda` objects using
`Rscript data-raw/validation/export_archive.R` after any rebuild. See
`archive-data/README.md` for the format and missing-value conventions.

## Citation and availability

The associated Data Descriptor is currently in preparation. Final
bibliographic references, permanent archive DOI, exact release tag and
data reuse terms will be provided once established. For the development
version, use `citation("chopin.data")` to retrieve package citation
metadata and record the exact Git commit. The package citation does not
replace the forthcoming Data Descriptor citation.

- Data package: <https://github.com/FlorenceMounier/chopin.data>
- Data Descriptor and SI: [`manuscript/`](manuscript/)

## License, funding and contact

The package code is distributed under the MIT license (see
[`LICENSE`](LICENSE) and [`LICENSE.md`](LICENSE.md)).

The CHOPIN source datasets and complementary CAPES records are
distributed under the [Open Licence Etalab
2.0](https://www.data.gouv.fr/pages/legal/licences/etalab-2-0) through
Recherche Data Gouv (<https://doi.org/10.57745/BWBTQ1>).

Third-party reference material remains subject to its respective
licensing terms.

CHOPIN was commissioned by GIP Seine-Aval and coordinated by Pierre
Labadie. The full funding, acknowledgements and contributor statements
will be provided in the Data Descriptor.

For technical questions, bug reports or suggestions, use the [GitHub
issue tracker](https://github.com/FlorenceMounier/chopin.data/issues).
The package maintainer and contact details are listed in
[`DESCRIPTION`](DESCRIPTION).
