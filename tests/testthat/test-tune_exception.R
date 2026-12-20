# the near-a-river exception's evidence on a scored grid (#63): how far the best rule with no exception sits behind the
# best rule, in held-out deviance, with that rule's standard error of its difference from the best

test_that("the gap is the best exception-free rule's deviance less the best rule's, with its own SE", {
  tune <- data.frame(rule = c("a|Q3@D1000", "b|none", "c|none", "d|Q1@D500"), exc_q = c(3, NA, NA, 1),
                     dev_heldout = c(100, 130.5, 120.25, 101), se_diff = c(0, 12, 9.5, 3))
  g <- .knw_exception_gap(tune)
  expect_identical(g$rule_no_exception, "c|none")
  expect_equal(g$exception_gap, 20.25)
  expect_equal(g$exception_gap_se, 9.5)
})

test_that("a best rule with no exception reads 0, and a grid with no exception-free rule reads NA, not 0", {
  best_plain <- data.frame(rule = c("a|none", "b|Q3@D1000"), exc_q = c(NA, 3), dev_heldout = c(50, 52),
                           se_diff = c(0, 1))
  g <- .knw_exception_gap(best_plain)
  expect_identical(c(g$exception_gap, g$exception_gap_se), c(0, 0))
  all_exc <- data.frame(rule = c("a|Q3@D1000", "b|Q1@D500"), exc_q = c(3, 1), dev_heldout = c(50, 52),
                        se_diff = c(0, 1))
  g0 <- .knw_exception_gap(all_exc)
  expect_true(is.na(g0$exception_gap) && is.na(g0$exception_gap_se) && is.na(g0$rule_no_exception))
  expect_error(.knw_exception_gap(all_exc[0, ]), "no rule")
  expect_error(.knw_exception_gap(all_exc["rule"]), "exc_q")
})
