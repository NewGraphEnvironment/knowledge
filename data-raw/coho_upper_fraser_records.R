# data-raw/coho_upper_fraser_records.R
# ---------------------------------------------------------------------------
# Every coho record in the Fraser drainage upstream of the Quesnel River's mouth, one row per record, so that each can
# be judged by its source (#284, research/coho_upper_fraser.md). The judgement is written there, keyed by this
# table's record_id. This script judges none of them but our own eDNA, whose reading is a fixed rule (`edna_call`,
# below).
#
# WHY / DESIGN NOTES:
#   - WHERE "UPPER FRASER" STARTS. A record counts when its watershed code lies on a Fraser tributary entering
#     upstream of the Quesnel River (the code's second part above Quesnel's 458399), or, for a point whose watershed
#     code is the Fraser's own (`100`), when its local code's second part is above it: a side channel or connector
#     carries the Fraser's watershed code and a measure along its own line from 0, so its place on the Fraser is in
#     the local code, as the mainstem's is. The Quesnel system itself is left out: it is part of the coho range
#     nobody doubts. #284's
#     body took "north of about Quesnel's latitude", which no single latitude reproduces (its 36 bcfishobs records sit
#     between the counts above 52.7 and 52.8 degrees, printed below), so the population is set by the network.
#   - FOUR RECORD SETS.
#       obs     bcfishobs (the Province's Known BC Fish Observations matched to the Freshwater Atlas), one row per
#               observation. The row carries the Province's own fields (date, life stage, activity, agency, source,
#               source reference), so its terms are the Province's.
#       fdis    the published FDIS evidence (EVIDENCE_DIR, default data/fdis/derived): each electrofishing visit in
#               the population that caught coho, one row per visit.
#       nuseds  knowledge/nuseds/<VERSION> over HTTPS: one row per coho population whose stream lies in the
#               population, its estimates by year in one field.
#       edna    our own eDNA (EDNA, required): one row per filtered water sample of 2025 that the University of
#               Northern British Columbia's lab ran for coho, field and office blanks left out (#289). EDNA is our
#               newer copy of the lab's results table; our published 2025 Fraser report holds an earlier copy of the
#               same coho wells, and the lab's own report. The lab's sample id is the record's id, because five
#               samples carry another site id in the published report (`published_site`, below). A sample is placed on
#               its nearest Atlas stream, the lowest linear_feature_id on a tie, and the distance is printed. The row
#               leaves out coordinates, crews and field comments, and only the input's base name is printed.
#   - HOW AN eDNA SAMPLE IS READ (`edna_call`; the owner's decision, #453). The lab calls a species present at 4 or
#     more positive droplets summed over a sample's wells, a retest included (its report, Methods). `detection` is
#     that, whatever the control says; `negative` is fewer with the amplification control reported and passed, which
#     shows the reaction could have worked; `untested` is fewer with no control reported, or one that failed. The
#     table's own call column is blank for these wells, so the call here is ours by the lab's rule. The published
#     report calls the untested ones "not detected", with the same caution. Rainbow trout on the same sample is shown
#     and never used: it shows the sample held readable DNA, not that the coho reaction worked.
#   - A FRASER POINT WITH NO LOCAL CODE STOPS THE SCRIPT. A bare `100` is placed by its local code, and many
#     side-channel segments have none, so such a point cannot be put above or below the Quesnel and would drop out
#     unseen. None exists today in the three sets placed on segments; the first to arrive has to be placed by hand
#     (#289).
#     link's coho range is not written here: its presence table is sourced from bcfishpass (inst/NOTICE.md, #76).
#   - IT CHECKS ITS OWN COUNTS. The script stops unless it finds 25 bcfishobs records in 10 groups, the coho visit
#     in FDIS and five NuSEDS populations, the counts it was written against (2026-11-27; #284's body named three,
#     missing the Nazko River's and the Swift River's, whose one record was not inspected), and 21 eDNA samples with no
#     detection, 2 of them with a passed control (2026-12-22). A change in any of the four inputs then shows as a stop,
#     not as a quietly different table. The Province renumbers `fish_observation_point_id` (in `detail`) between loads,
#     so that number identifies nothing across runs: `observation_key` does.
#
# INPUT:  a database holding bcfishobs.observations and whse_basemapping.fwa_stream_networks_sp (PG*);
#         EVIDENCE_DIR/visits_link.csv and visits_species.csv; knowledge/nuseds/<VERSION> over HTTPS;
#         EDNA, the lab's results table as Parquet (one row per well and species)
# OUTPUT: printed counts; with OUT= the records as a CSV (record_id, record_set, watershed_group_code, waterbody,
#         date, life_stage, activity, agency, source, source_ref, count, detail, edna_call)
# RUN:    export EDNA=<the lab table>   (and EVIDENCE_DIR in a checkout with no data/fdis/)
#         d=$(date -u +%Y%m%d); t=${TMPDIR:-/tmp}/${d}_coho_upper_fraser_records
#         (set -o pipefail; OUT=${t}.csv Rscript data-raw/coho_upper_fraser_records.R 2>&1 | tee ${t}.txt) &&
#           mkdir -p scripts/logs/coho && cp ${t}.txt ${t}.csv scripts/logs/coho/   (repo root)
#         Written outside the repo and copied in after a run that succeeded, as timing_nuseds.R's log is.
#         VERSION=v1 before Rscript   (the NuSEDS set, else v1)
# ---------------------------------------------------------------------------
pkgload::load_all(quiet = TRUE)
options(warn = 1, width = 200)
source("data-raw/nuseds_dates_read.R")

