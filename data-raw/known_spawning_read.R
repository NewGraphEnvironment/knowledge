# data-raw/known_spawning_read.R
# ---------------------------------------------------------------------------
# #323 Phase 1: bcfishpass's known chinook spawning reaches, where they come from, and where they fall on link's
# minimal network, with no rule applied.
#
# WHY / DESIGN NOTES:
#   - ONE COMMIT. The known-habitat file and the species-presence table are read over HTTPS at the bcfishpass commit
#     #276 pinned (`data-raw/parameter_sets_read.R`), never tracked: only aggregates by group and source are written
#     (open decision 3, answered (a)). link's copies are read at the commit the minimal build was made with, from the
#     link repository at LINK_REPO, and recorded as identical to bcfishpass's or not.
#   - THE RESPONSE. A row is spawning (1), not spawning (-1) or neither; the chinook cross-tab of spawning by rearing
#     must be the one measured when the plan was drawn, or the script stops: the file moved under the pin, or the read
#     is wrong.
#   - LINES AND POINTS. A line source is read as length, merged within the source and, for `all_lines`, across every
#     line source, so overlapping reaches count once. A point source (bcfishpass made each point a 100 m stub along one
#     line, bcfishpass#380) is counted once, in the segment holding its stub's midpoint (`.ks_source_class()`).
#   - WHERE THEY FALL. On `fresh_default_minimal` (the published network since 2026-11-13), each segment's branch is
#     read as both spawning SQLs read the network (`.ks_branch()`: connector, river polygon, stream line in no
#     waterbody, lake, wetland, other) and its access as link's grade gates it (`accessible AND access_ch > 0`). A
#     reach's length on no segment, and a point on no segment, is `no_segment` (access `none`) in the reach's own
#     group; otherwise
#     length and points sit in the segment's group.
#
# INPUT:  bcfishpass at `bfp_sha` over HTTPS; link at the build's commit (LINK_REPO, default ../link); the database
#         holding fresh_default_minimal run `run_minimal` (PG* or PGSERVICE)
# OUTPUT: data/tune/parameter_sets/ch_spawn_known.csv     group x source x kind x branch x access: km (lines) and n
#                                                         (points), with the reaches' own counts
#         data/tune/parameter_sets/ch_spawn_presence.csv  group: bcfishpass's and link's presence, known rows
#         scripts/logs/habitat/<yyyymmdd>_known_spawning_read.txt
# RUN:    PGSERVICE=<entry> Rscript data-raw/known_spawning_read.R   (repo root)
# ---------------------------------------------------------------------------
pkgload::load_all(quiet = TRUE)
options(warn = 1)
if (!nzchar(Sys.getenv("PGCONNECT_TIMEOUT"))) Sys.setenv(PGCONNECT_TIMEOUT = "30")

bfp_sha <- "7bafb952c2602efc51bf86b5176ee063e3f14054"
bfp_raw <- paste0("https://raw.githubusercontent.com/smnorris/bcfishpass/", bfp_sha)
schema <- "fresh_default_minimal"
run_minimal <- "20261102_203300-60ab009d"
link_repo <- Sys.getenv("LINK_REPO", "../link")
out_dir <- "data/tune/parameter_sets"
log_path <- file.path("scripts/logs/habitat", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"),
                                                     "_known_spawning_read.txt"))
fs::dir_create(dirname(log_path))
log_con <- file(log_path, open = "wt")
say <- function(...) {
  l <- sprintf(...)
  cat(l, "\n", sep = "")
  writeLines(l, log_con)
}

fetch <- function(path) {
  f <- tempfile(fileext = ".csv")
  r <- curl::curl_fetch_disk(paste(bfp_raw, path, sep = "/"), f)
  if (r$status_code != 200L) stop("HTTP ", r$status_code, " for ", path, " at ", bfp_sha, call. = FALSE)
  f
}
read_csv0 <- function(f) utils::read.csv(f, stringsAsFactors = FALSE, na.strings = "", colClasses = "character")

