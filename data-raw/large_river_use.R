# data-raw/large_river_use.R
# ---------------------------------------------------------------------------
# Whether chinook, coho and steelhead were caught on rivers larger than the upper flow limits link's `default` sets for
# their rearing (100, 40 and 60 m3/s mean annual discharge): FDIS electrofishing visits by river size, above the limit
# against below it, and the size of the fish. Issue #549, a member of #301. The spec was fixed and committed before any
# fit (planning archive of #549, findings.md, "Analysis specification"); the model is scripts/0291's.
#
# POPULATION: the tuning's own for each species' rearing (.tune_base(), .tune_population()) with its river-polygon filter
#   lifted: edge types 1000, 1100, 2000, 2300, 1250 and 1350, not in a lake or wetland, 10 to 10,000 m2 fished, in the
#   species' range, not blocked, no natural barrier to it downstream. Edge type 1450 stays out: a connector inside a river
#   polygon carries its tributary's flow. Regulated visits are counted apart and never modelled: the flow is natural flow.
# CLASSES of `mad_pick`, upper-inclusive as link's limit is: up to 1, 1-10, 10-30, 30 to the limit, the limit to twice it,
#   above twice it. Coho's 30-40 joins 10-30 where it falls under the floor.
# MODEL: binomial, complementary log-log, caught ~ class + log(area) + data_set + era + watershed group. The group effects
#   are partialled out of each weighted least squares step (fit_fe()), which gives glm()'s estimates without its
#   100-column matrix; every fit on the full data is also made with glm() and the script stops if the two differ.
#   Groups where the species was caught always or never are left out of a fit. A class with no catch, or a catch on every
#   visit, is fitted apart and carries no ratio; in a resample it counts at its limit (0 or Inf), and so does a ratio
#   past 10,000 or under 1/10,000, which is a class that separated inside the groups informing it.
# CONTRASTS: `class` = each class against 10-30 m3/s, all groups; `limit` = above the limit against at or below it, in the
#   groups with visits on both sides, and again with LISR and with KITL left out. Each on every visit and on river-polygon
#   visits alone. Steelhead has counts only.
# INTERVALS: 200 bootstrap resamples of streams (blue_line_key), seed 549.
# POWER: `ok` where the rows fitted hold, in the class, >= 30 visits, >= 10 catches, 5 streams and 3 groups.
#
# INPUT:  EVIDENCE_DIR (default data/fdis/derived): visits_link.csv, visits_species.csv, walks.csv (scripts/0310), held to
#         the md5s data/thresholds.csv names; ../build/fish.rds beside it, held to the run ledger's md5_fish. No database.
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
dir_out <- if (draft) Sys.getenv("DRAFT") else "."
if (draft) dir.create(file.path(dir_out, "data"), recursive = TRUE, showWarnings = FALSE)
path_out <- file.path(dir_out, "data/large_river_use.csv")
path_log <- .knw_free_path(file.path(if (draft) dir_out else "scripts/logs/habitat",
                                     paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_large_river_use.txt")))
limits <- c(CH = 100, CO = 40, ST = 60)   # link's rear_mad_max (data/literature_evidence.csv rows 119, 333, 341)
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
               col_select = c(site_visit, year, area_m2, data_set, gnis_name, blue_line_key, edge_type, watershed_group_code,
                              mad_pick, regulated, wb_river, wb_wetland, wb_lake,
                              all_of(paste0("barrier_dnstr_", tolower(names(limits))))))
vs <- read_csv(f_ev[2], show_col_types = FALSE, col_types = cols(site_visit = "c"),
               col_select = c(site_visit, species_code, present, status, in_range)) |>
  filter(species_code %in% c(names(limits), "RB"))
fish <- readRDS(f_fish)
say("Catches on rivers above link's upper flow limits, knowledge#549, knowledge %s. Evidence md5 %s, fish.rds md5 %s.",
    head_sha, paste(substr(strsplit(md5_here, ";")[[1]], 1, 8), collapse = " "), substr(md5_fish, 1, 8))

# ---- population -----------------------------------------------------------------------------------------------
edge_stream <- eval(formals(knw_tune_run)$edge_stream)
area_range <- eval(formals(knw_tune_run)$area_range)
base_all <- .tune_base(transform(vl, wb_river = FALSE), c(edge_stream, edge_river), area_range)
base_tune <- .tune_base(vl, edge_stream, area_range)
rb <- vs$site_visit[vs$species_code == "RB" & vs$present %in% TRUE]
prep <- function(base, sp) {
  d <- as_tibble(.tune_population(base, vs, sp, "rear")$d)
  if (anyNA(d$mad_pick) || anyNA(d$regulated)) stop(sp, ": a visit has no flow or no regulation flag")
  d |> mutate(above = mad_pick > limits[[sp]], river = wb_river0 | edge_type %in% edge_river, rb = site_visit %in% rb)
}
wb <- vl$wb_river %in% TRUE
base_all$wb_river0 <- wb[match(base_all$site_visit, vl$site_visit)]
base_tune$wb_river0 <- FALSE
pops <- lapply(setNames(names(limits), names(limits)), function(sp) prep(base_all, sp))

for (sp in names(limits)) {
  x <- inner_join(vl, vs[vs$species_code == sp & vs$in_range %in% TRUE & vs$status != "blocked",
                         c("site_visit", "present")], by = "site_visit") |>
    mutate(above = mad_pick > limits[[sp]] & !(regulated %in% TRUE))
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
  block(sprintf("%s: population funnel, and its visits on unregulated rivers above %g m3/s", sp, limits[[sp]]), f)
}

# ---- classes --------------------------------------------------------------------------------------------------
ref <- "10-30"
classify <- function(mad, lim, merge30) {
  b <- c(-Inf, 1, 10, 30, lim, 2 * lim, Inf)
  lb <- c("<= 1", "1-10", "10-30", paste0("30-", lim), paste0(lim, "-", 2 * lim), paste0("> ", 2 * lim))
  if (merge30) { b <- b[-4]; lb <- c(lb[1:2], paste0("10-", lim), lb[5:6]) }
  cut(mad, b, lb, right = TRUE)
}
under_floor <- function(d) nrow(d) < floor_ok["visits"] || sum(d$U) < floor_ok["detect"] ||
  n_distinct(d$blue_line_key) < floor_ok["streams"] || n_distinct(d$wsg) < floor_ok["groups"]
for (sp in names(limits)) {
  d <- pops[[sp]]
  mid <- d[!d$regulated & d$mad_pick > 30 & d$mad_pick <= limits[[sp]], ]
  m30 <- sp == "CO" && under_floor(mid)
  if (sp == "CO") say("CO: the 30-40 class holds %d unregulated visits, %d with coho: %s.", nrow(mid), sum(mid$U),
                      if (m30) "under the floor, joined to 10-30" else "kept")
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
# binomial cloglog with group intercepts, by weighted least squares steps with the groups swept out of both sides
cll <- binomial("cloglog")
# (`eta0`, a column of the data, starts the steps at the full data's fit: a resample reaches the same maximum sooner)
fit_fe <- function(d, maxit = 100L, eps = 1e-10) {
  X <- xmat(d); y <- d$U
  g <- match(as.character(d$wsg), unique(as.character(d$wsg)))
  eta <- if (!"eta0" %in% names(d)) cll$linkfun((y + 0.5) / 2) else d$eta0
  mu <- cll$linkinv(eta); dev <- Inf
  for (i in seq_len(maxit)) {
    me <- cll$mu.eta(eta); w <- me^2 / (mu * (1 - mu)); z <- eta + (y - mu) / me
    s <- rowsum(cbind(w, w * z, w * X), g)
    zm <- s[, 2] / s[, 1]; Xm <- s[, -(1:2), drop = FALSE] / s[, 1]
    q <- qr(sqrt(w) * (X - Xm[g, , drop = FALSE]), tol = 1e-9)
    b <- qr.coef(q, sqrt(w) * (z - zm[g])); b0 <- ifelse(is.na(b), 0, b)
    new <- drop(X %*% b0) + (zm - drop(Xm %*% b0))[g]
    for (h in 0:20) {   # halve a step that raises the deviance
      e <- if (h) eta + (new - eta) / 2^h else new
      m <- cll$linkinv(e); dn <- sum(cll$dev.resids(y, m, rep(1, length(y))))
      if (is.finite(dn) && (dn <= dev * (1 + 1e-8) || i == 1L)) break
    }
    done <- abs(dn - dev) / (abs(dn) + 0.1) < eps
    eta <- e; mu <- m; dev <- dn
    if (done) return(list(b = b, eta = eta))
  }
  b[] <- NA_real_
  list(b = b, eta = eta)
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
  b <- fit_fe(d2)$b
  if (check) {
    m <- suppressWarnings(glm(U ~ cls + log_area + data_set + era + wsg, cll, droplevels(d2),
                              control = glm.control(maxit = 100, epsilon = 1e-10)))
    k <- intersect(names(b)[startsWith(names(b), "cls")], names(coef(m)))
    if (!m$converged || max(abs(b[k] - coef(m)[k])) > 1e-4) stop("fit_fe() and glm() differ")
  }
  k <- labs[-1][paste0("cls", labs[-1]) %in% names(b)]
  rr <- exp(b[paste0("cls", k)])
  # a class can separate inside the groups that inform it without being empty: its ratio then runs off, and is its limit
  out[k] <- ifelse(rr > 1e4, if (at_limit) Inf else NA, ifelse(rr < 1e-4, if (at_limit) 0 else NA, rr))
  out
}
bq <- function(x, p) {   # a quantile over resamples that may hold Inf, which never enters the interpolation
  x <- x[!is.na(x)]
  if (!length(x)) return(NA_real_)
  x <- sort(x); h <- (length(x) - 1) * p; lo <- x[floor(h) + 1]; hi <- x[ceiling(h) + 1]
  if (is.infinite(hi)) return(if (h == floor(h) && is.finite(lo)) lo else Inf)
  lo + (h - floor(h)) * (hi - lo)
}
boot <- function(d, labs) {
  idx <- split(seq_len(nrow(d)), d$blue_line_key)
  if (n_distinct(d$cls) > 1L) d$eta0 <- pmin(pmax(fit_fe(d)$eta, -15), 2.5)   # off the edge, where a weight is 0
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
  fitted <- sp != "ST"
  for (st in c("all", "river polygon")) {
    s <- if (st == "all") d else d[d$river, ]
    add(s[s$regulated, ], sp, TRUE, st, "class")
    u <- s[!s$regulated, ]
    add(u, sp, FALSE, st, "class", labs = c(r0, setdiff(lv, r0)), model = fitted)
    u$cls <- factor(ifelse(u$above, "above", "at or below"), c("at or below", "above"))
    sides <- u |> group_by(wsg) |> summarise(ok = any(above) & any(!above)) |> filter(ok) |> pull(wsg)
    u <- u[u$wsg %in% sides, ]
    for (lo in if (fitted) c("none", leave_out) else "none") {
      add(u[u$wsg != lo, ], sp, FALSE, st, "limit", lo, labs = c("at or below", "above"), model = fitted)
    }
  }
}
res <- bind_rows(rows) |>
  mutate(class = factor(class, unique(c("<= 1", "1-10", "10-30", class)))) |>
  arrange(species_code, contrast, regulated, desc(setting == "all"), match(left_out, c("none", leave_out)), class) |>
  mutate(class = as.character(class), across(c(raw_rate, rate_ratio, ratio_lo, ratio_hi), ~ round(.x, 3)))
block("Counts and ratios (also data/large_river_use.csv)", res |> select(-limit_m3s))

# ---- what stands behind the counts above the limits -----------------------------------------------------------
for (sp in names(limits)) {
  d <- pops[[sp]]; lim <- limits[[sp]]
  a <- d[d$above, ]
  block(sprintf("%s above %g m3/s, by group", sp, lim),
        a |> group_by(regulated, group = as.character(wsg)) |>
          summarise(rivers = paste(sort(unique(coalesce(gnis_name, "unnamed"))), collapse = " / "), visits = n(),
                    caught = sum(U), rainbow = sum(rb), streams = n_distinct(blue_line_key),
                    years = paste(range(year), collapse = "-"), river_polygon = sum(river), .groups = "drop"))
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
