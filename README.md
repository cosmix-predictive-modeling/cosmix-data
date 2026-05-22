
<!-- README.md is generated from README.Rmd. Please edit that file -->

# cosmix.data

<!-- badges: start -->

[![R-CMD-check](https://github.com/cosmix-predictive-modeling/cosmix-data/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/cosmix-predictive-modeling/cosmix-data/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

The goal of `cosmix.data` is to provide curated ecotoxicological
datasets derived from the PERPEST database, intended for predictive
modelling and ecological risk assessment applications.

The package includes:

- `cosmix_cases`: case-level ecotoxicological observations
- `cosmix_pesticides`: pesticide metadata and physicochemical properties
- `cosmix_references`: bibliographic references
- `cosmix_dataset`: a modelling-ready dataset joining cases with
  pesticide properties

## Installation

You can install the development version of `cosmix.data` from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("cosmix-predictive-modeling/cosmix-data")
```

## Example

Load the package:

``` r
library(cosmix.data)
```

The main dataset provided by the package is `cosmix_dataset`, a clean
modelling-ready dataset where each row corresponds to a case. A case is
defined by the combination of pesticide, test conditions, endpoint, and
effect type.

Inspect the structure of the dataset:

``` r
dplyr::glimpse(cosmix_dataset)
#> Rows: 7,672
#> Columns: 15
#> $ y_effect_class       <dbl> 2, 2, 2, 0, 0, 0, 0, 0, 1, 2, 2, 2, 0, 0, 0, 0, 0…
#> $ x_effect_type        <chr> "direct", "direct", "direct", "direct", "direct",…
#> $ x_pesticide          <chr> "atrazine", "atrazine", "atrazine", "atrazine", "…
#> $ x_pesticide_type     <chr> "herbicide", "herbicide", "herbicide", "herbicide…
#> $ x_tmoa               <chr> "photosynthesis inhibitor", "photosynthesis inhib…
#> $ x_molecule_group     <chr> "triazin(on)e", "triazin(on)e", "triazin(on)e", "…
#> $ x_dt50               <dbl> 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 8…
#> $ x_hc50               <dbl> 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, …
#> $ x_henry              <dbl> 6.07350e-04, 6.07350e-04, 6.07350e-04, 6.07350e-0…
#> $ x_koc                <dbl> 126.3767, 126.3767, 126.3767, 126.3767, 126.3767,…
#> $ x_concentration_ug_L <dbl> 5e-01, 5e+00, 5e+01, 1e+02, 5e+02, 5e+03, 5e-01, …
#> $ x_hydrology          <chr> "stagnant/recirculating", "stagnant/recirculating…
#> $ x_exposition_type    <chr> "single/pulse", "single/pulse", "single/pulse", "…
#> $ x_temperature        <dbl> 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 2…
#> $ x_endpoint           <chr> "community_metabolism", "community_metabolism", "…
```

Display the first rows:

``` r
head(cosmix_dataset)
#> # A tibble: 6 × 15
#>   y_effect_class x_effect_type x_pesticide x_pesticide_type x_tmoa              
#>            <dbl> <chr>         <chr>       <chr>            <chr>               
#> 1              2 direct        atrazine    herbicide        photosynthesis inhi…
#> 2              2 direct        atrazine    herbicide        photosynthesis inhi…
#> 3              2 direct        atrazine    herbicide        photosynthesis inhi…
#> 4              0 direct        atrazine    herbicide        photosynthesis inhi…
#> 5              0 direct        atrazine    herbicide        photosynthesis inhi…
#> 6              0 direct        atrazine    herbicide        photosynthesis inhi…
#> # ℹ 10 more variables: x_molecule_group <chr>, x_dt50 <dbl>, x_hc50 <dbl>,
#> #   x_henry <dbl>, x_koc <dbl>, x_concentration_ug_L <dbl>, x_hydrology <chr>,
#> #   x_exposition_type <chr>, x_temperature <dbl>, x_endpoint <chr>
```

Summarize the response variable:

``` r
table(cosmix_dataset$y_effect_class)
#> 
#>    0    1    2 
#> 5584  515 1573
```

The response variable `y_effect_class` is encoded as:

- `0`: no effect
- `1`: slight effects
- `2`: clear effects
