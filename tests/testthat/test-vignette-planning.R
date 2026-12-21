# The planning-method article reads counts of the report-priority tables, saved by
# data-raw/vignette_planning.R in inst/vignette-data/planning_method.rds. These tests hold the
# bundle to the tracked tables it came from, check that its counts add up, and check that it
# names no crossing, stream or position (the report text's terms are open, inst/NOTICE.md).

vd <- function(f) system.file("vignette-data", f, package = "knowledge")
root <- testthat::test_path("..", "..")
has_src <- file.exists(file.path(root, "data", "priority_farmed_all.csv"))

test_that("the planning bundle ships with the package", {
  expect_true(nzchar(vd("planning_method.rds")))
})

test_that("every source and script the planning bundle came from is unchanged since it was saved", {
  skip_if_not(has_src, "no source-tree data/ (installed package)")
  x <- readRDS(vd("planning_method.rds"))
  # the two tables, the two scripts whose code it runs, and the bundle script itself
  expect_setequal(names(x$meta$md5), c("data/priority_farmed_all.csv", "data/rag_priorities.gpkg",
                                       "scripts/0161-priority-farm-reconcile.R", "scripts/0162-priority-spatialize.R",
                                       "data-raw/vignette_planning.R"))
  for (f in names(x$meta$md5)) {
    expect_identical(unname(tools::md5sum(file.path(root, f))), unname(x$meta$md5[[f]]),
                     info = paste(f, "changed. If only its bytes moved (QGIS rewrites a GeoPackage it opens), restore",
                                  "it with git checkout. If 0161 moved: where the change cannot alter the table 0161 writes",
                                  "nor the rules the article states of it (the skip, the matching ladder, a row's group),",
                                  "rerun only Rscript data-raw/vignette_planning.R; otherwise",
                                  "rerun scripts/0161 (its FARM_JSON input is not tracked), then the steps below. If",
                                  "0161's table or 0162 moved, rerun scripts/0162 with a database (its clip and stream",
                                  "snap need one), then Rscript data-raw/vignette_planning.R"))
  }
})

test_that("the planning bundle's counts add up", {
  x <- readRDS(vd("planning_method.rds"))
  n <- x$reports$rows
  expect_gt(n, 0)
  # each row has one outcome: matched by one method, tried and not matched, or never tried
  expect_identical(sum(x$outcomes$rows), n)
  expect_setequal(x$outcomes$outcome, c("external-ref", "normalized-ref", "pscis-id", "unmatched-crossing-table",
                                        "unmatched-other-table", "not-tried"))
  # each row is placed by one route or not placed
  expect_identical(sum(x$placed$sites) + x$unplaced, n)
  # each standout is placed by one route, and counts as one row, one crossing at most, one point at most
  expect_identical(sum(x$placed$standouts), x$standouts$rows)
  expect_identical(sum(x$standouts$by_priority$rows), x$standouts$rows)
  expect_true(all(x$placed$standout_points <= x$placed$standouts))
  expect_true(all(x$placed$standout_crossings <= x$placed$standouts))
  expect_identical(x$standouts$rows + x$standouts$candidates_not_placed, x$standouts$candidates)
  # each row's group is one of the groups
  expect_identical(sum(x$groups$rows), n)
  expect_identical(sum(x$groups$standouts), x$standouts$rows)
  # printed positions: read and not read
  p <- x$positions
  expect_identical(p$read + p$not_read, p$printed)
  expect_identical(p$read_zone_printed + p$read_zone_assumed, p$read)
  # every read field with no zone the code reads states one zone: 10, or another
  expect_identical(p$read_zone_unread_10 + p$read_other_zone, p$read_zone_assumed)
  # the match check
  k <- x$check
  expect_identical(k$near + k$far, k$compared)
  expect_true(k$near_100m <= k$near && k$far_20km <= k$far)
  expect_identical(k$compared + k$northing_first, k$matched_read)
  expect_identical(sum(k$far_by_method$rows), k$far)
  expect_identical(k$standouts_compared + k$standouts_not_compared, x$placed$standouts[x$placed$route == "pscis"])
  # the worked case
  expect_identical(sum(x$worked$by_group$rows), x$worked$rows)
})

test_that("the planning bundle names no crossing, stream or position", {
  x <- readRDS(vd("planning_method.rds"))
  body <- x[setdiff(names(x), "meta")]
  leaves <- unlist(body, use.names = FALSE)
  nums <- suppressWarnings(as.numeric(leaves[!is.na(leaves)]))
  nums <- nums[!is.na(nums)]
  # counts and whole kilometres only: no coordinate (a UTM value is over 100,000; a degree is fractional)
  expect_true(all(nums == round(nums)))
  expect_true(all(abs(nums) < 1e5))
  skip_if_not(has_src, "no source-tree data/ (installed package)")
  d <- utils::read.csv(file.path(root, "data", "priority_farmed_all.csv"), colClasses = "character")
  ids <- unique(c(d$report_crossing_id, d$pscis_crossing_id, d$pscis_stream_crossing_id, d$stream_name,
                  d$report_id))
  ids <- ids[!is.na(ids) & nzchar(trimws(ids))]
  chr <- rapply(body, function(v) v, classes = "character", how = "unlist")
  expect_false(any(chr %in% ids), info = paste(intersect(chr, ids), collapse = ", "))
})
