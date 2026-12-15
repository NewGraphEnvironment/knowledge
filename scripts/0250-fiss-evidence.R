# scripts/0250-fiss-evidence.R
# ---------------------------------------------------------------------------
# FISS .xls Step 3 (individual fish) and Step 2 (counts, life stage) -> size-class evidence
# in the data/fdis_evidence.csv shape. Issue #21; supplements #18 (0230/0240).
# Consumer: NewGraphEnvironment/link#284.
#
# WHY / DESIGN NOTES:
#   - The FDIS export stops at 2020/2022 and at electrofishing. Fish Data Submission
#     workbooks carry later years and every method (minnow trap, angling, gill net, boat EF),
#     which is where adult and large-river fish can appear at all.
#   - Grain is the SITE (0220's site_key = report_id:reference_number) x species x size class
#     x method. Method stays in the key because it is what this source adds; FDIS rows are
#     all "electrofishing".
#   - Classing is knw_size_class() on data/fdis_size_breaks.csv, the same breaks as 0240.
#     Spawner evidence is the 0240 rule on maturity: SP or ST at any date, M in Aug-Oct.
#   - A report spans several watershed groups and 0220 parses its workbook once per group,
#     so each report is taken from ONE group (the first, alphabetically, that parsed it).
#   - DEDUPE AGAINST FDIS: there is no shared key (FDIS keys on its own fshclctn_id). A FISS
#     site is the same survey as an FDIS site visit when they share the date and UTM zone,
#     sit within 50 m, and share at least one fish of the same species and length. FDIS is
#     electrofishing only, so at such a site only the electrofishing rows are dropped; other
#     methods at the same site are new evidence and stay.
#   - The 50 m site radius is not sensitive: from 50 m to 2 km the length-matched sites go
#     from 2,796 to 2,838 and the extra matches are mostly weak (under half the site's fish).
#   - LABEL vs CLASS: Step 2 `stage` is the submitter's call, on a row, not a fish. It is
#     compared with the length class two ways: each Step 3 fish whose site x species x method
#     carries exactly one stage, and each staged Step 2 row whose min and max length fall in
#     one class. NGE's own reporting template assigns stage from length by a fixed rule
#     (fry <= 65, parr <= 110, juvenile <= 140, adult > 140 mm). `label_eq_length_rule` marks
#     labels that rule reproduces. It is descriptive, NOT authorship: a real field call of
#     "adult" on a 300 mm char matches it too, and the harvest records no submitter.
#   - Unmeasured fish: Step 2 total minus Step 3 measured, per site x species x method,
#     floored at 0, as 0240 does with FDIS counts. A Step 2 species with no count and no
#     Step 3 fish is presence with unknown abundance (n = NA), as in 0240.
#   - PRESENCE SPECIES (#281): grayling (GR) is kept with its counts and no size class.
#     data/fdis_species_codes.csv gives GR no species_group, and stays so: it is a tracked source
#     of the methodology bundle, and a group there would send GR through 0240's size classing,
#     which has no GR breaks. So this script names GR itself (`presence_species`), gives
#     it its code as its group (`species_group = "GR"` here and nowhere in the codes table), and
#     writes its fish as `unmeasured` rows carrying n_caught; Step 3 lengths still set
#     min_length_mm and max_length_mm. Its electrofished fish at sites that are an FDIS survey drop
#     as every species' do (`presence_species_in_fdis` in the reconcile).
#   - SPECIES LABELS (#387): a label is a code or a name of data/fdis_species_codes.csv with case, punctuation and
#     spacing folded, or one of a written-out list (Peamouth, Lamprey); the reconcile's `labels_fold_unread` row
#     guards the fold, and the labels left unread are printed.
#   - ESTIMATES (#391): a Step 2 total that is fractional, or any total at a site with one, is an estimate (report
#     17042 estimated its high-abundance sites from a subsample), withheld from every count and kept as n_estimated in
#     data/fiss_site_species.csv; `step2_estimates_withheld` holds them to a count taken straight from the forms.
#   - SEEN FISH (#403): fish seen and not caught are no catch. They reach the forms three ways: a Step 2 total whose
#     comment says some or all were only seen (data/fiss_seen_rows.csv, read row by row; with fish a comment names
#     beyond its row), a Step 2 row whose method is an observation (snorkel, visual observation), and Step 3 fish
#     recorded by one (blank-method fish that inherit one included). They leave the counts after method inheritance
#     and the FDIS dedupe, so neither moves, and never reach the evidence or the label comparison. In
#     data/fiss_site_species.csv a unit keeps its row with n_caught the fish in hand (blank where every fish was seen)
#     and n_seen the fish seen: the larger of its Step 2 seen fish (in totals and beyond them) and its Step 3
#     observation fish, as n_caught takes the larger of counted and measured. n_seen is per unit and not additive
#     across methods: one fish can be recorded under two (51767:8's electrofishing row and its fish seen from above
#     the water). `step2_seen_withheld` holds the Step 2 seen fish to a count taken from the list and the forms.
#
# INPUT:  data/<wsg>/fiss_step3_fish_<wsg>.csv, fiss_step2_fishcoll_<wsg>.csv,
#         fiss_sites_<wsg>_all.csv (from 0220, every group that has them), each group read only when its
#         fiss_xls_reconcile.csv passed every check;
#         data/fdis/build/{sites,fish}.rds (from 0230); data/fdis_size_breaks.csv;
#         data/fdis_species_codes.csv; data/fiss_seen_rows.csv (#403).
#         Placement in the fwapg database (PG* environment variables).
# OUTPUT: data/fiss_evidence.csv            site x species x class x method, fdis shape plus
#                                           `source` and `method`
#         data/fiss_fdis_overlap.csv        per report: electrofished fish, fish matched in
#                                           FDIS, sites judged the same survey
#         data/fiss_stage_vs_class.csv      submitter life-stage label vs length class, per fish
#                                           and per Step 2 row, with the disagreement rate
#         data/fiss_evidence_reconcile.csv  every Step 3 fish accounted for; stop() on failure
#         data/fiss_site_species.csv        every site x species x method, all species, whether its Step 1 site
#                                           exists (`step1`), the Step 1 date, the
#                                           Step 2 dates in and out, UTM, fish caught, the totals estimated
#                                           (n_estimated, #391), the fish seen (n_seen, #403) and the FDIS judgement:
#                                           data-raw/workbook_bcfishobs_class.R's input (#333)
# RUN:    Rscript scripts/0250-fiss-evidence.R   (after 0220 for each group and 0230, repo root)
# ---------------------------------------------------------------------------
suppressMessages({
  library(dplyr); library(readr); library(tidyr); library(stringr); library(purrr)
  library(sf); library(DBI); library(RPostgres)
})
sf::sf_use_s2(FALSE)
pkgload::load_all(quiet = TRUE)

