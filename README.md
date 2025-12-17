
<!-- README.md is generated from README.Rmd. Please edit that file -->

# Squirrels

## Installation

``` r
# install.packages("squirrels")
library(squirrels)
```

## Examples

This is a basic example which shows you how to solve a common problem:

``` r
library(squirrels)

# Vérifier le vecteur pour la couleur primaire de la fourrure
vec_fur_correct <- c("Black", "Black+Cinnamon", "Cinnamon", NA)
check_plus_in_primary_fur_color(primary_fur_color = vec_fur_correct)
#> [1]  TRUE FALSE  TRUE    NA

# Récupérer les infos du df
get_df_nrows(df = iris)
#> The dataset is composed of 150 observations
#> [1] 150
get_df_nrows(df = mtcars)
#> The dataset is composed of 32 observations
#> [1] 32
```