evidence_dir <- Sys.getenv("EVIDENCE_DIR", "data/fdis/derived")
version <- Sys.getenv("VERSION", "v1")
out <- Sys.getenv("OUT")
edna_path <- Sys.getenv("EDNA")
if (!nzchar(edna_path) || !file.exists(edna_path)) stop("EDNA= must name the lab's eDNA results table", call. = FALSE)
quesnel <- 458399L   # the Quesnel River's place on the Fraser (watershed code 100.458399)
nechako <- 567134L   # the Nechako River's

con <- DBI::dbConnect(RPostgres::Postgres())

# second(): the second part of an ltree code ("100.567134.123") or a FWA dashed code ("100-567134-000000-..."),
# NA where it has none (a dashed code pads with zero fields) or its first part is not the Fraser's.
second <- function(code) {
  vapply(strsplit(gsub("-", ".", code), ".", fixed = TRUE), function(p) {
    p <- p[!grepl("^0+$", p)]
    if (length(p) < 2L || p[1] != "100") NA_integer_ else as.integer(p[2])
  }, integer(1))
}
# upstream(): a record's watershed code, and its local code where it has one, upstream of the Quesnel's mouth? A
# code with a second part is a tributary's; a bare `100` is on the Fraser itself, placed by its local code.
on_fraser <- function(code) !is.na(code) & sub("^100([.-]0+)*$", "100", code) == "100"
upstream <- function(code, localcode = NA_character_) {
  w <- second(code)
  fraser <- on_fraser(code)
  l <- second(ifelse(is.na(localcode), "", localcode))
  ifelse(fraser, !is.na(l) & l > quesnel, !is.na(w) & w > quesnel)
}
stopifnot(upstream("100.567134"), !upstream("100.458399.1"), upstream("100-594120-000000"),
          !upstream("100-000000-000000"), upstream("100", "100.478686"), !upstream("100", "100.458399"),
          !upstream("100", "100"), !upstream("100"), !upstream("200.567134"), !upstream(NA_character_))
# no_place(): on the Fraser itself with no local code, so upstream() cannot say which side of the Quesnel it lies
no_place <- function(code, localcode) on_fraser(code) & (is.na(localcode) | !nzchar(localcode))
stopifnot(no_place("100", NA_character_), no_place("100", ""), no_place("100-000000", NA_character_),
          !no_place("100", "100.478686"), !no_place("100", "100"), !no_place("100.567134", NA_character_),
          !no_place(NA_character_, NA_character_))
