# data-raw/fiss_visits_effort_check.R
# ---------------------------------------------------------------------------
# What #346's fix to knw_fiss_visits() changes: the workbook sites and species rows that score, and their seconds.
#
# The read before the fix took effort only from Step 2 rows coded `EF` and summed every row's seconds, though a form
# repeats a pass's seconds on each species row. The fixed read takes every row knw_fiss_method() reads as
# electrofishing and counts each pass's seconds once (a pass recording two seconds leaves its site with none). This
# sets the two reads side by side twice:
#   1. on the evidence (data/fiss_evidence.csv, the rows 0310 places): sites and species rows that score, by group and
#      method, and their seconds;
#   2. on every Step 2 site, one electrofishing row each, for the per-site checks below.
# Boat electrofishing stays presence-only (the owner, at #345's plan gate, 2026-12-06); its sites are counted by group.
#
# Stops unless: site 58721:179 reads 1,936 s (none before) and site 17042:72 reads 327 s (1,962 before); every row
# that newly scores is electrofishing; no site's seconds rise but those read for the first time; and the fixed read's
# total equals a distinct site x method_number x pass sum taken straight from the forms, written here without the
# package.
#
# INPUT:  data/fiss_evidence.csv (0250), data/<wsg>/fiss_step2_fishcoll_<wsg>.csv (0220), all tracked; the read
#         before the fix from git (R/fiss_visits.R at `old_commit`). No database.
# OUTPUT: scripts/logs/fdis/<yyyymmdd>_fiss_visits_effort[-<n>].txt
# RUN:    Rscript data-raw/fiss_visits_effort_check.R   (from the repo root)
# ---------------------------------------------------------------------------
suppressMessages({
  library(dplyr)
  library(readr)
})
pkgload::load_all(quiet = TRUE)
options(warn = 1, width = 200)

old_commit <- "366c9b8d4ce05916e9f15eb4724609da56da3918"   # main before #346's fix
path_log <- .knw_free_path(file.path("scripts/logs/fdis",
                                     paste0(format(Sys.Date(), "%Y%m%d"), "_fiss_visits_effort.txt")))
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

# ---- the read before the fix, from git -------------------------------------------------
old_src <- system2("git", c("show", paste0(old_commit, ":R/fiss_visits.R")), stdout = TRUE)
if (!is.null(attr(old_src, "status"))) stop("git show of R/fiss_visits.R at ", old_commit, " failed", call. = FALSE)
old_env <- new.env()
eval(parse(text = old_src), envir = old_env)
visits_old <- old_env$knw_fiss_visits

# ---- inputs -----------------------------------------------------------------------------
ev <- read_csv("data/fiss_evidence.csv", show_col_types = FALSE, col_types = cols(site_visit = "c"), guess_max = 1e5)
s2_files <- sort(list.files("data", "^fiss_step2_fishcoll_.*\\.csv$", recursive = TRUE, full.names = TRUE))
# bound as 0310 binds them: every group's forms, a report parsed in two groups twice
read_form <- function(f) {
  read_csv(f, show_col_types = FALSE, col_types = cols(.default = "c")) |>
    mutate(wsg = toupper(basename(dirname(f))))
}
s2 <- bind_rows(lapply(s2_files, read_form))
say("Workbook effort read before and after #346, %s", format(Sys.time(), "%Y-%m-%d %H:%M UTC", tz = "UTC"))
say(paste("Inputs: data/fiss_evidence.csv (%d rows, md5 %s); %d Step 2 forms, %d rows (%d distinct ignoring the group:",
          "%d repeated by %d reports parsed in two groups)"),
    nrow(ev), unname(tools::md5sum("data/fiss_evidence.csv")), length(s2_files), nrow(s2),
    nrow(distinct(select(s2, -wsg))), nrow(s2) - nrow(distinct(select(s2, -wsg))),
    sum(table(unique(s2[, c("report_id", "wsg")])$report_id) > 1))
say("Read before the fix: R/fiss_visits.R at %s", substr(old_commit, 1, 8))
s2_in <- select(s2, -wsg)

# ---- 1. the evidence --------------------------------------------------------------------
fw_old <- visits_old(ev, s2_in)
fw_new <- knw_fiss_visits(ev, s2_in)
key <- c("site_visit", "species_code", "method")
stopifnot(identical(fw_old[key], fw_new[key]))
both <- fw_new |>
  select(all_of(key), watershed_group_code, scores_new = scores, secs_new = fishing_time_s) |>
  mutate(scores_old = fw_old$scores, secs_old = fw_old$fishing_time_s)
say("")
say("1. The evidence: %d species rows over %d sites", nrow(both), n_distinct(both$site_visit))
by_gm <- both |>
  group_by(watershed_group_code, method) |>
  summarise(sites = n_distinct(site_visit), rows = n(),
            rows_score_before = sum(scores_old), rows_score_after = sum(scores_new),
            sites_score_before = n_distinct(site_visit[scores_old]),
            sites_score_after = n_distinct(site_visit[scores_new]), .groups = "drop") |>
  filter(rows_score_before > 0 | rows_score_after > 0 | grepl("electrofishing", method))
