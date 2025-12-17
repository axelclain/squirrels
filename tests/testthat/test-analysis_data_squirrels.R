test_that("cas d'usage de la fonction filter_squirrels_data_based_on_integrity", {
  df <- readxl::read_xlsx(path = system.file("nyc_squirrels_client_file_to_be_used_as_reference.xlsx",
                                             package = "squirrels"))

  lst <- filter_squirrels_data_based_on_integrity(df_squirrels = df)

  expect_equal(object = nrow(lst$df_valid_data),expected = 354)
  expect_equal(object = nrow(lst$df_invalid_data),expected = 6)
  expect_equal(object = nrow(lst$df_missing_data),expected = 12)
})
