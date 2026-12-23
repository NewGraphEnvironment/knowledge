# data-raw/nuseds_psf_compare.R
# ---------------------------------------------------------------------------
# Our published NuSEDS records beside the Pacific Salmon Foundation's cleaned version of them, record by record, and
# the crosswalk from a conservation unit to its designatable unit (#285). research/nuseds_psf.md is the write-up.
#
#   Rscript data-raw/nuseds_psf_compare.R            (about 1 min; the first run downloads 300 MB)
#
# Inputs, each held to its bytes:
#   knowledge/nuseds/v1        ours, over HTTPS (nuseds_read(); DFO's 2026-06-01 release)
#   Zenodo 10.5281/zenodo.19959144   the Foundation's dataset, CC BY 4.0, built from DFO's 2025-11-03 release; kept in
#                              the ignored data/nuseds/psf_20260220/, refused unless its md5 is psf_md5
#   its collation script, at psf_commit   the only source of a reason: each line cited here must hold its text
#   data/cu_du_decoder.csv     the crosswalk, the file's own bytes at decoder_commit (tracked)
#
# Each of our records gets one class:
#   other_species   steelhead, Atlantic salmon and kokanee, which the Foundation leaves out
#   after_release   absent there; DFO created it after the release the Foundation read
#   no_number       absent there; its series had no number in that release (a record DFO created since does not count).
#                   A series is a population at a place, and for pink its even and its odd years apart, as the
#                   Foundation splits them
#   removed         absent there, for a reason its script states
#   absent          absent there, for none
#   moved           there, under another population, place or unit, for a reason its script states
#   unit_differs    there, under another unit, for none
#   changed         there, with an estimate that is not the largest of its own counts: another series' was put into it
#   dfo_update      there, with a count DFO changed after that release: DFO's change, not the Foundation's
#   same            there, with the same population, place, unit and counts
#
# The script's own row counts check `removed`: its comments give the rows left once the series with no number are out and
# after each later step, the last being the rows it published. The run stops unless each step dropped as many rows as the
# `removed` whose cited line lies in it, which is why `absent` can be read as rows the older release did not hold.
#
# Writes data/nuseds_psf_changes.csv (removed, moved and changed, then absent and unit_differs, whose reason is unknown;
# one row per record, #453's decision 1) and prints the rest. Log it from outside the repo and copy it in after a run that succeeded:
#   L=scripts/logs/nuseds/<yyyymmdd>_nuseds_psf_compare.txt
#   Rscript data-raw/nuseds_psf_compare.R > "$TMPDIR/x.txt" 2>&1 && cp "$TMPDIR/x.txt" "$L"
# ---------------------------------------------------------------------------
suppressMessages({
  pkgload::load_all(quiet = TRUE)
  library(dplyr)
})
source("data-raw/nuseds_dates_read.R")
options(width = 150, dplyr.summarise.inform = FALSE)

psf_url <- "https://zenodo.org/api/records/19959144/files/2_nuseds_cuid_streamid_2026-02-20.csv/content"
psf_md5 <- "039b398e580e52c4f0612a251edcbf6e"
psf_file <- "data/nuseds/psf_20260220/2_nuseds_cuid_streamid_2026-02-20.csv"
psf_release <- as.Date("2025-11-03")   # the DFO release the Foundation read
psf_commit <- "4d42d54497bedfc38212de77dd59b875301dad50"
psf_code <- "spawner-surveys/code/1_nuseds_collation.rmd"
decoder_commit <- "0aa68d83dbede5cceaf1bdf037223149fb7d9ab9"
decoder_md5 <- "ac3f8ae8fb0509efd9e227689361bca8"
raw_url <- "https://raw.githubusercontent.com/salmonwatersheds/"
five <- c("Chinook", "Chum", "Coho", "Pink", "Sockeye")
counts <- c("natural_adult_spawners", "natural_jack_spawners", "natural_spawners_total", "adult_broodstock_removals",
            "jack_broodstock_removals", "total_broodstock_removals", "other_removals", "total_return_to_river")

say <- function(...) cat(..., "\n", sep = "")
show <- function(x) print(as.data.frame(x), row.names = FALSE, right = FALSE)
get_file <- function(url, dest) {
  r <- curl::curl_fetch_disk(url, dest)
  if (r$status_code != 200L) stop("GET ", url, " returned HTTP ", r$status_code, call. = FALSE)
  dest
}
md5 <- function(f) unname(tools::md5sum(f))