snap_tol_m  <- 500   # fwa_indexpoint search radius, as 0230 before #91 (0230 now snaps with fresh and the 1:50k code)
snap_flag_m <- 100   # farther snaps are flagged, not dropped, as 0230 before #91
same_site_m <- 50    # FISS site vs FDIS site visit, same date and zone
presence_species <- "GR"   # kept with counts and no size class (#281): see the header

na_str <- c("", "NA", "na", "n/a", "N/A", "UN", "-")
rd <- function(f) read_csv(f, col_types = cols(.default = col_character()), na = na_str,
                           show_col_types = FALSE)
num <- function(x) suppressWarnings(as.numeric(x))

# ---- inputs, one owner group per report ------------------------------------
wsgs <- sort(basename(dirname(Sys.glob("data/*/fiss_step3_fish_*.csv"))))
stopifnot("no fiss_step3_fish_<wsg>.csv found; run 0220 first" = length(wsgs) > 0)
# 0220 writes a group's tables before its last reconcile stop()s, so a group is read only when its reconcile is there
# and passed every check: tables from a failed run are never taken as evidence
for (w in wsgs) {
  f <- file.path("data", w, "fiss_xls_reconcile.csv")
  if (!file.exists(f)) stop(f, " missing: re-run 0220 for ", toupper(w), call. = FALSE)
  rc <- read_csv(f, col_types = cols(.default = col_character()), show_col_types = FALSE)
  if (!nrow(rc) || !all(rc$pass == "TRUE"))
    stop(toupper(w), "'s 0220 reconcile has a failed check (",
         paste(rc$check[rc$pass != "TRUE"], collapse = ", "), "): fix and re-run 0220 first", call. = FALSE)
  # the row marks a 0220 that writes average_gradient_percent in percent (#248); an earlier run's tables hold the
  # stored fraction under the same name, which this script would read as percent
  if (!"site_gradient_raw_outside_0_1" %in% rc$check)
    stop(toupper(w), "'s 0220 tables predate #248 (gradient as a fraction): re-run 0220 first", call. = FALSE)
}
load_part <- function(stem) map_dfr(wsgs, \(w) {
  f <- file.path("data", w, sprintf(stem, w))
  if (!file.exists(f)) stop(f, " missing: re-run 0220 for ", toupper(w), call. = FALSE)
  rd(f) |> mutate(wsg = w)
})
step3_all <- load_part("fiss_step3_fish_%s.csv")
step2_all <- load_part("fiss_step2_fishcoll_%s.csv")
sites_all <- load_part("fiss_sites_%s_all.csv")
# the owner is picked from all three tables: four reports have fish but no Step 1 sheet
owner <- bind_rows(distinct(sites_all, report_id, wsg), distinct(step2_all, report_id, wsg),
                   distinct(step3_all, report_id, wsg)) |>
  distinct(report_id, wsg) |> arrange(report_id, wsg) |>
  group_by(report_id) |> summarise(owner = first(wsg), n_groups = n(), .groups = "drop")
# a report parsed in several groups should parse to the same fish in each
fish_per_group <- step3_all |> count(report_id, wsg)
n_report_mismatch <- fish_per_group |> group_by(report_id) |>
  summarise(k = n_distinct(n), .groups = "drop") |> filter(k > 1) |> nrow()
own <- function(d) d |> inner_join(owner |> select(report_id, owner), by = "report_id") |>
  filter(wsg == owner) |> select(-owner)
step3 <- own(step3_all); step2 <- own(step2_all); sites <- own(sites_all)
stopifnot("site_key not unique after taking one group per report" = !anyDuplicated(sites$site_key))
message(sprintf("%d groups, %d reports (%d parsed in more than one group); %d Step 3 fish",
                length(wsgs), nrow(owner), sum(owner$n_groups > 1), nrow(step3)))

# ---- codes ------------------------------------------------------------------
species_codes <- read_csv("data/fdis_species_codes.csv", col_types = cols(.default = "c"), na = "")
# a label reads as a code or a name of the table with case, punctuation and spacing folded ("Trout Perch" is TP's
# "Trout-perch"), and as the codes a written-out list gives the names the forms write in other words (#387). A
# code-like label the table lacks (PMC, WSC, YSU ...) is left unread and listed, never guessed. The table itself is not
# edited: it is a tracked source of the methodology bundle
fold <- function(x) gsub("[^a-z0-9]", "", tolower(x))
label_alias <- c(peamouth = "PCC", lamprey = "L")
to_code <- function(label) {
  l <- fold(label)
  l[is.na(l) | l == ""] <- NA_character_
  by_code <- species_codes$code[match(l, fold(species_codes$code), incomparables = NA)]
  by_name <- species_codes$code[match(l, fold(species_codes$name), incomparables = NA)]
  coalesce(by_code, by_name, unname(label_alias[l]))
}
group_of <- function(code) {
  g <- species_codes$species_group[match(code, species_codes$code)]
  g <- if_else(is.na(g) | g == "", NA_character_, g)
  # a presence species is its own group; the codes table gives it none (#281)
  if_else(!is.na(code) & code %in% presence_species, code, g)
}
# Step 3 maturity is free text; FDIS codes it IM / M / MT / SP / ST
maturity_code_of <- function(x) {
  m <- tolower(str_squish(x))
  case_when(m == "immature" ~ "IM", m == "mature" ~ "M", m == "maturing" ~ "MT",
            m == "spawning" ~ "SP", m == "spent" ~ "ST", TRUE ~ NA_character_)
}
# methods: read by knw_fiss_method(), the one reading knw_fiss_visits() shares (#346)
method_of <- knw_fiss_method
is_ef <- function(method) coalesce(str_detect(method, "electrofishing"), FALSE)

