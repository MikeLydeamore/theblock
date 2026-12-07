seasons <- 4:22

test_that("all datasets cover every season", {
  expect_setequal(unique(room_results$season), seasons)
  expect_setequal(unique(auction_results$season), seasons)
  expect_setequal(unique(teams$season), seasons)
})

test_that("text columns contain no scraping artefacts", {
  artefact <- "mw-parser-output|\\[[^]]*\\]|\\^\\d|[\r\n]"
  expect_false(any(grepl(artefact, room_results$judge)))
  expect_false(any(grepl(artefact, room_results$area)))
})

test_that("couple names are consistently formatted", {
  expect_true(all(grepl("^[a-z]+(_[a-z]+)+$", room_results$couple)))
  expect_true(all(grepl("^[a-z]+(_[a-z]+)+$", auction_results$couple)))
})

test_that("every auction couple appears in the room results for that season", {
  room_couples <- unique(paste(room_results$season, room_results$couple))
  auction_couples <- paste(auction_results$season, auction_results$couple)
  expect_true(all(auction_couples %in% room_couples))
})

test_that("each season has exactly one auction winner", {
  winners <- table(auction_results$season[auction_results$rank == 1])
  expect_true(all(winners == 1))
})

test_that("room scores are present and non-negative", {
  expect_false(anyNA(room_results$score))
  expect_true(all(room_results$score >= 0))
  expect_true(all(room_results$judge == "Total" | room_results$score <= 40))
})

test_that("every room has a Total score", {
  rooms <- unique(room_results[c("season", "week", "area", "couple")])
  totals <- unique(room_results[room_results$judge == "Total",
                                c("season", "week", "area", "couple")])
  expect_equal(nrow(rooms), nrow(totals))
})

test_that("datasets are plain tibbles", {
  expect_s3_class(room_results, "tbl_df")
  expect_s3_class(auction_results, "tbl_df")
  expect_s3_class(teams, "tbl_df")
  expect_null(attr(auction_results, "spec"))
})

test_that("every auction result has a total profit of at least its profit", {
  expect_false(anyNA(auction_results$total_profit))
  expect_true(all(auction_results$total_profit >= auction_results$profit))
})

test_that("whole-number columns are integers", {
  expect_type(room_results$season, "integer")
  expect_type(room_results$week, "integer")
  expect_type(auction_results$rank, "integer")
  expect_type(auction_results$auction_order, "integer")
})

test_that("every room has a known room type", {
  types <- c("kitchen", "living_dining", "main_bedroom", "guest_bedroom",
             "kids_bedroom", "ensuite", "bathroom", "rumpus_study", "outdoor",
             "laundry_hallway", "other")
  expect_true(all(room_results$room_type %in% types))
  expect_true(all(room_results$room_type[grepl("Kitchen", room_results$area)] == "kitchen"))
  expect_true(all(room_results$room_type[room_results$area == "Upstairs"] == "other"))
})

test_that("teams has exactly one row per team in each season", {
  room_teams <- unique(room_results[c("season", "couple")])
  expect_equal(nrow(teams), nrow(room_teams))
  expect_setequal(paste(teams$season, teams$couple),
                  paste(room_teams$season, room_teams$couple))
})

test_that("teams columns are well formed", {
  expect_false(anyNA(teams$team))
  expect_true(all(grepl(" & ", teams$team)))
  states <- c("VIC", "NSW", "QLD", "WA", "SA", "TAS", "ACT", "NT")
  state_parts <- unlist(strsplit(stats::na.omit(teams$state), " & "))
  expect_true(all(state_parts %in% states))
  returning <- !is.na(teams$previous_season)
  expect_true(all(teams$previous_season[returning] < teams$season[returning]))
})

test_that("returning teams keep the same couple key", {
  expect_equal(
    teams$previous_season[teams$season == 6 & teams$couple == "dan_dani"], 5L
  )
  expect_equal(
    teams$previous_season[teams$season == 17 & teams$couple == "ronnie_georgia"], 13L
  )
})

test_that("Season 4's passed-in houses follow the passed-in convention", {
  s4 <- auction_results[auction_results$season == 4, ]
  passed_in <- s4$couple != "polly_waz"
  expect_true(all(is.na(s4$auction_result[passed_in])))
  expect_false(anyNA(s4$amount_sold_for_after_auction[passed_in]))
  expect_true(all(s4$reserve < 1e7))
})
