# scripts/0240-fdis-evidence.R
# ---------------------------------------------------------------------------
# FDIS electrofishing export: size classes and the CH / char evidence tables. Issue #18.
# Consumer: NewGraphEnvironment/link#284 (CH and BT habitat-threshold calibration).
#
# WHY / DESIGN NOTES (measurements in research/fdis_export.md):
#   - Size classes come from data/fdis_size_breaks.csv, one row per class with its basis.
#     They are set from the FDIS length distributions and checked against maturity codes.
#   - CHAR GROUP: BT, DV and the recorded hybrids/ambiguities (BT/DV, DV/BT, DVxBT) are kept
#     as recorded AND summed into `char`. Juveniles cannot be told apart in the field, and
#     much interior "DV" is bull trout. Which rule applies where is link#284's decision, not
#     this script's; both columns are here so it can be made.
#   - CH gives REARING evidence only: EF catches no adult CH.
#   - SPAWNER EVIDENCE for char is maturity, not length: SP or ST at any date, or M in
#     Aug-Oct. Length >= 350 mm alone is a migratory adult, which may be foraging.
#   - Rows are SITE VISITS, so a multi-pass site counts once. Absence of a focal species
#     is asserted only where the visit has a known catch (fish of other species, or NFC).
#   - measured_vs_modelled is reported only where the FWA width is MODELLED: FWA's
#     FIELD_MEASUREMENT widths are these same FISS sites.
#   - SITE SPAN (#23, #231): fdis_sites.csv carries the stretch each visit fished, upstream_route_measure, from its
#     downstream_route_measure up its blue line for the fished length and cut at the line's top (flag_span_capped),
#     by knw_fdis_span(); a missing, zero or sentinel fished length gives none.
#   - PLACEMENT is 0230's (#91): fdis_sites.csv carries how each visit reached its stream
#     (snap_method, snap_confirmed, snap_moved, nearest_distance_m). flag_far_snap in
#     data/fdis_evidence.csv is 0230's limits (snap_limit unconfirmed, snap_limit_code confirmed),
#     while data/fiss_evidence.csv (0250), which binds with it by row, keeps 100 m on
#     fwa_indexpoint(): one column, two placements.
#
# INPUT:  data/fdis/build/{sites,catch,fish,passes,pass_catch,catch_age,pass_catch_age}.rds (from 0230; BUILD_DIR names
#         another build's directory, and then SITES_DIR one to write to in place of data/fdis/derived),
#         data/fdis_size_breaks.csv
#         Size classing is knw_size_class() from the package (shared with 0250).
# OUTPUT: data/fdis/derived/fdis_sites.{csv,gpkg}  one row per site visit: placement, measured
#                                        and modelled habitat, effort, catch status, focal
#                                        counts (ignored; 0299 publishes the csv)
#         data/fdis/derived/fdis_passes.csv      one row per pass of a kept visit (#225; ignored, 0299 publishes)
#         data/fdis/derived/fdis_pass_catch.csv  pass x species code caught (#225; ignored, 0299 publishes)
#         data/fdis/derived/fdis_catch_age.csv       site visit x species x age code counted (#245; ignored, 0299
#                                                    publishes); data/fdis_age_codes.csv reads the codes
#         data/fdis/derived/fdis_pass_catch_age.csv  pass x species x age code counted (#245; ignored, 0299 publishes)
#         data/fdis_evidence.csv         site visit x focal species x size class (measured
#                                        fish), plus counted-but-unmeasured and spawner rows;
#                                        `source`/`method` match data/fiss_evidence.csv (0250)
#         data/fdis_summary_ch_bt.csv    site-level distributions of measured gradient and
#                                        width by species x class, against current thresholds
#         data/fdis_maturity_check.csv   size class x maturity code agreement
# RUN:    Rscript scripts/0240-fdis-evidence.R   (after 0230, from the repo root)
#         ONLY=passes Rscript scripts/0240-fdis-evidence.R   writes fdis_passes.csv, fdis_pass_catch.csv and the two age
#                 CSVs alone, from 0230's passes and age tables, and nothing else: on a build restored from the archive
#                 (0336 PULL=TRUE, then HAULS=recorded PLACE=FALSE 0230), whose fdis_sites.csv and tracked tables a full
#                 run would rewrite (#246)
#         BUILD_DIR=<dir> SITES_DIR=<dir> Rscript scripts/0240-fdis-evidence.R   on a build of its own (#499); the
#                 tracked tables are written as ever, and a build that moves no catch leaves them unchanged
# ---------------------------------------------------------------------------
suppressMessages({ library(dplyr); library(readr); library(tidyr); library(DBI); library(RPostgres) })
pkgload::load_all(quiet = TRUE)

