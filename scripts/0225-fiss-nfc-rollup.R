# scripts/0225-fiss-nfc-rollup.R
# ---------------------------------------------------------------------------
# The no-fish-captured sites of every group 0220 has parsed, in one layer, and the groups that layer covers. Issue #17,
# #248.
#
# WHY / DESIGN NOTES:
#   - 0220 writes one group at a time, so a cross-group layer is rebuilt here over every group, never from inside it.
#   - data/nfc.gpkg (layer nfc) holds the placeable no-fish sites: the rows of each group's fiss_sites_<wsg>.gpkg with
#     nfc TRUE, every column kept. The per-group files keep every site with its flag. No fish caught: a site whose only
#     fish were seen is one (nfc_source "seen"), and fish_seen marks where fish were seen, for a reader taking the
#     layer as absence (#403).
#   - data/nfc_coverage.gpkg (layer nfc_coverage) is one polygon per group, with that group's counts, so a place with no
#     no-fish point reads as "no workbook parsed here" or "parsed, none placed" rather than as fish being present. The
#     counts that are not "_mapped" cover every site in the group's workbooks, wherever it lies: a submission spans
#     several groups, and a site missing or malformed coordinates cannot be placed at all.
#   - A group missing a fully passing 0220 reconcile stops the run: dropping it would remove it from the coverage layer,
#     which is exactly the absence-read-as-evidence failure the layer exists to prevent.
#   - knowledge_commit on both layers is the last commit touching this script or any file it reads, not HEAD, so an
#     unrelated commit does not change the files. The files are committed after the run, so the commit a raw URL names
#     holds them and has the stamp as an ancestor. The run refuses uncommitted or untracked changes to any of them.
#   - Same bytes from two runs at one commit, on one sf/GDAL/SQLite build and one database: rows sorted, the GeoPackages
#     rewritten whole, and GDAL's OGR_CURRENT_DATE set to the stamped commit's date, which pins
#     gpkg_contents.last_change. The coverage polygons come from the database, outside the stamp; polygon_source names
#     it, and any fwapg load of the same Freshwater Atlas gives the same watershed groups.
#
# INPUT:  data/<wsg>/fiss_xls_manifest.csv (which groups), and for each group from 0220: fiss_xls_reconcile.csv,
#         fiss_xls_fetch_log.csv, fiss_sites_<wsg>_all.csv, fiss_sites_<wsg>.csv and fiss_sites_<wsg>.gpkg (absent
#         when nothing placed). Watershed-group polygons from the fwapg database the PG* environment variables name;
#         unreachable -> stop().
# OUTPUT: data/nfc.gpkg            layer nfc, BC Albers: placeable no-fish sites, watershed_group_code, knowledge_commit
#         data/nfc_coverage.gpkg   layer nfc_coverage, BC Albers: one polygon per group with its counts, area_km2,
#                                  polygon_source (the database) and knowledge_commit
# RUN:    Rscript scripts/0225-fiss-nfc-rollup.R   (repo root, after 0220 for every group, committed)
# ---------------------------------------------------------------------------
suppressMessages({
  library(dplyr); library(readr); library(sf); library(DBI); library(RPostgres)
})
sf::sf_use_s2(FALSE)

script <- "scripts/0225-fiss-nfc-rollup.R"
stopifnot("run from the repo root" = file.exists(script))

# ---- groups and inputs --------------------------------------------------------
wsgs <- sort(basename(dirname(Sys.glob("data/*/fiss_xls_manifest.csv"))))
stopifnot("no data/<wsg>/fiss_xls_manifest.csv found" = length(wsgs) > 0)
path <- function(w, f) file.path("data", w, if (grepl("%s", f, fixed = TRUE)) sprintf(f, w) else f)
# what 0225 reads, as git pathspecs rather than the files present now, so a tracked input deleted from the tree (a
# GeoPackage 0220 removed, a group's manifest) or removed in a commit is still seen by the dirty check and the stamp
inputs <- c("data/*/fiss_xls_manifest.csv", "data/*/fiss_xls_reconcile.csv", "data/*/fiss_xls_fetch_log.csv",
            "data/*/fiss_sites_*")

