# Room winners

Finds the winner of each room reveal: the team with the highest "Total"
score in
[room_results](http://www.michaellydeamore.com/theblock/reference/room_results.md).

## Usage

``` r
room_winners(ties = c("all", "none"))
```

## Arguments

- ties:

  What to do when teams tie for the highest score. `"all"` (the default)
  gives a win to every tied team, `"none"` gives the room to nobody.

## Value

A tibble with one row per room winner, and columns `season`, `week`,
`area`, `room_type`, `couple`, `score` and `tied` (whether the win was
shared).

## Examples

``` r
winners <- room_winners()
head(winners)
#> # A tibble: 6 × 7
#>   season  week area                room_type     couple       score tied 
#>    <int> <int> <chr>               <chr>         <chr>        <dbl> <lgl>
#> 1      4     1 1st Bedroom         guest_bedroom josh_jenna    13.5 FALSE
#> 2      4     2 2nd Bedroom         guest_bedroom josh_jenna    14   FALSE
#> 3      4     3 Bathroom/Laundry    bathroom      rod_tania     15   FALSE
#> 4      4     4 Master Bedroom      main_bedroom  polly_waz     17   FALSE
#> 5      4     5 Ensuite             ensuite       josh_jenna    17   FALSE
#> 6      4     6 Living Room/Hallway living_dining katrina_amie  17   FALSE

# Number of room wins per team
table(winners$couple[winners$season == 22])
#> 
#>  adam_jolene courtney_sev   lisa_rosco   rick_tayla 
#>            4            6            1            2 
```