# ---- the database: the published minimal build, on its own host ----
conn <- DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
say("%s", knw_db_latency_check(conn, remote = Sys.getenv("REMOTE") %in% c("1", "TRUE", "true"))$line)
rec <- knw_build_record(conn, schema, run_uid = run_minimal)
say("%s", rec$line)
link_sha <- unique(DBI::dbGetQuery(conn, sprintf("SELECT DISTINCT link_sha FROM %s.log_recompute WHERE run_uid = $1",
                                                 schema), params = list(run_minimal))$link_sha)
if (length(link_sha) != 1L) stop("the build names ", length(link_sha), " link commits", call. = FALSE)

# ---- the files, at the pin, and link's copies at the build's commit ----
f_uhc <- fetch("data/user_habitat_classification.csv")
f_pres <- fetch("data/wsg_species_presence.csv")
link_show <- function(path) {
  f <- tempfile(fileext = ".csv")
  st <- system2("git", c("-C", link_repo, "show", sprintf("%s:inst/extdata/configs/default/overrides/%s", link_sha,
                                                          path)), stdout = f)
  if (!identical(st, 0L) || file.size(f) == 0) stop("could not read link's ", path, " at ", link_sha, call. = FALSE)
  f
}
f_uhc_link <- link_show("user_habitat_classification.csv")
f_pres_link <- link_show("wsg_species_presence.csv")
md5 <- function(f) unname(tools::md5sum(f))
uhc_same <- identical(md5(f_uhc), md5(f_uhc_link))
say("bcfishpass %s; link %s (the build's); known-habitat file md5 %s, link's copy %s", bfp_sha, link_sha, md5(f_uhc),
    if (uhc_same) "identical" else paste("differs:", md5(f_uhc_link)))

uhc <- read_csv0(f_uhc)
uhc <- uhc[uhc$species_code == "CH", , drop = FALSE]
for (k in c("blue_line_key", "downstream_route_measure", "upstream_route_measure")) uhc[[k]] <- as.numeric(uhc[[k]])
for (k in c("spawning", "rearing")) uhc[[k]] <- as.integer(uhc[[k]])
xt <- table(spawning = addNA(factor(uhc$spawning, c(-1, 1))), rearing = addNA(factor(uhc$rearing, c(-1, 1))))
want <- c("1|NA" = 1892, "1|1" = 1, "-1|-1" = 19, "-1|NA" = 3, "NA|1" = 23, "NA|-1" = 11)
got <- vapply(names(want), function(n) {
  p <- suppressWarnings(as.integer(strsplit(n, "|", fixed = TRUE)[[1]]))
  sum(uhc$spawning %in% p[1] & uhc$rearing %in% p[2])
}, numeric(1))
spawn_groups <- sort(unique(uhc$watershed_group_code[uhc$spawning %in% 1L]))
if (!identical(unname(got), unname(want)) || sum(got) != nrow(uhc) || length(spawn_groups) != 125L) {
  print(xt)
  stop("the chinook rows are not the ones the plan was drawn on (cross-tab or 125 spawning groups)", call. = FALSE)
}
say("chinook rows %d in %d groups; spawning in %d groups; cross-tab as planned", nrow(uhc),
    length(unique(uhc$watershed_group_code)), length(spawn_groups))
uhc <- cbind(uhc, .ks_source_class(uhc$source))
uhc$value <- ifelse(uhc$spawning %in% 1L, "spawning", ifelse(uhc$spawning %in% -1L, "not_spawning", "neither"))
uhc <- uhc[uhc$value != "neither", , drop = FALSE]

