# data-raw/fiss_seen_check.R
# ---------------------------------------------------------------------------
# What move 43 changes in the workbook outputs (#405: #402, #403), held to the tables they write.
#
# Two stages, each run from the repo root after the scripts it checks:
#   STAGE=baseline  after 0220 (every group), 0225 and 0250 rerun on the code before the fixes: the rerun reproduces
#                   the tracked tables at BASE. CSVs byte-identical, bar the row of each group's fiss_xls_reconcile.csv
#                   that names the database (`clip_polygon_source`, the clip's current_database()); GeoPackages equal by
#                   content (attributes and geometry), since 0220 stamps gpkg_contents.last_change from the clock.
#   STAGE=rerun     (the default) after the fixed 0220, 0225, 0250, data-raw/workbook_bcfishobs_class.R (both
#                   tables) and data-raw/grayling_workbook_use.R: each tracked table against BASE, stopping on any
#                   column outside its expected moves (each hold() call below names them), with the Step 2 and Step 3
#                   forms, the parse logs and data/fiss_fdis_overlap.csv byte-identical; then the reads:
#     - site 51767:8 unit by unit (its electrofishing row's 7 rainbow trout seen and not captured, and the same 7
#       recorded by visual observation in Step 3), its site row and its evidence;
#     - every unit whose fish were all seen has left the evidence, and every evidence row gone is of a unit with fish
#       seen; the no-fish layer's sites by source;
#     - knw_fiss_visits() on the evidence at BASE and now: the rows that leave scoring or change n_caught.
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
gpkgs <- c(file.path("data", wsgs, paste0("fiss_sites_", wsgs, ".gpkg")), "data/nfc.gpkg", "data/nfc_coverage.gpkg")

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
  for (g in gpkgs) {
    check(identical(gpkg_tab(at_base(g)), gpkg_tab(g)), paste("equal by content:", g))
    say("    %s: bytes %s", g, if (same_bytes(g)) "identical" else "differ")
  }
}

