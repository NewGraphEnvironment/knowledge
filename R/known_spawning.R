# bcfishpass's known chinook spawning reaches laid on link's segments (#323)
#
# A known-habitat row is a reach of one Freshwater Atlas line, `blue_line_key` from `downstream_route_measure` to
# `upstream_route_measure`. Lines are read as lengths, merged within a source (and across sources for the all-lines
# reading) so two overlapping reaches count once; a point source (a FISS spawning point or an expert point, which
# bcfishpass made a 100 m stub along one line, bcfishpass#380) is counted once, at its stub's midpoint.

# the source class of each known-habitat row: `kind` line or point, and `source_class`
.ks_source_class <- function(source) {
  chk::chk_character(source)
  points <- c("FISS spawning points", "fish observation point", "pse_spawning_points_Chinook(PSF)",
              "Pacific Salmon Foundation; expert")
  psf_lines <- c("Pacific Salmon Foundation", "Pacific Salmon Explorer - Skeena Spawning Lines",
                 "spawning_lines_fraser(PSF)")
  kind <- ifelse(source %in% points, "point", "line")
  cls <- rep("other", length(source))
  cls[source %in% c(psf_lines, "pse_spawning_points_Chinook(PSF)", "Pacific Salmon Foundation; expert")] <- "psf"
  cls[source %in% "FISS spawning points"] <- "fiss"
  data.frame(kind = kind, source_class = cls, stringsAsFactors = FALSE)
}

# the union of intervals on each line: one row per disjoint interval, `blue_line_key`, `from`, `to`. Touching
# intervals merge; an empty or reversed interval is refused.
.ks_union <- function(blue_line_key, from, to) {
  chk::chk_numeric(from)
  chk::chk_numeric(to)
  if (length(blue_line_key) != length(from) || length(from) != length(to)) stop("lengths differ", call. = FALSE)
  if (anyNA(c(blue_line_key, from, to))) stop("a reach has a missing key or measure", call. = FALSE)
  if (any(to <= from)) stop("a reach ends at or below its start", call. = FALSE)
  if (!length(from)) return(data.frame(blue_line_key = blue_line_key[0], from = numeric(), to = numeric()))
  o <- order(blue_line_key, from, to, method = "radix")
  k <- blue_line_key[o]
  f <- from[o]
  t <- to[o]
  # running max of `to` within a line; a new interval starts where a line starts or `from` passes that max
  run <- t
  for (i in seq_along(t)[-1]) {
    if (k[i] == k[i - 1L]) run[i] <- max(run[i - 1L], t[i])
  }
  start <- c(TRUE, k[-1] != k[-length(k)] | f[-1] > run[-length(run)])
  g <- cumsum(start)
  data.frame(blue_line_key = k[start], from = f[start], to = as.numeric(tapply(run, g, max)))
}

# length of each segment inside disjoint intervals (from .ks_union()): numeric of nrow(seg), metres
.ks_overlap <- function(seg, iv) {
  chk::check_names(seg, c("blue_line_key", "downstream_route_measure", "upstream_route_measure"))
  chk::check_names(iv, c("blue_line_key", "from", "to"))
  out <- numeric(nrow(seg))
  if (!nrow(seg) || !nrow(iv)) return(out)
  j <- merge(data.frame(i = seq_len(nrow(seg)), blue_line_key = seg$blue_line_key,
                        d = seg$downstream_route_measure, u = seg$upstream_route_measure),
             iv, by = "blue_line_key")
  ov <- pmax(0, pmin(j$u, j$to) - pmax(j$d, j$from))
  s <- tapply(ov, j$i, sum)
  out[as.integer(names(s))] <- as.numeric(s)
  out
}

# the segment a point at measure `m` on line `blue_line_key` falls in (downstream end inclusive, upstream end
# exclusive, but a point at a line's top measure falls in its top segment): integer row of seg, NA on no segment
.ks_point_seg <- function(seg, blue_line_key, m) {
  chk::check_names(seg, c("blue_line_key", "downstream_route_measure", "upstream_route_measure"))
  if (length(blue_line_key) != length(m)) stop("lengths differ", call. = FALSE)
  out <- rep(NA_integer_, length(m))
  idx <- split(seq_len(nrow(seg)), seg$blue_line_key)
  for (k in intersect(names(idx), as.character(unique(blue_line_key)))) {
    r <- idx[[k]]
    r <- r[order(seg$downstream_route_measure[r])]
    p <- which(as.character(blue_line_key) == k)
    d <- seg$downstream_route_measure[r]
    u <- seg$upstream_route_measure[r]
    i <- findInterval(m[p], d)
    top <- !is.na(m[p]) & i > 0L & m[p] == u[pmax(i, 1L)] & i == length(r)
    ok <- !is.na(m[p]) & i > 0L & (m[p] < u[pmax(i, 1L)] | top)
    out[p[ok]] <- r[i[ok]]
  }
  out
}

