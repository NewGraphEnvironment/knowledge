# data-raw/parameter_sets_read.R
# ---------------------------------------------------------------------------
# #276 Phase 1: read bcfishpass's example parameter sets and reduce them to the distinct chinook rules.
#
# WHY / DESIGN NOTES:
#   - ONE COMMIT. Every file is read over HTTPS at one bcfishpass commit, pinned by full sha below, so the sets, the
#     README lines quoted and the SQL the rules are rendered from are one version. `parameters/` last changed at
#     1fae4eae67 (2026-07-07); the pin is the `main` read on 2026-12-02.
#   - A SET IS ITS THRESHOLDS AND ITS METHOD PER GROUP. A folder's CH row gives the thresholds, its method file says
#     per watershed group whether habitat is drawn on channel width (`cw`) or mean annual discharge (`mad`), and a
#     group the file does not list draws nothing (bcfishpass's CH SQL inner-joins the method table). Two folders
#     share a rearing rule when they share the rearing thresholds and the method in each of the 45 groups chinook
#     rearing is scored on (`data/tune/CH_rear_groups.csv`); spawning likewise on its own thresholds.
#   - THE DISCHARGE SOURCE. No README names one; `example_cwf`'s says discharge is used "where available". The CH
#     SQL joins fwapg's `whse_basemapping.fwa_stream_networks_discharge`, so each set was designed against fwapg's
#     MAD: recorded with the SQL line.
#   - SPAWNING IS SCORED BY #323, NOT BY THE TUNING. The evidence carries no chinook spawner records, so `CH_spawn`
#     is `no_response` in the published run; #323 scores the spawning rules against bcfishpass's known spawning
#     reaches (`data-raw/parameter_sets_spawn_score.R`). Two folders share a spawning rule when they share the spawning
#     thresholds and the method in each of the 125 groups holding known spawning (`ch_spawn_presence.csv`, written by
#     `data-raw/known_spawning_read.R`), and a set is scored where it can draw (listed, and marked as holding chinook
#     by bcfishpass's presence table) in at least 84 of them, or on its own groups from 20, as
#     `research/parameter_sets.md` ("The spawning readings") sets. The spawning floors are strict as the SQL reads
#     them (width > min, MAD > min), and the SQL passes two more: a river polygon in a cw group, a stream of order 8
#     or more in a mad group.
#     link's `default` CH row and method file are listed beside them, read at the link commit the published
#     evidence was built on (the ledger's `run_link_sha`), from the link repository at LINK_REPO.
#
# INPUT:  bcfishpass at `bfp_sha` over HTTPS (each example folder's two CSVs, its README where it has
#         one, and the CH SQL);
#         data/tune/CH_rear_{groups,summary}.csv; data/tune/parameter_sets/ch_spawn_presence.csv; the evidence
#         ledger the summary names; the link repository at LINK_REPO (default ../link). No database.
# OUTPUT: data/tune/parameter_sets/ch_sets.csv          one row per example folder, and link's `default`
#         data/tune/parameter_sets/ch_set_methods.csv   folder x group x method, for the groups each file lists
# RUN:    Rscript data-raw/parameter_sets_read.R   (repo root)
# ---------------------------------------------------------------------------
pkgload::load_all(quiet = TRUE)
options(warn = 1)

bfp_sha <- "7bafb952c2602efc51bf86b5176ee063e3f14054"
bfp_raw <- paste0("https://raw.githubusercontent.com/smnorris/bcfishpass/", bfp_sha)
sql_path <- "model/02_habitat_linear/sql/load_habitat_linear_ch.sql"
folders <- c("example_ccira", "example_cwf", "example_fptwg", "example_newgraph", "example_psf_fraser",
             "example_testing")
link_repo <- Sys.getenv("LINK_REPO", "../link")
out_dir <- "data/tune/parameter_sets"
fs::dir_create(out_dir)

