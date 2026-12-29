# data-raw/access_gate_build.R
# ---------------------------------------------------------------------------
# #131: which visits link's access lets in on the published build, each judged without its own records, for every
# species the build models. research/access_gate.md says why, and how the tables are read.
#
# WHY / DESIGN NOTES:
#   - THE LIFTS ARE LINK'S. The published build (link 0.78.1 at 193cb8aa) predates link's table of what each lift rests
#     on (0.84.0; its rule's name from 0.93.0). So link's own lnk_barrier_overrides(evidence =), at the tag LINK_TAG,
#     makes that table here from the build's own inputs; no lift rule is written in this repo.
#   - THE INPUTS ARE THE BUILD'S, made by the build's link: its observation table (.lnk_pipeline_prep_obs_province(): each
#     record admitted by its own group's presence row, less the exclusions), its lift parameters, control and habitat
#     tables. Both links are installed from LINK_REPO into scratch libraries (LIB_DIR), never the shared one.
#   - THE RECORDS ARE HELD ON THEIR OWN. A lifted-or-not check sees only a record that flips a lift, so the build's
#     records are held to the evidence's bcfishobs_fdis_match.csv by key (or, where a reload changed it, by species, date
#     and collection), line and measure, and only records both hold are counted. That file has no Dolly Varden, which bull trout's lifts also count: those are taken as they stand.
#   - THE BARRIERS are the published schema's natural ones below any visit, per species it blocks, at the metre
#     link rounds them to. Never a USER_DEFINITE one, which link never lifts.
#   - ONE SCRATCH SCHEMA (zz_knw_access_gate), created here, refused if it is there already, and dropped on exit. The
#     published schema is only read.
#   - CHECKED AGAINST THE BUILD, both ways: every lift made here is in the published barrier_overrides, and every
#     published lift of a barrier tested here is made, or it stops. A barrier at a half metre, and no other, can be rounded
#     the other way from the build's (`rounded_apart`): link's access view joins within a metre, so it is the same lift.
#   - BARRIERS ARE LOOKED UP WHERE ACCESS IS READ (`access_measure`). A visit's access is its segment's, and a visit at a
#     barrier's foot sits on the segment that starts at the barrier, so it is judged a metre above the segment's start and
#     has that barrier below it (`at_foot`).
#   - THE BUILD'S ACCESS IS HELD TO THE BARRIERS LEFT: a visit where access is open and a barrier below is not lifted, or
#     where it is shut with none left, is a disagreement, and one stops the script.
#   - THE PUBLISHED POPULATIONS COME BACK: today's drop equals the published summary for every fitted key, or it stops.
#
# INPUT:  EVIDENCE_DIR/{visits_link,visits_species,walks}.csv, the published evidence (md5s in
#         data/tune/WCT_rear_summary.csv, which names its ledger), and its bcfishobs_fdis_match.csv (md5 below, the run archive's); BUILD_DIR/fish.rds; data/fdis_species_codes.csv, data/fdis_repeat_surveys.csv;
#         data/tune/<key>_summary.csv; LINK_REPO and FRESH_REPO, git checkouts; the database holding SCHEMA.
# OUTPUT: data/tune/access_gate/population.csv  visits and catches per species, stage, group and gate
#         data/tune/access_gate/totals.csv      the same summed over groups, with the groups holding both outcomes
#         data/tune/access_gate/slope.csv       rearing catch by slope class, below every barrier and above a lifted one
#         data/tune/access_gate/lifts.csv       what the lifts below any visit rest on, and the rearing visits let in above
#                                               one of each kind
#         data/tune/access_gate/checks.csv      the checks above, per species
#         data/tune/access_gate/wct_gate.csv    cutthroat's gate, a row per visit in range: access_gate_tune.R's input
#         data/tune/access_gate/build_run.csv   the run's record
# RUN:    EVIDENCE_DIR=<derived> BUILD_DIR=<build> LOG=scripts/logs/habitat/<yyyymmdd>_access_gate_build.txt \
#           PGSERVICE=<entry> Rscript data-raw/access_gate_build.R   (repo root; WORKERS=4)
# ---------------------------------------------------------------------------
suppressPackageStartupMessages({ library(dplyr); library(readr) })
pkgload::load_all(quiet = TRUE)
options(warn = 1)
if (!nzchar(Sys.getenv("PGCONNECT_TIMEOUT"))) Sys.setenv(PGCONNECT_TIMEOUT = "30")

schema <- Sys.getenv("SCHEMA", "fresh_default_minimal")
scratch <- "zz_knw_access_gate"
ev_dir <- Sys.getenv("EVIDENCE_DIR", "data/fdis/derived")
build_dir <- Sys.getenv("BUILD_DIR", "data/fdis/build")
link_repo <- Sys.getenv("LINK_REPO", "../link")
fresh_repo <- Sys.getenv("FRESH_REPO", "../fresh")
link_tag <- Sys.getenv("LINK_TAG", "v0.121.0")
fresh_tag <- Sys.getenv("FRESH_TAG", "v0.62.0")
lib_dir <- Sys.getenv("LIB_DIR", file.path(tempdir(), "lib"))
workers <- as.integer(Sys.getenv("WORKERS", "4"))
out_dir <- "data/tune/access_gate"
log_file <- Sys.getenv("LOG")
gates <- c("drop", "access", "day", "trip")
grad_breaks <- c(-Inf, 0.03, 0.0549, 0.0849, 0.11, 0.15, 0.20, Inf)
grad_labels <- c("0-3", "3-5.49", "5.49-8.49", "8.49-11", "11-15", "15-20", "20+")

