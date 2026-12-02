# data-raw/sample_site_class_check.R
# ---------------------------------------------------------------------------
# Where the crews' and the model's gradients disagree at the stream inventory sample sites, how often does it change
# what a rule calls the segment? Issue #317, after data-raw/sample_site_gradient_check.R, whose per-site table this
# reads (no database). Its flip table counts one limit at a time; this counts the three classes a gradient puts a
# segment in for a species, by each reading:
#   habitat          the gradient is at or under the stage's limit (rearing or spawning) and under the access
#                    gradient (westslope cutthroat's published rearing limit, 25 %, is over its 20 %);
#   accessible only  over the stage's limit and under the species' access gradient;
#   over access      at or over the species' access gradient (link's parameters_fresh.csv, access_gradient_max),
#                    link's own boundary: lnk_barriers_unify() blocks a species where a gradient class is >= it, and
#                    fresh's classes start at `gradient >=`. Crews record whole percents, so many readings sit on it.
# Only the gradient is read: a rule's other parts (stream size, the near-river exception, the spawning-rearing
# connection) are left out, so "habitat" here means "passes the gradient part". "Over access" at one site is not a
# barrier: link draws a gradient barrier from where the stream's gradient over 100 m of its vertices reaches an
# access class, not from one segment's average, so it marks sites to look at, not access the model got wrong.
#
# POPULATION: the main comparison's sites (the layer's dated sites on the tuning's stream branch that are not FDIS
# visits), in groups where link modelled the species (its access_<sp> is not NA on the site's segment). The class
# table is over sites whose segment the model calls accessible to the species (access_<sp> > 0), since a segment
# below a barrier is no habitat whatever its gradient. The access table is over every site in the species' groups,
# because a segment the model reads over the access gradient is usually its own barrier and so drops out of the
# accessible set: read over the accessible sites alone, the access disagreements could only go one way.
# LIMITS: the published gradient limit where a key is tuned (data/thresholds.csv, every rearing key and bull trout
# spawning), else link's default (parameters_habitat_thresholds.csv). Readings: the published gradient (`parent`,
# the full segment's minimal parent) against the crew's (`meas`, GRADIENT / 100).
# KM: the length of the distinct full-network segments behind a cell (a segment carrying several sites counts once
# per cell), so it says how much stream the disagreements touch, not habitat km a rule would move: those need the
# rule's other parts and what lies upstream of an access change.
#
# INPUT:  data/sample_site_gradient/<yyyymmdd>_sample_site_gradient.csv (the newest; ignored, written by
#         sample_site_gradient_check.R); data/thresholds.csv; link's default parameters_fresh.csv and
#         parameters_habitat_thresholds.csv from the installed link (identical at the published build's link commit
#         193cb8a, checked 2026-12-02; their md5s are logged).
# OUTPUT: scripts/logs/habitat/<yyyymmdd>_sample_site_class_check.txt (aggregates only).
# RUN:    Rscript data-raw/sample_site_class_check.R   (repo root)
# ---------------------------------------------------------------------------
suppressMessages({ library(dplyr); library(readr); library(tidyr) })
options(warn = 1, width = 140)

csv <- sort(list.files("data/sample_site_gradient", "^[0-9]{8}_sample_site_gradient\\.csv$", full.names = TRUE),
            decreasing = TRUE)[1]
if (is.na(csv)) stop("no per-site table in data/sample_site_gradient/: run data-raw/sample_site_gradient_check.R",
                     call. = FALSE)
d <- read_csv(csv, show_col_types = FALSE, guess_max = 1e5)
main <- filter(d, stream_branch, source == "layer", !in_fdis, dated, !is.na(parent), !is.na(meas))

cfg_dir <- link::lnk_config("default")$dir
f_acc <- file.path(cfg_dir, "parameters_fresh.csv")
f_hab <- file.path(cfg_dir, "parameters_habitat_thresholds.csv")
acc <- read_csv(f_acc, show_col_types = FALSE) |> select(species_code, access_max = access_gradient_max)
hab <- read_csv(f_hab, show_col_types = FALSE) |>
  select(species_code, spawn = spawn_gradient_max, rear = rear_gradient_max) |>
  pivot_longer(c(spawn, rear), names_to = "stage", values_to = "default_limit")
thr <- read_csv("data/thresholds.csv", show_col_types = FALSE) |>
  filter(component == "gradient", !is.na(value)) |>
  transmute(species_code, stage, published = as.numeric(value), status)

species <- c("BT", "CH", "CO", "GR", "ST", "WCT")   # the species with a tuned rearing key
lim <- hab |>
  filter(species_code %in% species, !is.na(default_limit)) |>
  left_join(thr, by = c("species_code", "stage")) |>
  left_join(acc, by = "species_code") |>
  mutate(limit = coalesce(published, default_limit), source = ifelse(is.na(published), "default", status)) |>
  arrange(match(species_code, species), desc(stage))
if (anyNA(lim$access_max)) stop("no access gradient for ", paste(lim$species_code[is.na(lim$access_max)],
                                                                 collapse = ", "), call. = FALSE)

