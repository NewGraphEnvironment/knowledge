# data-raw/large_river_records.R
# ---------------------------------------------------------------------------
# What the Province's fish observations record on the main stems of large rivers the review map draws, where mean annual
# discharge (MAD) is above link's upper flow limit for the species and where it is not: chinook, coho, steelhead and rainbow
# trout on the Bulkley and Morice (#549), westslope cutthroat on the Elk, and bull trout on all three and the Pine (#564).
# Members of #301. `look` says which species are read on which river.
#
# WHY / DESIGN NOTES:
#   - THE STRETCH, NOT THE RIVER. The Bulkley crosses all three limits and the Morice lies between them, so each record is
#     placed by the flow of the Atlas segment it sits on (knw_link_flow(), the evidence's own reader). Rainbow trout are
#     held to steelhead's limit; steelhead are read under their three codes (ST, SST summer-run, WST winter-run). Bull trout
#     have no limit, so their records are counted by river size.
#   - A CODE IS NOT READ AS ANOTHER. Cutthroat recorded with no species (CT) stand beside westslope cutthroat (WCT), and Dolly
#     Varden (DV) beside bull trout (BT), each under its own code.
#   - FOUND IN THE RIVER, NOT STOCKED IN IT OR FOUND NEAR IT. A record from the Releases Database is a fish put there, and one
#     whose own water body (`gazetted_name`) is a creek or a lake was only placed on the river's line; one that names no
#     water body cannot be told from those. All are left out and counted in the log.
#   - A LIFE STAGE OR NOTHING. A record says something about rearing only where it names a young stage. `young` is Fry,
#     Fall Fry, Parr or Juvenile, or several of them; `young and adult` names both; most records name none and are counted as
#     `not recorded`.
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
limits <- c(CH = 100, CO = 40, ST = 60, RB = 60, WCT = 40, CT = 40, BT = NA, DV = NA)
look <- list(   # river: its Atlas blue line, and the species read there
  "Bulkley River" = list(key = 360873822, species = c("CH", "CO", "ST", "RB", "BT", "DV")),
  "Morice River" = list(key = 360885316, species = c("CH", "CO", "ST", "RB", "BT", "DV")),
  "Elk River" = list(key = 356570562, species = c("WCT", "CT", "BT", "DV")),
  "Pine River" = list(key = 359566694, species = c("BT", "DV"))
)
rivers <- vapply(look, function(x) x$key, 0)
codes <- c(SST = "ST", WST = "ST")   # steelhead's run codes
young <- c("Fry", "Fall Fry", "Parr", "Juvenile")