check_placed <- function(set, id, code, localcode) {
  bad <- no_place(code, localcode)
  cat(sprintf("%s on the Fraser's own code with no local code: %d of %d\n", set, sum(bad), length(bad)))
  if (any(bad)) {
    stop(set, " cannot be placed above or below the Quesnel (a Fraser segment with no local code); place by position: ",
         paste(utils::head(id[bad], 10), collapse = ", "), call. = FALSE)
  }
}

# ---- obs: bcfishobs ----
obs <- DBI::dbGetQuery(con, "
  SELECT observation_key, fish_observation_point_id, watershed_group_code, wscode::text AS wscode,
         localcode::text AS localcode, observation_date, point_type_code, gazetted_name, waterbody_type, life_stage,
         activity, agency_name, source, source_ref
  FROM bcfishobs.observations
  WHERE species_code = 'CO' AND wscode <@ '100'::ltree
  ORDER BY watershed_group_code, observation_date, observation_key")
lat <- DBI::dbGetQuery(con, "
  SELECT sum((st_y(st_transform(geom, 4326)) > 52.7)::int)::int AS n527,
         sum((st_y(st_transform(geom, 4326)) > 52.8)::int)::int AS n528
  FROM bcfishobs.observations WHERE species_code = 'CO' AND wscode <@ '100'::ltree")
check_placed("bcfishobs coho records", obs$observation_key, obs$wscode, obs$localcode)
cat(sprintf("bcfishobs coho in the Fraser drainage: %d; north of 52.7 deg %d, of 52.8 deg %d (#284's body: 36)\n",
            nrow(obs), lat$n527, lat$n528))
obs <- obs[upstream(obs$wscode, obs$localcode), , drop = FALSE]
cat(sprintf("bcfishobs coho upstream of the Quesnel's mouth: %d in %d groups (%s)\n", nrow(obs),
            length(unique(obs$watershed_group_code)), paste(sort(unique(obs$watershed_group_code)), collapse = ", ")))
if (nrow(obs) != 25L || length(unique(obs$watershed_group_code)) != 10L) {
  stop("expected 25 bcfishobs records in 10 groups (2026-11-27): the observations or the cut have moved", call. = FALSE)
}
rec_obs <- data.frame(
  record_id = paste0("obs:", obs$observation_key),
  record_set = "obs",
  watershed_group_code = obs$watershed_group_code,
  waterbody = ifelse(is.na(obs$gazetted_name), paste0("(unnamed ", tolower(obs$waterbody_type), ")"), obs$gazetted_name),
  date = format(obs$observation_date),
  life_stage = obs$life_stage,
  activity = obs$activity,
  agency = obs$agency_name,
  source = obs$source,
  source_ref = obs$source_ref,
  count = NA_character_,
  detail = paste0("fish_observation_point_id ", obs$fish_observation_point_id, "; point type ", obs$point_type_code),
  stringsAsFactors = FALSE
)

# ---- fdis: the published electrofishing evidence ----
vl <- readr::read_csv(file.path(evidence_dir, "visits_link.csv"), show_col_types = FALSE, progress = FALSE,
                      col_select = c("site_visit", "watershed_group_code", "wscode", "localcode",
                                     "date", "agency", "gnis_name", "data_set"),
                      col_types = readr::cols(.default = readr::col_character()))
vs <- readr::read_csv(file.path(evidence_dir, "visits_species.csv"), show_col_types = FALSE, progress = FALSE,
                      col_types = readr::cols(.default = readr::col_character()))
check_placed("FDIS visits", vl$site_visit, vl$wscode, vl$localcode)
vl <- vl[!is.na(vl$wscode) & upstream(vl$wscode, vl$localcode), , drop = FALSE]
co <- vs[vs$species_code == "CO" & vs$site_visit %in% vl$site_visit &
           !is.na(vs$n_caught) & as.integer(vs$n_caught) > 0L, , drop = FALSE]
cat(sprintf("FDIS visits upstream of the Quesnel's mouth: %d in %d groups; %d caught coho\n", nrow(vl),
            length(unique(vl$watershed_group_code)), nrow(co)))
if (nrow(co) != 1L) stop("expected one FDIS visit with coho (2026-11-26): the evidence has moved", call. = FALSE)
v <- vl[match(co$site_visit, vl$site_visit), , drop = FALSE]
rec_fdis <- data.frame(
  record_id = paste0("fdis:", v$site_visit),
  record_set = "fdis",
  watershed_group_code = v$watershed_group_code,
  waterbody = v$gnis_name,
  date = v$date,
  life_stage = NA_character_,
  activity = "electrofishing",
  agency = v$agency,
  source = paste("FDIS electrofishing extract,", v$data_set),
  source_ref = NA_character_,
  count = co$n_caught,
  detail = paste0("measured ", co$n_measured, "; fry ", co$n_fry, ", juvenile ", co$n_juvenile, ", unmeasured ",
                  co$n_unmeasured),
  stringsAsFactors = FALSE
)

# ---- nuseds: populations ----
x <- nuseds_read(version, c("pop_id", "gfe_id", "waterbody", "species", "analysis_yr", "natural_adult_spawners",
                            "adult_presence", "fwa_watershed_cde", "estimate_method"))
x <- x[x$species == "Coho" & !is.na(x$fwa_watershed_cde), , drop = FALSE]
x <- x[upstream(x$fwa_watershed_cde), , drop = FALSE]
x <- x[order(x$pop_id, x$analysis_yr), , drop = FALSE]
cat(sprintf("NuSEDS coho records upstream of the Quesnel's mouth: %d, in %d populations\n", nrow(x),
            length(unique(x$pop_id))))
if (length(unique(x$pop_id)) != 5L) stop("expected five NuSEDS coho populations (2026-11-26)", call. = FALSE)
# Both the estimate and DFO's presence flag: a 0 estimate can sit beside adults recorded present.
yr_str <- function(d) paste0(d$analysis_yr, ": ",
                             ifelse(is.na(d$natural_adult_spawners), tolower(d$adult_presence),
                                    paste0(d$natural_adult_spawners, " spawners, ", tolower(d$adult_presence))),
                             collapse = "; ")
pops <- split(x, x$pop_id)
rec_nuseds <- do.call(rbind, lapply(pops, function(d) data.frame(
  record_id = paste0("nuseds:", d$pop_id[1]),
  record_set = "nuseds",
  watershed_group_code = NA_character_,   # placed by data/nuseds_reach_groups.csv where a review places its reach
  waterbody = d$waterbody[1],
  date = paste(range(d$analysis_yr), collapse = "-"),
  life_stage = "adult",
  activity = "escapement",
  agency = "Fisheries and Oceans Canada",
  source = paste0("NuSEDS knowledge/nuseds/", version),
  source_ref = paste0("gfe_id ", d$gfe_id[1], "; ", d$fwa_watershed_cde[1]),
  count = NA_character_,
  detail = paste0(yr_str(d), " (", paste(unique(stats::na.omit(d$estimate_method)), collapse = "; "), ")"),
  stringsAsFactors = FALSE
)))

# ---- edna: our own water samples ----
e <- as.data.frame(arrow::read_parquet(edna_path))
need <- c("id_lab", "site_id", "target", "positives", "sample_inhib_status", "utm_zone", "easting", "northing",
          "stream_name", "date_time_sample", "control_blank_field", "control_blank_office")
if (length(miss <- setdiff(need, names(e)))) {
  stop(basename(edna_path), " lacks ", paste(miss, collapse = ", "), call. = FALSE)
}
stopifnot(!anyNA(e$id_lab), !anyNA(e$target), !anyNA(e$positives), !anyNA(e$control_blank_field),
          !anyNA(e$control_blank_office), all(e$sample_inhib_status %in% c("pass", "fail", "untested")))
e$id_lab <- toupper(e$id_lab)
wells <- e[e$target == "COHO", , drop = FALSE]
blank <- wells$control_blank_field | wells$control_blank_office
cat(sprintf("%s: %d coho wells, %d samples; %d samples are field or office blanks, left out\n", basename(edna_path),
            nrow(wells), length(unique(wells$id_lab)), length(unique(wells$id_lab[blank]))))
wells <- wells[!blank, , drop = FALSE]
# one row per sample, whose wells must agree on everything but their droplets
smp <- unique(wells[, setdiff(need, c("positives", "target", "control_blank_field", "control_blank_office"))])
if (anyDuplicated(smp$id_lab)) stop("a sample's coho wells disagree on its site, place, date or control", call. = FALSE)
smp <- smp[order(smp$id_lab), , drop = FALSE]
stopifnot(!anyNA(smp$utm_zone), !anyNA(smp$easting), !anyNA(smp$northing), all(smp$utm_zone %in% 7:11))
# the nearest mapped stream (999 codes are unplaced lines); the 20 nearest by the index, then the exact order
nearest <- "
  WITH p AS (SELECT ST_Transform(ST_SetSRID(ST_MakePoint($1, $2), $3::int), 3005) AS geom),
  k AS (SELECT s.linear_feature_id, s.watershed_group_code, s.gnis_name, s.wscode_ltree::text AS wscode,
               s.localcode_ltree::text AS localcode, ST_Distance(s.geom, p.geom) AS distance_m
        FROM whse_basemapping.fwa_stream_networks_sp s, p
        WHERE NOT s.wscode_ltree <@ '999'::ltree
        ORDER BY s.geom <-> p.geom LIMIT 20)
  SELECT * FROM k ORDER BY distance_m, linear_feature_id LIMIT 1"
near <- do.call(rbind, lapply(seq_len(nrow(smp)), function(i) {
  DBI::dbGetQuery(con, nearest, params = list(smp$easting[i], smp$northing[i], 26900L + as.integer(smp$utm_zone[i])))
}))
DBI::dbDisconnect(con)
stopifnot(nrow(near) == nrow(smp))
smp <- cbind(smp, near)
check_placed("eDNA samples", smp$id_lab, smp$wscode, smp$localcode)
smp <- smp[upstream(smp$wscode, smp$localcode), , drop = FALSE]
droplets <- function(target, f) {
  vapply(smp$id_lab, function(i) {
    n <- e$positives[e$id_lab == i & e$target %in% target]
    if (length(n)) as.integer(f(n)) else NA_integer_
  }, integer(1), USE.NAMES = FALSE)
}
detect_min <- 4L   # the lab's rule: positive droplets summed over a sample's wells, retest included
smp$n_co <- droplets("COHO", sum)
smp$max_co <- droplets("COHO", max)
smp$n_rb <- droplets(c("RAIN", "RAIN2"), sum)
smp$rainbow <- ifelse(is.na(smp$n_rb), "not tested", ifelse(smp$n_rb >= detect_min, "detected", "not detected"))
smp$edna_call <- ifelse(smp$n_co >= detect_min, "detection",
                        ifelse(smp$sample_inhib_status == "pass", "negative", "untested"))
# Where a sample lies on the Fraser: its tributary's place, or its local code's on the Fraser itself
place <- ifelse(on_fraser(smp$wscode), second(smp$localcode), second(smp$wscode))
smp$reach <- ifelse(place > nechako, "above the Nechako's mouth",
                    ifelse(place == nechako, "Nechako", "below the Nechako's mouth"))
# The site id our published 2025 Fraser report gives a sample, where it is not this table's (read 2026-12-22)
published_site <- c(F61128 = "199174_us_ed1", F60808 = "196209_us_ed1", F60813 = "23919_ds_ed1a",
                    F61123 = "203581_us_ed1a", F61124 = "203581_us_ed1b")
if (!all(names(published_site) %in% smp$id_lab) ||
      any(published_site == smp$site_id[match(names(published_site), smp$id_lab)])) {
  stop("published_site names a sample that is not here, or a site id that no longer differs", call. = FALSE)
}
pub <- unname(published_site[smp$id_lab])
control <- c(pass = "passed", fail = "failed", untested = "not reported")[smp$sample_inhib_status]
form <- trimws(smp$stream_name)
same_name <- !is.na(form) & !is.na(smp$gnis_name) & tolower(form) == tolower(smp$gnis_name)
cat(sprintf("eDNA samples upstream of the Quesnel's mouth: %d at %d places; ", nrow(smp),
            nrow(unique(cbind(sub("_ed.*$", "", smp$site_id))))),
    paste(names(table(smp$edna_call)), table(smp$edna_call), collapse = ", "), "\n", sep = "")
print(table(reach = smp$reach, group = smp$watershed_group_code))
print(table(rainbow = smp$rainbow, control = control))
print(data.frame(sample = smp$id_lab, site = smp$site_id, group = smp$watershed_group_code, atlas = smp$gnis_name,
                 form = form, distance_m = round(smp$distance_m, 1), coho = smp$n_co, control = unname(control),
                 rainbow = smp$rainbow, call = smp$edna_call), right = FALSE, row.names = FALSE)
reach_n <- table(factor(smp$reach, c("above the Nechako's mouth", "Nechako", "below the Nechako's mouth")))
if (nrow(smp) != 21L || any(smp$edna_call == "detection") || !identical(as.integer(reach_n), c(14L, 5L, 2L)) ||
      sum(smp$watershed_group_code == "NECR") != 5L || sum(smp$sample_inhib_status == "pass") != 2L) {
  stop("expected 21 eDNA samples, none a detection, 14 above the Nechako's mouth, 5 in NECR and 2 below, 2 with a ",
       "passed control (2026-12-22): the lab table or the placement has moved", call. = FALSE)
}
rec_edna <- data.frame(
  record_id = paste0("edna:", smp$id_lab),
  record_set = "edna",
  watershed_group_code = smp$watershed_group_code,
  waterbody = ifelse(is.na(smp$gnis_name), "(unnamed stream)", smp$gnis_name),
  date = gsub("/", "-", substr(smp$date_time_sample, 1, 10)),
  life_stage = NA_character_,
  activity = "eDNA water sample",
  agency = "New Graph Environment; lab: University of Northern British Columbia",
  source = "our 2025 eDNA samples, droplet digital PCR",
  source_ref = paste0("lab id ", smp$id_lab, "; site ", smp$site_id,
                      ifelse(is.na(pub), "", paste0(" (", pub, " in our published 2025 Fraser report)"))),
  count = NA_character_,
  detail = paste0("coho droplets ", smp$n_co, " over the sample's wells, most in one well ", smp$max_co,
                  " (the lab calls 4 or more a detection; call computed here); amplification control ", control,
                  "; rainbow trout ", smp$rainbow,
                  ifelse(same_name | is.na(form), "", paste0("; stream on the form: ", form)),
                  ifelse(smp$id_lab == "F61126", "; the lab's report prints 0.00 coho copies for this sample", "")),
  edna_call = smp$edna_call,
  stringsAsFactors = FALSE
)
stopifnot(!anyNA(as.Date(rec_edna$date, "%Y-%m-%d")))

recs <- rbind(cbind(rbind(rec_obs, rec_fdis, rec_nuseds), edna_call = NA_character_), rec_edna)
rownames(recs) <- NULL
stopifnot(!anyDuplicated(recs$record_id))
print(recs[, c("record_id", "watershed_group_code", "waterbody", "date", "source")], right = FALSE)
if (nzchar(out)) {
  readr::write_csv(recs, out, na = "")
  cat("wrote", nrow(recs), "records to", basename(out), "\n")
}
