# The baselines register (`inst/method/baselines.csv`, #139, #280): one row per species x stage x part of link's
# `default` rule, holding the baseline value, the link version it is in (or `proposed`), what it rests on, its
# purpose and its standing. The standing is what the value rests on: `grounded` (a source gives it), `borrowed`
# (another model uses it and no source we hold gives it), `judgement` (professional judgement; no literature source
# gives the figure) or `placeholder` (nothing better is known). `.knw_baselines_check()` returns the problems it finds, one string each, so the test
# and a restore-the-bug run read the same verdict. Each group of checks runs only when its input is given: the
# rows alone (always), the cited sources (`root`, a source tree holding `data/`), and link's values (`link_repo`, a
# link checkout holding the tags `v<version>`).

.knw_baselines_cols <- c("species_code", "stage", "link_parameter", "value", "unit", "link_version", "source",
                         "purpose", "standing", "note")
.knw_baselines_parts <- c(gradient_max = "fraction", channel_width_min = "m", mad_min = "m3/s")
.knw_baselines_stages <- c(rear = "rearing", spawn = "spawning")

.knw_baselines_read <- function(path = system.file("method", "baselines.csv", package = "knowledge")) {
  utils::read.csv(path, colClasses = "character", na.strings = character(), check.names = FALSE)
}

# link's `default` thresholds at tag `v<version>` of a link checkout; NULL where the tag is absent (`rev-parse
# --verify --quiet` exits 1), and an error for any other failure (no repository, no git), which is not an absent tag
.knw_link_default_at <- function(link_repo, version) {
  tag <- paste0("v", version)
  ok <- suppressWarnings(system2("git", c("-C", shQuote(path.expand(link_repo)), "rev-parse", "--verify", "--quiet",
                                          paste0(tag, "^{commit}")), stdout = FALSE, stderr = FALSE))
  if (identical(ok, 1L)) return(NULL)
  if (!identical(ok, 0L)) stop("git could not read ", link_repo, " (exit ", ok, ")", call. = FALSE)
  f <- tempfile(fileext = ".csv")
  on.exit(unlink(f))
  path <- "inst/extdata/configs/default/parameters_habitat_thresholds.csv"
  st <- suppressWarnings(system2("git", c("-C", shQuote(path.expand(link_repo)), "show", paste0(tag, ":", path)), stdout = f, stderr = FALSE))
  if (!identical(st, 0L) || !file.exists(f) || file.size(f) == 0) {
    stop("could not read link's default thresholds at ", tag, " from ", link_repo, call. = FALSE)
  }
  utils::read.csv(f, stringsAsFactors = FALSE)
}

