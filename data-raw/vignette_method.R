# data-raw/vignette_method.R
# ---------------------------------------------------------------------------
# The data `vignettes/tuning-method.Rmd` reads, so the methodology article builds with no database and cannot
# quote a count the run did not make. Issue #93.
#
# WHY / DESIGN NOTES:
#   - THE REGISTERS ARE THE SPINE. inst/method/pipeline.csv names the steps and settings.csv every number that
#     shapes a result. Each settings `where` is resolved here against the code and the run: `fn:`, `script:` and
#     `code:` through the package's own resolver (tests/testthat/test-settings-register.R holds the same three);
#     `ext:` in the sibling repo at the commit the run used (link's configs at the comparison's `config_sha`, wet at
#     the flow build the database held, from the grade tables' `discharge_load`); `record:` from every fitted key's
#     saved summary. A value that does not hold stops the script, so the article cannot print a register the run
#     contradicts.
#   - THE FUNNEL IS RECOMPUTED, THEN CHECKED. The evidence ledger counts the drops before link's segment, in the
#     order they ran; data/fdis/build/reconcile.csv splits "not placed" into no usable point and no stream in reach.
#     The tuning's population filters (stream branch, fished area, range, blocked, barrier) are not ledgered, so they
#     are applied here step by step to the run's own visit tables, and each rearing key's last count must equal its
#     summary's `visits_in`, or the script stops; the scored visits (those in groups with both outcomes) are read
#     from the key's default rule. The visit tables are the run's:
#     their md5s must equal the grade tables' `evidence_md5`.
#   - THE DIAGRAMS ARE STATIC SVG, written by Graphviz (DiagrammeR, DiagrammeRsvg) and saved as text, so the article
#     needs neither package: package is shown by box colour; the hex stickers were tried beside the legend and dropped,
#     because at a legible chart width they are identical black hexes whose names cannot be read (#93's decision:
#     clarity first).
#   - THE WORKED EXAMPLES: three Bulkley visits, one kept on its nearest stream to the end (it is in the visit table),
#     one moved to the stream its 1:50k code names past a nearer one (#91), and one dropped for its snap distance, each
#     with the streams within the search radius that fresh's snap can reach (the database's fwa_stream_networks_sp less
#     unmapped and placeholder lines and the excluded edge types, so the ranking is the snap's); and the Bulkley segments of the chinook article's
#     bundle, counted by what each stage of the comparison did to them (fresh's predicate, then link's user-habitat
#     overlay and the connectivity pass together, which the saved flags cannot separate).
#
# INPUT:  inst/method/{pipeline,settings}.csv; scripts/logs/habitat/<date>_evidence_build_ledger.csv (the one the tables
#         name, knw_run_ledger());
#         data/fdis/build/{reconcile.csv,fish.rds} and data/fdis/derived/{visits_link,visits_species,walks,fdis_sites}.csv
#         (ignored; 0230, 0310); data/fdis_species_codes.csv (with fish.rds, the spawner evidence 0320 reads); data/thresholds.csv (#121's limits); data/tune/<key>_{summary,tune,grades_record}.csv (a grade table's record, #119; the
#         table itself, ignored, is checked against it where present); data/tune/grad_fwa/<key>_{summary,tune}.csv
#         (0320 with GRADIENT=fwa_gradient, the Atlas-gradient sensitivity, #92); data/compare/<key>_compare.csv;
#         for outcomes, every data/tune/<key>_summary.csv, each tuned key's data/tune/<key>_{honest,smoke}.csv and
#         data/compare/<key>_checks.csv, data/compare/compare.csv and inst/method/checks.csv (read, not pinned, so a
#         note edited there does not stale the bundle; a changed verdict, value or limit does, through the tables
#         it reads and outcomes' checks column);
#         data/tune/access_gate/wct_{readings,rules,tune_run,gate}.csv (#131, data-raw/access_gate_tune.R);
#         inst/vignette-data/bulk_segments.rds; ../link and ../wet checkouts holding the run's commits; the fwapg
#         database (PG* environment variables) for the snap example.
# OUTPUT: inst/vignette-data/method.rds   one named list: pipeline, settings (with each where's resolved value),
#         funnel, funnel_species, steps, picks, gradient_sensitivity, segment_at_site, site_gradient (#121: the measured
#         site gradient against link's segment gradient, and the flips at every published gradient limit), examples,
#         svg (flow, lineage), scope (#204: each published key's watershed groups, those with both outcomes, all
#         caught and none caught, and its grade gate), outcomes (#291: one row per key with a summary, what the
#         tuning found, from the helper behind research/tuning/README.md's table, with each tuned key's checks bar
#         the `reported` ones, and their values, limits and directions, in its `checks` column, #455), wct_slope
#         (#557: westslope cutthroat rearing's scored visits and catches by watershed group and slope class, the slope
#         limits at the pick's size floor, the close calls at each limit, link's access limit, and #131's readings and
#         the scored visits it found above a barrier the tuning missed, or NULL), meta (md5 of every source, written date, commit)
# RUN:    Rscript data-raw/vignette_method.R   (from the repo root, after any rerun of 0230, 0310, 0320 or 0330, and
#         after any change to the registers)
# ---------------------------------------------------------------------------
suppressPackageStartupMessages({
  library(dplyr)
  library(readr)
})
pkgload::load_all(quiet = TRUE)

dir_out <- "inst/vignette-data"
f_pipeline <- "inst/method/pipeline.csv"
f_settings <- "inst/method/settings.csv"
# the ledger the published tables were scored on, not the newest on disk (#111)
ledger <- knw_run_ledger("data/tune")
f_reconcile <- "data/fdis/build/reconcile.csv"
derived <- c(visits_link = "data/fdis/derived/visits_link.csv", visits_species = "data/fdis/derived/visits_species.csv",
             walks = "data/fdis/derived/walks.csv")
f_sites <- "data/fdis/derived/fdis_sites.csv"
f_codes <- "data/fdis_species_codes.csv"
f_fish <- "data/fdis/build/fish.rds"
link_repo <- Sys.getenv("LINK_REPO", "../link")
wet_repo <- Sys.getenv("WET_REPO", "../wet")
example_wsg <- "BULK"
rd <- function(f, ...) read_csv(f, show_col_types = FALSE, progress = FALSE, ...)

