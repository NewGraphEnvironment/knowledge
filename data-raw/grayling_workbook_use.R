# data-raw/grayling_workbook_use.R
# ---------------------------------------------------------------------------
# What the Fish Data Submission workbooks add to the grayling evidence. Issue #281: scripts/0250 keeps grayling (GR)
# as a presence species, and this counts its workbook sites beside the FDIS grayling visits data-raw/grayling_use.R
# (#140) is built on.
#
# COUNTS: the GR rows of data/fiss_evidence.csv, turned into site x species x method rows by knw_fiss_visits() with the
#   groups' Step 2 forms, exactly as scripts/0310 does: sites, fish caught, reports and watershed groups; by method;
#   how many score (electrofishing with an effort). knw_fiss_visits() takes effort from every Step 2 row
#   knw_fiss_method() reads as electrofishing, each pass's seconds once (#346), and scores only the method
#   "electrofishing": boat electrofishing stays presence-only (#345's plan gate), so it is counted on its own.
#   The fish 0250's FDIS dedupe dropped are its reconcile's `presence_species_in_fdis` row. Beside them, the FDIS
#   visits that caught grayling in the same watershed groups (visits_species.csv joined to visits_link.csv for the
#   group). The raw Step 2 rows under each grayling label are counted, reconciling the 804 `GR`-coded UPCE rows the
#   issue counted with every label 0250 reads as grayling.
#
# CLASSES (decision 2 (a) at #281's plan gate): the workbook grayling sites placed on the published build's link
#   segments and classed beside data/gr_use.csv's FDIS visits, raw counts and no model. 0250's evidence holds a workbook
#   site only where a kept species was caught, so these are grayling presences without their absences, which a model pooling them
#   with FDIS would read as a higher detection rate; gr_use.csv is left as published. A site is placed with
#   knw_link_place() at the blue line and measure 0250's fwa_indexpoint() gave it; its edge type, flow (knw_link_flow())
#   and width and waterbody tests (knw_link_width()) are its own FWA line's, as an FDIS visit's are; its downstream
#   natural barrier is knw_link_barrier_dnstr()'s on that line's watershed codes, as in scripts/0310. The population
#   follows grayling_use.R's, each step logged: placed on a link segment, in GR's range (the groups the published
#   visits_species.csv marks in_range for GR), on a stream-branch edge type, not in a river polygon, a wetland or a lake,
#   no natural barrier to GR downstream. "Not blocked" is an absence rule and never applies to a presence. The fished
#   area range (10 to 10,000 m2) applies to the "with electrofishing effort" column only, the only sites
#   knw_fiss_visits() reads an area for (electrofishing sites with an effort).
#   Classes come from data-raw/grayling_classes.R on segment_gradient, cw_deploy and mad_pick. A workbook site on the
#   same blue line within 50 m of an FDIS visit's measure, in the same year and month, is marked: it is likely that
#   survey sampled by another method, at a place gr_use.csv already counts.
#
# INPUT:  data/fiss_evidence.csv, data/fiss_evidence_reconcile.csv (scripts/0250);
#         data/<wsg>/fiss_step2_fishcoll_<wsg>.csv (scripts/0220);
#         data/fdis/derived/{visits_link,visits_species,walks}.csv (scripts/0310), held to the md5s data/thresholds.csv
#         names; data/gr_use.csv (data-raw/grayling_use.R). The database holding the published build (the run
#         data/thresholds.csv names, refused otherwise, with the flow load its evidence ledger names), from PG* or
#         PGSERVICE; SCHEMA (default fresh_default_minimal).
# OUTPUT: data/gr_use_workbook.csv   variable x class: workbook grayling sites and fish beside gr_use.csv's FDIS visits
#         scripts/logs/habitat/<yyyymmdd>_grayling_workbook.txt   counts, placement funnel, build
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
# untracked files count: a log made by a script never committed names it. system2() hands its arguments to a shell,
# so each pathspec is quoted: git, not the shell, matches the Step 2 glob, and a deleted tracked form still shows
dirty <- git_out(c("status", "--porcelain", "--untracked-files=normal", "--",
                   shQuote(c("data-raw/grayling_workbook_use.R", "data-raw/grayling_classes.R", "R", "data/thresholds.csv",
                             "data/fiss_evidence.csv", "data/fiss_evidence_reconcile.csv", "data/gr_use.csv",
                             "data/*/fiss_step2_fishcoll_*.csv"))))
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

# ---- placed on the published build -----------------------------------------------------------------------------
source("data-raw/grayling_classes.R")
schema <- Sys.getenv("SCHEMA", "fresh_default_minimal")
same_survey_m <- 50
thr <- read_csv("data/thresholds.csv", show_col_types = FALSE, col_types = cols(.default = "c"))
run_pub <- unique(na.omit(thr$link_run_uid))
ledger <- read_csv(knw_run_ledger("data/tune"), show_col_types = FALSE, col_types = cols(.default = "c"))
load_pub <- ledger$note[ledger$step == "wet_loaded_build"]
conn <- tryCatch(DBI::dbConnect(RPostgres::Postgres()),
                 error = function(e) stop("database unreachable (PG* or PGSERVICE): ", conditionMessage(e), call. = FALSE))
