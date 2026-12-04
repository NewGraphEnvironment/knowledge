# data-raw/baseline_repick.R
# ---------------------------------------------------------------------------
# What would the tuning pick if it started from the baselines register's proposed `default` (#280)? Neither a rule's
# held-out score nor the one-SE region depends on the start: the start sets only the departures each rule is counted
# by, and so which region rule is picked. This reads a saved tuning table, counts every rule's departures from the
# register's values for its species and stage (as knw_tune_grid() counts them from link's), and picks again from both
# starts at 1 and 1.96 SE (knw_tune_repick()), with the anchoring check (knw_tune_anchor(), #141). No retune and no
# database. Before it reads the register, it repicks from the table's own start and stops unless that gives back the
# table's picks, so the method is shown to reproduce the run before it says anything new.
#
# The DEV run from the proposed start (scripts/0320 START=register) must pick what this gives on the same table: the
# two agree, or one of them is wrong.
#
# INPUT:  inst/method/baselines.csv; the tables READINGS names: the published minimal-network table
#         (data/tune/<key>_tune.csv) and #92's full-network table, read from git at 5500b94a (behind
#         scripts/logs/habitat/20261104_tune_anchor_check-published.txt). KEY (default GR_rear) names the table.
# OUTPUT: scripts/logs/habitat/<yyyymmdd>_baseline_repick-<key>.csv (one row per reading x start) and .txt (the
#         knowledge commit, the register's md5, each table's md5 and the same rows; a second run of the day numbered)
# RUN:    Rscript data-raw/baseline_repick.R   (from the repo root; KEY=GR_rear)
# ---------------------------------------------------------------------------
suppressMessages({ library(dplyr); library(readr) })
pkgload::load_all(quiet = TRUE)
options(warn = 1)

key <- Sys.getenv("KEY", "GR_rear")
if (!grepl("^[A-Z]+_(rear|spawn)$", key)) stop("KEY must be <SP>_<rear|spawn>: ", key, call. = FALSE)
readings <- c(minimal = paste0("data/tune/", key, "_tune.csv"),
              published_92 = paste0("git:5500b94a:data/tune/", key, "_tune.csv"))
reg_path <- "inst/method/baselines.csv"
stem <- file.path("scripts/logs/habitat", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_baseline_repick-", key))
path_csv <- .knw_free_path(paste0(stem, ".csv"))
path_txt <- sub("\\.csv$", ".txt", path_csv)
log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }
block <- function(title, x) {
  log_lines <<- c(log_lines, "", paste("##", title), capture.output(print(as.data.frame(x), row.names = FALSE)))
}

read_tune <- function(src) {
  f <- tempfile(fileext = ".csv")
  if (startsWith(src, "git:")) {
    st <- system2("git", c("show", sub("^git:", "", src)), stdout = f)
    if (!identical(st, 0L)) stop("could not read ", src, call. = FALSE)
  } else {
    file.copy(src, f)
  }
  list(tune = read_csv(f, show_col_types = FALSE, guess_max = 1e6,
                       col_types = cols(rule = "c", size_var = "c", status = "c", species_code = "c", stage = "c",
                                        response = "c")),
       md5 = unname(tools::md5sum(f)))
}

# departures from a start (knw_tune_grid()'s count): the size test (width where the start has a width floor), the
# gradient, an exception; the flow start's from its MAD floor
departures_from <- function(tune, g, w, m) {
  def_var <- if (!is.na(w)) "width" else "mad"
  def_min <- if (!is.na(w)) w else m
  list(dep = as.integer((tune$size_var != def_var | tune$size_min != def_min) + (tune$grad_max != g) + !is.na(tune$exc_q)),
       dep_flow = if (is.na(m)) rep(NA_integer_, nrow(tune)) else
         as.integer((tune$size_var != "mad" | tune$size_min != m) + (tune$grad_max != g) + !is.na(tune$exc_q)))
}

