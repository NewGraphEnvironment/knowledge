# data/tune/grade_reference.csv: the published run's reference rates, recovered by data-raw/grade_reference.R (#302).
# A promotion replaces the grade records, so each row is held to its key's record here and a promotion stales it.

root <- testthat::test_path("..", "..")
path <- file.path(root, "data/tune/grade_reference.csv")

test_that("there is one reference per key whose grades are published, each its record's", {
  skip_if_not(dir.exists(file.path(root, "data", "tune")), "no source-tree data/ (installed package)")
  ref <- utils::read.csv(path, colClasses = "character", na.strings = "")
  recs <- lapply(list.files(file.path(root, "data/tune"), "_grades_record\\.csv$", full.names = TRUE),
                 knw_grade_record_read)
  names(recs) <- vapply(recs, function(r) paste(r$species_code, r$stage, sep = "_"), character(1))
  graded <- names(recs)[vapply(recs, function(r) identical(r$grade_withheld, "FALSE"), logical(1))]
  expect_gt(length(graded), 0)
  expect_setequal(ref$key, graded)
  expect_false(anyDuplicated(ref$key) > 0)
  for (i in seq_len(nrow(ref))) {
    for (cl in c("species_code", "stage", "rule", "ref_edge", "tune_run", "run_uid", "evidence_md5", "grades_md5")) {
      expect_identical(ref[[cl]][i], recs[[ref$key[i]]][[cl]],
                       info = paste(ref$key[i], cl, "is not its record's: rerun data-raw/grade_reference.R"))
    }
  }
})

test_that("each reference is a rate inside what its table's rounding allows", {
  skip_if_not(dir.exists(file.path(root, "data", "tune")), "no source-tree data/ (installed package)")
  ref <- utils::read.csv(path)
  expect_true(all(ref$reference > 0 & ref$reference < 1))
  expect_true(all(ref$reference_lo <= ref$reference & ref$reference <= ref$reference_hi))
  # so tightly that the five-figure grades written from it cannot differ by more than their last figure
  expect_true(all((ref$reference_hi - ref$reference_lo) / ref$reference < 1e-5))
  expect_true(all(abs(ref$quantile_written - ref$reference) / ref$reference < 1e-4))
})
