# data-raw/parameter_sets_spawn_score.R
# ---------------------------------------------------------------------------
# #323 Phase 4: score bcfishpass's chinook spawning sets, link's `default` and the 168 exception-free rules of the
# spawning grid against bcfishpass's known spawning reaches, by the readings and verdict rule
# research/parameter_sets.md sets ("The spawning readings", "The spawning verdict rule").
#
# WHY / DESIGN NOTES:
#   - THE RULE FIRST. The script refuses unless both blocks read as they did at the commit that first held each (a
#     pickaxe on each heading), and unless the files it reads are committed, so the run record's HEAD reproduces it.
#   - ONE BUILD. The segments are `fresh_default_minimal`, run `run_minimal`, refused if the schema was built by
#     another run (knw_build_record()) or the connection is off the database's host (knw_db_latency_check()).
#   - THE RULES ON ONE SEGMENT TABLE. Every rule reads link's segment gradient and width and is gated by link's chinook
#     access (knw_link_segments(): `accessible` re-gated on `access_ch > 0`). A set is bcfishpass's SQL
#     (.set_rule_in(stage = "spawn")) on fwapg's MAD; link's `default` is fresh's compiled predicate
#     (.ks_default_spawn_sql(), held to its pinned md5) evaluated in the database, never the stored flags; a ladder
#     rule is fresh's two branches with the rule's size test and gradient, on wet's MAD with the parent fallback.
#   - THE READINGS. Per branch (stream lines in no waterbody, river polygons) and per reading (all line sources merged,
#     the headline; FISS points; PSF lines and PSF points, reported), each group's known spawning and accessible km,
#     inside the rule and in all; summed shares over a set of groups; a bootstrap over groups (B resamples, seed 323)
#     for every SE.
#
# INPUT:  bcfishpass at `bfp_sha` over HTTPS (the known-habitat file); data/tune/parameter_sets/{ch_sets,
#         ch_set_methods,ch_spawn_presence}.csv; link's configs/default at `link_sha` (LINK_REPO, default ../link);
#         the database holding fresh_default_minimal (PG* or PGSERVICE); research/parameter_sets.md committed.
# OUTPUT: data/tune/parameter_sets/ch_spawn_scores.csv    rule x group set x branch x reading: capture, footprint,
#                                                         score, SEs, verdicts, frontier
#         data/tune/parameter_sets/ch_spawn_by_group.csv  rule x branch x group, inside the rule (rows with anything
#                                                         drawn), and each group's totals under rule `total`
#         data/tune/parameter_sets/ch_spawn_nested.csv    each looser-over-stricter pair: the added km's density
#         data/tune/parameter_sets/ch_spawn_run.csv       the run's record
#         scripts/logs/habitat/<yyyymmdd>_parameter_sets_spawn_score.txt
# RUN:    PGSERVICE=<entry> Rscript data-raw/parameter_sets_spawn_score.R   (repo root)
# ---------------------------------------------------------------------------
pkgload::load_all(quiet = TRUE)
options(warn = 1)
if (!nzchar(Sys.getenv("PGCONNECT_TIMEOUT"))) Sys.setenv(PGCONNECT_TIMEOUT = "30")

bfp_sha <- "7bafb952c2602efc51bf86b5176ee063e3f14054"
schema <- "fresh_default_minimal"
run_minimal <- "20261102_203300-60ab009d"
link_sha <- "193cb8aa401376d4278b6c5ee5b24cb57deab8e3"
link_repo <- Sys.getenv("LINK_REPO", "../link")
rule_file <- "research/parameter_sets.md"
out_dir <- "data/tune/parameter_sets"
n_boot <- 2000L
seed_boot <- 323L
floor_common <- 84L
floor_own <- 20L
edge_stream <- c(1000L, 1100L, 2000L, 2300L)
sets_common <- c("example_cwf", "example_fptwg", "example_newgraph")
sets_own <- "example_psf_fraser"
stamp <- function() format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC")
log_path <- file.path("scripts/logs/habitat", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"),
                                                     "_parameter_sets_spawn_score.txt"))
