#' Fish Data Submission workbook sites as visits, with the effort they recorded
#'
#' The FDIS export covers electrofishing to about 2022; the workbooks `0220`
#' parses cover later years and other methods (issue #23). `0250` already
#' dedupes their fish against the export and writes `data/fiss_evidence.csv` at
#' the site × species × size-class grain, keyed by `site_key`
#' (`report_id:reference_number`). This turns those rows into one row per site,
#' species and method (a site records each method's catch on its own), and takes
#' the site's electrofishing effort from the step-2 collection form where
#' the group's `fiss_step2_fishcoll_<wsg>.csv` holds it.
#'
#' Effort is read from every step-2 row whose method [knw_fiss_method()] reads
#' as `"electrofishing"` (`EF` and the spelled-out label alike), keyed by site
#' and method, so it joins only that method's rows. Boat electrofishing is a
#' method of its own and stays presence-only: its seconds over a large-river
#' reach do not compare with a wadeable site's. A form writes one row per
#' species per pass, each repeating the pass's seconds, so a pass (site ×
#' `method_number` × `haul_pass`, a missing number being a value of its own)
#' counts its seconds, length and width once. Over the passes, the seconds and
#' the fished area (length × width, the electrofished length and width where
#' recorded) are summed over the passes that record them, and the fished length
#' is the longest pass's, as the FDIS visits read theirs (`0230`): the area
#' then covers the passes the catch and seconds cover (issue #386). A pass
#' whose rows disagree on seconds, length or area is ambiguous, and its site
#' reads none of the three. A report parsed in two groups repeats its rows,
#' which change no reading. [knw_fiss_nfc()] reads a site's effort through the
#' same pass reader.
#'
#' A site enters the scoring only with an effort (`scores`); the rest are
#' presence-only, which choose groups and feed the outside check but never score
#' a rule.
#'
#' @param evidence `data.frame`, `data/fiss_evidence.csv` as written by `0250`.
#' @param step2 `data.frame`, the step-2 rows of the groups (`0220`), bound
#'   together; `NULL` when none are held.
#' @return A `tibble`, one row per site, species and method: `site_visit` (the
#'   `site_key`), `watershed_group_code`, `blue_line_key`,
#'   `downstream_route_measure`, `year`, `month`, `method`, `species_code`,
#'   `n_caught`, `fishing_time_s`, `area_m2`, `fished_length_m`, `scores`,
#'   `data_set = "FISS_WORKBOOK"`.
#' @export
#' @examples
#' ev <- data.frame(site_visit = "17491:1", species_code = c("BT", "BT"),
#'                  size_class = c("fry", "adult"), n = c(2, 1), n_caught = 3,
#'                  watershed_group_code = "COTR", blue_line_key = 1,
#'                  downstream_route_measure = 10, month = 8, year = 2015,
#'                  method = "electrofishing")
#' s2 <- data.frame(site_key = "17491:1", sampling_method = "EF", haul_pass = c(1, 2),
#'                  ef_seconds = c(300, 250), length_m = 50, width_m = 2,
#'                  ef_length_m = NA, ef_width_m = NA)
#' knw_fiss_visits(ev, s2)
knw_fiss_visits <- function(evidence, step2 = NULL) {
  chk::chk_data(evidence)
  chk::check_names(evidence, c("site_visit", "species_code", "n_caught", "watershed_group_code", "blue_line_key",
                               "downstream_route_measure", "month", "year", "method"))
  chk::chk_null_or(step2, vld = chk::vld_data)
  ev <- unique(evidence[, c("site_visit", "watershed_group_code", "blue_line_key", "downstream_route_measure",
                            "year", "month", "method", "species_code", "n_caught")])
  # a site records each method's catch on its own: one row per site, species and method
  if (anyDuplicated(ev[, c("site_visit", "species_code", "method")])) {
    stop("a site, species and method carries two counts in evidence", call. = FALSE)
  }
  eff <- NULL
  if (!is.null(step2) && nrow(step2)) {
    chk::check_names(step2, c("site_key", "sampling_method", "haul_pass", "ef_seconds", "length_m", "width_m"))
    s2 <- step2[knw_fiss_method(step2$sampling_method) %in% "electrofishing", , drop = FALSE]
  }
  if (!is.null(step2) && nrow(step2) && nrow(s2)) {
    pe <- .knw_fiss_pass_effort(s2)
    eff <- data.frame(site_visit = pe$site_key, method = "electrofishing", fishing_time_s = pe$seconds,
                      fished_length_m = pe$length_m, area_m2 = pe$area_m2, stringsAsFactors = FALSE)
  }
  out <- tibble::tibble(
    site_visit = ev$site_visit, watershed_group_code = ev$watershed_group_code,
    blue_line_key = as.numeric(ev$blue_line_key), downstream_route_measure = as.numeric(ev$downstream_route_measure),
    year = as.integer(ev$year), month = as.integer(ev$month), method = ev$method, species_code = ev$species_code,
    n_caught = as.numeric(ev$n_caught)
  )
  i <- if (is.null(eff)) rep(NA_integer_, nrow(out)) else
    match(paste(out$site_visit, out$method, sep = "\r"), paste(eff$site_visit, eff$method, sep = "\r"))
  out$fishing_time_s <- if (is.null(eff)) NA_real_ else eff$fishing_time_s[i]
  out$area_m2 <- if (is.null(eff)) NA_real_ else eff$area_m2[i]
  out$fished_length_m <- if (is.null(eff)) NA_real_ else eff$fished_length_m[i]
  ef <- out$method %in% "electrofishing"
  out$fishing_time_s[!ef] <- NA_real_
  out$area_m2[!ef] <- NA_real_
  out$fished_length_m[!ef] <- NA_real_
  out$scores <- ef & (!is.na(out$fishing_time_s) | !is.na(out$area_m2))
  out$data_set <- "FISS_WORKBOOK"
  out[order(out$site_visit, out$species_code, out$method), , drop = FALSE]
}