# ---- STAGE=rerun -------------------------------------------------------------------------
if (stage == "rerun") {
  differs <- function(a, b) xor(is.na(a), is.na(b)) | (!is.na(a) & !is.na(b) & a != b)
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
    changed <- vapply(cols, function(cl) sum(differs(o[[cl]], n[[cl]])), integer(1))
    list(only_old = sum(!k_old %in% k_new), only_new = sum(!k_new %in% k_old), changed = changed[changed > 0],
         cols_only_old = setdiff(names(old), names(new)), cols_only_new = setdiff(names(new), names(old)))
  }
  # each table's expected moves: the columns whose cells may change and those that may appear, and whether rows may
  # enter (`rows_in`) or leave (`rows_out`); every other column must hold, cell for cell
  hold <- function(f, key, cols_move = character(), cols_new = character(), rows_in = FALSE, rows_out = FALSE,
                   old = NULL, new = NULL) {
    old <- if (is.null(old)) rd(at_base(f)) else old
    new <- if (is.null(new)) rd(f) else new
    cmp <- compare(old, new, key)
    say("  %s: %d rows at BASE, %d now; rows only at BASE %d, only now %d; cells moved: %s; new columns: %s", f,
        nrow(old), nrow(new), cmp$only_old, cmp$only_new,
        if (length(cmp$changed)) paste(sprintf("%s %d", names(cmp$changed), cmp$changed), collapse = ", ") else "none",
        if (length(cmp$cols_only_new)) paste(cmp$cols_only_new, collapse = ", ") else "none")
    check(!length(cmp$cols_only_old), paste(f, "keeps every column"))
    check(all(cmp$cols_only_new %in% cols_new), paste(f, "gains only its expected columns"))
    check(all(names(cmp$changed) %in% cols_move), paste(f, "moves only its expected columns"))
    if (!rows_out) check(cmp$only_old == 0, paste(f, "loses no row"))
    if (!rows_in) check(cmp$only_new == 0, paste(f, "gains no row"))
    invisible(cmp)
  }
  say("")
  say("1. The tables against BASE, each held to its expected moves")
  for (f in c("data/fiss_fdis_overlap.csv", unlist(lapply(wsgs, function(w) group_csv(w)[3:5])))) {
    check(same_bytes(f), paste("byte-identical:", f))
  }
  # species_list and methods_used: their sort is radix now (#402), which reorders a few names
  site_move <- c("total_fish", "any_caught", "species_caught", "nfc_conflict", "nfc", "nfc_source", "species_list",
                 "methods_used")
  for (w in wsgs) {
    for (f in group_csv(w)[1:2]) hold(f, "site_key", site_move, "fish_seen")
    f <- file.path("data", w, "fiss_xls_reconcile.csv")
    hold(f, "check", c("actual", "note"), old = rd(at_base(f)) |> filter(!check %in% db_rows),
         new = rd(f) |> filter(!check %in% db_rows))
    rc_o <- rd(at_base(f))
    rc_n <- rd(f)
    moved <- rc_n$check[differs(rc_n$actual, rc_o$actual[match(rc_n$check, rc_o$check)]) |
                          differs(rc_n$note, rc_o$note[match(rc_n$check, rc_o$check)])]
    check(all(moved %in% c("nfc_sites_listing_a_species", "nfc_conflict_sites", db_rows)),
          paste(f, "moves only its no-fish rows", if (length(moved)) paste0("(", paste(moved, collapse = ", "), ")")))
    g <- file.path("data", w, paste0("fiss_sites_", w, ".gpkg"))
    hold(g, "site_key", site_move, "fish_seen", old = gpkg_tab(at_base(g)), new = gpkg_tab(g))
  }
  hold("data/nfc.gpkg", c("site_key", "watershed_group_code"), c(site_move, "knowledge_commit"), "fish_seen",
       rows_in = TRUE, old = gpkg_tab(at_base("data/nfc.gpkg")), new = gpkg_tab("data/nfc.gpkg"))
  hold("data/nfc_coverage.gpkg", "watershed_group_code", c("n_nfc", "n_nfc_mapped", "knowledge_commit"),
       old = gpkg_tab(at_base("data/nfc_coverage.gpkg")), new = gpkg_tab("data/nfc_coverage.gpkg"))
  hold("data/fiss_site_species.csv", c("site_key", "species_code", "species", "method"), "n_caught", "n_seen",
       rows_in = TRUE)
  hold("data/fiss_bcfishobs_class.csv", c("site_key", "species_code", "observation_key"), "n_caught", "n_seen",
       rows_in = TRUE)
  f_dated <- "data/fiss_bcfishobs_class_20261208.csv"
  hold(f_dated, c("site_key", "species_code", "observation_key"), "n_caught", "n_seen", rows_in = TRUE)
  ev_key <- c("site_visit", "species_code", "method", "size_class")
  hold("data/fiss_evidence.csv", ev_key, c("n", "n_caught", "n_measured", "min_length_mm", "max_length_mm",
                                           "flag_counts_lt_measured"), rows_out = TRUE)
  hold("data/fiss_evidence_reconcile.csv", "check", c("actual", "note"), rows_in = TRUE)
  hold("data/fiss_stage_vs_class.csv", c("level", "species_group", "stage_norm", "size_class", "agrees",
                                         "label_eq_length_rule"), "n", rows_out = TRUE)
  gr_cols <- setdiff(names(rd("data/gr_use_workbook.csv")), c("variable", "class"))
  hold("data/gr_use_workbook.csv", c("variable", "class"), gr_cols)

  # ---- 2. the units, sites and evidence the seen fish move ----
  say("")
  say("2. Site 51767:8, unit by unit, and the units the seen fish move")
  ss_o <- rd(at_base("data/fiss_site_species.csv"))
  ss_n <- rd("data/fiss_site_species.csv")
  u <- ss_n |> filter(site_key == "51767:8")
  tbl(select(u, site_key, species_code, method, n_caught, n_seen, in_fdis))
  check(identical(sort(u$method), c("electrofishing", "visual observation above water")) &&
          all(u$species_code == "RB") && all(u$n_caught == "") && all(u$n_seen == "7"),
        "51767:8: two RB units, electrofishing and visual observation above water, n_caught blank and n_seen 7 each")
  uo <- ss_o |> filter(site_key == "51767:8")
  check(all(uo$n_caught == "7"), "51767:8: both units read 7 caught at BASE")
  st <- bind_rows(lapply(wsgs, function(w) rd(group_csv(w)[1]))) |> filter(site_key == "51767:8") |> distinct()
  check(nrow(st) == 1 && st$total_fish == "0" && st$fish_seen == "TRUE" && st$nfc == "TRUE" &&
          st$nfc_source == "seen" && st$any_caught == "FALSE",
        "51767:8's site row: total_fish 0, fish_seen, any_caught FALSE, nfc with nfc_source seen")
  ev_n <- rd("data/fiss_evidence.csv")
  ev_o <- rd(at_base("data/fiss_evidence.csv"))
  # rainbow trout have no species group in the evidence (chinook, char and grayling do), so 51767:8 is in neither
  check(!any(ev_n$site_visit == "51767:8") && !any(ev_o$site_visit == "51767:8"),
        "51767:8 is in data/fiss_evidence.csv neither at BASE nor now (RB is not an evidence species)")
  # every unit seen and nothing caught leaves the evidence; every evidence row left is of a unit with fish seen
  seen_only <- ss_n |> filter(n_caught == "", n_seen != "")
  ev_gone <- anti_join(ev_o, ev_n, by = ev_key)
  check(nrow(semi_join(ev_n, seen_only, by = c(site_visit = "site_key", "species_code", "method"))) == 0,
        sprintf("no evidence row is of the %d units whose fish were all seen", nrow(seen_only)))
  seen_units <- filter(ss_n, n_seen != "")
  check(nrow(anti_join(ev_gone, seen_units, by = c(site_visit = "site_key", "species_code", "method"))) == 0,
        sprintf("every one of the %d evidence rows gone is of a unit with fish seen", nrow(ev_gone)))
  say("  units with fish seen: %d (%s fish), %d of them with no fish in hand; units new beside BASE: %d",
      sum(ss_n$n_seen != ""), format(sum(as.numeric(ss_n$n_seen), na.rm = TRUE)), nrow(seen_only),
      nrow(anti_join(ss_n, ss_o, by = c("site_key", "species_code", "species", "method"))))
  say("  evidence rows gone, by species group and method:")
  tbl(count(ev_gone, species_group, method, name = "rows"))
  nfc_o <- gpkg_tab(at_base("data/nfc.gpkg"))
  nfc_n <- gpkg_tab("data/nfc.gpkg")
  say("  data/nfc.gpkg: %d sites at BASE, %d now; by nfc_source now: %s; fish_seen TRUE at %d", nrow(nfc_o),
      nrow(nfc_n), paste(sprintf("%s %d", names(table(nfc_n$nfc_source)), table(nfc_n$nfc_source)), collapse = ", "),
      sum(nfc_n$fish_seen %in% "TRUE"))
  nfc_in <- nfc_n |> filter(!site_key %in% nfc_o$site_key)
  # a submitted one recorded no fish caught beside fish now read as seen, so it no longer conflicts
  say("  sites entering data/nfc.gpkg, by nfc_source: %s",
      paste(sprintf("%s %d", names(table(nfc_in$nfc_source)), table(nfc_in$nfc_source)), collapse = ", "))
  check(all(nfc_in$fish_seen %in% "TRUE"), "every site entering data/nfc.gpkg has fish_seen TRUE")
  check(all(c("17119:8", "42618:5") %in% nfc_n$site_key[nfc_n$fish_seen %in% "TRUE"]),
        "17119:8 and 42618:5 stay in data/nfc.gpkg with fish_seen TRUE")
  check(!any(c("52772:39", "52772:44", "52772:90") %in% nfc_n$site_key),
        "52772:39, :44 and :90 caught fish and stay out of data/nfc.gpkg")

  # ---- 3. knw_fiss_visits() on the evidence at BASE and now ----
  say("")
  say("3. knw_fiss_visits() on data/fiss_evidence.csv at BASE and now, every group's forms")
  rd_ev <- function(f) read_csv(f, show_col_types = FALSE, col_types = cols(site_visit = "c"), guess_max = 1e5)
  read_form <- function(w) read_csv(group_csv(w)[3], show_col_types = FALSE, col_types = cols(.default = "c"))
  s2_all <- bind_rows(lapply(wsgs, read_form))
  fw_o <- knw_fiss_visits(rd_ev(at_base("data/fiss_evidence.csv")), s2_all)
  fw_n <- knw_fiss_visits(rd_ev("data/fiss_evidence.csv"), s2_all)
  key <- c("site_visit", "species_code", "method")
  j <- full_join(fw_o |> select(all_of(key), n_caught_o = n_caught, scores_o = scores),
                 fw_n |> select(all_of(key), n_caught_n = n_caught, scores_n = scores), by = key)
  check(!any(is.na(j$scores_o) & !is.na(j$scores_n)), "no knw_fiss_visits() row is new")
  left <- filter(j, is.na(scores_n))
  moved <- filter(j, !is.na(scores_n), differs(n_caught_o, n_caught_n))
  say("  rows at BASE %d, now %d; %d leave (%d of them scoring), %d change n_caught; scoring rows %d -> %d",
      nrow(fw_o), nrow(fw_n), nrow(left), sum(left$scores_o), nrow(moved), sum(fw_o$scores), sum(fw_n$scores))
  say("  rows that leave, by species and method:")
  tbl(count(left, species_code, method, scores = scores_o, name = "rows"))
  if (nrow(moved)) tbl(moved)
}

if (length(fail)) {
  dir.create(dirname(path_log), recursive = TRUE, showWarnings = FALSE)
  writeLines(log_lines, path_log)
  stop(length(fail), " check(s) failed: ", paste(fail, collapse = "; "), " (log: ", path_log, ")", call. = FALSE)
}
dir.create(dirname(path_log), recursive = TRUE, showWarnings = FALSE)
writeLines(log_lines, path_log)
message("wrote ", path_log)