# the bundle names the commit it was built at, so every file it resolves must be that commit's: this script, the
# registers, the package code, and every file a script: or code: row reads
git <- function(...) {
  out <- suppressWarnings(system2("git", c(...), stdout = TRUE, stderr = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(c(...), collapse = " "), " failed: ", out[1])
  out
}
reg_files <- unique(vapply(Filter(function(w) grepl("^(script|code):", w),
                                  unlist(strsplit(utils::read.csv(f_settings, colClasses = "character")$where, ";",
                                                  fixed = TRUE))),
                           function(w) .knw_where_parse(w)$parts[1], ""))
src_code <- unique(c("data-raw/vignette_method.R", "inst/method", "R", reg_files))
dirty <- git("status", "--porcelain", "--", src_code)
if (length(dirty)) stop("commit these first, so the bundle's commit is the code it ran: ", paste(dirty, collapse = "; "))

# ---- the run: fitted keys, their evidence and flow build -------------------------------------------
summ <- bind_rows(lapply(sort(list.files("data/tune", "_summary\\.csv$", full.names = TRUE)),
                         rd, col_types = cols(.default = "c")))
fitted <- summ |> filter(status == "fitted")
keys <- paste(fitted$species_code, fitted$stage, sep = "_")
f_tune <- file.path("data/tune", paste0(keys, "_tune.csv"))
f_grades <- file.path("data/tune", paste0(keys, "_grades.csv"))
f_records <- file.path("data/tune", paste0(keys, "_grades_record.csv"))
f_compare <- sort(list.files("data/compare", "_compare\\.csv$", full.names = TRUE))
# each grade table's record (#119), tracked, not the ignored table: the bundle pins the record, so it rebuilds where the
# tables are not. A table that is here must be the one its record describes
g1 <- lapply(f_records, knw_grade_record_read)
for (i in which(file.exists(f_grades))) knw_grade_record_check(g1[[i]], f_grades[i])
rec_ledger <- unique(vapply(g1, function(g) g$evidence_ledger, ""))
if (!identical(rec_ledger, ledger)) {
  stop("the grade records name the ledger ", paste(rec_ledger, collapse = ", "), ", the summaries ", ledger)
}
# graded from curves on link's segment gradient, the gradient the article says the rules were scored on (#92)
off_grad <- f_grades[!vapply(g1, .knw_grade_grad_ok, logical(1))]
if (length(off_grad)) stop("not graded from a curve on link's segment gradient (curve_grad, #92); rerun 0320: ", paste(off_grad, collapse = ", "))
ev <- unique(vapply(g1, function(g) g$evidence_md5, ""))
if (length(ev) != 1) stop("the grade tables were made on ", length(ev), " evidence builds")
if (!identical(ev, paste(unname(tools::md5sum(derived)), collapse = ";"))) {
  stop("data/fdis/derived is not the evidence the grades were made on: restore it from the directory the run's ledger ",
       "names or with PULL=TRUE scripts/0336-archive.R (0310 refuses to write a build settled on another schema there)")
}
loads <- unique(vapply(g1, function(g) g$discharge_load, ""))
if (length(loads) != 1) stop("the grade tables were made on ", length(loads), " flow loads")
wet_sha <- regmatches(loads, regexpr("(?<=wet )[0-9a-f]{7,40}", loads, perl = TRUE))
if (length(wet_sha) != 1) stop("no wet commit in the flow load: ", loads)
cfg_sha <- unique(unlist(lapply(f_compare, function(f) rd(f, col_types = cols(.default = "c"))$config_sha)))
if (length(cfg_sha) != 1) stop("the comparison read ", length(cfg_sha), " link config commits")

# ---- the registers, each value resolved -------------------------------------------------------------
pipeline <- rd(f_pipeline, col_types = cols(.default = "c", step = "i"))
settings <- rd(f_settings, col_types = cols(.default = "c", step = "i"), na = character())
git_show <- function(repo, sha, path) {
  out <- suppressWarnings(system2("git", c("-C", repo, "show", paste0(sha, ":", path)), stdout = TRUE, stderr = TRUE))
  if (!is.null(attr(out, "status"))) stop("git show ", sha, ":", path, " in ", repo, " failed: ", out[1])
  out
}
ext_value <- function(w) {
  repo <- c(link = link_repo, wet = wet_repo)[[w$parts[1]]]
  sha <- c(link = cfg_sha, wet = wet_sha)[[w$parts[1]]]
  txt <- git_show(repo, sha, w$parts[2])
  if (grepl("\\.csv$", w$parts[2])) {
    v <- utils::read.csv(text = txt, colClasses = "character")[[w$parts[3]]]
    if (is.null(v)) stop(w$parts[2], " has no column ", w$parts[3])
    v <- unique(v[!is.na(v) & nzchar(v) & v != "NA"])
    return(list(value = .knw_setting_parse(paste(v, collapse = ";")), sha = sha))
  }
  if (grepl("\\.ya?ml$", w$parts[2])) {
    y <- yaml::yaml.load(paste(txt, collapse = "\n"))
    path <- strsplit(w$parts[3], ".", fixed = TRUE)[[1]]
    # every level above the key must exist, so a moved or misspelt path is an error, not "unset"
    for (k in utils::head(path, -1)) {
      if (!is.list(y) || !k %in% names(y)) stop(w$parts[2], " at ", sha, " has no ", w$parts[3])
      y <- y[[k]]
    }
    leaf <- utils::tail(path, 1)
    # an absent leaf reads "unset", so the leaf must be a key the sibling's own code reads at that commit; a
    # misspelt or renamed key is then an error rather than a match
    access <- paste(path, collapse = "$")
    hits <- suppressWarnings(system2("git", c("-C", repo, "grep", "-c", "-F", access, sha, "--", "R"),
                                     stdout = TRUE, stderr = TRUE))
    if (!is.null(attr(hits, "status"))) stop(access, " is not read by ", w$parts[1], "'s R code at ", sha)
    v <- if (is.list(y)) y[[leaf]] else stop(w$parts[2], " at ", sha, ": ", w$parts[3], " is not a key")
    return(list(value = if (is.null(v)) "unset" else as.character(v), sha = sha))
  }
  tf <- tempfile(fileext = ".R")
  on.exit(unlink(tf))
  writeLines(txt, tf)
  list(value = .knw_where_value(paste0("script:", basename(tf), ":", w$parts[3]), dirname(tf)), sha = sha)
}
record_value <- function(w) {
  tbl <- sub("\\$.*$", "", w$parts[1])
  col <- sub("^.*\\$", "", w$parts[1])
  if (tbl != "summary") stop("record: reads the summaries only, not ", tbl)
  v <- unique(fitted[[col]])
  v <- v[!is.na(v) & nzchar(v)]
  .knw_setting_parse(paste(v, collapse = ";"))
}
resolved <- list()
for (i in seq_len(nrow(settings))) {
  want <- .knw_setting_parse(settings$value[i])
  for (where in strsplit(settings$where[i], ";", fixed = TRUE)[[1]]) {
    w <- .knw_where_parse(where)
    sha <- NA_character_
    if (w$kind == "ext") {
      e <- ext_value(w)
      sha <- e$sha
      got <- e$value
    } else {
      got <- switch(w$kind,
                    fn = .knw_where_value(where),
                    script = .knw_where_value(where, "."),
                    code = if (.knw_where_holds(where, settings$value[i], ".")) want else .knw_where_values(where, "."),
                    record = record_value(w))
    }
    if (!identical(got, want)) {
      stop(settings$key[i], ": ", where, " holds ", paste(got, collapse = ";"), ", the register ", settings$value[i])
    }
    resolved[[length(resolved) + 1L]] <- tibble(key = settings$key[i], where = where, kind = w$kind, sha = sha)
  }
}
resolved <- bind_rows(resolved)

# ---- the funnel: every visit to the scored populations ----------------------------------------------
led <- rd(ledger, col_types = cols(.default = "c"))
ln <- function(step) as.numeric(led$n[led$step == step])
rec <- rd(f_reconcile, col_types = cols(.default = "c"))
rn <- function(metric) as.numeric(rec[[2]][rec[[1]] == metric])
n_in <- ln("fdis_sites_in")
n_utm <- rn("sites_with_utm")
n_placed <- rn("sites_placed")
if (n_in - n_placed != ln("not_placed")) stop("the reconcile's placed count does not match the ledger's not_placed")
drops <- c("far_snap", "ws50_mismatch", "junk_date", "effort_sentinel_or_none", "catch_unknown", "no_link_segment")
val <- function(key) settings$value[settings$key == key]
# the evidence was placed with the register's snap limits (#91): 0230 takes them from SNAP_LIMIT / SNAP_LIMIT_CODE
# when set and records what it used, and 0310 ledgers that record, so the ledger is what describes the evidence. The
# reconcile table and sites.rds are 0230's current build, which must be the one the ledger was built from.
if (!identical(led$note[led$step == "md5_sites"], unname(tools::md5sum(file.path(dirname(f_reconcile), "sites.rds"))))) {
  stop("data/fdis/build/sites.rds is not the build ", ledger, " was made from: rerun 0230 and 0310 together")
}
for (k in c("snap_limit", "snap_limit_code")) {
  got <- ln(paste0(k, "_m"))
  if (length(got) != 1L || !isTRUE(got == as.numeric(val(k))) || !isTRUE(rn(paste0(k, "_m")) == got)) {
    stop("the evidence was placed with ", k, " ", paste(got, collapse = ", "), " (ledger), not the register's ", val(k))
  }
}
why <- c(far_snap = sprintf("more than %s m from its stream (%s m where its tributary code names the stream)",
                             val("snap_limit"), val("snap_limit_code")),
         ws50_mismatch = "its tributary code names no stream in reach", junk_date = "no usable date",
         effort_sentinel_or_none = "no fished area or time", catch_unknown = "no known catch",
         no_link_segment = "no link segment at the site")
funnel <- tibble(stage = c("FDIS visits", "with a usable point", "placed on the Atlas"),
                 n = c(n_in, n_utm, n_placed),
                 reason = c(NA, "no usable map point", sprintf("no stream within %s m", val("snap_search"))))
n <- n_placed
for (d in drops) {
  n <- n - ln(d)
  funnel <- bind_rows(funnel, tibble(stage = d, n = n, reason = why[[d]]))
}
vl <- rd(derived[["visits_link"]], guess_max = 1e5,
         col_types = cols(site_visit = "c", species_caught = "c", blocks_absence_of = "c", hydro_zone = "c"))
vs <- rd(derived[["visits_species"]], col_types = cols(site_visit = "c"))
if (nrow(vl) != n) stop("visits_link holds ", nrow(vl), " visits; the ledger leaves ", n)
fm <- formals(knw_tune_run)
edge_stream <- eval(fm$edge_stream)
area_range <- eval(fm$area_range)
stream <- vl$edge_type %in% edge_stream & !(vl$wb_river %in% TRUE) & !(vl$wb_wetland %in% TRUE) &
  !(vl$wb_lake %in% TRUE)
area_ok <- !is.na(vl$area_m2) & vl$area_m2 >= area_range[1] & vl$area_m2 <= area_range[2]
funnel_species <- list()
for (k in keys[fitted$stage == "rear"]) {
  sp <- sub("_rear$", "", k)
  s_row <- fitted[fitted$species_code == sp & fitted$stage == "rear", ]
  st <- vs[vs$species_code == sp, c("site_visit", "status", "in_range")]
  d <- vl[stream & area_ok, ]
  steps <- c(kept = nrow(vl), stream_branch = sum(stream), fished_area = nrow(d))
  d <- merge(d, st, by = "site_visit")
  d <- d[d$in_range %in% TRUE, ]
  steps["in_range"] <- nrow(d)
  d <- d[d$status != "blocked", ]
  steps["not_blocked"] <- nrow(d)
  bcol <- paste0("barrier_dnstr_", tolower(sp))
  d <- d[d[[bcol]] %in% FALSE, ]
  steps["no_barrier"] <- nrow(d)
  tn <- rd(file.path("data/tune", paste0(k, "_tune.csv")), col_types = cols(.default = "c"))
  steps["scored"] <- as.numeric(tn$n_visits[tn$is_default == "TRUE"])
  if (steps[["no_barrier"]] != as.numeric(s_row$visits_in)) {
    stop(k, ": the recomputed population is ", steps[["no_barrier"]], ", the run's visits_in ", s_row$visits_in)
  }
  funnel_species[[k]] <- tibble(species_code = sp, stage = names(steps), n = unname(steps),
                                groups_both = as.numeric(s_row$groups_both))
}
funnel_species <- bind_rows(funnel_species)

# ---- step blocks: counts in and out -------------------------------------------------------------------
sites <- rd(f_sites, guess_max = 1e5,
            col_types = cols(site_visit = "c", species_caught = "c", blocks_absence_of = "c"))
if (nrow(sites) != n_in || sum(!sites$flag_not_placed) != n_placed) stop("fdis_sites is not the ledger's build")
# 0240 writes fdis_sites.csv from sites.rds, which the md5 above ties to the ledger; the placement columns the examples
# are chosen by must be that build's, or a stale table passes the counts (#91: they do not depend on the limits)
s_rds <- readRDS(file.path(dirname(f_reconcile), "sites.rds"))
s_rds <- s_rds[match(sites$site_visit, s_rds$site_visit), ]
for (col in c("flag_far_snap", "flag_ws50_mismatch", "snap_confirmed", "snap_moved", "blue_line_key")) {
  if (!identical(as.character(sites[[col]]), as.character(s_rds[[col]]))) {
    stop("fdis_sites.csv's ", col, " is not sites.rds's: rerun scripts/0240")
  }
}
placed <- !sites$flag_not_placed
steps <- list(
  `1` = c(visits = n_in),
  `2` = c(placed = n_placed, kept_after_snap = n_placed - ln("far_snap") - ln("ws50_mismatch"),
          # the 1:50k check over placed visits only: 0230 also checks visits it could not place
          ws50_checked = sum(placed & sites$ws50_checked %in% TRUE),
          ws50_mismatch_all = sum(placed & sites$flag_ws50_mismatch %in% TRUE)),
  `5` = c(kept = nrow(vl), routed = sum(vl$pick_source == "pcic_routed", na.rm = TRUE),
          balance = sum(vl$pick_source == "wet_balance", na.rm = TRUE)),
  `6` = vapply(f_tune, function(f) as.numeric(nrow(rd(f, col_types = cols(.default = "c")))), 0) |>
    stats::setNames(keys),
  `7` = stats::setNames(as.numeric(fitted$region_n), keys)
)

# ---- the picks at one and at the stricter number of SEs, every fitted key ----------------------------------
se_strict <- as.numeric(val("se_strict"))
picks <- bind_rows(lapply(keys, function(k) {
  t <- utils::read.csv(file.path("data/tune", paste0(k, "_tune.csv")))
  a <- knw_tune_repick(t)
  b <- knw_tune_repick(t, se_mult = se_strict)
  rec <- fitted$rule_recommended[paste(fitted$species_code, fitted$stage, sep = "_") == k]
  if (!identical(a$rule, rec)) stop(k, ": the replay at one SE is not the run's recommended rule")
  tibble(key = k, default = t$rule[t$is_default], pick = a$rule, close_calls = a$n_region,
         pick_strict = b$rule, close_calls_strict = b$n_region, rules = nrow(t))
}))

# ---- the segment at a site (#92, #120): link's full network cuts a stream at the observations of the species it ----
# models, so there a site with fish usually starts its own segment, and its minimal network does not; on the
# stream-line sites of a usual fished area of the network the published tables were scored on, as
# data-raw/segment_gradient_check.R measures them
d_sg <- vl[stream & area_ok, ]
at_site <- d_sg$segment_start_offset_m >= -1 & d_sg$segment_start_offset_m <= 5
fish <- d_sg$catch_status == "fish"
segment_at_site <- list(n = nrow(d_sg), at_site_fish = mean(at_site[fish]), at_site_zero = mean(at_site[!fish]),
                        len_fish = stats::median(d_sg$segment_length_m[fish]),
                        len_zero = stats::median(d_sg$segment_length_m[!fish]))
if (!all(d_sg$catch_status %in% c("fish", "zero"))) stop("a kept visit has a catch status other than fish or zero")

# ---- the gradient sensitivity: the same keys scored on the Atlas line's gradient (#92) ----------------------------
# 0320 with GRADIENT=fwa_gradient, on the main fold seed, on this run's evidence; the main run reads link's segment
# gradient. Each key's summary must name the gradient and the evidence, or the comparison is with another run
dir_fwa <- "data/tune/grad_fwa"
f_fwa_tune <- file.path(dir_fwa, paste0(keys, "_tune.csv"))
f_fwa_summ <- file.path(dir_fwa, paste0(keys, "_summary.csv"))
miss <- c(f_fwa_tune, f_fwa_summ)[!file.exists(c(f_fwa_tune, f_fwa_summ))]
if (length(miss)) stop("no Atlas-gradient sensitivity for: ", paste(miss, collapse = ", "), " (GRADIENT=fwa_gradient 0320)")
# identical() on the unique values: a missing column (NULL) or an NA must refuse, not pass as logical(0) or error
if (!identical(unique(fitted$curve_grad), "segment_gradient")) stop("the main run's summaries do not all name segment_gradient (#92)")
gradient_sensitivity <- bind_rows(lapply(seq_along(keys), function(i) {
  s_fwa <- rd(f_fwa_summ[i], col_types = cols(.default = "c"))
  if (!identical(s_fwa$curve_grad, "fwa_gradient") || !identical(s_fwa$evidence_md5, ev)) {
    stop(f_fwa_summ[i], " was not scored on the Atlas line's gradient on this run's evidence")
  }
  main <- utils::read.csv(file.path("data/tune", paste0(keys[i], "_tune.csv")))
  alt <- utils::read.csv(f_fwa_tune[i])
  rec_main <- main$rule[main$recommended %in% TRUE]
  rec_alt <- alt$rule[alt$recommended %in% TRUE]
  tibble(key = keys[i], pick = rec_main, pick_atlas = rec_alt,
         grad_lo = min(main$grad_max[main$in_region %in% TRUE]), grad_hi = max(main$grad_max[main$in_region %in% TRUE]),
         grad_lo_atlas = min(alt$grad_max[alt$in_region %in% TRUE]),
         grad_hi_atlas = max(alt$grad_max[alt$in_region %in% TRUE]),
         pick_in_atlas_region = rec_main %in% alt$rule[alt$in_region %in% TRUE],
         atlas_pick_in_region = rec_alt %in% main$rule[main$in_region %in% TRUE])
}))

# ---- the measured site gradient against link's segment gradient (#121) ------------------------------------------------
# as data-raw/site_gradient_check.R computes it, through the same functions: every gradient limit data/thresholds.csv
# publishes (fitted or underpowered, so WCT rearing is in), over each key's scored visits on the stream branch, each
# rearing key's population held to its tracked n_visits. The yardstick is two readings at one site
f_thr <- "data/thresholds.csv"
v_sg <- knw_site_gradient_visits(vl)
sb_sg <- v_sg[v_sg$stream_branch, ]
two_sg <- v_sg[!is.na(v_sg$meas) & !is.na(v_sg$meas2), ]
lim_sg <- rd(f_thr, col_types = cols(.default = "c")) |>
  filter(component == "gradient", !is.na(value)) |>
  transmute(species_code, stage, key = paste(species_code, stage, sep = "_"), limit = as.numeric(value),
            n_visits = as.integer(n_visits))
site_gradient_limits <- bind_rows(lapply(seq_len(nrow(lim_sg)), function(i) {
  d <- knw_site_gradient_population(v_sg, vs, lim_sg$species_code[i], lim_sg$stage[i])
  if (lim_sg$stage[i] == "rear" && nrow(d) != lim_sg$n_visits[i]) {
    stop(lim_sg$key[i], ": ", nrow(d), " visits, not the tuning's ", lim_sg$n_visits[i])
  }
  lad <- utils::read.csv(file.path("data/tune", paste0(lim_sg$key[i], "_tune.csv")))$grad_max
  cbind(lim_sg[i, c("key", "limit")], population = nrow(d),
        knw_gradient_flips(d, lim_sg$limit[i], "segment_gradient", lad))
}))
site_gradient <- list(placed = nrow(v_sg), measured = sum(!is.na(v_sg$meas)),
                      stream_branch_measured = sum(!is.na(sb_sg$meas)),
                      yardstick = knw_gradient_agree(two_sg$meas, two_sg$meas2),
                      segment = knw_gradient_agree(sb_sg$meas, sb_sg$segment_gradient),
                      limits = site_gradient_limits)

# ---- worked examples ----------------------------------------------------------------------------------
conn <- DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
near <- function(s) {
  DBI::dbGetQuery(conn, sprintf("
    WITH p AS (SELECT ST_Transform(ST_SetSRID(ST_MakePoint(%.3f, %.3f), %d), 3005) AS g)
    SELECT s.blue_line_key, s.gnis_name, round(min(ST_Distance(s.geom, p.g))::numeric, 1) AS distance_m
      FROM whse_basemapping.fwa_stream_networks_sp s, p
     WHERE ST_DWithin(s.geom, p.g, %s)
       AND s.localcode_ltree IS NOT NULL AND NOT s.wscode_ltree <@ '999' AND s.edge_type NOT IN (%s)
     GROUP BY s.blue_line_key, s.gnis_name
     ORDER BY 3, 1", s$utm_easting, s$utm_northing, 32600L + as.integer(s$utm_zone), val("snap_search"),
    gsub(";", ", ", val("snap_edges_excluded"), fixed = TRUE)))
}
pick_example <- function(cand) {
  for (i in seq_len(nrow(cand))) {
    nb <- near(cand[i, ])
    if (nrow(nb) >= 3) return(list(site = cand[i, ], near = nb))
  }
  stop("no ", example_wsg, " visit with three streams in reach")
}
bulk <- sites[sites$watershed_group_code %in% example_wsg & !sites$flag_not_placed, ]
bulk <- bulk[order(bulk$site_visit), ]
in_vl <- bulk$site_visit %in% vl$site_visit
ex_kept <- pick_example(bulk[in_vl & bulk$snap_confirmed %in% TRUE & !(bulk$snap_moved %in% TRUE), ])
ex_moved <- pick_example(bulk[in_vl & bulk$snap_moved %in% TRUE, ])
ex_far <- pick_example(bulk[bulk$flag_far_snap & !(bulk$snap_confirmed %in% TRUE), ])
DBI::dbDisconnect(conn)
# each example is what it claims: kept and dropped on their nearest stream, moved onto a named one past a nearer one
for (ex in list(ex_kept, ex_far)) {
  if (ex$near$blue_line_key[1] != ex$site$blue_line_key) {
    stop(ex$site$site_visit, ": the nearest stream is not the one placed")
  }
}
if (!(ex_far$site$distance_to_stream > as.numeric(val("snap_limit")))) {
  stop(ex_far$site$site_visit, ": the dropped example lies within snap_limit")
}
i_moved <- match(ex_moved$site$blue_line_key, ex_moved$near$blue_line_key)
if (is.na(i_moved) || i_moved == 1L) stop(ex_moved$site$site_visit, ": the moved visit's stream is not past a nearer one")
seg <- readRDS(file.path(dir_out, "bulk_segments.rds")) |> sf::st_drop_geometry()
# the drops and additions first: summarise() evaluates in order, so a later argument would see the summed flags
stages <- seg |>
  summarise(dropped_default = sum(pre_default %in% TRUE & !(flag_default %in% TRUE)),
            added_default = sum(!(pre_default %in% TRUE) & flag_default %in% TRUE),
            dropped_tuned = sum(pre_tuned %in% TRUE & !(flag_tuned %in% TRUE)),
            added_tuned = sum(!(pre_tuned %in% TRUE) & flag_tuned %in% TRUE),
            segments = n(),
            across(c(pre_default, flag_default, pre_tuned, flag_tuned), ~ sum(.x %in% TRUE)))
adds_up <- function(r) {
  stages[[paste0("pre_", r)]] - stages[[paste0("dropped_", r)]] + stages[[paste0("added_", r)]] ==
    stages[[paste0("flag_", r)]]
}
if (!adds_up("default") || !adds_up("tuned")) stop("the stage counts do not add up")

# ---- diagrams -------------------------------------------------------------------------------------------
pal <- c(knowledge = "#0072B2", fwapg = "#009E73", link = "#D55E00", wet = "#56B4E9", fresh = "#E69F00",
         source = "#DDDDDD")
ink <- c(knowledge = "#FFFFFF", fwapg = "#FFFFFF", link = "#FFFFFF", wet = "#000000", fresh = "#000000",
         source = "#000000")
# a Graphviz HTML-like label: wrapped at w characters, escaped, with the registers' backticked package and tool names in
# a monospace face, as the article sets them in code font
lab <- function(x, w = 24) {
  one <- function(s) {
    l <- gsub("&", "&amp;", strwrap(gsub("'", "\u2019", s, fixed = TRUE), w), fixed = TRUE)
    l <- gsub(">", "&gt;", gsub("<", "&lt;", l, fixed = TRUE), fixed = TRUE)
    paste(gsub("`([^`]+)`", '<FONT FACE="monospace">\\1</FONT>', l), collapse = "<BR/>")
  }
  unname(vapply(x, one, ""))
}
plain <- function(x) gsub("`", "", x, fixed = TRUE)
node <- function(id, label, pkg, shape = "box", w = 24) {
  sprintf('%s [label=<%s>, fillcolor="%s", fontcolor="%s", shape=%s]', id, lab(label, w), pal[pkg], ink[pkg], shape)
}
# each package box opens the package's site, each source box its source, each step box its section below
url_pkg <- c(knowledge = "https://newgraphenvironment.github.io/knowledge/",
             fwapg = "https://smnorris.github.io/fwapg/", link = "https://newgraphenvironment.github.io/link/",
             wet = "https://newgraphenvironment.github.io/wet/", fresh = "https://newgraphenvironment.github.io/fresh/")
src <- tribble(
  ~id, ~label, ~url,
  "fdis", "FDIS electrofishing", "https://fresh-bc.s3.us-west-2.amazonaws.com/fdis/README.md",
  "fwa", "Freshwater Atlas",
  "https://www2.gov.bc.ca/gov/content/data/geographic-data-services/topographic-data/freshwater",
  "pcic", "PCIC streamflow", "https://www.pacificclimate.org/",
  "obs", "`bcfishobs`", "https://github.com/smnorris/bcfishobs"
)
legend <- function(pkgs) {
  paste0('subgraph cluster_leg { label=""; margin=10; color="#BBBBBB"; style="rounded"; ',
         "node [fontsize=10, width=0.95, height=0.3]\n{ rank=same; ",
         paste(sprintf('l_%s [label=<%s>, fillcolor="%s", fontcolor="%s"%s]', pkgs,
                       lab(ifelse(pkgs %in% names(url_pkg), paste0("`", pkgs, "`"), pkgs)), pal[pkgs], ink[pkgs],
                       ifelse(pkgs %in% names(url_pkg),
                              sprintf(', URL="%s", target="_top", tooltip="%s"', url_pkg[pkgs], pkgs), "")),
               collapse = "; "), " } }")
}
sources_row <- paste0('subgraph cluster_src { label=""; margin=10; color="#BBBBBB"; style="rounded,dashed"; ',
                      "node [fontsize=10, width=1.2, height=0.3]\n{ rank=same; ",
                      paste(sprintf(paste('x_%s [label=<%s>, fillcolor="%s", fontcolor="%s", URL="%s",',
                                          'target="_top", tooltip="%s"]'),
                                    src$id, lab(src$label), pal["source"], ink["source"], src$url, plain(src$label)),
                            collapse = "; "), " } }")
head_dot <- paste0('graph [rankdir=TB, nodesep=0.3, ranksep=0.25, fontname="Helvetica", bgcolor="transparent"]\n',
                   'node [shape=box, style="rounded,filled", fontname="Helvetica", fontsize=12, width=2.8, ',
                   'height=0.5, color="#FFFFFF00"]\nedge [color="#777777", arrowsize=0.6]')
pkgs_flow <- c("knowledge", "fwapg", "link", "wet", "fresh")
# sub() takes one replacement, so the per-step link is pasted onto each node instead
step_nodes <- paste0(sub("]$", "", node(paste0("s", pipeline$step), paste0(pipeline$step, "  ", pipeline$label),
                                        pipeline$package)),
                     sprintf(', URL="#step-%d", target="_self", tooltip="step %d"]', pipeline$step, pipeline$step))
dot_flow <- paste0("digraph pipeline {\n", head_dot, "\n", sources_row, "\n", legend(pkgs_flow), "\n",
                   paste(step_nodes, collapse = "\n"), "\n",
                   paste(sprintf("s%d -> s%d", pipeline$step[-nrow(pipeline)], pipeline$step[-1]), collapse = "\n"),
                   "\nx_pcic -> l_link [style=invis]",
                   sprintf("\nl_%s -> s1 [style=invis]\n}", pkgs_flow[ceiling(length(pkgs_flow) / 2)]))
lin <- tribble(
  ~id, ~label, ~pkg, ~shape,
  "fdis", "FDIS electrofishing export (Province of BC)", "source", "ellipse",
  "fwa", "BC Freshwater Atlas", "source", "ellipse",
  "pcic", "PCIC VIC-GL runoff, routed by Raven", "source", "ellipse",
  "obs", "`bcfishobs` fish observations", "source", "ellipse",
  "atlas", "Atlas streams in a database", "fwapg", "box",
  "cross", "PCIC flows put on Atlas streams (the `fwapg` fork)", "fwapg", "box",
  "sites", "sites on the stream map", "knowledge", "box",
  "segs", "`link`’s stream segments, access and habitat", "link", "box",
  "flow", "flow on each segment, PCIC’s or `wet`’s balance", "wet", "box",
  "evid", "each site with its segment", "knowledge", "box",
  "tune", "habitat definitions scored and chosen, curves and grades", "knowledge", "box",
  "cmp", "both habitat definitions run on `link`’s streams", "fresh", "box",
  "pub", "thresholds and grades for `link`", "knowledge", "box"
)
lin_edges <- c("fwa -> atlas", "fdis -> sites", "atlas -> sites", "atlas -> segs", "obs -> segs",
               "pcic -> cross", "atlas -> cross", "cross -> flow", "sites -> evid", "segs -> evid",
               "flow -> evid", "evid -> tune", "tune -> cmp", "segs -> cmp", "tune -> pub", "cmp -> pub")
dot_lin <- paste0("digraph lineage {\n", head_dot, "\nnode [width=1.4, fontsize=15]\ngraph [nodesep=0.12, ranksep=0.3]\n",
                  legend(c("source", pkgs_flow)), "\n",
                  paste(node(lin$id, lin$label, lin$pkg, lin$shape, w = 15), collapse = "\n"), "\n",
                  paste(lin_edges, collapse = "\n"), "\nl_wet -> fdis [style=invis]\n}")
svg_of <- function(dot) DiagrammeRsvg::export_svg(DiagrammeR::grViz(dot))
svg <- list(flow = svg_of(dot_flow), lineage = svg_of(dot_lin))

# ---- the scorer's groups and the grade gate, per published key (#204) -----------------------------------------------
# every key the run publishes (fitted or underpowered, so WCT rearing is in): the watershed groups its visits fall in,
# those with both outcomes (the only ones the fixed-intercept scorer and the curve keep), and the gate, the curve's
# held-out deviance against no habitat definition's on the same visits (grade_withheld when it is no lower). The flag is
# the run's, not recomputed here from the summary's rounded deviances, and a key whose curve failed has neither
# deviance (R/tune_run.R)
scope <- summ |>
  filter(status %in% c("fitted", "underpowered")) |>
  transmute(key = paste(species_code, stage, sep = "_"), status,
            groups = as.integer(groups), groups_both = as.integer(groups_both),
            grade_withheld = as.logical(grade_withheld),
            dev_curve = as.numeric(dev_curve), null_heldout_curve = as.numeric(null_heldout_curve))
if (anyNA(scope[c("groups", "groups_both", "grade_withheld")]) || any(scope$groups_both > scope$groups) ||
    !identical(is.na(scope$dev_curve), is.na(scope$null_heldout_curve))) {
  stop("a published key's summary has a missing group count or gate flag, or one deviance of the gate without the other")
}
# the groups the scorer drops, split by why: every site caught the species (or showed spawner evidence), or none did.
# The population is the tuning's own (.tune_population(), the code knw_tune_run() scores), and its group counts must
# equal the summary's, so the split describes the run that published
codes <- rd(f_codes, col_types = cols(.default = "c"), na = "")
fish <- readRDS(f_fish)
spawner <- knw_spawner_evidence(fish, vl |> inner_join(vs |> filter(species_code == "BT") |> select(site_visit, pooling),
                                                       by = "site_visit") |> select(site_visit, month, pooling), codes)
base_run <- .tune_base(vl, edge_stream, area_range)
split_of <- function(key) {
  sp <- sub("_.*$", "", key)
  pop <- .tune_population(base_run, vs, sp, sub("^[^_]*_", "", key), spawner)
  if (is.null(pop$resp)) stop(key, ": no response in the tuning's population")
  y <- pop$d[[pop$resp]]
  g <- pop$d$wsg
  c(groups = nlevels(g), groups_both = sum(tapply(y, g, function(v) any(v == 1L) && any(v == 0L))),
    groups_all = sum(tapply(y, g, function(v) all(v == 1L))), groups_none = sum(tapply(y, g, function(v) all(v == 0L))))
}
spl <- t(vapply(scope$key, split_of, numeric(4)))
same_groups <- identical(unname(spl[, "groups"]), as.numeric(scope$groups)) &&
  identical(unname(spl[, "groups_both"]), as.numeric(scope$groups_both))
if (!same_groups) {
  stop("the tuning's population, rebuilt here, does not give the summaries' group counts: ",
       paste(scope$key, spl[, "groups"], scope$groups, spl[, "groups_both"], scope$groups_both, collapse = "; "))
}
scope$groups_all <- as.integer(spl[, "groups_all"])
scope$groups_none <- as.integer(spl[, "groups_none"])
if (!identical(scope$groups_both + scope$groups_all + scope$groups_none, scope$groups)) {
  stop("a key's groups are not each either both outcomes, all caught or none caught")
}

# the published keys from another producer: those data/thresholds.csv gives a value
thr_keys <- rd(f_thr, col_types = cols(.default = "c")) |> filter(!is.na(value)) |>
  transmute(key = paste(species_code, stage, sep = "_")) |> pull(key) |> unique()
if (!setequal(scope$key, thr_keys)) {
  stop("scope's keys (", paste(sort(scope$key), collapse = ", "), ") are not the keys data/thresholds.csv publishes (",
       paste(sort(thr_keys), collapse = ", "), ")")
}

# ---- westslope cutthroat rearing's catch by slope (#557) ------------------------------------------------------------
# what six groups show and do not, for the outcomes article: the scored visits (the groups with both outcomes) by the
# slope of link's segment, through the tuning's own population; the pick's slope limit beside the others at its size
# floor; link's access limit for the species at the comparison's commit; and #131's check with the visits above natural
# barriers let in. The classes close above, as a rule's limit does (`g<=`)
wct <- summ[summ$species_code == "WCT" & summ$stage == "rear", ]
wct_tune <- utils::read.csv("data/tune/WCT_rear_tune.csv")
wct_pop <- .tune_population(base_run, vs, "WCT", "rear")
wct_d <- wct_pop$d
wct_y <- wct_d[[wct_pop$resp]]
wct_both <- names(which(tapply(wct_y, wct_d$wsg, function(v) any(v == 1L) && any(v == 0L))))
wct_in <- wct_d$wsg %in% wct_both
wct_link <- utils::read.csv(text = git_show(link_repo, cfg_sha, "inst/extdata/configs/default/parameters_fresh.csv"))
wct_link <- wct_link[wct_link$species_code == "WCT", c("access_gradient_max", "observation_threshold")]
if (nrow(wct_link) != 1L || anyNA(wct_link)) stop("link's parameters_fresh.csv has no one access limit for WCT")
wct_pick <- wct_tune[wct_tune$recommended %in% TRUE, ]
wct_def <- wct_tune[wct_tune$is_default %in% TRUE, ]
wct_edges <- c(0.03, 0.0549, 0.0849, 0.15, 0.20, 0.25)
# a class that straddled a limit could not say what lies above it
for (g in c(wct_def$grad_max, wct_pick$grad_max, wct_link$access_gradient_max)) {
  if (!any(abs(wct_edges - g) < 1e-9)) stop("WCT rearing: ", g, " is not the edge of a slope class (wct_edges)")
}
wct_by <- tibble(watershed_group_code = as.character(wct_d$wsg[wct_in]), caught = wct_y[wct_in],
                 class = findInterval(wct_d$segment_gradient[wct_in], wct_edges, left.open = TRUE) + 1L) |>
  summarise(visits = n(), caught = sum(caught), .by = c(watershed_group_code, class)) |>
  mutate(slope_over = c(0, wct_edges)[class], slope_to = c(wct_edges, NA)[class], .after = class) |>
  arrange(watershed_group_code, class)
if (sum(wct_by$visits) != wct_def$n_visits || sum(wct_by$caught) != wct_def$n_detect ||
      length(wct_both) != as.integer(wct$groups_both)) {
  stop("WCT rearing by slope: ", sum(wct_by$visits), " visits, ", sum(wct_by$caught), " caught, ", length(wct_both),
       " groups; the run scored ", wct_def$n_visits, ", ", wct_def$n_detect, " and ", wct$groups_both)
}
# the pick's size floor and near-a-river part at every slope limit the grid holds
same_na <- function(a, b) (is.na(a) & is.na(b)) | (a == b) %in% TRUE
wct_limits <- wct_tune[wct_tune$size_var == wct_pick$size_var & same_na(wct_tune$size_min, wct_pick$size_min) &
                         same_na(wct_tune$exc_q, wct_pick$exc_q) & same_na(wct_tune$exc_d, wct_pick$exc_d),
                       c("rule", "grad_max", "dev_heldout", "ddev_best", "se_diff", "in_region", "recommended", "n_in")]
wct_limits <- wct_limits[order(wct_limits$grad_max), ]
if (anyDuplicated(wct_limits$grad_max)) stop("WCT rearing: a slope limit twice at the pick's size floor")
wct_close <- as.data.frame(table(grad_max = wct_tune$grad_max[wct_tune$in_region %in% TRUE]), responseName = "rules",
                           stringsAsFactors = FALSE)
wct_close$grad_max <- as.numeric(wct_close$grad_max)
# #131's readings, only while they are of this run on this evidence: a promotion leaves NULL, and the article drops the
# paragraph, until data-raw/access_gate_tune.R is rerun
f_gate <- file.path("data/tune/access_gate", c("wct_readings.csv", "wct_rules.csv", "wct_tune_run.csv", "wct_gate.csv"))
gate_run <- rd(f_gate[3], col_types = cols(.default = "c"))
wct_gate <- NULL
wct_missed <- NULL
# the readings are of this run, on this evidence, behind the gate table that is here: one rebuilt since stales them too
if (identical(gate_run$evidence_md5, ev) && identical(gate_run$tune_run_published, wct$tune_run) &&
      identical(gate_run$gate_md5, unname(tools::md5sum(f_gate[4])))) {
  gate_rules <- utils::read.csv(f_gate[2])
  wct_gate <- utils::read.csv(f_gate[1]) |>
    filter(reading %in% c("drop", "gate")) |>
    select(reading, visits_in, detections, groups, groups_both, region_n, region_grad_min, region_grad_max,
           default_in_region) |>
    left_join(gate_rules |> filter(rule == wct_pick$rule) |> select(reading, published_in_region = in_region),
              by = "reading")
  if (!identical(wct_gate$reading, c("drop", "gate")) || anyNA(wct_gate) ||
        wct_gate$visits_in[1] != as.integer(wct$visits_in) || wct_gate$detections[1] != as.integer(wct$detections)) {
    stop("#131's reading of today's visits is not the published WCT rearing population")
  }
  # the scored visits above a natural barrier all the same: the tuning's filter reads barrier_dnstr_wct, which misses a
  # barrier with no watershed codes, and #131 counted those (#491)
  why <- rd(f_gate[4], col_types = cols(site_visit = "c"))
  why <- why$why[match(wct_d$site_visit[wct_in], why$site_visit)]
  if (!all(why %in% c("open", "blocked", "lifted_independent", "lifted_own_only"))) {
    stop("a scored WCT visit has no gate row, or a reason that does not say whether a barrier lies below it")
  }
  wct_missed <- tibble(class = findInterval(wct_d$segment_gradient[wct_in], wct_edges, left.open = TRUE) + 1L,
                       caught = wct_y[wct_in]) |>
    filter(why != "open") |>
    summarise(visits = n(), caught = sum(caught), .by = class) |>
    arrange(class) |>
    as.data.frame()
} else {
  message("data/tune/access_gate is of another run, evidence or gate: the bundle carries no access-gate reading")
}
wct_slope <- list(by_group = as.data.frame(wct_by), limits = wct_limits, close_calls = wct_close,
                  access = wct_link, gate = wct_gate, missed_barrier = wct_missed)

# ---- what the tuning found, per key (#291) -------------------------------------------------------------------
# the rows research/tuning/README.md's table formats, from the same helper, so the outcomes article and the research
# pages read one source; the checks' verdicts are read from the tables they name, whose md5s the bundle pins below
outcomes <- .knw_report_outcomes(".")
tuned_keys <- outcomes$key[outcomes$tuned]
f_outcomes <- c(file.path("data/tune", paste0(outcomes$key, "_summary.csv")),
                file.path("data/tune", paste0(tuned_keys, "_tune.csv")),
                file.path("data/tune", paste0(tuned_keys, "_grades_record.csv")),
                file.path("data/tune", paste0(tuned_keys, "_honest.csv")),
                file.path("data/tune", paste0(tuned_keys, "_smoke.csv")),
                file.path("data/compare", paste0(tuned_keys, "_checks.csv")),
                "data/compare/compare.csv")

# ---- write ------------------------------------------------------------------------------------------------
# git, not a list here, says which sources a clone has: an ignored one is checked only where it is present
sources <- unique(c(f_pipeline, f_settings, ledger, f_tune, f_records, f_compare, f_thr,
                    file.path("data/tune", paste0(setdiff(lim_sg$key, keys), "_tune.csv")),
                    file.path("data/tune", paste0(union(keys, scope$key), "_summary.csv")), f_fwa_tune, f_fwa_summ,
                    f_outcomes, f_gate, file.path(dir_out, "bulk_segments.rds"),
                    f_reconcile, unname(derived), f_sites, f_codes, f_fish))
is_tracked <- vapply(sources, function(f) {
  is.null(attr(suppressWarnings(system2("git", c("ls-files", "--error-unmatch", f), stdout = TRUE, stderr = TRUE)),
               "status"))
}, TRUE)
tracked <- sources[is_tracked]
local <- sources[!is_tracked]
out <- list(
  pipeline = pipeline, settings = settings, resolved = resolved, funnel = funnel, funnel_species = funnel_species,
  steps = steps, picks = picks, gradient_sensitivity = gradient_sensitivity, segment_at_site = segment_at_site,
  site_gradient = site_gradient,
  stability = fitted[, c("species_code", "stage", "seeds_n", "seeds_same_rec", "seeds_rec_in_region",
                         "honest_dev_rec", "honest_dev_default", "boot_rec_share")],
  scope = scope,
  outcomes = outcomes,
  wct_slope = wct_slope,
  examples = list(kept = ex_kept, moved = ex_moved, far = ex_far, wsg = example_wsg, stages = stages),
  svg = svg,
  meta = list(written = format(Sys.Date()),
              commit = git("rev-parse", "--short", "HEAD"),
              ledger = ledger, flow_load = loads, wet_sha = wet_sha, link_config_sha = cfg_sha,
              md5 = tools::md5sum(tracked) |> stats::setNames(tracked),
              md5_local = tools::md5sum(local) |> stats::setNames(local))
)
saveRDS(out, file.path(dir_out, "method.rds"), compress = "xz")
message(sprintf("%s: %.2f MB", file.path(dir_out, "method.rds"), file.size(file.path(dir_out, "method.rds")) / 1e6))