br <- knw_build_record(conn, schema)
if (length(run_pub) != 1L || !identical(br$run_uid, run_pub)) {
  stop(schema, " was built by run ", br$run_uid, ", not the published run data/thresholds.csv names (",
       paste(run_pub, collapse = ", "), ")", call. = FALSE)
}
load_here <- knw_discharge_load(conn)
if (length(load_pub) != 1L || !identical(load_here, load_pub)) {
  stop("the database's flow load (", load_here, ") is not the published evidence's (", paste(load_pub, collapse = ", "), ")",
       call. = FALSE)
}
say("")
say("%s", br$line)

edge_stream <- eval(formals(knw_tune_run)$edge_stream)
area_range <- eval(formals(knw_tune_run)$area_range)
# one row per workbook grayling site: fish over its methods, effort from the electrofishing row that scores
ws <- fw |>
  group_by(site_visit, watershed_group_code, blue_line_key, downstream_route_measure, year, month) |>
  summarise(fish = sum(n_caught, na.rm = TRUE), methods = paste(sort(unique(method)), collapse = ";"),
            ef_effort = any(scores & !is.na(area_m2) & area_m2 >= area_range[1] & area_m2 <= area_range[2]),
            .groups = "drop")
if (anyDuplicated(ws$site_visit)) stop("a workbook site has two placements or dates")
wp <- ws |> filter(!is.na(blue_line_key), !is.na(downstream_route_measure))
# the site's own FWA line: the line of its blue line whose start is the greatest at or below its measure (1 mm slack,
# since an Atlas line's upstream measure can miss the next line's start). The key is cast to the table's integer, or the
# (blue_line_key, measure) index is not used
tmp <- "gr_workbook_sites_tmp"
DBI::dbWriteTable(conn, tmp, as.data.frame(wp |> select(site_visit, blue_line_key, downstream_route_measure)),
                  temporary = TRUE, overwrite = TRUE)
