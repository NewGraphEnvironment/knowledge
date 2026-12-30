# data-raw/large_river_use.R
# ---------------------------------------------------------------------------
# Whether chinook, coho, steelhead, westslope cutthroat and bull trout were caught on large rivers: FDIS electrofishing
# visits by river size, above the upper flow limit link's `default` sets for the species' rearing against below it (100,
# 40, 60 and 40 m3/s mean annual discharge; bull trout has none), and the size of the fish. Issues #549 (the first three)
# and #564 (cutthroat and bull trout), members of #301. Each spec was committed before any ratio was fitted, and after first counts
# had been seen: it fixes how they are read (planning archives of both, findings.md, "Analysis specification"). The model is
# scripts/0291's.
#
# POPULATION: the tuning's own for each species' rearing (.tune_base(), .tune_population()) with its river-polygon filter
#   lifted: edge types 1000, 1100, 2000, 2300, 1250 and 1350, not in a lake or wetland, 10 to 10,000 m2 fished, in the
#   species' range, not blocked, no natural barrier to it downstream. Edge type 1450 stays out: a connector inside a river
#   polygon carries its tributary's flow. Regulated visits are counted apart and never modelled: the flow is natural flow.
# CAUGHT is the tuning's own response. For bull trout it counts every char code but SLV in the groups where link pools
#   Dolly Varden into bull trout, so the log says how many catches recorded no bull trout, by class. Lengths are of BT alone. The records script reads each code apart.
# CLASSES of `mad_pick`, upper-inclusive as link's limit is: up to 1, 1-10, 10-30, 30 to the limit, the limit to twice it,
#   above twice it. Coho's 30-40 joins 10-30 where it falls under the floor. Bull trout has no limit: 30-100, 100-200 and
#   above 200, and nothing is split.
# MODEL: binomial, complementary log-log, caught ~ class + log(area) + data_set + era + watershed group. The group effects
#   are partialled out of each Newton step (fit_fe()), which gives glm()'s estimates without its 100-column matrix. A fit
#   ends only where a further step would gain nothing, the maximum of a concave likelihood; one that cannot get there stops
#   the script, and so does a fit on the full data that differs from glm()'s.
#   Groups where the species was caught always or never are left out of a fit. A class with no catch, or a catch on every
#   visit, is fitted apart and carries no ratio; in a resample it counts at its limit (0 or Inf), and so does a class
#   that separated inside the groups informing it (flat()).
# CONTRASTS: `class` = each class against 10-30 m3/s, all groups; `limit` = above the limit against at or below it, in the
#   groups with visits on both sides, and again with LISR and with KITL left out. Each on every visit and on river-polygon
#   visits alone. Steelhead, cutthroat and bull trout have counts only (`modelled`): steelhead has no catch above its limit,
#   and nearly every catch of the other two on a large unregulated river is on one river, which no interval would say.
# RIVERS: for cutthroat and bull trout, each river above 10 m3/s in the review map's groups by name, and where on it the
#   visits above 30 are (log only): the map's own rivers answer for themselves. A rate needs a fished area and a catch does not, so
#   every other visit the export places on those rivers (build/sites.rds, before the evidence build drops any) is listed with the
#   reason it is not counted, by the codes its crew recorded. Visits on a river with no evidence visit have no flow to read: the
#   log counts and names them (two are on the Nanika, which carries about 30 m3/s).
# INTERVALS: 200 bootstrap resamples of streams (blue_line_key), seed 549.
# POWER: `ok` where the rows fitted hold, in the class, >= 30 visits, >= 10 catches, 5 streams and 3 groups.
#
# INPUT:  EVIDENCE_DIR (default data/fdis/derived): visits_link.csv, visits_species.csv, walks.csv (scripts/0310), held to
#         the md5s data/thresholds.csv names; ../build/{fish,sites}.rds beside it, held to the run ledger's md5s; and
#         fdis_catch_age.csv (scripts/0240, ONLY=passes), whose md5 is logged, since no record pins it, with
#         the catches that have no row in it. data/fdis_age_codes.csv reads its codes. No database.
# OUTPUT: data/large_river_use.csv   counts and ratios per species, regulation, setting, contrast and class
#         scripts/logs/habitat/<yyyymmdd>_large_river_use.txt   funnel, md5s, commit, groups, fish sizes, steelhead
# RUN:    EVIDENCE_DIR=<dir> Rscript data-raw/large_river_use.R   (repo root, this script committed; DRAFT=<dir> runs it
#         uncommitted and writes both files there instead)
# ---------------------------------------------------------------------------
suppressMessages({ library(dplyr); library(readr) })
pkgload::load_all(quiet = TRUE)

