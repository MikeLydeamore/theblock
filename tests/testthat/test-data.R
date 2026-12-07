seasons <- 5:22

test_that("both datasets cover every season", {
  expect_setequal(unique(room_results$season), seasons)
  expect_setequal(unique(auction_results$season), seasons)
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
  expect_null(attr(auction_results, "spec"))
})

test_that("every auction result has a total profit of at least its profit", {
  expect_false(anyNA(auction_results$total_profit))
  expect_true(all(auction_results$total_profit >= auction_results$profit))
})
