# data-raw/kokanee_presence_rules.R
# ---------------------------------------------------------------------------
# #304: count what a kokanee presence rule, its variants and link's alternatives do to the watershed groups whose
# kokanee (`KO`) records link's presence review leaves pending (`research/kokanee_sockeye.md`).
#
# WHY / DESIGN NOTES:
#   - ONE TAG. Both inputs are read over HTTPS at link's tag v0.95.1, the version link's kokanee issue states its counts
#     at. The measures file is held to its md5; it is byte-identical at v0.105.0.
#   - REPRODUCE FIRST. link's issue states five counts. The script recounts each from the file by the definitions
#     below and stops on any miss, so every later count is on the same reading of the columns as link's.
#   - THE FILE'S COLUMNS (link's `R/lnk_presence_measures.R` at the tag), all counts of counting records (not excluded,
#     not a release, dated within link's window) per group and species:
#       n_lake_records        records bcfishobs matched to a lake;
#       n_known_sockeye_lake  of those, in a lake on DFO's list of known sockeye lakes;
#       n_above_barrier       records above a natural barrier (falls, gradient, user-definite) whose blocks_species
#                             holds the species; for KO and SK the access gradient is the same (0.15) and a falls
#                             blocks both, so for both a barrier that blocks one blocks the other;
#       n_ko_no_lake          of those above a barrier, KO records with no lake above that barrier;
#       n_sites               distinct sites (blue line and measure to the metre).
#   - THE RULE (research/kokanee_sockeye.md says what each part rests on). A group's KO records mark kokanee present
#     where any is in a lake that is not a known sockeye lake, or above a barrier that blocks O. nerka with a lake
#     above it. Not present, and undecided, where KO records sit in known sockeye lakes (juvenile sockeye and kokanee
#     cannot be told apart there without genetics or otolith chemistry) or in streams below any barrier (a spawner or
#     a juvenile of either form). Not supported where every record is above a barrier with no lake above it, since a
#     kokanee population needs a lake. The three classes partition the pending groups, which the script asserts.
#   - COUNTS ONLY in the log. Group codes go in the research file's prose, as link's own issue gives them, because
#     link's notice does not settle the terms of the file they come from.
#
# INPUT:  link v0.95.1 over HTTPS: data-raw/logs/presence_check_501/measures.csv,
#         inst/extdata/configs/default/wsg_species_presence_review.csv (the count of pending KO rows only). No database.
# OUTPUT: scripts/logs/kokanee/<yyyymmdd>_kokanee_presence_rules.txt (counts only)
# RUN:    Rscript data-raw/kokanee_presence_rules.R   (repo root)
# ---------------------------------------------------------------------------
options(warn = 1)

link_tag <- "v0.95.1"
link_raw <- paste0("https://raw.githubusercontent.com/NewGraphEnvironment/link/", link_tag)
measures_md5 <- "234bf7d848428d2fde292946b9cac88d"
log_dir <- "scripts/logs/kokanee"
fs::dir_create(log_dir)

fetch <- function(path) {
  f <- tempfile(fileext = ".csv")
  r <- curl::curl_fetch_disk(paste(link_raw, path, sep = "/"), f)
  if (r$status_code != 200L) stop("HTTP ", r$status_code, " for ", path, " at ", link_tag, call. = FALSE)
  f
}

f_meas <- fetch("data-raw/logs/presence_check_501/measures.csv")
if (!identical(unname(tools::md5sum(f_meas)), measures_md5)) {
  stop("measures.csv at ", link_tag, " is not md5 ", measures_md5, call. = FALSE)
}
meas <- utils::read.csv(f_meas, stringsAsFactors = FALSE, na.strings = c("", "NA"))
cols <- c("watershed_group_code", "species_code", "n_counting", "n_sites", "n_above_barrier", "n_ko_no_lake", "n_lake_records",
          "n_known_sockeye_lake", "n_hist_zone", "flag")
miss <- setdiff(cols, names(meas))
if (length(miss)) stop("measures.csv lacks ", paste(miss, collapse = ", "), call. = FALSE)
review <- utils::read.csv(fetch("inst/extdata/configs/default/wsg_species_presence_review.csv"),
                          stringsAsFactors = FALSE, na.strings = c("", "NA"))

ko <- meas[meas$species_code == "KO", ]
sk <- meas[meas$species_code == "SK", ]
p <- ko[!is.na(ko$flag) & ko$flag == "absent_recorded", ]
p <- p[order(p$watershed_group_code, method = "radix"), ]

# ---- link's stated counts, reproduced ----
check <- function(label, got, want) {
  if (!identical(as.integer(got), as.integer(want))) stop(label, ": ", got, ", link states ", want, call. = FALSE)
}
check("KO rows absent_recorded", nrow(p), 137L)
in_sk <- p$n_known_sockeye_lake > 0
check("of those, records in known sockeye lakes", sum(in_sk), 37L)
check("of those, none above a barrier", sum(in_sk & p$n_above_barrier == 0), 10L)
a1 <- p$n_lake_records > 0 | p$n_sites >= 2
check("a lake record or two sites", sum(a1), 132L)
if (!identical(sort(p$watershed_group_code[!a1], method = "radix"), c("DRIR", "MCGR", "OSPK", "PARA", "STUR"))) {
  stop("the five groups left by a lake record or two sites are not link's", call. = FALSE)
}
check("above a barrier with no lake above it", sum(p$n_above_barrier > 0 & p$n_ko_no_lake > 0), 15L)
n_pending <- sum(review$species_code == "KO" & review$decision == "pending", na.rm = TRUE)

