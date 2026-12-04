# data-raw/grayling_workbook_use.R
# ---------------------------------------------------------------------------
# What the Fish Data Submission workbooks add to the grayling evidence. Issue #281: scripts/0250 keeps grayling (GR)
# as a presence species, and this counts its workbook sites beside the FDIS grayling visits data-raw/grayling_use.R
# (#140) is built on.
#
# COUNTS: the GR rows of data/fiss_evidence.csv, turned into site x species x method rows by knw_fiss_visits() with the
#   groups' Step 2 forms, exactly as scripts/0310 does: sites, fish caught, reports and watershed groups; by method;
#   how many score (electrofishing with an effort). knw_fiss_visits() takes effort only from Step 2 rows whose method
#   is `EF` and scores only the method "electrofishing", so boat electrofishing never scores; it is counted on its own.
#   The fish 0250's FDIS dedupe dropped are its reconcile's `presence_species_in_fdis` row. Beside them, the FDIS
#   visits that caught grayling in the same watershed groups (visits_species.csv joined to visits_link.csv for the
#   group). The raw Step 2 rows under each grayling label are counted, reconciling the 804 `GR`-coded UPCE rows the
#   issue counted with every label 0250 reads as grayling.
#
# INPUT:  data/fiss_evidence.csv, data/fiss_evidence_reconcile.csv (scripts/0250);
#         data/<wsg>/fiss_step2_fishcoll_<wsg>.csv (scripts/0220);
#         data/fdis/derived/{visits_link,visits_species,walks}.csv (scripts/0310), held to the md5s data/thresholds.csv
#         names. No database.
# OUTPUT: scripts/logs/habitat/<yyyymmdd>_grayling_workbook.txt
# RUN:    Rscript data-raw/grayling_workbook_use.R   (from the repo root)
# ---------------------------------------------------------------------------
suppressMessages({ library(dplyr); library(readr); library(stringr) })
pkgload::load_all(quiet = TRUE)

