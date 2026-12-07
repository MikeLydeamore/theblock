#' Room winners
#'
#' Finds the winner of each room reveal: the team with the highest "Total"
#' score in [room_results].
#'
#' @param ties What to do when teams tie for the highest score. `"all"` (the
#'   default) gives a win to every tied team, `"none"` gives the room to
#'   nobody.
#'
#' @return A tibble with one row per room winner, and columns `season`,
#'   `week`, `area`, `room_type`, `couple`, `score` and `tied` (whether the
#'   win was shared).
#' @export
#'
#' @examples
#' winners <- room_winners()
#' head(winners)
#'
#' # Number of room wins per team
#' table(winners$couple[winners$season == 22])
room_winners <- function(ties = c("all", "none")) {
  ties <- match.arg(ties)

  rooms <- theblock::room_results
  totals <- rooms[rooms$judge == "Total", ]
  room_id <- paste(totals$season, totals$week, totals$area, sep = "\r")

  best <- stats::ave(totals$score, room_id, FUN = max)
  is_winner <- totals$score == best
  winners <- totals[is_winner, ]
  n_winners <- stats::ave(rep(1, nrow(winners)), room_id[is_winner], FUN = length)
  winners$tied <- n_winners > 1

  if (ties == "none") {
    winners <- winners[!winners$tied, ]
  }

  tibble::as_tibble(
    winners[c("season", "week", "area", "room_type", "couple", "score", "tied")]
  )
}