fetch <- function(path, required = TRUE) {
  f <- tempfile()
  r <- curl::curl_fetch_disk(paste(bfp_raw, path, sep = "/"), f)
  if (r$status_code == 404L && !required) return(NULL)
  if (r$status_code != 200L) stop("HTTP ", r$status_code, " for ", path, " at ", bfp_sha, call. = FALSE)
  f
}
read_thr <- function(f) {
  x <- utils::read.csv(f, stringsAsFactors = FALSE, na.strings = c("", "NA"))
  x[x$species_code == "CH", , drop = FALSE]
}
read_method <- function(f) {
  x <- utils::read.csv(f, stringsAsFactors = FALSE, na.strings = c("", "NA"))
  if (!all(c("watershed_group_code", "model") %in% names(x))) stop("method file without its columns", call. = FALSE)
  x[!is.na(x$model), c("watershed_group_code", "model")]
}

# ---- the 45 groups chinook rearing is scored on, and link's default at the published run's commit ----
grp <- utils::read.csv("data/tune/CH_rear_groups.csv", stringsAsFactors = FALSE)
wsg45 <- sort(grp$watershed_group_code)
if (length(wsg45) != 45L) stop("expected the 45 groups of the published chinook rearing run", call. = FALSE)
summ <- utils::read.csv("data/tune/CH_rear_summary.csv", stringsAsFactors = FALSE)
led <- utils::read.csv(summ$evidence_ledger, stringsAsFactors = FALSE, colClasses = "character")
link_sha <- unique(strsplit(led$note[led$step == "run_link_sha"], ";", fixed = TRUE)[[1]])
if (length(link_sha) != 1L) stop("the ledger names more than one link commit", call. = FALSE)
link_show <- function(file) {
  f <- tempfile(fileext = ".csv")
  st <- system2("git", c("-C", link_repo, "show", sprintf("%s:inst/extdata/configs/default/%s", link_sha, file)),
                stdout = f)
  if (!identical(st, 0L) || file.size(f) == 0) stop("could not read link's ", file, " at ", link_sha, call. = FALSE)
  f
}

# ---- the SQL's discharge source ----
sql <- readLines(fetch(sql_path))
mad_line <- grep("fwa_stream_networks_discharge", sql)
if (!length(mad_line)) stop("the CH SQL joins no fwapg discharge table at ", bfp_sha, call. = FALSE)
discharge_source <- sprintf("fwapg whse_basemapping.fwa_stream_networks_discharge (%s lines %s)", sql_path,
                            paste(mad_line, collapse = ";"))
# the predicates this script and .set_rule_in() render must still be the SQL's, each as often as at the pin: the
# rearing predicate is written out in three blocks (rearing on spawning streams, downstream and upstream of
# spawning), so a term changed in one block changes its count. Compared with case and whitespace dropped.
needs <- c("s.gradient <= t.rear_gradient_max" = 3, "cw.channel_width <= t.rear_channel_width_max" = 3,
           "cw.channel_width >= t.rear_channel_width_min OR" = 3,
           "s.stream_order_parent >= 5 AND s.stream_order = 1" = 3, "mad.mad_m3s > t.rear_mad_min AND" = 3,
           "mad.mad_m3s <= t.rear_mad_max" = 3, "s.gradient <= t.spawn_gradient_max" = 2,
           "cw.channel_width > t.spawn_channel_width_min OR r.waterbody_key IS NOT NULL" = 1,
           "mad.mad_m3s > t.spawn_mad_min OR" = 1, "s.stream_order >= 8" = 1,
           "cw.channel_width <= t.spawn_channel_width_max" = 1,
           "av.barriers_ch_cm_co_pk_sk_dnstr = array[]::text[]" = 4, "s.edge_type IN (1000,1100,2000,2300)" = 4,
           "wb.waterbody_type = 'R'" = 4, "wb.waterbody_type IS NULL" = 4, "wsg.model = 'cw'" = 4,
           "wsg.model = 'mad'" = 4, "t.species_code = 'CH'" = 4, "p.ch is true" = 1,
           "inner join bcfishpass.parameters_habitat_method wsg" = 4)