# --- the Foundation's reasons ----------------------------------------------------------------------------------------
# One row per correction its script names for a series: our population and place, the line, words that line must hold,
# and the reason in our words. The population (or the place, where the row is every population's) must also be named
# within `near` lines above, so a line about another population cannot be cited.
why <- c(
  two_ids = "place recorded under two ids: moved to the other",
  two_places = "population recorded at two places: moved to the other",
  two_places_repeats = "population recorded at two places: moved to the other, its repeats dropped",
  one_conflict = "its one estimate conflicts with the series it repeats",
  repeats_place = "repeats the same population's series at another place",
  repeats_population = "repeats another population's series at the same place",
  name = "population's name does not match the place: moved to the population that does",
  to_1994 = "to 1994 moved to another population, later years removed",
  to_1994_place = "to 1994 moved to another population and place",
  replaced = "replaced by the series moved to this population and place",
  other_run = "one record moved to the other run of the same river",
  same_place = "two series of one unit at one place: merged, summed, or dropped as a repeat or a conflict",
  same_place_moved = paste("two series of one unit at one place: merged into the other, which was then moved to",
                           "another place"),
  empty_year = "no number, and the series merged into this one has a record for the year",
  unit_filled = "no unit in DFO's record: filled in"
)
named <- tibble::tribble(
  ~pop_id, ~gfe_id, ~line, ~reason, ~text,
  NA, "446068199", 1353L, "two_ids", "GFE_ID = 2618",
  "47277", "142", 3202L, "two_places", "CN_47277 & GFE_ID = 2464",
  "47278", "142", 3212L, "one_conflict", "not merged to alternative series CN_47277",
  "51094", "489440637", 3742L, "two_places", "PKO_51094 & GFE_ID = 872",
  "46892", "290", 3862L, "two_places_repeats", "Merged to series CN_46892 & GFE_ID = 2466",
  "46891", "2467", 3883L, "repeats_place", "Duplicates of series IndexId = CN_46891",
  "46835", "285", 3910L, "two_places", "CO_46835",
  "46801", "33103", 3945L, "one_conflict", "Series not merged to alternative series",
  "46632", "2746", 3974L, "two_places", "same POP_ID and locations have the same coordinates",
  "3416", "2746", 4067L, "two_places", "merged to series SX_3416 & GFE_ID = 261",
  "44577", "2518", 4025L, "name", "mismatch in POPULATION vs. WATERBODY",
  "2178", "129", 4151L, "repeats_population", "Duplicates of series IndexId = CN_47189",
  "45152", "2211", 4275L, "to_1994", "CO_45152 & 2211 --> CO_45154 & 2211",
  "45151", "2211", 4396L, "to_1994_place", "For years <= 1994",
  "45153", "2212", 4398L, "replaced", "Delete the existing series",
  "45165", NA, 4434L, "other_run", "One record with `POP_ID = 45165`",
  "3334", "1194", 3102L, "same_place", "CN_3334"
)
# the rules, by the reason each gives; no_number is the class of that name
rule <- tibble::tribble(
  ~reason, ~line, ~text,
  "same_place", 2953L, "CUs with multiple time series in a single location",
  "same_place_moved", 2953L, "CUs with multiple time series in a single location",
  "empty_year", 3277L, "cond_delete <- cond & cond_yr & cond_NA",
  "empty_year_46892", 3834L, "cond_keep <- ! nuseds_CN_46892_2466$Year %in% data_here$Year",
  "unit_filled", 2896L, "all_areas_nuseds$FULL_CU_IN[cond] <- FULL_CU_IN",
  "no_number", 149L, "remove_timeSeries_zeros_too <- F"
)
code <- readLines(get_file(paste0(raw_url, "population-indicators/", psf_commit, "/", psf_code), tempfile()),
                  warn = FALSE)
