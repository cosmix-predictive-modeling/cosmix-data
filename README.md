---
output: github_document
---

<!-- README.md is generated from README.Rmd. Please edit that file -->



# cosmix.data

<!-- badges: start -->
[![R-CMD-check](https://github.com/cosmix-predictive-modeling/cosmix-data/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/cosmix-predictive-modeling/cosmix-data/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

`cosmix.data` provides a curated ecotoxicological dataset
of micro- and mesocosm experiments, compiled for the publication
"Predicting pesticide effects on freshwater ecosystems using machine
learning and micro- and mesocosm data" (Gherardi et al.), intended for
predictive modelling and ecological risk assessment applications.

The package includes:

- `cosmix_cases`: case-level ecotoxicological observations, with one row per
  case-endpoint combination and a recoded effect class

## Installation

You can install the development version of `cosmix.data` from [GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("cosmix-predictive-modeling/cosmix-data")
```

## Example

Load the package:


``` r
library(cosmix.data)
```

The dataset provided by the package is `cosmix_cases`, where each row
corresponds to a case. A case is defined by the combination of pesticide, test
conditions, endpoint, and effect type.

Inspect the structure of the dataset:


``` r
dplyr::glimpse(cosmix_cases)
#> Rows: 9,643
#> Columns: 38
#> $ case_id                  <chr> "1", "1", "2", "2", "3", "3", "4", "4", "5", "5", "6", "6", "7", "7", "8", "8", "9", "9", "10", "10", "11", "11", "12", …
#> $ climate                  <chr> "Temperate", "Temperate", "Temperate", "Temperate", "Temperate", "Temperate", "Temperate", "Temperate", "Temperate", "Te…
#> $ concentration_ug_L       <dbl> 5e-01, 5e-01, 5e+00, 5e+00, 5e+01, 5e+01, 1e+02, 1e+02, 5e+02, 5e+02, 5e+03, 5e+03, 5e-01, 5e-01, 5e+00, 5e+00, 5e+01, 5…
#> $ cosm_type                <chr> "Microcosm", "Microcosm", "Microcosm", "Microcosm", "Microcosm", "Microcosm", "Microcosm", "Microcosm", "Microcosm", "Mi…
#> $ dt50                     <dbl> 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, 81, …
#> $ duration_day             <dbl> 7, 7, 7, 7, 12, 12, 7, 7, 12, 12, 12, 12, 7, 7, 7, 7, 12, 12, 7, 7, 12, 12, 12, 12, 70, 70, 70, 70, 70, 70, 70, 70, 70, …
#> $ duration_perpest         <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, …
#> $ effect_class             <chr> "0", "0", "0", "0", "1", "0", "2", "0", "2", "0", "2", "0", "0", "0", "0", "0", "0", "0", "0", "0", "0", "0", "0", "0", …
#> $ effect_class_raw         <chr> "1", "1", "1", "1", "2", "1", "4", "1", "4", "1", "4", "1", "-1", "-1", "-1", "-1", "-1", "-1", "-1", "-1", "-1", "-1", …
#> $ effect_type              <chr> "direct", "direct", "direct", "direct", "direct", "direct", "direct", "direct", "direct", "direct", "direct", "direct", …
#> $ endpoint                 <chr> "oxygen", "ph", "oxygen", "ph", "oxygen", "ph", "oxygen", "ph", "oxygen", "ph", "oxygen", "ph", "oxygen", "ph", "oxygen"…
#> $ endpoint_group           <chr> "Metabolism", "Metabolism", "Metabolism", "Metabolism", "Metabolism", "Metabolism", "Metabolism", "Metabolism", "Metabol…
#> $ exposure_type            <chr> "single/pulse", "single/pulse", "single/pulse", "single/pulse", "single/pulse", "single/pulse", "single/pulse", "single/…
#> $ has_macrophytes          <lgl> FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, F…
#> $ hc50_acute               <dbl> 1329.556, 1329.556, 1329.556, 1329.556, 1329.556, 1329.556, 1329.556, 1329.556, 1329.556, 1329.556, 1329.556, 1329.556, …
#> $ hc50_chronic             <dbl> 42.32854, 42.32854, 42.32854, 42.32854, 42.32854, 42.32854, 42.32854, 42.32854, 42.32854, 42.32854, 42.32854, 42.32854, …
#> $ hc50_perpest             <dbl> 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 137.0, 1…
#> $ hydrology                <chr> "Stagnant/Recirculating", "Stagnant/Recirculating", "Stagnant/Recirculating", "Stagnant/Recirculating", "Stagnant/Recirc…
#> $ indoor_outdoor           <chr> "Indoor", "Indoor", "Indoor", "Indoor", "Indoor", "Indoor", "Indoor", "Indoor", "Indoor", "Indoor", "Indoor", "Indoor", …
#> $ mu_log10_mg_L_acute      <dbl> 0.1237066, 0.1237066, 0.1237066, 0.1237066, 0.1237066, 0.1237066, 0.1237066, 0.1237066, 0.1237066, 0.1237066, 0.1237066,…
#> $ mu_log10_mg_L_chronic    <dbl> -1.373367, -1.373367, -1.373367, -1.373367, -1.373367, -1.373367, -1.373367, -1.373367, -1.373367, -1.373367, -1.373367,…
#> $ n_applications           <int> 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, …
#> $ nutrient_add             <lgl> TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, …
#> $ pesticide                <chr> "atrazine", "atrazine", "atrazine", "atrazine", "atrazine", "atrazine", "atrazine", "atrazine", "atrazine", "atrazine", …
#> $ pesticide_cas            <chr> "1912249", "1912249", "1912249", "1912249", "1912249", "1912249", "1912249", "1912249", "1912249", "1912249", "1912249",…
#> $ pesticide_henry          <dbl> 6.07350e-04, 6.07350e-04, 6.07350e-04, 6.07350e-04, 6.07350e-04, 6.07350e-04, 6.07350e-04, 6.07350e-04, 6.07350e-04, 6.0…
#> $ pesticide_koc            <dbl> 126.3767, 126.3767, 126.3767, 126.3767, 126.3767, 126.3767, 126.3767, 126.3767, 126.3767, 126.3767, 126.3767, 126.3767, …
#> $ pesticide_log_kow        <dbl> 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, 2.7, …
#> $ pesticide_molecule_group <chr> "Triazin(on)e", "Triazin(on)e", "Triazin(on)e", "Triazin(on)e", "Triazin(on)e", "Triazin(on)e", "Triazin(on)e", "Triazin…
#> $ pesticide_tmoa           <chr> "Photosynthesis inhibitor", "Photosynthesis inhibitor", "Photosynthesis inhibitor", "Photosynthesis inhibitor", "Photosy…
#> $ pesticide_tmoa_group     <chr> "Photosynthetic disruption", "Photosynthetic disruption", "Photosynthetic disruption", "Photosynthetic disruption", "Pho…
#> $ pesticide_type           <chr> "herbicide", "herbicide", "herbicide", "herbicide", "herbicide", "herbicide", "herbicide", "herbicide", "herbicide", "he…
#> $ reference_id             <chr> "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", "1", …
#> $ sd_log10_acute           <dbl> 1.167707, 1.167707, 1.167707, 1.167707, 1.167707, 1.167707, 1.167707, 1.167707, 1.167707, 1.167707, 1.167707, 1.167707, …
#> $ sd_log10_chronic         <dbl> 1.005911, 1.005911, 1.005911, 1.005911, 1.005911, 1.005911, 1.005911, 1.005911, 1.005911, 1.005911, 1.005911, 1.005911, …
#> $ sediment                 <lgl> FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, F…
#> $ temperature              <dbl> 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, 21.6, …
#> $ volume_L                 <dbl> 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, …
```

Display the first rows:


``` r
head(cosmix_cases)
#> # A tibble: 6 × 38
#>   case_id climate   concentration_ug_L cosm_type  dt50 duration_day duration_perpest effect_class effect_class_raw effect_type endpoint endpoint_group
#>   <chr>   <chr>                  <dbl> <chr>     <dbl>        <dbl>            <dbl> <chr>        <chr>            <chr>       <chr>    <chr>         
#> 1 1       Temperate                0.5 Microcosm    81            7                0 0            1                direct      oxygen   Metabolism    
#> 2 1       Temperate                0.5 Microcosm    81            7                0 0            1                direct      ph       Metabolism    
#> 3 2       Temperate                5   Microcosm    81            7                0 0            1                direct      oxygen   Metabolism    
#> 4 2       Temperate                5   Microcosm    81            7                0 0            1                direct      ph       Metabolism    
#> 5 3       Temperate               50   Microcosm    81           12                0 1            2                direct      oxygen   Metabolism    
#> 6 3       Temperate               50   Microcosm    81           12                0 0            1                direct      ph       Metabolism    
#> # ℹ 26 more variables: exposure_type <chr>, has_macrophytes <lgl>, hc50_acute <dbl>, hc50_chronic <dbl>, hc50_perpest <dbl>, hydrology <chr>,
#> #   indoor_outdoor <chr>, mu_log10_mg_L_acute <dbl>, mu_log10_mg_L_chronic <dbl>, n_applications <int>, nutrient_add <lgl>, pesticide <chr>,
#> #   pesticide_cas <chr>, pesticide_henry <dbl>, pesticide_koc <dbl>, pesticide_log_kow <dbl>, pesticide_molecule_group <chr>, pesticide_tmoa <chr>,
#> #   pesticide_tmoa_group <chr>, pesticide_type <chr>, reference_id <chr>, sd_log10_acute <dbl>, sd_log10_chronic <dbl>, sediment <lgl>, temperature <dbl>,
#> #   volume_L <dbl>
```

Summarize the response variable:


``` r
table(cosmix_cases$effect_class)
#> 
#>    0    1    2 
#> 7393  554 1696
```

The response variable `effect_class` is encoded as:

- `0`: no effect
- `1`: slight effects
- `2`: clear effects