# ---- sites: date, placement inputs ------------------------------------------
parse_date <- function(x) {
  serial <- num(x)
  out <- as.Date(serial, origin = "1899-12-30")   # Excel day serial, as entered
  txt <- is.na(serial) & !is.na(x)
  out[txt] <- as.Date(lubridate::parse_date_time(x[txt], c("dmy", "ymd"), quiet = TRUE))
  out
}
sites <- sites |>
  transmute(site_key, report_id, wsg, gazetted_name,
            date = parse_date(survey_date),
            utm_zone = num(utm_zone), utm_easting = num(utm_easting), utm_northing = num(utm_northing),
            # in percent: 0220 converts the template's stored fraction and refuses a value that is not one (#34, #248)
            gradient_pct = num(average_gradient_percent), channel_width_m = num(avg_channel_width_m)) |>
  mutate(year = as.integer(format(date, "%Y")), month = as.integer(format(date, "%m")),
         # the 0220 plausibility window for BC
         placeable = !is.na(utm_zone) & utm_zone %in% 8:11 &
           !is.na(utm_easting) & utm_easting >= 150000 & utm_easting <= 850000 &
           !is.na(utm_northing) & utm_northing >= 5300000 & utm_northing <= 6700000)
n_undated <- sum(is.na(sites$date))

# ---- fish and counts, coded -------------------------------------------------
breaks <- read_csv("data/fdis_size_breaks.csv", col_types = "cccccc") |>
  mutate(length_min_mm = as.numeric(length_min_mm), length_max_mm = as.numeric(length_max_mm))
fish <- step3 |>
  mutate(species_code = to_code(species), species_group = group_of(species_code),
         method = method_of(sampling_method), length_mm = num(length_mm),
         maturity_code = maturity_code_of(maturity)) |>
  left_join(sites |> select(site_key, month), by = "site_key")
# classed once, on the focal rows only: a presence species is never classed, and every other group goes to
# knw_size_class(), which refuses a group it has no breaks for
fish$size_class <- NA_character_
focal <- !is.na(fish$species_group) & !fish$species_group %in% presence_species
fish$size_class[focal] <- knw_size_class(fish$species_group[focal], fish$length_mm[focal], breaks)
unmapped <- fish |> filter(is.na(species_code), !is.na(species)) |> count(species, sort = TRUE)
# a total that is an estimate is no count of fish caught (#391): withheld from every count below and kept as
# total_estimated, which reaches data/fiss_site_species.csv as n_estimated (.knw_fiss_estimated(), the rule
# knw_fiss_nfc() reads too)
counts <- step2 |>
  mutate(species_code = to_code(species), species_group = group_of(species_code),
         method = method_of(sampling_method), total_number = num(total_number),
         estimated = .knw_fiss_estimated(site_key, total_number),
         total_estimated = if_else(estimated, total_number, NA_real_),
         total_number = if_else(estimated, NA_real_, total_number),
         min_length_mm = num(min_length_mm), max_length_mm = num(max_length_mm))
# fish seen and not caught (#403), read once one group per report is taken, so a report parsed in two groups is read
# once; .knw_fiss_seen() stops on a line that matches no form row. Marked here and withheld after method inheritance
# and the FDIS dedupe, which read every row as entered
seen_rows <- read_csv("data/fiss_seen_rows.csv", col_types = cols(.default = "c"), na = "", show_col_types = FALSE)
# every report is read here, so a line of a report no group parsed is a stale line, not another group's
stale <- setdiff(unique(str_squish(seen_rows$report_id)), unique(str_squish(step2_all$report_id)))
if (length(stale)) stop("data/fiss_seen_rows.csv names reports no group parsed: ", paste(stale, collapse = ", "),
                        call. = FALSE)
seen_read <- .knw_fiss_seen(step2, seen_rows, species_codes$code[species_codes$catch_class %in% "zero_catch"])
counts <- counts |> mutate(n_seen = seen_read$n_seen, all_seen = seen_read$all_seen)
# 1,143 Step 3 fish record no method. Where Step 2 names exactly one method for that species
# at the site (else for the site), it is theirs; otherwise the fish stay under a blank method
# rather than a guessed one. Per species first: a site that angled BT and trapped RB still
# says how its BT were caught (50296:7), and a blank key beside an angling key double counts.
one_method <- function(d, by) d |> filter(!is.na(method)) |> distinct(across(all_of(c(by, "method")))) |>
  group_by(across(all_of(by))) |> filter(n() == 1) |> ungroup()
m_sp   <- one_method(counts, c("site_key", "species_code")) |> rename(method_sp = method)
m_site <- one_method(counts, "site_key") |> rename(method_site = method)
fish <- fish |> left_join(m_sp, by = c("site_key", "species_code")) |> left_join(m_site, by = "site_key") |>
  mutate(method_inherited = is.na(method) & !is.na(coalesce(method_sp, method_site)),
         method = coalesce(method, method_sp, method_site)) |>
  select(-method_sp, -method_site)