cited <- bind_rows(named, rule)
bad <- !mapply(grepl, cited$text, code[cited$line], MoreArgs = list(fixed = TRUE))
if (any(bad)) {
  stop("the Foundation's script does not hold the cited text at line ", paste(cited$line[bad], collapse = ", "),
       call. = FALSE)
}
near <- 60L
who <- ifelse(is.na(named$pop_id), named$gfe_id, named$pop_id)
lost <- !mapply(\(w, l) any(grepl(paste0("(^|[^0-9])", w, "([^0-9]|$)"), code[max(1L, l - near):l])), who, named$line)
if (any(lost)) stop("the cited line is not about ", paste(who[lost], collapse = ", "), call. = FALSE)
# the rows left, as the script's comments print them: once the series with no number are out, then after each later step
steps <- tibble::tibble(line = c(2904L, 3682L, 4182L, 4480L))
rows_at <- "^nrow\\(all_areas_nuseds\\) # ([0-9]+).*$"
stopifnot(grepl(rows_at, code[steps$line]))
steps <- mutate(steps, rows = as.integer(sub(rows_at, "\\1", code[line])), dropped = lag(rows) - rows)
say("The Foundation's script at ", substr(psf_commit, 1, 8), ": ", n_distinct(cited$line),
    " cited lines hold their text")
src <- function(line) ifelse(is.na(line), NA_character_, paste0(basename(psf_code), ":", line))

# --- read both -------------------------------------------------------------------------------------------------------
if (!file.exists(psf_file)) {
  dir.create(dirname(psf_file), recursive = TRUE, showWarnings = FALSE)
  part <- paste0(psf_file, ".part")
  get_file(psf_url, part)
  if (md5(part) != psf_md5) stop("the download's md5 is ", md5(part), ", not ", psf_md5, ": ", part, call. = FALSE)
  file.rename(part, psf_file)
}
if (md5(psf_file) != psf_md5) stop(psf_file, " has md5 ", md5(psf_file), ", not ", psf_md5, call. = FALSE)
id <- function(x) format(x, scientific = FALSE, trim = TRUE)
unit <- function(x) sub("-0+", "-", x)        # CO-09 and CO-9 are one unit
half <- function(species, year) case_when(species != "Pink" ~ "", year %% 2 == 0 ~ "even", TRUE ~ "odd")
largest <- function(d) do.call(pmax, c(unname(as.list(d[counts])), na.rm = TRUE))
after <- function(d) {
  dt <- withr::with_locale(c(LC_TIME = "C"), as.Date(d, "%d-%b-%y"))
  if (any(is.na(dt) & !is.na(d))) stop("a date is not DD-MON-YY", call. = FALSE)
  !is.na(dt) & dt > psf_release
}

ours <- nuseds_read()
psf <- data.table::fread(psf_file, na.strings = c("NA", ""), integer64 = "numeric", data.table = FALSE,
                         showProgress = FALSE)
names(psf) <- tolower(names(psf))
psf <- psf |>                                  # a quoted "" is a blank fread keeps as text
  mutate(across(where(is.character), \(v) na_if(v, "")), across(c(act_id, pop_id, gfe_id), id),
         half = half(species, year), psf_max = max_estimate)
say("The Foundation's: ", basename(psf_file), " md5 ", psf_md5, ", ", nrow(psf), " rows, years ", min(psf$year),
    " to ", max(psf$year))
stopifnot(!anyDuplicated(ours$act_id), !anyDuplicated(psf$act_id), !anyNA(ours$act_id), !anyNA(psf$act_id),
          setequal(unique(psf$species), five))

# --- class every record ----------------------------------------------------------------------------------------------
o <- ours |>
  mutate(year = analysis_yr, half = half(species, year), max = largest(ours), late = after(created_dtt),
         late_update = after(updated_dtt)) |>
  left_join(psf |> transmute(act_id, there = TRUE, psf_pop = pop_id, psf_gfe = gfe_id, psf_unit = full_cu_in, psf_max,
                             psf_own = largest(psf), quality = stream_survey_quality), by = "act_id")
o$there <- !is.na(o$there)
o <- o |> group_by(species, pop_id, gfe_id, half) |> mutate(numbered = any(!is.na(max) & !late)) |> ungroup()
differs <- function(x, y) xor(is.na(x), is.na(y)) | (!is.na(x) & !is.na(y) & x != y)
i <- match(o$act_id, psf$act_id)
o$count_differs <- o$there & Reduce(`|`, lapply(counts, \(v) differs(o[[v]], psf[[v]][i])))
o$m_pop <- o$there & differs(o$pop_id, o$psf_pop)
o$m_gfe <- o$there & differs(o$gfe_id, o$psf_gfe)
o$m_unit <- o$there & differs(unit(o$full_cu_in), unit(o$psf_unit))
o$combined <- o$there & differs(o$psf_own, o$psf_max)
o <- o |> mutate(class = case_when(
  !species %in% five ~ "other_species",
  !there & late ~ "after_release",
  !there & !numbered ~ "no_number",
  !there ~ "absent",          # or "removed", once a reason is found below
  m_pop | m_gfe | m_unit ~ "moved",   # or "unit_differs", where no reason is found below
  combined ~ "changed",
  count_differs ~ "dfo_update",
  TRUE ~ "same"
))
classes <- c("same", "removed", "moved", "changed", "absent", "unit_differs", "dfo_update", "no_number",
             "after_release", "other_species")
