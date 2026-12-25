#' The evidence ledger a set of tuning tables was scored on
#'
#' `scripts/0310` writes one ledger per evidence build into
#' `scripts/logs/habitat/`, so a build checked but not promoted (#111) leaves a
#' newer ledger than the published tables'. Since #111 each summary names the
#' ledger its run read (`evidence_ledger`); this returns it, so `scripts/0325`,
#' `scripts/0330` and the methodology bundle read the published run's build,
#' not the newest on disk. Tables from before the record fall back to the
#' newest ledger, which is what every reader took until then.
#'
#' @param tune_dir the directory of `<key>_summary.csv` tables (not recursed).
#' @param log_dir where the ledgers live.
#' @return `character(1)` the ledger's path.
#' @export
#' @examples
#' d <- tempfile(); dir.create(d); dir.create(l <- file.path(d, "logs"))
#' for (f in c("20261020", "20261027")) {
#'   writeLines("kind,step,n,note", file.path(l, paste0(f, "_evidence_build_ledger.csv")))
#' }
#' utils::write.csv(data.frame(species_code = "CH", stage = "rear",
#'                             evidence_ledger = file.path(l, "20261020_evidence_build_ledger.csv")),
#'                  file.path(d, "CH_rear_summary.csv"), row.names = FALSE)
#' basename(knw_run_ledger(d, l))   # the run's, not the newest
knw_run_ledger <- function(tune_dir, log_dir = "scripts/logs/habitat") {
  chk::chk_dir(tune_dir)
  files <- list.files(tune_dir, "_summary\\.csv$", full.names = TRUE)
  named <- unlist(lapply(files, function(f) {
    x <- utils::read.csv(f, colClasses = "character", na.strings = "")
    if ("evidence_ledger" %in% names(x)) x$evidence_ledger else NA_character_
  }))
  named <- unique(stats::na.omit(named))
  if (length(named) > 1) stop(tune_dir, "'s tables were scored on ", length(named), " evidence builds: ",
                              paste(named, collapse = ", "), call. = FALSE)
  if (length(named) == 1) {
    if (!file.exists(named)) stop("the ledger ", named, " the tables name is not on disk", call. = FALSE)
    return(named)
  }
  newest <- sort(list.files(log_dir, "_evidence_build_ledger\\.csv$", full.names = TRUE), decreasing = TRUE)[1]
  if (is.na(newest)) stop("no evidence build ledger in ", log_dir, ": run scripts/0310 first", call. = FALSE)
  newest
}

# ---- a build's evidence directory and its ledger (#120) -------------------------------------------------------------
# scripts/0310 writes one evidence build into EVIDENCE_DIR (default data/fdis/derived). The default directory's ledger
# keeps the plain name every reader since #57 takes (<date>_evidence_build_ledger.csv, knw_run_ledger()'s fallback); any
# other directory tags its ledger with the directory's base name (<date>_evidence_build_ledger-<base>.csv), outside
# that pattern, as a refused run's <date>_evidence_build_refused.csv is, so a test build never becomes the ledger a
# default reader takes. The ledger names its directory in an `evidence_dir` info row, which the finder holds it to.
.knw_evidence_dir_default <- "data/fdis/derived"

# a directory as an absolute path with no `.`, doubled or trailing separators, without resolving links, so the default
# given as `data/fdis/derived`, `./data/fdis/derived/` or its absolute path is one directory
.knw_path_key <- function(x) {
  x <- path.expand(x)
  if (!startsWith(x, "/")) x <- file.path(getwd(), x)
  x <- gsub("/+", "/", x)
  while (grepl("/\\./", x)) x <- gsub("/\\./", "/", x)
  sub("(.)/(\\.)?$", "\\1", x)
}

# whether two paths name one directory, however each is spelled (a trailing separator, `..`, a link, another case on a
# disk that ignores it): normalizePath() asks the filesystem. A path that does not exist is compared as spelled
.knw_same_dir <- function(a, b) {
  key <- function(x) .knw_path_key(normalizePath(.knw_path_key(x), mustWork = FALSE))
  identical(key(a), key(b))
}