# ---- dedupe against FDIS ----------------------------------------------------
fd_sites <- readRDS("data/fdis/build/sites.rds") |>
  filter(!flag_no_utm, !is.na(date)) |>
  select(site_visit, date, utm_zone, utm_easting, utm_northing)
fd_fish <- readRDS("data/fdis/build/fish.rds") |>
  filter(!is.na(length_mm), length_mm > 0) |>
  count(site_visit, species_code, length_mm, name = "n_fdis")
pairs <- sites |> filter(placeable, !is.na(date)) |>
  select(site_key, date, utm_zone, utm_easting, utm_northing) |>
  inner_join(fd_sites, by = c("date", "utm_zone"), suffix = c("", "_fd"), relationship = "many-to-many") |>
  filter(sqrt((utm_easting - utm_easting_fd)^2 + (utm_northing - utm_northing_fd)^2) <= same_site_m) |>
  distinct(site_key, site_visit)
ef_lengths <- fish |> filter(is_ef(method), !is.na(species_code), !is.na(length_mm), length_mm > 0) |>
  count(site_key, species_code, length_mm, name = "n_fiss")
# multiset: an FDIS row repeated k times is k fish. Each FDIS fish is matched once: within an
# FDIS length cell, FISS sites take fish in turn until the cell is used up (the same survey
# submitted in two reports pairs one visit with two sites). A FISS cell is then capped at its
# own count, since one FISS site can pair with two FDIS visits.
matched <- pairs |>
  inner_join(ef_lengths, by = "site_key", relationship = "many-to-many") |>
  inner_join(fd_fish, by = c("site_visit", "species_code", "length_mm")) |>
  arrange(site_visit, species_code, length_mm, site_key) |>
  group_by(site_visit, species_code, length_mm) |>
  mutate(alloc = pmin(n_fiss, pmax(0, n_fdis - (cumsum(n_fiss) - n_fiss)))) |>
  group_by(site_key, species_code, length_mm) |>
  summarise(n_matched = min(first(n_fiss), sum(alloc)), .groups = "drop") |>
  filter(n_matched > 0)
# which sites ARE the FDIS survey is decided before allocation: when one survey was submitted
# in two reports, the second site's allocation is 0 but its fish are in FDIS all the same
in_fdis_sites <- pairs |>
  inner_join(ef_lengths, by = "site_key", relationship = "many-to-many") |>
  semi_join(fd_fish, by = c("site_visit", "species_code", "length_mm")) |>
  distinct(site_key) |> pull(site_key)
overlap <- fish |> filter(is_ef(method)) |>
  group_by(report_id) |>
  summarise(ef_fish = n(), ef_fish_measured = sum(!is.na(length_mm) & length_mm > 0), .groups = "drop") |>
  full_join(matched |> left_join(sites |> select(site_key, report_id), by = "site_key") |>
              group_by(report_id) |>
              summarise(fish_matched = sum(n_matched), sites_in_fdis = n_distinct(site_key), .groups = "drop"),
            by = "report_id") |>
  mutate(across(c(ef_fish, ef_fish_measured, fish_matched, sites_in_fdis), ~ coalesce(.x, 0L)),
         share_matched = round(fish_matched / pmax(ef_fish_measured, 1L), 3)) |>
  arrange(desc(fish_matched), report_id)
write_csv(overlap, "data/fiss_fdis_overlap.csv", na = "")
# at a site that is an FDIS survey, a fish with no method is taken as electrofished too
drop_fdis <- function(d) d |> mutate(in_fdis = site_key %in% in_fdis_sites & (is_ef(method) | is.na(method)))
fish <- drop_fdis(fish); counts <- drop_fdis(counts)
# what was caught: a total less its seen fish, and nothing of a row whose every fish was seen (NA, never 0); a Step 3
# fish recorded by an observation method, its own or inherited, was seen (#403)
counts <- counts |> mutate(total_caught = if_else(all_seen, NA_real_, total_number - coalesce(n_seen, 0)))
fish <- fish |> mutate(seen = .knw_fiss_observation(method))
message(sprintf("FDIS overlap: %d sites, %d electrofished fish dropped (%d matched by length)",
                length(in_fdis_sites), sum(fish$in_fdis), sum(matched$n_matched)))

# ---- every workbook site x species x method, the bcfishobs classes' input (#333) ----
# every species, not only those with a size-class group, with the site's dates and UTM and 0250's FDIS judgement;
# a species is its code where data/fdis_species_codes.csv reads the label, else the label as written (`species`).
# No-fish entries go, as knw_fiss_nfc() reads them, and so does a species recorded with 0 caught and nothing measured
zero_codes <- species_codes$code[species_codes$catch_class %in% "zero_catch"]
no_fish <- function(label) {
  l <- str_squish(label)
  coalesce(str_detect(tolower(l), "no fish") | toupper(l) %in% zero_codes, FALSE)
}
key_ss <- c("site_key", "species_code", "species", "method")
ss_rows <- function(d) {
  d |>
    filter(!is.na(.data$species), !no_fish(.data$species)) |>
    mutate(species = if_else(is.na(.data$species_code), str_squish(.data$species), NA_character_))
}
ss_counts <- ss_rows(counts) |>
  group_by(across(all_of(key_ss))) |>
  summarise(report_id = first(report_id), wsg = first(wsg), in_fdis = any(in_fdis),
            n_counted = if (all(is.na(total_caught))) NA_real_ else sum(total_caught, na.rm = TRUE),
            n_seen_s2 = if (all(is.na(n_seen))) NA_real_ else sum(n_seen, na.rm = TRUE),
            n_estimated = if (all(is.na(total_estimated))) NA_real_ else sum(total_estimated, na.rm = TRUE),
            date_in = suppressWarnings(min(parse_date(date_in), na.rm = TRUE)),
            date_out = suppressWarnings(max(parse_date(date_out), na.rm = TRUE)), .groups = "drop")
