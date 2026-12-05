ledger_fx <- function(named = NULL, env = parent.frame()) {
  d <- withr::local_tempdir(.local_envir = env)
  l <- file.path(d, "logs"); dir.create(l)
  for (f in c("20261020_evidence_build_ledger.csv", "20261027_evidence_build_ledger.csv")) writeLines("kind,step,n,note", file.path(l, f))
  for (i in seq_along(c("CH_rear", "BT_rear"))) {
    k <- c("CH_rear", "BT_rear")[i]
    x <- data.frame(species_code = sub("_.*", "", k), stage = "rear")
    if (!is.null(named)) x$evidence_ledger <- named[i]
    utils::write.csv(x, file.path(d, paste0(k, "_summary.csv")), row.names = FALSE, na = "")
  }
  list(d = d, l = l)
}

test_that("the ledger the summaries name is taken over a newer one (#111)", {
  fx <- ledger_fx()
  old <- file.path(fx$l, "20261020_evidence_build_ledger.csv")
  fx2 <- ledger_fx(named = c(old, NA))
  expect_identical(knw_run_ledger(fx2$d, fx2$l), old)
})

test_that("tables from before the record take the newest ledger, as every reader did", {
  fx <- ledger_fx()
  expect_identical(basename(knw_run_ledger(fx$d, fx$l)), "20261027_evidence_build_ledger.csv")
})

test_that("two ledgers, a missing one, or none at all are refused", {
  fx <- ledger_fx()
  f <- file.path(fx$l, c("20261020_evidence_build_ledger.csv", "20261027_evidence_build_ledger.csv"))
  fx2 <- ledger_fx(named = f)
  expect_error(knw_run_ledger(fx2$d, fx2$l), "2 evidence builds")
  fx3 <- ledger_fx(named = c(file.path(fx$l, "nope.csv"), NA))
  expect_error(knw_run_ledger(fx3$d, fx3$l), "not on disk")
  unlink(list.files(fx$l, full.names = TRUE))
  expect_error(knw_run_ledger(fx$d, fx$l), "no evidence build ledger")
})

test_that("a build's ledger is named by its evidence directory, and found by it (#120)", {
  l <- withr::local_tempdir()
  # the default directory keeps the plain name the readers since #57 take; another directory is tagged outside it
  expect_identical(.knw_ledger_path("data/fdis/derived", "20261102", l), file.path(l, "20261102_evidence_build_ledger.csv"))
  expect_identical(.knw_ledger_path("./data/fdis/derived/", "20261102", l), file.path(l, "20261102_evidence_build_ledger.csv"))
  expect_identical(.knw_ledger_path(file.path(getwd(), "data/fdis/derived"), "20261102", l),
                   file.path(l, "20261102_evidence_build_ledger.csv"))
  expect_identical(basename(.knw_ledger_path("data/fdis/derived_zz415_minimal", "20261102", l)),
                   "20261102_evidence_build_ledger-derived_zz415_minimal.csv")
  expect_identical(basename(.knw_ledger_path("data/fdis/derived_zz415_minimal", "20261102", l, refused = TRUE)),
                   "20261102_evidence_build_refused-derived_zz415_minimal.csv")
  expect_error(.knw_ledger_path("data/fdis/derived zz", "20261102", l), "letters, digits")
  # two ledgers one day, tagged and plain, and an older plain one: each directory finds its own
  w <- function(f, dir) utils::write.csv(data.frame(kind = "info", step = "evidence_dir", n = 0, note = dir),
                                         file.path(l, f), row.names = FALSE)
  writeLines("kind,step,n,note", file.path(l, "20261027_evidence_build_ledger.csv"))   # before #120: no evidence_dir row
  w("20261102_evidence_build_ledger.csv", "data/fdis/derived")
  w("20261102_evidence_build_ledger-derived_zz415_minimal.csv", "data/fdis/derived_zz415_minimal")
  expect_identical(basename(.knw_evidence_ledger("data/fdis/derived", l)), "20261102_evidence_build_ledger.csv")
  expect_identical(basename(.knw_evidence_ledger("data/fdis/derived_zz415_minimal", l)),
                   "20261102_evidence_build_ledger-derived_zz415_minimal.csv")
  # the tagged ledger is outside the pattern knw_run_ledger() falls back to
  d <- withr::local_tempdir()
  expect_identical(basename(knw_run_ledger(d, l)), "20261102_evidence_build_ledger.csv")
  expect_error(.knw_evidence_ledger("data/fdis/derived_zz415_default", l), "no evidence build ledger for")
  # another directory of the same base name is refused
  expect_error(.knw_evidence_ledger("elsewhere/derived_zz415_minimal", l), "share a base name")
  unlink(file.path(l, "20261102_evidence_build_ledger.csv"))
  expect_identical(basename(.knw_evidence_ledger("data/fdis/derived", l)), "20261027_evidence_build_ledger.csv")
})