classes <- c("habitat", "accessible only", "over access")
over <- function(g, access_max) g >= access_max - 1e-9
klass <- function(g, limit, access_max) {
  factor(ifelse(over(g, access_max), classes[3], ifelse(g <= limit + 1e-9, classes[1], classes[2])),
         levels = classes)
}
# a segment id is unique within a watershed group only
km <- function(x) round(sum(x$seg_length_m[!duplicated(x[c("watershed_group_code", "id_segment")])]) / 1000, 1)

log_lines <- character()
say <- function(...) { s <- sprintf(...); log_lines <<- c(log_lines, s); message(s) }
put <- function(x) { s <- capture.output(print(as.data.frame(x), row.names = FALSE)); log_lines <<- c(log_lines, s)
                     message(paste(s, collapse = "\n")) }

say("# sample-site gradient classes: crews against the published gradient (%s)", format(Sys.time(), "%Y-%m-%d %H:%M UTC", tz = "UTC"))
say("knowledge %s; per-site table %s (md5 %s); link %s, %s md5 %s, %s md5 %s", system("git rev-parse --short HEAD",
    intern = TRUE), csv, unname(tools::md5sum(csv)), format(packageVersion("link")), basename(f_acc),
    unname(tools::md5sum(f_acc)), basename(f_hab), unname(tools::md5sum(f_hab)))
say("Main sites with both readings: %d.", nrow(main))
say("")
say("## limits (fraction): the stage's gradient limit (published where tuned, else link's default) and the access gradient")
put(transmute(lim, species_code, stage, limit, source, access_max))

summ <- list(); acc_rows <- list()
for (i in seq_len(nrow(lim))) {
  sp <- lim$species_code[i]; st <- lim$stage[i]
  ac <- paste0("access_", tolower(sp))
  pop <- main[!is.na(main[[ac]]), , drop = FALSE]
  a <- pop[pop[[ac]] > 0, , drop = FALSE]
  a$model <- klass(a$parent, lim$limit[i], lim$access_max[i])
  a$crew <- klass(a$meas, lim$limit[i], lim$access_max[i])
  say("")
  say("## %s %s: limit %s (%s), access %s; %d sites on segments the model calls accessible (%s km), of %d in its groups",
      sp, st, lim$limit[i], lim$source[i], lim$access_max[i], nrow(a), km(a), nrow(pop))
  say("rows: the published gradient's class; columns: the crew's; cells: sites (km of distinct segments)")
  tab <- a |> count(model, crew, .drop = FALSE) |>
    left_join(a |> group_by(model, crew, .drop = FALSE) |> group_modify(~ tibble(km = km(.x))) |> ungroup(),
              by = c("model", "crew")) |>
    mutate(cell = sprintf("%d (%.1f)", n, coalesce(km, 0))) |>
    select(model, crew, cell) |> pivot_wider(names_from = crew, values_from = cell)
  put(tab)
  agree <- a$model == a$crew
  hab_m <- a$model == "habitat"; hab_c <- a$crew == "habitat"
  over_m <- a$model == "over access"; over_c <- a$crew == "over access"
  summ[[i]] <- tibble(species_code = sp, stage = st, limit = lim$limit[i], access_max = lim$access_max[i],
    sites = nrow(a), same_class_pct = round(100 * mean(agree), 1),
    habitat_model_only = sum(hab_m & !hab_c), habitat_crew_only = sum(hab_c & !hab_m),
    habitat_change_pct = round(100 * mean(hab_m != hab_c), 1),
    habitat_change_km = km(a[hab_m != hab_c, ]),
    over_access_model_only = sum(over_m & !over_c), over_access_crew_only = sum(over_c & !over_m),
    over_access_change_pct = round(100 * mean(over_m != over_c), 1))
  if (st == "rear") {   # the access side depends on the species, not the stage: once per species
    mo <- over(pop$parent, lim$access_max[i])
    co <- over(pop$meas, lim$access_max[i])
    blocked <- pop[[ac]] == 0
    acc_rows[[sp]] <- tibble(species_code = sp, access_max = lim$access_max[i], sites = nrow(pop),
      blocked_pct = round(100 * mean(blocked), 1), both_under = sum(!mo & !co), both_over = sum(mo & co),
      model_over_only = sum(mo & !co), crew_over_only = sum(co & !mo),
      change_pct = round(100 * mean(mo != co), 1), change_km = km(pop[mo != co, ]),
      model_over_only_blocked_pct = round(100 * mean(blocked[mo & !co]), 1),
      crew_over_only_accessible_pct = round(100 * mean(!blocked[co & !mo]), 1))
  }
}
say("")
say("## summary: sites on segments the model calls accessible; a habitat change is a site whose class moves into or out")
say("## of habitat between the two readings, an over-access change one that moves into or out of over access")
put(bind_rows(summ))
say("")
say("## the access side, every site in the species' groups: whether each reading is at or over the species' access gradient;")
say("## blocked: the model's access code on the segment is 0 (a barrier on or below it); the last two columns: of the")
say("## sites only the model reads over, the share it blocks, and of those only the crew reads over, the share it lets in")
put(bind_rows(acc_rows))

out <- file.path("scripts/logs/habitat", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_sample_site_class_check.txt"))
writeLines(log_lines, out)
message("Written ", out)