# a build of its own (0230's BUILD_DIR, #499) takes a site-table directory of its own, so it never replaces the table
# the published build's readers hold to that build
build <- Sys.getenv("BUILD_DIR", "data/fdis/build")
derived <- Sys.getenv("SITES_DIR", "data/fdis/derived")
if (!.knw_same_dir(build, "data/fdis/build") && .knw_same_dir(derived, .knw_evidence_dir_default)) {
  stop("BUILD_DIR is a build of its own (", build, "): set SITES_DIR to a directory of its own for its site table")
}
only <- Sys.getenv("ONLY")
if (!only %in% c("", "passes")) stop("ONLY is '", only, "': leave it unset, or write passes")
sites <- readRDS(file.path(build, "sites.rds"))

# the passes as 0230 kept them (knw_fdis_passes(), #225), for 0299 to publish beside the site table. A build restored
# from the archive (0336 PULL=TRUE) holds no passes: HAULS=recorded PLACE=FALSE 0230 rebuilds them from the export
# before placement with no database and leaves the restored sites.rds alone (#246; HAULS=recorded for a build from
# before #499). Without them, or with passes of other visits, any
# older pass CSVs are removed, so 0299 refuses a v3 rather than publish passes of another build. The age tables (#245)
# ride with the passes, built by the same PLACE=FALSE 0230: absent (a build made before them), the pass CSVs are still
# written and any older age CSVs removed; present, they must sum over ages to this build's counted numbers, catch.rds on
# its kept visits and pass_catch.rds (.knw_age_sum_check(), 0230's own check: a table from another run, or one emptied,
# fails it), and pass_catch_age.rds's site_visit must be its KEY's, or every older age CSV is removed and nothing is
# written
age_csv <- c("fdis_catch_age.csv", "fdis_pass_catch_age.csv")
write_passes <- function(site_visits) {
  f_pass <- file.path(build, c("passes.rds", "pass_catch.rds"))
  if (!all(file.exists(f_pass))) {
    unlink(file.path(derived, c("fdis_passes.csv", "fdis_pass_catch.csv")))
    unlink(file.path(derived, age_csv))
    message("No passes in ", build, " (a build restored from the archive?): run PLACE=FALSE scripts/0230 (with ",
            "HAULS=recorded for a build from before #499), then ONLY=passes scripts/0240, to write fdis_passes.csv, ",
            "fdis_pass_catch.csv and the age CSVs")
    return(invisible(c(passes = FALSE, age = FALSE)))
  }
  pass_tab <- readRDS(f_pass[1])
  pass_catch_tab <- readRDS(f_pass[2])   # both read before either is written, so a failed read splits no pair
  if (!setequal(pass_tab$site_visit, site_visits)) {
    unlink(file.path(derived, c("fdis_passes.csv", "fdis_pass_catch.csv", age_csv)))
    stop("passes.rds is not the passes of sites.rds (older pass CSVs removed): remove passes.rds and pass_catch.rds, ",
         "then run PLACE=FALSE scripts/0230 (HAULS=recorded for a build from before #499) and ONLY=passes scripts/0240")
  }
  f_age <- file.path(build, c("catch_age.rds", "pass_catch_age.rds"))
  has_age <- all(file.exists(f_age))
  if (has_age) {
    catch_age_tab <- readRDS(f_age[1])
    pass_catch_age_tab <- readRDS(f_age[2])
    catch_tab <- readRDS(file.path(build, "catch.rds"))
    ok <- tryCatch({
      .knw_age_sum_check(catch_age_tab, catch_tab[catch_tab$site_visit %in% site_visits, ], c("site_visit", "species_code"),
                         "catch.rds")
      .knw_age_sum_check(pass_catch_age_tab, pass_catch_tab, c("KEY", "species_code"), "pass_catch.rds")
      ""
    }, error = function(e) conditionMessage(e))
    pass_sv <- pass_tab$site_visit[match(pass_catch_age_tab$KEY, pass_tab$KEY)]
    if (!nzchar(ok) && !identical(pass_sv, pass_catch_age_tab$site_visit)) ok <- "a pass's site_visit is not its KEY's"
    if (nzchar(ok)) {
      unlink(file.path(derived, age_csv))
      stop("catch_age.rds or pass_catch_age.rds is not this build's (", ok, "; older age CSVs removed, nothing ",
           "written): remove both, then run PLACE=FALSE scripts/0230 (HAULS=recorded for a build from before #499) and ",
           "ONLY=passes scripts/0240")
    }
  }
  dir.create(derived, showWarnings = FALSE)
  write_csv(pass_tab, file.path(derived, "fdis_passes.csv"), na = "")
  write_csv(pass_catch_tab, file.path(derived, "fdis_pass_catch.csv"), na = "")
  if (has_age) {
    write_csv(catch_age_tab, file.path(derived, "fdis_catch_age.csv"), na = "")
    write_csv(pass_catch_age_tab, file.path(derived, "fdis_pass_catch_age.csv"), na = "")
  } else {
    unlink(file.path(derived, age_csv))
    message("No age tables in ", build, " (a build made before #245, or restored from the archive): run PLACE=FALSE ",
            "scripts/0230 (HAULS=recorded for a build from before #499), then ONLY=passes scripts/0240, to write ",
            paste(age_csv, collapse = " and "))
  }
  invisible(c(passes = TRUE, age = has_age))
}
# first on both paths (site_out below holds sites.rds's visits), so a mismatch stops before anything else is written
wrote_passes <- write_passes(sites$site_visit)
if (only == "passes") {
  if (wrote_passes[["passes"]]) {
    message("ONLY=passes: wrote fdis_passes.csv, fdis_pass_catch.csv",
            if (wrote_passes[["age"]]) paste0(", ", paste(age_csv, collapse = ", ")) else "", "; nothing else")
  }
  quit(save = "no", status = 0)
}
catch <- readRDS(file.path(build, "catch.rds"))
fish  <- readRDS(file.path(build, "fish.rds"))
breaks <- read_csv("data/fdis_size_breaks.csv", col_types = "cccccc") |>
  mutate(length_min_mm = as.numeric(length_min_mm), length_max_mm = as.numeric(length_max_mm))

