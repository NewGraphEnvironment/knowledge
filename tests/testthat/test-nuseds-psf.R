# The Pacific Salmon Foundation's changes to NuSEDS and its unit crosswalk (#285); data-raw/nuseds_psf_compare.R writes
# the first and checks the second
tracked <- function(name) {
  f <- testthat::test_path("..", "..", "data", name)
  testthat::skip_if_not(file.exists(f), "data/ is not in the built package")
  f
}

test_that("each changed record has one row, a known action and a reason with its source", {
  x <- utils::read.csv(tracked("nuseds_psf_changes.csv"), colClasses = "character", na.strings = "")
  expect_named(x, c("act_id", "action", "species", "year", "pop_id", "gfe_id", "full_cu_in", "psf_pop_id", "psf_gfe_id",
                    "psf_full_cu_in", "own_max", "psf_max", "reason", "source"))
  expect_gt(nrow(x), 0)
  expect_false(anyNA(x$act_id) || anyDuplicated(x$act_id) > 0)
  expect_setequal(unique(x$action), c("removed", "moved", "changed", "absent", "unit_differs"))
  expect_true(all(x$species %in% c("Chinook", "Chum", "Coho", "Pink", "Sockeye")))
  # a reason the Foundation's code does not state is "unknown", and only that has no source
  expect_false(anyNA(x$reason))
  expect_identical(is.na(x$source), x$reason == "unknown")
  expect_match(x$source[!is.na(x$source)], "^1_nuseds_collation\\.rmd:[0-9]+$")
})

test_that("a row's columns agree with its action", {
  x <- utils::read.csv(tracked("nuseds_psf_changes.csv"), colClasses = "character", na.strings = "")
  gone <- x$action %in% c("removed", "absent")
  # what the Foundation did has a reason its code states; the 397 removals are what its own row counts say it dropped
  expect_identical(x$reason == "unknown", x$action %in% c("absent", "unit_differs"))
  expect_identical(sum(x$action == "removed"), 397L)
  expect_true(all(is.na(x$psf_pop_id) == gone))
  expect_true(all(is.na(x$psf_gfe_id) == gone))
  unit <- function(v) ifelse(is.na(v), "", sub("-0+", "-", v))
  same_place <- x$psf_pop_id == x$pop_id & x$psf_gfe_id == x$gfe_id & unit(x$psf_full_cu_in) == unit(x$full_cu_in)
  expect_false(any(same_place[x$action == "moved"]))
  expect_true(all(same_place[x$action == "changed"]))
  elsewhere <- x$psf_pop_id != x$pop_id | x$psf_gfe_id != x$gfe_id
  expect_false(any(elsewhere[x$action == "unit_differs"]))
  # an estimate is written only where it is not the record's own
  expect_true(all(!is.na(x$psf_max[x$action == "changed"])))
  expect_true(all(is.na(x$psf_max[gone])))
  expect_false(any(x$own_max == x$psf_max, na.rm = TRUE))
})

test_that("the crosswalk is the Foundation's file, byte for byte, and joins with leading zeros dropped", {
  f <- tracked("cu_du_decoder.csv")
  expect_identical(unname(tools::md5sum(f)), "ac3f8ae8fb0509efd9e227689361bca8")
  d <- utils::read.csv(f, colClasses = "character", check.names = FALSE)
  unit <- sub("-0+", "-", d$FULL_CU_IN)
  expect_identical(unique(d$du_number[which(unit == "CO-48")]), "CO05")
})
