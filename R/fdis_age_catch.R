#' FDIS electrofishing catch by age code, per pass and per visit
#'
#' The FDIS load (`scripts/0230-fdis-load.R`) sums the export's counts over their age rows into one count per visit
#' (or pass) and species. This keeps the age split (#245): one row per pass, species and age code, and one per visit,
#' species and age code, for the counts the export records by age.
#'
#' A row of the export's `counts.csv` is a count of one species on one pass, by age and often by length range too, so
#' one age can come in several rows (length bins); an age row here sums them and keeps the envelope of their bounds
#' (the smallest minimum and the largest maximum). The count is the counted number only: the visit table's `n_caught`
#' takes the larger of the counted and measured numbers, which no age split reproduces, and the measured fish keep
#' their own age in the load's fish table. The rest follows the visit table's rule, applied per age: codes outside the
#' `"fish"` catch class (no fish caught, not fish) are left out; a sentinel count is missing (`NA`) and flags its row;
#' an age is `NA` only where every count in it is missing, else the counts present summed; an age summing to 0 is not
#' a row.
#'
#' Each table is built from `counts` at its own grain, as its sibling is: `visit_age` takes every count of a kept visit,
#' as the visit table does, and `pass_age` only the counts on a kept pass, as [knw_fdis_passes()] does. A count on a
#' `KEY` with no row in `passes` is therefore in `visit_age` and not in `pass_age`, so the visit table is not the passes
#' summed.
#'
#' The age code is kept as recorded (no code is its own row, `NA`); its reading (whole years, a range, a life stage)
#' is the code table `data/fdis_age_codes.csv`, which this takes only to refuse a code it lacks, so revising a reading
#' never changes these tables.
#'
#' @param counts `data.frame`, the export's counts as `0230` reads them: `KEY`, `site_visit`, `species_code`,
#'   `age_code`, `n` (`NA` for a sentinel), `flag_count_sentinel`, `min_length_mm`, `max_length_mm`.
#' @param passes `data.frame`, one row per pass: `KEY`, `site_visit`.
#' @param keep `character`, the site visits kept (the load drops repeat copies of one survey, #35).
#' @param codes `data.frame`, `data/fdis_species_codes.csv`: `code`, `catch_class` (`"fish"`, `"zero_catch"` or
#'   `"not_fish"`). Every species code in `counts` must be in it.
#' @param ages `data.frame`, `data/fdis_age_codes.csv`: `age_code`, with one `NA` row for no code. Every age code in
#'   `counts` must be in it.
#' @return A list of two tibbles. `pass_age`: `KEY`, `site_visit`, `species_code`, `age_code`, `n_counted`,
#'   `flag_count_sentinel`, `min_length_mm`, `max_length_mm`, for the passes of kept visits, in the order of `passes`.
#'   `visit_age`: the same without `KEY`, for the kept visits.
#' @export
#' @examples
#' passes <- data.frame(KEY = c("1_1_1_1_1", "1_1_1_1_2"), site_visit = "1_1_1")
#' counts <- data.frame(KEY = c("1_1_1_1_1", "1_1_1_1_1", "1_1_1_1_2"), site_visit = "1_1_1",
#'                      species_code = "CO", age_code = c("0+", "1+", "0+"), n = c(12, 3, 4),
#'                      flag_count_sentinel = FALSE, min_length_mm = c(35, 70, 38),
#'                      max_length_mm = c(55, 95, 52))
#' codes <- data.frame(code = c("CO", "NFC"), catch_class = c("fish", "zero_catch"))
#' ages <- data.frame(age_code = c(NA, "0+", "1+"))
#' # fry and parr apart on each pass, and over the visit
#' knw_fdis_age_catch(counts, passes, keep = "1_1_1", codes, ages)
knw_fdis_age_catch <- function(counts, passes, keep, codes, ages) {
  chk::chk_data(counts)
  chk::check_names(counts, c("KEY", "site_visit", "species_code", "age_code", "n", "flag_count_sentinel",
                             "min_length_mm", "max_length_mm"))
  chk::chk_data(passes)
  chk::check_names(passes, c("KEY", "site_visit"))
  chk::chk_character(keep)
  chk::chk_data(codes)
  chk::check_names(codes, c("code", "catch_class"))
  chk::chk_data(ages)
  chk::check_names(ages, "age_code")
  if (anyDuplicated(passes$KEY)) stop("passes has a KEY more than once", call. = FALSE)
  unclassified <- setdiff(unique(counts$species_code), codes$code)
  if (length(unclassified)) {
    stop("species codes not in the code table: ", paste(sort(unclassified), collapse = ", "), call. = FALSE)
  }
  unread <- setdiff(unique(counts$age_code), ages$age_code)
  if (length(unread)) {
    stop("age codes not in the age code table: ", paste(sort(unread, na.last = TRUE), collapse = ", "),
         call. = FALSE)
  }

  p <- passes[passes$site_visit %in% keep, , drop = FALSE]
  cnt <- counts[counts$species_code %in% codes$code[codes$catch_class == "fish"] & counts$site_visit %in% keep, ,
                drop = FALSE]
  by_age <- function(x, by) {
    x |>
      dplyr::group_by(dplyr::across(dplyr::all_of(by))) |>
      dplyr::summarise(n_counted = if (all(is.na(.data$n))) NA_real_ else sum(.data$n, na.rm = TRUE),
                       flag_count_sentinel = any(.data$flag_count_sentinel),
                       min_length_mm = suppressWarnings(min(.data$min_length_mm, na.rm = TRUE)),
                       max_length_mm = suppressWarnings(max(.data$max_length_mm, na.rm = TRUE)),
                       .groups = "drop") |>
      dplyr::mutate(dplyr::across(c("min_length_mm", "max_length_mm"), ~ ifelse(is.finite(.x), .x, NA_real_))) |>
      dplyr::filter(is.na(.data$n_counted) | .data$n_counted != 0)
  }
  visit_age <- by_age(cnt, c("site_visit", "species_code", "age_code"))
  visit_age <- visit_age[order(visit_age$site_visit, visit_age$species_code, visit_age$age_code, method = "radix"), ]

  pass_age <- by_age(cnt[cnt$KEY %in% p$KEY, , drop = FALSE], c("KEY", "species_code", "age_code"))
  pass_age$site_visit <- p$site_visit[match(pass_age$KEY, p$KEY)]
  pass_age <- pass_age[order(match(pass_age$KEY, p$KEY), pass_age$species_code, pass_age$age_code, method = "radix"),
                       c("KEY", "site_visit", "species_code", "age_code", "n_counted", "flag_count_sentinel",
                         "min_length_mm", "max_length_mm")]
  list(pass_age = dplyr::as_tibble(pass_age), visit_age = dplyr::as_tibble(visit_age))
}