squash <- function(x) gsub("[[:space:]]+", "", tolower(x))
sql_sq <- squash(paste(sql, collapse = "\n"))
n_found <- vapply(names(needs), function(n) {
  lengths(regmatches(sql_sq, gregexpr(squash(n), sql_sq, fixed = TRUE)))
}, numeric(1))
miss <- names(needs)[n_found != needs]
if (length(miss)) {
  stop("the CH SQL no longer reads, as often as at the pin: ", paste(miss, collapse = " | "), call. = FALSE)
}

readme_quote <- function(folder) {
  f <- fetch(file.path("parameters", folder, "README.md"), required = FALSE)
  if (is.null(f)) return("no README")
  l <- trimws(sub("^[-+*\t ]+", "", readLines(f, warn = FALSE)))
  hit <- l[grepl("discharge|\\bmad\\b|flow", l, ignore.case = TRUE)]
  if (length(hit)) paste(hit, collapse = " / ") else "README names no discharge source"
}

# ---- every folder ----
rows <- list()
methods <- list()
for (fo in folders) {
  thr <- read_thr(fetch(file.path("parameters", fo, "parameters_habitat_thresholds.csv")))
  me <- read_method(fetch(file.path("parameters", fo, "parameters_habitat_method.csv")))
  if (nrow(me)) {
    methods[[fo]] <- data.frame(set = fo, watershed_group_code = me$watershed_group_code, model = me$model,
                                rear_scored_group = me$watershed_group_code %in% wsg45)
  }
  rows[[fo]] <- list(set = fo, source = paste0("bcfishpass parameters/", fo), sha = bfp_sha, thr = thr, me = me,
                     readme = readme_quote(fo))
}
link_thr <- utils::read.csv(link_show("parameters_habitat_thresholds.csv"), stringsAsFactors = FALSE)
link_thr <- link_thr[link_thr$species_code == "CH", , drop = FALSE]
link_me <- read_method(link_show("parameters_habitat_method.csv"))
rows[["link_default"]] <- list(set = "link_default", source = "link configs/default", sha = link_sha, thr = link_thr,
                               me = link_me, readme = NA_character_)

cols_thr <- c("spawn_gradient_max", "spawn_channel_width_min", "spawn_channel_width_max", "spawn_mad_min",
              "spawn_mad_max", "rear_gradient_max", "rear_channel_width_min", "rear_channel_width_max",
              "rear_mad_min", "rear_mad_max")
one <- function(r) {
  has <- nrow(r$thr) == 1L && any(!is.na(unlist(r$thr[1, cols_thr])))
  v <- if (has) unlist(r$thr[1, cols_thr]) else stats::setNames(rep(NA_real_, length(cols_thr)), cols_thr)
  m45 <- r$me$model[match(wsg45, r$me$watershed_group_code)]
  data.frame(
    set = r$set, source = r$source, sha = r$sha, ch_thresholds = has, t(v),
    groups_listed = nrow(r$me), groups_cw = sum(r$me$model == "cw"), groups_mad = sum(r$me$model == "mad"),
    rear45_cw = sum(m45 %in% "cw"), rear45_mad = sum(m45 %in% "mad"), rear45_unlisted = sum(is.na(m45)),
    method45 = paste(ifelse(is.na(m45), "-", m45), collapse = ""),
    readme_discharge = r$readme, check.names = FALSE, stringsAsFactors = FALSE
  )
}
sets <- do.call(rbind, lapply(rows, one))
rownames(sets) <- NULL

# ---- distinct rules: rearing on its thresholds and the method in each of the 45, spawning likewise ----
sig_rear <- ifelse(sets$ch_thresholds,
                   paste(sets$rear_gradient_max, sets$rear_channel_width_min, sets$rear_channel_width_max,
                         sets$rear_mad_min, sets$rear_mad_max, sets$method45), NA)