ss_fish <- ss_rows(fish) |>
  group_by(across(all_of(key_ss))) |>
  summarise(report_id = first(report_id), wsg = first(wsg), in_fdis = any(in_fdis), n_measured = sum(!seen),
            n_seen_s3 = sum(seen), .groups = "drop")
# fish a comment names as seen beyond its row's total (#403), a unit of their own where no row records them
ss_beyond <- seen_read$beyond |>
  mutate(species_code = to_code(species), method = method_of(sampling_method),
         in_fdis = site_key %in% in_fdis_sites & is_ef(method)) |>
  ss_rows() |>
  inner_join(select(owner, report_id, wsg = owner), by = "report_id") |>
  group_by(across(all_of(key_ss))) |>
  summarise(report_id_b = first(report_id), wsg_b = first(wsg), in_fdis_b = any(in_fdis),
            n_seen_beyond = sum(n_seen), .groups = "drop")
site_species <- full_join(ss_counts, ss_fish, by = key_ss, suffix = c("", "_s3")) |>
  full_join(ss_beyond, by = key_ss) |>
  mutate(report_id = coalesce(report_id, report_id_s3, report_id_b), wsg = coalesce(wsg, wsg_s3, wsg_b),
         in_fdis = coalesce(in_fdis, FALSE) | coalesce(in_fdis_s3, FALSE) | coalesce(in_fdis_b, FALSE),
         n_measured = coalesce(n_measured, 0L),
         n_caught = if_else(is.na(n_counted) & n_measured == 0, NA_real_, pmax(coalesce(n_counted, 0), n_measured)),
         # the fish seen: those of the Step 2 totals and beyond them, or the Step 3 fish recorded by an observation
         # method, whichever is larger; blank where none was seen
         n_seen = pmax(coalesce(n_seen_s2, 0) + coalesce(n_seen_beyond, 0), coalesce(n_seen_s3, 0L)),
         n_seen = if_else(n_seen > 0, n_seen, NA_real_),
         # a unit whose every fish was seen has no fish in hand: blank, not 0
         n_caught = if_else(n_caught %in% 0 & !is.na(n_seen), NA_real_, n_caught),
         across(c(date_in, date_out), ~ if_else(is.finite(.x), .x, as.Date(NA)))) |>
  filter(is.na(n_caught) | n_caught > 0) |>
  left_join(select(sites, site_key, date, utm_zone, utm_easting, utm_northing, placeable), by = "site_key") |>
  transmute(site_key, report_id, wsg, step1 = site_key %in% sites$site_key, date, date_in, date_out, utm_zone,
            utm_easting, utm_northing, placeable = coalesce(placeable, FALSE), species_code, species, method, n_caught,
            n_estimated, n_seen, in_fdis)
site_species <- site_species[order(site_species$site_key, site_species$species_code, site_species$species,
                                   site_species$method, method = "radix"), ]
stopifnot("a workbook site x species x method appears twice" = !anyDuplicated(site_species[key_ss]))
write_csv(site_species, "data/fiss_site_species.csv", na = "")

# ---- evidence ---------------------------------------------------------------
ff <- fish |>
  filter(!in_fdis, !seen, !is.na(species_group), site_key %in% sites$site_key) |>
  mutate(spawner = species_group == "char" &
           (maturity_code %in% c("SP", "ST") | (maturity_code == "M" & month %in% 8:10)))
key <- c("site_key", "species_code", "species_group", "method")
by_class <- ff |> filter(!is.na(size_class)) |> count(across(all_of(key)), size_class, name = "n")
spawners <- ff |> filter(spawner) |> count(across(all_of(key)), name = "n") |>
  mutate(size_class = "spawner_evidence")
# counts and measured fish follow 0230: n_measured is every Step 3 row for the key, with or
# without a length, and n_caught is the counted total or, where that is missing or short, the
# fish measured. NA only for a species entered with no count and no fish: presence only.
# a row whose every fish was seen is no catch, and a partly seen total counts only the fish in hand (#403)
catch <- counts |>
  filter(!in_fdis, !all_seen, !is.na(species_group), site_key %in% sites$site_key) |>
  group_by(across(all_of(key))) |>
  summarise(n_counted = if (all(is.na(total_caught))) NA_real_ else sum(total_caught, na.rm = TRUE),
            min_len_s2 = suppressWarnings(min(min_length_mm, na.rm = TRUE)),
            max_len_s2 = suppressWarnings(max(coalesce(max_length_mm, min_length_mm), na.rm = TRUE)),
            .groups = "drop") |>
  mutate(across(c(min_len_s2, max_len_s2), ~ if_else(is.finite(.x), .x, NA_real_)))
measured <- ff |>
  group_by(across(all_of(key))) |>
  summarise(n_measured = n(), n_nolength = sum(is.na(size_class)),
            # every fish with a length, so a presence species keeps its Step 3 lengths; for a classed group a fish
            # has a class exactly when its length is above 0
            min_len_s3 = suppressWarnings(min(length_mm[!is.na(length_mm) & length_mm > 0])),
            max_len_s3 = suppressWarnings(max(length_mm[!is.na(length_mm) & length_mm > 0])), .groups = "drop") |>
  mutate(across(c(min_len_s3, max_len_s3), ~ if_else(is.finite(.x), .x, NA_real_)))
catch_all <- full_join(catch, measured, by = key) |>
  mutate(n_measured = coalesce(n_measured, 0L), n_nolength = coalesce(n_nolength, 0L),
         min_length_mm = coalesce(min_len_s3, min_len_s2),
         max_length_mm = coalesce(max_len_s3, max_len_s2),
         flag_counts_lt_measured = !is.na(n_counted) & n_counted < n_measured,
         n_caught = if_else(is.na(n_counted) & n_measured == 0, NA_real_,
                            pmax(coalesce(n_counted, 0), n_measured))) |>
  # a species recorded with 0 caught and nothing measured is not a catch (as 0230)
  filter(is.na(n_caught) | n_caught > 0)
