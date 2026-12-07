#' Auction Results from The Block
#'
#' Contains auction results from Seasons 5 to 22 of The Block, sourced from
#' Wikipedia.
#'
#' @format ## `auction_results`
#' A `tibble` containing 86 rows and 11 columns:
#' \describe{
#'  \item{rank}{Auction rank. 1 indicates winning the auction}
#'  \item{couple}{Couple name, separated by underscore}
#'  \item{reserve}{Reserve price of the property}
#'  \item{auction_result}{Sell price of the property. `NA` if passed in}
#'  \item{profit}{Amount taken home by team. Includes any penalties}
#'  \item{total_winnings}{Total winnings, including prize money (Seasons 5 to 17)}
#'  \item{auction_order}{Order of the auction. 1 is first}
#'  \item{season}{Show season}
#'  \item{bought_by}{Some notable buyers have their names included. Most are `NA`}
#'  \item{amount_sold_for_after_auction}{Some properties are sold after auction, their price is put here}
#'  \item{total_profit}{Total amount taken home, including deductions and prize
#'   money (Seasons 18 onwards). This is the same quantity as `total_winnings`,
#'   which Wikipedia labels differently in earlier seasons.}
#' }
#' @source <https://en.wikipedia.org/wiki/The_Block_(Australian_TV_series)>
"auction_results"

#' Room Results from The Block
#'
#' Contains individual room results from Seasons 5 to 22 of The Block, sourced
#' from Wikipedia.
#'
#' @format ## `room_results`
#' A `tibble` containing 3961 rows and 6 columns:
#' \describe{
#'  \item{week}{Week of the show}
#'  \item{area}{Description of the room type}
#'  \item{judge}{Which judge gave the score. Includes "Total" as a judge. Note that
#'   total scores may not be the sum of the individual judge scores, due to penalties or bonus points.}
#'  \item{couple}{Couple name, separated by underscore}
#'  \item{score}{Score for the room. Individual judges score out of 10 (bonus
#'   points are only included in the "Total"), except for occasional group
#'   judges such as "Blockheads" or "Buyers".}
#'  \item{season}{Show season}
#' }
#'
#' Rows only exist where a score was given: weeks a team wasn't competing, or
#' rooms a judge didn't score, are not included.
#' @source <https://en.wikipedia.org/wiki/The_Block_(Australian_TV_series)>
"room_results"
