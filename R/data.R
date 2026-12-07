#' Auction Results from The Block
#'
#' Contains auction results from Seasons 4 to 22 of The Block, sourced from
#' Wikipedia.
#'
#' @format ## `auction_results`
#' A `tibble` containing 90 rows and 10 columns:
#' \describe{
#'  \item{rank}{Auction rank. 1 indicates winning the auction. Tied teams
#'   share the higher rank. In Season 4, Polly & Waz won as the only team to sell
#'   at auction, although two teams made more profit by selling afterwards}
#'  \item{couple}{Couple name, separated by underscore. Matches `couple` in
#'   [room_results] and [teams]}
#'  \item{reserve}{Reserve price of the property}
#'  \item{auction_result}{Sell price of the property. `NA` if passed in}
#'  \item{amount_sold_for_after_auction}{Some properties are sold after auction, their price is put here}
#'  \item{profit}{Amount taken home by team. Includes any penalties}
#'  \item{total_profit}{Total amount taken home, including deductions and prize
#'   money such as the auction winner's bonus}
#'  \item{auction_order}{Order of the auction. 1 is first}
#'  \item{season}{Show season}
#'  \item{bought_by}{Some notable buyers have their names included. Most are `NA`}
#' }
#' @source Wikipedia contributors, The Block season articles, e.g.
#'   <https://en.wikipedia.org/wiki/The_Block_season_22>. Licensed under
#'   [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
"auction_results"

#' Room Results from The Block
#'
#' Contains individual room results from Seasons 4 to 22 of The Block, sourced
#' from Wikipedia. Use [room_winners()] to find who won each room.
#'
#' @format ## `room_results`
#' A `tibble` containing 4057 rows and 7 columns:
#' \describe{
#'  \item{season}{Show season}
#'  \item{week}{Week of the show}
#'  \item{area}{Description of the room(s), as given on Wikipedia}
#'  \item{room_type}{Standardised room type: one of `"kitchen"`,
#'   `"living_dining"`, `"main_bedroom"`, `"guest_bedroom"`, `"kids_bedroom"`,
#'   `"ensuite"`, `"bathroom"`, `"rumpus_study"`, `"outdoor"`,
#'   `"laundry_hallway"` or `"other"` (challenge rooms and whole-house
#'   scores). Weeks with several rooms are classified by the main one, so
#'   "Kitchen & Laundry" is a `"kitchen"`.}
#'  \item{judge}{Which judge gave the score. Includes "Total" as a judge. Note that
#'   total scores may not be the sum of the individual judge scores, due to penalties or bonus points.
#'   Season 4 was scored differently: each room has a `"Design"` and an
#'   `"Execution"` score out of 10, rather than a score from each judge, so its
#'   `"Total"` is out of 20.}
#'  \item{couple}{Couple name, separated by underscore. Matches `couple` in
#'   [auction_results] and [teams]}
#'  \item{score}{Score for the room. Individual judges score out of 10 (bonus
#'   points are only included in the "Total"), except for occasional group
#'   judges such as "Blockheads" or "Buyers".}
#' }
#'
#' Rows only exist where a score was given: weeks a team wasn't competing, or
#' rooms a judge didn't score, are not included.
#' @source Wikipedia contributors, The Block season articles, e.g.
#'   <https://en.wikipedia.org/wiki/The_Block_season_22>. Licensed under
#'   [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
"room_results"

#' Teams on The Block
#'
#' One row per team per season, for Seasons 4 to 22 of The Block, sourced from
#' Wikipedia.
#'
#' @format ## `teams`
#' A `tibble` containing 91 rows and 6 columns:
#' \describe{
#'  \item{season}{Show season}
#'  \item{couple}{Couple name, separated by underscore. A team keeps the same
#'   `couple` in every season they appear in. Matches `couple` in
#'   [room_results] and [auction_results]}
#'  \item{team}{Display name, e.g. "Steph & Gian"}
#'  \item{state}{The team's home state, abbreviated (e.g. `"VIC"`). `NA`
#'   where Wikipedia doesn't say}
#'  \item{relationship}{How the team members are related, as described on
#'   Wikipedia}
#'  \item{previous_season}{For returning teams, the most recent earlier
#'   season they competed in (including Seasons 1 to 3, which aren't in this
#'   package). `NA` for new teams. Note that Brad & Dale (Season 8) each
#'   competed in Season 5 with different partners, so are not counted as a
#'   returning team.}
#' }
#' @source Wikipedia contributors, The Block season articles, e.g.
#'   <https://en.wikipedia.org/wiki/The_Block_season_22>. Licensed under
#'   [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
"teams"
