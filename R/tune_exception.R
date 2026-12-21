# The near-a-river exception's evidence on one key's scored grid (#63): the gap between the best rule with no exception
# and the best rule overall, in held-out deviance, and that exception-free rule's `se_diff`, the standard error of its
# difference from the grid's best (knw_tune_score()). 0 where the best rule carries no exception; NA where the grid
# holds no rule without one, which says nothing of the exception rather than that it costs nothing. `tune` is a
# `<key>_tune.csv` table or knw_tune_score()'s `rules`. scripts/0320-tune-run.R writes the two numbers to the summary
# (`exception_gap`, `exception_gap_se`) and data-raw/exception_evidence_check.R reads them on the published run.
.knw_exception_gap <- function(tune) {
  chk::check_names(tune, c("rule", "exc_q", "dev_heldout", "se_diff"))
  if (!nrow(tune)) stop("the grid holds no rule", call. = FALSE)
  best <- which.min(tune$dev_heldout)
  plain <- which(is.na(tune$exc_q))
  if (!length(plain)) {
    return(list(rule_no_exception = NA_character_, exception_gap = NA_real_, exception_gap_se = NA_real_))
  }
  bp <- plain[which.min(tune$dev_heldout[plain])]
  list(rule_no_exception = tune$rule[bp], exception_gap = tune$dev_heldout[bp] - tune$dev_heldout[best],
       exception_gap_se = tune$se_diff[bp])
}
