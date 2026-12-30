#' The lifted natural barriers downstream of each point, and the records behind each lift
#'
#' link lifts a natural barrier to a species (`GRADIENT`, `FALLS` or
#' `SUBSURFACE_FLOW`, never `USER_DEFINITE`) where enough fish records, or
#' confirmed habitat, lie upstream of it, and publishes what each lift rests on
#' as `<schema>.barrier_override_evidence` (link 0.84.0; with the rule's name,
#' `lift_rule`, from 0.93.0). This reads, for each point and species, the natural
#' barriers downstream, the lift each one meets and the records behind it, which
#' is what [knw_access_gate()] recounts without a visit's own.
#'
#' The lift table holds measures rounded to the metre and `barriers` does not, so
#' a lift is joined to a barrier as link's own access view joins it: the same
#' species and `blue_line_key`, less than 1 m apart. One barrier can meet two
#' lifted positions that way; each is returned.
#'
#' @param conn a `DBI` connection to a database holding `schema`.
#' @param pts `data.frame` with `blue_line_key`, `downstream_route_measure`,
#'   `wscode` and `localcode` (ltree text). A point with no codes is not
#'   looked up and comes back with `coded` `FALSE`.
#' @param species `character` species codes.
#' @param schema `character(1)` link persist schema, whose `barriers` are read.
#' @param evidence `character(1)` the lift evidence, `schema.table`: the
#'   schema's own by default, or one made beside a build that predates it.
#' @param observations `character(1)` the bcfishobs table the evidence's record
#'   keys are looked up in, `schema.table`.
#' @param natural `character` the barrier sources that count as natural.
#' @return A list: `species`, those asked for; and five tibbles: `points`, the distinct points with `coded`;
#'   `barred`, one row per point and species with a natural barrier downstream
#'   that is not lifted, and how many (`n_unlifted`); `lifted`, one row per point,
#'   species, lifted barrier downstream (`barrier_blue_line_key`,
#'   `barrier_measure`, `barrier_source`) and lifted position it meets
#'   (`lift_measure`); `evidence`, one row per lifted position, species, rule and record
#'   (`lift_blue_line_key`, `lift_measure`, `species_code`, `lift_rule`,
#'   `observation_threshold`, `evidence`, `evidence_key`); and `records`, one row
#'   per fish record in `evidence` (`evidence_key`, `fshclctn_id`,
#'   `observation_date`, `blue_line_key`, `downstream_route_measure`, `source`).
#' @export
#' @examples
#' \dontrun{
#' conn <- DBI::dbConnect(RPostgres::Postgres())
#' pts <- data.frame(blue_line_key = 356570348, downstream_route_measure = 1520,
#'                   wscode = "300.625474.584724", localcode = "300.625474.584724.100000")
#' knw_link_lifts(conn, pts, "WCT", "fresh_default")$lifted
#' }
knw_link_lifts <- function(conn, pts, species, schema, evidence = paste0(schema, ".barrier_override_evidence"),
                           observations = "bcfishobs.observations",
                           natural = c("GRADIENT", "FALLS", "SUBSURFACE_FLOW", "USER_DEFINITE")) {
  chk::chk_data(pts)
  chk::check_names(pts, c("blue_line_key", "downstream_route_measure", "wscode", "localcode"))
  chk::chk_character(species)
  chk::chk_string(schema)
  chk::chk_character(natural)
  tbl_ev <- .knw_bcfishobs_table(conn, evidence)
  tbl_obs <- .knw_bcfishobs_table(conn, observations)
  in_list <- function(x) paste(vapply(x, function(s) as.character(DBI::dbQuoteString(conn, s)), ""), collapse = ", ")
  keys <- unique(as.data.frame(pts)[, c("blue_line_key", "downstream_route_measure", "wscode", "localcode")])
  keys$blue_line_key <- as.numeric(keys$blue_line_key)
  keys$coded <- !is.na(keys$wscode) & !is.na(keys$localcode)
  if (anyDuplicated(keys[, c("blue_line_key", "downstream_route_measure")])) {
    stop("a point has two watershed codes", call. = FALSE)
  }
  keys$pt <- seq_len(nrow(keys))
  tmps <- c("tmp_knw_lift_pts", "tmp_knw_lift_pos", "tmp_knw_lift_dn")
  drop_tmp <- function() {
    for (t in tmps) try(DBI::dbExecute(conn, paste0("DROP TABLE IF EXISTS pg_temp.", t)), silent = TRUE)
  }
  drop_tmp()
  on.exit(drop_tmp(), add = TRUE)
  DBI::dbWriteTable(conn, tmps[1], keys[keys$coded, c("pt", "blue_line_key", "downstream_route_measure", "wscode",
                                                      "localcode")], temporary = TRUE)
  DBI::dbExecute(conn, sprintf("CREATE TEMP TABLE %s AS SELECT DISTINCT species_code, blue_line_key,
                                  downstream_route_measure FROM %s WHERE species_code IN (%s)",
                               tmps[2], tbl_ev, in_list(species)))
  DBI::dbExecute(conn, sprintf("CREATE INDEX ON %s (blue_line_key, species_code)", tmps[2]))
  DBI::dbExecute(conn, paste("ANALYZE", tmps[2]))
  DBI::dbExecute(conn, sprintf("
    CREATE TEMP TABLE %1$s AS
    SELECT d.*, p.downstream_route_measure AS lift_measure
    FROM (SELECT DISTINCT t.pt, s.species_code, b.blue_line_key, b.downstream_route_measure, b.barrier_source
          FROM %2$s t
          -- a barrier with no watershed codes is below what lies further up its own line (two arms, for the indexes)
          CROSS JOIN LATERAL (SELECT c.* FROM %3$s.barriers c WHERE c.wscode_ltree @> t.wscode::ltree
                              UNION ALL
                              SELECT c.* FROM %3$s.barriers c
                              WHERE c.wscode_ltree IS NULL AND c.blue_line_key = t.blue_line_key::integer) b
          CROSS JOIN LATERAL unnest(b.blocks_species::text[]) s (species_code)
          WHERE b.barrier_source IN (%4$s)
           AND fwa_downstream(t.blue_line_key::integer, t.downstream_route_measure,
                              t.wscode::ltree, t.localcode::ltree,
                              b.blue_line_key::integer, b.downstream_route_measure,
                              b.wscode_ltree, b.localcode_ltree)
           AND s.species_code IN (%5$s)) d
    LEFT JOIN %6$s p
      ON p.species_code = d.species_code AND p.blue_line_key = d.blue_line_key
     AND abs(p.downstream_route_measure - d.downstream_route_measure) < 1
     AND d.barrier_source <> 'USER_DEFINITE'", tmps[3], tmps[1], schema, in_list(natural), in_list(species), tmps[2]))
  dn <- DBI::dbGetQuery(conn, paste("SELECT * FROM", tmps[3], "WHERE lift_measure IS NOT NULL",
                                    "ORDER BY pt, species_code, blue_line_key, downstream_route_measure,",
                                    "barrier_source, lift_measure"))
  bar <- DBI::dbGetQuery(conn, paste("SELECT pt, species_code, count(*)::int AS n_unlifted FROM", tmps[3],
                                     "WHERE lift_measure IS NULL GROUP BY 1, 2 ORDER BY 1, 2"))
  ev <- DBI::dbGetQuery(conn, sprintf("
    SELECT DISTINCT e.blue_line_key, e.downstream_route_measure, e.species_code, e.lift_rule, e.observation_threshold,
           e.evidence, e.evidence_key
    FROM %s e
    JOIN (SELECT DISTINCT species_code, blue_line_key, lift_measure FROM %s WHERE lift_measure IS NOT NULL) d
      ON d.species_code = e.species_code AND d.blue_line_key = e.blue_line_key
     AND d.lift_measure = e.downstream_route_measure
    ORDER BY 1, 2, 3, 4, 7", tbl_ev, tmps[3]))
  k <- unique(ev$evidence_key[ev$evidence == "observation"])
  rec <- DBI::dbGetQuery(conn, sprintf("
    SELECT observation_key AS evidence_key, source, observation_date, blue_line_key, downstream_route_measure
    FROM %s WHERE observation_key IN (SELECT DISTINCT evidence_key FROM %s WHERE evidence = 'observation')
    ORDER BY 1", tbl_obs, tbl_ev))
  rec <- rec[rec$evidence_key %in% k, , drop = FALSE]
  if (anyDuplicated(rec$evidence_key)) stop(observations, " holds an observation_key twice", call. = FALSE)
  if (length(setdiff(k, rec$evidence_key))) {
    stop(length(setdiff(k, rec$evidence_key)), " records behind the lifts are not in ", observations,
         ": whose they are cannot be read", call. = FALSE)
  }
  i <- match(dn$pt, keys$pt)
  list(
    species = species,
    points = tibble::as_tibble(keys[, c("blue_line_key", "downstream_route_measure", "coded")]),
    barred = tibble::tibble(
      blue_line_key = keys$blue_line_key[match(bar$pt, keys$pt)],
      downstream_route_measure = keys$downstream_route_measure[match(bar$pt, keys$pt)],
      species_code = bar$species_code, n_unlifted = bar$n_unlifted
    ),
    lifted = tibble::tibble(
      blue_line_key = keys$blue_line_key[i], downstream_route_measure = keys$downstream_route_measure[i],
      species_code = dn$species_code, barrier_blue_line_key = as.numeric(dn$blue_line_key),
      barrier_measure = dn$downstream_route_measure, barrier_source = dn$barrier_source,
      lift_measure = as.numeric(dn$lift_measure)
    ),
    evidence = tibble::tibble(
      lift_blue_line_key = as.numeric(ev$blue_line_key), lift_measure = as.numeric(ev$downstream_route_measure),
      species_code = ev$species_code, lift_rule = ev$lift_rule,
      observation_threshold = as.integer(ev$observation_threshold), evidence = ev$evidence,
      evidence_key = ev$evidence_key
    ),
    records = tibble::tibble(
      evidence_key = rec$evidence_key, fshclctn_id = .knw_fshclctn_id(rec$source),
      observation_date = as.Date(rec$observation_date), blue_line_key = as.numeric(rec$blue_line_key),
      downstream_route_measure = as.numeric(rec$downstream_route_measure), source = rec$source
    )
  )
}
