#' Roll Fish Data Submission Step 2 records up to sites, flagging no fish caught
#'
#' Step 2 of the provincial workbook carries one row per method, pass or trap and species: the effort and the
#' number caught. The workbook has no no-fish field of its own. The submitter records "No Fish Caught" (the
#' picklist from 2016) or a zero-catch code such as `NFC` (earlier editions), which is their own call; this takes
#' it as given and invents no effort threshold. A site is flagged `nfc` when nothing at it was caught and either
#' the submitter recorded no fish (`nfc_source = "submitted"`) or a count of 0 was entered with effort recorded
#' (`"derived"`). Blank counts are never read as zero: the derived branch needs a count to have been entered.
#' Editions record no fish per trap or pass, so one empty trap beside a full one is not a no-fish site;
#' `nfc_conflict` keeps that case visible. A site with no Step 2 record gets no row here, so joined to the site
#' table its `nfc` is `NA`, unknown rather than no fish.
#'
#' A record caught something when it names a species that is not a no-fish entry, unless its count is an explicit
#' 0, or when its count is above 0. `species_list` names every species entered and `species_caught` only those
#' caught, so an empty trap recorded as "RB, 0" lists RB without catching it. Effort and comments ride along, so
#' a reader can weigh a no-fish site ("electrofished 1200 m, nothing" against a brief dip net).
#'
#' Effort is read per method and per pass, by the pass reader [knw_fiss_visits()] uses (#381): a form repeats a
#' pass's seconds and length on each species row, so a pass (site × `method_number` × `haul_pass`, a missing number a
#' value of its own) counts them once. `total_ef_secs` and `total_ef_len_m` read the rows [knw_fiss_method()] reads
#' as electrofishing, `total_boat_ef_secs` and `total_boat_ef_len_m` those it reads as boat electrofishing; other
#' methods' seconds, and those of a row whose method is blank, are not effort here (a blank method is never guessed,
#' as [knw_fiss_visits()] reads it), though they still mark `effort_recorded`. Seconds sum over the passes and the length is the longest pass's (the
#' electrofished length where recorded, else the site's `length_m`); a pass whose rows disagree on seconds, length
#' or area leaves its site with none, and a site that records none reads `NA`, never 0.
#'
#' `total_fish` counts fish caught, so a total that is an estimate is left out of it (#391): one that is not a whole
#' number, or any total at a site where another is not (report 17042 estimated its totals from a subsample at its
#' high-abundance sites). A site whose every count is an estimate reads `NA`. The estimates are left out of
#' `total_fish` only: `caught`, `fish_counted` and the no-fish flags read every count as entered.
#'
#' Fish seen and not caught are not fish caught (#403). Given `seen`, the tracked list `data/fiss_seen_rows.csv` of
#' the Step 2 rows whose comments were read, each with the fish of its total seen and those it names beyond it, a row
#' is read with its seen fish left out:
#' a row whose every fish was seen, or whose method is an observation (a snorkel survey, a visual observation; read
#' by [knw_fiss_method()]), is not `caught`, and `total_fish` counts only fish in hand. `fish_seen` marks a site
#' where the forms say fish were seen, on a row's total or beyond it. `nfc` keeps meaning that nothing at the site was
#' caught, so a site whose only fish were seen is flagged `nfc`, with `nfc_source = "seen"` unless a no-fish entry was
#' also made there (`"submitted"` comes first), and a reader taking the flag as absence drops the sites with `fish_seen`
#' TRUE. Without `seen` nothing is read as seen and `fish_seen` is
#' `NA`.
#'
#' Moved from `scripts/0220-fiss-xls-parse-nfc.R` (#7).
#'
#' @param step2 `data.frame`, Step 2 rows as [knw_fiss_parse_step()] returns them, bound over workbooks:
#'   `site_key`, `sampling_method`, `haul_pass`, `species`, `total_number`, `ef_seconds`, `ef_length_m`,
#'   `length_m`, `width_m`, `soak_time`, `comments`, and where present `method_number` and `ef_width_m`. Cells may
#'   be character, as the sheets give them.
#' @param codes `data.frame`, `data/fdis_species_codes.csv`: `code`, `catch_class`. The codes whose class is
#'   `"zero_catch"` are the no-fish entries.
#' @param seen `NULL` or `data.frame`, `data/fiss_seen_rows.csv` read as character: one line per form row read, keyed
#'   by `report_id`, `site_key`, `species`, `sampling_method`, `method_number`, `haul_pass`, `total_number` and
#'   `comments`, with `n_rows`, `n_seen_in_total`, `n_seen_beyond` and `seen_species`. Given it, `step2` also needs
#'   `report_id` and `method_number`, and a line of a report `step2` holds that matches no form row stops.
#' @return A tibble, one row per `site_key`: `methods_used`, `n_records`, `total_ef_secs`, `total_ef_len_m`,
#'   `total_boat_ef_secs`, `total_boat_ef_len_m`, `max_soak_time`, `total_fish`, `fish_counted`, `species_list`,
#'   `any_no_fish`, `any_caught`,
#'   `species_caught`, `effort_recorded`, `comments_fish`, `fish_seen`, `nfc_conflict`, `nfc`, `nfc_source`.
#' @export
#' @examples
#' step2 <- data.frame(
#'   site_key        = c("1:1", "1:1", "1:2", "1:3", "1:4"),
#'   sampling_method = "EF",
#'   haul_pass       = c("1", "2", "1", "1", "1"),
#'   species         = c("Rainbow Trout", "No Fish Caught", "No Fish Caught", NA, NA),
#'   total_number    = c("4", NA, NA, "0", NA),
#'   ef_seconds      = c("300", "200", "450", "600", "500"),
#'   ef_length_m = NA, length_m = NA, width_m = NA, soak_time = NA, comments = NA)
#' codes <- data.frame(code = c("RB", "NFC"), catch_class = c("fish", "zero_catch"))
#' # 1:1 a pass with fish beside an empty one, 1:2 submitted no fish, 1:3 a zero count with effort,
#' # 1:4 effort and no count at all: not a no-fish site
#' knw_fiss_nfc(step2, codes)[, c("site_key", "any_caught", "nfc_conflict", "nfc", "nfc_source")]
#' # 2:1's 7 rainbow trout were seen, not caught: a no-fish site whose fish were seen
#' step2_seen <- data.frame(
#'   report_id = "2", site_key = "2:1", sampling_method = "EF", method_number = "1", haul_pass = "1",
#'   species = "Rainbow Trout", total_number = "7", ef_seconds = "400", ef_length_m = NA, length_m = NA,
#'   width_m = NA, soak_time = NA, comments = "Observed 7 rainbow trout. Not captured.")
#' seen <- cbind(step2_seen[, c("report_id", "site_key", "species", "sampling_method", "method_number",
#'                              "haul_pass", "total_number", "comments")],
#'               n_rows = "1", n_seen_in_total = "7", n_seen_beyond = NA, seen_species = NA)
#' knw_fiss_nfc(step2_seen, codes, seen)[, c("site_key", "total_fish", "fish_seen", "nfc", "nfc_source")]
knw_fiss_nfc <- function(step2, codes, seen = NULL) {
  chk::chk_data(step2)
  chk::check_names(step2, c("site_key", "sampling_method", "haul_pass", "species", "total_number", "ef_seconds",
                            "ef_length_m", "length_m", "width_m", "soak_time", "comments"))
  chk::chk_data(codes)
  chk::check_names(codes, c("code", "catch_class"))
  zero_catch_codes <- codes$code[codes$catch_class %in% "zero_catch"]
  if (!length(zero_catch_codes)) stop("codes has no zero_catch code", call. = FALSE)
  num <- function(x) .knw_fiss_num(x)
  # fish seen and not caught (#403): none read without the list, so the counts are as entered and fish_seen is NA
  sr <- if (is.null(seen)) {
    list(n_seen = rep(0, nrow(step2)), all_seen = rep(FALSE, nrow(step2)),
         beyond = data.frame(site_key = character()))
  } else {
    .knw_fiss_seen(step2, seen, zero_catch_codes)
  }
  s2 <- dplyr::mutate(
    step2,
    total_number = num(.data$total_number),
    estimated    = .knw_fiss_estimated(.data$site_key, .data$total_number),
    all_seen     = sr$all_seen,
    seen_any     = sr$all_seen | dplyr::coalesce(sr$n_seen, 0) > 0,
    # the fish in hand: a total less the fish of it that were seen
    total_number = .data$total_number - dplyr::coalesce(sr$n_seen, 0),
    ef_seconds   = num(.data$ef_seconds),
    ef_length_m  = num(.data$ef_length_m),
    soak_time    = num(.data$soak_time),
    is_no_fish   = stringr::str_detect(tolower(dplyr::coalesce(.data$species, "")), "no fish") |
      toupper(trimws(dplyr::coalesce(.data$species, ""))) %in% zero_catch_codes,
    caught       = !.data$is_no_fish & !.data$all_seen &
      ((nzchar(trimws(dplyr::coalesce(.data$species, ""))) & (is.na(.data$total_number) | .data$total_number > 0)) |
         dplyr::coalesce(.data$total_number, 0) > 0)
  )
  s2 <- dplyr::group_by(s2, .data$site_key)
  out <- dplyr::summarise(
    s2,
    # radix: a C-locale order, the same on every machine, so the tables reproduce (#402)
    methods_used    = paste(sort(unique(stats::na.omit(.data$sampling_method)), method = "radix"), collapse = "; "),
    n_records       = dplyr::n(),
    max_soak_time   = suppressWarnings(max(.data$soak_time, na.rm = TRUE)),
    total_counted   = sum(.data$total_number, na.rm = TRUE),
    # a site whose every count is an estimate counts none; one with no count at all keeps 0, as before #391
    total_fish      = if (any(!is.na(.data$total_number) & !.data$estimated)) {
      sum(.data$total_number[!.data$estimated], na.rm = TRUE)
    } else if (any(.data$estimated)) {
      NA_real_
    } else {
      0
    },
    fish_counted    = any(!is.na(.data$total_number)),
    species_list    = paste(sort(unique(stats::na.omit(.data$species[!.data$is_no_fish])), method = "radix"),
                            collapse = "; "),
    any_no_fish     = any(.data$is_no_fish, na.rm = TRUE),
    any_caught      = any(.data$caught, na.rm = TRUE),
    species_caught  = paste(sort(unique(stats::na.omit(.data$species[.data$caught])), method = "radix"),
                            collapse = "; "),
    effort_recorded = any(!is.na(.data$ef_seconds) | !is.na(.data$soak_time) | !is.na(.data$ef_length_m)),
    comments_fish   = paste(unique(stats::na.omit(as.character(.data$comments))), collapse = " | "),
    fish_seen       = any(.data$seen_any),
    .groups = "drop"
  )
  out$fish_seen <- if (is.null(seen)) NA else out$fish_seen | out$site_key %in% sr$beyond$site_key
  # effort per method, each pass once, through the reader knw_fiss_visits() shares (#381)
  method <- knw_fiss_method(as.character(step2$sampling_method))
  read_as <- c(ef = "electrofishing", boat_ef = "boat electrofishing")
  for (nm in names(read_as)) {
    pe <- .knw_fiss_pass_effort(step2[method %in% read_as[[nm]], , drop = FALSE])
    i <- match(out$site_key, pe$site_key)
    out[[paste0("total_", nm, "_secs")]] <- pe$seconds[i]
    out[[paste0("total_", nm, "_len_m")]] <- pe$length_m[i]
  }
  out <- dplyr::relocate(out, "total_ef_secs", "total_ef_len_m", "total_boat_ef_secs", "total_boat_ef_len_m",
                         .after = "n_records")
  dplyr::mutate(
    out,
    max_soak_time = ifelse(is.infinite(.data$max_soak_time), NA_real_, .data$max_soak_time),
    nfc_conflict  = .data$any_no_fish & .data$any_caught,
    # a site where fish were seen and none caught is a no-fish site too: nfc means no fish caught (#403)
    nfc           = !.data$any_caught & (.data$any_no_fish | .data$fish_seen %in% TRUE |
                                           (.data$fish_counted & .data$total_counted == 0 & .data$effort_recorded)),
    nfc_source    = dplyr::case_when(.data$nfc & .data$any_no_fish ~ "submitted",
                                     .data$nfc & .data$fish_seen %in% TRUE ~ "seen",
                                     .data$nfc ~ "derived",
                                     TRUE ~ NA_character_),
    total_counted = NULL
  )
}