# A site's Step 2 effort for one method's rows, read per pass: the one reader knw_fiss_visits() and knw_fiss_nfc()
# share (#346, #381, #386). A pass is site x method_number x haul_pass, a missing number being a value of its own; a
# form repeats a pass's seconds, length and width on each species row, so each is read once per pass. A pass whose rows
# disagree on seconds, length or area is ambiguous, and its site reads none of the three. Over the passes, seconds and
# area are summed over the passes that record them and the length is the longest pass's; a measure no pass records is
# NA, never 0. Length and width are the electrofished ones (`ef_length_m`, `ef_width_m`, optional columns) where
# recorded, else the site's (`length_m`, `width_m`); `method_number` is optional too. Returns one row per site_key:
# `seconds`, `length_m`, `area_m2`, `n_pass`, `ambiguous`.
.knw_fiss_pass_effort <- function(s2) {
  num <- .knw_fiss_num
  pick <- function(ef, plain) {
    p <- num(plain)
    if (is.null(ef)) p else ifelse(is.na(num(ef)), p, num(ef))
  }
  len <- pick(s2[["ef_length_m"]], s2$length_m)
  mn <- if (is.null(s2[["method_number"]])) rep(NA_character_, nrow(s2)) else as.character(s2$method_number)
  pass <- num(s2$haul_pass)
  d <- data.frame(site_key = as.character(s2$site_key),
                  pass_key = paste(s2$site_key, ifelse(is.na(mn), "NA", mn), ifelse(is.na(pass), "NA", pass),
                                   sep = "\r"),
                  sec = num(s2$ef_seconds), len = len, area = len * pick(s2[["ef_width_m"]], s2$width_m),
                  stringsAsFactors = FALSE)
  n_values <- function(x) length(unique(x[!is.na(x)]))
  one <- function(x) if (all(is.na(x))) NA_real_ else x[!is.na(x)][1]
  p <- dplyr::summarise(dplyr::group_by(d, .data$site_key, .data$pass_key),
                        ambiguous = n_values(.data$sec) > 1 | n_values(.data$len) > 1 | n_values(.data$area) > 1,
                        sec = one(.data$sec), len = one(.data$len), area = one(.data$area), .groups = "drop")
  over <- function(x, amb, f) if (any(amb) || all(is.na(x))) NA_real_ else f(x, na.rm = TRUE)
  out <- dplyr::summarise(dplyr::group_by(p, .data$site_key),
                          seconds = over(.data$sec, .data$ambiguous, sum),
                          length_m = over(.data$len, .data$ambiguous, max),
                          area_m2 = over(.data$area, .data$ambiguous, sum),
                          n_pass = dplyr::n(), ambiguous = any(.data$ambiguous), .groups = "drop")
  as.data.frame(out, stringsAsFactors = FALSE)
}