stopifnot(all(o$class %in% classes), nrow(o) == nrow(ours),
          # nothing whose series never had a number is in the Foundation's set, and no count differs but by DFO's hand
          !any(o$there & !o$numbered & o$species %in% five), all(o$late_update[o$count_differs]))
# --- why -------------------------------------------------------------------------------------------------------------
x <- o |> filter(class %in% c("absent", "moved", "changed"))
x$line <- NA_integer_
x$reason <- NA_character_
fill <- function(x, hit, line, reason) {
  hit <- hit & is.na(x$reason)
  x$line[hit] <- line
  x$reason[hit] <- why[[reason]]
  x
}
by_rule <- function(x, hit, name, reason = name) fill(x, hit, rule$line[rule$reason == name], reason)
placed <- x$m_pop | x$m_gfe | x$class == "absent"
for (r in seq_len(nrow(named))) {
  n <- named[r, ]
  hit <- placed & (is.na(n$pop_id) | x$pop_id %in% n$pop_id) & (is.na(n$gfe_id) | x$gfe_id %in% n$gfe_id)
  x <- fill(x, hit, n$line, n$reason)
}
# the rule: one series per unit at a place. A moved record went to another population at its own place, or on from there;
# an absent one's series is gone whole and another of its unit is there (of its species, where DFO names no unit), or it
# is an empty record whose year the merged series filled
at <- function(d, u = unit(d$full_cu_in)) paste(d$species, d$half, d$gfe_id, u)
series <- function(d, pop = d$pop_id) paste(d$species, d$half, pop, d$gfe_id)
gone <- x$class == "absent" & !series(x) %in% series(psf)
beside <- ifelse(is.na(x$full_cu_in), at(x, "") %in% at(psf, ""), at(x) %in% at(psf))
x <- by_rule(x, (x$m_pop & !x$m_gfe) | (gone & beside) | x$class == "changed", "same_place")
x <- by_rule(x, x$m_pop & x$m_gfe & series(x, x$psf_pop) %in% series(o), "same_place_moved")
moved_in <- o[o$there & (o$m_pop | o$m_gfe), ]
empty <- x$class == "absent" & is.na(x$max) & paste(x$species, x$pop_id, x$gfe_id, x$year) %in%
  paste(moved_in$species, moved_in$psf_pop, moved_in$psf_gfe, moved_in$year)
x <- by_rule(x, empty & x$pop_id == "46892", "empty_year_46892", "empty_year")   # a population the script treats by hand
x <- by_rule(x, empty, "empty_year")
x <- by_rule(x, x$class == "moved" & is.na(x$full_cu_in), "unit_filled")
x$class[x$class == "absent" & !is.na(x$reason)] <- "removed"
x$class[x$class == "moved" & is.na(x$reason)] <- "unit_differs"
x$reason[is.na(x$reason)] <- "unknown"
unknown <- x[x$reason == "unknown", ]
# what no reason covers is absent, or differs in its unit alone
stopifnot(all(unknown$class %in% c("absent", "unit_differs")),
          !any(unknown$m_pop | unknown$m_gfe | is.na(unknown$full_cu_in) & unknown$class == "unit_differs"),
          all(xor(x$class %in% c("removed", "moved", "changed"), x$reason == "unknown")))
o$class[match(x$act_id, o$act_id)] <- x$class
n_removed <- sum(o$class == "removed")
steps$removed <- c(NA, as.vector(table(cut(x$line[x$class == "removed"], steps$line))))
say("The rows its comments count, what each step dropped, and the removals found in that step")
show(steps)
if (tail(steps$rows, 1) != nrow(psf) || !identical(steps$dropped[-1], steps$removed[-1]) ||
      sum(steps$removed, na.rm = TRUE) != n_removed) {
  stop("the removals found are not the rows each step dropped", call. = FALSE)
}
say("removed by the Foundation: ", n_removed)

