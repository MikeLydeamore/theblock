# theblock

``` r

library(theblock)
library(ggplot2)
library(dplyr)
library(tidyr)
library(ggbeeswarm)
```

There are three datasets provided by this package, covering Seasons 4 to
22:

- `room_results`: the weekly room scores, by judge and couple. This
  includes all of the changes in scoring that have occurred over many
  years on The Block, such as contestant voting and substitute judges,
  so you might notice some big scores. Each room also has a standardised
  `room_type`, so you can compare, say, kitchens across seasons even
  though they’re described differently each year.
- `auction_results`: the results of the auctions, including reserve,
  sale price, profit, and auction rank.
- `teams`: one row per team per season, with a display name, home state,
  relationship, and the previous season they competed in if they’re a
  returning team.

All three can be joined by `season` and `couple`.

## Do room wins lead to auction success?

[`room_winners()`](http://www.michaellydeamore.com/theblock/reference/room_winners.md)
finds the winner of every room reveal. By default, if teams tie for the
top score they all get the win.

``` r

room_wins <- room_winners() |>
  count(season, couple, name = "room_wins")

result <- auction_results |>
  select(season, couple, rank) |>
  left_join(room_wins, by = c("season", "couple")) |>
  replace_na(list(room_wins = 0L)) |>
  left_join(select(teams, season, couple, team), by = c("season", "couple"))

result
#> # A tibble: 90 × 5
#>    season couple        rank room_wins team          
#>     <int> <chr>        <int>     <int> <chr>         
#>  1      4 polly_waz        1         1 Polly & Waz   
#>  2      4 rod_tania        2         2 Rod & Tania   
#>  3      4 josh_jenna       3         4 Josh & Jenna  
#>  4      4 katrina_amie     4         1 Katrina & Amie
#>  5      5 brad_lara        1         2 Brad & Lara   
#>  6      5 dan_dani         2         3 Dan & Dani    
#>  7      5 mike_andrew      3         2 Mike & Andrew 
#>  8      5 dale_sophie      4         3 Dale & Sophie 
#>  9      6 phil_amity       1         2 Phil & Amity  
#> 10      6 josh_jenna       2         3 Josh & Jenna  
#> # ℹ 80 more rows
```

We can plot the number of room wins against the auction results (by
rank). We compare ranks rather than dollars, as over the seasons profits
have generally increased, properties have gotten bigger, and real estate
prices have grown in Australia.

``` r

result |>
  ggplot(aes(x = rank, y = room_wins)) +
  geom_beeswarm() +
  labs(x = "Auction rank (1 = most profit)", y = "Number of room wins")
```

![](theblock_files/figure-html/unnamed-chunk-3-1.png)

If room wins lead to auction success, we’d see teams with a lot of room
wins (high on the y-axis) on the left (a better auction rank). There is
a hint of that, but it’s noisy: some teams won the auction with only one
or two rooms, and some prolific room winners finished near the bottom.

### Correlation

Both variables are counts or ranks, so Spearman’s rank correlation is a
natural measure:

``` r

spearman <- cor.test(result$rank, result$room_wins, method = "spearman", exact = FALSE)
spearman
#> 
#>  Spearman's rank correlation rho
#> 
#> data:  result$rank and result$room_wins
#> S = 147609, p-value = 0.04181
#> alternative hypothesis: true rho is not equal to 0
#> sample estimates:
#>        rho 
#> -0.2150391
```

The correlation is -0.22 (p = 0.042). It’s negative, so teams with more
room wins tend to finish higher (a lower rank number) at auction, but
the relationship is weak. This has changed as seasons have been added:
with only Seasons 5 to 19 the correlation wasn’t statistically
significant.

### Comparing teams within a season

Pooling every season together ignores that teams only compete against
the others in their own season. A linear model with a term for each
season compares teams within a season:

``` r

model <- lm(rank ~ room_wins + factor(season), data = result)
coef(summary(model))["room_wins", ]
#>    Estimate  Std. Error     t value    Pr(>|t|) 
#> -0.22151054  0.10673579 -2.07531651  0.04163359
```

Each extra room win is associated with an auction rank 0.22 places
better (p = 0.042), after accounting for season. Ranks aren’t really
continuous, so treat this as a rough summary rather than a precise
estimate.

A simpler way to look at it: in each season, did the team with the most
room wins also win the auction?

``` r

top_room_winners <- result |>
  group_by(season) |>
  mutate(n_teams = n()) |>
  filter(room_wins == max(room_wins)) |>
  summarise(
    n_top = n(),
    n_teams = first(n_teams),
    won_auction = any(rank == 1)
  )

top_room_winners
#> # A tibble: 19 × 4
#>    season n_top n_teams won_auction
#>     <int> <int>   <int> <lgl>      
#>  1      4     1       4 FALSE      
#>  2      5     2       4 FALSE      
#>  3      6     1       4 FALSE      
#>  4      7     1       5 TRUE       
#>  5      8     1       4 FALSE      
#>  6      9     1       5 FALSE      
#>  7     10     1       4 TRUE       
#>  8     11     1       5 TRUE       
#>  9     12     4       5 TRUE       
#> 10     13     1       5 TRUE       
#> 11     14     1       5 FALSE      
#> 12     15     1       5 FALSE      
#> 13     16     1       5 TRUE       
#> 14     17     1       5 FALSE      
#> 15     18     1       5 FALSE      
#> 16     19     1       5 TRUE       
#> 17     20     1       5 FALSE      
#> 18     21     2       5 TRUE       
#> 19     22     1       5 TRUE
```

The top room winner (or one of them, when tied) won the auction in 9 of
19 seasons. If room wins had nothing to do with the auction, we’d expect
about 5.1.

## Notable teams

``` r

most_wins <- result |> filter(room_wins == max(room_wins))
most_wins
#> # A tibble: 3 × 5
#>   season couple          rank room_wins team            
#>    <int> <chr>          <int>     <int> <chr>           
#> 1     13 josh_elyse         1         6 Josh & Elyse    
#> 2     18 tom_sarah_jane     4         6 Tom & Sarah-Jane
#> 3     22 courtney_sev       1         6 Courtney & Sev
```

The most rooms won in a single season is 6, by Josh & Elyse (Season 13,
auction rank 1), Tom & Sarah-Jane (Season 18, auction rank 4), and
Courtney & Sev (Season 22, auction rank 1).

Some teams have competed more than once:

``` r

returning <- teams |>
  filter(!is.na(previous_season)) |>
  left_join(result, by = c("season", "couple", "team")) |>
  select(team, season, previous_season, room_wins, rank)

returning
#> # A tibble: 8 × 5
#>   team             season previous_season room_wins  rank
#>   <chr>             <int>           <int>     <int> <int>
#> 1 Phil & Amity          6               1         2     1
#> 2 Mark & Duncan         6               3         2     4
#> 3 Josh & Jenna          6               4         3     2
#> 4 Dan & Dani            6               5         1     3
#> 5 Alisa & Lysandra      8               7         2     2
#> 6 Darren & Deanne      10               9         5     1
#> 7 Ronnie & Georgia     17              13         5     5
#> 8 Mitch & Mark         17              15         2     1
```

Ronnie & Georgia, for example, had auction rank 3 on Season 13. They
returned for Season 17, where they won 5 rooms but had auction rank 5,
last of their season.

## Room types

`room_type` makes it possible to compare the same kind of room across
seasons. For example, the average individual judge’s score for each room
type:

``` r

room_results |>
  filter(judge != "Total", room_type != "other", score <= 10) |>
  group_by(room_type) |>
  summarise(mean_score = mean(score), rooms = n_distinct(paste(season, week))) |>
  arrange(desc(mean_score))
#> # A tibble: 10 × 3
#>    room_type       mean_score rooms
#>    <chr>                <dbl> <int>
#>  1 kitchen               8.92    19
#>  2 outdoor               8.57    33
#>  3 kids_bedroom          8.49     5
#>  4 ensuite               8.25    18
#>  5 main_bedroom          8.22    18
#>  6 laundry_hallway       8.09    10
#>  7 guest_bedroom         8.06    38
#>  8 bathroom              8.03    19
#>  9 living_dining         7.97    23
#> 10 rumpus_study          7.71     9
```
