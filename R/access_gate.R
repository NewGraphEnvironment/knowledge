#' Which visits link's access lets in, each judged without its own records
#'
#' link applies a habitat rule behind its access gate, and the gate opens above a
#' natural barrier where fish records upstream lift it. Those records include the
#' same electrofishing visits a rule is scored on, so a gate read as it stands
#' would let a visit's own catch decide whether it is in the sample. Here a visit
#' above a lifted barrier counts only when the lift still stands with the visit's
#' own records left out: every lifted barrier downstream must still meet one of
#' its rules (`observation_threshold` distinct records), or rest on confirmed
#' habitat. An empty visit and one with fish then enter on the same terms.
#'
#' A visit's own records are found without looking at what it caught. A record
#' from FDIS carries its collection (`fshclctn_id`), which stands for one
#' survey. With `independent = "trip"` every record of the visit's survey is its
#' own; with `"day"`, only those of the visit's date (and those where either
#' date is missing). Under both, so is any record of the same date within
#' `near_m` on the same line, whatever its source. A survey loaded under several
#' collections (`repeats`) is one survey.
#'
#' @param visits `data.frame` with `site_visit` (its first field the FDIS
#'   collection), `date`, `blue_line_key`, `downstream_route_measure` and
#'   `access_<sp>` per species, as the evidence's `visits_link` has them; and,
#'   where access is read somewhere other than the visit's own measure,
#'   `access_measure`, that place on the line. A visit at a barrier's foot sits on
#'   the segment that starts at the barrier, so its access is the ground's above
#'   it: judged at its own measure, that barrier would not lie below it, and its
#'   own record could open the segment unseen.
#' @param lifts [knw_link_lifts()]'s result for these species at the points where
#'   access is read (`access_measure`, or the visits' own measures).
#' @param species `character` species codes.
#' @param independent `"trip"` or `"day"`: how far a record must stand from the
#'   visit to be evidence for it.
#' @param near_m `numeric(1)` metres on one line within which a record of the
#'   same date is the visit's own.
#' @param repeats `NULL`, or a `data.frame` of `site_visit` and
#'   `kept_site_visit` (`data/fdis_repeat_surveys.csv`): surveys FDIS holds under
#'   more than one collection.
#' @return A `tibble`, one row per visit and species: `site_visit`,
#'   `species_code`, `keep`, `why` and `n_lifted` (lifted barriers downstream).
#'   `why` is `open` (no natural barrier downstream), `lifted_independent`,
#'   `lifted_own_only` (a lift downstream rests on the visit's own records),
#'   `blocked` (link's access is not above 0) or `no_evidence` (access says open,
#'   but a barrier downstream is not lifted in the evidence, or the point has no
#'   watershed codes). Only the first two are kept.
#' @export
#' @examples
#' visits <- data.frame(site_visit = c("1_1_1", "2_1_1"), date = as.Date("2005-08-01") + 0:1,
#'                      blue_line_key = 10, downstream_route_measure = c(500, 900), access_wct = 2)
#' # one falls downstream of both, lifted by the record the first visit became
#' lifts <- list(
#'   species = "WCT",
#'   points = data.frame(blue_line_key = 10, downstream_route_measure = c(500, 900), coded = TRUE),
#'   barred = data.frame(blue_line_key = numeric(), downstream_route_measure = numeric(), species_code = character()),
#'   lifted = data.frame(blue_line_key = 10, downstream_route_measure = c(500, 900), species_code = "WCT",
#'                       barrier_blue_line_key = 10, barrier_measure = 100.2, barrier_source = "FALLS",
#'                       lift_measure = 100),
#'   evidence = data.frame(lift_blue_line_key = 10, lift_measure = 100, species_code = "WCT", lift_rule = "own",
#'                         observation_threshold = 1, evidence = "observation", evidence_key = "a"),
#'   records = data.frame(evidence_key = "a", fshclctn_id = 1, observation_date = as.Date("2005-08-01"),
#'                        blue_line_key = 10, downstream_route_measure = 500)
#' )
#' knw_access_gate(visits, lifts, "WCT")
knw_access_gate <- function(visits, lifts, species, independent = c("trip", "day"), near_m = 200, repeats = NULL) {
  independent <- match.arg(independent)
  chk::chk_data(visits)
  chk::chk_character(species)
  chk::check_names(visits, c("site_visit", "date", "blue_line_key", "downstream_route_measure",
                             paste0("access_", tolower(species))))
  chk::chk_list(lifts)
  chk::chk_subset(c("species", "points", "barred", "lifted", "evidence", "records"), names(lifts))
  chk::chk_number(near_m)
  # a species with no rows would read as open everywhere
  unread <- setdiff(species, lifts$species)
  if (length(unread)) stop("lifts was not read for ", paste(unread, collapse = ", "), call. = FALSE)
  if (anyDuplicated(visits$site_visit)) stop("a site_visit appears twice in visits", call. = FALSE)
  pt_key <- function(x) paste(as.numeric(x$blue_line_key), as.numeric(x$downstream_route_measure))
  # where access is read, the barriers below are looked up too
  read_at <- if ("access_measure" %in% names(visits)) visits$access_measure else visits$downstream_route_measure
  if (anyNA(read_at)) stop(sum(is.na(read_at)), " visits have no access_measure", call. = FALSE)
  pt <- pt_key(data.frame(blue_line_key = visits$blue_line_key, downstream_route_measure = read_at))
  v <- data.frame(row = seq_len(nrow(visits)), site_visit = as.character(visits$site_visit), pt = pt,
                  date = as.Date(visits$date), blue_line_key = as.numeric(visits$blue_line_key),
                  m = as.numeric(visits$downstream_route_measure), stringsAsFactors = FALSE)
  coded <- lifts$points$coded[match(v$pt, pt_key(lifts$points))]
  if (anyNA(coded)) stop(sum(is.na(coded)), " visits are at a point lifts was not read for", call. = FALSE)
  v$coll <- suppressWarnings(as.integer(sub("_.*$", "", v$site_visit)))
  if (anyNA(v$coll)) stop("a site_visit does not start with its collection id", call. = FALSE)
  own <- .access_own(v, lifts$records, independent, near_m, repeats)
  dplyr::bind_rows(lapply(species, function(sp) {
    acc <- visits[[paste0("access_", tolower(sp))]]
    dn <- lifts$lifted[lifts$lifted$species_code == sp, , drop = FALSE]
    dn <- data.frame(pt = pt_key(dn), barrier = paste(dn$barrier_blue_line_key, dn$barrier_measure, dn$barrier_source),
                     pos = paste(dn$barrier_blue_line_key, dn$lift_measure), stringsAsFactors = FALSE)
    n_lifted <- tapply(dn$barrier, dn$pt, function(x) length(unique(x)))
    n_lifted <- unname(as.integer(n_lifted[v$pt]))
    n_lifted[is.na(n_lifted)] <- 0L
    unlifted <- v$pt %in% pt_key(lifts$barred[lifts$barred$species_code == sp, , drop = FALSE])
    own_only <- v$row %in% .access_own_only(v, dn, lifts$evidence[lifts$evidence$species_code == sp, , drop = FALSE],
                                            own)
    why <- ifelse(is.na(acc) | acc <= 0, "blocked",
                  ifelse(!coded | unlifted, "no_evidence",
                         ifelse(n_lifted == 0L, "open", ifelse(own_only, "lifted_own_only", "lifted_independent"))))
    tibble::tibble(site_visit = v$site_visit, species_code = sp, keep = why %in% c("open", "lifted_independent"),
                   why = why, n_lifted = n_lifted)
  }))
}

