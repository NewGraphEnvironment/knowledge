# data-raw/large_river_records.R
# ---------------------------------------------------------------------------
# What the Province's fish observations record for chinook, coho, steelhead and rainbow trout on the Bulkley and Morice
# main stems, where mean annual discharge (MAD) is above link's upper flow limit for the species and where it is not.
# Issue #549, a member of #301: the electrofishing visits data-raw/large_river_use.R counts hardly touch these rivers.
#
# WHY / DESIGN NOTES:
#   - THE STRETCH, NOT THE RIVER. The Bulkley crosses all three limits and the Morice lies between them, so each record is
#     placed by the flow of the Atlas segment it sits on (knw_link_flow(), the evidence's own reader). Rainbow trout are
#     held to steelhead's limit; steelhead are read under their three codes (ST, SST summer-run, WST winter-run).
#   - FOUND IN THE RIVER, NOT STOCKED IN IT OR FOUND NEAR IT. A record from the Releases Database is a fish put there, and one
#     whose own water body (`gazetted_name`) is a creek or a lake was only placed on the river's line. Both are left out and
#     counted in the log.
#   - A LIFE STAGE OR NOTHING. A record says something about rearing only where it names a young stage. `young` is Fry,
#     Fall Fry, Parr or Juvenile; `young and adult` names both; most records name none and are counted as `not recorded`.
#     A survey whose title names juveniles is logged apart, by place: its title says what it went to look for, not what
#     stage each fish was.
#   - PRESENCE ONLY. An observation is a place a fish was recorded, with no effort and no empty visits, so nothing here is
#     a rate, and a blank is not an absence.
#   - THE FLOW LOAD IS THE DATABASE'S, NOT THE EVIDENCE'S. The log names it. It moves no result unless a limit falls inside
#     a river's range near a record, so the log prints each river's flow range above and below the limit.
#
# INPUT:  a database holding bcfishobs.observations, whse_basemapping.fwa_stream_networks_sp and discharge (PG*, or
#         PGSERVICE). Read-only but for a temporary table.
# OUTPUT: scripts/logs/habitat/<yyyymmdd>_large_river_records.txt   aggregates only
# RUN:    Rscript data-raw/large_river_records.R   (repo root, this script committed; DRAFT=<dir> writes the log there)
# ---------------------------------------------------------------------------
suppressMessages(library(dplyr))
pkgload::load_all(quiet = TRUE)
options(width = 200L)
draft <- Sys.getenv("DRAFT")
path_log <- .knw_free_path(file.path(if (nzchar(draft)) draft else "scripts/logs/habitat",
                                     paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_large_river_records.txt")))
dirty <- system2("git", c("status", "--porcelain", "--", "data-raw/large_river_records.R", "R"), stdout = TRUE)
if (length(dirty) && !nzchar(draft)) stop("uncommitted changes: ", paste(trimws(dirty), collapse = ", "), call. = FALSE)
limits <- c(CH = 100, CO = 40, ST = 60, RB = 60)
rivers <- c("Bulkley River" = 360873822, "Morice River" = 360885316)

log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }
block <- function(title, x) {
  log_lines <<- c(log_lines, "", paste("##", title), capture.output(print(as.data.frame(x), row.names = FALSE)))
}
conn <- DBI::dbConnect(RPostgres::Postgres())
keys <- paste(rivers, collapse = ", ")
seg <- DBI::dbGetQuery(conn, sprintf("
  SELECT blue_line_key, linear_feature_id, gnis_name, length_metre
  FROM whse_basemapping.fwa_stream_networks_sp WHERE blue_line_key IN (%s)", keys))
river <- setNames(names(rivers), rivers)
on_river <- seg$gnis_name %in% names(rivers) & seg$gnis_name == river[as.character(seg$blue_line_key)]
if (!all(rivers %in% seg$blue_line_key[on_river])) stop("a blue line is not the river named")
seg$on_river <- on_river %in% TRUE   # the rest is Morice Lake and its inlet, and the Bulkley's unnamed top
flow <- knw_link_flow(conn, as.numeric(seg$linear_feature_id))
seg$mad <- flow$mad_pick[match(as.numeric(seg$linear_feature_id), flow$linear_feature_id)]
if (anyNA(seg$mad[seg$on_river])) stop(sum(is.na(seg$mad[seg$on_river])), " main-stem segments have no flow")
obs <- DBI::dbGetQuery(conn, sprintf("
  SELECT observation_key, species_code, blue_line_key, downstream_route_measure, linear_feature_id, observation_date, life_stage, activity, source,
         source_ref, gazetted_name
  FROM bcfishobs.observations
  WHERE blue_line_key IN (%s) AND species_code IN ('CH', 'CO', 'ST', 'SST', 'WST', 'RB')", keys))
load <- knw_discharge_load(conn)
DBI::dbDisconnect(conn)
if (anyDuplicated(obs$observation_key)) stop("an observation is in the table twice")
i <- match(as.numeric(obs$linear_feature_id), as.numeric(seg$linear_feature_id))
if (anyNA(i)) stop(sum(is.na(i)), " observations are on no main-stem segment")
off <- !seg$on_river[i]
obs$species_code[obs$species_code %in% c("SST", "WST")] <- "ST"
if (anyNA(obs$source) || anyNA(obs$gazetted_name)) stop("a record names no source or no water body")
seg <- seg[seg$on_river, ]
known <- c("Fry", "Fall Fry", "Parr", "Juvenile", "Adult", "Juvenile,Adult")
if (length(new <- setdiff(na.omit(obs$life_stage), known))) stop("a life stage this script does not read: ", toString(new))

say("Fish observations on the Bulkley and Morice main stems, knowledge#549, knowledge %s.",
    system2("git", c("rev-parse", "--short=8", "HEAD"), stdout = TRUE))
say("Flow load: %s", load)
say("%d records on the two blue lines; %d left out, off the named river (Morice Lake and above, or the Bulkley's unnamed top): %s.",
    nrow(obs), sum(off), paste(sprintf("%s %d", names(table(obs$species_code[off])), table(obs$species_code[off])), collapse = ", "))
obs <- obs[!off, ]
obs$out <- ifelse(startsWith(obs$source, "Releases Database"), "released fish",
                  ifelse(toupper(obs$gazetted_name) != toupper(river[as.character(obs$blue_line_key)]),
                         paste("water body is", obs$gazetted_name), NA))
block("Left out of the tables below: records placed on the river's line that are releases, or whose own water body is another",
      obs |> filter(!is.na(out)) |> count(species = species_code, river = river[as.character(blue_line_key)], out, life_stage,
                                          name = "records"))
obs <- obs[is.na(obs$out), ]
i <- match(as.numeric(obs$linear_feature_id), as.numeric(seg$linear_feature_id))
block("Each river's length and MAD above and at or below each limit", bind_rows(lapply(names(limits)[1:3], function(sp) {
  seg |> mutate(river = river[as.character(blue_line_key)], above = mad > limits[[sp]]) |>
    group_by(species = sp, limit_m3s = limits[[sp]], river, above) |>
    summarise(km = round(sum(length_metre) / 1000, 1), mad_min = round(min(mad), 1), mad_max = round(max(mad), 1), .groups = "drop")
})))
tab <- obs |>
  mutate(river = river[as.character(blue_line_key)], limit_m3s = limits[species_code], above = seg$mad[i] > limit_m3s,
         year = as.integer(format(observation_date, "%Y")),
         stage = case_when(is.na(life_stage) ~ "not recorded", life_stage == "Adult" ~ "adult",
                           life_stage == "Juvenile,Adult" ~ "young and adult", TRUE ~ "young"))
block("Records by species, river, side of the limit and life stage (years where dated)",
      tab |> group_by(species = species_code, limit_m3s, river, above, stage) |>
        summarise(records = n(), places = n_distinct(linear_feature_id), dated = sum(!is.na(year)),
                  first = if (any(!is.na(year))) min(year, na.rm = TRUE) else NA,
                  last = if (any(!is.na(year))) max(year, na.rm = TRUE) else NA, .groups = "drop"))
block("The young recorded, by stage and year",
      tab |> filter(stage %in% c("young", "young and adult")) |>
        count(species = species_code, river, above, life_stage, year, name = "records"))
juv <- tab |> filter(grepl("juvenile", source_ref, ignore.case = TRUE))
block("Records of surveys whose title names juveniles, whatever their stage field says",
      juv |> group_by(survey = source_ref, river, above, species = species_code, stage) |>
        summarise(records = n(), places = n_distinct(linear_feature_id, downstream_route_measure), .groups = "drop"))
block("Those surveys' places, whatever the species",
      juv |> group_by(survey = source_ref, river) |>
        summarise(places = n_distinct(linear_feature_id, downstream_route_measure), .groups = "drop"))
block("Records with no life stage whose activity names rearing",
      tab |> filter(stage == "not recorded", grepl("rearing", activity, ignore.case = TRUE)) |>
        count(species = species_code, river, above, activity, year, name = "records"))
writeLines(log_lines, path_log)
message("Wrote ", path_log)
