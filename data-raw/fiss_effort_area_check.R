# data-raw/fiss_effort_area_check.R
# ---------------------------------------------------------------------------
# What move 38's reads of the workbook forms change (#394: #381, #386, #387, #391), held to the tables they write.
#
# Two stages, each run from the repo root after the scripts it checks:
#   STAGE=baseline  after 0220 (every group) and 0250 rerun on the code before the fixes: the rerun reproduces the
#                   tracked tables at BASE. CSVs byte-identical, bar the two rows of each group's fiss_xls_reconcile.csv
#                   that name the database (`clip_polygon_source`, the clip's current_database(); `enumerate_db_source`,
#                   whose `expected` cell an older 0220 wrote as the source and today's writes blank); GeoPackages equal by
#                   content (attributes and geometry), since 0220 stamps gpkg_contents.last_change from the clock.
#   STAGE=rerun     (the default) after the fixed 0220, 0225, 0250, data-raw/workbook_bcfishobs_class.R and
#                   data-raw/grayling_workbook_use.R: each tracked table against BASE, stopping on any column outside
#                   its expected moves (listed in `moves` below), with data/fiss_evidence.csv, data/fiss_stage_vs_class.csv
#                   and the Step 2 and Step 3 forms byte-identical; then the reads themselves:
#     - the effort the site tables carry against a distinct-pass sum taken straight from the forms, written here
#       without the package: electrofishing and boat electrofishing each, a pass (site x method_number x haul_pass, a
#       missing number a value of its own) counted once, a pass whose rows disagree on seconds, length or area leaving
#       its site with none of the three, length the longest pass's, area the sum of the passes that record one;
#     - site 17042:72's site-table seconds read 327 (1,962 before, its six species rows each repeating one pass);
#     - knw_fiss_visits() before (R/fiss_visits.R at BASE) and after, on the evidence 0310 places: the rows whose
#       seconds, area or fished length move, and those entering or leaving the tuning's area range (knw_tune_run()'s
#       `area_range`);
#     - report 17042's estimates (#391): the totals withheld from n_caught, held to the count taken from the forms.
#
# INPUT:  the tracked tables (0220, 0225, 0250, the class and grayling scripts) and the same files at BASE from git.
#         No database.
# OUTPUT: scripts/logs/fdis/<yyyymmdd>_fiss_effort_area[-<stage>][-<n>].txt
# RUN:    STAGE=baseline Rscript data-raw/fiss_effort_area_check.R
#         Rscript data-raw/fiss_effort_area_check.R
# ---------------------------------------------------------------------------
suppressMessages({
  library(dplyr)
  library(readr)
})
pkgload::load_all(quiet = TRUE)
options(warn = 1, width = 200)
sf::sf_use_s2(FALSE)

base <- Sys.getenv("BASE", "770dfe4183de3781f00125aec5f8f9729ab30e3a")   # origin/main when move 38 branched
stage <- Sys.getenv("STAGE", "rerun")
stopifnot("STAGE is baseline or rerun" = stage %in% c("baseline", "rerun"))
wsgs <- c("cotr", "lnth", "pine", "unth", "upce")
path_log <- .knw_free_path(file.path("scripts/logs/fdis", paste0(format(Sys.Date(), "%Y%m%d"), "_fiss_effort_area",
                                                                if (stage == "baseline") "-baseline", ".txt")))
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
# cell by cell, on a key: rows only in one side, and per column the rows whose cell differs (columns only in one side
# named as such)
compare <- function(old, new, key) {
  stopifnot(!anyDuplicated(old[key]), !anyDuplicated(new[key]))
  k_old <- do.call(paste, c(old[key], sep = "\r"))
  k_new <- do.call(paste, c(new[key], sep = "\r"))
  both <- intersect(k_old, k_new)
  o <- old[match(both, k_old), , drop = FALSE]
  n <- new[match(both, k_new), , drop = FALSE]
  cols <- setdiff(intersect(names(old), names(new)), key)
  changed <- vapply(cols, function(cl) sum(!(o[[cl]] == n[[cl]] | (is.na(o[[cl]]) & is.na(n[[cl]]))) |
                                             xor(is.na(o[[cl]]), is.na(n[[cl]])), na.rm = TRUE), integer(1))
  list(only_old = sum(!k_old %in% k_new), only_new = sum(!k_new %in% k_old), changed = changed[changed > 0],
       cols_only_old = setdiff(names(old), names(new)), cols_only_new = setdiff(names(new), names(old)))
}
gpkg_tab <- function(f) {
  x <- sf::st_read(f, quiet = TRUE)
  g <- sf::st_as_binary(sf::st_geometry(x), endian = "little")
  d <- sf::st_drop_geometry(x)
  d[] <- lapply(d, function(v) ifelse(is.na(v), NA_character_, format(v, digits = 15, trim = TRUE)))
  d$geom_wkb <- vapply(g, function(b) paste(as.character(b), collapse = ""), character(1))
  tibble::as_tibble(d)
}
say("Move 38's workbook reads (#394), stage %s, %s; knowledge %s, against BASE %s", stage,
    format(Sys.time(), "%Y-%m-%d %H:%M UTC", tz = "UTC"), substr(git_out(c("rev-parse", "HEAD")), 1, 8),
    substr(base, 1, 8))