# the picks and the anchoring from one start, on a table whose departures are that start's
read_start <- function(tune, reading, start) {
  r1 <- knw_tune_repick(tune)
  rf <- knw_tune_repick(tune, start = "flow")
  tune$recommended <- tune$rule == r1$rule
  tune$recommended_flow <- tune$rule == rf$rule
  a <- knw_tune_anchor(tune)
  d <- which(tune$departures == 0L)
  tibble(reading = reading, start = start, default = tune$rule[d],
         flow_start = tune$rule[which(tune$departures_flow == 0L)],
         default_in_region = tune$in_region[d], default_ddev = tune$ddev_best[d], default_se = tune$se_diff[d],
         dev_default = tune$dev_heldout[d],
         rule_recommended = r1$rule, rule_recommended_flow = rf$rule,
         rule_recommended_196 = knw_tune_repick(tune, se_mult = 1.96)$rule,
         rule_recommended_flow_196 = knw_tune_repick(tune, se_mult = 1.96, start = "flow")$rule,
         a[, c("recommended_ddev", "recommended_se", "recommended_flow_ddev", "recommended_flow_se", "rule_best",
               "best_n", "rule_best_allowed", "rec_moved_allowed", "rec_moved_allowed_parts", "flow_moved_allowed",
               "flow_moved_allowed_parts", "starts_apart", "starts_apart_parts")])
}

reg <- .knw_baselines_read(reg_path)
bad <- .knw_baselines_check(reg, root = ".")
if (length(bad)) stop(reg_path, " fails its checks: ", paste(bad, collapse = "; "), call. = FALSE)
# untracked files count: a new script's first run is not the commit's
dirty <- length(system2("git", c("status", "--porcelain", "--", "R", "data-raw", "inst"), stdout = TRUE)) > 0
say("Repick from the baselines register's proposed start (#280), %s, at knowledge %s%s; register %s md5 %s.", key,
    system2("git", c("rev-parse", "--short", "HEAD"), stdout = TRUE), if (dirty) " (uncommitted changes)" else "",
    reg_path, unname(tools::md5sum(reg_path)))

rows <- list()
for (reading in names(readings)) {
  x <- read_tune(readings[[reading]])
  tune <- x$tune
  sp <- tune$species_code[1]
  stage <- tune$stage[1]
  say("%s: %s (md5 %s), %d rules, %d in the region.", reading, readings[[reading]], x$md5, nrow(tune),
      sum(tune$in_region))
  # the table's own start, repicked, must give back its picks
  own <- read_start(tune, reading, "link default")
  rec_tbl <- tune$rule[tune$recommended]
  flow_tbl <- tune$rule[tune$recommended_flow]
  if (!identical(own$rule_recommended, rec_tbl) || !identical(own$rule_recommended_flow, flow_tbl)) {
    stop(reading, ": repicking from the table's own start gives ", own$rule_recommended, " and ",
         own$rule_recommended_flow, ", not the table's ", rec_tbl, " and ", flow_tbl, call. = FALSE)
  }
  say("  the table's own start repicks its own picks: %s; flow %s.", rec_tbl, flow_tbl)
  r <- reg[reg$species_code == sp & reg$stage == stage, , drop = FALSE]
  val <- function(part) {
    v <- r$value[r$link_parameter == paste0(stage, part)]
    if (length(v) != 1L) stop(reg_path, " has no single ", sp, " ", stage, part, " row", call. = FALSE)
    as.numeric(v)
  }
  g <- val("_gradient_max")
  w <- val("_channel_width_min")
  m <- val("_mad_min")
  # the register's own start must be on the table's grid
  d <- departures_from(tune, g, w, m)
  if (sum(d$dep == 0L) != 1L) stop(reading, ": the register's start is ", sum(d$dep == 0L), " rules of the grid, not 1")
  pro <- tune
  pro$departures <- d$dep
  pro$departures_flow <- d$dep_flow
  rows[[length(rows) + 1L]] <- own
  rows[[length(rows) + 1L]] <- read_start(pro, reading, "register")
  say("  from the register (g <= %g, width >= %g, MAD >= %g): pick %s, flow %s.", g, w, m,
      rows[[length(rows)]]$rule_recommended, rows[[length(rows)]]$rule_recommended_flow)
}
out <- bind_rows(rows)
block("the default each start names, and where it scores", out |>
        select(reading, start, default, flow_start, default_in_region, default_ddev, default_se, dev_default))
block("the picks, at 1 and 1.96 SE", out |>
        select(reading, start, rule_recommended, recommended_ddev, recommended_se, rule_recommended_flow,
               recommended_flow_ddev, recommended_flow_se, rule_recommended_196, rule_recommended_flow_196))
block("the anchoring: parts each pick sits from the best a pick may be, and between the two starts", out |>
        select(reading, start, rule_best, best_n, rule_best_allowed, rec_moved_allowed, rec_moved_allowed_parts,
               flow_moved_allowed, flow_moved_allowed_parts, starts_apart, starts_apart_parts))
write_csv(out, path_csv, na = "")
writeLines(log_lines, path_txt)
message("Wrote ", path_csv, " and ", path_txt)