# ---- presence: bcfishpass's table and link's, side by side ----
pres <- read_csv0(f_pres)
pres_link <- read_csv0(f_pres_link)
grp_all <- sort(unique(c(pres$watershed_group_code, pres_link$watershed_group_code)))
ch_on <- function(p, g) p$ch[match(g, p$watershed_group_code)] %in% c("t", "true", "TRUE")
presence <- data.frame(
  watershed_group_code = grp_all,
  bcfishpass_ch = ch_on(pres, grp_all),
  link_ch = ch_on(pres_link, grp_all),
  known_spawning_rows = as.integer(table(factor(uhc$watershed_group_code[uhc$value == "spawning"], grp_all))),
  known_not_spawning_rows = as.integer(table(factor(uhc$watershed_group_code[uhc$value == "not_spawning"], grp_all)))
)
miss_grp <- setdiff(unique(uhc$watershed_group_code), grp_all)
if (length(miss_grp)) stop("known reaches in groups neither presence table lists: ", toString(miss_grp), call. = FALSE)
presence <- presence[presence$bcfishpass_ch | presence$link_ch | presence$known_spawning_rows > 0 |
                       presence$known_not_spawning_rows > 0, , drop = FALSE]
dis <- presence[presence$bcfishpass_ch != presence$link_ch, , drop = FALSE]
say("presence: bcfishpass marks chinook in %d groups, link in %d; they disagree in %d (%s)",
    sum(presence$bcfishpass_ch), sum(presence$link_ch), nrow(dis),
    paste(sprintf("%s bcfishpass %s link %s", dis$watershed_group_code, dis$bcfishpass_ch, dis$link_ch),
          collapse = "; "))
sp <- presence[presence$known_spawning_rows > 0, , drop = FALSE]
say("spawning groups bcfishpass marks absent: %s", toString(sp$watershed_group_code[!sp$bcfishpass_ch]))
say("spawning groups link marks absent: %s", toString(sp$watershed_group_code[!sp$link_ch]))

