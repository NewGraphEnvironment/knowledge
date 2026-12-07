# The check register (`inst/method/checks.csv`, #211, #232): the tuning's stability checks in the order every
# research page prints them, each with the tables and columns it reads, what it counts, the question it answers, its
# value, what that is set against (`limit`) and the way it points (`direction`), as R expressions over the tracked
# tables and the keys of `inst/method/settings.csv`. A direction is `reported` where no comparator exists: the page
# prints the value and draws no direction. `.knw_checks_check()` returns the register's problems as strings, so the
# test and a restore-the-bug run read the same verdict; `.knw_checks_eval()` evaluates every check for one key.

.knw_checks_cols <- c("check", "order", "tables", "columns", "counts", "question", "value", "limit", "direction",
                      "points", "settings", "issue", "note")

.knw_checks_read <- function(path = system.file("method", "checks.csv", package = "knowledge")) {
  utils::read.csv(path, colClasses = "character", na.strings = character(), check.names = FALSE)
}

.knw_settings_read <- function(path = system.file("method", "settings.csv", package = "knowledge")) {
  utils::read.csv(path, colClasses = "character", na.strings = character(), check.names = FALSE)
}

# a `;`-separated cell as a vector; an empty cell is no element
.knw_split <- function(x) {
  if (!nzchar(trimws(x))) return(character())
  trimws(strsplit(x, ";", fixed = TRUE)[[1]])
}

# `alias=path` pairs of a `tables` cell, as a named vector of paths
.knw_checks_tables <- function(x) {
  p <- .knw_split(x)
  stats::setNames(sub("^[^=]*=", "", p), sub("=.*$", "", p))
}

# what an expression reads: every `alias$column` for the aliases given (`dollars`), and every other name it uses as a
# value (`names`), leaving out the column after a `$`
.knw_checks_reads <- function(expr, aliases) {
  dollars <- character()
  nms <- character()
  walk <- function(e) {
    if (is.name(e)) {
      nms <<- c(nms, as.character(e))
    } else if (is.call(e)) {
      if (identical(e[[1]], as.name("$"))) {
        if (is.name(e[[2]]) && as.character(e[[2]]) %in% aliases) {
          dollars <<- c(dollars, paste0(as.character(e[[2]]), "$", as.character(e[[3]])))
        }
        walk(e[[2]])
        return(invisible())
      }
      args <- as.list(e)[-1]
      # an empty argument (`x[i, ]`) is the missing symbol, which cannot be bound to a name and read
      for (j in seq_along(args)) if (!(is.name(args[[j]]) && !nzchar(as.character(args[[j]])))) walk(args[[j]])
    }
  }
  walk(expr)
  list(dollars = unique(dollars), names = unique(nms))
}

.knw_checks_check <- function(reg, settings = .knw_settings_read()) {
  if (!identical(names(reg), .knw_checks_cols)) {
    return(paste0("columns must be ", paste(.knw_checks_cols, collapse = ", "), " in that order"))
  }
  if (!nrow(reg)) return("the register has no rows")
  out <- character()
  bad <- function(i, ...) out <<- c(out, paste0("row ", i, " (", reg$check[i], "): ", ...))
  for (k in unique(reg$check[duplicated(reg$check)])) out <- c(out, paste0("duplicate check ", k))
  if (!identical(reg$order, as.character(seq_len(nrow(reg))))) {
    out <- c(out, "order must run 1, 2, ... in the rows' order")
  }
  for (i in seq_len(nrow(reg))) {
    if (!grepl("^[a-z][a-z0-9_]*$", reg$check[i])) bad(i, "check `", reg$check[i], "` is not a lower-case name")
    tabs <- .knw_checks_tables(reg$tables[i])
    ok_tabs <- length(tabs) && all(grepl("^[a-z][a-z0-9_]*$", names(tabs))) && !anyDuplicated(names(tabs)) &&
      all(grepl("^data/[^=;]*<key>[^=;]*\\.csv$", tabs))
    if (!ok_tabs) {
      bad(i, "tables must be alias=data/...<key>...csv pairs with distinct lower-case aliases")
    }
    cols <- .knw_split(reg$columns[i])
    if (!length(cols) || any(!grepl("^[a-z][a-z0-9_]*\\$[A-Za-z0-9_.]+$", cols))) {
      bad(i, "columns must be alias$column names")
    }
    for (a in setdiff(unique(sub("\\$.*$", "", cols)), names(tabs))) bad(i, "column alias `", a, "` is no table")
    keys <- .knw_split(reg$settings[i])
    for (k in setdiff(keys, settings$key)) bad(i, "settings key `", k, "` is no key of settings.csv")
    for (f in c("counts", "question", "issue")) if (!nzchar(reg[[f]][i])) bad(i, "an empty ", f)
    if (nzchar(reg$issue[i]) && !grepl("^[0-9]+(;[0-9]+)*$", reg$issue[i])) bad(i, "issue `", reg$issue[i], "`")
    used <- character()
    for (f in c("value", "limit", "direction")) {
      if (f == "direction" && identical(reg$direction[i], "reported")) next
      e <- tryCatch(parse(text = reg[[f]][i], keep.source = FALSE), error = function(e) NULL)
      if (is.null(e) || length(e) != 1L) {
        bad(i, f, " does not parse as one R expression")
        next
      }
      rd <- .knw_checks_reads(e[[1]], names(tabs))
      used <- c(used, rd$dollars)
      # a settings key read as a bare name must be listed; `value` and `limit` are the direction's own
      for (s in intersect(rd$names, setdiff(settings$key, keys))) bad(i, f, " reads settings key `", s, "`, not listed")
    }
    if (identical(reg$direction[i], "reported")) {
      if (nzchar(reg$points[i])) bad(i, "a reported check points nowhere, so points is empty")
    } else if (!nzchar(reg$points[i])) {
      bad(i, "a check with a direction says what it points to")
    }
    for (u in setdiff(used, cols)) bad(i, "reads `", u, "`, which columns does not list")
    for (u in setdiff(cols, used)) bad(i, "columns lists `", u, "`, which no expression reads")
  }
  out
}