# 0240's formula: counted fish never listed, plus listed fish with no length
unmeasured <- catch_all |>
  transmute(across(all_of(key)), size_class = "unmeasured",
            n = pmax(n_caught - n_measured, 0) + n_nolength) |>
  filter(is.na(n) | n > 0)

# ---- placement (0230's fwa_indexpoint query before #91) -----------------------
conn <- tryCatch(DBI::dbConnect(RPostgres::Postgres()),
                 error = function(e) stop("database unreachable (PG* environment variables): ", conditionMessage(e)))
used_sites <- unique(c(by_class$site_key, unmeasured$site_key, spawners$site_key))
pts <- sites |> filter(placeable, site_key %in% used_sites) |>
  group_split(utm_zone) |>
  map(\(d) st_transform(st_as_sf(d |> select(site_key, utm_zone, utm_easting, utm_northing),
                                 coords = c("utm_easting", "utm_northing"),
                                 crs = 32600 + d$utm_zone[1]), 3005)) |>
  bind_rows() |> st_as_sf()
tmp <- "fiss_sites_tmp"
sf::st_write(pts |> select(site_key), conn, layer = tmp, temporary = TRUE, quiet = TRUE)
placed <- DBI::dbGetQuery(conn, sprintf("
  SELECT s.site_key, i.blue_line_key, i.downstream_route_measure, i.distance_to_stream,
         st.gradient AS fwa_gradient, st.watershed_group_code,
         left(st.fwa_watershed_code, 3) AS fwa_basin,
         cw.channel_width AS modelled_channel_width_m, cw.channel_width_source
    FROM %s s
    LEFT JOIN LATERAL whse_basemapping.fwa_indexpoint(s.geometry, %d, 1) i ON TRUE
    LEFT JOIN whse_basemapping.fwa_stream_networks_sp st ON st.linear_feature_id = i.linear_feature_id
    LEFT JOIN whse_basemapping.fwa_stream_networks_channel_width cw ON cw.linear_feature_id = i.linear_feature_id",
  DBI::dbQuoteIdentifier(conn, tmp), snap_tol_m))
DBI::dbDisconnect(conn)
stopifnot(!anyDuplicated(placed$site_key), nrow(placed) == nrow(pts))
site_attr <- sites |>
  left_join(placed, by = "site_key") |>
  transmute(site_key, watershed_group_code, fwa_basin, blue_line_key, downstream_route_measure,
            month, year, gradient_pct, channel_width_m, fwa_gradient_pct = fwa_gradient * 100,
            modelled_channel_width_m, channel_width_source,
            flag_far_snap = !is.na(distance_to_stream) & distance_to_stream > snap_flag_m,
            # FDIS checks placement against its 50k watershed code; FISS has none read here
            flag_ws50_mismatch = NA)

evidence <- bind_rows(by_class, unmeasured, spawners) |>
  left_join(catch_all |> select(all_of(key), n_caught, n_measured, min_length_mm, max_length_mm,
                                flag_counts_lt_measured), by = key) |>
  left_join(site_attr, by = "site_key") |>
  transmute(site_visit = site_key, species_code, species_group, size_class, n, n_caught, n_measured,
            min_length_mm, max_length_mm, flag_counts_lt_measured, watershed_group_code, fwa_basin,
            blue_line_key, downstream_route_measure, month, year, gradient_pct, channel_width_m,
            fwa_gradient_pct, modelled_channel_width_m, channel_width_source, flag_far_snap,
            flag_ws50_mismatch, source = "fiss_xls", method) |>
  arrange(site_visit, species_code, method, size_class)
fdis_cols <- names(read_csv("data/fdis_evidence.csv", n_max = 0, show_col_types = FALSE))
stopifnot("fiss_evidence columns differ from fdis_evidence" = identical(names(evidence), fdis_cols))
write_csv(evidence, "data/fiss_evidence.csv", na = "")

# ---- submitter life stage vs length class -----------------------------------
# which length classes each label is consistent with, per group; written out, not inferred.
# CH has no adult class: its top class (older_juvenile, 120 mm+) is open, so a CH adult lands there.
stage_ok <- tribble(
  ~species_group, ~stage_norm, ~size_class,
  "CH",   "alevin",   "fry",
  "CH",   "fry",      "fry",
  "CH",   "parr",     "parr",
  "CH",   "juvenile", "parr",
  "CH",   "juvenile", "older_juvenile",
  "CH",   "adult",    "older_juvenile",
  "char", "alevin",   "fry",
  "char", "fry",      "fry",
  "char", "parr",     "juvenile",
  "char", "juvenile", "juvenile",
  "char", "adult",    "subadult",
  "char", "adult",    "adult"
) |> mutate(agrees = TRUE)
template_length_rule <- function(len) cut(len, c(0, 65, 110, 140, Inf), c("fry", "parr", "juvenile", "adult"),
                              right = TRUE) |> as.character()
# a presence species has no length class to compare a label with
# fish in hand only: a row whose every fish was seen and a fish recorded by an observation method are not compared
# (#403)
staged <- counts |> filter(!is.na(species_group), !species_group %in% presence_species, !is.na(stage_norm), !all_seen)
# fish level: the label of the one staged row set for the fish's site x species x method
one_stage <- staged |> distinct(site_key, species_code, method, stage_norm) |>
  add_count(site_key, species_code, method, name = "n_stages")
fish_lab <- filter(fish, !is.na(size_class), !seen) |>
  inner_join(one_stage, by = c("site_key", "species_code", "method"), relationship = "many-to-many")
n_fish_ambiguous <- n_distinct(fish_lab |> filter(n_stages > 1) |> select(site_key, species_code, method))
fish_cmp <- fish_lab |> filter(n_stages == 1) |>
  transmute(level = "fish", species_group, stage_norm, size_class,
            label_eq_length_rule = stage_norm == template_length_rule(length_mm))
