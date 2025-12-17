## code to prepare `data_demo_squirrel` dataset goes here


library(readr)
library(dplyr)

data_demo_squirrel <- read_csv(file="data-raw/nyc_squirrels_reduced.csv") |>
  sample_n(size = 25)

usethis::use_data(data_demo_squirrel, overwrite = TRUE)

checkhelper::use_data_doc("data_demo_squirrel", prefix = "doc_")