tbl(by_gm)
site_secs <- both |>
  filter(method == "electrofishing") |>
  distinct(site_visit, secs_old, secs_new)
say("Electrofishing sites with seconds: %d before, %d after; seconds summed over sites: %s before, %s after",
    sum(!is.na(site_secs$secs_old)), sum(!is.na(site_secs$secs_new)),
    format(sum(site_secs$secs_old, na.rm = TRUE), big.mark = ","),
    format(sum(site_secs$secs_new, na.rm = TRUE), big.mark = ","))
newly <- both |> filter(scores_new, !scores_old)
dropped <- both |> filter(scores_old, !scores_new)
say("Rows that newly score: %d over %d sites; rows that stop scoring: %d", nrow(newly), n_distinct(newly$site_visit),
    nrow(dropped))
if (any(newly$method != "electrofishing")) stop("a row that newly scores is not electrofishing", call. = FALSE)

# ---- 2. every Step 2 site -----------------------------------------------------------------
ef_sites <- s2 |>
  filter(knw_fiss_method(sampling_method) %in% "electrofishing") |>
  distinct(site_key)
probe <- data.frame(site_visit = ef_sites$site_key, species_code = "XX", n_caught = 1, watershed_group_code = NA,
                    blue_line_key = NA, downstream_route_measure = NA, month = NA, year = NA,
                    method = "electrofishing", stringsAsFactors = FALSE)
all_old <- visits_old(probe, s2_in)
all_new <- knw_fiss_visits(probe, s2_in)
stopifnot(identical(all_old$site_visit, all_new$site_visit))
per_site <- tibble(site = all_new$site_visit, old = all_old$fishing_time_s, new = all_new$fishing_time_s)
say("")
say("2. Every Step 2 site with electrofishing rows: %d; with seconds before %d, after %d", nrow(per_site),
    sum(!is.na(per_site$old)), sum(!is.na(per_site$new)))
first_read <- per_site |> filter(is.na(old), !is.na(new))
lost <- per_site |> filter(!is.na(old), is.na(new))
lower <- per_site |> filter(!is.na(old), !is.na(new), new < old)
say("Sites read for the first time: %d; seconds withheld (a pass recording two seconds): %d; seconds lowered: %d",
    nrow(first_read), nrow(lost), nrow(lower))
risen <- per_site |> filter(!is.na(old), !is.na(new), new > old)
if (nrow(risen)) stop(nrow(risen), " sites read more seconds after the fix", call. = FALSE)
ex <- function(s, col) per_site[[col]][per_site$site == s]
say("Site 58721:179: %s s before, %s s after; site 17042:72: %s s before, %s s after",
    ex("58721:179", "old"), ex("58721:179", "new"), ex("17042:72", "old"), ex("17042:72", "new"))
if (!(is.na(ex("58721:179", "old")) && identical(ex("58721:179", "new"), 1936)))
  stop("site 58721:179 does not read 1,936 s", call. = FALSE)
if (!(identical(ex("17042:72", "old"), 1962) && identical(ex("17042:72", "new"), 327)))
  stop("site 17042:72 does not read 327 s from 1,962", call. = FALSE)

# the same total straight from the forms: electrofishing labels written out here, distinct seconds per pass
direct <- s2_in |>
  mutate(m = gsub("\\s+", " ", trimws(sampling_method))) |>
  filter(toupper(m) == "EF" | tolower(m) == "electrofishing") |>
  mutate(sec = suppressWarnings(as.numeric(ef_seconds))) |>
  filter(!is.na(sec)) |>
  distinct(site_key, method_number, haul_pass = suppressWarnings(as.numeric(haul_pass)), sec) |>
  group_by(site_key, method_number, haul_pass) |>
  mutate(n_sec = n()) |>
  group_by(site_key) |>
  filter(all(n_sec == 1)) |>
  summarise(sec = sum(sec), .groups = "drop")
say("Direct site x method_number x pass sum: %d sites, %s s; the fixed read: %d sites, %s s", nrow(direct),
    format(sum(direct$sec), big.mark = ","), sum(!is.na(per_site$new)),
    format(sum(per_site$new, na.rm = TRUE), big.mark = ","))
if (nrow(direct) != sum(!is.na(per_site$new)) || !isTRUE(all.equal(sum(direct$sec), sum(per_site$new, na.rm = TRUE))))
  stop("the fixed read's total is not the direct site x pass sum", call. = FALSE)

# ---- boat electrofishing, presence-only ------------------------------------------------
boat <- s2 |>
  filter(knw_fiss_method(sampling_method) %in% "boat electrofishing") |>
  mutate(sec = suppressWarnings(as.numeric(ef_seconds))) |>
  group_by(site_key) |>
  summarise(wsg = min(wsg), with_seconds = any(!is.na(sec) & sec > 0), .groups = "drop")
say("")
say(paste("Boat electrofishing, presence-only: %d sites, %d with seconds",
          "(a report parsed in two groups counted under the first)"),
    nrow(boat), sum(boat$with_seconds))
tbl(boat |> count(wsg, name = "sites"))

dir.create(dirname(path_log), recursive = TRUE, showWarnings = FALSE)
writeLines(log_lines, path_log)
message("wrote ", path_log)