# ---- the rule ----
lake_other <- p$n_lake_records - p$n_known_sockeye_lake > 0        # a record in a lake not on the sockeye list
above_lake <- p$n_above_barrier - p$n_ko_no_lake > 0               # a record above a barrier with a lake above it
if (any(p$n_known_sockeye_lake > p$n_lake_records) || any(p$n_ko_no_lake > p$n_above_barrier)) {
  stop("a subset count exceeds its set", call. = FALSE)
}
classify <- function(present) {
  # not supported: every record is above a barrier with no lake above it
  nolake_only <- !present & p$n_ko_no_lake > 0 & p$n_ko_no_lake == p$n_counting
  cls <- ifelse(present, "present", ifelse(nolake_only, "not supported", "undecided"))
  stopifnot(length(cls) == nrow(p), !anyNA(cls))
  cls
}
rule <- lake_other | above_lake
cls <- classify(rule)

# ---- the variants left to link's choice (SK above a barrier; introduced kokanee, by a stand-in), and link's alternatives ----
sk_above <- p$watershed_group_code %in% sk$watershed_group_code[sk$n_above_barrier > 0]
v_sk <- rule | sk_above                                      # also any SK record above a barrier (no lake test: the file has none for SK)
v_native <- rule & p$n_hist_zone > 0                         # only where a record carries a historical zone of KO
alt_lake_above <- above_lake                                  # nearest to link's "a lake record above a barrier": KO above a barrier with a lake above it
alt_no_sk_only <- a1 & !(p$n_lake_records > 0 & p$n_lake_records == p$n_known_sockeye_lake)
sk_new <- setdiff(sk$watershed_group_code[sk$n_above_barrier > 0], ko$watershed_group_code)

tab <- function(x) paste(sprintf("%s %d", names(table(x)), as.integer(table(x))), collapse = "; ")
lines <- c(
  sprintf("kokanee presence rules (#304), link %s, measures.csv md5 %s", link_tag, measures_md5),
  sprintf("run %s UTC", format(Sys.time(), "%Y-%m-%d %H:%M", tz = "UTC")),
  "",
  "link's stated counts, reproduced:",
  sprintf("  KO rows: %d; absent_recorded: %d; pending KO rows in the review table: %d", nrow(ko), nrow(p), n_pending),
  sprintf("  records in known sockeye lakes: %d, of which none above a barrier: %d", sum(in_sk),
          sum(in_sk & p$n_above_barrier == 0)),
  sprintf("  a lake record or two sites: %d (5 left)", sum(a1)),
  sprintf("  above a barrier with no lake above it: %d", sum(p$n_above_barrier > 0 & p$n_ko_no_lake > 0)),
  "",
  "the rule, over the 137:",
  sprintf("  a record in a lake not on the sockeye list: %d", sum(lake_other)),
  sprintf("  a record above a barrier with a lake above it: %d", sum(above_lake)),
  sprintf("  both: %d", sum(lake_other & above_lake)),
  sprintf("  classes: %s", tab(cls)),
  sprintf("  undecided with records in known sockeye lakes: %d", sum(cls == "undecided" & in_sk)),
  sprintf("  undecided with no lake record: %d", sum(cls == "undecided" & p$n_lake_records == 0)),
  "",
  "variants (present / of 137):",
  sprintf("  rule, also counting SK records above a barrier in the group (no lake test: the file has none for SK): %d (adds %d); groups with SK above a barrier and no KO row: %d",
          sum(v_sk), sum(v_sk & !rule), length(sk_new)),
  sprintf("  rule, only where a KO record carries a historical distribution zone of KO: %d (drops %d)", sum(v_native),
          sum(rule & !v_native)),
  "",
  "link's alternatives (present / of 137):",
  sprintf("  a lake record or two sites: %d", sum(a1)),
  sprintf("  nearest to a lake record above a barrier (a record above a barrier with a lake above it; the file cannot join the two): %d", sum(alt_lake_above)),
  sprintf("  a lake record or two sites, leaving out groups whose only lake records are in known sockeye lakes: %d",
          sum(alt_no_sk_only)),
  "  a minimum lake area: not counted, the file has no lake area column"
)
for (v in list(rule, v_sk, v_native, alt_lake_above, alt_no_sk_only)) {
  stopifnot(table(classify(v))[["present"]] == sum(v), length(classify(v)) == 137L)
}
out <- file.path(log_dir, paste0(format(Sys.Date(), "%Y%m%d"), "_kokanee_presence_rules.txt"))
writeLines(lines, out)
writeLines(lines)