# row level: a staged Step 2 row whose min and max length class the same
row_cmp <- staged |>
  mutate(lo = min_length_mm, hi = coalesce(max_length_mm, min_length_mm)) |>
  filter(!is.na(lo), lo > 0, hi >= lo) |>
  mutate(c_lo = knw_size_class(species_group, lo, breaks), c_hi = knw_size_class(species_group, hi, breaks)) |>
  filter(c_lo == c_hi) |>
  transmute(level = "step2_row", species_group, stage_norm, size_class = c_lo,
            label_eq_length_rule = stage_norm == template_length_rule(lo) & stage_norm == template_length_rule(hi))
stage_vs_class <- bind_rows(fish_cmp, row_cmp) |>
  left_join(stage_ok, by = c("species_group", "stage_norm", "size_class")) |>
  mutate(agrees = coalesce(agrees, FALSE), label_eq_length_rule = coalesce(label_eq_length_rule, FALSE)) |>
  count(level, species_group, stage_norm, size_class, agrees, label_eq_length_rule, name = "n") |>
  arrange(level, species_group, stage_norm, size_class)
write_csv(stage_vs_class, "data/fiss_stage_vs_class.csv", na = "")
disagree <- stage_vs_class |>
  group_by(level, species_group) |>
  summarise(disagree = round(sum(n[!agrees]) / sum(n), 3), n = sum(n), .groups = "drop")
print(as.data.frame(disagree))

# ---- the workbook gradient against the FWA line's ----------------------------
# both in percent at the evidence sites: a unit slip in a workbook that stays inside 0220's 0-1 gate (one typed in
# percent with every value at or below 1 %) moves the ratio by 100x
grad_sites <- site_attr |>
  filter(site_key %in% evidence$site_visit, gradient_pct > 0, fwa_gradient_pct > 0)
grad_n <- nrow(grad_sites)
grad_ratio <- if (grad_n >= 5) round(median(grad_sites$gradient_pct / grad_sites$fwa_gradient_pct), 3) else NA_real_

# ---- reconcile: every Step 3 fish lands in exactly one bucket ----------------
ff_ids <- fish |>
  mutate(bucket = case_when(
    !site_key %in% sites$site_key ~ "no_step1_site",
    in_fdis                       ~ "in_fdis",
    seen                          ~ "seen",
    is.na(species_code)           ~ "species_unmapped",
    is.na(species_group)          ~ "not_focal",
    species_group %in% presence_species ~ "presence_only",
    !is.na(size_class)            ~ "classed",
    TRUE                          ~ "focal_no_length"))
buckets <- count(ff_ids, bucket)
b <- function(k) sum(buckets$n[buckets$bucket == k])
chk <- function(check, expected, actual, pass = expected == actual, note = "")
  tibble(check = check, expected = as.character(expected), actual = as.character(actual), pass = pass, note = note)
# expected sides come from a different path than the rows they check: the owner-group fish
# count from step3_all, and n_caught from the Step 2 totals
# (not through `owner`: a report missing from it would shrink both sides alike)
# a presence species' electrofished fish the FDIS dedupe dropped, by method (#281)
pres_fdis <- fish |> filter(in_fdis, species_code %in% presence_species) |>
  count(species_code, method = coalesce(method, "(blank)"), sort = TRUE)
labels <- unique(str_squish(na.omit(c(step2$species, step3$species))))
labels <- labels[!no_fish(labels)]
fold_tbl <- c(setNames(species_codes$code, gsub("[^a-z0-9]", "", tolower(species_codes$code))),
              setNames(species_codes$code, gsub("[^a-z0-9]", "", tolower(species_codes$name))))
fold_unread <- sort(labels[gsub("[^a-z0-9]", "", tolower(labels)) %in% names(fold_tbl) & is.na(to_code(labels))],
                    method = "radix")
unread_s2 <- step2 |>
  filter(!is.na(species), !no_fish(species), is.na(to_code(species))) |>
  count(species = str_squish(species), name = "step2_rows")
unread_s3 <- step3 |>
  filter(!is.na(species), is.na(to_code(species))) |>
  count(species = str_squish(species), name = "step3_fish")
unread <- full_join(unread_s2, unread_s3, by = "species") |>
  mutate(across(c(step2_rows, step3_fish), ~ coalesce(.x, 0L))) |>
  arrange(species)
message("labels no code reads (Step 2 rows, Step 3 fish): ",
        paste(sprintf("%s=%d/%d", unread$species, unread$step2_rows, unread$step3_fish), collapse = "; "))
tot_raw <- num(step2$total_number)
frac_sites <- unique(step2$site_key[!is.na(tot_raw) & tot_raw %% 1 != 0])
est_raw <- !is.na(tot_raw) & step2$site_key %in% frac_sites
est_forms <- sprintf("%d rows, %s fish", sum(est_raw), format(round(sum(tot_raw[est_raw]), 2), nsmall = 2))
est_kept <- sprintf("%d rows, %s fish", sum(counts$estimated),
                    format(round(sum(site_species$n_estimated, na.rm = TRUE), 2), nsmall = 2))
# the Step 2 fish seen (#403), taken from the list and the forms without the reader: the list's seen fish in the totals
# of the rows it names (each of n_rows identical rows) and beyond them, and the totals of the rows whose method, as
# written, is an observation
obs_written <- c("swimming/snorkeling", "visual observation above water", "vo")
seen_ln <- seen_rows |> filter(report_id %in% step2$report_id)
split_n <- function(x) sum(num(unlist(strsplit(x[!is.na(x)], ";", fixed = TRUE))))
obs_tot <- num(step2$total_number)[tolower(str_squish(step2$sampling_method)) %in% obs_written]
seen_forms <- sprintf("%s in totals, %s beyond",
                      format(sum(num(seen_ln$n_seen_in_total) * num(seen_ln$n_rows)) + sum(obs_tot, na.rm = TRUE)),
                      format(split_n(seen_ln$n_seen_beyond)))
