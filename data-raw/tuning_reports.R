# WHY: one research page per tuned key, generated from the tracked tables (#211, #232), so a page's numbers cannot
#   drift from the tables they describe; and research/tuning/README.md, the table across every key.
# INPUT: data/tune/<key>_{summary,tune,honest,seeds,smoke,grades_record}.csv, data/compare/<key>_{compare,change,
#   checks}.csv, data/compare/compare.csv, data/thresholds.csv, data/life_history_timing.csv,
#   data/literature_evidence.csv, data/compare/floodplain.csv, whether vignettes/tuning-<page>.Rmd exists,
#   inst/method/{checks,settings,baselines}.csv, and research/tuning/blocks/ (a block
#   per page, <page>.yml, and _opening.md); the pins also hash R/tuning_report.R, R/checks_register.R and
#   R/rows_md5.R; a block may declare further sources, refused unless tracked. No database.
# OUTPUT: research/tuning/<species>_<stage>.md for each key asked, and research/tuning/README.md always. Nothing is
#   written unless every page renders and every block's expectations hold; a refusal names what failed.
# RUN: from the repo root, `Rscript data-raw/tuning_reports.R` (every key with a block) or
#   `KEYS=CH_rear Rscript data-raw/tuning_reports.R`. A promotion (scripts/0335) moves the tables and stales the
#   pages, which tests/testthat/test-tuning-report.R then fails on until this is run again.

pkgload::load_all(quiet = TRUE)
keys <- Sys.getenv("KEYS", "")
keys <- if (nzchar(keys)) strsplit(keys, ",", fixed = TRUE)[[1]] else NULL
out <- file.path("research", "tuning")
tmp <- tempfile("tuning_reports_")
written <- .knw_report_write(".", tmp, keys)
for (f in written) {
  dest <- file.path(out, basename(f))
  ok <- file.copy(f, dest, overwrite = TRUE)
  if (!ok) stop("could not write ", dest, call. = FALSE)
  message("wrote ", dest)
}
unlink(tmp, recursive = TRUE)
