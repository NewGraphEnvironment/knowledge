#' Join the FDIS rows that are one haul typed in once per species
#'
#' One row of the FDIS export's `visits.csv` is meant to be one electrofishing pass. Some crews entered a haul once per
#' species caught, so its fishing time and fished area repeat on every row, a visit's sum counts them several times, and
#' its rows read as repeat passes that never happened (#499). This joins the rows a tracked list names
#' (`data/fdis_split_hauls.csv`, read group by group; `data-raw/fdis_split_hauls.R` finds the groups) into one pass
#' each.
#'
#' A joined pass is the row the list's `haul` names, with its time and area counted once. The rows of a haul must be one
#' visit's and agree on method, date, fishing time and fished length and width: equal, or missing on every row. A row
#' that caught nothing is never part of a haul, since it may be a pass of its own. Rows the list reads otherwise (`haul`
#' blank) and rows it does not name are left as they are.
#'
#' @param passes `data.frame`, one row per export row: `KEY`, `site_visit`, `method_number`, `date`, `fishing_time_s`,
#'   `fished_length_m`, `fished_width_m`; any other column is carried from the row `haul` names.
#' @param hauls `data.frame`, the list: `KEY` and `haul`, the `KEY` of the row it joins (`NA` where left as recorded).
#' @param fish_keys `character`, every `KEY` with a fish code recorded on it.
#' @return A `list` of two: `passes`, the rows given with each haul's rows joined, in the order given, and `n_rows`, the
#'   export rows each pass holds; and `keys`, one row per row given, its `KEY` and the `pass_KEY` it went to, to carry
#'   the catch to the joined pass.
#' @seealso [knw_fdis_passes()], which takes the joined passes.
#' @export
#' @examples
#' # one haul of 300 s, typed in once for each of two species, then a second pass
#' passes <- data.frame(KEY = c("1_1_1_1_1", "1_1_1_1_2", "1_1_1_1_3"), site_visit = "1_1_1", method_number = 1L,
#'                      haul_or_pass = 1:3, date = as.Date("2013-07-02"), fishing_time_s = c(300, 300, 210),
#'                      fished_length_m = 50, fished_width_m = 2)
#' hauls <- data.frame(KEY = c("1_1_1_1_1", "1_1_1_1_2"), haul = "1_1_1_1_1")
#' h <- knw_fdis_hauls(passes, hauls, fish_keys = passes$KEY)
#' sum(passes$fishing_time_s)
#' sum(h$passes$fishing_time_s)
#' h$keys
knw_fdis_hauls <- function(passes, hauls, fish_keys) {
  chk::chk_data(passes)
  same <- c("site_visit", "method_number", "date", "fishing_time_s", "fished_length_m", "fished_width_m")
  chk::check_names(passes, c("KEY", same))
  chk::chk_data(hauls)
  chk::check_names(hauls, c("KEY", "haul"))
  chk::chk_character(fish_keys)
  if (anyDuplicated(passes$KEY)) stop("passes has a KEY more than once", call. = FALSE)
  if (anyDuplicated(hauls$KEY)) {
    stop("the haul list has a KEY more than once: ", hauls$KEY[duplicated(hauls$KEY)][1], call. = FALSE)
  }
  absent <- setdiff(hauls$KEY, passes$KEY)
  if (length(absent)) {
    stop("the haul list names a KEY the passes lack: ", paste(utils::head(absent, 5), collapse = ", "), call. = FALSE)
  }

  j <- hauls[!is.na(hauls$haul), c("KEY", "haul"), drop = FALSE]
  size <- table(j$haul)
  if (any(size < 2)) stop("a haul of one row: ", names(size)[size < 2][1], call. = FALSE)
  # the row a haul is named by is one of its own, so no haul can lead to another
  own <- j$haul[match(j$haul, j$KEY)]
  if (anyNA(own) || any(own != j$haul)) {
    stop("a haul named by a row that is not one of its own: ", j$haul[is.na(own) | own != j$haul][1], call. = FALSE)
  }
  no_fish <- setdiff(j$KEY, fish_keys)
  if (length(no_fish)) stop("a haul with a row that caught no fish: ", no_fish[1], call. = FALSE)
  a <- passes[match(j$KEY, passes$KEY), , drop = FALSE]
  b <- passes[match(j$haul, passes$KEY), , drop = FALSE]
  for (cc in same) {
    x <- a[[cc]]
    y <- b[[cc]]
    off <- !((is.na(x) & is.na(y)) | (!is.na(x) & !is.na(y) & x == y))
    if (any(off)) {
      stop("the rows of haul ", j$haul[off][1], " disagree on ", cc, " (", j$KEY[off][1], ")", call. = FALSE)
    }
  }

  to <- passes$KEY
  i <- match(j$KEY, to)
  to[i] <- j$haul
  out <- passes[passes$KEY == to, , drop = FALSE]
  out$n_rows <- as.integer(table(factor(to, levels = out$KEY)))
  if (!inherits(out, "tbl_df")) rownames(out) <- NULL
  list(passes = out, keys = dplyr::tibble(KEY = passes$KEY, pass_KEY = to))
}