# a settings value as R reads it in a check: numbers as numbers, a `;` list as a vector
.knw_settings_value <- function(x) {
  v <- .knw_split(x)
  n <- suppressWarnings(as.numeric(v))
  if (length(v) && !anyNA(n)) n else v
}

# an environment for evaluating register and block expressions: base R only, with a strict `$` and `[[` for objects
# of class `knw_strict`, so a column or element the object lacks is an error and never NULL (S3 dispatch from an
# expression finds the methods here, where the expression is evaluated); an element that is NULL stops too
.knw_strict_env <- function() {
  env <- new.env(parent = baseenv())
  strict <- function(x, name, ...) {
    if (!is.character(name) || length(name) != 1L || !name %in% names(x)) {
      stop("no element `", paste(name, collapse = ""), "` here", call. = FALSE)
    }
    v <- .subset2(x, name)
    # an element that is NULL (a key with no flow pick) would read on as NULL, past this method: stop here instead
    if (is.null(v)) stop("element `", name, "` is NULL here", call. = FALSE)
    v
  }
  assign("$.knw_strict", strict, envir = env)
  assign("[[.knw_strict", strict, envir = env)
  env
}

# mark a list (recursively) or a data frame (not its columns) strict
.knw_strict <- function(x) {
  if (is.data.frame(x)) {
    class(x) <- unique(c("knw_strict", class(x)))
  } else if (is.list(x)) {
    x[] <- lapply(x, .knw_strict)
    class(x) <- unique(c("knw_strict", class(x)))
  }
  x
}

# one key's tables for a register row, read as character with the named columns converted, and the row's settings
.knw_checks_env <- function(row, key, root, settings) {
  env <- .knw_strict_env()
  tabs <- .knw_checks_tables(row$tables)
  cols <- .knw_split(row$columns)
  for (a in names(tabs)) {
    path <- file.path(root, gsub("<key>", key, tabs[[a]], fixed = TRUE))
    if (!file.exists(path)) stop("check ", row$check, ": no table ", path, call. = FALSE)
    d <- utils::read.csv(path, colClasses = "character", na.strings = character(), check.names = FALSE)
    want <- sub("^[^$]*\\$", "", cols[startsWith(cols, paste0(a, "$"))])
    miss <- setdiff(want, names(d))
    if (length(miss)) {
      stop("check ", row$check, ": ", tabs[[a]], " for ", key, " has no column ", paste(miss, collapse = ", "),
           call. = FALSE)
    }
    for (cl in want) d[[cl]] <- utils::type.convert(d[[cl]], as.is = TRUE, na.strings = c("", "NA"))
    assign(a, .knw_strict(d), envir = env)
  }
  for (k in .knw_split(row$settings)) {
    assign(k, .knw_settings_value(settings$value[settings$key == k]), envir = env)
  }
  env
}

# every check of the register for one key: check, value, limit (each a list cell, a number or named numbers),
# direction (`TRUE`, `FALSE` or `NA`; `NA` both where a stage does not run the check and where it is reported),
# reported, points
.knw_checks_eval <- function(key, root = ".", reg = .knw_checks_read(), settings = .knw_settings_read()) {
  prob <- .knw_checks_check(reg, settings)
  if (length(prob)) stop("the check register: ", paste(prob, collapse = "; "), call. = FALSE)
  out <- lapply(seq_len(nrow(reg)), function(i) {
    row <- reg[i, , drop = FALSE]
    env <- .knw_checks_env(row, key, root, settings)
    ev <- function(f) eval(parse(text = row[[f]], keep.source = FALSE)[[1]], env)
    value <- ev("value")
    limit <- ev("limit")
    for (v in list(value, limit)) {
      if (!is.atomic(v) || !length(v)) {
        stop("check ", row$check, " for ", key, ": value and limit must be atomic and not empty", call. = FALSE)
      }
    }
    reported <- identical(row$direction, "reported")
    direction <- NA
    if (!reported) {
      assign("value", value, envir = env)
      assign("limit", limit, envir = env)
      direction <- ev("direction")
      if (!is.logical(direction) || length(direction) != 1L) {
        stop("check ", row$check, " for ", key, ": direction must be one TRUE, FALSE or NA", call. = FALSE)
      }
    }
    data.frame(check = row$check, value = I(list(value)), limit = I(list(limit)), direction = direction,
               reported = reported, points = row$points)
  })
  do.call(rbind, out)
}
