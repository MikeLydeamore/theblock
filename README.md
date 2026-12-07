
<!-- README.md is generated from README.Rmd. Please edit that file -->

# theblock

<!-- badges: start -->

[![R-CMD-check](https://github.com/MikeLydeamore/theblock/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/MikeLydeamore/theblock/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

`theblock` provides weekly room scores, by team and judge, and auction
results for Seasons 5 to 22 of the Australian reality TV series “The
Block”. The data are sourced from Wikipedia.

## Installation

You can install the development version of theblock from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("MikeLydeamore/theblock")
```

## Example

The package contains two datasets:

``` r
library(theblock)

# Weekly room scores, by judge and couple
head(room_results)
#> # A tibble: 6 × 6
#>    week area       judge   couple      score season
#>   <dbl> <chr>      <chr>   <chr>       <dbl>  <int>
#> 1     1 Front Room Shaynna dale_sophie     6      5
#> 2     1 Front Room Shaynna mike_andrew     5      5
#> 3     1 Front Room Shaynna brad_lara       5      5
#> 4     1 Front Room Shaynna dan_dani        5      5
#> 5     1 Front Room John    dale_sophie     5      5
#> 6     1 Front Room John    mike_andrew     5      5

# And on auction results
head(auction_results)
#> # A tibble: 6 × 10
#>    rank couple reserve auction_result amount_sold_for_afte…¹ profit total_profit
#>   <dbl> <chr>    <dbl>          <dbl>                  <dbl>  <dbl>        <dbl>
#> 1     1 brad_… 1114000       1620000                      NA 5.06e5      606000 
#> 2     2 dan_d…  992000       1440000                      NA 4.48e5      448000 
#> 3     3 mike_…  966000       1400001.                     NA 4.34e5      434001.
#> 4     4 dale_…  975000       1330000                      NA 3.55e5      355000 
#> 5     1 phil_… 1375000       1670000                      NA 2.95e5      395000 
#> 6     2 josh_… 1375000       1650000                      NA 2.75e5      275000 
#> # ℹ abbreviated name: ¹​amount_sold_for_after_auction
#> # ℹ 3 more variables: auction_order <dbl>, season <int>, bought_by <chr>
```

## Updating the data

The raw data for each season live in `data-raw/` as CSVs. To add a new
season, run (from the package root):

``` sh
Rscript data-raw/get_data.R   # scrapes any seasons without CSVs yet
Rscript data-raw/load_data.R  # rebuilds the package datasets
```

and add the new season number to `seasons` in both scripts.
