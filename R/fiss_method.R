#' Read a Fish Data Submission workbook's sampling method
#'
#' The Step 2 and Step 3 forms record a site's sampling method either as a code
#' (`EF`, `MT`) or spelled out (`electrofishing`, `Minnow trapping`). This reads
#' both forms alike: the four codes whose meaning is certain (`EF`, `MT`, `GN`,
#' `AG`) are spelled out, a label holding a lower-case letter is folded to lower
#' case, and any other code (`SN`, `TN`, `RS`, `VO`) is kept upper case as
#' recorded. `0250` and [knw_fiss_visits()] both read methods through it, so the
#' evidence and the effort read agree on which rows are electrofishing. Boat
#' electrofishing reads as `"boat electrofishing"`, its own method.
#'
#' @param x `character`, the forms' `sampling_method`.
#' @return `character`, the method as read, `NA` where `x` is `NA`.
#' @export
#' @examples
#' knw_fiss_method(c("EF", "electrofishing", " Electrofishing ", "boat electrofishing",
#'                   "MT", "Minnow trapping", "SN", "trap net", NA))
knw_fiss_method <- function(x) {
  chk::chk_character_or_factor(x)
  m <- stringr::str_squish(as.character(x))
  # the codes whose meaning is certain; a label with a lower-case letter folds to lower case, any other code stays
  spelled <- c(EF = "electrofishing", MT = "minnow trapping", GN = "gill netting", AG = "angling")
  out <- toupper(m)
  low <- stringr::str_detect(m, "[a-z]") %in% TRUE
  out[low] <- tolower(m[low])
  hit <- !is.na(m) & toupper(m) %in% names(spelled)
  out[hit] <- spelled[toupper(m[hit])]
  unname(out)
}
