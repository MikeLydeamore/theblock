# Auction Results from The Block

Contains auction results from Seasons 4 to 22 of The Block, sourced from
Wikipedia.

## Usage

``` r
auction_results
```

## Format

### `auction_results`

A `tibble` containing 90 rows and 10 columns:

- rank:

  Auction rank. 1 indicates winning the auction. Tied teams share the
  higher rank. In Season 4, Polly & Waz won as the only team to sell at
  auction, although two teams made more profit by selling afterwards

- couple:

  Couple name, separated by underscore. Matches `couple` in
  [room_results](http://www.michaellydeamore.com/theblock/reference/room_results.md)
  and
  [teams](http://www.michaellydeamore.com/theblock/reference/teams.md)

- reserve:

  Reserve price of the property

- auction_result:

  Sell price of the property. `NA` if passed in

- amount_sold_for_after_auction:

  Some properties are sold after auction, their price is put here

- profit:

  Amount taken home by team. Includes any penalties

- total_profit:

  Total amount taken home, including deductions and prize money such as
  the auction winner's bonus

- auction_order:

  Order of the auction. 1 is first

- season:

  Show season

- bought_by:

  Some notable buyers have their names included. Most are `NA`

## Source

Wikipedia contributors, The Block season articles, e.g.
<https://en.wikipedia.org/wiki/The_Block_season_22>. Licensed under [CC
BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