species_codes <- read_csv("data/fdis_species_codes.csv", col_types = cols(.default = "c"), na = "")
char_codes <- species_codes$code[species_codes$species_group == "char"]
group_of <- function(sp) {
  g <- species_codes$species_group[match(sp, species_codes$code)]
  if_else(is.na(g) | g == "", NA_character_, g)
}

# thresholds in force (fresh parameters_habitat_thresholds.csv, bcfishpass values)
thresholds <- tribble(
  ~species_group, ~spawn_gradient_max_pct, ~spawn_cw_min_m, ~rear_gradient_max_pct, ~rear_cw_min_m,
  "CH",           4.49,                    4,               5.49,                   1.5,
  "char",         5.49,                    2,               10.49,                  1.5
)

# ---- major drainage (first FWA watershed-code segment) ----------------------
# bigint = "numeric": 0230 stores the FWA ids as doubles (#91)
conn <- DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
lf <- unique(na.omit(sites$linear_feature_id))
basin <- DBI::dbGetQuery(conn, "SELECT linear_feature_id, left(fwa_watershed_code, 3) AS fwa_basin
                                  FROM whse_basemapping.fwa_stream_networks_sp
                                 WHERE linear_feature_id = ANY($1::bigint[])",
                         params = list(paste0("{", paste(format(lf, scientific = FALSE, trim = TRUE), collapse = ","), "}")))
# each blue line's top measure, where a visit's fished span is cut (knw_fdis_span())
blk <- paste0("{", paste(format(unique(na.omit(sites$blue_line_key)), scientific = FALSE, trim = TRUE), collapse = ","),
              "}")
line_top <- DBI::dbGetQuery(conn, "SELECT blue_line_key, max(upstream_route_measure) AS line_top_m
                                     FROM whse_basemapping.fwa_stream_networks_sp
                                    WHERE blue_line_key = ANY($1::bigint[]) GROUP BY blue_line_key",
                            params = list(blk))
DBI::dbDisconnect(conn)
sites <- sites |> left_join(basin, by = "linear_feature_id")
span <- knw_fdis_span(sites$downstream_route_measure, sites$fished_length_m,
                      line_top$line_top_m[match(sites$blue_line_key, line_top$blue_line_key)])
sites$upstream_route_measure <- span$upstream_route_measure
sites$span_capped <- span$flag_span_capped

# ---- measured fish -> size class --------------------------------------------
# knw_size_class() (pkg/R/size_class.R): half-open classes, and an error if the breaks
# leave a measured fish in zero or several classes
ff <- fish |>
  mutate(species_group = group_of(species_code)) |>
  filter(!is.na(species_group)) |>
  left_join(sites |> select(site_visit, month), by = "site_visit") |>
  mutate(size_class = knw_size_class(species_group, length_mm, breaks),
         spawner = species_group == "char" &
           (maturity_code %in% c("SP", "ST") | (maturity_code == "M" & month %in% 8:10)))