dir_ev <- "data/fdis/derived"
f_ev <- file.path(dir_ev, c("visits_link.csv", "visits_species.csv", "walks.csv"))
path_log <- .knw_free_path(file.path("scripts/logs/habitat",
                                     paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_grayling_workbook.txt")))

options(width = 200)
log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }
block <- function(title, x) {
  log_lines <<- c(log_lines, "", paste("##", title), capture.output(print(as.data.frame(x), row.names = FALSE)))
}

# ---- inputs, held to the published build ----------------------------------------------------------------------
pub <- unique(na.omit(read_csv("data/thresholds.csv", show_col_types = FALSE, col_types = cols(.default = "c"))$evidence_md5))
md5_here <- paste(unname(tools::md5sum(f_ev)), collapse = ";")
if (length(pub) != 1L || !identical(md5_here, pub)) {
  stop("the evidence in ", dir_ev, " (", md5_here, ") is not the build data/thresholds.csv names (",
       paste(pub, collapse = ", "), "): restore it with PULL=TRUE scripts/0336-archive.R", call. = FALSE)
}
git_out <- function(args) {
  out <- suppressWarnings(system2("git", args, stdout = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(args, collapse = " "), " failed", call. = FALSE)
  out
}
head_sha <- substr(git_out(c("rev-parse", "HEAD")), 1, 7)
# untracked files count: a log made by a script never committed names it
dirty <- git_out(c("status", "--porcelain", "--untracked-files=normal", "--", "data-raw/grayling_workbook_use.R", "R",
                   "data/thresholds.csv", "data/fiss_evidence.csv", "data/fiss_evidence_reconcile.csv"))
if (length(dirty)) head_sha <- paste0(head_sha, " with uncommitted changes to ", paste(trimws(dirty), collapse = ", "))
say("What the FISS workbooks add for grayling, knowledge#281, knowledge %s. Evidence %s (md5 %s); fiss_evidence.csv md5 %s.",
    head_sha, dir_ev, paste(substr(strsplit(md5_here, ";")[[1]], 1, 8), collapse = " "),
    substr(unname(tools::md5sum("data/fiss_evidence.csv")), 1, 8))

ev <- read_csv("data/fiss_evidence.csv", show_col_types = FALSE, col_types = cols(site_visit = "c"), guess_max = 1e5)
s2_files <- list.files("data", "^fiss_step2_fishcoll_.*\\.csv$", recursive = TRUE, full.names = TRUE)
# as scripts/0310 binds them (every group's rows, a report parsed in two groups in both), with the group read from the
# path for the label count only
s2 <- bind_rows(lapply(s2_files, function(f) read_csv(f, show_col_types = FALSE, col_types = cols(.default = "c")) |>
                         mutate(wsg_parsed = toupper(basename(dirname(f))))))
rc <- read_csv("data/fiss_evidence_reconcile.csv", show_col_types = FALSE, col_types = cols(.default = "c"))
vl <- read_csv(f_ev[1], show_col_types = FALSE, guess_max = 1e5,
               col_types = cols(site_visit = "c", species_caught = "c", blocks_absence_of = "c", hydro_zone = "c"))
vs <- read_csv(f_ev[2], show_col_types = FALSE, col_types = cols(site_visit = "c"))

# ---- the raw Step 2 rows under each grayling label --------------------------------------------------------------
# 0250 reads a label as grayling by its code or its name, case and spacing ignored (its to_code())
gr_label <- function(x) tolower(str_squish(x)) %in% c("gr", "arctic grayling")
block("Step 2 rows under each grayling label, by the group whose workbooks were parsed (a report parsed in two groups counts in both)",
      s2 |> filter(gr_label(species)) |> count(wsg_parsed, species, name = "step2_rows"))

# ---- workbook grayling sites ------------------------------------------------------------------------------------
fw_all <- knw_fiss_visits(ev, s2 |> select(-wsg_parsed))
fw <- fw_all |> filter(species_code == "GR") |>
  mutate(report_id = sub(":.*$", "", site_visit),
         watershed_group_code = coalesce(na_if(watershed_group_code, ""), "(unplaced)"),
         boat = method %in% "boat electrofishing")
if (sum(fw$n_caught, na.rm = TRUE) != sum(ev$n_caught[ev$species_group %in% "GR"], na.rm = TRUE)) {
  stop("knw_fiss_visits() did not keep every GR fish of fiss_evidence.csv")
}
tot <- function(d) summarise(d, sites = n_distinct(site_visit), rows = n(), fish = sum(n_caught, na.rm = TRUE),
                             reports = n_distinct(report_id), groups = n_distinct(watershed_group_code),
                             score = sum(scores), score_sites = n_distinct(site_visit[scores]))
block("Workbook grayling, all methods (rows are site x method)", tot(fw))
block("By method; `score` counts rows with electrofishing effort (only the method `electrofishing` can score)",
      fw |> group_by(method) |> tot() |> select(-groups) |> arrange(desc(sites)))
block("By watershed group (the group fwa_indexpoint() placed the site in)",
      fw |> group_by(watershed_group_code) |> tot() |> select(-groups) |> arrange(desc(sites)))
pres_fdis <- rc[rc$check == "presence_species_in_fdis", ]
if (nrow(pres_fdis) != 1L) stop("fiss_evidence_reconcile.csv has no presence_species_in_fdis row: rerun scripts/0250")
say("Electrofished grayling the FDIS dedupe dropped as already in FDIS (0250's reconcile): %s fish (%s).",
    pres_fdis$actual, pres_fdis$note)
say("Boat electrofishing: %d sites, %d fish; none scores.", n_distinct(fw$site_visit[fw$boat]),
    as.integer(sum(fw$n_caught[fw$boat], na.rm = TRUE)))
say("Backpack (method `electrofishing`): %d sites, %d fish; %d score.",
    n_distinct(fw$site_visit[fw$method %in% "electrofishing"]),
    as.integer(sum(fw$n_caught[fw$method %in% "electrofishing"], na.rm = TRUE)), sum(fw$scores))

# ---- FDIS grayling visits in the same groups --------------------------------------------------------------------
fd <- vs |> filter(species_code == "GR") |>
  inner_join(vl |> select(site_visit, watershed_group_code), by = "site_visit")
wsg_fw <- setdiff(unique(fw$watershed_group_code), "(unplaced)")
side <- fd |> filter(watershed_group_code %in% wsg_fw) |>
  group_by(watershed_group_code) |>
  summarise(fdis_visits = n(), fdis_visits_gr = sum(present), .groups = "drop") |>
  full_join(fw |> filter(watershed_group_code %in% wsg_fw) |> group_by(watershed_group_code) |>
              summarise(workbook_sites_gr = n_distinct(site_visit), workbook_fish_gr = sum(n_caught, na.rm = TRUE),
                        workbook_score_sites_gr = n_distinct(site_visit[scores]), .groups = "drop"),
            by = "watershed_group_code") |>
  mutate(across(-watershed_group_code, ~ coalesce(.x, 0))) |>
  arrange(desc(workbook_sites_gr))
block("FDIS visits (every visit in the evidence; those that caught GR) beside the workbook GR sites, by group", side)
say("Province-wide, FDIS visits that caught GR: %d, in %d groups.", sum(fd$present),
    n_distinct(fd$watershed_group_code[fd$present]))

writeLines(log_lines, path_log)
say("Wrote %s.", path_log)