# Hold an age table to its sibling's counted numbers (#245): summed over ages per `by` (visit or pass, and species),
# each group equals the sibling's `n_counted` where the sibling has a row (NA where n_counted is NA; 0 where n_counted is
# 0 and the age rows were dropped as summing to 0), and carries a sentinel where the sibling's row is flagged; a sibling
# row flagged for a sentinel has age rows; a group the sibling lacks sums to 0 (an NA group there is a difference); and
# the totals agree. Stops naming `sib_name` on any difference; returns the number of age groups with no sibling row.
# `0230` runs it on the tables it builds and `0240` on the files it is about to write, so tables from another run, or
# with rows dropped, cannot be written.
.knw_age_sum_check <- function(age, sib, by, sib_name) {
  key <- function(x) do.call(paste, c(unname(as.list(x[by])), sep = "\r"))
  s <- age |>
    dplyr::group_by(dplyr::across(dplyr::all_of(by))) |>
    dplyr::summarise(n_age = if (all(is.na(.data$n_counted))) NA_real_ else sum(.data$n_counted, na.rm = TRUE),
                     flag_age = any(.data$flag_count_sentinel), .groups = "drop")
  j <- dplyr::full_join(s, sib[, c(by, "n_counted", "flag_count_sentinel")], by = by)
  on_sib <- key(j) %in% key(sib)
  on_age <- key(j) %in% key(s)
  j$n_age <- ifelse(!on_age & on_sib & dplyr::coalesce(j$n_counted == 0, FALSE), 0, j$n_age)
  same <- !is.na(j$n_age) & !is.na(j$n_counted) & abs(j$n_age - j$n_counted) <= 1e-9 * pmax(1, j$n_counted)
  bad_on <- on_sib & (!((is.na(j$n_age) & is.na(j$n_counted)) | same) |
                        (j$flag_count_sentinel & !on_age) | (on_age & j$flag_age != j$flag_count_sentinel))
  bad_off <- !on_sib & (is.na(j$n_age) | j$n_age != 0)
  if (any(bad_on) || any(bad_off)) {
    stop("the age table does not sum to ", sib_name, "'s n_counted, or misses its sentinels, on ", sum(bad_on), " ",
         paste(by, collapse = " x "), " (", sum(bad_off), " with counted or sentinel fish and no ", sib_name, " row)",
         call. = FALSE)
  }
  if (!isTRUE(all.equal(sum(age$n_counted, na.rm = TRUE), sum(sib$n_counted, na.rm = TRUE)))) {
    stop("the age table's counted fish do not total ", sib_name, "'s", call. = FALSE)
  }
  sum(!on_sib)
}