# Step 2 totals that are estimates, not counts of fish caught (#391): a total that is not a whole number, and every
# total at a site (`site_key`, report:reference) where one is not. Report 17042: "Total numbers of fish were estimated
# from subsample at sites with high abundance", its estimated sites' whole-number totals among them. Read by
# knw_fiss_nfc() and scripts/0250. TRUE only where a total is entered.
.knw_fiss_estimated <- function(site_key, total_number) {
  n <- .knw_fiss_num(total_number)
  frac <- !is.na(n) & n != round(n)
  !is.na(n) & site_key %in% site_key[frac]
}

# The methods that record fish seen, not caught (#403): snorkel surveys and visual observation, as knw_fiss_method()
# reads them. Every fish of a row or a Step 3 fish recorded by one of them was seen.
.knw_fiss_observation <- function(method) {
  !is.na(method) & method %in% c("swimming/snorkeling", "visual observation above water", "VO")
}

# 0250's NA set: a cell holding one of these, after squishing, is empty
.knw_fiss_na_set <- c("", "NA", "na", "n/a", "N/A", "UN", "-")

# The key data/fiss_seen_rows.csv matches a Step 2 form row on (#403): report, site, species, method as recorded,
# method number, pass, total and comment, each squished with 0250's NA set read as NA, and the total as a number, so
# 0220's raw cells and 0250's re-read CSV give one key.
.knw_fiss_seen_key <- function(d) {
  txt <- function(x) {
    x <- stringr::str_squish(as.character(x))
    x[x %in% .knw_fiss_na_set] <- NA_character_
    x
  }
  cols_text <- c("report_id", "site_key", "species", "sampling_method", "method_number", "haul_pass", "comments")
  out <- lapply(d[cols_text], txt)
  tot <- .knw_fiss_num(txt(d$total_number))
  # each number on its own (format() gives a vector common digits), filled by position (ifelse() returns a logical for
  # no rows)
  out$total_number <- rep(NA_character_, length(tot))
  out$total_number[!is.na(tot)] <- vapply(tot[!is.na(tot)], format, character(1), digits = 15, scientific = FALSE,
                                          trim = TRUE)
  tibble::as_tibble(out[c(cols_text[1:6], "total_number", "comments")])
}