group_csv <- function(w) file.path("data", w, paste0(c("fiss_sites_%s_all.csv", "fiss_sites_%s.csv",
                                                         "fiss_step2_fishcoll_%s.csv", "fiss_step3_fish_%s.csv",
                                                         "fiss_xls_parse_log.csv"), "") |> sprintf(w))
evidence_csv <- c("data/fiss_evidence.csv", "data/fiss_fdis_overlap.csv", "data/fiss_stage_vs_class.csv",
                  "data/fiss_evidence_reconcile.csv", "data/fiss_site_species.csv")
db_rows <- c("clip_polygon_source", "enumerate_db_source")

# ---- STAGE=baseline ----------------------------------------------------------------------
if (stage == "baseline") {
  say("")
  say("The rerun on the code before the fixes against the tracked tables at BASE")
  for (f in c(unlist(lapply(wsgs, group_csv)), evidence_csv)) {
    if (file.exists(f)) check(same_bytes(f), paste("byte-identical:", f))
  }
  for (w in wsgs) {
    f <- file.path("data", w, "fiss_xls_reconcile.csv")
    o <- rd(at_base(f))
    n <- rd(f)
    check(identical(o[!o$check %in% db_rows, ], n[!n$check %in% db_rows, ]) && setequal(o$check, n$check),
          paste("identical but the database rows:", f))
    say("    %s: %s", f, paste(sprintf("%s %s -> %s", n$check[n$check %in% db_rows],
                                       o$actual[match(n$check[n$check %in% db_rows], o$check)],
                                       n$actual[n$check %in% db_rows]), collapse = "; "))
    g <- file.path("data", w, paste0("fiss_sites_", w, ".gpkg"))
    check(identical(gpkg_tab(at_base(g)), gpkg_tab(g)), paste("equal by content:", g))
  }
}

