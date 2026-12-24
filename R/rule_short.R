# A rule of the tuning grid in the short form the articles' tables print (#500), such as
# ">= 2 m wide, <= 25 %; or <= 25 % above a >= 1 m3/s river within 500 m", written with the signs. Each article says
# under its table how to read it. A number is held to its unit and its sign by a no-break space, so a narrow column cannot part them. Slope
# limits keep three significant figures and distances turn to km at 1,000 m, as the articles' sentences print them
# (`.knw_rule_words()`, the research pages' form, does neither). It has a file of its own because the research pages pin
# R/tuning_report.R's md5.
.knw_rule_short <- function(rule) {
  if (!is.character(rule) || length(rule) != 1 || is.na(rule)) stop("give one rule, as a string", call. = FALSE)
  m <- regmatches(rule, regexec("^(mad|width)>=([0-9.]+)\\|g<=([0-9.]+)\\|(none|Q([0-9.]+)@D([0-9]+))$", rule))[[1]]
  if (!length(m)) stop("not a rule of the tuning grid: ", rule, call. = FALSE)
  nb <- "\u00a0"
  flow <- function(v) paste0("\u2265", nb, v, nb, "m\u00b3/s")
  size <- if (m[2] == "mad") flow(m[3]) else paste0("\u2265", nb, m[3], nb, "m wide")
  slope <- paste0("\u2264", nb, signif(100 * as.numeric(m[4]), 3), nb, "%")
  if (m[5] == "none") return(paste0(size, ", ", slope))
  d <- as.numeric(m[7])
  within <- if (d >= 1000) paste0(d / 1000, nb, "km") else paste0(d, nb, "m")
  paste0(size, ", ", slope, "; or ", slope, " above a ", flow(m[6]), " river within ", within)
}
