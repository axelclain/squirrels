test_that("Colonnes requis - Gestion des erreurs", {
  expect_error(object = check_presence_of_required_columns(squirrels::data_squirrels
  ), regexp = "The dataset does not contain the required columns")
})

test_that("Colonnes requis - Gestion du cas normal", {
  expect_true(object = check_presence_of_required_columns(readr::read_csv(
    system.file("nyc_squirrels_sample.csv", package = "squirrels")
  )))
})