# a segment's branch, read as bcfishpass's and link's spawning SQL read the network: a connector (edge 1400, 1410
# or 1450) first, then a river polygon (waterbody type R), a stream line in no waterbody on a stream edge, a lake,
# a wetland, and anything else
.ks_branch <- function(edge_type, waterbody_type, edge_stream = c(1000L, 1100L, 2000L, 2300L),
                       edge_connector = c(1400L, 1410L, 1450L)) {
  if (length(edge_type) != length(waterbody_type)) stop("lengths differ", call. = FALSE)
  w <- as.character(waterbody_type)
  out <- rep("other", length(w))
  # assigned from the last rule to the first, so the first that holds wins
  out[w %in% "W"] <- "wetland"
  out[w %in% "L"] <- "lake"
  out[is.na(w) & edge_type %in% edge_stream] <- "stream"
  out[w %in% "R"] <- "river_polygon"
  out[edge_type %in% edge_connector] <- "connector"
  out
}

# link's `default` chinook spawning predicate, compiled with fresh from link's `configs/default` (`cfg_dir`), for
# both methods: list(cw, mad, fresh, md5), `md5` over the cw text, which is the method link's file gives every group.
# Spawning carries no near-river pair, but fresh compiles rearing in the same call and rearing does, so a placeholder
# table is named and the spawning text is refused if it reads it.
.ks_default_spawn_sql <- function(cfg_dir) {
  chk::chk_dir(cfg_dir)
  params <- fresh::frs_params(csv = file.path(cfg_dir, "parameters_habitat_thresholds.csv"),
                              rules_yaml = file.path(cfg_dir, "rules.yaml"))
  ps <- params[["CH"]]
  if (is.null(ps)) stop("no chinook parameters in ", cfg_dir, call. = FALSE)
  if (!is.null(ps$near_river$spawn)) stop("chinook spawning carries a near-river pair", call. = FALSE)
  one <- function(model) {
    p <- fresh::frs_habitat_predicates(list(species_code = "CH", params_sp = ps, spawn_gradient_min = 0,
                                            spawn_gradient_max = ps$ranges$spawn$gradient[2]), model,
                                       near_river_table = "knw_unused.near_river", near_river_lfid = TRUE)$spawn
    if (grepl("knw_unused", p, fixed = TRUE)) stop("the spawning predicate reads a near-river table", call. = FALSE)
    p
  }
  cw <- one("cw")
  tf <- tempfile()
  on.exit(unlink(tf), add = TRUE)
  writeLines(cw, tf, useBytes = TRUE)
  list(cw = cw, mad = one("mad"), fresh = as.character(utils::packageVersion("fresh")),
       md5 = unname(tools::md5sum(tf)))
}

# the md5 of .ks_default_spawn_sql()$cw for link `193cb8aa`'s `configs/default` under fresh 0.57.1 (#323)
.ks_default_spawn_md5 <- "30a9525300b894268db4762d3d877441"

# bcfishpass's known-habitat file (a path to its CSV), its chinook rows with the measures numeric, the source class
# and kind, and `value` spawning or not_spawning (rows marked neither are dropped). Stops unless the file is
# bcfishpass `7bafb952`'s, byte for byte (`.ks_uhc_md5`), so a moved file never reaches a score, and unless the
# chinook spawning-by-rearing cross-tab and the 125 spawning groups are those measured when #323 was planned, so a
# wrong read does not either.
.ks_uhc_read <- function(path) {
  chk::chk_file(path)
  m <- unname(tools::md5sum(path))
  if (!identical(m, .ks_uhc_md5)) {
    stop("the known-habitat file is not bcfishpass 7bafb952's (md5 ", m, ", not ", .ks_uhc_md5, ")", call. = FALSE)
  }
  u <- utils::read.csv(path, stringsAsFactors = FALSE, na.strings = "", colClasses = "character")
  chk::check_names(u, c("blue_line_key", "downstream_route_measure", "upstream_route_measure", "watershed_group_code",
                        "species_code", "spawning", "rearing", "source"))
  u <- u[u$species_code %in% "CH", , drop = FALSE]
  for (k in c("blue_line_key", "downstream_route_measure", "upstream_route_measure")) u[[k]] <- as.numeric(u[[k]])
  for (k in c("spawning", "rearing")) u[[k]] <- as.integer(u[[k]])
  want <- c("1|NA" = 1892, "1|1" = 1, "-1|-1" = 19, "-1|NA" = 3, "NA|1" = 23, "NA|-1" = 11)
  got <- vapply(names(want), function(n) {
    p <- suppressWarnings(as.integer(strsplit(n, "|", fixed = TRUE)[[1]]))
    sum(u$spawning %in% p[1] & u$rearing %in% p[2])
  }, numeric(1))
  n_spawn_grp <- length(unique(u$watershed_group_code[u$spawning %in% 1L]))
  if (!identical(unname(got), unname(want)) || sum(got) != nrow(u) || n_spawn_grp != 125L) {
    stop("the chinook rows are not bcfishpass 7bafb952's (spawning by rearing: ",
         paste(sprintf("%s %g", names(got), got), collapse = ", "), "; spawning in ", n_spawn_grp, " groups)",
         call. = FALSE)
  }
  u <- cbind(u, .ks_source_class(u$source))
  u$value <- ifelse(u$spawning %in% 1L, "spawning", ifelse(u$spawning %in% -1L, "not_spawning", "neither"))
  u[u$value != "neither", , drop = FALSE]
}

# the md5 of bcfishpass's `data/user_habitat_classification.csv` at `7bafb952` (link `193cb8aa`'s copy is the same file)
.ks_uhc_md5 <- "b58398a3700df66cc240ccef7baa0201"
