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

# ---- a store script's log (#419) ------------------------------------------------------------------------------------
# A log is committed, so it carries no home path, no per-user temp path and no duckdb notice. Fixtures use a made-up
# home, never a real one: the public sweep reads this file.
fake_home <- "/home/example"

# the eight lines duckdb prints once per connection; `ascii` as cli writes them in a C locale
notice <- function(dir = "/tmp/RtmpAb12Cd", ascii = FALSE) {
  info <- if (ascii) "i" else "ℹ"
  dot <- if (ascii) "*" else "•"
  c("duckdb keeps downloaded extensions and secrets in a temporary directory:",
    paste0(info, " ", dir, "/duckdb"),
    "This is removed when the R session ends.",
    paste(dot, "Extensions are re-downloaded each session."),
    paste(dot, "Secrets are lost."),
    paste(info, "Run duckdb(shared_home = TRUE) (or create ~/.duckdb) to keep them (suitable for most users)."),
    paste(info, "Run duckdb(shared_home = FALSE) to accept the temporary directory (and silence this message)."),
    paste(info, "See ?duckdb_storage for details and alternatives."))
}
per_user_tmp <- "/var/folders/ab/xyz123/T//Rtmp9/duckdb"

test_that("a log's home paths are written as ~, only at a path boundary (#419)", {
  got <- .knw_log_sanitize(c(paste0(fake_home, "/Zotero/storage/ABCD1234/a.pdf   key"),
                             paste0("store at '", fake_home, "', read from ", fake_home, "."),
                             "data/rag/coho.duckdb: 55 document-item rows"), home = fake_home)
  expect_identical(got, c("~/Zotero/storage/ABCD1234/a.pdf   key", "store at '~', read from ~.",
                          "data/rag/coho.duckdb: 55 document-item rows"))
  # /home/example is not /home/examples, and is not rewritten inside a longer path: both are refused, not mangled
  expect_error(.knw_log_sanitize(c("a", paste0(fake_home, "s/x.pdf")), home = fake_home), "line 2")
  expect_error(.knw_log_sanitize(paste0("/Volumes/Data", fake_home, "/x.pdf"), home = fake_home), "line 1")
})

test_that("a home path a table cut short is rewritten too (#419)", {
  got <- .knw_log_sanitize(c("1 key /home/exa…     2204", "2 key /ho…     7060", "3 /home/e... [... truncated]"),
                           home = fake_home)
  expect_identical(lapply(got, charToRaw),
                   lapply(c("1 key ~…     2204", "2 key /ho…     7060", "3 ~... [... truncated]"), charToRaw))
})

test_that("every copy of duckdb's notice is dropped, whole, and nothing else (#419)", {
  keep <- c("6 of 61 members left out:", "  5K2QTAN5  peterson1982  (no live PDF)", "")
  x <- c(notice(), keep[1], notice(per_user_tmp), keep[2], notice(ascii = TRUE), keep[3])
  expect_identical(.knw_log_sanitize(x, home = fake_home), keep)
  expect_identical(.knw_log_sanitize(keep, home = fake_home), keep)
  # a real committed log holds the block this is modelled on
  real <- testthat::test_path("..", "..", "scripts", "logs", "rag", "20261215_0150_395_check_coho.log")
  skip_if_not(file.exists(real), "no source-tree scripts/logs/ (installed package)")
  lines <- readLines(real, warn = FALSE, encoding = "UTF-8")
  got <- .knw_log_sanitize(lines, home = fake_home)
  expect_identical(length(lines) - length(got), 8L * sum(lines == notice()[1]))
  expect_false(any(got %in% notice()[-2]))
})

test_that("a notice cut short is refused, and does not swallow what follows (#419)", {
  expect_error(.knw_log_sanitize(c("a", notice()[1:7], "the next line"), home = fake_home), "line 2")
  expect_error(.knw_log_sanitize(notice()[1:3], home = fake_home), "line 1")
})

test_that("a per-user temp path or another home that survives is refused by line number (#419)", {
  expect_error(.knw_log_sanitize(c("a", "b", paste0("wrote ", per_user_tmp)), home = fake_home), "line 3")
  expect_error(.knw_log_sanitize("wrote /private/var/folders/ab/T/x", home = fake_home), "line 1")
  expect_error(.knw_log_sanitize("Skipping missing file /home/someone/a.pdf", home = fake_home), "line 1")
  # a session's scratch directory under /tmp, and a home written with dashes for its slashes
  expect_error(.knw_log_sanitize("read /private/tmp/claude-1000/x/scratchpad/a.pdf", home = fake_home), "line 1")
  expect_error(.knw_log_sanitize("read /tmp/claude-1000/x/a.pdf", home = fake_home), "line 1")
  expect_error(.knw_log_sanitize("read ~/.claude/projects/-home-example-repo-x/a.jsonl", home = fake_home), "line 1")
  words <- "see the in-home-range study and data/re-Users-guide.pdf"
  expect_identical(.knw_log_sanitize(words, home = fake_home), words)
  # the message names no path
  err <- tryCatch(.knw_log_sanitize(paste0("wrote ", per_user_tmp), home = fake_home), error = conditionMessage)
  expect_false(grepl("var/folders", err))
  # a URL with a /home/ segment is not a home path
  url <- "see https://www.example.org/en/home/about"
  expect_identical(.knw_log_sanitize(url, home = fake_home), url)
})