test_that("a path written into a tracked file is the repo's relative one, or under ~, never a home path (#120 review)", {
  expect_identical(.knw_path_rel("data/fdis/derived_x"), "data/fdis/derived_x")
  expect_identical(.knw_path_rel(file.path(getwd(), "data/fdis/derived_x/")), "data/fdis/derived_x")
  expect_identical(.knw_path_rel(file.path(path.expand("~"), "elsewhere", "derived")), "~/elsewhere/derived")
  expect_identical(.knw_path_rel("~/elsewhere/derived"), "~/elsewhere/derived")
  expect_identical(.knw_path_rel("/opt/x"), "/opt/x")
  # the default written as relative and given as absolute is one directory
  expect_identical(.knw_evidence_tag(.knw_path_rel(file.path(getwd(), "data/fdis/derived"))), "")
})

test_that("an evidence build's schema is the one its ledgers name for the link run in access_check.csv (#365)", {
  ev <- withr::local_tempdir()
  logs <- withr::local_tempdir()
  writeLines(c("species_code,km,run_uid", "BT,1.5,r1", "CH,2.5,r1"), file.path(ev, "access_check.csv"))
  led <- function(name, run, schema) {
    utils::write.csv(data.frame(kind = "info", step = c("link_run_uid", "settle_schema"), n = 0, note = c(run, schema)),
                     file.path(logs, name), row.names = FALSE)
  }
  led("20261101_evidence_build_ledger.csv", "r0", "fresh_default")
  led("20261102_evidence_build_ledger-derived_minimal.csv", "r1", "fresh_default_minimal")
  led("20261103_evidence_build_ledger-derived_second.csv", "r1", "fresh_default_minimal")
  s <- .knw_evidence_schema(ev, logs)
  expect_identical(as.character(s), "fresh_default_minimal")
  expect_identical(attr(s, "run_uid"), "r1")
  # two schemas named for the run, none, or a table naming two runs
  led("20261104_evidence_build_ledger-derived_other.csv", "r1", "fresh_default")
  expect_error(.knw_evidence_schema(ev, logs), "name 2 schemas for link run r1")
  writeLines(c("species_code,km,run_uid", "BT,1.5,r9"), file.path(ev, "access_check.csv"))
  expect_error(.knw_evidence_schema(ev, logs), "name 0 schemas for link run r9")
  writeLines(c("species_code,km,run_uid", "BT,1.5,r1", "CH,1,r0"), file.path(ev, "access_check.csv"))
  expect_error(.knw_evidence_schema(ev, logs), "names 2 link runs")
})

test_that("the schema is the one the ledger's build record names, where it differs from the settle log's (#365)", {
  ev <- withr::local_tempdir()
  logs <- withr::local_tempdir()
  writeLines(c("species_code,km,run_uid", "BT,1.5,r1"), file.path(ev, "access_check.csv"))
  utils::write.csv(data.frame(kind = "info", step = c("link_run_uid", "settle_schema", "build_record"), n = 0,
                              note = c("r1", "fresh_default",
                                       "build: schema fresh_default_20261017, run r1; flows f; walk w")),
                   file.path(logs, "20261027_evidence_build_ledger.csv"), row.names = FALSE)
  expect_identical(as.character(.knw_evidence_schema(ev, logs)), "fresh_default_20261017")
  # a build record of another run is not this build, whatever link_run_uid says
  writeLines(c("species_code,km,run_uid", "BT,1.5,r2"), file.path(ev, "access_check.csv"))
  expect_error(.knw_evidence_schema(ev, logs), "name 0 schemas for link run r2")
})