say("\nEvery one of our ", nrow(o), " records, by class")
show(count(o, class) |> arrange(match(class, classes)))
five_n <- sum(o$species %in% five)
say("of the five species: ", five_n, " records, ", sum(o$there), " there and ", five_n - sum(o$there), " absent")
theirs <- psf[!psf$act_id %in% o$act_id, ]
say("theirs only, by record: ", nrow(theirs), " (", paste(unique(theirs$waterbody), collapse = ", "), ")")
key <- function(d) paste(d$species, d$pop_id, d$gfe_id, d$year)
say("matched on population, place and year instead: ", sum(!key(o[o$species %in% five, ]) %in% key(psf)),
    " ours only, ", sum(!key(psf) %in% key(o)), " theirs only")
say("DFO created ", sum(o$late & o$species %in% five), " after ", format(psf_release), "; it only updated ",
    sum(o$late_update & !o$late & o$species %in% five))
say("absent and dated 2025: ", sum(o$class == "absent" & o$year == 2025), " of those with no reason; the Foundation's set ",
    "ends at ", max(psf$year))

say("\nBy species")
wide <- function(a, b, name) tibble::rownames_to_column(as.data.frame.matrix(table(a, b)), name)
show(wide(o$species, factor(o$class, classes), "species"))
say("\nBy DFO area, the five species")
with(o[o$species %in% five, ], show(wide(area, factor(class, classes), "area")))

say("\nThe records whose series never had a number, by what DFO wrote")
nn <- filter(o, class == "no_number")
show(count(nn, evidence_kind, sort = TRUE))
seen <- filter(nn, grepl("^presence", evidence_kind))
say("fish recorded present: ", nrow(seen), " records in ", nrow(distinct(seen, species, pop_id, gfe_id)),
    " populations at a place")

out <- x |>
  transmute(act_id, action = class, species, year, pop_id, gfe_id, full_cu_in, psf_pop_id = psf_pop,
            psf_gfe_id = psf_gfe, psf_full_cu_in = psf_unit, own_max = ifelse(combined, psf_own, NA),
            psf_max = ifelse(combined, psf_max, NA),
            reason, source = src(line)) |>
  arrange(match(action, c("removed", "moved", "changed", "absent", "unit_differs")), species, as.numeric(pop_id), as.numeric(gfe_id),
          year, as.numeric(act_id))
stopifnot(!anyDuplicated(out$act_id), all(is.na(out$source) == (out$reason == "unknown")))
readr::write_csv(out, "data/nuseds_psf_changes.csv", na = "")
say("\ndata/nuseds_psf_changes.csv: ", nrow(out), " records: ", sum(out$reason != "unknown"), " the Foundation removed, ",
    "moved or changed, and why, and ", sum(out$reason == "unknown"), " that differ for no stated reason")
show(count(out, action, reason, source) |> arrange(action, desc(n)))
say("what moved: population ", sum(x$m_pop), ", place ", sum(x$m_gfe), ", unit filled ",
    sum(x$m_unit & is.na(x$full_cu_in)), ", unit another ", sum(x$m_unit & !is.na(x$full_cu_in) & !is.na(x$psf_unit)),
    ", unit blank there ", sum(x$m_unit & is.na(x$psf_unit)), " (a record can do more than one)")
say("estimate not the largest of its own counts: ", sum(o$combined), ", of them ",
    sum(o$combined & o$class != "changed"), " in another class")
say("\nThe unknown ones")
show(unknown |> count(class, species, dated_2025 = year == 2025, has_number = !is.na(max)))
say("series with an absent record before 2025: ",
    nrow(distinct(unknown[unknown$class == "absent" & unknown$year < 2025, ], species, pop_id, gfe_id)))
late_number <- o |>
  group_by(species, pop_id, gfe_id, half) |>
  mutate(only_late = all((late | late_update)[!is.na(max)])) |>
  ungroup() |>
  filter(class == "absent", only_late)
say("absent, in a series whose every number is in a record DFO has created or updated since: ", nrow(late_number), " (",
    paste(unique(late_number$waterbody), collapse = ", "), ")")