# The fish seen and not caught in Step 2 (#403), read from the forms and the tracked list data/fiss_seen_rows.csv.
# Returns a list:
#   n_seen    numeric, aligned to step2's rows: the fish of the row's total that were seen (the list's
#             n_seen_in_total, or the whole total where the row's method is an observation and it records a fish; NA
#             where such a row names a species with no total), 0 elsewhere.
#   all_seen  logical, aligned to step2's rows: every fish the row records was seen (an observation method on a row
#             recording a fish, or a listed total all seen).
#   beyond    a tibble of the seen fish a comment names beyond its row's total, one row per species a list line names:
#             report_id, site_key, species (the list's seen_species, a label as the forms write one), sampling_method
#             (the row's as recorded), n_seen. n_seen_beyond and seen_species list several in parallel, `;` between.
# A list line of a report step2 holds must match form rows, as many as its n_rows; a line on a row whose method is an
# observation, with a blank n_seen_in_total, or naming more seen fish than the total, refuses. Lines of reports step2
# does not hold are not read (0250, which reads every report, refuses a line of a report no group parsed).
# `zero_catch` are the codes the forms use for no fish (data/fdis_species_codes.csv's zero_catch class).
.knw_fiss_seen <- function(step2, seen, zero_catch) {
  chk::chk_data(step2)
  chk::check_names(step2, c("report_id", "site_key", "species", "sampling_method", "method_number", "haul_pass",
                            "total_number", "comments"))
  chk::chk_data(seen)
  chk::check_names(seen, c("report_id", "site_key", "species", "sampling_method", "method_number", "haul_pass",
                           "total_number", "comments", "n_rows", "n_seen_in_total", "n_seen_beyond", "seen_species"))
  num <- .knw_fiss_num
  key_s2 <- .knw_fiss_seen_key(step2)
  key_ln <- .knw_fiss_seen_key(seen)
  paste_key <- function(k) do.call(paste, c(lapply(k, function(x) dplyr::coalesce(x, "\u0001")), sep = "\r"))
  k_s2 <- paste_key(key_s2)
  k_ln <- paste_key(key_ln)
  if (anyDuplicated(k_ln)) stop("data/fiss_seen_rows.csv lists one form row twice: ",
                                paste(unique(seen$site_key[duplicated(k_ln)]), collapse = ", "), call. = FALSE)
  tot <- num(key_s2$total_number)
  method <- knw_fiss_method(as.character(step2$sampling_method))
  obs <- .knw_fiss_observation(method)
  # an observation row records fish seen only where it records a fish at all, as knw_fiss_nfc() reads `caught`: not
  # a no-fish entry, and a named species with no count or a count above 0
  sp <- stringr::str_squish(as.character(step2$species))
  no_fish <- grepl("no fish", tolower(dplyr::coalesce(sp, ""))) | toupper(dplyr::coalesce(sp, "")) %in% zero_catch
  names_fish <- !no_fish & ((nzchar(dplyr::coalesce(sp, "")) & (is.na(tot) | tot > 0)) | dplyr::coalesce(tot, 0) > 0)
  n_seen <- ifelse(obs & names_fish, tot, 0)
  all_seen <- obs & names_fish
  read <- key_ln$report_id %in% key_s2$report_id
  in_total <- num(seen$n_seen_in_total)
  # several species beyond one row are listed in parallel, separated by `;`
  split <- function(x) {
    x <- as.character(x)
    if (is.na(x) || !nzchar(trimws(x))) character() else trimws(strsplit(x, ";", fixed = TRUE)[[1]])
  }
  beyond <- vector("list", sum(read))
  for (j in which(read)) {
    i <- which(k_s2 == k_ln[j])
    where <- paste0(seen$site_key[j], " ", seen$species[j], " (", seen$comments[j], ")")
    if (!length(i)) stop("data/fiss_seen_rows.csv: a line matches no form row: ", where, call. = FALSE)
    if (!isTRUE(length(i) == num(seen$n_rows[j])))
      stop("data/fiss_seen_rows.csv: a line matches ", length(i), " form rows, not its n_rows ", seen$n_rows[j], ": ",
           where, call. = FALSE)
    if (any(obs[i])) stop("data/fiss_seen_rows.csv lists a row whose method is an observation, which is read by its ",
                          "method: ", where, call. = FALSE)
    if (is.na(in_total[j])) stop("data/fiss_seen_rows.csv: n_seen_in_total is blank: ", where, call. = FALSE)
    s <- in_total[j]
    if (s < 0 || (s > 0 && (is.na(tot[i[1]]) || s > tot[i[1]])))
      stop("data/fiss_seen_rows.csv: n_seen_in_total is not within the row's total: ", where, call. = FALSE)
    # the identical rows each read the same, so each holds the same seen fish; the fish beyond the total are one
    # comment's, named once
    n_seen[i] <- s
    all_seen[i] <- s > 0 & s == tot[i]
    b <- num(split(seen$n_seen_beyond[j]))
    sp <- split(seen$seen_species[j])
    if (length(b) != length(sp) || anyNA(b) || any(b <= 0) || any(!nzchar(sp)))
      stop("data/fiss_seen_rows.csv: n_seen_beyond and seen_species name the same fish, in parallel, or nothing: ",
           where, call. = FALSE)
    if (length(b)) {
      beyond[[match(j, which(read))]] <- tibble::tibble(
        report_id = key_ln$report_id[j], site_key = key_ln$site_key[j], species = sp,
        sampling_method = key_s2$sampling_method[i[1]], n_seen = b
      )
    }
  }
  beyond <- dplyr::bind_rows(beyond)
  if (!nrow(beyond)) beyond <- tibble::tibble(report_id = character(), site_key = character(), species = character(),
                                              sampling_method = character(), n_seen = numeric())
  list(n_seen = n_seen, all_seen = all_seen, beyond = beyond)
}