own <- DBI::dbGetQuery(conn, sprintf("
  SELECT t.site_visit, s.linear_feature_id, s.edge_type
    FROM %s t
    CROSS JOIN LATERAL (
      SELECT linear_feature_id, edge_type FROM whse_basemapping.fwa_stream_networks_sp s
       WHERE s.blue_line_key = t.blue_line_key::integer AND s.downstream_route_measure <= t.downstream_route_measure + 0.001
       ORDER BY s.downstream_route_measure DESC, s.linear_feature_id LIMIT 1) s", DBI::dbQuoteIdentifier(conn, tmp)))
pl <- knw_link_place(conn, wp |> select(site_visit, watershed_group_code, blue_line_key, downstream_route_measure), schema)
wp <- wp |>
  left_join(own |> mutate(linear_feature_id = as.numeric(linear_feature_id), edge_type = as.integer(edge_type)),
            by = "site_visit") |>
  left_join(pl$placed |> select(site_visit, id_segment, segment_gradient), by = "site_visit")
if (anyNA(wp$linear_feature_id)) stop(sum(is.na(wp$linear_feature_id)), " placed sites have no FWA line at their measure")
wp <- wp |> left_join(knw_link_flow(conn, unique(wp$linear_feature_id)) |>
                        select(linear_feature_id, wscode, localcode, mad_pick), by = "linear_feature_id")
wd <- knw_link_width(conn, unique(wp$linear_feature_id), agree_min = 0.9)   # scripts/0310's cw_agree_min
wp <- wp |> left_join(wd$widths |> select(linear_feature_id, cw_deploy, wb_river, wb_wetland, wb_lake),
                      by = "linear_feature_id")
pts <- wp |> filter(!is.na(wscode), !is.na(localcode)) |> distinct(blue_line_key, downstream_route_measure, wscode, localcode)
bd <- knw_link_barrier_dnstr(conn, pts, "GR", schema)
DBI::dbDisconnect(conn)
wp <- wp |> left_join(bd, by = c("blue_line_key", "downstream_route_measure"))

# GR's range: the groups the published visits_species.csv marks in_range for GR
range_gr <- unique(fd$watershed_group_code[fd$in_range %in% TRUE])
k <- list(!is.na(wp$id_segment), wp$watershed_group_code %in% range_gr, wp$edge_type %in% edge_stream,
          !(wp$wb_river %in% TRUE), !(wp$wb_wetland %in% TRUE) & !(wp$wb_lake %in% TRUE),
          wp$barrier_dnstr_gr %in% FALSE)
keep <- Reduce(`&`, k, accumulate = TRUE)
funnel <- tibble(
  step = c("workbook GR sites", "placed on an FWA stream (fwa_indexpoint within 500 m)", "+ on a link segment",
           "+ in GR's range", "+ on a stream-branch edge type", "+ not in a river polygon", "+ not in a wetland or lake",
           "+ no natural barrier to GR downstream"),
  sites = c(nrow(ws), nrow(wp), vapply(keep, sum, 0L)),
  fish = c(sum(ws$fish), sum(wp$fish), vapply(keep, function(x) sum(wp$fish[x]), 0)),
  sites_ef_effort = c(sum(ws$ef_effort), sum(wp$ef_effort), vapply(keep, function(x) sum(x & wp$ef_effort), 0L)))
block("Workbook grayling sites: placement and population funnel", funnel)
block("Workbook GR sites placed on an FWA stream by their own line's edge type",
      wp |> count(edge_type, name = "sites"))
block("Workbook GR sites placed on an FWA stream with no link segment, by their own line's edge type",
      wp |> filter(is.na(id_segment)) |> count(edge_type, name = "sites"))
# where the sites the stream branch leaves out sit: on a river polygon's lines, by the MAD the segment reads
riv <- wp[keep[[2]] & (wp$edge_type %in% c(1250L, 1350L, 1450L) | wp$wb_river %in% TRUE), ]
block("Workbook GR sites in GR's range on a river polygon (edge type 1250, 1350 or 1450, or a river waterbody), by MAD class",
      riv |> mutate(mad_class = factor(vars$mad$f(riv), levels = vars$mad$lab)) |>
        group_by(mad_class, .drop = FALSE) |>
        summarise(sites = n(), fish = sum(fish), boat_ef_sites = sum(grepl("boat electrofishing", methods)),
                  groups = paste(sort(unique(watershed_group_code)), collapse = ";"), .groups = "drop"))
pop <- wp[keep[[length(keep)]], ]
if (nrow(pop) != funnel$sites[nrow(funnel)]) stop("the funnel does not end at the population")
for (v in names(vars)) if (anyNA(vars[[v]]$f(pop))) stop("a workbook site has no ", v, " class")

# FDIS visits at the same place and month (likely the same survey by another method)
fdv <- vl |> filter(!is.na(blue_line_key), !is.na(downstream_route_measure)) |>
  select(fdis_visit = site_visit, blue_line_key, fdis_measure = downstream_route_measure, year, month)
at_fdis <- pop |> select(site_visit, blue_line_key, downstream_route_measure, year, month) |>
  inner_join(fdv, by = c("blue_line_key", "year", "month"), relationship = "many-to-many") |>
  filter(abs(downstream_route_measure - fdis_measure) <= same_survey_m)
pop$at_fdis_visit <- pop$site_visit %in% at_fdis$site_visit
# the FDIS visits those are, against gr_use.csv's population
fd_pop <- .tune_population(.tune_base(vl, edge_stream, area_range), vs, "GR", "rear")$d
say("Population sites on the same blue line within %d m of an FDIS visit in the same year and month: %d; those FDIS visits: %d, %d in gr_use.csv's population (%d caught GR).",
    same_survey_m, sum(pop$at_fdis_visit), n_distinct(at_fdis$fdis_visit),
    sum(unique(at_fdis$fdis_visit) %in% fd_pop$site_visit),
    sum(fd_pop$U[fd_pop$site_visit %in% at_fdis$fdis_visit]))
block("Population sites by group and method",
      pop |> count(watershed_group_code, methods, name = "sites") |> arrange(watershed_group_code, desc(sites)))

# ---- classes beside gr_use.csv ---------------------------------------------------------------------------------
gu <- read_csv("data/gr_use.csv", show_col_types = FALSE, col_types = cols(variable = "c", response = "c", class = "c")) |>
  filter(response == "gr_caught") |>
  select(variable, class, fdis_visits = n_visits, fdis_gr_caught = n_detect)
out <- bind_rows(lapply(names(vars), function(v) {
  cls <- vars[[v]]$f(pop)
  tibble(variable = v, class = vars[[v]]$lab) |>
    left_join(tibble(class = cls, fish = pop$fish, ef = pop$ef_effort, at = pop$at_fdis_visit) |>
                group_by(class) |>
                summarise(workbook_sites = n(), workbook_fish = sum(fish), workbook_sites_ef_effort = sum(ef),
                          workbook_sites_at_fdis_visit = sum(at), .groups = "drop"), by = "class")
})) |>
  mutate(across(starts_with("workbook_"), ~ coalesce(.x, 0))) |>
  left_join(gu, by = c("variable", "class")) |>
  group_by(variable) |>
  mutate(workbook_site_share = round(workbook_sites / sum(workbook_sites), 3),
         fdis_gr_caught_share = round(fdis_gr_caught / sum(fdis_gr_caught), 3)) |>
  ungroup()
if (anyNA(out$fdis_visits)) stop("a class is missing from data/gr_use.csv")
if (any(tapply(out$workbook_sites, out$variable, sum) != nrow(pop))) stop("a variable's classes do not sum to the population")
block("Workbook GR sites by class, beside gr_use.csv's FDIS visits (also data/gr_use_workbook.csv)", out)
write_csv(out, "data/gr_use_workbook.csv", na = "")

writeLines(log_lines, path_log)
say("Wrote data/gr_use_workbook.csv (%d rows) and %s.", nrow(out), path_log)