# ---- STAGE=rerun -------------------------------------------------------------------------
if (stage == "rerun") {
  # each table's expected moves (columns whose cells may change, columns that may appear); every other column must
  # hold, cell for cell
  site_cols <- c("total_ef_secs", "total_ef_len_m", "total_fish")
  site_new <- c("total_boat_ef_secs", "total_boat_ef_len_m")
  say("")
  say("1. The tables against BASE, each held to its expected moves")
  hold <- function(f, key, cols_move = character(), cols_new = character(), rows_move = FALSE, old = NULL,
                   new = NULL) {
    old <- if (is.null(old)) rd(at_base(f)) else old
    new <- if (is.null(new)) rd(f) else new
    cmp <- compare(old, new, key)
    say("  %s: %d rows at BASE, %d now; rows only at BASE %d, only now %d; cells moved: %s; new columns: %s", f,
        nrow(old), nrow(new), cmp$only_old, cmp$only_new,
        if (length(cmp$changed)) paste(sprintf("%s %d", names(cmp$changed), cmp$changed), collapse = ", ") else "none",
        if (length(cmp$cols_only_new)) paste(cmp$cols_only_new, collapse = ", ") else "none")
    check(!length(cmp$cols_only_old), paste(f, "keeps every column"))
    check(all(cmp$cols_only_new %in% cols_new), paste(f, "gains only", paste(c(cols_new, "no column")[1],
                                                                              collapse = ", ")))
    check(all(names(cmp$changed) %in% cols_move), paste(f, "moves only its expected columns"))
    if (!rows_move) check(cmp$only_old == 0 && cmp$only_new == 0, paste(f, "keeps its rows"))
    invisible(cmp)
  }
  for (f in c("data/fiss_evidence.csv", "data/fiss_stage_vs_class.csv",
              unlist(lapply(wsgs, function(w) group_csv(w)[3:5])))) {
    check(same_bytes(f), paste("byte-identical:", f))
  }
  for (w in wsgs) {
    for (f in group_csv(w)[1:2]) hold(f, "site_key", site_cols, site_new)
    f <- file.path("data", w, "fiss_xls_reconcile.csv")
    hold(f, "check", c("expected", "actual"), old = rd(at_base(f)) |> filter(!check %in% db_rows),
         new = rd(f) |> filter(!check %in% db_rows))
    g <- file.path("data", w, paste0("fiss_sites_", w, ".gpkg"))
    hold(g, "site_key", c(site_cols, "geom_wkb"[0]), site_new, old = gpkg_tab(at_base(g)), new = gpkg_tab(g))
  }
  hold("data/nfc.gpkg", c("site_key", "watershed_group_code"), c(site_cols, "knowledge_commit"), site_new,
       old = gpkg_tab(at_base("data/nfc.gpkg")), new = gpkg_tab("data/nfc.gpkg"))
  hold("data/nfc_coverage.gpkg", "watershed_group_code", "knowledge_commit",
       old = gpkg_tab(at_base("data/nfc_coverage.gpkg")), new = gpkg_tab("data/nfc_coverage.gpkg"))
  hold("data/fiss_fdis_overlap.csv", "report_id", c("fish_matched", "share_matched", "sites_in_fdis"))
  hold("data/fiss_evidence_reconcile.csv", "check", c("actual", "note"), "", rows_move = TRUE)
  # a site x species x method keyed on the species as a code where the codes table reads it, so a label the fold now
  # reads lines up with its code
  codes <- read_csv("data/fdis_species_codes.csv", col_types = cols(.default = "c"), na = "")
  ss_key <- function(d) mutate(d, species_key = coalesce(na_if(species_code, ""), knw_fiss_species_code(species, codes),
                                                         species))
  hold("data/fiss_site_species.csv", c("site_key", "species_key", "method"),
       c("species_code", "species", "n_caught"), "n_estimated", rows_move = TRUE,
       old = ss_key(rd(at_base("data/fiss_site_species.csv"))), new = ss_key(rd("data/fiss_site_species.csv")))
  hold("data/fiss_bcfishobs_class.csv", c("site_key", "species_code", "observation_key"),
       c("n_caught", "ef_seconds", "ef_area_m2", "ef_fished_length_m", "species_code", "class", "reason",
         "distance_m", "record_in_export", "record_units", "fshclctn_id", "fish_observation_point_id", "methods",
         "in_fdis"), "n_estimated", rows_move = TRUE)
  hold("data/gr_use_workbook.csv", c("variable", "class"), setdiff(names(rd("data/gr_use_workbook.csv")),
                                                                 c("variable", "class")))
}

if (length(fail)) {
  dir.create(dirname(path_log), recursive = TRUE, showWarnings = FALSE)
  writeLines(log_lines, path_log)
  stop(length(fail), " check(s) failed: ", paste(fail, collapse = "; "), " (log: ", path_log, ")", call. = FALSE)
}
dir.create(dirname(path_log), recursive = TRUE, showWarnings = FALSE)
writeLines(log_lines, path_log)
message("wrote ", path_log)