# ---- maturity check (SP/ST vs IM only: MT median is 135 mm, so MT is not "mature") ----
mat <- ff |>
  filter(species_group == "char", maturity_code %in% c("IM", "SP", "ST"), !is.na(size_class)) |>
  count(maturity = if_else(maturity_code == "IM", "IM", "SP/ST"), size_class) |>
  group_by(maturity) |> mutate(share = round(n / sum(n), 3)) |> ungroup()
write_csv(mat, "data/fdis_maturity_check.csv", na = "")
print(mat)

# ---- evidence: site visit x species x class ---------------------------------
by_class <- ff |>
  filter(!is.na(size_class)) |>
  count(site_visit, species_code, species_group, size_class, name = "n")
spawners <- ff |> filter(spawner) |>
  count(site_visit, species_code, species_group, name = "n") |>
  mutate(size_class = "spawner_evidence")
unmeasured <- catch |>
  mutate(species_group = group_of(species_code)) |>
  filter(!is.na(species_group)) |>
  left_join(ff |> filter(is.na(size_class)) |> count(site_visit, species_code, name = "n_nolength"),
            by = c("site_visit", "species_code")) |>
  transmute(site_visit, species_code, species_group, size_class = "unmeasured",
            # counted fish with no length, plus measured rows whose length is missing
            n = pmax(n_caught - n_measured, 0) + coalesce(n_nolength, 0L)) |>
  filter(is.na(n) | n > 0)   # NA = a sentinel count: presence with unknown abundance
evidence <- bind_rows(by_class, unmeasured, spawners) |>
  left_join(catch |> select(site_visit, species_code, n_caught, n_measured, min_length_mm,
                            max_length_mm, flag_counts_lt_measured),
            by = c("site_visit", "species_code")) |>
  arrange(site_visit, species_code, size_class)

n_focal_measured <- nrow(ff)

# ---- site table -------------------------------------------------------------
focal <- catch |>
  mutate(col = case_when(species_code == "CH" ~ "n_ch", species_code == "BT" ~ "n_bt",
                         species_code == "DV" ~ "n_dv",
                         species_code %in% char_codes ~ "n_char_other", TRUE ~ NA_character_)) |>
  filter(!is.na(col)) |>
  # NA = caught but the count was a sentinel; presence is carried separately below
  group_by(site_visit, col) |>
  summarise(n = if (all(is.na(n_caught))) NA_real_ else sum(n_caught, na.rm = TRUE), .groups = "drop") |>
  pivot_wider(names_from = col, values_from = n, values_fill = 0)
presence <- catch |>
  mutate(species_group = group_of(species_code)) |>
  filter(!is.na(species_group)) |>
  distinct(site_visit, species_group) |>
  mutate(v = TRUE) |>
  pivot_wider(names_from = species_group, values_from = v, names_prefix = "present_", values_fill = FALSE)
site_out <- sites |>
  left_join(focal, by = "site_visit") |>
  left_join(presence, by = "site_visit") |>
  mutate(across(any_of(c("n_ch", "n_bt", "n_dv", "n_char_other")), ~ if_else(is.na(.x) & site_visit %in% focal$site_visit, .x, coalesce(.x, 0))),
         n_char = n_bt + n_dv + n_char_other,
         across(c(present_CH, present_char), ~ coalesce(.x, FALSE)),
         cw_comparable = channel_width_source == "MODELLED" & !is.na(channel_width_m)) |>
  # the span's flag is named here, beside its measure, not swept up by starts_with("flag_") below
  select(site_visit, watershed_group_code, fwa_basin, blue_line_key, downstream_route_measure,
         upstream_route_measure, flag_span_capped = span_capped, linear_feature_id, distance_to_stream, snap_method,
         snap_confirmed, snap_moved, nearest_distance_m,
         gnis_name, utm_zone, utm_easting, utm_northing,
         date, year, month, n_pass, fishing_time_s, area_m2, fished_length_m, agency, data_set,
         gradient_pct, gradient2_pct, channel_width_m, wetted_width_m, n_cw_measures, bed_dominant,
         water_temp_c, fwa_gradient_pct, stream_order, edge_type, modelled_channel_width_m,
         channel_width_source, cw_comparable, mad_m3s,
         catch_status, n_caught_all, flag_count_unknown, species_caught, blocks_absence_of,
         present_CH, present_char,
         n_ch, n_bt, n_dv, n_char_other, n_char,
         starts_with("flag_"), habitat_conflict, grad_sentinel, cw_sentinel, has_habitat,
         ws50_checked)
