# Run from repository root after validating the rebuilt R objects.
local({
  root <- 'archive-data'
  dir.create(file.path(root, 'tables'), recursive = TRUE, showWarnings = FALSE)
  dir.create(file.path(root, 'vectors'), recursive = TRUE, showWarnings = FALSE)
  paths <- sort(list.files('data', '[.]rda$', full.names = TRUE))
  stopifnot(length(paths) == 29L)
  dictionary <- readr::read_csv('inst/extdata/data_dictionary.csv', show_col_types = FALSE)
  inventory <- list(); missing <- list()
  for (p in paths) {
    e <- new.env(parent = emptyenv()); nm <- load(p, envir = e)
    stopifnot(identical(nm, tools::file_path_sans_ext(basename(p))))
    x <- e[[nm]]
    if (is.data.frame(x)) {
      stopifnot(setequal(names(x), dictionary$variable[dictionary$dataset == nm]))
      readr::write_csv(x, file.path(root, 'tables', paste0(nm, '.csv')), na = '')
      inventory[[nm]] <- tibble::tibble(dataset = nm, kind = 'table', n_rows = nrow(x), n_columns = ncol(x))
      missing[[nm]] <- tibble::tibble(dataset = nm, variable = names(x), n_missing = vapply(x, function(y) sum(is.na(y)), integer(1)))
      if (nm == 'isotopes') {
        coverage <- dplyr::summarise(dplyr::group_by(x, source, matrix, season), n_records = dplyr::n(), n_delta13C = sum(!is.na(delta13C)), n_delta15N = sum(!is.na(delta15N)), .groups = 'drop')
        readr::write_csv(coverage, file.path(root, 'coverage_isotopes.csv'), na = '')
      }
    } else {
      labels <- names(x); if (is.null(labels)) labels <- rep('', length(x))
      readr::write_csv(tibble::tibble(index = seq_along(x), name = labels, value = unname(x)), file.path(root, 'vectors', paste0(nm, '.csv')), na = '')
      inventory[[nm]] <- tibble::tibble(dataset = nm, kind = 'vector', n_rows = length(x), n_columns = 1L)
    }
  }
  readr::write_csv(dplyr::bind_rows(inventory), file.path(root, 'inventory.csv'))
  readr::write_csv(dplyr::bind_rows(missing), file.path(root, 'missingness.csv'))
  stopifnot(file.copy('inst/extdata/data_dictionary.csv', file.path(root, 'data_dictionary.csv'), overwrite = TRUE))

  # ---- Export related scientific publications ----
  stopifnot(file.copy(
    "inst/extdata/related_publications.csv",
    file.path(root, "related_publications.csv"),
    overwrite = TRUE
  ))
  files <- sort(list.files(root, '[.]csv$', recursive = TRUE))
  hashes <- vapply(file.path(root, files), function(p) digest::digest(file = p, algo = 'sha256'), character(1))
  readr::write_tsv(tibble::tibble(path = files, sha256 = unname(hashes)), file.path(root, 'manifest.tsv'))
})
