test_that("room_winners finds the highest Total in each room", {
  winners <- room_winners()
  totals <- room_results[room_results$judge == "Total", ]

  w <- winners[winners$season == 22 & winners$week == 1, ]
  room <- totals[totals$season == 22 & totals$week == 1, ]
  expect_equal(w$couple, room$couple[room$score == max(room$score)])
  expect_true(all(winners$score > 0))
})

test_that("every room has at least one winner when ties are kept", {
  winners <- room_winners()
  totals <- room_results[room_results$judge == "Total", ]
  expect_equal(
    nrow(unique(winners[c("season", "week", "area")])),
    nrow(unique(totals[c("season", "week", "area")]))
  )
})

test_that("ties are flagged and can be dropped", {
  all_winners <- room_winners("all")
  no_ties <- room_winners("none")
  expect_true(any(all_winners$tied))
  expect_false(any(no_ties$tied))
  expect_equal(nrow(no_ties), sum(!all_winners$tied))
  expect_error(room_winners("first"))
})