test_that("a home of nothing or the root is refused (#419)", {
  expect_error(.knw_log_sanitize("a", home = ""), "home")
  expect_error(.knw_log_sanitize("a", home = "/"), "home")
})

# run a stub script the way a store script runs, with LOG= set; returns the exit status and the console text
log_run <- function(body, log, env = parent.frame()) {
  src <- testthat::test_path("..", "..", "R", "run_ledger.R")
  skip_if_not(file.exists(src), "no source-tree R/ (installed package)")
  d <- withr::local_tempdir(.local_envir = env)
  # neither the stub nor its relaunch reads this machine's startup files, which may print
  withr::local_envvar(R_PROFILE_USER = "/dev/null", R_ENVIRON_USER = "/dev/null")
  stub <- file.path(d, "stub.R")
  writeLines(c(sprintf("source(%s)", deparse(normalizePath(src))), ".knw_log_relaunch()", body), stub)
  out <- suppressWarnings(system2(file.path(R.home("bin"), "Rscript"), c("--vanilla", shQuote(stub)),
                                  stdout = TRUE, stderr = TRUE, env = paste0("LOG=", shQuote(log))))
  list(status = if (is.null(attr(out, "status"))) 0L else attr(out, "status"), out = out,
       raw = sub(".*raw output: ", "", grep("raw output: ", out, value = TRUE)))
}

test_that("LOG= writes the whole run's output, both streams and a child process's, sanitized (#419)", {
  d <- withr::local_tempdir()
  log <- file.path(d, "run.log")
  body <- c(sprintf("message(paste(%s, collapse = '\\n'))", paste(deparse(notice(ascii = TRUE)), collapse = "")),
            "cat('stored at', file.path(path.expand('~'), 'x.pdf'), '\\n')",
            "invisible(system2('sh', c('-c', shQuote('echo from-a-child >&2'))))",
            "message('LOG is [', Sys.getenv('LOG'), ']')",
            "quit(status = 3)")
  r <- log_run(body, log)
  expect_identical(as.integer(r$status), 3L)
  expect_identical(readLines(log), c("stored at ~/x.pdf ", "from-a-child", "LOG is []"))
  expect_true(all(readLines(log) %in% r$out))
  expect_length(r$raw, 1L)
  expect_true(any(grepl(path.expand("~"), readLines(r$raw), fixed = TRUE)))
  unlink(r$raw)
  # a log is never overwritten, and the script's body does not run
  again <- log_run(sprintf("file.create(%s)", deparse(file.path(d, "ran"))), log)
  expect_false(again$status == 0L)
  expect_false(file.exists(file.path(d, "ran")))
  expect_identical(readLines(log)[1], "stored at ~/x.pdf ")
})

test_that("output that cannot be cleaned writes no log, keeps the raw file and exits non-zero (#419)", {
  d <- withr::local_tempdir()
  log <- file.path(d, "run.log")
  r <- log_run(sprintf("cat('line one', 'wrote %s', sep = '\\n')", per_user_tmp), log)
  expect_false(r$status == 0L)
  expect_false(file.exists(log))
  expect_identical(list.files(d), character(0))
  expect_true(any(grepl("line 2", r$out)))
  expect_length(r$raw, 1L)
  expect_identical(readLines(r$raw), c("line one", paste("wrote", per_user_tmp)))
  unlink(r$raw)
})

# the files under a log directory, dated `since` or later, that hold a home or per-user temp path
leaky_logs <- function(dir, since = 20261016) {
  files <- list.files(dir, "^[0-9]{8}_", full.names = TRUE)
  files <- files[as.integer(substr(basename(files), 1, 8)) >= since]
  basename(files[vapply(files, function(f) any(.knw_log_leaks(readLines(f, warn = FALSE))), logical(1))])
}

test_that("the guard names a leaky log and passes a clean one (#419)", {
  d <- withr::local_tempdir()
  writeLines(c("a", paste0("ℹ ", per_user_tmp)), file.path(d, "20261215_leaky.log"))
  writeLines("wrote /home/someone/a.pdf", file.path(d, "20261216_other_home.txt"))
  writeLines(c("data/rag/coho.duckdb", "~/Zotero"), file.path(d, "20261215_clean.log"))
  writeLines(paste0("ℹ ", per_user_tmp), file.path(d, "20261015_before.log"))
  expect_identical(leaky_logs(d), c("20261215_leaky.log", "20261216_other_home.txt"))
})

test_that("no committed store log from 20261016 on holds a home or per-user temp path (#419)", {
  dir <- testthat::test_path("..", "..", "scripts", "logs", "rag")
  skip_if_not(dir.exists(dir), "no source-tree scripts/logs/ (installed package)")
  expect_identical(leaky_logs(dir), character(0))
})

test_that("two spellings of one directory are one directory (#512)", {
  d <- withr::local_tempdir()
  dir.create(file.path(d, "a"))
  dir.create(file.path(d, "b"))
  a <- file.path(d, "a")
  expect_true(.knw_same_dir(a, paste0(a, "/")))
  expect_true(.knw_same_dir(a, file.path(d, "b", "..", "a")))
  file.symlink(a, file.path(d, "link"))
  expect_true(.knw_same_dir(a, file.path(d, "link")))
  expect_false(.knw_same_dir(a, file.path(d, "b")))
  # neither exists: compared as spelled, a trailing separator aside
  expect_true(.knw_same_dir(file.path(d, "x"), file.path(d, "x/")))
  expect_false(.knw_same_dir(file.path(d, "x"), file.path(d, "y")))
})
