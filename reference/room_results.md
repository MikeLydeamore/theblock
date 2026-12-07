# Room Results from The Block

Contains individual room results from Seasons 4 to 22 of The Block,
sourced from Wikipedia. Use
[`room_winners()`](http://www.michaellydeamore.com/theblock/reference/room_winners.md)
to find who won each room.

## Usage

``` r
room_results
```

## Format

### `room_results`

A `tibble` containing 4057 rows and 7 columns:

- season:

  Show season

- week:

  Week of the show

- area:

  Description of the room(s), as given on Wikipedia

- room_type:

  Standardised room type: one of `"kitchen"`, `"living_dining"`,
  `"main_bedroom"`, `"guest_bedroom"`, `"kids_bedroom"`, `"ensuite"`,
  `"bathroom"`, `"rumpus_study"`, `"outdoor"`, `"laundry_hallway"` or
  `"other"` (challenge rooms and whole-house scores). Weeks with several
  rooms are classified by the main one, so "Kitchen & Laundry" is a
  `"kitchen"`.

- judge:

  Which judge gave the score. Includes "Total" as a judge. Note that
  total scores may not be the sum of the individual judge scores, due to
  penalties or bonus points. Season 4 was scored differently: each room
  has a `"Design"` and an `"Execution"` score out of 10, rather than a
  score from each judge, so its `"Total"` is out of 20.

- couple:

  Couple name, separated by underscore. Matches `couple` in
  [auction_results](http://www.michaellydeamore.com/theblock/reference/auction_results.md)
  and
  [teams](http://www.michaellydeamore.com/theblock/reference/teams.md)

- score:

  Score for the room. Individual judges score out of 10 (bonus points
  are only included in the "Total"), except for occasional group judges
  such as "Blockheads" or "Buyers".

Rows only exist where a score was given: weeks a team wasn't competing,
or rooms a judge didn't score, are not included.

## Source

Wikipedia contributors, The Block season articles, e.g.
<https://en.wikipedia.org/wiki/The_Block_season_22>. Licensed under [CC
BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