# a path as it is written into a ledger, a summary or a log, all of which become tracked files: relative to the working
# directory (the repo root) when it lies inside it, else with the home directory as `~`, so no home path is published
.knw_path_rel <- function(x) {
  k <- .knw_path_key(x)
  root <- paste0(.knw_path_key(getwd()), "/")
  if (startsWith(k, root)) return(substring(k, nchar(root) + 1L))
  home <- .knw_path_key(path.expand("~"))
  if (identical(k, home) || startsWith(k, paste0(home, "/"))) return(paste0("~", substring(k, nchar(home) + 1L)))
  k
}

# "" for the default directory, else "-<base name>"
.knw_evidence_tag <- function(evidence_dir) {
  chk::chk_string(evidence_dir)
  if (identical(.knw_path_key(evidence_dir), .knw_path_key(.knw_evidence_dir_default))) return("")
  tag <- basename(evidence_dir)
  if (!grepl("^[A-Za-z0-9][A-Za-z0-9_.]*$", tag)) {
    stop("an evidence directory's base name tags its ledger, so it takes letters, digits, `_` and `.` only: ",
         evidence_dir, call. = FALSE)
  }
  paste0("-", tag)
}

# the ledger 0310 writes for a directory on a day, or its refused twin
.knw_ledger_path <- function(evidence_dir, stamp, log_dir = "scripts/logs/habitat", refused = FALSE) {
  file.path(log_dir, paste0(stamp, if (refused) "_evidence_build_refused" else "_evidence_build_ledger",
                            .knw_evidence_tag(evidence_dir), ".csv"))
}

# the newest ledger written for a directory: what 0320 and the checks read when they score a build
.knw_evidence_ledger <- function(evidence_dir = .knw_evidence_dir_default, log_dir = "scripts/logs/habitat") {
  tag <- .knw_evidence_tag(evidence_dir)
  pat <- paste0("^[0-9]{8}_evidence_build_ledger", gsub(".", "\\.", tag, fixed = TRUE), "\\.csv$")
  f <- sort(list.files(log_dir, pat, full.names = TRUE), decreasing = TRUE)[1]
  if (is.na(f)) {
    stop("no evidence build ledger for ", evidence_dir, " in ", log_dir, ": run EVIDENCE_DIR=", evidence_dir,
         " scripts/0310 first", call. = FALSE)
  }
  led <- utils::read.csv(f, colClasses = "character", na.strings = "")
  named <- led$note[led$step %in% "evidence_dir"]
  # a ledger from before #120 names no directory: it was the default's
  if (length(named) > 1 || (length(named) == 1 && !identical(.knw_path_key(named), .knw_path_key(evidence_dir)))) {
    stop("the ledger ", f, " was written for ", paste(named, collapse = ", "), ", not ", evidence_dir,
         ": two evidence directories share a base name", call. = FALSE)
  }
  f
}

# The link schema an evidence build was built on, read from the build itself (review of #365, rounds 1 and 2): 0310
# writes the build's link run on every row of access_check.csv, and each ledger since 2026-10-27 records the schema it
# read and that schema's run in its `build_record` line ("build: schema <s>, run <r>; ..."), which can differ from the
# settle log's schema (0310 takes SCHEMA apart from SETTLE); a ledger without the line is read by `settle_schema` and
# `link_run_uid`. Exactly one schema must be named for the run, or it stops. The name is the one at the build; a schema
# renamed since keeps its run, which a reader holds a database schema to
.knw_evidence_schema <- function(evidence_dir = .knw_evidence_dir_default, log_dir = "scripts/logs/habitat") {
  f <- file.path(evidence_dir, "access_check.csv")
  if (!file.exists(f)) stop(evidence_dir, " lacks access_check.csv, which names the build's link run", call. = FALSE)
  run <- unique(utils::read.csv(f, colClasses = "character", na.strings = "", check.names = FALSE,
                                encoding = "UTF-8")$run_uid)
  if (length(run) != 1L || is.na(run)) stop(f, " names ", length(run), " link runs, not one", call. = FALSE)
  schemas <- character()
  for (l in list.files(log_dir, "_evidence_build_ledger.*[.]csv$", full.names = TRUE)) {
    led <- utils::read.csv(l, colClasses = "character", na.strings = "")
    br <- led$note[led$step %in% "build_record"]
    m <- if (length(br) == 1L) regmatches(br, regexec("^build: schema ([a-z0-9_]+), run ([^;]+);", br))[[1]] else NULL
    if (length(m) == 3L) {
      if (identical(m[3], run)) schemas <- c(schemas, m[2])
    } else if (identical(led$note[led$step %in% "link_run_uid"], run)) {
      schemas <- c(schemas, led$note[led$step %in% "settle_schema"])
    }
  }
  schemas <- unique(stats::na.omit(schemas))
  if (length(schemas) != 1L) {
    stop("the evidence ledgers in ", log_dir, " name ", length(schemas), " schemas for link run ", run, " (",
         paste(schemas, collapse = ", "), "), not one", call. = FALSE)
  }
  structure(schemas, run_uid = run)
}