# the site table (~17 MB) and its points are too large to churn in git: they go to
# data/fdis/derived/ (ignored); 0299 publishes the site table (see scripts/README.md)
dir.create(derived, showWarnings = FALSE)
write_csv(site_out, file.path(derived, "fdis_sites.csv"), na = "")
if (!setequal(site_out$site_visit, sites$site_visit)) stop("the site table lost or gained visits")
site_pts <- site_out |> filter(!flag_no_utm) |> group_split(utm_zone) |>
  lapply(\(d) sf::st_transform(sf::st_as_sf(d, coords = c("utm_easting", "utm_northing"),
                                           crs = 32600 + d$utm_zone[1], remove = FALSE), 3005)) |>
  dplyr::bind_rows()
sf::st_write(site_pts, file.path(derived, "fdis_sites.gpkg"), layer = "fdis_sites",
             delete_dsn = TRUE, quiet = TRUE)
# evidence carries the site attributes a calibration needs, so it stands alone for presence;
# absence needs the site table
evidence <- evidence |>
  left_join(site_out |> select(site_visit, watershed_group_code, fwa_basin, blue_line_key,
                               downstream_route_measure, month, year, gradient_pct,
                               channel_width_m, fwa_gradient_pct, modelled_channel_width_m,
                               channel_width_source, flag_far_snap, flag_ws50_mismatch),
            by = "site_visit") |>
  # the same shape as data/fiss_evidence.csv (0250), so the two bind by row
  mutate(source = "fdis", method = "electrofishing")
write_csv(evidence, "data/fdis_evidence.csv", na = "")

# ---- summary for link#284: one value per site, not per fish ------------------
usable <- site_out |> filter(!flag_not_placed, !flag_junk_date, catch_status != "unknown")
present <- bind_rows(
  evidence |> filter(size_class != "unmeasured") |> distinct(site_visit, species_group, size_class),
  # 87% of counted CH carry no length, so presence at any size is its own row
  usable |> transmute(site_visit, CH = present_CH, char = present_char) |>
    pivot_longer(c(CH, char), names_to = "species_group", values_to = "present") |>
    filter(present) |> transmute(site_visit, species_group, size_class = "present_any_size")
)
# absence needs a known catch: not where a general or unidentified code could have been the
# species (data/fdis_species_codes.csv, blocks_absence_of)
absent <- usable |>
  transmute(site_visit,
            CH   = !present_CH   & !grepl("CH", blocks_absence_of),
            char = !present_char & !grepl("char", blocks_absence_of)) |>
  pivot_longer(c(CH, char), names_to = "species_group", values_to = "absent") |>
  filter(absent) |> transmute(site_visit, species_group, size_class = "absent")
q <- function(v, p) if (sum(!is.na(v)) >= 5) unname(quantile(v, p, na.rm = TRUE)) else NA_real_
summ <- bind_rows(present, absent) |>
  inner_join(usable, by = "site_visit") |>
  left_join(thresholds, by = "species_group") |>
  group_by(species_group, size_class) |>
  summarise(
    sites = n(),
    sites_measured_gradient = sum(!is.na(gradient_pct)),
    gradient_q10 = q(gradient_pct, .1), gradient_q50 = q(gradient_pct, .5), gradient_q90 = q(gradient_pct, .9),
    share_above_rear_gradient_max = round(mean(gradient_pct > rear_gradient_max_pct, na.rm = TRUE), 3),
    share_above_spawn_gradient_max = round(mean(gradient_pct > spawn_gradient_max_pct, na.rm = TRUE), 3),
    sites_measured_cw = sum(!is.na(channel_width_m)),
    cw_q10 = q(channel_width_m, .1), cw_q50 = q(channel_width_m, .5), cw_q90 = q(channel_width_m, .9),
    share_below_rear_cw_min = round(mean(channel_width_m < rear_cw_min_m, na.rm = TRUE), 3),
    share_below_spawn_cw_min = round(mean(channel_width_m < spawn_cw_min_m, na.rm = TRUE), 3),
    fwa_gradient_q50 = q(fwa_gradient_pct, .5), fwa_gradient_q90 = q(fwa_gradient_pct, .9),
    .groups = "drop"
  ) |>
  mutate(across(where(is.double), ~ round(.x, 2)))
write_csv(summ, "data/fdis_summary_ch_bt.csv", na = "")
print(summ, width = 250, n = Inf)

message(sprintf("fdis_sites: %d rows | fdis_evidence: %d rows | focal measured fish: %d",
                nrow(site_out), nrow(evidence), n_focal_measured))