# the log is held in memory and written only when the run finishes, so a refused or failed rerun never empties the
# day's tracked log; a run that stops writes what it had under a `_refused` name instead, which nothing reads
log_lines <- character()
options(error = function() {
  writeLines(log_lines, sub("[.]txt$", "_refused.txt", log_path))
  if (!interactive()) quit(save = "no", status = 1)
})
say <- function(...) {
  l <- sprintf(...)
  cat(l, "\n", sep = "")
  log_lines <<- c(log_lines, l)
}
git <- function(...) {
  out <- suppressWarnings(system2("git", c(...), stdout = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(c(...), collapse = " "), " failed", call. = FALSE)
  out
}

# ---- refusals: a dirty tree, a rule not as first committed ----
dirty <- git("status", "--porcelain", "--", "R", "DESCRIPTION", "NAMESPACE", rule_file,
             "data-raw/parameter_sets_spawn_score.R",
             file.path(out_dir, c("ch_sets.csv", "ch_set_methods.csv", "ch_spawn_presence.csv")))
if (length(dirty)) {
  stop("commit first, so the run record's HEAD reproduces the run: ", paste(dirty, collapse = "; "), call. = FALSE)
}
block <- function(lines, heading) {
  v <- grep(paste0("^", heading, "$"), lines)
  if (length(v) != 1L) return(NULL)
  nxt <- which(seq_along(lines) > v & grepl("^#{2,3} ", lines))[1]
  b <- lines[v:(if (is.na(nxt)) length(lines) else nxt - 1L)]
  b[seq_len(max(which(nzchar(trimws(b)))))]
}
rule_commit <- character()
for (h in c("### The spawning readings", "### The spawning verdict rule")) {
  hist <- git("log", "--format=%H", shQuote(paste0("-S", h)), "--", rule_file)
  if (!length(hist)) stop(rule_file, " holds no committed ", h, call. = FALSE)
  first <- hist[length(hist)]
  if (!identical(block(git("show", paste0(first, ":", rule_file)), h), block(readLines(rule_file), h))) {
    stop(h, " in ", rule_file, " is not as first committed at ", first, call. = FALSE)
  }
  rule_commit[h] <- first
}
head_sha <- git("rev-parse", "HEAD")
say("spawning readings and verdict rule first committed at %s, unchanged since; HEAD %s; started %s",
    paste(unique(rule_commit), collapse = ";"), head_sha, stamp())

# ---- the database ----
conn <- DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
lat <- knw_db_latency_check(conn, remote = Sys.getenv("REMOTE") %in% c("1", "TRUE", "true"))
say("%s", lat$line)
rec <- knw_build_record(conn, schema, run_uid = run_minimal)
say("%s", rec$line)
if (is.na(DBI::dbGetQuery(conn, "SELECT to_regclass('whse_basemapping.fwa_stream_networks_discharge')::text AS t")$t)) {
  stop("the database holds no whse_basemapping.fwa_stream_networks_discharge (fwapg's MAD, the sets' source)",
       call. = FALSE)
}

# ---- link's default predicate, compiled from link's configs/default at the build's commit ----
cfg_root <- tempfile("linkcfg")
fs::dir_create(cfg_root)
tar <- file.path(cfg_root, "cfg.tar")
st <- system2("git", c("-C", link_repo, "archive", "-o", tar, link_sha, "inst/extdata/configs/default"))
if (!identical(st, 0L)) stop("could not read link's configs/default at ", link_sha, call. = FALSE)
utils::untar(tar, exdir = cfg_root)
cfg <- file.path(cfg_root, "inst/extdata/configs/default")
pred <- .ks_default_spawn_sql(cfg)
if (!identical(pred$md5, .ks_default_spawn_md5)) {
  stop("link's default spawning predicate compiles to md5 ", pred$md5, " under fresh ", pred$fresh, ", not the pinned ",
       .ks_default_spawn_md5, call. = FALSE)
}
link_method <- utils::read.csv(file.path(cfg, "parameters_habitat_method.csv"), stringsAsFactors = FALSE)
link_thr <- utils::read.csv(file.path(cfg, "parameters_habitat_thresholds.csv"), stringsAsFactors = FALSE)
link_thr <- link_thr[link_thr$species_code == "CH", , drop = FALSE]
say("link %s; default predicate (cw) md5 %s under fresh %s", link_sha, pred$md5, pred$fresh)

# ---- the groups ----
sets <- utils::read.csv(file.path(out_dir, "ch_sets.csv"), stringsAsFactors = FALSE)
meth <- utils::read.csv(file.path(out_dir, "ch_set_methods.csv"), stringsAsFactors = FALSE)
pres <- utils::read.csv(file.path(out_dir, "ch_spawn_presence.csv"), stringsAsFactors = FALSE)
wsg_spawn <- sort(pres$watershed_group_code[pres$known_spawning_rows > 0])
pres_bcfp <- pres$watershed_group_code[pres$bcfishpass_ch]
pres_link <- pres$watershed_group_code[pres$link_ch]
meth_of <- function(s) {
  m <- meth[meth$set == s, , drop = FALSE]
  stats::setNames(m$model, m$watershed_group_code)
}
draws <- function(s) wsg_spawn[wsg_spawn %in% names(meth_of(s)) & wsg_spawn %in% pres_bcfp]
n_draws <- vapply(c(sets_common, sets_own, "example_testing"), function(s) length(draws(s)), integer(1))
split_ok <- all(n_draws[sets_common] >= floor_common) && n_draws[sets_own] < floor_common &&
  n_draws[sets_own] >= floor_own && n_draws["example_testing"] < floor_own
if (!split_ok) {
  stop("the sets' coverage of the spawning groups no longer splits as the verdict rule names them: ",
       paste(sprintf("%s %d", names(n_draws), n_draws), collapse = ", "), call. = FALSE)
}
if (!identical(sort(sets$set[sets$spawn_scored & sets$set != "link_default"]), sort(c(sets_common, sets_own)))) {
  stop("ch_sets.csv's spawn_scored does not name the sets this script scores", call. = FALSE)
}
g_common <- Reduce(intersect, lapply(sets_common, draws))
g_common <- sort(g_common[g_common %in% pres_link])
g_own <- sort(draws(sets_own)[draws(sets_own) %in% pres_link])
# link's compiled predicate is its cw one, so link's method file must read cw in every spawning group link models
lm_spawn <- link_method$model[match(intersect(wsg_spawn, pres_link), link_method$watershed_group_code)]
if (!all(lm_spawn %in% "cw")) {
  stop("link's method file reads MAD or nothing in a spawning group link models", call. = FALSE)
}
say("groups: %d holding known spawning; common %d; %s's own %d", length(wsg_spawn), length(g_common), sets_own,
    length(g_own))
wsg_read <- sort(unique(c(g_common, g_own, wsg_spawn)))

# ---- the segments ----
t0 <- Sys.time()
seg <- knw_link_segments(conn, schema, "CH", wsg_read, gradient = "segment")
sql_x <- sprintf("
  SELECT s.id_segment, s.watershed_group_code, wb.waterbody_type, d.mad_m3s AS mad_fwapg,
         (s.waterbody_key IN (SELECT waterbody_key FROM whse_basemapping.fwa_rivers_poly)) AS in_rivers,
         coalesce((%s), FALSE) AS in_default_raw
  FROM %s.streams s
  LEFT JOIN whse_basemapping.fwa_waterbodies wb ON wb.waterbody_key = s.waterbody_key
  LEFT JOIN whse_basemapping.fwa_stream_networks_discharge d ON d.linear_feature_id = s.linear_feature_id
  WHERE s.watershed_group_code = ANY($1::text[])", pred$cw, schema)
x <- DBI::dbGetQuery(conn, sql_x, params = list(paste0("{", paste(wsg_read, collapse = ","), "}")))
x$id_segment <- as.numeric(x$id_segment)
k_seg <- paste(seg$watershed_group_code, seg$id_segment)
i <- match(k_seg, paste(x$watershed_group_code, x$id_segment))
if (anyNA(i) || nrow(x) != nrow(seg)) stop("the segment reads do not join one to one", call. = FALSE)
seg$waterbody_type <- x$waterbody_type[i]
seg$mad_fwapg <- as.numeric(x$mad_fwapg[i])
seg$in_rivers <- x$in_rivers[i] %in% TRUE
seg$branch <- .ks_branch(seg$edge_type, seg$waterbody_type)
seg$river <- seg$waterbody_type %in% "R"
seg$nowb <- is.na(seg$waterbody_type)
acc <- seg$accessible %in% TRUE
seg$in_default <- x$in_default_raw[i] %in% TRUE & acc
discharge_load <- rec$discharge_load
DBI::dbDisconnect(conn)
say("segments: %d in %d groups (%.1f min); accessible %d", nrow(seg), length(wsg_read),
    as.numeric(difftime(Sys.time(), t0, units = "mins")), sum(acc))

# ---- the known reaches, re-read at the pin, on the segments ----
f_uhc <- tempfile(fileext = ".csv")
r <- curl::curl_fetch_disk(paste0("https://raw.githubusercontent.com/smnorris/bcfishpass/", bfp_sha,
                                  "/data/user_habitat_classification.csv"), f_uhc)
if (r$status_code != 200L) stop("HTTP ", r$status_code, " for the known-habitat file", call. = FALSE)
uhc <- .ks_uhc_read(f_uhc)
line_km <- function(rr) {
  if (!nrow(rr)) return(numeric(nrow(seg)))
  .ks_overlap(seg, .ks_union(rr$blue_line_key, rr$downstream_route_measure, rr$upstream_route_measure)) / 1000
}
point_n <- function(rr) {
  out <- numeric(nrow(seg))
  if (!nrow(rr)) return(out)
  j <- .ks_point_seg(seg, rr$blue_line_key, (rr$downstream_route_measure + rr$upstream_route_measure) / 2)
  tb <- table(j[!is.na(j)])
  out[as.integer(names(tb))] <- as.numeric(tb)
  out
}
sp <- uhc[uhc$value == "spawning", , drop = FALSE]
known <- list(
  lines_all = line_km(sp[sp$kind == "line", , drop = FALSE]),
  points_fiss = point_n(sp[sp$kind == "point" & sp$source_class == "fiss", , drop = FALSE]),
  lines_psf = line_km(sp[sp$kind == "line" & sp$source_class == "psf", , drop = FALSE]),
  points_psf = point_n(sp[sp$kind == "point" & sp$source_class == "psf", , drop = FALSE])
)
not_spawning <- line_km(uhc[uhc$value == "not_spawning" & uhc$kind == "line", , drop = FALSE])
seg_km <- seg$length_metre / 1000

# ---- the rules ----
rules <- list()
thr_of <- function(s) sets[sets$set == s, , drop = FALSE]
for (s in c(sets_common, sets_own)) {
  rules[[s]] <- .set_rule_in(seg, thr_of(s), meth_of(s), stage = "spawn", present = pres_bcfp,
                             edge_stream = edge_stream) & acc
}
rules[["link_default"]] <- seg$in_default
grid <- knw_tune_grid(link_thr, "spawn")
grid <- grid[is.na(grid$exc_q), , drop = FALSE]
if (nrow(grid) != 168L) {
  stop("the spawning grid without exceptions holds ", nrow(grid), " rules, not 168", call. = FALSE)
}
g_ok <- function(gmax) !is.na(seg$gradient) & seg$gradient >= 0 & seg$gradient <= gmax
w <- seg$channel_width
stream_fresh <- seg$edge_type %in% edge_stream & is.na(seg$waterbody_key)
for (k in seq_len(nrow(grid))) {
  gr <- grid[k, ]
  size <- if (gr$size_var == "width") !is.na(w) & w >= gr$size_min & w <= 9999 else
    !is.na(seg$mad_pick) & seg$mad_pick >= gr$size_min
  river <- seg$in_rivers & g_ok(gr$grad_max) & !is.na(w) & w >= 0 & w <= 9999
  rules[[paste0("ladder:", gr$rule)]] <- ((stream_fresh & g_ok(gr$grad_max) & size) | river) & acc
}
def_rule <- paste0("ladder:", grid$rule[grid$is_default])
if (!identical(rules[[def_rule]], rules[["link_default"]])) {
  stop("the ladder's default rule (", def_rule, ") and link's compiled default draw different segments: ",
       sum(rules[[def_rule]] != rules[["link_default"]]), call. = FALSE)
}
say("rules: %d sets, link's default, %d ladder rules; the ladder's %s draws link's default exactly",
    length(c(sets_common, sets_own)), nrow(grid), def_rule)

# ---- the rendering check: example_newgraph against link's default ----
a <- rules[["example_newgraph"]]
b <- rules[["link_default"]]
dis <- which(a != b)
reason <- rep(NA_character_, length(dis))
m_ng <- meth_of("example_newgraph")
grp_out <- !(seg$watershed_group_code %in% names(m_ng) & seg$watershed_group_code %in% pres_bcfp)
# each reason explains a disagreement only in the direction it works: bcfishpass leaves out a group link models
# (both are gated by link's access, so the reverse cannot draw), and a width of exactly 4 m, where fresh's inclusive
# test draws and bcfishpass's strict one does not; bcfishpass draws a negative gradient, which fresh floors at 0, and
# a segment on a waterbody key with no Atlas waterbody row, which fresh's `waterbody_key IS NULL` refuses
ng_only <- a[dis] & !b[dis]
def_only <- b[dis] & !a[dis]
reason[is.na(reason) & def_only & grp_out[dis]] <- "group_presence_or_method"
reason[is.na(reason) & def_only & !is.na(w[dis]) & w[dis] == 4] <- "width_exactly_4"
reason[is.na(reason) & ng_only & !is.na(seg$gradient[dis]) & seg$gradient[dis] < 0] <- "negative_gradient"
reason[is.na(reason) & ng_only & !is.na(seg$waterbody_key[dis]) & is.na(seg$waterbody_type[dis])] <-
  "no_atlas_waterbody_row"
if (anyNA(reason)) {
  u <- dis[is.na(reason)]
  print(utils::head(as.data.frame(seg[u, c("watershed_group_code", "id_segment", "edge_type", "waterbody_key",
                                           "waterbody_type", "gradient", "channel_width")]), 20))
  stop(length(u), " segments where example_newgraph and link's default disagree for no listed reason", call. = FALSE)
}
reasons <- table(factor(reason, c("group_presence_or_method", "width_exactly_4", "negative_gradient",
                                  "no_atlas_waterbody_row")))
say("rendering check: example_newgraph and link's default disagree on %d segments, all for listed reasons (%s)",
    length(dis), paste(sprintf("%s %d", names(reasons), reasons), collapse = ", "))

# ---- per group sums ----
branches <- c("stream", "river_polygon")
readings <- names(known)
rule_names <- names(rules)
gsum <- function(v, keep) as.numeric(tapply(v[keep], factor(seg$watershed_group_code[keep], wsg_read), sum))
by_group <- list()
tot <- list()
for (br in branches) {
  inb <- seg$branch == br & acc
  tot[[br]] <- cbind(km = gsum(seg_km, inb), sapply(readings, function(rd) gsum(known[[rd]], inb)),
                     not_spawning = gsum(not_spawning, inb))
  tot[[br]][is.na(tot[[br]])] <- 0
  rownames(tot[[br]]) <- wsg_read
  by_group[[br]] <- lapply(rules, function(ru) {
    keep <- inb & ru
    m <- cbind(km = gsum(seg_km, keep), sapply(readings, function(rd) gsum(known[[rd]], keep)),
               not_spawning = gsum(not_spawning, keep))
    m[is.na(m)] <- 0
    rownames(m) <- wsg_read
    m
  })
}

# ---- scores over a group set, with the bootstrap ----
set.seed(seed_boot)
boot_w <- function(n) t(vapply(seq_len(n_boot), function(b) tabulate(sample.int(n, n, replace = TRUE), n), numeric(n)))
score_rows <- list()
nested_rows <- list()
score_set <- function(gs_name, gs, rule_set) {
  w_boot <- boot_w(length(gs))
  for (br in branches) {
    tt <- tot[[br]][gs, , drop = FALSE]
    for (rd in readings) {
      cap_b <- foot_b <- matrix(NA_real_, n_boot, length(rule_set), dimnames = list(NULL, rule_set))
      kt_b <- as.numeric(w_boot %*% tt[, rd])
      ft_b <- as.numeric(w_boot %*% tt[, "km"])
      rows <- lapply(rule_set, function(rn) {
        m_in <- by_group[[br]][[rn]][gs, , drop = FALSE]
        cap_b[, rn] <<- as.numeric(w_boot %*% m_in[, rd]) / kt_b
        foot_b[, rn] <<- as.numeric(w_boot %*% m_in[, "km"]) / ft_b
        cap <- sum(m_in[, rd]) / sum(tt[, rd])
        foot <- sum(m_in[, "km"]) / sum(tt[, "km"])
        data.frame(rule = rn, group_set = gs_name, groups = length(gs), branch = br, reading = rd,
                   known_in = sum(m_in[, rd]), known_total = sum(tt[, rd]), km_in = sum(m_in[, "km"]),
                   km_total = sum(tt[, "km"]), capture = cap, footprint = foot, score = cap - foot,
                   ratio = cap / foot, not_spawning_km_in = sum(m_in[, "not_spawning"]),
                   not_spawning_km_total = sum(tt[, "not_spawning"]), stringsAsFactors = FALSE)
      })
      out <- do.call(rbind, rows)
      sc_b <- cap_b - foot_b
      out$se_score <- apply(sc_b, 2, stats::sd, na.rm = TRUE)
      out$se_ratio <- apply(cap_b / foot_b, 2, stats::sd, na.rm = TRUE)
      out$boot_na <- colSums(is.na(sc_b))
      d_b <- sc_b - sc_b[, "link_default"]
      out$diff_default <- out$score - out$score[out$rule == "link_default"]
      out$se_diff_default <- apply(d_b, 2, stats::sd, na.rm = TRUE)
      out$vs_random <- "no better than random"
      out$vs_random[out$score > out$se_score] <- "better than random"
      out$vs_random[out$score < -out$se_score] <- "worse than random"
      out$vs_default <- "level with"
      out$vs_default[out$diff_default > out$se_diff_default] <- "better"
      out$vs_default[out$diff_default < -out$se_diff_default] <- "worse"
      out$vs_default[out$rule == "link_default"] <- ""
      # the PSF lines and points are reported, not scored (the verdict rule): their rows carry no verdict
      scored <- rd %in% c("lines_all", "points_fiss")
      if (!scored) out$vs_random <- out$vs_default <- ""
      # the ladder's frontier, as the verdict rule defines it: the rules no other ladder rule matches or beats on both
      # capture and footprint, so two rules that tie exclude each other
      lad <- grepl("^ladder:", out$rule)
      cl <- out$capture[lad]
      fl <- out$footprint[lad]
      dom <- vapply(seq_along(cl), function(j) any(cl[-j] >= cl[j] & fl[-j] <= fl[j]), logical(1))
      out$frontier <- NA
      out$frontier[lad] <- !dom
      if (!scored) out$frontier <- NA
      score_rows[[paste(gs_name, br, rd)]] <<- out
      # nested pairs among the sets and default: A draws every segment B draws in these groups and this branch
      named <- rule_set[!grepl("^ladder:", rule_set)]
      inb <- seg$branch == br & acc & seg$watershed_group_code %in% gs
      for (A in named) for (B in named) {
        if (A == B) next
        if (!all(rules[[A]][inb] >= rules[[B]][inb])) next
        m_a <- by_group[[br]][[A]][gs, , drop = FALSE]
        m_b <- by_group[[br]][[B]][gs, , drop = FALSE]
        dk <- m_a[, rd] - m_b[, rd]
        dkm <- m_a[, "km"] - m_b[, "km"]
        if (sum(dkm) <= 0) next
        dens <- (sum(dk) / sum(dkm)) / (sum(tt[, rd]) / sum(tt[, "km"]))
        dens_b <- (as.numeric(w_boot %*% dk) / as.numeric(w_boot %*% dkm)) / (kt_b / ft_b)
        se <- stats::sd(dens_b, na.rm = TRUE)
        added <- "neither"
        if (dens - 1 > se) added <- "more known spawning than random km"
        if (1 - dens > se) added <- "less known spawning than random km"
        if (!scored) added <- ""
        row <- data.frame(group_set = gs_name, branch = br, reading = rd, looser = A, stricter = B,
                          km_added = sum(dkm), known_added = sum(dk), density_ratio = dens, se = se,
                          reading_of_added = added, stringsAsFactors = FALSE)
        nested_rows[[paste(gs_name, br, rd, A, B)]] <<- row
      }
    }
  }
}
ladder <- grep("^ladder:", rule_names, value = TRUE)
score_set("common", g_common, c(sets_common, "link_default", ladder))
score_set(paste0(sets_own, "_own"), g_own, c(sets_own, "link_default", ladder))
scores <- do.call(rbind, score_rows)
rownames(scores) <- NULL
nested <- if (length(nested_rows)) do.call(rbind, nested_rows) else data.frame()
rownames(nested) <- NULL

# ---- the per-group table: rows with anything inside the rule, and the totals ----
bg <- list()
for (br in branches) {
  bg[[paste(br, "total")]] <- data.frame(rule = "total", branch = br, watershed_group_code = wsg_read,
                                         tot[[br]], row.names = NULL, check.names = FALSE)
  for (rn in rule_names) {
    m_in <- by_group[[br]][[rn]]
    keep <- rowSums(m_in) > 0
    if (any(keep)) {
      bg[[paste(br, rn)]] <- data.frame(rule = rn, branch = br, watershed_group_code = wsg_read[keep],
                                        m_in[keep, , drop = FALSE], row.names = NULL, check.names = FALSE)
    }
  }
}
by_group_df <- do.call(rbind, bg)
rownames(by_group_df) <- NULL
by_group_df$in_common <- by_group_df$watershed_group_code %in% g_common
by_group_df$in_psf_own <- by_group_df$watershed_group_code %in% g_own
num <- vapply(by_group_df, is.numeric, logical(1))
by_group_df[num] <- lapply(by_group_df[num], round, 4)
nr <- vapply(scores, is.double, logical(1))
scores[nr] <- lapply(scores[nr], signif, 8)
if (nrow(nested)) {
  nn <- vapply(nested, is.double, logical(1))
  nested[nn] <- lapply(nested[nn], signif, 8)
}

# ---- the run record ----
kb <- function(br, rd, keep = acc) sum(known[[rd]][seg$branch == br & keep])
run <- data.frame(
  species_code = "CH", stage = "spawn", bcfishpass_sha = bfp_sha, link_sha = link_sha, link_run = run_minimal,
  schema = schema, fresh_version = pred$fresh, default_predicate_md5 = pred$md5, knowledge_head = head_sha,
  verdict_rule_commit = paste(unique(rule_commit), collapse = ";"), discharge_load = discharge_load,
  db_round_trip_ms = lat$ms, remote_override = isTRUE(lat$over && lat$remote),
  groups_spawning = length(wsg_spawn), groups_common = length(g_common), groups_psf_own = length(g_own),
  groups_common_list = paste(g_common, collapse = ";"), groups_psf_own_list = paste(g_own, collapse = ";"),
  groups_bcfishpass_absent = paste(setdiff(wsg_spawn, pres_bcfp), collapse = ";"),
  groups_link_absent = paste(setdiff(wsg_spawn, pres_link), collapse = ";"),
  presence_disagree = paste(pres$watershed_group_code[pres$bcfishpass_ch != pres$link_ch], collapse = ";"),
  ladder_rules = nrow(grid), n_boot = n_boot, seed_boot = seed_boot, segments = nrow(seg),
  segments_accessible = sum(acc),
  stream_km_accessible = sum(seg_km[seg$branch == "stream" & acc]),
  river_polygon_km_accessible = sum(seg_km[seg$branch == "river_polygon" & acc]),
  stream_segment_median_m = stats::median(seg$length_metre[seg$branch == "stream" & acc]),
  known_lines_stream_accessible_km = kb("stream", "lines_all"),
  known_lines_river_polygon_accessible_km = kb("river_polygon", "lines_all"),
  known_lines_other_or_inaccessible_km = sum(known$lines_all) - kb("stream", "lines_all") -
    kb("river_polygon", "lines_all"),
  known_fiss_stream_accessible = kb("stream", "points_fiss"),
  known_fiss_river_polygon_accessible = kb("river_polygon", "points_fiss"),
  known_fiss_other_or_inaccessible = sum(known$points_fiss) - kb("stream", "points_fiss") -
    kb("river_polygon", "points_fiss"),
  segments_no_fwapg_mad = sum(is.na(seg$mad_fwapg)), segments_negative_gradient = sum(seg$gradient < 0, na.rm = TRUE),
  segments_width_exactly_4 = sum(w == 4, na.rm = TRUE),
  render_disagree = length(dis), render_group = as.integer(reasons[["group_presence_or_method"]]),
  render_width_4 = as.integer(reasons[["width_exactly_4"]]),
  render_negative_gradient = as.integer(reasons[["negative_gradient"]]),
  render_no_waterbody_row = as.integer(reasons[["no_atlas_waterbody_row"]]),
  finished = stamp(), stringsAsFactors = FALSE
)

utils::write.csv(scores, file.path(out_dir, "ch_spawn_scores.csv"), row.names = FALSE, na = "")
utils::write.csv(by_group_df, file.path(out_dir, "ch_spawn_by_group.csv"), row.names = FALSE, na = "")
utils::write.csv(nested, file.path(out_dir, "ch_spawn_nested.csv"), row.names = FALSE, na = "")
utils::write.csv(run, file.path(out_dir, "ch_spawn_run.csv"), row.names = FALSE, na = "")

# ---- the log: the named rules on each group set, branch and the two scored readings ----
for (gs in unique(scores$group_set)) for (br in branches) for (rd in c("lines_all", "points_fiss")) {
  s <- scores[scores$group_set == gs & scores$branch == br & scores$reading == rd & !grepl("^ladder:", scores$rule), ]
  say("\n%s, %s, %s (%d groups)", gs, br, rd, s$groups[1])
  for (j in seq_len(nrow(s))) {
    say("  %-20s capture %.3f footprint %.3f score %+.3f (SE %.3f, %s) vs default %+.3f (SE %.3f) %s", s$rule[j],
        s$capture[j], s$footprint[j], s$score[j], s$se_score[j], s$vs_random[j], s$diff_default[j],
        s$se_diff_default[j], s$vs_default[j])
  }
  f <- scores[scores$group_set == gs & scores$branch == br & scores$reading == rd & scores$frontier %in% TRUE, ]
  if (nrow(f)) {
    say("  ladder frontier: %d rules; scores %+.3f to %+.3f", nrow(f), min(f$score), max(f$score))
  } else {
    say("  ladder frontier: no rule (every rule ties or is matched by another)")
  }
}
say("\nwrote ch_spawn_scores.csv (%d rows), ch_spawn_by_group.csv (%d), ch_spawn_nested.csv (%d), ch_spawn_run.csv; %s",
    nrow(scores), nrow(by_group_df), nrow(nested), stamp())
writeLines(log_lines, log_path)
