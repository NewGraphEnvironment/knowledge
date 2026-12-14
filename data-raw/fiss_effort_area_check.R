# data-raw/fiss_effort_area_check.R
# ---------------------------------------------------------------------------
# What move 38's reads of the workbook forms change (#394: #381, #386, #387, #391), held to the tables they write.
#
# Two stages, each run from the repo root after the scripts it checks:
#   STAGE=baseline  after 0220 (every group) and 0250 rerun on the code before the fixes: the rerun reproduces the
#                   tracked tables at BASE. CSVs byte-identical, bar the two rows of each group's fiss_xls_reconcile.csv
#                   that name the database (`clip_polygon_source`, the clip's current_database(); `enumerate_db_source`,
#                   whose `expected` cell an older 0220 wrote as the source and today's writes blank); GeoPackages
#                   equal by content (attributes and geometry), since 0220 stamps gpkg_contents.last_change from the
#                   clock.
#   STAGE=rerun     (the default) after the fixed 0220, 0225, 0250, data-raw/workbook_bcfishobs_class.R and
#                   data-raw/grayling_workbook_use.R: each tracked table against BASE, stopping on any column outside
#                   its expected moves (each hold() call below names them), with data/fiss_evidence.csv,
#                   data/fiss_stage_vs_class.csv and the Step 2 and Step 3 forms byte-identical; then the reads:
#     - the effort the site tables carry against a distinct-pass sum taken straight from the forms, written here
#       without the package: electrofishing and boat electrofishing each (a row with a blank method is neither, by
#       the owner's call on #394's branch review; the four sites that recorded seconds only on such rows are listed), a pass (site x method_number x haul_pass, a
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
# named on the clock the log stamps inside it, UTC
log_name <- paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_fiss_effort_area",
                   if (stage == "baseline") "-baseline", ".txt")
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
  differs <- function(a, b) xor(is.na(a), is.na(b)) | (!is.na(a) & !is.na(b) & a != b)
  changed <- vapply(cols, function(cl) sum(differs(o[[cl]], n[[cl]])), integer(1))
  list(only_old = sum(!k_old %in% k_new), only_new = sum(!k_new %in% k_old), changed = changed[changed > 0],
       cols_only_old = setdiff(names(old), names(new)), cols_only_new = setdiff(names(new), names(old)))
}
gpkg_tab <- function(f) {
  x <- sf::st_read(f, quiet = TRUE)
  g <- sf::st_as_binary(sf::st_geometry(x), endian = "little")
  d <- sf::st_drop_geometry(x)
  # each value on its own: format() pads a column to common decimals, so one fractional value would move them all
  d[] <- lapply(d, function(v) ifelse(is.na(v), NA_character_, as.character(v)))
  d$geom_wkb <- vapply(g, function(b) paste(as.character(b), collapse = ""), character(1))
  tibble::as_tibble(d)
}
say("Move 38's workbook reads (#394), stage %s, %s; knowledge %s, against BASE %s", stage,
    format(Sys.time(), "%Y-%m-%d %H:%M UTC", tz = "UTC"),
    paste0(substr(git_out(c("rev-parse", "HEAD")), 1, 8),
           # the code and tracked tables it reads, untracked files counted: load_all() sources a new file under R/
           # (data/'s ignored caches do not show); a rerun is checked before its tables are committed, so a dirty data/
           # is expected there and says which tables the log describes
           if (length(git_out(c("status", "--porcelain", "--untracked-files=all", "--", "R", "data",
                                "data-raw/fiss_effort_area_check.R")))) {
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
    check(all(cmp$cols_only_new %in% cols_new), paste(f, "gains only its expected columns"))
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
    hold(g, "site_key", site_cols, site_new, old = gpkg_tab(at_base(g)), new = gpkg_tab(g))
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
  fold <- function(x) gsub("[^a-z0-9]", "", tolower(x))
  fold_code <- function(label) {
    l <- fold(label)
    coalesce(codes$code[match(l, fold(codes$code), incomparables = c(NA, ""))],
             codes$code[match(l, fold(codes$name), incomparables = c(NA, ""))],
             c(peamouth = "PCC", lamprey = "L")[l])
  }
  ss_key <- function(d) mutate(d, species_key = coalesce(na_if(species_code, ""), fold_code(species), species))
  ss_old <- ss_key(rd(at_base("data/fiss_site_species.csv")))
  ss_new <- ss_key(rd("data/fiss_site_species.csv"))
  # a code row and a label row the fold now reads as that code were two units at BASE and are one now
  merged <- ss_old |> group_by(site_key, species_key, method) |> filter(n() > 1) |> ungroup()
  say("  data/fiss_site_species.csv: %d rows at BASE fold into %d now (a code beside a label read as it): %s",
      nrow(merged), nrow(distinct(merged, site_key, species_key, method)),
      paste(unique(sprintf("%s %s %s", merged$site_key, merged$species_key, merged$method)), collapse = "; "))
  mk <- function(d) paste(d$site_key, d$species_key, d$method)
  hold("data/fiss_site_species.csv", c("site_key", "species_key", "method"),
       c("species_code", "species", "n_caught"), "n_estimated", rows_move = TRUE,
       old = ss_old[!mk(ss_old) %in% mk(merged), ], new = ss_new[!mk(ss_new) %in% mk(merged), ])
  hold("data/fiss_bcfishobs_class.csv", c("site_key", "species_code", "observation_key"),
       c("n_caught", "ef_seconds", "ef_area_m2", "ef_fished_length_m", "species_code", "class", "reason",
         "distance_m", "record_in_export", "record_units", "fshclctn_id", "fish_observation_point_id", "methods",
         "in_fdis"), "n_estimated", rows_move = TRUE)
  gr_cols <- setdiff(names(rd("data/gr_use_workbook.csv")), c("variable", "class"))
  hold("data/gr_use_workbook.csv", c("variable", "class"), gr_cols)

  # ---- 2. the site tables' effort against the forms, read without the package ----
  say("")
  say("2. The site tables' effort against a distinct-pass reading of the forms, written here without the package")
  forms <- bind_rows(lapply(wsgs, function(w) rd(group_csv(w)[3]))) |> distinct()
  num <- function(x) suppressWarnings(as.numeric(x))
  na_cell <- function(x) ifelse(x %in% c("", "NA", "na", "n/a", "N/A", "UN", "-"), NA, x)   # 0250's na_str
  forms[] <- lapply(forms, na_cell)
  m <- tolower(gsub("\\s+", " ", trimws(forms$sampling_method)))
  forms$read_as <- ifelse(m %in% c("ef", "electrofishing"), "ef", ifelse(m %in% "boat electrofishing", "boat_ef", NA))
  len <- ifelse(is.na(num(forms$ef_length_m)), num(forms$length_m), num(forms$ef_length_m))
  wid <- ifelse(is.na(num(forms$ef_width_m)), num(forms$width_m), num(forms$ef_width_m))
  passes <- forms |>
    mutate(sec = num(ef_seconds), len = len, area = len * wid,
           pass = paste(coalesce(method_number, "NA"), coalesce(as.character(num(haul_pass)), "NA"))) |>
    filter(!is.na(read_as)) |>
    group_by(read_as, site_key, pass) |>
    summarise(amb = n_distinct(na.omit(sec)) > 1 | n_distinct(na.omit(len)) > 1 | n_distinct(na.omit(area)) > 1,
              sec = first(na.omit(sec)), len = first(na.omit(len)), area = first(na.omit(area)), .groups = "drop")
  from_forms <- passes |>
    group_by(read_as, site_key) |>
    summarise(secs = if (any(amb) || all(is.na(sec))) NA_real_ else sum(sec, na.rm = TRUE),
              len_m = if (any(amb) || all(is.na(len))) NA_real_ else max(len, na.rm = TRUE),
              area_m2 = if (any(amb) || all(is.na(area))) NA_real_ else sum(area, na.rm = TRUE),
              ambiguous = any(amb), .groups = "drop")
  site_tab <- bind_rows(lapply(wsgs, function(w) rd(group_csv(w)[1]))) |>
    distinct(site_key, total_ef_secs, total_ef_len_m, total_boat_ef_secs, total_boat_ef_len_m)
  check(!anyDuplicated(site_tab$site_key), "a site parsed in two groups carries one effort")
  for (k in c("ef", "boat_ef")) {
    f <- filter(from_forms, read_as == k)
    i <- match(site_tab$site_key, f$site_key)
    for (v in c("secs", "len_m")) {
      tab <- num(site_tab[[paste0("total_", k, "_", v)]])
      frm <- f[[v]][i]
      check(identical(is.na(tab), is.na(frm)) && isTRUE(all.equal(tab[!is.na(tab)], frm[!is.na(frm)])),
            sprintf("total_%s_%s equals the forms' reading at every site (%d sites with a value, sum %s)", k, v,
                    sum(!is.na(tab)), format(sum(tab, na.rm = TRUE), big.mark = ",")))
    }
    say("    %s: %d sites with seconds, %d with a length; %d sites left without by an ambiguous pass", k,
        sum(!is.na(f$secs)), sum(!is.na(f$len_m)), sum(f$ambiguous))
  }
  # a blank method is no method's effort: the sites whose only seconds sit on such rows read none
  blank_only <- forms |>
    filter(!is.na(num(ef_seconds))) |>
    group_by(site_key) |>
    filter(all(is.na(sampling_method))) |>
    summarise(rows = n(), seconds = sum(num(ef_seconds)), .groups = "drop")
  say("  sites whose seconds are all on rows with a blank method, read as no method's effort: %s",
      paste(sprintf("%s (%d rows, %g s)", blank_only$site_key, blank_only$rows, blank_only$seconds), collapse = "; "))
  s72 <- num(site_tab$total_ef_secs[site_tab$site_key == "17042:72"])
  site_base <- bind_rows(lapply(wsgs, function(w) rd(at_base(group_csv(w)[1]))))
  old72 <- num(site_base$total_ef_secs[site_base$site_key == "17042:72"][1])
  check(identical(s72, 327) && identical(old72, 1962), sprintf("site 17042:72 reads %s s (%s at BASE)", s72, old72))
  mv <- inner_join(distinct(site_base, site_key, total_ef_secs, total_ef_len_m), site_tab, by = "site_key",
                   suffix = c("_old", "_new"))
  # how each column moved, site by site: a value to another, a 0 or a value to blank, down or up
  moves_of <- function(col) {
    a <- num(mv[[paste0(col, "_old")]])
    b <- num(mv[[paste0(col, "_new")]])
    tibble::tibble(column = col, value_changed = sum(a != b, na.rm = TRUE), zero_to_blank = sum(a %in% 0 & is.na(b)),
                   value_to_blank = sum(a > 0 & is.na(b), na.rm = TRUE), fell = sum(b < a, na.rm = TRUE),
                   rose = sum(b > a, na.rm = TRUE))
  }
  tbl(bind_rows(moves_of("total_ef_secs"), moves_of("total_ef_len_m")))

  # ---- 3. knw_fiss_visits() before and after, on the evidence 0310 places ----
  say("")
  say("3. knw_fiss_visits() at BASE and now, on data/fiss_evidence.csv and every group's forms")
  old_src <- git_out(c("show", paste0(base, ":R/fiss_visits.R")))
  old_env <- new.env(parent = asNamespace("knowledge"))
  eval(parse(text = old_src), envir = old_env)
  ev <- read_csv("data/fiss_evidence.csv", show_col_types = FALSE, col_types = cols(site_visit = "c"), guess_max = 1e5)
  read_form <- function(w) read_csv(group_csv(w)[3], show_col_types = FALSE, col_types = cols(.default = "c"))
  s2_all <- bind_rows(lapply(wsgs, read_form))
  fw_old <- old_env$knw_fiss_visits(ev, s2_all)
  fw_new <- knw_fiss_visits(ev, s2_all)
  key <- c("site_visit", "species_code", "method")
  check(identical(fw_old[key], fw_new[key]), "the same site x species x method rows")
  ar <- eval(formals(knw_tune_run)$area_range)
  in_ar <- function(a) !is.na(a) & a >= ar[1] & a <= ar[2]
  d <- tibble::tibble(site_visit = fw_new$site_visit, ef = fw_new$method %in% "electrofishing",
                      sec_o = fw_old$fishing_time_s, sec_n = fw_new$fishing_time_s,
                      area_o = fw_old$area_m2, area_n = fw_new$area_m2,
                      len_o = fw_old$fished_length_m, len_n = fw_new$fished_length_m,
                      sc_o = fw_old$scores, sc_n = fw_new$scores)
  differs <- function(a, b) xor(is.na(a), is.na(b)) | (!is.na(a) & !is.na(b) & a != b)
  moved_rows <- function(a, b) c(rows_moved = sum(differs(a, b)), sites_moved = n_distinct(d$site_visit[differs(a, b)]))
  tbl(cbind(measure = c("fishing_time_s", "area_m2", "fished_length_m"),
            as.data.frame(rbind(moved_rows(d$sec_o, d$sec_n), moved_rows(d$area_o, d$area_n),
                                moved_rows(d$len_o, d$len_n)))))
  say("  rows that score: %d at BASE, %d now (%d stop, %d start)", sum(d$sc_o), sum(d$sc_n), sum(d$sc_o & !d$sc_n),
      sum(!d$sc_o & d$sc_n))
  say("  scoring rows inside the tuning's area range (%g to %g m2): %d at BASE, %d now; %d leave it, %d enter it",
      ar[1], ar[2], sum(d$sc_o & in_ar(d$area_o)), sum(d$sc_n & in_ar(d$area_n)),
      sum(d$sc_o & in_ar(d$area_o) & !(d$sc_n & in_ar(d$area_n))),
      sum(!(d$sc_o & in_ar(d$area_o)) & d$sc_n & in_ar(d$area_n)))
  ar_sites <- d |> filter(xor(sc_o & in_ar(area_o), sc_n & in_ar(area_n))) |> distinct(site_visit, area_o, area_n)
  if (nrow(ar_sites)) tbl(ar_sites)
  fv <- filter(from_forms, read_as == "ef")
  i <- match(d$site_visit, fv$site_key)
  check(identical(is.na(d$area_n[d$ef]), is.na(fv$area_m2[i][d$ef])) &&
          isTRUE(all.equal(d$area_n[d$ef & !is.na(d$area_n)], fv$area_m2[i][d$ef & !is.na(d$area_n)])) &&
          isTRUE(all.equal(d$sec_n[d$ef & !is.na(d$sec_n)], fv$secs[i][d$ef & !is.na(d$sec_n)])) &&
          isTRUE(all.equal(d$len_n[d$ef & !is.na(d$len_n)], fv$len_m[i][d$ef & !is.na(d$len_n)])),
        "knw_fiss_visits()'s seconds, area and length equal the forms' reading at every electrofishing row")

  # ---- 4. report 17042's estimates (#391) and the labels left unread (#387) ----
  say("")
  say("4. Estimates and labels")
  tot <- num(forms$total_number)
  frac_sites <- unique(forms$site_key[!is.na(tot) & tot %% 1 != 0])
  est <- !is.na(tot) & forms$site_key %in% frac_sites
  say("  estimated totals in the forms: %d rows at %d sites of report(s) %s, %s fish", sum(est), length(frac_sites),
      paste(unique(forms$report_id[est]), collapse = ", "), format(round(sum(tot[est]), 2), nsmall = 2))
  near <- function(x) abs(x - 24109.42) < 0.005   # the plan's count, to the cent it was written at
  check(sum(est) == 144 && near(sum(tot[est])) && length(frac_sites) == 34,
        "144 estimated rows at report 17042's 34 sites, 24,109.42 fish (the plan's count)")
  ss <- read_csv("data/fiss_site_species.csv", show_col_types = FALSE, col_types = cols(.default = "c"))
  check(isTRUE(all.equal(sum(num(ss$n_estimated), na.rm = TRUE), sum(tot[est]))) &&
          all(is.na(num(ss$n_caught[!is.na(num(ss$n_estimated))]))),
        "data/fiss_site_species.csv keeps 24,109.42 fish as n_estimated, n_caught blank on those rows")
  cl <- read_csv("data/fiss_bcfishobs_class.csv", show_col_types = FALSE, col_types = cols(.default = "c"))
  check(isTRUE(all.equal(sum(num(distinct(cl, site_key, species_code, n_estimated)$n_estimated), na.rm = TRUE),
                         sum(tot[est]))), "data/fiss_bcfishobs_class.csv keeps the same 24,109.42 fish as n_estimated")
  s3 <- bind_rows(lapply(wsgs, function(w) rd(group_csv(w)[4]))) |> distinct()
  s3[] <- lapply(s3, na_cell)
  lab <- c(forms$species, s3$species)
  lab <- trimws(gsub("\\s+", " ", lab[!is.na(lab)]))
  nf <- grepl("no fish", tolower(lab)) | toupper(lab) %in% codes$code[codes$catch_class %in% "zero_catch"]
  unread <- sort(table(lab[!nf & is.na(fold_code(lab))]), decreasing = TRUE)
  say("  labels no code reads, every one (rows of both forms, distinct across groups): %s",
      paste(sprintf("%s=%d", names(unread), unread), collapse = "; "))
  rc <- rd("data/fiss_evidence_reconcile.csv")
  check(identical(rc$actual[rc$check == "labels_fold_unread"], "0"), "0250's labels_fold_unread row reads 0")
  check(identical(rc$pass[rc$check == "step2_estimates_withheld"], "TRUE"),
        "0250's step2_estimates_withheld row passes")
}

if (length(fail)) {
  dir.create(dirname(path_log), recursive = TRUE, showWarnings = FALSE)
  writeLines(log_lines, path_log)
  stop(length(fail), " check(s) failed: ", paste(fail, collapse = "; "), " (log: ", path_log, ")", call. = FALSE)
}
dir.create(dirname(path_log), recursive = TRUE, showWarnings = FALSE)
writeLines(log_lines, path_log)
message("wrote ", path_log)
