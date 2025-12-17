test_that("save_as_csv works", {
  chemin_dossier_tmp <- tempfile(pattern = "tests_csv")

  dir.create(chemin_dossier_tmp)

  save_as_csv(df = squirrels::data_squirrels,path = file.path(chemin_dossier_tmp,"test.csv"))

  expect_true(file.exists(file.path(chemin_dossier_tmp,"test.csv")))

  # Verifier que le fichier est de taille > 0
  # Lire le fichier et vérifier que le contenu correspond bien au jeu de données

  unlink(chemin_dossier_tmp, recursive = TRUE)

})

test_that("save_as_csv - gestion des erreurs", {

  chemin_dossier_tmp <- tempfile(pattern = "tests_csv")

  dir.create(chemin_dossier_tmp)

  expect_error(object = save_as_csv(
    df = squirrels::data_squirrels,
    path = file.path(chemin_dossier_tmp, "test.xlsx")
  ),regexp = "Le parametre path n'est pas un fichier csv")

  expect_error(object = save_as_csv(
    df = "coucou",
    path = file.path(chemin_dossier_tmp, "test.csv")
  ),regexp = "Le parametre df n'est pas un dataframe")

  expect_error(object = save_as_csv(
    df = squirrels::data_squirrels,
    path = file.path("fakedir", "test.csv")
  ),regexp = "Le dossier n'existe pas")

  unlink(chemin_dossier_tmp, recursive = TRUE)
})
