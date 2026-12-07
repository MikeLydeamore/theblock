# Teams on The Block

One row per team per season, for Seasons 4 to 22 of The Block, sourced
from Wikipedia.

## Usage

``` r
teams
```

## Format

### `teams`

A `tibble` containing 91 rows and 6 columns:

- season:

  Show season

- couple:

  Couple name, separated by underscore. A team keeps the same `couple`
  in every season they appear in. Matches `couple` in
  [room_results](http://www.michaellydeamore.com/theblock/reference/room_results.md)
  and
  [auction_results](http://www.michaellydeamore.com/theblock/reference/auction_results.md)

- team:

  Display name, e.g. "Steph & Gian"

- state:

  The team's home state, abbreviated (e.g. `"VIC"`). `NA` where
  Wikipedia doesn't say

- relationship:

  How the team members are related, as described on Wikipedia

- previous_season:

  For returning teams, the most recent earlier season they competed in
  (including Seasons 1 to 3, which aren't in this package). `NA` for new
  teams. Note that Brad & Dale (Season 8) each competed in Season 5 with
  different partners, so are not counted as a returning team.

## Source

Wikipedia contributors, The Block season articles, e.g.
<https://en.wikipedia.org/wiki/The_Block_season_22>. Licensed under [CC
BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
