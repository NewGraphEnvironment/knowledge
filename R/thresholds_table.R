#' The published thresholds table, from a tuning run's outputs
#'
#' One row per species × stage × component of the joint pick, in the columns
#' link's calibration reads (link#346): `rule_id` ties the components of one
#' rule; `link_parameter` is the column of link's `parameters_habitat_thresholds.csv`
#' the value fills: since link 0.67.0 (fresh 0.42.0) the near-a-river exception
#' fills `<stage>_river_discharge_min` and `<stage>_river_distance_max`, with
#' `river_measure = discharge` saying which of fresh's three measures of a river
#' the value is in (link converts to width where a group sizes streams by width);
#' `model` says whether the size test is a width (`cw`) or a MAD
#' (`mad`) floor; `range_lo` and `range_hi` are the smallest and largest value of
#' the component among the rules inside the one-SE region on the main reading;
#' `readings_in` is the number of fold seeds (the main one and the extra seeds) in
#' whose region the recommended rule sits, of `readings`; `rule_196` is the rule
#' the same pick makes from a region 1.96 standard errors wide
#' ([knw_tune_repick()]), and `holds_196` is `TRUE` where that rule keeps the
#' row's value (a size row also needs the same size variable; a component the
#' recommended rule lacks holds when the 1.96 rule lacks it too). `rule_flow` and
#' `rule_flow_196` are the same picks read from link's flow version of `default`
#' as the starting point (#80; `NA` on a table scored before that, or for a
#' species whose `default` has no MAD floor). `near_river_scope` is the scope
#' link applies the near-river pair on, read from the comparison's
#' `tuned_structure` (`scripts/0330`): `door`, which puts through-wetland lines
#' through the size test or the pair, is link's `both`; `door_wetland`, the pair
#' on through-wetland lines alone, is link's `wetland_flow`. It is `NA` where the
#' rule has no pair, and where `compare_dir` is `NULL`. `evidence_md5` is the
#' identity of the evidence build the rule was scored on, as the summary records
#' it (`scripts/0320`; `NA` on a summary written before the record), which
#' `scripts/0325` holds each grade table to; `curve_grad` is the visit column
#' the rule and its curve read the gradient from (`segment_gradient`, link's
#' segment gradient, from #92; `NA` on a summary written before the record). A summary whose `rule_recommended`
#' is not its tune table's recommended rule is refused: the two are written at
#' different points of a run. A species × stage that
#' was not fitted (no stream rule, no response, too few groups) gets one row
#' per stage with `status` saying why and no values.
#'
#' @param tune_dir `character(1)` the directory `scripts/0320` wrote (one
#'   `<sp>_<stage>_summary.csv` per species × stage, bound here).
#' @param evidence_version,link_run_uid,link_sha,config `character(1)` the
#'   provenance every row carries. `config` is the link bundle whose parameter
#'   names the values are given in.
#' @param link_tokens `character(1)` link's build as its output tokens,
#'   `"<cut> <acc> <grad> <flow>"` (`scripts/0325` reads them from the grade
#'   records), written on every row as `link_tokens`, last; `NA` where not
#'   given (#219).
#' @param d_floor `numeric(1)` the run's shortest exception distance (m), as given
#'   to [knw_tune_run()], so the 1.96 replay picks as the run did.
#' @param compare_dir `NULL` or `character(1)` the directory `scripts/0330` wrote
#'   (one `<sp>_<stage>_compare.csv` per compared key), read for
#'   `near_river_scope`; a fitted rule with a pair and no comparison there, or a
#'   comparison of another rule (`tuned_rule`), is an error.
#' @return A list: `thresholds` and `groups` (one row per `rule_id` and
#'   watershed group the rule was scored on), both `tibble`s.
#' @export
#' @examples
#' \dontrun{
#' t <- knw_thresholds_table("data/tune", "knowledge/fdis/v3", "20261017_004619-3f4c713b",
#'                           "a17e9177", "default", link_tokens = "cut-min acc-v5 grad-seg q-fwapg",
#'                           compare_dir = "data/compare")
#' t$thresholds
#' }
knw_thresholds_table <- function(tune_dir, evidence_version, link_run_uid, link_sha, config = "default",
                                 d_floor = 200, compare_dir = NULL, link_tokens = NA_character_) {
  chk::chk_dir(tune_dir)
  if (!is.null(compare_dir)) chk::chk_dir(compare_dir)
  chk::chk_string(evidence_version)
  chk::chk_string(link_run_uid)
  chk::chk_string(link_sha)
  chk::chk_string(config)
  chk::chk_scalar(link_tokens)
  if (!is.na(link_tokens)) chk::chk_string(link_tokens)
  files <- list.files(tune_dir, "_summary\\.csv$", full.names = TRUE)
  if (!length(files)) stop("no *_summary.csv in ", tune_dir, call. = FALSE)
  parts <- lapply(files, utils::read.csv, stringsAsFactors = FALSE)
  # a species x stage that was not fitted has fewer columns: bind on the union
  cols <- unique(unlist(lapply(parts, names)))
  parts <- lapply(parts, function(x) {
    x[setdiff(cols, names(x))] <- NA
    x[cols]
  })
  summ <- do.call(rbind, parts)
  summ <- summ[order(summ$species_code, summ$stage), , drop = FALSE]
  if (!"evidence_md5" %in% names(summ)) summ$evidence_md5 <- NA_character_
  if (!"curve_grad" %in% names(summ)) summ$curve_grad <- NA_character_
  rows <- list()
  groups <- list()
  for (i in seq_len(nrow(summ))) {
    sp <- summ$species_code[i]
    stage <- summ$stage[i]
    key <- paste(sp, stage, sep = "_")
    rule_id <- paste(key, "v1", sep = "_")
    base <- tibble::tibble(rule_id = rule_id, species_code = sp, stage = stage, response = summ$response[i],
                           status = summ$status[i])
    if (!summ$status[i] %in% c("fitted", "underpowered")) {
      rows[[key]] <- cbind(base, tibble::tibble(
        component = NA_character_, link_parameter = NA_character_, river_measure = NA_character_,
        model = NA_character_, value = NA_real_,
        unit = NA_character_, range_lo = NA_real_, range_hi = NA_real_, readings_in = NA_integer_,
        readings = NA_integer_, rule_196 = NA_character_, holds_196 = NA, rule_flow = NA_character_,
        rule_flow_196 = NA_character_, near_river_scope = NA_character_, evidence_md5 = NA_character_,
        curve_grad = NA_character_,
        default_value = NA_real_, default_in_region = NA, rule = NA_character_, n_visits = summ$visits_in[i],
        n_detect = summ$detections[i], n_wsg = summ$groups_both[i], power = summ$status[i]))
      next
    }
    tune <- utils::read.csv(file.path(tune_dir, paste0(key, "_tune.csv")), stringsAsFactors = FALSE)
    g <- utils::read.csv(file.path(tune_dir, paste0(key, "_groups.csv")), stringsAsFactors = FALSE)
    rec <- tune[tune$recommended %in% TRUE, , drop = FALSE]
    # the summary and the tune table are one run's: 0320 writes the tune table inside its loop and the summary after it,
    # so a run that stopped between them leaves a new grid beside an old summary (the branch review of 2026-10-25)
    if ("rule_recommended" %in% names(summ) && !is.na(summ$rule_recommended[i]) &&
          !identical(as.character(summ$rule_recommended[i]), rec$rule)) {
      stop(key, ": the summary's recommended rule (", summ$rule_recommended[i], ") is not the tune table's (", rec$rule,
           "); the two were written by different runs", call. = FALSE)
    }
    dflt <- tune[tune$is_default %in% TRUE, , drop = FALSE]
    region <- tune[tune$in_region %in% TRUE, , drop = FALSE]
    same_size <- region[region$size_var == rec$size_var, , drop = FALSE]
    readings <- summ$seeds_n[i] + 1L
    readings_in <- summ$seeds_rec_in_region[i] + 1L
    model <- if (rec$size_var == "width") "cw" else "mad"
    # the replay must make the run's own pick at one SE before its 1.96 pick means anything
    if (!identical(knw_tune_repick(tune, se_mult = 1, d_floor = d_floor)$rule, rec$rule)) {
      stop(key, ": replaying the pick at one SE does not give the recommended rule", call. = FALSE)
    }
    r196 <- knw_tune_repick(tune, se_mult = 1.96, d_floor = d_floor)
    flow_start <- "departures_flow" %in% names(tune) && !all(is.na(tune$departures_flow))
    flow_pick <- function(se) {
      if (!flow_start) return(NA_character_)
      knw_tune_repick(tune, se_mult = se, d_floor = d_floor, start = "flow")$rule
    }
    rule_flow <- flow_pick(1)
    rule_flow_196 <- flow_pick(1.96)
    # the scope link applies the pair on, as the comparison ran the tuned rule; a rule with no pair has none
    scope <- NA_character_
    if (!is.null(compare_dir) && !is.na(rec$exc_q)) {
      f_cmp <- file.path(compare_dir, paste0(key, "_compare.csv"))
      if (!file.exists(f_cmp)) stop(key, ": no ", basename(f_cmp), " in ", compare_dir, " to read the near-river scope from", call. = FALSE)
      cmp <- utils::read.csv(f_cmp, stringsAsFactors = FALSE)
      # a comparison left from an earlier run's pick would hand its scope to this one (#92)
      tr <- unique(cmp$tuned_rule)
      if (!identical(tr, rec$rule)) {
        stop(key, ": ", basename(f_cmp), " compared ", paste(tr, collapse = ", "), ", not the pick ", rec$rule,
             "; rerun 0330", call. = FALSE)
      }
      ts <- unique(cmp$tuned_structure)
      ts <- ts[!is.na(ts)]
      if (length(ts) != 1L) stop(key, ": the comparison names ", length(ts), " tuned structures, not one", call. = FALSE)
      scopes <- c(door = "both", door_wetland = "wetland_flow")
      if (!ts %in% names(scopes)) stop(key, ": tuned structure '", ts, "' has no link near-river scope", call. = FALSE)
      scope <- unname(scopes[[ts]])
    }
    same <- function(a, b) (is.na(a) & is.na(b)) | (!is.na(a) & !is.na(b) & abs(a - b) < 1e-9)
    holds <- c(rec$size_var == r196$size_var && same(rec$size_min, r196$size_min), same(rec$grad_max, r196$grad_max),
               same(rec$exc_q, r196$exc_q), same(rec$exc_d, r196$exc_d))
    comp <- tibble::tibble(
      component = c("size", "gradient", "exception_q", "exception_d"),
      link_parameter = c(paste0(stage, if (rec$size_var == "width") "_channel_width_min" else "_mad_min"),
                         paste0(stage, "_gradient_max"), paste0(stage, "_river_discharge_min"),
                         paste0(stage, "_river_distance_max")),
      river_measure = c(NA_character_, NA_character_, "discharge", "discharge"),
      model = model,
      value = c(rec$size_min, rec$grad_max, rec$exc_q, rec$exc_d),
      unit = c(if (rec$size_var == "width") "m" else "m3/s", "fraction", "m3/s", "m"),
      range_lo = c(if (nrow(same_size)) min(same_size$size_min) else NA, min(region$grad_max),
                   if (any(!is.na(region$exc_q))) min(region$exc_q, na.rm = TRUE) else NA,
                   if (any(!is.na(region$exc_d))) min(region$exc_d, na.rm = TRUE) else NA),
      range_hi = c(if (nrow(same_size)) max(same_size$size_min) else NA, max(region$grad_max),
                   if (any(!is.na(region$exc_q))) max(region$exc_q, na.rm = TRUE) else NA,
                   if (any(!is.na(region$exc_d))) max(region$exc_d, na.rm = TRUE) else NA),
      readings_in = readings_in, readings = readings, rule_196 = r196$rule, holds_196 = holds,
      rule_flow = rule_flow, rule_flow_196 = rule_flow_196, near_river_scope = scope,
      evidence_md5 = if (is.na(summ$evidence_md5[i])) NA_character_ else as.character(summ$evidence_md5[i]),
      curve_grad = if (is.na(summ$curve_grad[i])) NA_character_ else as.character(summ$curve_grad[i]),
      default_value = c(dflt$size_min, dflt$grad_max, NA_real_, NA_real_),
      default_in_region = dflt$in_region %in% TRUE, rule = rec$rule,
      n_visits = rec$n_visits, n_detect = rec$n_detect, n_wsg = rec$n_wsg, power = summ$status[i]
    )
    # default's size test is a width floor where link's is; a MAD pick has no default value in its unit
    if (rec$size_var != dflt$size_var) comp$default_value[1] <- NA_real_
    rows[[key]] <- cbind(base[rep(1, nrow(comp)), ], comp)
    groups[[key]] <- tibble::tibble(rule_id = rule_id, species_code = sp, stage = stage,
                                    watershed_group_code = g$watershed_group_code, fold = g$fold)
  }
  thr <- do.call(rbind, rows)
  thr$evidence_version <- evidence_version
  thr$link_run_uid <- link_run_uid
  thr$link_sha <- link_sha
  thr$config <- config
  thr$link_tokens <- as.character(link_tokens)
  gr <- do.call(rbind, groups)
  list(thresholds = tibble::as_tibble(thr), groups = tibble::as_tibble(gr))
}
