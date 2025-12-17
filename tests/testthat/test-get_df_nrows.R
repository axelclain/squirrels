test_that("get_df_nrows fonctionne", {
  expect_equal(object = get_df_nrows(df = iris),
               expected = 150)
  expect_equal(object = get_df_nrows(df = mtcars),
               expected = 32)
          })