# the records that are each visit's own, as `row` and `evidence_key`: its survey's (or its survey's of its date), and
# any of its date within `near_m` on its line. What the visit caught is never read.
.access_own <- function(v, records, independent, near_m, repeats = NULL) {
  r <- data.frame(evidence_key = records$evidence_key, coll = as.integer(records$fshclctn_id),
                  date = as.Date(records$observation_date), blue_line_key = as.numeric(records$blue_line_key),
                  m = as.numeric(records$downstream_route_measure), stringsAsFactors = FALSE)
  trip_of <- .access_trips(repeats)
  v$trip <- trip_of(v$coll)
  r$trip <- trip_of(r$coll)
  same <- merge(v[, c("row", "trip", "date")], r[!is.na(r$trip), c("evidence_key", "trip", "date")], by = "trip",
                suffixes = c("", "_r"))
  if (independent == "day") {
    same <- same[is.na(same$date) | is.na(same$date_r) | same$date == same$date_r, , drop = FALSE]
  }
  near <- merge(v[!is.na(v$date), c("row", "blue_line_key", "date", "m")],
                r[!is.na(r$date), c("evidence_key", "blue_line_key", "date", "m")], by = c("blue_line_key", "date"),
                suffixes = c("", "_r"))
  near <- near[abs(near$m - near$m_r) <= near_m, , drop = FALSE]
  unique(rbind(same[, c("row", "evidence_key")], near[, c("row", "evidence_key")]))
}