# ---- a store script's log (#419) ------------------------------------------------------------------------------------
# A store script's log is committed as written, so LOG=<path> has the script write it: it runs itself once more with LOG
# unset, reads the child's stdout and stderr as one stream (a process the child starts writes there too, past any R
# connection) and writes the text sanitized. The home directory becomes `~`, duckdb's per-session notice is dropped, and
# a line still holding a home or per-user temp path refuses the whole log, keeping the raw output.

# duckdb's notice, printed once per connection: eight lines, dropped only when all eight are there in order. cli writes
# `i` and `*` for its two symbols in a locale without them.
.knw_log_notice <- c(
  "^duckdb keeps downloaded extensions and secrets in a temporary directory:$",
  "^(\u2139|i) .*/duckdb$",
  "^This is removed when the R session ends\\.$",
  "^(\u2022|\\*) Extensions are re-downloaded each session\\.$",
  "^(\u2022|\\*) Secrets are lost\\.$",
  "^(\u2139|i) Run duckdb\\(shared_home = TRUE\\) ",
  "^(\u2139|i) Run duckdb\\(shared_home = FALSE\\) ",
  "^(\u2139|i) See \\?duckdb_storage for details and alternatives\\.$"
)

# the home directory as given and as normalizePath() writes it, longest first
.knw_log_homes <- function(home) {
  chk::chk_string(home)
  h <- sub("/+$", "", c(path.expand(home), normalizePath(home, mustWork = FALSE)))
  if (any(!nzchar(h))) stop("the home directory is empty or the root, so no log can be cleaned of it", call. = FALSE)
  unique(h[order(-nchar(h))])
}

# a home path ends where the next character cannot continue a file name
.knw_log_home_end <- "(?![A-Za-z0-9_-]|\\.[A-Za-z0-9_-])"

# every home path as `~`, and one a table or a warning cut short after the start of the account's name
.knw_log_tilde <- function(lines, homes) {
  for (h in homes) {
    lines <- gsub(paste0("(?<![A-Za-z0-9._-])\\Q", h, "\\E", .knw_log_home_end), "~", lines,
                  perl = TRUE, useBytes = TRUE)
    # `...` can end a whole home path, which the line above has taken, so what is left here was cut
    first <- nchar(dirname(h)) + 2L
    for (k in rev(seq_len(nchar(h) - 1L))) {
      if (k < first) break
      lines <- gsub(paste0("(?<![A-Za-z0-9._-])\\Q", substr(h, 1L, k), "\\E(?=\u2026|\\.\\.\\.| \\[\\.\\.\\.)"), "~",
                    lines, perl = TRUE, useBytes = TRUE)
    }
  }
  lines
}

