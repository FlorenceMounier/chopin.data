# Sediment carbon and nitrogen unit conversions and source preservation.

test_that("Sediment carbon and nitrogen units are consistent", {
  x <- chopin.data::sediment_samples

  # Expected number of sediment samples and variables
  expect_equal(nrow(chopin.data::sediment_samples), 24L)
  expect_equal(ncol(chopin.data::sediment_samples), 37L)

  # Expected harmonised variable names
  expect_true(all(
    c(
      "Corg_percent",
      "N_percent",
      "Corg_mg_g",
      "Norg_mg_g",
      "Corg_mol_g",
      "Norg_mol_g",
      "C_over_N_mol"
    ) %in% names(x)
  ))

  # Obsolete variable names
  expect_false(any(
    c(
      "Corg_ng_g",
      "Corg_mol",
      "Norg_mol"
    ) %in% names(x)
  ))

  # Mass concentrations: percent to mg/g
  expect_equal(
    x$Corg_mg_g,
    x$Corg_percent * 10
  )
  expect_equal(
    x$Norg_mg_g,
    x$N_percent * 10
  )

  # Molar concentrations: mg/g to mol/g
  expect_equal(
    x$Corg_mol_g,
    x$Corg_mg_g / 1000 / 12
  )
  expect_equal(
    x$Norg_mol_g,
    x$Norg_mg_g / 1000 / 14
  )

  # Molar carbon-to-nitrogen ratio
  expect_equal(
    x$C_over_N_mol,
    x$Corg_mol_g / x$Norg_mol_g
  )
})