draft <- nzchar(Sys.getenv("DRAFT"))
dir_ev <- Sys.getenv("EVIDENCE_DIR", "data/fdis/derived")
f_ev <- file.path(dir_ev, c("visits_link.csv", "visits_species.csv", "walks.csv"))
f_fish <- file.path(dirname(dir_ev), "build", "fish.rds")
f_sites <- file.path(dirname(dir_ev), "build", "sites.rds")
f_age <- file.path(dir_ev, "fdis_catch_age.csv")
dir_out <- if (draft) Sys.getenv("DRAFT") else "."
if (draft) dir.create(file.path(dir_out, "data"), recursive = TRUE, showWarnings = FALSE)
path_out <- file.path(dir_out, "data/large_river_use.csv")
path_log <- .knw_free_path(file.path(if (draft) dir_out else "scripts/logs/habitat",
                                     paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_large_river_use.txt")))
# link's rear_mad_max: the first three are data/literature_evidence.csv rows 119, 333 and 341, and no row there gives an upper
# flow for cutthroat. The order is the order of the random draws: add a species at the end, or the fitted rows move
limits <- c(CH = 100, CO = 40, ST = 60, WCT = 40, BT = NA)
large <- replace(limits, "BT", 100)   # what the log calls a large river: the limit, or for bull trout a class edge
large_is <- ifelse(is.na(limits), "a class edge, since link sets no limit", "link's limit")
modelled <- c("CH", "CO")             # the species given ratios; the rest have counts only
merge_30 <- "CO"                      # whose class from 30 to the limit may join 10-30
by_river <- c("WCT", "BT")            # whose rivers in the map's groups are listed by name
map_groups <- c("BULK", "ELKR", "MORR", "PINE", "SETN")   # the review map's (#301)
edge_river <- c(1250L, 1350L)
leave_out <- c("LISR", "KITL")
n_boot <- 200L
seed <- 549L
floor_ok <- c(visits = 30L, detect = 10L, streams = 5L, groups = 3L)

options(width = 260L)   # one line per row in the log
log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }
block <- function(title, x) {
  log_lines <<- c(log_lines, "", paste("##", title), capture.output(print(as.data.frame(x), row.names = FALSE)))
}

# ---- inputs, held to the published build ----------------------------------------------------------------------
pub <- unique(na.omit(read_csv("data/thresholds.csv", show_col_types = FALSE, col_types = cols(.default = "c"))$evidence_md5))
md5_here <- paste(unname(tools::md5sum(f_ev)), collapse = ";")
if (length(pub) != 1L || !identical(md5_here, pub)) {
  stop("the evidence in EVIDENCE_DIR (", md5_here, ") is not the build data/thresholds.csv names (",
       paste(pub, collapse = ", "), "): restore it with PULL=TRUE scripts/0336-archive.R", call. = FALSE)
}
ledger <- read_csv(knw_run_ledger("data/tune"), show_col_types = FALSE, col_types = cols(.default = "c"))
md5_sites <- unname(tools::md5sum(f_sites))
if (!identical(md5_sites, ledger$note[ledger$step == "md5_sites"])) {
  stop("sites.rds (", md5_sites, ") is not the run ledger's md5_sites; restore the published build", call. = FALSE)
}
md5_fish_pub <- ledger$note[ledger$step == "md5_fish"]
md5_fish <- unname(tools::md5sum(f_fish))
if (length(md5_fish_pub) != 1L || !identical(md5_fish, md5_fish_pub)) {
  stop("fish.rds (", md5_fish, ") is not the run ledger's md5_fish (", paste(md5_fish_pub, collapse = ", "), ")",
       call. = FALSE)
}
git_out <- function(args) {
  out <- suppressWarnings(system2("git", args, stdout = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(args, collapse = " "), " failed", call. = FALSE)
  out
}
deps <- c("data-raw/large_river_use.R", "R", "data/thresholds.csv")
dirty <- git_out(c("status", "--porcelain", "--", deps))
if (length(dirty) && !draft) stop("uncommitted changes: ", paste(trimws(dirty), collapse = ", "), call. = FALSE)
head_sha <- paste0(substr(git_out(c("rev-parse", "HEAD")), 1, 8), if (length(dirty)) " with uncommitted changes")

vl <- read_csv(f_ev[1], show_col_types = FALSE, guess_max = 1e5, col_types = cols(site_visit = "c"),
               col_select = c(site_visit, species_caught, year, area_m2, data_set, gnis_name, blue_line_key, downstream_route_measure, distance_to_stream, edge_type, watershed_group_code,
                              mad_pick, regulated, wb_river, wb_wetland, wb_lake, snap_confirmed, flag_ws50_mismatch,
                              all_of(paste0("barrier_dnstr_", tolower(names(limits))))))
vs <- read_csv(f_ev[2], show_col_types = FALSE, col_types = cols(site_visit = "c"),
               col_select = c(site_visit, species_code, present, status, in_range)) |>
  filter(species_code %in% c(names(limits), "RB"))
fish <- readRDS(f_fish)
sites <- readRDS(f_sites)
if (!all(vl$site_visit %in% sites$site_visit)) stop("sites.rds lacks visits the evidence holds")
ages <- read_csv(f_age, show_col_types = FALSE, na = "", col_types = cols(.default = "c", n_counted = "d")) |>
  filter(species_code %in% names(limits)) |>
  left_join(read_csv("data/fdis_age_codes.csv", show_col_types = FALSE, na = "", col_types = cols(.default = "c", age_max = "i")) |>
              select(age_code, age_max), by = "age_code", relationship = "many-to-one", na_matches = "na")
say("Catches on large rivers by river size, knowledge#549 and knowledge#564, knowledge %s. Evidence md5 %s, fish.rds md5 %s, sites.rds md5 %s, ages md5 %s.",
    head_sha, paste(substr(strsplit(md5_here, ";")[[1]], 1, 8), collapse = " "), substr(md5_fish, 1, 8), substr(md5_sites, 1, 8),
    substr(unname(tools::md5sum(f_age)), 1, 8))

# ---- population -----------------------------------------------------------------------------------------------
edge_stream <- eval(formals(knw_tune_run)$edge_stream)
area_range <- eval(formals(knw_tune_run)$area_range)
base_all <- .tune_base(transform(vl, wb_river = FALSE), c(edge_stream, edge_river), area_range)
base_tune <- .tune_base(vl, edge_stream, area_range)
rb <- vs$site_visit[vs$species_code == "RB" & vs$present %in% TRUE]
prep <- function(base, sp) {
  d <- as_tibble(.tune_population(base, vs, sp, "rear")$d)
  if (anyNA(d$mad_pick) || anyNA(d$regulated)) stop(sp, ": a visit has no flow or no regulation flag")
  d |> mutate(above = mad_pick > large[[sp]], river = wb_river0 | edge_type %in% edge_river, rb = site_visit %in% rb)
}
wb <- vl$wb_river %in% TRUE
base_all$wb_river0 <- wb[match(base_all$site_visit, vl$site_visit)]
base_tune$wb_river0 <- FALSE
pops <- lapply(setNames(names(limits), names(limits)), function(sp) prep(base_all, sp))

for (sp in names(limits)) {
  x <- inner_join(vl, vs[vs$species_code == sp & vs$in_range %in% TRUE & vs$status != "blocked",
                         c("site_visit", "present")], by = "site_visit") |>
    mutate(above = mad_pick > large[[sp]] & !(regulated %in% TRUE))
  k <- list(x$edge_type %in% c(edge_stream, edge_river), !(x$wb_wetland %in% TRUE) & !(x$wb_lake %in% TRUE),
            x[[paste0("barrier_dnstr_", tolower(sp))]] %in% FALSE, !is.na(x$area_m2),
            x$area_m2 >= area_range[1] & x$area_m2 <= area_range[2])
  keep <- c(list(rep(TRUE, nrow(x))), Reduce(function(a, b) a & b %in% TRUE, k, accumulate = TRUE))
  keep[[2]] <- keep[[2]] %in% TRUE
  f <- tibble(step = c("in range, not blocked", "+ stream or river-polygon edge type", "+ not in a lake or wetland",
                       "+ no natural barrier downstream", "+ a fished area is recorded", "+ fished area 10-10,000 m2"),
              visits = vapply(keep, sum, 0L), caught = vapply(keep, function(i) sum(x$present[i]), 0L),
              above_unregulated = vapply(keep, function(i) sum(x$above[i] %in% TRUE), 0L),
              above_unregulated_caught = vapply(keep, function(i) sum((x$above & x$present)[i] %in% TRUE), 0L))
  if (f$visits[6] != nrow(pops[[sp]]) || f$caught[6] != sum(pops[[sp]]$U)) stop(sp, ": the funnel does not end at the population")
  block(sprintf("%s: population funnel, and its visits on unregulated rivers above %g m3/s (%s)", sp, large[[sp]], large_is[[sp]]), f)
  # an area of 1 m2 reads as a point sample or a placeholder, not a missing value, so the two losses are listed apart
  out <- x[keep[[4]] & !keep[[6]] & x$above %in% TRUE, ]
  if (nrow(out)) block(sprintf("%s: the unregulated visits above %g m3/s that the last two steps leave out, by river", sp, large[[sp]]),
    out |> mutate(why = ifelse(is.na(area_m2), "no area recorded", ifelse(area_m2 < area_range[1], "under 10 m2", "over 10,000 m2"))) |>
      group_by(why, group = watershed_group_code, river = coalesce(gnis_name, "unnamed")) |>
      summarise(visits = n(), caught = sum(present), years = paste(range(year), collapse = "-"),
                area_min = min(area_m2), area_max = max(area_m2), .groups = "drop"))
}

# ---- classes --------------------------------------------------------------------------------------------------
ref <- "10-30"
classify <- function(mad, lim, merge30) {
  if (is.na(lim)) lim <- 100   # bull trout: the edges 100 and 200 are classes, not a limit
  b <- c(-Inf, 1, 10, 30, lim, 2 * lim, Inf)
  lb <- c("<= 1", "1-10", "10-30", paste0("30-", lim), paste0(lim, "-", 2 * lim), paste0("> ", 2 * lim))
  if (merge30) { b <- b[-4]; lb <- c(lb[1:2], paste0("10-", lim), lb[5:6]) }
  cut(mad, b, lb, right = TRUE)
}
under_floor <- function(d) nrow(d) < floor_ok["visits"] || sum(d$U) < floor_ok["detect"] ||
  n_distinct(d$blue_line_key) < floor_ok["streams"] || n_distinct(d$wsg) < floor_ok["groups"]
for (sp in names(limits)) {
  d <- pops[[sp]]
  mid <- d[!d$regulated & d$mad_pick > 30 & d$mad_pick <= large[[sp]], ]
  m30 <- sp %in% merge_30 && under_floor(mid)
  if (sp %in% merge_30) say("%s: the 30-%g class holds %d unregulated visits, %d with the species: %s.", sp, limits[[sp]], nrow(mid),
                            sum(mid$U), if (m30) "under the floor, joined to 10-30" else "kept")
  pops[[sp]]$cls <- classify(d$mad_pick, limits[[sp]], m30)
}

# ---- model ----------------------------------------------------------------------------------------------------
both <- function(d) {   # the groups holding both outcomes
  k <- rowsum(cbind(d$U, 1L - d$U), as.character(d$wsg))
  d[as.character(d$wsg) %in% rownames(k)[k[, 1] > 0 & k[, 2] > 0], ]
}
xmat <- function(d) {
  cl <- droplevels(d$cls)
  X <- cbind(vapply(levels(cl)[-1], function(k) as.numeric(cl == k), numeric(nrow(d))), d$log_area)
  colnames(X) <- c(paste0("cls", levels(cl)[-1]), "log_area")   # at least two classes: fit_ratio() returns before this
  for (v in c("data_set", "era")) {
    f <- droplevels(factor(d[[v]]))
    for (k in levels(f)[-1]) X <- cbind(X, as.numeric(f == k))
  }
  X
}
# binomial cloglog with an intercept per group, by Newton steps with the groups swept out of the equations. The likelihood is
# written out (a visit with no catch adds -exp(eta)), because binomial()'s link caps the chance just under 1 and so makes a
# plateau where a bad fit looks finished. It is concave, so a point where a step would gain nothing is its maximum: the fit
# ends only there, on the predicted gain, and a step that cannot be shortened into a gain is a failure, never an answer.
# `fix` holds one coefficient at a value.
n_failed <- 0L
fit_fe <- function(d, fix = NULL, maxit = 200L, gain = 1e-8) {
  X <- xmat(d); y <- d$U; off <- numeric(nrow(d))
  if (!is.null(fix)) { off <- X[, names(fix)] * fix; X <- X[, colnames(X) != names(fix), drop = FALSE] }
  g <- match(as.character(d$wsg), unique(as.character(d$wsg)))
  dev <- function(eta) -2 * sum(ifelse(y == 1L, log(-expm1(-exp(eta))), -exp(eta)))
  # each intercept starts where its group's mean hazard is its observed one
  b <- numeric(ncol(X)); a <- drop(log(-log1p(-rowsum(y, g) / tabulate(g))) - log(rowsum(exp(off), g) / tabulate(g)))
  eta <- off + a[g]; now <- dev(eta)
  for (i in seq_len(maxit)) {
    ee <- exp(eta)
    s <- ifelse(y == 1L, ee / expm1(ee), -ee)
    w <- ifelse(y == 1L, ee / expm1(ee) * pmax(ee / -expm1(-ee) - 1, 0), ee)
    k <- rowsum(cbind(w, s, w * X), g); kx <- k[, -(1:2), drop = FALSE]
    kw <- ifelse(k[, 1] < 1e-12 & abs(k[, 2]) < 1e-9, Inf, pmax(k[, 1], 1e-300))   # a group caught for certain: no step
    A0 <- crossprod(X, w * X); A <- A0 - crossprod(kx / sqrt(kw))
    r <- crossprod(X, s) - crossprod(kx, k[, 2] / kw)
    db <- rep(NA_real_, ncol(X)); own <- diag(A) > 1e-9 * diag(A0)   # a column the groups explain is left with rounding only
    if (any(own)) {
      u <- sqrt(diag(A)[own])
      db[own] <- qr.coef(qr(A[own, own, drop = FALSE] / outer(u, u), tol = 1e-9), r[own] / u) / u
    }
    # a column with nothing of its own at the start is redundant and has no estimate; one that loses its weight later belongs
    # to a class that is separating, and keeps the value it has reached
    if (i == 1L) alias <- is.na(db)
    db[is.na(db)] <- 0
    da <- (k[, 2] - drop(kx %*% db)) / kw
    step <- drop(X %*% db) + da[g]
    if (sum(s * step) < gain) { b[alias] <- NA; names(b) <- colnames(X); return(list(b = b, dev = now)) }
    h <- min(1, 10 / max(abs(step))); repeat {   # no visit moves by more than 10 on the log hazard in one step
      new <- dev(eta + h * step)
      if (is.finite(new) && new < now) break
      h <- h / 2; if (h * max(abs(step)) < 1e-9) { n_failed <<- n_failed + 1L; return(NULL) }
    }
    b <- b + h * db; eta <- eta + h * step; now <- new
  }
  n_failed <<- n_failed + 1L
  NULL
}
# a class can separate inside the groups that inform it without being empty. Its likelihood is then flat outwards: a ratio more
# than 5-fold from 1 is at its limit when moving it a further 20-fold, everything else refitted, costs under 0.001 of deviance
flat <- function(d, f, k) {
  v <- f$b[k]
  if (is.na(v) || abs(v) < log(5)) return(FALSE)
  m <- fit_fe(d, fix = v + sign(v) * log(20))
  !is.null(m) && m$dev - f$dev < 1e-3
}
fit_ratio <- function(d, labs, at_limit = FALSE, check = FALSE) {
  out <- setNames(rep(NA_real_, length(labs)), labs)
  n <- table(factor(d$cls, labs)); u <- tapply(d$U, factor(d$cls, labs), sum); u[is.na(u)] <- 0
  s0 <- n > 0 & u == 0; s1 <- n > 0 & u == n
  if (!n[1] || s0[1] || s1[1]) return(out)          # every ratio is against the reference
  d2 <- both(d[!d$cls %in% labs[s0 | s1], ])
  if (!nrow(d2) || !any(d2$cls == labs[1])) return(out)
  out[1] <- 1
  if (at_limit) { out[s0] <- 0; out[s1] <- Inf }
  if (n_distinct(d2$cls) < 2L) return(out)          # only the reference is left to fit
  d2$cls <- factor(d2$cls, labs)
  f <- fit_fe(d2)
  if (is.null(f)) return(out * NA)
  b <- f$b
  if (check) {
    m <- suppressWarnings(glm(U ~ cls + log_area + data_set + era + wsg, binomial("cloglog"), droplevels(d2),
                              control = glm.control(maxit = 100, epsilon = 1e-10)))
    k <- intersect(names(b)[startsWith(names(b), "cls")], names(coef(m)))
    if (!m$converged || max(abs(b[k] - coef(m)[k])) > 1e-4) stop("fit_fe() and glm() differ")
  }
  k <- labs[-1][paste0("cls", labs[-1]) %in% names(b)]
  for (l in k) {
    v <- b[paste0("cls", l)]
    out[l] <- if (flat(d2, f, paste0("cls", l))) (if (!at_limit) NA else if (v > 0) Inf else 0) else exp(v)
  }
  out
}
# the rule for a separated class, on made-up catches, before it is used: in four of nine groups the class is caught always (or
# never) beside visits that are not, and in the ninth, which holds nothing else, on half its visits
local({
  set.seed(1L)
  d <- tibble(wsg = factor(rep(1:9, each = 30)), log_area = rnorm(270, 5), data_set = "a", era = "b", blue_line_key = 1:270,
              U = rbinom(270, 1, 0.3), i = rep(1:30, 9), g = rep(1:9, each = 30),
              cls = factor(ifelse(g == 9 | (g <= 4 & i > 22), "above", "at or below"), c("at or below", "above")))
  d$U[d$g == 9] <- rep(0:1, 15)
  k <- d$g <= 4 & d$i > 22
  got <- vapply(list(1L, 0L, rep(0:1, 16)), function(u) { d$U[k] <- u; fit_ratio(d, levels(d$cls), at_limit = TRUE)[[2]] }, 0)
  if (!identical(got[1:2], c(Inf, 0)) || !is.finite(got[3]) || got[3] <= 0) stop("a separated class is not counted at its limit")
})
bq <- function(x, p) {   # a quantile over resamples that may hold Inf, which never enters the interpolation
  x <- x[!is.na(x)]
  if (!length(x)) return(NA_real_)
  x <- sort(x); h <- (length(x) - 1) * p; lo <- x[floor(h) + 1]; hi <- x[ceiling(h) + 1]
  if (is.infinite(hi)) return(if (h == floor(h) && is.finite(lo)) lo else Inf)
  lo + (h - floor(h)) * (hi - lo)
}
boot <- function(d, labs) {
  idx <- split(seq_len(nrow(d)), d$blue_line_key)
  t(vapply(seq_len(n_boot), function(i) {
    pick <- sample.int(length(idx), length(idx), replace = TRUE)
    bd <- d[unlist(idx[pick], use.names = FALSE), ]
    fit_ratio(both(bd), labs, at_limit = TRUE)
  }, numeric(length(labs))))
}

# ---- tables ---------------------------------------------------------------------------------------------------
counts <- function(d) {
  d |> group_by(class = cls, .drop = FALSE) |>
    summarise(n_visits = n(), n_detect = sum(U), n_rb = sum(rb), n_streams = n_distinct(blue_line_key),
              n_streams_detect = n_distinct(blue_line_key[U == 1L]), n_groups = n_distinct(wsg),
              n_groups_detect = n_distinct(wsg[U == 1L]), .groups = "drop") |>
    mutate(class = as.character(class))
}
set.seed(seed)
rows <- list()
add <- function(d, sp, regulated, setting, contrast, left_out = "none", labs = NULL, model = FALSE) {
  if (!is.null(labs)) d$cls <- factor(as.character(d$cls), labs)
  r <- counts(d) |> mutate(species_code = sp, limit_m3s = limits[[sp]], regulated = regulated, setting = setting,
                           contrast = contrast, left_out = left_out, .before = 1) |>
    mutate(raw_rate = ifelse(n_visits > 0, n_detect / n_visits, NA_real_))
  if (model) {
    m <- both(d)
    fitted <- m |> group_by(class = cls, .drop = FALSE) |>
      summarise(n_visits_fit = n(), n_detect_fit = sum(U), n_streams_fit = n_distinct(blue_line_key),
                n_groups_fit = n_distinct(wsg), .groups = "drop") |> mutate(class = as.character(class))
    rr <- fit_ratio(m, labs, check = TRUE)
    bw <- boot(m, labs)
    r <- left_join(r, fitted, by = "class") |>
      mutate(reference = class == labs[1], rate_ratio = unname(rr[class]),
             ratio_lo = ifelse(is.na(rate_ratio), NA, apply(bw, 2, bq, 0.025)[match(class, labs)]),
             ratio_hi = ifelse(is.na(rate_ratio), NA, apply(bw, 2, bq, 0.975)[match(class, labs)]),
             n_boot_ok = colSums(!is.na(bw))[match(class, labs)],
             power = if_else(n_visits_fit >= floor_ok["visits"] & n_detect_fit >= floor_ok["detect"] &
                               n_streams_fit >= floor_ok["streams"] & n_groups_fit >= floor_ok["groups"],
                             "ok", "underpowered"))
  }
  rows[[length(rows) + 1L]] <<- r
}
for (sp in names(limits)) {
  d <- pops[[sp]]
  lv <- levels(d$cls); r0 <- grep("^10-", lv, value = TRUE)
  fitted <- sp %in% modelled
  for (st in c("all", "river polygon")) {
    s <- if (st == "all") d else d[d$river, ]
    add(s[s$regulated, ], sp, TRUE, st, "class")
    u <- s[!s$regulated, ]
    add(u, sp, FALSE, st, "class", labs = c(r0, setdiff(lv, r0)), model = fitted)
    if (is.na(limits[[sp]])) next   # no limit to stand on either side of
    u$cls <- factor(ifelse(u$above, "above", "at or below"), c("at or below", "above"))
    sides <- u |> group_by(wsg) |> summarise(ok = any(above) & any(!above)) |> filter(ok) |> pull(wsg)
    u <- u[u$wsg %in% sides, ]
    for (lo in if (fitted) c("none", leave_out) else "none") {
      add(u[u$wsg != lo, ], sp, FALSE, st, "limit", lo, labs = c("at or below", "above"), model = fitted)
    }
  }
}
if (n_failed) stop(n_failed, " fits did not reach their maximum", call. = FALSE)
res <- bind_rows(rows) |>
  mutate(class = factor(class, unique(c("<= 1", "1-10", "10-30", class)))) |>
  arrange(species_code, contrast, regulated, desc(setting == "all"), match(left_out, c("none", leave_out)), class) |>
  mutate(class = as.character(class), across(c(raw_rate, rate_ratio, ratio_lo, ratio_hi), ~ round(.x, 3)))
block("Counts and ratios (also data/large_river_use.csv)", res |> select(-limit_m3s))

# ---- what stands behind the counts above the limits -----------------------------------------------------------
for (sp in names(limits)) {
  d <- pops[[sp]]; lim <- large[[sp]]
  a <- d[d$above, ]
  block(sprintf("%s above %g m3/s (%s), by group", sp, lim, large_is[[sp]]),
        a |> group_by(regulated, group = as.character(wsg)) |>
          summarise(rivers = paste(sort(unique(coalesce(gnis_name, "unnamed"))), collapse = " / "), visits = n(),
                    caught = sum(U), rainbow = sum(rb), streams = n_distinct(blue_line_key),
                    years = paste(range(year), collapse = "-"), river_polygon = sum(river), .groups = "drop"))
  a0 <- a[!a$regulated, ]
  if (any(a0$flag_ws50_mismatch)) stop(sp, ": a visit above ", lim, " m3/s is on another stream than its crew's code names")
  ok <- a0[a0$snap_confirmed, ]
  say("%s: the crew's stream code names the river on %d of the %d unregulated visits above %g m3/s (%d caught, on %d streams in %d groups) and names another on none; the rest have no code to check and sit on the nearest stream, %.0f m off at the most.",
      sp, nrow(ok), nrow(a0), lim, sum(ok$U), n_distinct(ok$blue_line_key[ok$U == 1L]), n_distinct(ok$wsg[ok$U == 1L]),
      max(a0$distance_to_stream[!a0$snap_confirmed]))
  b0 <- inner_join(base_all, vs[vs$species_code == sp & vs$in_range %in% TRUE & vs$status == "blocked", "site_visit"], by = "site_visit") |>
    filter(!regulated, mad_pick > lim, .data[[paste0("barrier_dnstr_", tolower(sp))]] %in% FALSE)
  say("%s: %d more unregulated visits above %g m3/s are left out because the catch holds a fish recorded under a code that could be the species%s.",
      sp, nrow(b0), lim, if (nrow(b0)) paste0(" (", paste(sprintf("%s %d", names(table(droplevels(b0$wsg))), table(droplevels(b0$wsg))), collapse = ", "), ")") else "")
  t0 <- as_tibble(.tune_population(base_tune, vs, sp, "rear")$d) |> filter(mad_pick > lim)
  say("%s: the tuning's own population holds %d visits above %g m3/s on unregulated rivers (%d caught) and %d on regulated (%d caught).",
      sp, sum(!t0$regulated), lim, sum(t0$U[!t0$regulated]), sum(t0$regulated), sum(t0$U[t0$regulated]))
  who <- if (sp == "ST") c("ST", "RB") else sp
  size <- bind_rows(lapply(who, function(w) bind_rows(lapply(c(FALSE, TRUE), function(rg) {
    v <- a$site_visit[a$regulated == rg & (if (w == "RB") a$rb else a$U == 1L)]
    f <- fish[fish$species_code %in% w & fish$site_visit %in% v, ]
    l <- f$length_mm[!is.na(f$length_mm)]
    tibble(species = w, regulated = rg, visits_caught = length(v), visits_measured = n_distinct(f$site_visit[!is.na(f$length_mm)]),
           fish_measured = length(l), under_70 = sum(l < 70), mm_70_149 = sum(l >= 70 & l < 150), mm_150_up = sum(l >= 150),
           median_mm = if (length(l)) median(l) else NA_real_, max_mm = if (length(l)) max(l) else NA_real_,
           fish_aged = sum(!is.na(f$age)))
  }))))
  block(sprintf("%s: lengths of the fish measured on visits above %g m3/s", paste(who, collapse = " and "), lim), size)
  v <- a$site_visit[!a$regulated & a$U == 1L]
  g <- ages[ages$species_code == sp & ages$site_visit %in% v, ]
  k <- g[!is.na(g$age_max), ]
  say("%s: the catch carries an age on %d of the %d unregulated visits above %g m3/s that caught it%s; %d of them have no row in the age table.", sp,
      n_distinct(k$site_visit), length(v), lim,
      if (nrow(k)) paste0(" (oldest age by code and visits: ",
                          paste(sprintf("%s on %d", names(table(k$age_code)), table(k$age_code)), collapse = ", "), ")") else "",
      sum(!v %in% g$site_visit))
}
bt <- pops$BT |> filter(U == 1L) |>
  mutate(named = vapply(strsplit(species_caught, "[^A-Za-z0-9/]+"), function(x) "BT" %in% x, TRUE))
block("BT: catches by class that recorded no bull trout, only Dolly Varden or a char recorded as either (link pools them)",
      bt |> group_by(regulated, class = cls) |> summarise(caught = n(), no_bull_trout_code = sum(!named), .groups = "drop"))
for (sp in by_river) {
  d <- pops[[sp]] |> filter(mad_pick > 10, wsg %in% map_groups)
  say("%s: the visits counted, on rivers above 10 m3/s in the map's groups: %d, %d with a catch.", sp, nrow(d), sum(d$U))
  f <- fish[fish$species_code == sp & !is.na(fish$length_mm), c("site_visit", "length_mm")]
  f <- f[f$site_visit %in% d$site_visit[d$U == 1L], ]
  size <- f |> group_by(site_visit) |>
    summarise(measured = n(), under_70 = sum(length_mm < 70), mm_70_149 = sum(length_mm >= 70 & length_mm < 150),
              mm_150_up = sum(length_mm >= 150), min_mm = min(length_mm), max_mm = max(length_mm))
  one <- function(x, g) if (all(is.na(x))) NA_real_ else g(x, na.rm = TRUE)
  d <- left_join(d, size, by = "site_visit", relationship = "one-to-one")
  block(sprintf("%s: each river above 10 m3/s in the review map's groups (%s), by flow class, with the lengths of the %s measured there (visits counted)",
                sp, paste(map_groups, collapse = ", "), sp),
        d |> group_by(group = as.character(wsg), river = coalesce(gnis_name, "unnamed"), regulated, class = cls) |>
          summarise(visits = n(), caught = sum(U), years = paste(range(year), collapse = "-"), mad_min = round(min(mad_pick), 1),
                    mad_max = round(max(mad_pick), 1), visits_measured = sum(!is.na(measured)),
                    across(c(measured, under_70, mm_70_149, mm_150_up), ~ sum(.x, na.rm = TRUE)),
                    min_mm = one(min_mm, min), max_mm = one(max_mm, max), .groups = "drop"))
  # crews go back to the same few places, and a river's visits can be fewer places than they look
  block(sprintf("%s: where on those rivers the visits above 30 m3/s are, by whole kilometre above the mouth, and the fish measured there (visits counted)", sp),
        d |> filter(mad_pick > 30) |>
          group_by(group = as.character(wsg), river = coalesce(gnis_name, "unnamed"), regulated, km = floor(downstream_route_measure / 1000)) |>
          summarise(mad = round(median(mad_pick), 1), visits = n(), caught = sum(U), code_names_river = sum(snap_confirmed),
                    caught_and_named = sum(snap_confirmed & U == 1L), visits_measured = sum(!is.na(measured)),
                    across(c(measured, under_70, mm_70_149, mm_150_up), ~ sum(.x, na.rm = TRUE)), min_mm = one(min_mm, min),
                    max_mm = one(max_mm, max), years = paste(sort(unique(year)), collapse = " "), .groups = "drop"))
  none <- setdiff(map_groups, as.character(d$wsg))
  if (length(none)) say("%s: no visit counted above 10 m3/s in %s.", sp, paste(none, collapse = ", "))
}
# every visit the export places on those rivers, each with one reason, so a sentence about "the visits" can be held to all of them.
# A visit the evidence build dropped has no flow there. It takes that of the nearest evidence visit on the same river, and one on a
# line no evidence visit is on is counted as unknown, never dropped by the flow filter
near <- vapply(which(!sites$site_visit %in% vl$site_visit), function(i) {
  k <- which(vl$blue_line_key == sites$blue_line_key[i] & !is.na(vl$mad_pick))
  if (length(k)) k[which.min(abs(vl$downstream_route_measure[k] - sites$downstream_route_measure[i]))] else NA_integer_
}, 0L)
near_i <- rep(NA_integer_, nrow(sites)); near_i[!sites$site_visit %in% vl$site_visit] <- near
near_km <- abs(vl$downstream_route_measure[near_i] - sites$downstream_route_measure) / 1000
could <- list(WCT = c("CT", "CT/RB"), BT = c("DV", "BT/DV", "DV/BT", "DVxBT"))   # codes that may be the species
for (sp in by_river) {
  e <- match(sites$site_visit, vl$site_visit)
  a <- match(sites$site_visit, vs$site_visit[vs$species_code == sp]); st1 <- vs[vs$species_code == sp, ][a, ]
  codes <- strsplit(sites$species_caught, ";", fixed = TRUE)
  x <- tibble(site_visit = sites$site_visit, group = sites$watershed_group_code, river = coalesce(sites$gnis_name, "unnamed"),
              mad = coalesce(vl$mad_pick[e], vl$mad_pick[near_i]), near_km = near_km,
              year = sites$year, caught = vapply(codes, function(k) sp %in% k, TRUE),
              could_be = !caught & vapply(codes, function(k) any(could[[sp]] %in% k), TRUE),
              why = case_when(site_visit %in% pops[[sp]]$site_visit ~ "counted",
                              is.na(e) ~ "dropped by the evidence build",
                              !(st1$in_range %in% TRUE) ~ "out of the species' range",
                              st1$status == "blocked" ~ "holds a fish that could be the species",
                              !(vl$edge_type[e] %in% c(edge_stream, edge_river)) ~ "on a connector or another line type",
                              vl$wb_wetland[e] %in% TRUE | vl$wb_lake[e] %in% TRUE ~ "in a lake or wetland",
                              !(vl[[paste0("barrier_dnstr_", tolower(sp))]][e] %in% FALSE) ~ "above a natural barrier",
                              is.na(vl$area_m2[e]) ~ "no area recorded",
                              vl$area_m2[e] < area_range[1] | vl$area_m2[e] > area_range[2] ~ "area outside 10 to 10,000 m2")) |>
    filter(group %in% map_groups)
  lost <- x |> filter(is.na(mad))
  say("%s: %d placed visits in those groups have no flow to read (%s), and are in none of the tables below.", sp, nrow(lost),
      paste(sprintf("%s %d", names(table(lost$river)), table(lost$river)), collapse = ", "))
  x <- x |> filter(mad > 10)
  if (anyNA(x$why)) stop(sp, ": a visit is not counted and no reason says why")
  len <- fish |> filter(species_code == sp, !is.na(length_mm)) |> group_by(site_visit) |>
    summarise(measured = n(), under_70 = sum(length_mm < 70), mm_70_149 = sum(length_mm >= 70 & length_mm < 150),
              mm_150_up = sum(length_mm >= 150), min_mm = min(length_mm), max_mm = max(length_mm))
  sum0 <- function(v) sum(v, na.rm = TRUE)
  edge <- function(v, g) if (all(is.na(v))) NA_real_ else g(v, na.rm = TRUE)
  x <- left_join(x, len, by = "site_visit", relationship = "one-to-one")
  tot <- function(d) summarise(d, visits = n(), caught_code = sum(caught), could_be = sum(could_be), measured = sum0(measured),
                               under_70 = sum0(under_70), mm_70_149 = sum0(mm_70_149), mm_150_up = sum0(mm_150_up),
                               min_mm = edge(min_mm, min), max_mm = edge(max_mm, max), .groups = "drop")
  say("%s: the export places %d visits on rivers above 10 m3/s in the map's groups; %d are counted. %d take their flow from the nearest evidence visit on the river, %.1f km away at the most.",
      sp, nrow(x), sum(x$why == "counted"), sum(!is.na(x$near_km)), max(x$near_km, na.rm = TRUE))
  flow <- cut(x$mad, c(10, 30, 40, 100, 200, Inf), c("10-30", "30-40", "40-100", "100-200", "> 200"))
  # a borrowed flow says the river is large, not which class the visit is in
  flow <- factor(ifelse(is.na(x$near_km), as.character(flow), "borrowed"), c(levels(flow), "borrowed"))
  block(sprintf("%s: every visit the export places on those rivers, by why it is counted or not", sp), x |> group_by(why) |> tot())
  block(sprintf("%s: the visits not counted, by river and flow", sp),
        x |> mutate(flow = flow) |> filter(why != "counted") |> group_by(group, river, flow) |> tot())
  block(sprintf("%s: all of them, by river and flow", sp), x |> mutate(flow = flow) |> group_by(group, river, flow) |> tot())
}
# where a visit without the species says little: the groups where it was never caught, at any river size
for (sp in by_river) {
  d <- pops[[sp]] |> filter(!regulated); a <- d[d$above, ]
  k <- d |> group_by(group = as.character(wsg)) |> summarise(visits_below = sum(!above), caught_below = sum(U[!above]))
  block(sprintf("%s: the groups with unregulated visits above %g m3/s, and the species there on smaller rivers", sp, large[[sp]]),
        a |> group_by(group = as.character(wsg)) |> summarise(visits_above = n(), caught_above = sum(U)) |> left_join(k, by = "group"))
}
st <- pops$ST
g_any <- unique(as.character(st$wsg[st$U == 1L]))
a <- st[st$above & !st$regulated, ]
could <- a[as.character(a$wsg) %in% g_any, ]
say("ST: of %d unregulated visits above %g m3/s in %d groups, %d are in the %d groups that caught steelhead at any river size (%s); rainbow trout were caught on %d of those and on %d of the rest.",
    nrow(a), limits[["ST"]], n_distinct(a$wsg), nrow(could), n_distinct(could$wsg),
    paste(sort(unique(as.character(could$wsg))), collapse = ", "), sum(could$rb), sum(a$rb) - sum(could$rb))
gs <- unique(as.character(could$wsg))
block("ST: in those groups, every visit by side of the limit",
      st |> filter(wsg %in% gs) |> group_by(group = as.character(wsg), regulated, above) |>
        summarise(visits = n(), steelhead = sum(U), rainbow = sum(rb), .groups = "drop"))

write_csv(res, path_out, na = "")
writeLines(log_lines, path_log)
message("Wrote ", path_out, " (", nrow(res), " rows) and ", path_log)