# ---- the segments on the reaches' lines ----
blk <- unique(uhc$blue_line_key)
seg <- DBI::dbGetQuery(conn, sprintf("
  SELECT s.id_segment, s.watershed_group_code, s.blue_line_key, s.downstream_route_measure,
         s.upstream_route_measure, s.edge_type, wb.waterbody_type,
         (h.accessible IS TRUE AND a.access_ch > 0) AS accessible
  FROM %1$s.streams s
  LEFT JOIN %1$s.streams_access a ON a.id_segment = s.id_segment AND a.watershed_group_code = s.watershed_group_code
  LEFT JOIN %1$s.streams_habitat_ch h ON h.id_segment = s.id_segment AND h.watershed_group_code = s.watershed_group_code
  LEFT JOIN whse_basemapping.fwa_waterbodies wb ON wb.waterbody_key = s.waterbody_key
  WHERE s.blue_line_key = ANY($1::bigint[])
  ORDER BY s.blue_line_key, s.downstream_route_measure, s.id_segment", schema),
  params = list(paste0("{", paste(format(blk, scientific = FALSE, trim = TRUE), collapse = ","), "}")))
for (k in c("blue_line_key", "downstream_route_measure", "upstream_route_measure")) seg[[k]] <- as.numeric(seg[[k]])
seg$edge_type <- as.integer(seg$edge_type)
seg$branch <- .ks_branch(seg$edge_type, seg$waterbody_type)
seg$access <- ifelse(seg$accessible %in% TRUE, "accessible", "inaccessible")
DBI::dbDisconnect(conn)
say("segments on the reaches' %d lines: %d", length(blk), nrow(seg))

# ---- lay each source on the segments ----
rows <- list()
lay <- function(src, value, kind, r) {
  if (!nrow(r)) return(NULL)
  if (kind == "line") {
    iv <- .ks_union(r$blue_line_key, r$downstream_route_measure, r$upstream_route_measure)
    ov <- .ks_overlap(seg, iv)
    on <- ov > 0
    a <- stats::aggregate(list(km = ov[on] / 1000), seg[on, c("watershed_group_code", "branch", "access")], sum)
    # length on no segment, in the reach's group (a merged interval takes its first reach's group)
    iv_len <- (iv$to - iv$from)
    seg_len <- .ks_overlap_iv(iv, seg)
    off <- iv_len - seg_len
    iv$grp <- r$watershed_group_code[match(paste(iv$blue_line_key, iv$from),
                                           paste(r$blue_line_key, r$downstream_route_measure))]
    keep <- off > 0.001
    b <- if (any(keep)) {
      stats::aggregate(list(km = off[keep] / 1000), list(watershed_group_code = iv$grp[keep]), sum)
    } else NULL
    if (!is.null(b)) {
      b$branch <- "no_segment"
      b$access <- "none"
    }
    out <- rbind(a, b)
    out$n <- NA_integer_
  } else {
    mid <- (r$downstream_route_measure + r$upstream_route_measure) / 2
    i <- .ks_point_seg(seg, r$blue_line_key, mid)
    g <- ifelse(is.na(i), r$watershed_group_code, seg$watershed_group_code[i])
    br <- ifelse(is.na(i), "no_segment", seg$branch[i])
    ac <- ifelse(is.na(i), "none", seg$access[i])
    out <- stats::aggregate(list(n = rep(1L, nrow(r))),
                            list(watershed_group_code = g, branch = br, access = ac), sum)
    out$km <- NA_real_
  }
  out$source_class <- src
  out$value <- value
  out$kind <- kind
  out
}
# the length of each interval covered by segments (the transpose of .ks_overlap())
.ks_overlap_iv <- function(iv, seg) {
  s2 <- data.frame(blue_line_key = iv$blue_line_key, downstream_route_measure = iv$from, upstream_route_measure = iv$to)
  sv <- data.frame(blue_line_key = seg$blue_line_key, from = seg$downstream_route_measure,
                   to = seg$upstream_route_measure)
  # segments on a line can touch, never overlap by more than link's ~1 mm at a break, so a union is safe
  .ks_overlap(s2, .ks_union(sv$blue_line_key, sv$from, sv$to))
}
for (v in c("spawning", "not_spawning")) {
  for (sc in c("fiss", "psf", "other")) {
    for (kd in c("line", "point")) {
      r <- uhc[uhc$value == v & uhc$source_class == sc & uhc$kind == kd, , drop = FALSE]
      rows[[paste(v, sc, kd)]] <- lay(sc, v, kd, r)
    }
  }
  rows[[paste(v, "all line")]] <- lay("all", v, "line", uhc[uhc$value == v & uhc$kind == "line", , drop = FALSE])
}
known <- do.call(rbind, rows)
rownames(known) <- NULL
known <- known[, c("watershed_group_code", "value", "source_class", "kind", "branch", "access", "km", "n")]
known <- known[order(known$watershed_group_code, known$value, known$source_class, known$kind, known$branch,
                     known$access, method = "radix"), , drop = FALSE]
known$km <- round(known$km, 4)

# ---- the totals the findings quote ----
for (v in c("spawning", "not_spawning")) {
  for (sc in c("fiss", "psf", "other", "all")) {
    for (kd in c("line", "point")) {
      k <- known[known$value == v & known$source_class == sc & known$kind == kd, , drop = FALSE]
      if (!nrow(k)) next
      r <- uhc[uhc$value == v & (sc == "all" | uhc$source_class == sc) & uhc$kind == kd, , drop = FALSE]
      tab <- stats::aggregate(list(x = if (kd == "line") k$km else k$n),
                              list(branch = k$branch, access = k$access), sum)
      say("%s %s %ss: %d rows%s; %s", v, sc, kd, nrow(r),
          if (kd == "line") {
            sprintf(" (%.1f km as filed, before merging)", sum(r$upstream_route_measure - r$downstream_route_measure) / 1000)
          } else "",
          paste(sprintf("%s/%s %s", tab$branch, tab$access,
                                 if (kd == "line") sprintf("%.1f", tab$x) else tab$x), collapse = ", "))
    }
  }
}

utils::write.csv(known, file.path(out_dir, "ch_spawn_known.csv"), row.names = FALSE, na = "")
utils::write.csv(presence, file.path(out_dir, "ch_spawn_presence.csv"), row.names = FALSE, na = "")
say("wrote %s (%d rows) and %s (%d rows)", file.path(out_dir, "ch_spawn_known.csv"), nrow(known),
    file.path(out_dir, "ch_spawn_presence.csv"), nrow(presence))
close(log_con)