# collection ids to survey ids: a survey FDIS holds under several collections (`repeats`, one pair per dropped and kept
# visit) takes the smallest id of every collection it is linked to
.access_trips <- function(repeats) {
  if (is.null(repeats)) return(identity)
  chk::chk_data(repeats)
  chk::check_names(repeats, c("site_visit", "kept_site_visit"))
  coll <- function(x) as.integer(sub("_.*$", "", x))
  a <- coll(repeats$site_visit)
  b <- coll(repeats$kept_site_visit)
  ok <- !is.na(a) & !is.na(b)
  a <- a[ok]
  b <- b[ok]
  ids <- sort(unique(c(a, b)))
  lab <- ids
  repeat {
    low <- pmin(lab[match(a, ids)], lab[match(b, ids)])
    new <- pmin(lab, tapply(c(low, low), factor(c(a, b), levels = ids), min))
    if (all(new == lab)) break
    lab <- as.integer(new)
  }
  function(x) {
    i <- match(x, ids)
    ifelse(is.na(i), x, lab[i])
  }
}

# the visits (`row`) with a lifted barrier downstream that no rule lifts once their own records are left out. `dn` is
# one species' lifted barriers by point, a barrier once per lifted position it meets; it stands when any rule at any of
# its positions still does.
.access_own_only <- function(v, dn, ev, own) {
  if (!nrow(dn)) return(integer())
  ev <- unique(data.frame(pos = paste(ev$lift_blue_line_key, ev$lift_measure), rule = ev$lift_rule,
                          habitat = ev$evidence == "habitat", threshold = ev$observation_threshold,
                          evidence_key = ev$evidence_key, stringsAsFactors = FALSE))
  if (length(setdiff(dn$pos, ev$pos))) stop("a lifted barrier has no evidence row", call. = FALSE)
  if (anyNA(ev$threshold[!ev$habitat])) stop("a record rule has no observation_threshold", call. = FALSE)
  # what each rule at each position has to spare: the records it could lose and still lift
  rule_key <- paste(ev$pos, ev$rule, sep = "|")
  first <- !duplicated(rule_key)
  rules <- data.frame(pos = ev$pos[first], rule_key = rule_key[first], habitat = ev$habitat[first],
                      threshold = ev$threshold[first], stringsAsFactors = FALSE)
  if (any(ev$threshold != rules$threshold[match(rule_key, rules$rule_key)], na.rm = TRUE)) {
    stop("a rule at one barrier has two thresholds", call. = FALSE)
  }
  rules$spare <- as.integer(table(factor(rule_key, levels = rules$rule_key))) - rules$threshold
  rules$spare[rules$habitat] <- Inf
  # a lift that does not meet its own rule as recorded is no lift, whoever's the records are
  meets <- tapply(rules$spare >= 0, rules$pos, any)
  if (!all(meets)) stop(sum(!meets), " lifted positions do not meet any of their rules", call. = FALSE)
  # only a visit with a record of its own behind a lift can lose one
  ev$rule_key <- rule_key
  mine <- merge(own, ev[!ev$habitat, c("pos", "rule_key", "evidence_key")], by = "evidence_key")
  n_mine <- table(paste(mine$row, mine$rule_key))
  vis <- v[v$row %in% mine$row & v$pt %in% dn$pt, c("row", "pt"), drop = FALSE]
  if (!nrow(vis)) return(integer())
  x <- merge(merge(vis, unique(dn), by = "pt"), rules, by = "pos")
  n_own <- as.integer(n_mine)[match(paste(x$row, x$rule_key), names(n_mine))]
  n_own[is.na(n_own)] <- 0L
  stands <- tapply(x$spare - n_own >= 0, paste(x$row, x$barrier, sep = "|"), any)
  unique(as.integer(sub("[|].*$", "", names(stands)[!stands])))
}
