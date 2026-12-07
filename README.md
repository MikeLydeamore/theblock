
<!-- README.md is generated from README.Rmd. Please edit that file -->

# theblock

<!-- badges: start -->

[![R-CMD-check](https://github.com/MikeLydeamore/theblock/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/MikeLydeamore/theblock/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

`theblock` provides weekly room scores, by team and judge, and auction
results for Seasons 4 to 22 of the Australian reality TV series “The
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
#>   season  week area        room_type     judge     couple       score
#>    <int> <int> <chr>       <chr>         <chr>     <chr>        <dbl>
#> 1      4     1 1st Bedroom guest_bedroom Design    josh_jenna     7.5
#> 2      4     1 1st Bedroom guest_bedroom Design    polly_waz      4  
#> 3      4     1 1st Bedroom guest_bedroom Design    katrina_amie   7  
#> 4      4     1 1st Bedroom guest_bedroom Design    rod_tania      5  
#> 5      4     1 1st Bedroom guest_bedroom Execution josh_jenna     6  
#> 6      4     1 1st Bedroom guest_bedroom Execution polly_waz      5

# Auction results
head(auction_results)
#> # A tibble: 6 × 10
#>    rank couple reserve auction_result amount_sold_for_afte…¹ profit total_profit
#>   <int> <chr>    <dbl>          <dbl>                  <dbl>  <dbl>        <dbl>
#> 1     1 polly…  840000         855000                     NA  15000       115000
#> 2     2 rod_t…  850000             NA                 922000  72000        72000
#> 3     3 josh_…  950000             NA                1000000  50000        50000
#> 4     4 katri…  860000             NA                 860000      0            0
#> 5     1 brad_… 1114000        1620000                     NA 506000       606000
#> 6     2 dan_d…  992000        1440000                     NA 448000       448000
#> # ℹ abbreviated name: ¹​amount_sold_for_after_auction
#> # ℹ 3 more variables: auction_order <int>, season <int>, bought_by <chr>

# Teams
head(teams)
#> # A tibble: 6 × 6
#>   season couple       team           state relationship          previous_season
#>    <int> <chr>        <chr>          <chr> <chr>                           <int>
#> 1      4 josh_jenna   Josh & Jenna   VIC   Engaged in the final…              NA
#> 2      4 polly_waz    Polly & Waz    NSW   City girl and countr…              NA
#> 3      4 katrina_amie Katrina & Amie NSW   Sisters                            NA
#> 4      4 rod_tania    Rod & Tania    VIC   Childhood sweethearts              NA
#> 5      5 dale_sophie  Dale & Sophie  VIC   Newlyweds                          NA
#> 6      5 mike_andrew  Mike & Andrew  NSW   Brothers                           NA
```

`room_winners()` finds the winner of each room:

``` r
head(room_winners())
#> # A tibble: 6 × 7
#>   season  week area                room_type     couple       score tied 
#>    <int> <int> <chr>               <chr>         <chr>        <dbl> <lgl>
#> 1      4     1 1st Bedroom         guest_bedroom josh_jenna    13.5 FALSE
#> 2      4     2 2nd Bedroom         guest_bedroom josh_jenna    14   FALSE
#> 3      4     3 Bathroom/Laundry    bathroom      rod_tania     15   FALSE
#> 4      4     4 Master Bedroom      main_bedroom  polly_waz     17   FALSE
#> 5      4     5 Ensuite             ensuite       josh_jenna    17   FALSE
#> 6      4     6 Living Room/Hallway living_dining katrina_amie  17   FALSE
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
