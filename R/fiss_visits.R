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
#' counts its seconds once, and the site's seconds are the sum over its passes.
#' A pass whose rows record two different seconds is ambiguous, and its site
#' reads no seconds. The fished area is the first pass's length × width (the
#' electrofished length and width where recorded), one pass's while the seconds
#' cover them all; the FDIS visits sum area over passes (issue #386). A report parsed in two groups
#' repeats its rows, which change neither reading.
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
    num <- function(x) suppressWarnings(as.numeric(x))
    pick_measure <- function(ef, plain) {
      if (is.null(ef)) return(num(plain))
      ifelse(is.na(num(ef)), num(plain), num(ef))
    }
    s2$len <- pick_measure(s2[["ef_length_m"]], s2$length_m)
    s2$wid <- pick_measure(s2[["ef_width_m"]], s2$width_m)
    s2$pass <- num(s2$haul_pass)
    s2$sec <- num(s2$ef_seconds)
    mn <- if (is.null(s2[["method_number"]])) rep(NA_character_, nrow(s2)) else as.character(s2$method_number)
    s2$pass_key <- paste(s2$site_key, ifelse(is.na(mn), "NA", mn), ifelse(is.na(s2$pass), "NA", s2$pass), sep = "\r")
    # each pass's seconds once: the distinct seconds its rows record
    by_pass <- split(s2$sec, s2$pass_key)
    pass_site <- s2$site_key[match(names(by_pass), s2$pass_key)]
    pass_n <- vapply(by_pass, function(x) length(unique(x[!is.na(x)])), integer(1))
    pass_sec <- vapply(by_pass, function(x) if (all(is.na(x))) NA_real_ else x[!is.na(x)][1], numeric(1))
    site_sec <- tapply(seq_along(pass_sec), pass_site, function(i) {
      if (any(pass_n[i] > 1)) return(NA_real_)   # a pass recording two seconds: ambiguous
      if (all(is.na(pass_sec[i]))) NA_real_ else sum(pass_sec[i], na.rm = TRUE)
    })
    first <- s2[order(s2$site_key, s2$pass), ]
    first <- first[!duplicated(first$site_key), ]
    eff <- data.frame(site_visit = names(site_sec), method = "electrofishing",
                      fishing_time_s = as.numeric(site_sec),
                      fished_length_m = first$len[match(names(site_sec), first$site_key)],
                      area_m2 = (first$len * first$wid)[match(names(site_sec), first$site_key)],
                      stringsAsFactors = FALSE)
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