# which lines still hold a path that names a person or a machine's session: this home anywhere, any other account's home
# written as a path (a URL's /home/ is not one), a per-user temp directory (a session's scratch under /tmp among them),
# and a home written with dashes for its slashes, as a directory named for a working directory is
.knw_log_leaks <- function(lines, home = path.expand("~")) {
  leak <- grepl("(^|[\\s\"'`(=:<\\[]|file://)(/Users|/home)/[^/\\s\"']+", lines, perl = TRUE, useBytes = TRUE) |
    grepl("/var/folders/|/private/var/|/tmp/claude-[0-9]|/-(Users|home)-", lines, useBytes = TRUE)
  for (h in .knw_log_homes(home)) {
    leak <- leak | grepl(paste0("\\Q", h, "\\E", .knw_log_home_end), lines, perl = TRUE, useBytes = TRUE)
  }
  leak
}

# the lines of a log as they can be committed; stops, naming the line and no path, where they cannot
.knw_log_sanitize <- function(lines, home = path.expand("~")) {
  homes <- .knw_log_homes(home)
  keep <- rep(TRUE, length(lines))
  for (i in grep(.knw_log_notice[1], lines, useBytes = TRUE)) {
    block <- i + seq_along(.knw_log_notice) - 1L
    whole <- max(block) <= length(lines) &&
      all(mapply(grepl, .knw_log_notice, lines[block], MoreArgs = list(useBytes = TRUE)))
    if (!whole) stop("duckdb's notice is cut short at line ", i, call. = FALSE)
    keep[block] <- FALSE
  }
  out <- .knw_log_tilde(lines, homes)
  bad <- which(keep & .knw_log_leaks(out, home))
  if (length(bad)) stop("a home or per-user temp path survives at line ", paste(bad, collapse = ", "), call. = FALSE)
  out[keep]
}

# with LOG=<path>, run the calling Rscript again without it, write its output to <path> sanitized, and quit with the
# child's status; without LOG, return and let the script run. A refused log leaves no file at <path>.
.knw_log_relaunch <- function(log = Sys.getenv("LOG")) {
  if (!nzchar(log)) return(invisible(FALSE))
  script <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
  if (length(script) != 1) stop("LOG= needs the script run with Rscript, as in its header", call. = FALSE)
  script <- gsub("~+~", " ", script, fixed = TRUE)   # how Rscript writes a space
  # both refused before the run, which can take hours
  if (file.exists(log)) stop(log, " exists: a log is never overwritten, so name another", call. = FALSE)
  if (!dir.exists(dirname(log))) stop("no directory ", dirname(log), " for the log", call. = FALSE)
  homes <- .knw_log_homes(path.expand("~"))
  # beside R's session tempdir, which R removes on exit, so a refused run's output outlives it
  raw <- tempfile(paste0("knw_log_raw_", basename(log), "_"), tmpdir = dirname(tempdir()))
  Sys.unsetenv("LOG")
  cmd <- paste(c(shQuote(c(file.path(R.home("bin"), "Rscript"), script, commandArgs(TRUE))), "2>&1"), collapse = " ")
  out <- file(raw, "wb")
  con <- pipe(cmd, "r")
  while (length(line <- readLines(con, n = 1L, warn = FALSE, skipNul = TRUE))) {
    writeLines(line, out, useBytes = TRUE)
    flush(out)
    # the console follows the run, without the notice and with `~`; the file is what gets checked
    if (!any(vapply(.knw_log_notice, grepl, logical(1), x = line, useBytes = TRUE))) {
      cat(.knw_log_tilde(line, homes), "\n", sep = "")
    }
  }
  close(out)
  st <- close(con)   # the raw wait status
  st <- if (is.null(st) || st == 0L) 0L else if (st >= 256L) st %/% 256L else st + 128L
  clean <- tryCatch(.knw_log_sanitize(readLines(raw, warn = FALSE)), error = function(e) e)
  if (inherits(clean, "error")) {
    message("no log written to ", log, ": ", conditionMessage(clean), "; raw output: ", raw)
    quit(save = "no", status = if (st == 0L) 1L else st)
  }
  part <- paste0(log, ".part")
  writeLines(clean, part, useBytes = TRUE)
  if (!file.rename(part, log)) stop("could not move ", part, " to ", log, call. = FALSE)
  message("log written: ", log, "; raw output: ", raw)
  quit(save = "no", status = st)
}
