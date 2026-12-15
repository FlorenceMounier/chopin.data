# Verify the reproducibility of the locked R environment.
# Run in a fresh R session after renv::restore().

verify_locked_environment <- function() {

  lock <- jsonlite::read_json("renv.lock")

  # ---- R version ----

  expected_r <- lock$R$Version
  actual_r <- as.character(getRversion())

  if (package_version(actual_r) != package_version(expected_r)) {
    stop(
      "R version mismatch: expected ", expected_r,
      ", installed ", actual_r,
      call. = FALSE
    )
  }

  # ---- Expected package versions ----

  expected <- vapply(
    lock$Packages,
    function(p) p$Version,
    character(1)
  )

  # ---- Installed package versions ----

  actual <- vapply(
    names(expected),
    function(p) {
      tryCatch(
        as.character(utils::packageVersion(p)),
        error = function(e) NA_character_
      )
    },
    character(1)
  )

  # ---- Package installation paths ----

  paths <- vapply(
    names(expected),
    function(p) {

      path <- find.package(p, quiet = TRUE)

      if (length(path) == 0L) {
        return(NA_character_)
      }

      path[1]

    },
    character(1)
  )

  # ---- Diagnostic report ----

  report <- data.frame(
    package = names(expected),
    expected = unname(expected),
    installed = unname(actual),
    path = unname(paths),
    stringsAsFactors = FALSE
  )

  # ---- Compare semantic package versions ----
  # Hyphens and dots are equivalent version separators.

  missing <- is.na(actual)

  bad <- missing

  bad[!missing] <-
    package_version(actual[!missing]) !=
    package_version(expected[!missing])

  # ---- Report discrepancies ----

  if (any(bad)) {

    print(
      report[bad, ],
      row.names = FALSE
    )

    stop(
      sum(bad),
      " locked packages are missing or have different versions.",
      call. = FALSE
    )

  }

  # ---- Successful validation ----

  message(
    length(expected),
    " locked package versions match R ",
    actual_r
  )

  invisible(TRUE)

}

verify_locked_environment()