# ---- the stamp: the commit whose code and inputs build these files -------------
git <- function(...) {
  # quoted: system2 goes through the shell, which would expand a pathspec glob to the files present
  out <- suppressWarnings(system2("git", shQuote(c(...)), stdout = TRUE, stderr = TRUE))
  if (!is.null(attr(out, "status")))
    stop("git ", paste(c(...), collapse = " "), " failed: ", paste(out, collapse = " "), call. = FALSE)
  out
}
# --glob-pathspecs: `*` stays inside one directory, and an inherited GIT_LITERAL_PATHSPECS or GIT_NOGLOB_PATHSPECS
# makes git refuse rather than read the patterns as literal names that match nothing
dirty <- git("--glob-pathspecs", "status", "--porcelain", "--untracked-files=all", "--", script, inputs)
if (length(dirty)) stop("uncommitted or untracked changes to files 0225 reads; commit them first:\n",
                        paste(dirty, collapse = "\n"), call. = FALSE)
stamp <- git("--glob-pathspecs", "log", "-1", "--format=%H", "--", script, inputs)
stopifnot("no commit touches 0225 or its inputs" = length(stamp) == 1 && grepl("^[0-9a-f]{40}$", stamp))
stamp_date <- withr::with_envvar(
  c(TZ = "UTC"),
  git("log", "-1", "--format=%cd", "--date=format-local:%Y-%m-%dT%H:%M:%S.000Z", stamp)
)
message(sprintf("%d groups (%s); stamp %s (%s)", length(wsgs), paste(toupper(wsgs), collapse = ", "),
                substr(stamp, 1, 12), stamp_date))

# ---- per group: refuse a failed 0220, read, count -------------------------------
rd <- function(f) read_csv(f, col_types = cols(.default = col_character()), show_col_types = FALSE)
lgl <- function(x) x %in% "TRUE"
groups <- lapply(wsgs, function(w) {
  wsg_up <- toupper(w)
  rc <- if (file.exists(path(w, "fiss_xls_reconcile.csv"))) rd(path(w, "fiss_xls_reconcile.csv")) else NULL
  # the gradient row marks a run of 0220 that writes average_gradient_percent in percent (#248); an earlier run's
  # tables hold the stored fraction under the same name
  if (is.null(rc) || !nrow(rc) || !all(rc$pass == "TRUE") || !"site_gradient_raw_outside_0_1" %in% rc$check)
    stop(wsg_up, ": 0220's reconcile is missing, has a failed check or predates #248; re-run 0220 first",
         call. = FALSE)
  rc_val <- function(k) {
    v <- rc$actual[rc$check == k]
    if (length(v) != 1) stop(wsg_up, ": reconcile row ", k, " missing", call. = FALSE)
    v
  }
  all_sites <- rd(path(w, "fiss_sites_%s_all.csv"))
  clipped   <- rd(path(w, "fiss_sites_%s.csv"))
  flog      <- rd(path(w, "fiss_xls_fetch_log.csv"))
  gpkg <- path(w, "fiss_sites_%s.gpkg")
  placed_clipped <- as.integer(strsplit(rc_val("with_coords_placed_clipped"), " / ", fixed = TRUE)[[1]])
  stopifnot(length(placed_clipped) == 3, !anyNA(placed_clipped))
  sites <- if (file.exists(gpkg)) st_read(gpkg, layer = "fiss_sites", quiet = TRUE) else NULL
  n_mapped <- if (is.null(sites)) 0L else nrow(sites)
  # each count held to a different file than the one it is taken from
  if (n_mapped != placed_clipped[3])
    stop(wsg_up, ": ", n_mapped, " sites in the GeoPackage, reconcile says ", placed_clipped[3], " clipped",
         call. = FALSE)
  if (is.null(sites) && placed_clipped[3] > 0) stop(wsg_up, ": no GeoPackage, but sites were clipped", call. = FALSE)
  nfc <- if (is.null(sites)) NULL else sites[sites$nfc %in% TRUE, ]
  n_nfc_mapped <- if (is.null(nfc)) 0L else nrow(nfc)
  # with nothing placed 0220 writes the unclipped table under the clipped name, so it is not held to the layer then
  if (!is.null(sites) && n_nfc_mapped != sum(lgl(clipped$nfc)))
    stop(wsg_up, ": ", n_nfc_mapped, " no-fish sites in the GeoPackage, ", sum(lgl(clipped$nfc)), " in fiss_sites_", w,
         ".csv", call. = FALSE)
  n_no_step2 <- sum(is.na(all_sites$nfc))
  if (n_no_step2 != as.integer(rc_val("nfc_na_no_step2")))
    stop(wsg_up, ": ", n_no_step2, " sites with no Step 2 record, reconcile says ", rc_val("nfc_na_no_step2"),
         call. = FALSE)
  counts <- tibble(
    watershed_group_code = wsg_up,
    n_workbooks    = sum(!is.na(flog$parse_path) & nzchar(flog$parse_path)),
    n_sites        = nrow(all_sites),
    n_sites_mapped = n_mapped,
    n_nfc          = sum(lgl(all_sites$nfc)),
    n_nfc_mapped   = n_nfc_mapped,
    n_no_step2     = n_no_step2)
  list(nfc = nfc, counts = counts)
})
counts <- bind_rows(lapply(groups, `[[`, "counts"))
nfc_parts <- Filter(Negate(is.null), lapply(groups, `[[`, "nfc"))
cols <- unique(lapply(nfc_parts, names))
if (length(cols) > 1) stop("the groups' fiss_sites layers carry different columns; re-run 0220 for every group",
                           call. = FALSE)
