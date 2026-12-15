# data-raw/fiss_seen_check.R
# ---------------------------------------------------------------------------
# What move 43 changes in the workbook outputs (#405: #402, #403), held to the tables they write.
#
# Two stages, each run from the repo root after the scripts it checks:
#   STAGE=baseline  after 0220 (every group), 0225 and 0250 rerun on the code before the fixes: the rerun reproduces
#                   the tracked tables at BASE. CSVs byte-identical, bar the row of each group's fiss_xls_reconcile.csv
#                   that names the database (`clip_polygon_source`, the clip's current_database()); GeoPackages equal by
#                   content (attributes and geometry), since 0220 stamps gpkg_contents.last_change from the clock.
#   STAGE=rerun     (the default) after the fixed 0220, 0225, 0250, data-raw/workbook_bcfishobs_class.R and
#                   data-raw/grayling_workbook_use.R: written in the second part of the move.
#
# INPUT:  the tracked tables (0220, 0225, 0250, the class and grayling scripts) and the same files at BASE from git.
#         No database.
# OUTPUT: scripts/logs/fdis/<yyyymmdd>_fiss_seen[-<stage>][-<n>].txt
# RUN:    STAGE=baseline Rscript data-raw/fiss_seen_check.R
#         Rscript data-raw/fiss_seen_check.R
# ---------------------------------------------------------------------------
suppressMessages({
  library(dplyr)
  library(readr)
})
pkgload::load_all(quiet = TRUE)
options(warn = 1, width = 200)
sf::sf_use_s2(FALSE)

base <- Sys.getenv("BASE", "fd3ece4f8757ad2b02450eb8b55ab9256c985bf4")   # origin/main when move 43 branched
stage <- Sys.getenv("STAGE", "rerun")
stopifnot("STAGE is baseline or rerun" = stage %in% c("baseline", "rerun"))
wsgs <- c("cotr", "lnth", "pine", "unth", "upce")
# named on the clock the log stamps inside it, UTC
log_name <- paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_fiss_seen", if (stage == "baseline") "-baseline",
                   ".txt")
path_log <- .knw_free_path(file.path("scripts/logs/fdis", log_name))
log_lines <- character()
say <- function(...) {
  x <- sprintf(...)
  message(x)
  log_lines <<- c(log_lines, x)
}
tbl <- function(d) {
  x <- utils::capture.output(print(as.data.frame(d), row.names = FALSE))
  message(paste(x, collapse = "\n"))
  log_lines <<- c(log_lines, x)
}
fail <- character()
check <- function(ok, what) {
  say("  %s %s", if (isTRUE(ok)) "ok  " else "FAIL", what)
  if (!isTRUE(ok)) fail <<- c(fail, what)
}
git_out <- function(args) {
  out <- suppressWarnings(system2("git", args, stdout = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(args, collapse = " "), " failed", call. = FALSE)
  out
}
# a file at BASE, written to a temporary file so its bytes are read as they are stored
at_base <- function(f) {
  tmp <- tempfile(fileext = paste0(".", tools::file_ext(f)))
  st <- system2("git", c("show", paste0(base, ":", f)), stdout = tmp)
  if (!identical(st, 0L)) stop("git show ", base, ":", f, " failed", call. = FALSE)
  tmp
}
same_bytes <- function(f) identical(unname(tools::md5sum(f)), unname(tools::md5sum(at_base(f))))
rd <- function(f) read_csv(f, col_types = cols(.default = "c"), na = character(), show_col_types = FALSE)
gpkg_tab <- function(f) {
  x <- sf::st_read(f, quiet = TRUE)
  g <- sf::st_as_binary(sf::st_geometry(x), endian = "little")
  d <- sf::st_drop_geometry(x)
  # each value on its own: format() pads a column to common decimals, so one fractional value would move them all
  d[] <- lapply(d, function(v) ifelse(is.na(v), NA_character_, as.character(v)))
  d$geom_wkb <- vapply(g, function(b) paste(as.character(b), collapse = ""), character(1))
  tibble::as_tibble(d)
}
say("Move 43's workbook outputs (#405), stage %s, %s; knowledge %s, against BASE %s", stage,
    format(Sys.time(), "%Y-%m-%d %H:%M UTC", tz = "UTC"),
    paste0(substr(git_out(c("rev-parse", "HEAD")), 1, 8),
           # the code and tracked tables it reads, untracked files counted: load_all() sources a new file under R/
           # (data/'s ignored caches do not show); a rerun is checked before its tables are committed, so a dirty data/
           # is expected there and says which tables the log describes
           if (length(git_out(c("status", "--porcelain", "--untracked-files=all", "--", "R", "data",
                                "data-raw/fiss_seen_check.R")))) {
             " with uncommitted changes to the code or tables it reads"
           } else {
             ""
           }),
    substr(base, 1, 8))

group_files <- c("fiss_sites_%s_all.csv", "fiss_sites_%s.csv", "fiss_step2_fishcoll_%s.csv", "fiss_step3_fish_%s.csv",
                 "fiss_xls_parse_log.csv")
group_csv <- function(w) file.path("data", w, sprintf(group_files, w))
evidence_csv <- c("data/fiss_evidence.csv", "data/fiss_fdis_overlap.csv", "data/fiss_stage_vs_class.csv",
                  "data/fiss_evidence_reconcile.csv", "data/fiss_site_species.csv")
db_rows <- "clip_polygon_source"
gpkgs <- function() c(file.path("data", wsgs, paste0("fiss_sites_", wsgs, ".gpkg")), "data/nfc.gpkg",
                      "data/nfc_coverage.gpkg")

# ---- STAGE=baseline ----------------------------------------------------------------------
if (stage == "baseline") {
  say("")
  say("The rerun on the code before the fixes against the tracked tables at BASE")
  for (f in c(unlist(lapply(wsgs, group_csv)), evidence_csv)) {
    check(file.exists(f) && same_bytes(f), paste("byte-identical:", f))
  }
  for (w in wsgs) {
    f <- file.path("data", w, "fiss_xls_reconcile.csv")
    o <- rd(at_base(f))
    n <- rd(f)
    check(identical(o[!o$check %in% db_rows, ], n[!n$check %in% db_rows, ]) && setequal(o$check, n$check),
          paste("identical but the database row:", f))
    say("    %s: %s", f, paste(sprintf("%s %s -> %s", n$check[n$check %in% db_rows],
                                       o$actual[match(n$check[n$check %in% db_rows], o$check)],
                                       n$actual[n$check %in% db_rows]), collapse = "; "))
  }
  for (g in gpkgs()) {
    check(identical(gpkg_tab(at_base(g)), gpkg_tab(g)), paste("equal by content:", g))
    say("    %s: bytes %s", g, if (same_bytes(g)) "identical" else "differ")
  }
}

# ---- STAGE=rerun -------------------------------------------------------------------------
if (stage == "rerun") stop("STAGE=rerun is written in the second part of move 43", call. = FALSE)

if (length(fail)) {
  dir.create(dirname(path_log), recursive = TRUE, showWarnings = FALSE)
  writeLines(log_lines, path_log)
  stop(length(fail), " check(s) failed: ", paste(fail, collapse = "; "), " (log: ", path_log, ")", call. = FALSE)
}
dir.create(dirname(path_log), recursive = TRUE, showWarnings = FALSE)
writeLines(log_lines, path_log)
message("wrote ", path_log)