lines_log <- character()
say <- function(...) {
  x <- gsub(path.expand("~"), "~", sprintf(...), fixed = TRUE)
  lines_log <<- c(lines_log, x)
  cat(x, sep = "\n")
}
say_table <- function(x) say("%s", utils::capture.output(print(as.data.frame(x), row.names = FALSE)))
git <- function(repo, ...) {
  out <- suppressWarnings(system2("git", c("-C", repo, ...), stdout = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(c(...), collapse = " "), " failed in ", repo, call. = FALSE)
  out
}
dirty <- git(".", "status", "--porcelain", "--", "R", "data-raw/access_gate_build.R", "research/access_gate.md",
             "data/fdis_species_codes.csv", "data/fdis_repeat_surveys.csv", shQuote("data/tune/*_summary.csv"))
if (length(dirty)) stop("commit first, so the record names the code: ", paste(dirty, collapse = "; "), call. = FALSE)
t0 <- Sys.time()
mins <- function() as.numeric(difftime(Sys.time(), t0, units = "mins"))

# ---- the published evidence, and no other -----------------------------------------
summ <- read_csv("data/tune/WCT_rear_summary.csv", show_col_types = FALSE)
f_ev <- file.path(ev_dir, paste0(c("visits_link", "visits_species", "walks"), ".csv"))
md5_ev <- paste(unname(tools::md5sum(f_ev)), collapse = ";")
if (!identical(md5_ev, summ$evidence_md5)) stop(ev_dir, " is not the published evidence", call. = FALSE)
led <- read_csv(summ$evidence_ledger, show_col_types = FALSE, col_types = cols(.default = "c"))
sha_build <- led$note[led$step == "run_link_sha"]
if (length(sha_build) != 1L || grepl(";", sha_build)) stop("the evidence's link build names several commits", call. = FALSE)
md5_fish <- unname(tools::md5sum(file.path(build_dir, "fish.rds")))
if (!identical(md5_fish, led$note[led$step == "md5_fish"])) stop(build_dir, "/fish.rds is not the ledger's", call. = FALSE)
# the published build's record match table, as the run archive holds it: it decides which records stand behind a lift
md5_match <- unname(tools::md5sum(file.path(ev_dir, "bcfishobs_fdis_match.csv")))
if (!identical(md5_match, "e39563a139d55a90fd8552bdcab9f387")) stop(ev_dir, "'s bcfishobs_fdis_match.csv is not the published build's", call. = FALSE)
pg <- function() DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
conn <- pg()
head0 <- git(".", "rev-parse", "HEAD")   # the clean commit this run is made at
rec <- knw_build_record(conn, schema, run_uid = summ$run_uid)
say("Access gate on the published build (#131), knowledge %s, %s.", substr(git(".", "rev-parse", "HEAD"), 1, 8),
    format(Sys.time(), "%Y-%m-%dT%H:%MZ", tz = "UTC"))
say("%s", rec$line)
say("Evidence %s.", md5_ev)

vl <- read_csv(f_ev[1], guess_max = 1e5, show_col_types = FALSE, progress = FALSE,
               col_types = cols(site_visit = "c", species_caught = "c", blocks_absence_of = "c", hydro_zone = "c"))
vs <- read_csv(f_ev[2], show_col_types = FALSE, progress = FALSE, guess_max = 1e5, col_types = cols(site_visit = "c"))
species <- knw_species()
species <- species[vapply(species, function(sp) any(!is.na(vl[[paste0("access_", tolower(sp))]])), logical(1))]
say("Species the build models: %s.", paste(species, collapse = ", "))
# where each visit's access is read: at its own measure, or a metre above its segment's start where that is higher
vl$access_measure <- pmax(vl$downstream_route_measure, vl$segment_downstream_m + 1, na.rm = TRUE)
# a moved visit takes its segment's watershed codes: just below a segment's start, its own are the line's below the barrier
moved <- vl$access_measure > vl$downstream_route_measure
seg <- DBI::dbGetQuery(conn, sprintf("SELECT id_segment, watershed_group_code, wscode_ltree::text AS wscode, localcode_ltree::text AS localcode
  FROM %s.streams WHERE id_segment = ANY($1::bigint[])", schema),
  params = list(paste0("{", paste(unique(vl$id_segment[moved]), collapse = ","), "}")))
seg_key <- function(x) paste(x$watershed_group_code, x$id_segment)   # an id is unique within its group
i <- match(seg_key(vl[moved, ]), seg_key(seg))
if (anyNA(i) || anyDuplicated(seg_key(seg))) stop("a moved visit's segment is not one row of ", schema, ".streams", call. = FALSE)
pts <- vl |> select(blue_line_key, downstream_route_measure = access_measure, wscode, localcode)
pts$wscode[moved] <- seg$wscode[i]
pts$localcode[moved] <- seg$localcode[i]
pts <- distinct(pts)
if (anyDuplicated(pts[, 1:2])) stop("a point has two watershed codes", call. = FALSE)

# ---- the two links, each in a scratch library -------------------------------------
lib_of <- function(ref) {
  sha <- git(link_repo, "rev-parse", paste0(ref, "^{commit}"))
  sha_f <- git(fresh_repo, "rev-parse", paste0(fresh_tag, "^{commit}"))
  lib <- file.path(lib_dir, paste(substr(sha, 1, 12), substr(sha_f, 1, 12), sep = "-"))
  done <- file.path(lib, "installed")
  if (file.exists(done)) return(list(lib = lib, sha = sha))
  dir.create(lib, recursive = TRUE, showWarnings = FALSE)
  src <- tempfile("src")
  for (p in list(c(fresh_repo, sha_f, "fresh"), c(link_repo, sha, "link"))) {
    d <- file.path(src, p[3])
    dir.create(d, recursive = TRUE)
    tar <- tempfile(fileext = ".tar")
    git(p[1], "archive", "-o", shQuote(tar), p[2])
    utils::untar(tar, exdir = d)
    st <- system2(file.path(R.home("bin"), "R"), c("CMD", "INSTALL", "--no-docs", "--no-test-load", "-l", shQuote(lib),
                                                   shQuote(d)), stdout = FALSE, stderr = FALSE)
    if (st != 0L) stop("could not install ", p[3], " at ", p[2], call. = FALSE)
  }
  file.create(done)
  list(lib = lib, sha = sha)
}
lib_build <- lib_of(sha_build)
lib_new <- lib_of(link_tag)

# ---- the scratch schema, this script's alone --------------------------------------
if (DBI::dbGetQuery(conn, "SELECT count(*)::int AS n FROM pg_namespace WHERE nspname = $1", params = list(scratch))$n) {
  stop("schema ", scratch, " is already there: another run's, or one that died. Look before dropping it", call. = FALSE)
}
invisible(DBI::dbExecute(conn, paste("CREATE SCHEMA", scratch)))
drop_scratch <- function() invisible(DBI::dbExecute(conn, paste("DROP SCHEMA IF EXISTS", scratch, "CASCADE")))

main <- function() {
  # ---- the build's inputs, by the build's own link, in a process of its own ----
  f_par <- tempfile(fileext = ".rds")
  code <- c(
    "a <- commandArgs(TRUE); .libPaths(c(a[1], .libPaths())); loadNamespace('link', lib.loc = a[1])",
    "conn <- DBI::dbConnect(RPostgres::Postgres(), bigint = 'numeric')",
    "loaded <- suppressWarnings(link::lnk_load_overrides(link::lnk_config('default')))",
    "keys <- link:::.lnk_observation_exclusion_keys(loaded)",
    "excl <- if (length(keys)) sprintf('AND o.observation_key NOT IN (%s)', paste(DBI::dbQuoteString(conn, keys), collapse = ', ')) else ''",
    "link:::.lnk_pipeline_prep_obs_province(conn, loaded, a[2], 'bcfishobs.observations', excl)",
    "w <- function(x, t) DBI::dbWriteTable(conn, DBI::Id(schema = a[2], table = t), as.data.frame(x))",
    "w(loaded$user_barriers_definite_control, 'control')",
    "w(loaded$user_habitat_classification, 'habitat')",
    "saveRDS(list(params = as.data.frame(loaded$parameters_fresh), version = as.character(packageVersion('link', lib.loc = a[1])), excluded = length(keys)), a[3])"
  )
  f_code <- tempfile(fileext = ".R")
  writeLines(code, f_code)
  if (system2(file.path(R.home("bin"), "Rscript"), shQuote(c(f_code, lib_build$lib, scratch, f_par))) != 0L) {
    stop("the build's link could not make its inputs", call. = FALSE)
  }
  par_b <- readRDS(f_par)
  if (!identical(par_b$version, led$note[led$step == "run_link_version"])) stop("link at the build's commit is ", par_b$version, call. = FALSE)
  params <- par_b$params[par_b$params$species_code %in% species, , drop = FALSE]
  if (!setequal(params$species_code, species) || anyDuplicated(params$species_code)) stop("not one lift rule per species", call. = FALSE)
  say("Inputs made by link %s (%s); lifts by link %s (%s), fresh %s. %.1f min.", par_b$version, substr(sha_build, 1, 8),
      sub("^v", "", link_tag), substr(lib_new$sha, 1, 8), sub("^v", "", fresh_tag), mins())
  say_table(params[, c("species_code", "observation_threshold", "observation_date_min", "observation_buffer_m",
                       "observation_species", "observation_control_apply")])

  # ---- the records both the database and the evidence hold ----
  held <- read_csv(file.path(ev_dir, "bcfishobs_fdis_match.csv"), show_col_types = FALSE, progress = FALSE,
                   col_types = cols_only(observation_key = "c", species_code = "c", blue_line_key = "d",
                                         downstream_route_measure = "d", observation_date = "D", fshclctn_id = "i")) |>
    distinct()
  # a reload can write one record under another key (the key hashes its life stage and activity lists as they come), so a
  # key the database no longer has is looked for by what the record is: species, line, measure, date and collection
  now <- DBI::dbGetQuery(conn, "SELECT observation_key, species_code, blue_line_key, downstream_route_measure, observation_date,
                                       source FROM bcfishobs.observations") |>
    filter(species_code %in% held$species_code) |>
    mutate(across(c(blue_line_key, downstream_route_measure), as.numeric), observation_date = as.Date(observation_date),
           fshclctn_id = .knw_fshclctn_id(source))
  lost <- held |> filter(!paste(observation_key, species_code) %in% paste(now$observation_key, now$species_code))
  rekeyed <- now |> filter(!paste(observation_key, species_code) %in% paste(held$observation_key, held$species_code)) |>
    inner_join(rename(lost, key_then = observation_key, m_then = downstream_route_measure),
               by = c("species_code", "blue_line_key", "observation_date", "fshclctn_id"), relationship = "many-to-many") |>
    filter(abs(downstream_route_measure - m_then) < 1e-6)
  gone <- lost |> filter(!observation_key %in% rekeyed$key_then)
  held <- bind_rows(held, rekeyed) |> select(observation_key, species_code, blue_line_key, downstream_route_measure) |> distinct()
  held_codes <- sort(unique(held$species_code))
  codes_lift <- sort(unique(unlist(strsplit(params$observation_species, ";", fixed = TRUE))))
  DBI::dbWriteTable(conn, DBI::Id(schema = scratch, table = "held"), as.data.frame(held))
  invisible(DBI::dbExecute(conn, sprintf("CREATE INDEX ON %s.held (observation_key)", scratch)))
  # a measure went through a CSV, so it is held within 1e-6 m
  newer <- DBI::dbGetQuery(conn, sprintf("
    SELECT o.species_code, count(*)::int AS records, count(*) FILTER (WHERE h.observation_key IS NULL)::int AS not_held
    FROM %1$s.observations_province o
    LEFT JOIN %1$s.held h ON h.observation_key = o.observation_key AND h.species_code = o.species_code
     AND h.blue_line_key = o.blue_line_key AND abs(h.downstream_route_measure - o.downstream_route_measure) < 1e-6
    WHERE o.species_code = ANY($1::text[]) GROUP BY 1 ORDER BY 1", scratch),
    params = list(paste0("{", paste(codes_lift, collapse = ","), "}")))
  newer$checked <- newer$species_code %in% held_codes
  say("Records the lifts can count, and those the evidence does not hold (left out where the evidence carries the code):")
  say_table(newer)
  rekeyed <- distinct(rekeyed, observation_key, species_code) |> filter(species_code %in% codes_lift)
  gone <- filter(gone, species_code %in% codes_lift)
  say("Of the species the lifts count, records the evidence holds under an older key, counted as the same record: %d (%s); records it holds and the database does not: %d.",
      nrow(rekeyed), paste(names(table(rekeyed$species_code)), table(rekeyed$species_code), collapse = ", "), nrow(gone))
  n_del <- DBI::dbExecute(conn, sprintf("
    DELETE FROM %1$s.observations_province o WHERE o.species_code = ANY($1::text[]) AND NOT EXISTS (
      SELECT 1 FROM %1$s.held h WHERE h.observation_key = o.observation_key AND h.species_code = o.species_code
       AND h.blue_line_key = o.blue_line_key AND abs(h.downstream_route_measure - o.downstream_route_measure) < 1e-6)",
    scratch), params = list(paste0("{", paste(intersect(codes_lift, held_codes), collapse = ","), "}")))
  invisible(DBI::dbExecute(conn, sprintf("ANALYZE %s.observations_province", scratch)))

  # ---- the natural barriers below any visit, at the metre link rounds to, per species they block ----
  DBI::dbWriteTable(conn, DBI::Id(schema = scratch, table = "pts"),
                    as.data.frame(filter(pts, !is.na(wscode), !is.na(localcode))))
  sp_sql <- paste0("'", species, "'", collapse = ", ")
  # the walk over the schema's 7 million barriers is made once, in slices of the points on connections of their own;
  # what lies below a visit is kept as the scratch schema's `barriers`, which the lifts and the gate then read
  invisible(DBI::dbExecute(conn, sprintf("CREATE TABLE %s.barriers (id_barrier text, barrier_source text,
    blocks_species text[], blue_line_key integer, downstream_route_measure double precision, wscode_ltree ltree,
    localcode_ltree ltree)", scratch)))
  cl <- parallel::makePSOCKcluster(workers)
  on.exit(parallel::stopCluster(cl), add = TRUE)
  invisible(parallel::clusterApply(cl, seq_len(workers), function(i, n, scratch, schema) {
    cn <- DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
    on.exit(DBI::dbDisconnect(cn))
    DBI::dbExecute(cn, sprintf("
      INSERT INTO %1$s.barriers
      SELECT DISTINCT b.id_barrier, b.barrier_source, b.blocks_species::text[], b.blue_line_key,
             b.downstream_route_measure, b.wscode_ltree, b.localcode_ltree
      FROM (SELECT * FROM %1$s.pts WHERE mod(blue_line_key::bigint, %3$d) = %4$d) t
      -- a barrier with no watershed codes is below what lies further up its own line
      CROSS JOIN LATERAL (SELECT c.* FROM %2$s.barriers c WHERE c.wscode_ltree @> t.wscode::ltree
                          UNION ALL
                          SELECT c.* FROM %2$s.barriers c
                          WHERE c.wscode_ltree IS NULL AND c.blue_line_key = t.blue_line_key::integer) b
      WHERE b.barrier_source IN ('GRADIENT', 'FALLS', 'SUBSURFACE_FLOW', 'USER_DEFINITE')
       AND fwa_downstream(t.blue_line_key::integer, t.downstream_route_measure, t.wscode::ltree, t.localcode::ltree,
                          b.blue_line_key::integer, b.downstream_route_measure, b.wscode_ltree, b.localcode_ltree)",
      scratch, schema, n, i - 1L))
  }, n = workers, scratch = scratch, schema = schema))
  invisible(DBI::dbExecute(conn, sprintf("CREATE INDEX ON %s.barriers USING gist (wscode_ltree)", scratch)))
  invisible(DBI::dbExecute(conn, sprintf("CREATE INDEX ON %s.barriers (blue_line_key, downstream_route_measure)", scratch)))
  invisible(DBI::dbExecute(conn, sprintf("ANALYZE %s.barriers", scratch)))
  invisible(DBI::dbExecute(conn, sprintf("
    CREATE TABLE %1$s.below AS
    SELECT DISTINCT s.species_code, b.blue_line_key, round(b.downstream_route_measure) AS downstream_route_measure,
           b.wscode_ltree, b.localcode_ltree, 'blocked'::text AS label
    FROM %1$s.barriers b CROSS JOIN LATERAL unnest(b.blocks_species) s (species_code)
    WHERE b.barrier_source <> 'USER_DEFINITE' AND s.species_code IN (%2$s)", scratch, sp_sql)))
  for (sp in species) {
    invisible(DBI::dbExecute(conn, sprintf("CREATE TABLE %1$s.b_%2$s AS SELECT blue_line_key, downstream_route_measure,
      wscode_ltree, localcode_ltree, label FROM %1$s.below WHERE species_code = '%3$s'", scratch, tolower(sp), sp)))
  }
  say("Barriers below a visit made. %.1f min.", mins())

  # ---- the lifts and what each rests on, by link's own function ----
  made <- parallel::clusterApplyLB(cl, species, function(sp, lib, scratch, params) {
    .libPaths(c(lib, .libPaths()))
    loadNamespace("link", lib.loc = lib)
    cn <- DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
    on.exit(DBI::dbDisconnect(cn))
    s <- tolower(sp)
    t1 <- Sys.time()
    link::lnk_barrier_overrides(cn, barriers = paste0(scratch, ".b_", s),
                                observations = paste0(scratch, ".observations_province"),
                                habitat = paste0(scratch, ".habitat"), control = paste0(scratch, ".control"),
                                params = params[params$species_code == sp, , drop = FALSE],
                                to = paste0(scratch, ".to_", s), evidence = paste0(scratch, ".ev_", s), verbose = FALSE)
    data.frame(species_code = sp, link = as.character(utils::packageVersion("link", lib.loc = lib)),
               secs = as.numeric(difftime(Sys.time(), t1, units = "secs")))
  }, lib = lib_new$lib, scratch = scratch, params = params)
  made <- bind_rows(made)
  if (!all(made$link == sub("^v", "", link_tag))) stop("a worker ran link ", paste(unique(made$link), collapse = ", "), call. = FALSE)
  union_of <- function(prefix) paste(sprintf("SELECT * FROM %s.%s_%s", scratch, prefix, tolower(species)), collapse = " UNION ALL ")
  invisible(DBI::dbExecute(conn, sprintf("CREATE TABLE %s.barrier_overrides AS %s", scratch, union_of("to"))))
  invisible(DBI::dbExecute(conn, sprintf("CREATE TABLE %s.barrier_override_evidence AS %s", scratch, union_of("ev"))))
  invisible(DBI::dbExecute(conn, sprintf("CREATE INDEX ON %s.barrier_override_evidence (species_code, blue_line_key)", scratch)))
  invisible(DBI::dbExecute(conn, sprintf("ANALYZE %s.barrier_override_evidence", scratch)))
  say("Lifts made on %d workers (slowest %s, %.0f s). %.1f min.", length(cl), made$species_code[which.max(made$secs)],
      max(made$secs), mins())

  # ---- held to the build's lifts, both ways ----
  both <- DBI::dbGetQuery(conn, sprintf("
    WITH tested AS (
           -- `other` is the metre a barrier at a half metre could have been rounded to instead
           SELECT s.species_code, b.blue_line_key, round(b.downstream_route_measure) AS downstream_route_measure,
                  max(CASE WHEN abs(abs(b.downstream_route_measure - round(b.downstream_route_measure)) - 0.5) < 1e-6
                      THEN floor(b.downstream_route_measure) + ceil(b.downstream_route_measure) - round(b.downstream_route_measure)
                      END) AS other
           FROM %1$s.barriers b CROSS JOIN LATERAL unnest(b.blocks_species) s (species_code)
           WHERE b.barrier_source <> 'USER_DEFINITE' AND s.species_code IN (%3$s) GROUP BY 1, 2, 3),
         mine AS (SELECT DISTINCT species_code, blue_line_key, downstream_route_measure FROM %1$s.barrier_overrides),
         pub AS (SELECT DISTINCT species_code, blue_line_key, downstream_route_measure FROM %2$s.barrier_overrides)
    SELECT species_code, count(*)::int AS barriers_tested, count(*) FILTER (WHERE here)::int AS lifted,
           count(*) FILTER (WHERE pub)::int AS lifted_published,
           count(*) FILTER (WHERE here AND pub AND NOT pub_same)::int AS rounded_apart,
           count(*) FILTER (WHERE here AND NOT pub)::int AS only_here,
           count(*) FILTER (WHERE pub AND NOT here)::int AS only_published
    FROM (SELECT t.species_code, m.blue_line_key IS NOT NULL AS here, p.blue_line_key IS NOT NULL AS pub_same,
                 p.blue_line_key IS NOT NULL OR q.blue_line_key IS NOT NULL AS pub
          FROM tested t
          LEFT JOIN mine m USING (species_code, blue_line_key, downstream_route_measure)
          LEFT JOIN pub p USING (species_code, blue_line_key, downstream_route_measure)
          LEFT JOIN pub q ON q.species_code = t.species_code AND q.blue_line_key = t.blue_line_key
           AND q.downstream_route_measure = t.other) x
    GROUP BY 1 ORDER BY 1", scratch, schema, sp_sql))
  say("Lifts of the barriers tested, made here against the published build's:")
  say_table(both)
  if (any(both$only_here > 0 | both$only_published > 0)) stop("the lifts are not the published build's", call. = FALSE)

  # ---- the gate ----
  lifts <- knw_link_lifts(conn, pts, species, scratch, observations = paste0(scratch, ".observations_province"))
  say("Read %d point, species and lifted barrier rows and %d evidence rows on %d records. %.1f min.",
      nrow(lifts$lifted), nrow(lifts$evidence), nrow(lifts$records), mins())
  repeats <- read_csv("data/fdis_repeat_surveys.csv", show_col_types = FALSE, col_types = cols(.default = "c"))
  gate <- lapply(c(trip = "trip", day = "day"), function(how) {
    knw_access_gate(vl, lifts, species, independent = how, repeats = repeats)
  })
  gate_plain <- knw_access_gate(vl, lifts, species)   # what counting a survey's copies as one survey changes
  say("Gates made. %.1f min.", mins())

  # ---- the segments that start at a barrier ----
  # a visit at a barrier's foot, or up to 5 m below a segment's start, is placed on the segment above it
  DBI::dbWriteTable(conn, DBI::Id(schema = scratch, table = "seg_start"),
                    as.data.frame(distinct(vl, blue_line_key, segment_downstream_m)))
  at_start <- DBI::dbGetQuery(conn, sprintf("
    SELECT DISTINCT t.blue_line_key, t.segment_downstream_m, s.species_code
    FROM %1$s.seg_start t
    JOIN %2$s.barriers b ON b.blue_line_key = t.blue_line_key::integer
     AND b.downstream_route_measure BETWEEN t.segment_downstream_m - 1 AND t.segment_downstream_m + 1
     AND b.barrier_source IN ('GRADIENT', 'FALLS', 'SUBSURFACE_FLOW', 'USER_DEFINITE')
    CROSS JOIN LATERAL unnest(b.blocks_species::text[]) s (species_code)
    WHERE s.species_code IN (%3$s)", scratch, schema, sp_sql))
  list(both = both, lifts = lifts, gate = gate, gate_plain = gate_plain, newer = newer, n_rekeyed = nrow(rekeyed), n_gone = nrow(gone), n_del = n_del, params = params,
       excluded = par_b$excluded, at_start = at_start)
}
r <- tryCatch(main(), finally = drop_scratch())
left <- DBI::dbGetQuery(conn, "SELECT count(*)::int AS n FROM pg_namespace WHERE nspname = $1", params = list(scratch))$n
if (left) stop("schema ", scratch, " is still there", call. = FALSE)
DBI::dbDisconnect(conn)

# ---- the build's access against the barriers left, per species --------------------
acc_of <- function(sp) vl[[paste0("access_", tolower(sp))]]
checks <- bind_rows(lapply(species, function(sp) {
  g <- r$gate$trip[r$gate$trip$species_code == sp, ]
  acc <- acc_of(sp)
  in_net <- !is.na(acc) & acc != -9 & !is.na(vl$wscode) & !is.na(vl$localcode)
  at <- function(x) paste(vl$blue_line_key, vl$access_measure) %in%
    with(x[x$species_code == sp, ], paste(blue_line_key, downstream_route_measure))
  bar <- at(r$lifts$barred)
  any_dn <- bar | at(r$lifts$lifted)
  starts <- paste(vl$blue_line_key, vl$segment_downstream_m) %in%
    with(r$at_start[r$at_start$species_code == sp, ], paste(blue_line_key, segment_downstream_m))
  foot <- in_net & starts & vl$downstream_route_measure < vl$access_measure
  tibble(species_code = sp, visits = sum(in_net),
         open_but_barred = sum(in_net & acc > 0 & bar), shut_but_lifted = sum(in_net & acc <= 0 & any_dn & !bar),
         shut_no_barrier = sum(in_net & acc <= 0 & !any_dn), at_foot = sum(foot),
         at_foot_let_in = sum(foot & g$keep), no_evidence = sum(g$why == "no_evidence"))
})) |> mutate(disagree_share = (open_but_barred + shut_but_lifted + shut_no_barrier) / visits) |>
  left_join(r$both, by = "species_code")
say("The build's access against the barriers left below each visit:")
say_table(mutate(checks[, 1:9], disagree_share = round(disagree_share, 5)))

# ---- each key's population behind each gate ---------------------------------------
fm <- formals(knw_tune_run)
base <- .tune_base(vl, eval(fm$edge_stream), eval(fm$area_range))
codes <- read_csv("data/fdis_species_codes.csv", col_types = cols(.default = "c"), na = "")
fish <- readRDS(file.path(build_dir, "fish.rds"))
spawner <- knw_spawner_evidence(fish, vl |> inner_join(vs |> filter(species_code == "BT") |> select(site_visit, pooling),
                                                       by = "site_visit") |> select(site_visit, month, pooling), codes)
access_only <- mutate(r$gate$trip, keep = why != "blocked")
gate_of <- list(drop = NULL, access = access_only, day = r$gate$day, trip = r$gate$trip)
keys <- bind_rows(tibble(species_code = species, stage = "rear"),
                  tibble(species_code = intersect(species, spawner$species_code), stage = "spawn"))
pop_of <- function(sp, stage, g) {
  p <- .tune_population(base, vs, sp, stage, spawner, gate_of[[g]])
  tibble(site_visit = p$d$site_visit, group = as.character(p$d$wsg), caught = p$d[[p$resp]] == 1L)
}
pops <- lapply(seq_len(nrow(keys)), function(i) {
  stats::setNames(lapply(gates, function(g) pop_of(keys$species_code[i], keys$stage[i], g)), gates)
})
population <- bind_rows(lapply(seq_len(nrow(keys)), function(i) bind_rows(lapply(gates, function(g) {
  p <- pops[[i]][[g]]
  d0 <- pops[[i]]$drop
  out <- union(d0$group, p$group)
  tibble(species_code = keys$species_code[i], stage = keys$stage[i], gate = g, watershed_group_code = sort(out, method = "radix")) |>
    mutate(visits = as.integer(table(factor(p$group, watershed_group_code))),
           caught = as.integer(table(factor(p$group[p$caught], watershed_group_code))),
           let_in = as.integer(table(factor(p$group[!p$site_visit %in% d0$site_visit], watershed_group_code))),
           let_in_caught = as.integer(table(factor(p$group[!p$site_visit %in% d0$site_visit & p$caught], watershed_group_code))),
           left_out = as.integer(table(factor(d0$group[!d0$site_visit %in% p$site_visit], watershed_group_code))),
           left_out_caught = as.integer(table(factor(d0$group[!d0$site_visit %in% p$site_visit & d0$caught], watershed_group_code))))
}))))
totals <- population |> group_by(species_code, stage, gate = factor(gate, gates)) |>
  summarise(across(visits:left_out_caught, sum), groups = sum(visits > 0), .groups = "drop")
both_out <- population |> group_by(species_code, stage, gate = factor(gate, gates)) |>
  summarise(groups_both = sum(caught > 0 & caught < visits), groups = sum(visits > 0), .groups = "drop")
totals <- totals |> select(-groups) |> left_join(both_out, by = c("species_code", "stage", "gate"))
say("Each key's visits, catches and groups with both outcomes, behind each gate:")
say_table(totals)

# today's drop is the published population
for (k in list.files("data/tune", "^[A-Z]+_(rear|spawn)_summary\\.csv$", full.names = TRUE)) {
  s <- read_csv(k, show_col_types = FALSE)
  if (is.na(s$groups_both)) next
  m <- totals[totals$species_code == s$species_code & totals$stage == s$stage & totals$gate == "drop", ]
  if (nrow(m) != 1L || m$visits != s$visits_in || m$caught != s$detections || m$groups != s$groups || m$groups_both != s$groups_both) {
    stop(basename(k), ": today's drop does not give the published population back", call. = FALSE)
  }
  say("Today's drop is the published population of %s %s: %d visits, %d caught, %d groups, %d with both.", s$species_code,
      s$stage, m$visits, m$caught, m$groups, m$groups_both)
}

# ---- what counting a survey's copies as one survey changes ------------------------
moved <- r$gate_plain$keep != r$gate$trip$keep
say("Counting a survey's copies as one survey leaves out %d more visit and species pairs (%s).", sum(moved),
    paste(names(table(r$gate$trip$species_code[moved])), table(r$gate$trip$species_code[moved]), collapse = ", "))

# ---- slope, below every barrier and above a lifted one, by group ------------------
slope <- bind_rows(lapply(species, function(sp) {
  g <- r$gate$trip[r$gate$trip$species_code == sp, ]
  p <- .tune_population(base, vs, sp, "rear", gate = g)$d
  p$above <- ifelse(g$n_lifted[match(p$site_visit, g$site_visit)] > 0, "above_lifted", "below_all")
  p$slope_pct <- cut(p$segment_gradient, grad_breaks, labels = grad_labels)
  p |> filter(!is.na(slope_pct)) |> group_by(watershed_group_code, position = above, slope_pct) |>
    summarise(visits = n(), caught = sum(U), streams = n_distinct(blue_line_key),
              streams_caught = n_distinct(blue_line_key[U == 1L]), .groups = "drop") |>
    mutate(species_code = sp, .before = 1)
}))
say("Westslope cutthroat caught by slope, summed over the groups:")
say_table(slope |> filter(species_code == "WCT") |> group_by(position, slope_pct) |>
            summarise(groups = n(), across(visits:streams_caught, sum), .groups = "drop") |>
            mutate(share = round(caught / visits, 3)))

# ---- what the lifts below any visit rest on ----------------------------------------
lift_kind <- r$lifts$evidence |>
  left_join(select(r$lifts$records, evidence_key, source), by = "evidence_key") |>
  group_by(species_code, lift_blue_line_key, lift_measure) |>
  summarise(records = n_distinct(evidence_key[evidence == "observation"]), habitat = any(evidence == "habitat"),
            stocked_only = !habitat & all(grepl("^Releases", source[evidence == "observation"])), .groups = "drop") |>
  mutate(one_record = records == 1L & !habitat, habitat_only = records == 0L)
lifts_tab <- bind_rows(lapply(species, function(sp) {
  g <- r$gate$trip[r$gate$trip$species_code == sp & r$gate$trip$why == "lifted_independent", ]
  p <- .tune_population(base, vs, sp, "rear", gate = r$gate$trip[r$gate$trip$species_code == sp, ])$d
  p <- p[p$site_visit %in% g$site_visit, ]
  dn <- r$lifts$lifted |> filter(species_code == sp) |>
    inner_join(lift_kind |> filter(species_code == sp) |> select(-species_code),
               by = c(barrier_blue_line_key = "lift_blue_line_key", "lift_measure"))
  key_p <- paste(p$blue_line_key, vl$access_measure[match(p$site_visit, vl$site_visit)])
  has <- function(col) key_p %in% paste(dn$blue_line_key, dn$downstream_route_measure)[dn[[col]]]
  k <- lift_kind[lift_kind$species_code == sp, ]
  bind_rows(lapply(c("one_record", "stocked_only", "habitat_only"), function(col) {
    tibble(species_code = sp, rests_on = col, lifts = sum(k[[col]]), lifts_all = nrow(k),
           visits_above_one = sum(has(col)), caught_above_one = sum(p$U[has(col)]), visits_above_lifted = nrow(p))
  }))
}))
say("What the lifts rest on, and the rearing visits let in with one such lift below them:")
say_table(lifts_tab)

# ---- cutthroat's gate, for the tuning ----------------------------------------------
wct_in <- vs$site_visit[vs$species_code == "WCT" & vs$in_range %in% TRUE]
wct <- r$gate$trip |> filter(species_code == "WCT", site_visit %in% wct_in) |>
  left_join(select(filter(r$gate$day, species_code == "WCT"), site_visit, keep_day = keep), by = "site_visit") |>
  arrange(site_visit)
say("Cutthroat's gate on %d visits in range: %s.", nrow(wct),
    paste(names(table(wct$why)), table(wct$why), collapse = ", "))

# ---- the stops -------------------------------------------------------------------
bad <- checks$species_code[checks$disagree_share > 0]
if (length(bad)) stop("the barriers left disagree with the build's access: ", paste(bad, collapse = ", "), call. = FALSE)

dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)
w <- function(x, f) write_csv(x, file.path(out_dir, f), na = "")
w(population, "population.csv")
w(totals, "totals.csv")
w(slope, "slope.csv")
w(lifts_tab, "lifts.csv")
w(mutate(checks, disagree_share = signif(disagree_share, 6)), "checks.csv")
w(wct, "wct_gate.csv")
w(tibble(head = head0, schema = schema, run_uid = summ$run_uid, evidence_md5 = md5_ev,
         match_md5 = md5_match, wct_gate_md5 = unname(tools::md5sum(file.path(out_dir, "wct_gate.csv"))),
         link_build = sha_build, link_lifts = link_tag, link_lifts_sha = lib_new$sha, fresh_lifts = fresh_tag,
         records_left_out = r$n_del, records_rekeyed = r$n_rekeyed, records_gone = r$n_gone, records_excluded_by_link = r$excluded,
         records_unchecked = paste(r$newer$species_code[!r$newer$checked], collapse = ";"),
         repeats_md5 = unname(tools::md5sum("data/fdis_repeat_surveys.csv"))), "build_run.csv")
say("Wrote %s. %.1f min in all.", out_dir, mins())
if (nzchar(log_file)) writeLines(lines_log, log_file)