# spawning: the method in each of the 125 groups holding known spawning (#323)
pres <- utils::read.csv(file.path(out_dir, "ch_spawn_presence.csv"), stringsAsFactors = FALSE)
wsg_spawn <- sort(pres$watershed_group_code[pres$known_spawning_rows > 0])
if (length(wsg_spawn) != 125L) stop("expected the 125 groups holding known chinook spawning", call. = FALSE)
pres_bcfp <- pres$watershed_group_code[pres$bcfishpass_ch]
method_spawn <- vapply(rows, function(r) {
  m <- r$me$model[match(wsg_spawn, r$me$watershed_group_code)]
  paste(ifelse(is.na(m), "-", m), collapse = "")
}, character(1))
draws_spawn <- vapply(rows, function(r) sum(wsg_spawn %in% r$me$watershed_group_code & wsg_spawn %in% pres_bcfp),
                      integer(1))
sig_spawn <- ifelse(sets$ch_thresholds,
                    paste(sets$spawn_gradient_max, sets$spawn_channel_width_min, sets$spawn_channel_width_max,
                          sets$spawn_mad_min, sets$spawn_mad_max, method_spawn[sets$set]), NA)
ids <- function(s, p) ifelse(is.na(s), NA, paste0(p, match(s, unique(s[!is.na(s)]))))
sets$rear_rule_id <- ids(sig_rear, "R")
sets$spawn_rule_id <- ids(sig_spawn, "S")

covered <- sets$rear45_cw + sets$rear45_mad
sets$rear_scored <- sets$ch_thresholds & covered >= 29L & sets$set != "link_default"
sets$why_not_scored <- ""
sets$why_not_scored[covered < 29L] <- sprintf("lists %d of the 45 groups chinook rearing is scored on",
                                              covered[covered < 29L])
sets$why_not_scored[!sets$ch_thresholds] <- "no CH thresholds (access model only)"
sets$why_not_scored[sets$set == "link_default"] <- "link's default, scored in the published run"
d_sp <- draws_spawn[sets$set]
sets$spawn_scored <- sets$ch_thresholds & (d_sp >= 20L | sets$set == "link_default")
sets$spawn_why_not_scored <- ""
own <- sets$spawn_scored & d_sp < 84L & sets$set != "link_default"
sets$spawn_why_not_scored[own] <- sprintf("draws in %d of the 125 spawning groups: scored on its own groups",
                                          d_sp[own])
low <- sets$ch_thresholds & !sets$spawn_scored
sets$spawn_why_not_scored[low] <- sprintf("draws in %d of the 125 spawning groups: too few to bootstrap over",
                                          d_sp[low])
sets$spawn_why_not_scored[!sets$ch_thresholds] <- "no CH thresholds (access model only)"
spawn_sql <- paste("gradient <= spawn_gradient_max and accessible, and: in a cw group, (channel width >",
                   "spawn_channel_width_min or a river polygon) and channel width <= spawn_channel_width_max; in a",
                   "mad group, MAD > spawn_mad_min or stream order >= 8; streams and rivers only; in a group",
                   "wsg_species_presence marks as holding chinook")
sets$spawn_rule_sql <- ifelse(sets$set == "link_default", "link's own predicate (rules.yaml at the sha)", spawn_sql)
sets$discharge_source <- ifelse(sets$set == "link_default", "set by link's own configuration", discharge_source)

utils::write.csv(sets, file.path(out_dir, "ch_sets.csv"), row.names = FALSE, na = "")
utils::write.csv(do.call(rbind, methods), file.path(out_dir, "ch_set_methods.csv"), row.names = FALSE, na = "")

cat("bcfishpass", bfp_sha, "; link", link_sha, "\n\n")
print(sets[, c("set", "ch_thresholds", "rear_gradient_max", "spawn_gradient_max", "rear45_cw", "rear45_mad",
               "rear45_unlisted", "rear_rule_id", "spawn_rule_id", "rear_scored", "why_not_scored")],
      row.names = FALSE)
cat("\ndischarge source:", discharge_source, "\n")