log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }
block <- function(title, x) {
  log_lines <<- c(log_lines, "", paste("##", title), capture.output(print(as.data.frame(x), row.names = FALSE)))
}
conn <- DBI::dbConnect(RPostgres::Postgres())
keys <- paste(rivers, collapse = ", ")
seg <- DBI::dbGetQuery(conn, sprintf("
  SELECT blue_line_key, linear_feature_id, gnis_name, edge_type, length_metre
  FROM whse_basemapping.fwa_stream_networks_sp WHERE blue_line_key IN (%s)", keys))
river <- setNames(names(rivers), rivers)
on_river <- seg$gnis_name %in% names(rivers) & seg$gnis_name == river[as.character(seg$blue_line_key)]
if (!all(rivers %in% seg$blue_line_key[on_river])) stop("a blue line is not the river named")
# the rest is Morice Lake and its inlet, the rivers' unnamed tops, and the connector (edge type 1450) that carries a river's name
# from its mouth to the centreline of the water it joins: 5.7 km of the Elk's, inside a reservoir and on the other river's flow
seg$on_river <- on_river %in% TRUE & seg$edge_type != 1450
flow <- knw_link_flow(conn, as.numeric(seg$linear_feature_id))
seg$mad <- flow$mad_pick[match(as.numeric(seg$linear_feature_id), flow$linear_feature_id)]
if (anyNA(seg$mad[seg$on_river])) stop(sum(is.na(seg$mad[seg$on_river])), " main-stem segments have no flow")
obs <- DBI::dbGetQuery(conn, sprintf("
  SELECT observation_key, species_code, blue_line_key, downstream_route_measure, linear_feature_id, observation_date, life_stage, activity, source,
         source_ref, gazetted_name
  FROM bcfishobs.observations
  WHERE blue_line_key IN (%s) AND species_code IN ('%s')", keys, paste(c(names(limits), names(codes)), collapse = "', '")))
load <- knw_discharge_load(conn)
DBI::dbDisconnect(conn)
if (anyDuplicated(obs$observation_key)) stop("an observation is in the table twice")
i <- match(as.numeric(obs$linear_feature_id), as.numeric(seg$linear_feature_id))
if (anyNA(i)) stop(sum(is.na(i)), " observations are on no main-stem segment")
run <- obs$species_code %in% names(codes)
obs$species_code[run] <- codes[obs$species_code[run]]
obs$river <- unname(river[as.character(obs$blue_line_key)])
asked <- mapply(function(rv, sp) sp %in% look[[rv]]$species, obs$river, obs$species_code)
obs <- obs[asked, ]; i <- i[asked]
off <- !seg$on_river[i]
if (anyNA(obs$source)) stop("a record names no source")
seg <- seg[seg$on_river, ]
stages <- strsplit(obs$life_stage, ",", fixed = TRUE)
if (length(new <- setdiff(na.omit(unlist(stages)), c(young, "Adult")))) stop("a life stage this script does not read: ", toString(new))

say("Fish observations on the %s main stems, knowledge#549 and knowledge#564, knowledge %s.", toString(sub(" River", "", names(look))),
    system2("git", c("rev-parse", "--short=8", "HEAD"), stdout = TRUE))
say("Flow load: %s", load)
for (rv in names(look)) {
  o <- table(obs$species_code[off & obs$river == rv])
  say("%s: %d records on its blue line; %d left out, off the named river (a lake, the unnamed top, or the connector past the mouth)%s.", rv, sum(obs$river == rv),
      sum(o), if (length(o)) paste0(": ", paste(sprintf("%s %d", names(o), o), collapse = ", ")) else "")
}
obs <- obs[!off, ]
obs$out <- ifelse(startsWith(obs$source, "Releases Database"), "released fish",
                  ifelse(is.na(obs$gazetted_name) | toupper(obs$gazetted_name) != toupper(obs$river),
                         paste("water body is", coalesce(obs$gazetted_name, "not recorded")), NA))
block("Left out of the tables below: records placed on the river's line that are releases, or whose own water body is another or not recorded",
      obs |> filter(!is.na(out)) |> count(species = species_code, river, out, life_stage, name = "records"))
obs <- obs[is.na(obs$out), ]
i <- match(as.numeric(obs$linear_feature_id), as.numeric(seg$linear_feature_id))
seg$river <- unname(river[as.character(seg$blue_line_key)])
block("Each river's length and MAD above and at or below each limit", bind_rows(lapply(c("CH", "CO", "ST", "WCT"), function(sp) {
  seg |> filter(vapply(river, function(rv) sp %in% look[[rv]]$species, TRUE)) |> mutate(above = mad > limits[[sp]]) |>
    group_by(species = sp, limit_m3s = limits[[sp]], river, above) |>
    summarise(km = round(sum(length_metre) / 1000, 1), mad_min = round(min(mad), 1), mad_max = round(max(mad), 1), .groups = "drop")
})))
size <- function(mad) cut(mad, c(-Inf, 10, 30, 100, Inf), c("<= 10", "10-30", "30-100", "> 100"))
block("Each river's length and MAD by river size, for bull trout, which have no limit",
      seg |> filter(vapply(river, function(rv) "BT" %in% look[[rv]]$species, TRUE)) |> group_by(river, size = size(mad)) |>
        summarise(km = round(sum(length_metre) / 1000, 1), mad_min = round(min(mad), 1), mad_max = round(max(mad), 1), .groups = "drop"))
named <- function(x, set) vapply(strsplit(x, ",", fixed = TRUE), function(v) any(v %in% set), TRUE)
tab <- obs |>
  mutate(limit_m3s = unname(limits[species_code]), mad = seg$mad[i], above = mad > limit_m3s,
         year = as.integer(format(observation_date, "%Y")),
         stage = case_when(is.na(life_stage) ~ "not recorded", named(life_stage, young) & named(life_stage, "Adult") ~ "young and adult",
                           named(life_stage, "Adult") ~ "adult", TRUE ~ "young"))
block("Records by species, river, side of the limit and life stage (years where dated)",
      tab |> group_by(species = species_code, limit_m3s, river, above, stage) |>
        summarise(records = n(), places = n_distinct(linear_feature_id), dated = sum(!is.na(year)),
                  first = if (any(!is.na(year))) min(year, na.rm = TRUE) else NA,
                  last = if (any(!is.na(year))) max(year, na.rm = TRUE) else NA, .groups = "drop"))
block("Bull trout and Dolly Varden records by river size and life stage",
      tab |> filter(species_code %in% c("BT", "DV")) |> group_by(species = species_code, river, size = size(mad), stage) |>
        summarise(records = n(), places = n_distinct(linear_feature_id), dated = sum(!is.na(year)),
                  first = if (any(!is.na(year))) min(year, na.rm = TRUE) else NA,
                  last = if (any(!is.na(year))) max(year, na.rm = TRUE) else NA, .groups = "drop"))
block("The young recorded, by stage and year",
      tab |> filter(stage %in% c("young", "young and adult")) |>
        count(species = species_code, river, above, life_stage, year, name = "records"))
block("The young recorded, by whether the survey's title names a salvage (fish moved out of a work site)",
      tab |> filter(stage %in% c("young", "young and adult")) |>
        group_by(species = species_code, river, above, salvage = grepl("salvage", source_ref, ignore.case = TRUE)) |>
        summarise(records = n(), surveys = n_distinct(source_ref), places = n_distinct(linear_feature_id),
                  mad_min = round(min(mad), 1), mad_max = round(max(mad), 1), .groups = "drop"))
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
