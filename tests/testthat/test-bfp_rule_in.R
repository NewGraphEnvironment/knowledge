thr <- data.frame(rear_gradient_max = 0.05, rear_channel_width_min = 1.5, rear_channel_width_max = 9999,
                  rear_mad_min = 0.28, rear_mad_max = 100)
vis <- function(...) {
  d <- data.frame(wsg = "AAAA", edge_type = 1000L, segment_gradient = 0.02, cw_deploy = 2, mad_pick = 1)
  a <- list(...)
  n <- max(lengths(a), 1L)
  d <- d[rep(1L, n), , drop = FALSE]
  for (k in names(a)) d[[k]] <- a[[k]]
  rownames(d) <- NULL
  d
}
cw <- c(AAAA = "cw")
mad <- c(AAAA = "mad")

test_that("a cw group reads width at its floor inclusive, and its cap", {
  d <- vis(cw_deploy = c(1.49, 1.5, 9999, 10000))
  expect_identical(.bfp_rule_in(d, thr, cw), c(FALSE, TRUE, TRUE, FALSE))
})

test_that("a mad group reads MAD strictly above its floor and up to its cap inclusive", {
  d <- vis(mad_pick = c(0.28, 0.2800001, 100, 100.0001))
  expect_identical(.bfp_rule_in(d, thr, mad), c(FALSE, TRUE, TRUE, FALSE))
})

test_that("gradient up to its maximum passes, above it fails, in either method", {
  d <- vis(segment_gradient = c(0.05, 0.0500001))
  expect_identical(.bfp_rule_in(d, thr, cw), c(TRUE, FALSE))
  expect_identical(.bfp_rule_in(d, thr, mad), c(TRUE, FALSE))
})

test_that("a missing gradient, width or MAD fails its test, and nothing comes back NA", {
  d <- vis(segment_gradient = c(NA, 0.02, 0.02), cw_deploy = c(2, NA, 2), mad_pick = c(1, 1, NA))
  a <- .bfp_rule_in(d, thr, cw)
  b <- .bfp_rule_in(d, thr, mad)
  expect_identical(a, c(FALSE, FALSE, TRUE))
  expect_identical(b, c(FALSE, TRUE, FALSE))
  expect_false(anyNA(c(a, b)))
})

test_that("a group the method file does not list draws nothing", {
  d <- vis(wsg = c("AAAA", "BBBB"))
  expect_identical(.bfp_rule_in(d, thr, cw), c(TRUE, FALSE))
  expect_identical(.bfp_rule_in(d, thr, c(BBBB = "mad")), c(FALSE, TRUE))
})

test_that("each group reads its own method", {
  d <- vis(wsg = c("AAAA", "BBBB"), cw_deploy = c(1, 1), mad_pick = c(1, 1))
  expect_identical(.bfp_rule_in(d, thr, c(AAAA = "cw", BBBB = "mad")), c(FALSE, TRUE))
})

test_that("a visit off the stream edges is out", {
  d <- vis(edge_type = c(1000L, 1250L, 1100L, 2000L, 2300L))
  expect_identical(.bfp_rule_in(d, thr, cw), c(TRUE, FALSE, TRUE, TRUE, TRUE))
})

test_that("the first-order exception passes a narrow first-order stream off a large parent only where a width exists", {
  d <- vis(cw_deploy = c(1, 1, NA, 1, 1), stream_order = c(1L, 1L, 1L, 2L, 1L),
           stream_order_parent = c(5L, 4L, 6L, 5L, NA))
  cols <- c(grad = "segment_gradient", width = "cw_deploy", mad = "mad_pick", wsg = "wsg",
            order = "stream_order", order_parent = "stream_order_parent")
  expect_identical(.bfp_rule_in(d, thr, cw, cols = cols), c(TRUE, FALSE, FALSE, FALSE, FALSE))
  # with no parent order given, the exception is not read
  expect_identical(.bfp_rule_in(d, thr, cw), rep(FALSE, 5))
})

test_that("the set and the method are checked", {
  expect_error(.bfp_rule_in(vis(), thr[0, ], cw), "one row")
  expect_error(.bfp_rule_in(vis(), thr, c(AAAA = "width")), "cw or mad")
  expect_error(.bfp_rule_in(vis(), thr, "cw"), "named")
  expect_error(.bfp_rule_in(vis(), thr[, -1], cw), "rear_gradient_max")
})