# The age code table's own rules (#245), run wherever it is read for a build or a publish (`0230`, `0299`,
# `data-raw/fdis_age_codes.R`, each reading the file with `trim_ws = FALSE`): each code once, no code with surrounding
# space, one row for no code (`NA`), `age_status` and `life_stage` from their
# vocabularies, and `age_min` / `age_max` fitting the status. A second row for a code would double every count on it
# in a reader's join. Stops on the first rule broken; returns `ages` invisibly.
.knw_age_codes_check <- function(ages, src = "data/fdis_age_codes.csv") {
  need <- c("age_code", "age_min", "age_max", "age_status", "life_stage", "note")
  if (!all(need %in% names(ages))) stop(src, " lacks ", paste(setdiff(need, names(ages)), collapse = ", "), call. = FALSE)
  if (anyDuplicated(ages$age_code)) {
    stop(src, " repeats a code: ", paste(unique(ages$age_code[duplicated(ages$age_code)]), collapse = ", "),
         call. = FALSE)
  }
  if (sum(is.na(ages$age_code)) != 1) stop(src, " needs one row for no code (an empty age_code)", call. = FALSE)
  # the publish reads the file with arrow, which reads "NA" as null too, so an "NA" row would be a second no-code row
  # there; the load reads a written NA as no code, so the export carries none
  if (any(ages$age_code %in% "NA")) stop(src, " has an age_code written NA: the empty row is the one for no code",
                                         call. = FALSE)
  # the load trims each code it reads, and the publish keeps the file's bytes, so a code with surrounding space would be
  # published as no code the tables carry (read the file with trim_ws = FALSE for this to see it)
  padded <- stats::na.omit(ages$age_code[ages$age_code != trimws(ages$age_code)])
  if (length(padded)) {
    stop(src, " has a code with leading or trailing space: '", paste(padded, collapse = "', '"), "'", call. = FALSE)
  }
  bad <- c(setdiff(ages$age_status, c("known", "range", "set", "open", "unreadable", "unknown")),
           setdiff(stats::na.omit(ages$life_stage), c("fry", "parr", "juvenile", "adult")))
  if (length(bad)) stop(src, " has values outside the vocabularies: ", paste(bad, collapse = ", "), call. = FALSE)
  lo <- suppressWarnings(as.numeric(ages$age_min))
  hi <- suppressWarnings(as.numeric(ages$age_max))
  if (any(is.na(lo) != is.na(ages$age_min)) || any(is.na(hi) != is.na(ages$age_max)) ||
      any(!is.na(lo) & lo != round(lo)) || any(!is.na(hi) & hi != round(hi))) {
    stop(src, " has an age_min or age_max that is not a whole number", call. = FALSE)
  }
  st <- ages$age_status
  ok <- ifelse(st == "known", !is.na(lo) & !is.na(hi) & lo == hi,
               ifelse(st %in% c("range", "set"), !is.na(lo) & !is.na(hi) & lo < hi,
                      ifelse(st == "open", xor(is.na(lo), is.na(hi)), is.na(lo) & is.na(hi))))
  if (!all(ok)) {
    stop(src, ": age_min and age_max do not fit age_status for: ", paste(ages$age_code[!ok], collapse = ", "),
         call. = FALSE)
  }
  invisible(ages)
}