.knw_baselines_check <- function(reg, root = NULL, link_repo = NULL) {
  out <- character()
  bad <- function(i, ...) {
    out <<- c(out, paste0("row ", i, " (", reg$species_code[i], " ", reg$link_parameter[i], "): ", ...))
  }
  if (!identical(names(reg), .knw_baselines_cols)) {
    return(paste0("columns must be ", paste(.knw_baselines_cols, collapse = ", "), " in that order"))
  }
  if (!nrow(reg)) return("the register has no rows")
  key <- paste(reg$species_code, reg$stage, reg$link_parameter)
  for (k in unique(key[duplicated(key)])) out <- c(out, paste0("duplicate row for ", k))
  value <- suppressWarnings(as.numeric(reg$value))
  for (i in seq_len(nrow(reg))) {
    if (!grepl("^[A-Z]{2,4}$", reg$species_code[i])) bad(i, "species_code `", reg$species_code[i], "`")
    if (!reg$stage[i] %in% names(.knw_baselines_stages)) bad(i, "stage `", reg$stage[i], "`")
    part <- sub(paste0("^", reg$stage[i], "_"), "", reg$link_parameter[i])
    if (!startsWith(reg$link_parameter[i], paste0(reg$stage[i], "_")) || !part %in% names(.knw_baselines_parts)) {
      bad(i, "link_parameter is not one of link's threshold columns for stage ", reg$stage[i])
    } else if (!identical(reg$unit[i], .knw_baselines_parts[[part]])) {
      bad(i, "unit `", reg$unit[i], "`, where link's ", part, " is in ", .knw_baselines_parts[[part]])
    }
    if (is.na(value[i]) || value[i] <= 0) {
      bad(i, "value `", reg$value[i], "` is not a positive number")
    } else if (identical(part, "gradient_max") && value[i] >= 1) {
      bad(i, "a gradient is a fraction, not `", reg$value[i], "`")
    }
    if (!(reg$link_version[i] == "proposed" || grepl("^[0-9]+\\.[0-9]+\\.[0-9]+$", reg$link_version[i]))) {
      bad(i, "link_version `", reg$link_version[i], "` is neither a version nor `proposed`")
    }
    if (!reg$purpose[i] %in% c("biological", "screening")) bad(i, "purpose `", reg$purpose[i], "`")
    if (!reg$standing[i] %in% c("grounded", "borrowed", "judgement", "placeholder")) bad(i, "standing `", reg$standing[i], "`")
    src <- trimws(strsplit(reg$source[i], ";", fixed = TRUE)[[1]])
    # strsplit() drops a trailing empty field, so an empty source is also read off the text itself
    if (!length(src) || any(!nzchar(src)) || grepl("(^|;)\\s*(;|$)", reg$source[i])) bad(i, "an empty source")
    ok_form <- grepl("^literature_evidence:[0-9]+$", src) | grepl("^gr_use:[^:]+:[^:]+:[^:]+$", src) |
      src %in% c("hagen_segments", "start") | grepl("^borrowed:.+", src)
    for (s in src[!ok_form]) bad(i, "source `", s, "` is none of the register's forms")
    if (identical(reg$standing[i], "borrowed") && !any(startsWith(src, "borrowed:"))) {
      bad(i, "standing borrowed with no borrowed: source")
    }
    if (!nzchar(reg$note[i])) bad(i, "an empty note")
  }

  if (!is.null(root)) {
    lit <- utils::read.csv(file.path(root, "data", "literature_evidence.csv"), colClasses = "character",
                           na.strings = character())
    use <- utils::read.csv(file.path(root, "data", "gr_use.csv"), colClasses = "character", na.strings = character())
    hagen <- c("data-raw/grayling_segments.R", "scripts/logs/habitat/20261126_grayling_segments.txt")
    for (i in seq_len(nrow(reg))) {
      for (s in trimws(strsplit(reg$source[i], ";", fixed = TRUE)[[1]])) {
        if (startsWith(s, "literature_evidence:")) {
          r <- as.integer(sub("^literature_evidence:", "", s))
          if (is.na(r) || r < 1L || r > nrow(lit)) {
            bad(i, s, " is no data row of data/literature_evidence.csv")
          } else if (!identical(c(lit$species_code[r], lit$life_stage[r], lit$parameter[r]),
                                unname(c(reg$species_code[i], .knw_baselines_stages[reg$stage[i]],
                                         reg$link_parameter[i])))) {
            bad(i, s, " is ", lit$species_code[r], " ", lit$life_stage[r], " ", lit$parameter[r])
          }
        } else if (startsWith(s, "gr_use:")) {
          p <- strsplit(s, ":", fixed = TRUE)[[1]]
          if (!identical(reg$species_code[i], "GR")) bad(i, s, " is grayling's table")
          if (!any(use$response == p[2] & use$variable == p[3] & use$class == p[4])) {
            bad(i, s, " names no response, variable and class of data/gr_use.csv")
          }
        } else if (identical(s, "hagen_segments")) {
          for (f in hagen[!file.exists(file.path(root, hagen))]) bad(i, "hagen_segments: no ", f)
        }
      }
    }
  }

  if (!is.null(link_repo)) {
    for (v in setdiff(unique(reg$link_version), "proposed")) {
      thr <- .knw_link_default_at(link_repo, v)
      for (i in which(reg$link_version == v)) {
        if (is.null(thr)) {
          bad(i, "link has no tag v", v)
          next
        }
        row <- thr[thr$species_code == reg$species_code[i], , drop = FALSE]
        if (nrow(row) != 1L || !reg$link_parameter[i] %in% names(row)) {
          bad(i, "link's default at v", v, " has no ", reg$species_code[i], " ", reg$link_parameter[i])
          next
        }
        got <- as.numeric(row[[reg$link_parameter[i]]])
        if (is.na(got) || is.na(value[i]) || abs(got - value[i]) > 1e-9) {
          bad(i, "value ", reg$value[i], " where link's default at v", v, " holds ", got)
        }
      }
    }
  }
  out
}