# with no group holding a placeable no-fish site the layer is empty, and the coverage layer still says so
nfc <- if (length(nfc_parts)) do.call(rbind, nfc_parts) else
  st_sf(watershed_group_code = character(), site_key = character(), geom = st_sfc(crs = 3005))
stopifnot(st_crs(nfc) == st_crs(3005), all(nfc$watershed_group_code %in% counts$watershed_group_code))
nfc <- nfc[order(nfc$watershed_group_code, nfc$site_key, method = "radix"), ]
# 0220 clips with st_intersects, so a point on a shared boundary could sit in two groups' layers
dup <- unique(nfc$site_key[duplicated(nfc$site_key)])
if (length(dup)) stop(length(dup), " site_key(s) in more than one group: ", paste(head(dup, 10), collapse = ", "),
                      call. = FALSE)
nfc$knowledge_commit <- rep(stamp, nrow(nfc))

# ---- coverage polygons -----------------------------------------------------------
conn <- tryCatch(DBI::dbConnect(RPostgres::Postgres()), error = function(e) NULL)
if (is.null(conn)) stop("The database (PG* environment variables) is not reachable: no watershed-group polygons.",
                        call. = FALSE)
polygon_source <- DBI::dbGetQuery(conn, "SELECT current_database() AS d")$d
sql <- glue::glue_sql(
  "SELECT watershed_group_code, geom FROM whse_basemapping.fwa_watershed_groups_poly
   WHERE watershed_group_code IN ({codes*}) ORDER BY watershed_group_code",
  codes = counts$watershed_group_code, .con = conn
)
poly <- sf::st_read(conn, query = sql, quiet = TRUE)
DBI::dbDisconnect(conn)
poly <- st_transform(poly, 3005)
missing_poly <- setdiff(counts$watershed_group_code, poly$watershed_group_code)
if (length(missing_poly)) stop("no watershed-group polygon for ", paste(missing_poly, collapse = ", "), call. = FALSE)
poly <- poly |>
  group_by(watershed_group_code) |>
  summarise(do_union = TRUE, .groups = "drop") |>
  st_cast("MULTIPOLYGON")
# every no-fish point in its own group's polygon, checked on the unsimplified geometry
hits <- st_intersects(nfc, poly)
inside <- vapply(seq_len(nrow(nfc)),
                 function(i) nfc$watershed_group_code[i] %in% poly$watershed_group_code[hits[[i]]], NA)
if (!all(inside)) stop(sum(!inside), " no-fish point(s) outside their own group's polygon: ",
                       paste(head(nfc$site_key[!inside], 10), collapse = ", "), call. = FALSE)
coverage <- poly |>
  mutate(area_km2 = round(as.numeric(st_area(poly)) / 1e6, 1)) |>
  inner_join(counts, by = "watershed_group_code") |>
  mutate(polygon_source = polygon_source, knowledge_commit = stamp) |>
  select(watershed_group_code, n_workbooks, n_sites, n_sites_mapped, n_nfc, n_nfc_mapped, n_no_step2, area_km2,
         polygon_source, knowledge_commit)
coverage <- coverage[order(coverage$watershed_group_code, method = "radix"), ]

# ---- write ------------------------------------------------------------------------
write_layer <- function(x, dsn, layer) {
  st_write(x, dsn, layer = layer, delete_dsn = TRUE, quiet = TRUE,
           config_options = c(OGR_CURRENT_DATE = stamp_date))
  back <- st_read(dsn, layer = layer, quiet = TRUE)
  stopifnot(nrow(back) == nrow(x), identical(back$knowledge_commit, x$knowledge_commit))
  message(sprintf("Wrote %s (%d rows, %.0f KB)", dsn, nrow(x), file.size(dsn) / 1024))
}
write_layer(nfc, "data/nfc.gpkg", "nfc")
write_layer(coverage, "data/nfc_coverage.gpkg", "nfc_coverage")
print(as.data.frame(st_drop_geometry(coverage))[, 1:8], row.names = FALSE)