seen_kept <- sprintf("%s in totals, %s beyond", format(sum(counts$n_seen, na.rm = TRUE)),
                     format(sum(seen_read$beyond$n_seen)))
owned_fish <- fish_per_group |> arrange(report_id, wsg) |> group_by(report_id) |>
  summarise(n = first(n), .groups = "drop") |> pull(n) |> sum()
written <- bind_rows(by_class, unmeasured) |> group_by(across(all_of(key))) |>
  summarise(n_written = sum(n), .groups = "drop") |>
  inner_join(catch_all |> filter(!is.na(n_caught)) |> select(all_of(key), n_caught), by = key)
reconcile <- bind_rows(
  chk("step3_fish_in_buckets_vs_owner_groups", owned_fish, sum(buckets$n)),
  # a regression guard on the unmeasured formula, not a reconciliation: with n_caught >=
  # n_measured it holds by construction, and it fires if the round-1 double count returns
  chk("unmeasured_formula_classed_plus_unmeasured_eq_n_caught", 0L, sum(written$n_written != written$n_caught)),
  # Step 3 fish under a blank method beside a named key for the same species at the site: one
  # catch split in two (50296:7). Blank-method Step 2 rows beside named ones are not this:
  # they are separate count rows whose method cell was left empty (19089:1), and add up.
  chk("site_species_step3_fish_blank_beside_named_method", 0L,
      nrow(inner_join(catch_all |> filter(is.na(method), n_measured > 0) |> distinct(site_key, species_code),
                      catch_all |> filter(!is.na(method)) |> distinct(site_key, species_code),
                      by = c("site_key", "species_code")))),
  chk("step3_method_inherited_from_step2", NA, sum(fish$method_inherited), pass = TRUE),
  chk("step3_method_blank", NA, sum(is.na(fish$method)), pass = TRUE),
  chk("reports_parsed_differently_across_groups", 0L, n_report_mismatch),
  chk("buckets", NA, paste(sprintf("%s=%d", buckets$bucket, buckets$n), collapse = "; "), pass = TRUE),
  # a label a fold of case, punctuation and spacing reads against the codes table that the script leaves unread
  # (#387); counted over both forms' labels on a path of its own
  chk("labels_fold_unread", 0L, length(fold_unread), note = paste(fold_unread, collapse = "; ")),
  # report 17042's estimated totals (#391), counted straight from the owner groups' Step 2 forms against the totals
  # withheld from the counts and kept as n_estimated
  chk("step2_estimates_withheld", est_forms, est_kept),
  # fish seen and not caught (#403), withheld from the counts and kept as n_seen; the list's reading and the reader's
  # tests are what prove the list right, this that every fish it names was withheld once
  chk("step2_seen_withheld", seen_forms, seen_kept,
      note = sprintf("%d Step 2 rows all seen, %d partly; %d Step 3 fish recorded by an observation method",
                     sum(counts$all_seen), sum(!counts$all_seen & coalesce(counts$n_seen, 0) > 0), sum(fish$seen))),
  chk("species_labels_unmapped", NA, nrow(unmapped), pass = TRUE,
      note = paste(sprintf("%s=%d", unmapped$species, unmapped$n)[seq_len(min(15, nrow(unmapped)))], collapse = "; ")),
  chk("sites_undated", NA, n_undated, pass = TRUE),
  # the workbook gradient against the FWA line's at the same sites, both in percent: a unit slip moves the median
  # ratio by 100x, far outside the band (stated before the first run, #34)
  chk("site_gradient_vs_fwa_median_ratio", "0.25-4", grad_ratio,
      pass = is.na(grad_ratio) || (grad_ratio >= 0.25 && grad_ratio <= 4),
      note = sprintf("%d sites with both gradients above 0%s", grad_n,
                     if (grad_n < 5) "; too few to judge" else "")),
  chk("evidence_sites_unplaced", NA, sum(is.na(evidence$blue_line_key) & evidence$site_visit %in% pts$site_key), pass = TRUE,
      note = "placeable sites fwa_indexpoint found no stream for within 500 m"),
  chk("evidence_sites_not_placeable", NA, n_distinct(evidence$site_visit[!evidence$site_visit %in% pts$site_key]), pass = TRUE),
  chk("fdis_overlap_sites", NA, length(in_fdis_sites), pass = TRUE),
  chk("presence_species_in_fdis", NA, sum(pres_fdis$n), pass = TRUE,
      note = paste(sprintf("%s %s=%d", pres_fdis$species_code, pres_fdis$method, pres_fdis$n), collapse = "; ")),
  chk("stage_fish_groups_ambiguous", NA, n_fish_ambiguous, pass = TRUE,
      note = "site x species x method with more than one staged Step 2 row; its fish are not compared")
)
write_csv(reconcile, "data/fiss_evidence_reconcile.csv", na = "")
print(as.data.frame(reconcile), right = FALSE)
if (!all(reconcile$pass)) stop("Reconciliation FAILED: ", paste(reconcile$check[!reconcile$pass], collapse = ", "), call. = FALSE)

pres_ev <- evidence |> filter(species_group %in% presence_species)
message(sprintf("fiss_evidence: %d rows over %d sites | focal fish classed %d | CH %d, char %d | %s %d rows over %d sites, %s fish caught",
                nrow(evidence), n_distinct(evidence$site_visit), b("classed"),
                sum(by_class$n[by_class$species_group == "CH"]), sum(by_class$n[by_class$species_group == "char"]),
                paste(presence_species, collapse = "/"), nrow(pres_ev), n_distinct(pres_ev$site_visit),
                format(sum(pres_ev$n_caught, na.rm = TRUE), big.mark = ",")))
