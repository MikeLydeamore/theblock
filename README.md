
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

The package contains three datasets, which can be joined by `season` and
`couple`:

``` r
library(theblock)

# Weekly room scores, by judge and couple
head(room_results)
#> # A tibble: 6 × 7
#>   season  week area       room_type     judge   couple      score
#>    <int> <int> <chr>      <chr>         <chr>   <chr>       <dbl>
#> 1      5     1 Front Room living_dining Shaynna dale_sophie     6
#> 2      5     1 Front Room living_dining Shaynna mike_andrew     5
#> 3      5     1 Front Room living_dining Shaynna brad_lara       5
#> 4      5     1 Front Room living_dining Shaynna dan_dani        5
#> 5      5     1 Front Room living_dining John    dale_sophie     5
#> 6      5     1 Front Room living_dining John    mike_andrew     5

# Auction results
head(auction_results)
#> # A tibble: 6 × 10
#>    rank couple reserve auction_result amount_sold_for_afte…¹ profit total_profit
#>   <int> <chr>    <dbl>          <dbl>                  <dbl>  <dbl>        <dbl>
#> 1     1 brad_… 1114000       1620000                      NA 5.06e5      606000 
#> 2     2 dan_d…  992000       1440000                      NA 4.48e5      448000 
#> 3     3 mike_…  966000       1400001.                     NA 4.34e5      434001.
#> 4     4 dale_…  975000       1330000                      NA 3.55e5      355000 
#> 5     1 phil_… 1375000       1670000                      NA 2.95e5      395000 
#> 6     2 josh_… 1375000       1650000                      NA 2.75e5      275000 
#> # ℹ abbreviated name: ¹​amount_sold_for_after_auction
#> # ℹ 3 more variables: auction_order <int>, season <int>, bought_by <chr>

# Teams
head(teams)
#> # A tibble: 6 × 6
#>   season couple      team          state relationship            previous_season
#>    <int> <chr>       <chr>         <chr> <chr>                             <int>
#> 1      5 dale_sophie Dale & Sophie VIC   Newlyweds                            NA
#> 2      5 mike_andrew Mike & Andrew NSW   Brothers                             NA
#> 3      5 brad_lara   Brad & Lara   NSW   Boyfriend and Girlfrie…              NA
#> 4      5 dan_dani    Dan & Dani    VIC   Boyfriend and Girlfrie…              NA
#> 5      6 phil_amity  Phil & Amity  <NA>  Married                               1
#> 6      6 mark_duncan Mark & Duncan <NA>  Best mates                            3
```

`room_winners()` finds the winner of each room:

``` r
head(room_winners())
#> # A tibble: 6 × 7
#>   season  week area                           room_type     couple   score tied 
#>    <int> <int> <chr>                          <chr>         <chr>    <dbl> <lgl>
#> 1      5     1 Front Room                     living_dining dan_dani  17.5 FALSE
#> 2      5     2 Master Bedroom & Ensuite       main_bedroom  mike_an…  24   FALSE
#> 3      5     3 Guest Bedroom & Powder Room    guest_bedroom dan_dani  23.5 FALSE
#> 4      5     4 Main Bathroom                  bathroom      brad_la…  26   FALSE
#> 5      5     5 Guest Bedroom & Hallway        guest_bedroom dale_so…  27   FALSE
#> 6      5     6 Rooftop Terrace & Utility Room outdoor       brad_la…  22.5 FALSE
```

## Data source and licence

The data are compiled from the Wikipedia articles for each season of The
Block (e.g. [Season
22](https://en.wikipedia.org/wiki/The_Block_season_22)), written by
Wikipedia contributors. As they are derived from Wikipedia, the datasets
are licensed under [CC BY-SA
4.0](https://creativecommons.org/licenses/by-sa/4.0/): if you share them
or data derived from them, credit Wikipedia and share under the same
licence. The package code is MIT licensed. See `LICENSE.md`.

Wikipedia can be edited by anyone, so the data may contain errors. If
you spot one, please [open an
issue](https://github.com/MikeLydeamore/theblock/issues).

## Updating the data

The raw data for each season live in `data-raw/` as CSVs. To add a new
season, run (from the package root):

``` sh
Rscript data-raw/get_data.R   # scrapes any seasons without CSVs yet
Rscript data-raw/get_teams.R  # drafts the new teams for data-raw/teams.csv
Rscript data-raw/load_data.R  # rebuilds the package datasets
```

after adding the new season number to `seasons` in each script.
`get_teams.R` writes a draft: check the new rows and copy them into
`data-raw/teams.csv`. New room descriptions are classified by the rules
in `data-raw/room_type.R`.