# a series the Foundation summed into kept both numbers, in its max_estimate; the rest kept one
k <- match(paste(at(x), x$year), paste(at(psf), psf$year))
kept <- psf$psf_max[k]
summed <- series(psf)[k] %in% series(psf)[differs(psf$psf_max, largest(psf))]
lost <- x$class == "removed" & !is.na(x$max) & !is.na(kept) & x$max != kept & !summed
say("removed records whose number differs from the one kept for the unit, place and year, in a series not summed: ",
    sum(lost), " (", sum(lost & x$line == 2953), " by the one-series rule)")
show(x[lost, ] |>
       mutate(kept = kept[lost]) |>
       arrange(desc(max)) |>
       select(act_id, species, year, waterbody, removed = max, kept, line) |>
       head(10))
say("units that differ with no move of population or place")
show(unknown |> filter(class == "unit_differs") |> count(species, full_cu_in, psf_unit, waterbody, sort = TRUE))

# --- the Fraser's coho -----------------------------------------------------------------------------------------------
fr <- o |> filter(species == "Coho", grepl("^100-", fwa_watershed_cde))
say("\nFraser coho (an FWA watershed code on the Fraser): ", nrow(fr), " records in ", n_distinct(fr$pop_id),
    " populations")
show(count(fr, class, name = "records") |> arrange(match(class, classes)))
show(count(inner_join(fr, select(out, act_id, reason), by = "act_id"), class, reason, sort = TRUE))
upper <- c("287", "2487", "44756", "45985", "1812")
say("\nThe five upper Fraser populations of research/coho_upper_fraser.md")
show(o |>
       filter(species == "Coho", pop_id %in% upper) |>
       arrange(pop_id, year) |>
       transmute(pop_id, waterbody, year, full_cu_in, evidence_kind, estimate = max, class, psf_estimate = psf_max,
                 psf_quality = quality))

# --- the crosswalk ---------------------------------------------------------------------------------------------------
if (md5("data/cu_du_decoder.csv") != decoder_md5) {
  stop("data/cu_du_decoder.csv is not the file at ", decoder_commit, call. = FALSE)
}
dec <- readr::read_csv("data/cu_du_decoder.csv", col_types = readr::cols(.default = "c")) |>
  filter(!is.na(FULL_CU_IN)) |>
  mutate(u = unit(FULL_CU_IN))
say("\nThe crosswalk (salmonwatersheds/decoders at ", substr(decoder_commit, 1, 8), "): ", nrow(dec),
    " rows with a unit, ", n_distinct(dec$u), " units")
du <- distinct(dec, u, du_number) |> filter(!is.na(du_number))
say("units with no designatable unit: ", paste(setdiff(dec$u, du$u), collapse = ", "))
say("units with a COSEWIC status: ", n_distinct(dec$u[!is.na(dec$COSEWIC_status)]))
many <- du |>
  group_by(u) |>
  filter(n() > 1) |>
  summarise(designatable_units = paste(sort(du_number), collapse = " "))
say("units in more than one designatable unit: ", nrow(many))
show(many)
# per record, since a pink population carries an even-year and an odd-year unit
j <- o |>
  filter(species %in% five) |>
  mutate(u = unit(full_cu_in), joined = case_when(
    is.na(u) ~ "no unit in NuSEDS",
    !u %in% dec$u ~ "unit not in the crosswalk",
    !u %in% du$u ~ "no designatable unit",
    u %in% many$u ~ "several designatable units",
    TRUE ~ "one designatable unit"
  ))
kinds <- c("one designatable unit", "several designatable units", "no designatable unit", "unit not in the crosswalk",
           "no unit in NuSEDS")
stopifnot(all(j$joined %in% kinds))
say("\nRecords by species")
show(wide(j$species, factor(j$joined, kinds), "species"))
say("\nPopulations by species (a population is counted under each unit it carries)")
jp <- distinct(j, species, pop_id, u, joined)
show(wide(jp$species, factor(jp$joined, kinds), "species") |>
       left_join(count(distinct(j, species, pop_id), species, name = "populations"), by = "species"))
say("units NuSEDS carries that the crosswalk lacks: ",
    paste(sort(unique(j$full_cu_in[j$joined == "unit not in the crosswalk"])), collapse = ", "))
say("\nThe five upper Fraser populations' units")
show(j |>
       filter(species == "Coho", pop_id %in% upper) |>
       distinct(pop_id, waterbody, u, joined) |>
       left_join(distinct(dec, u, cuname, du_number, DU_name, COSEWIC_status, last_assessed), by = "u"))
