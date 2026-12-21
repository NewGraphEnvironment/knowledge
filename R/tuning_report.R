# One generated research page per tuned key (#211, #232): `research/tuning/<species>_<stage>.md`, written by
# `data-raw/tuning_reports.R` from the tracked tables and a hand-written block (`research/tuning/blocks/<page>.yml`),
# and `research/tuning/README.md`, the table across every key. The block holds the prose, with no typed digit outside a
# placeholder (`.knw_report_digits()`), and expectations (predicates over the facts) that stop the generator when a
# claim they test no longer holds; a claim with no expectation is not tested. The generator's own sentences and the
# register's questions are its own text. Nothing here touches a database, and a declared source must be tracked.

# the page stem of each key that can have a page
.knw_report_pages <- c(BT_rear = "bull_trout_rearing", BT_spawn = "bull_trout_spawning", CH_rear = "chinook_rearing",
                       CO_rear = "coho_rearing", GR_rear = "grayling_rearing", ST_rear = "steelhead_rearing",
                       WCT_rear = "westslope_cutthroat_rearing")

.knw_report_block_fields <- list(
  required = c("key", "title", "issues", "walk", "prior", "left_open", "not", "expect"),
  optional = c("draws", "literature", "sources", "allow")
)
.knw_report_lit_fields <- c("row", "citation_key", "page", "variable", "parameter", "bound", "value_min",
                            "value_max", "unit", "md5")

# ---- reading ---------------------------------------------------------------------------------------------------

# a tracked csv read as character, with every column converted as R reads it (blank is NA)
.knw_report_csv <- function(path) {
  if (!file.exists(path)) stop("no table ", path, call. = FALSE)
  d <- utils::read.csv(path, colClasses = "character", na.strings = character(), check.names = FALSE)
  d[] <- lapply(d, utils::type.convert, as.is = TRUE, na.strings = c("", "NA"))
  d
}

# the md5 of a csv's header and the given data rows (data row N is file line N + 1; no rows hashes the header alone);
# each row must sit on one line
.knw_lines_md5 <- function(path, rows) {
  l <- readLines(path, encoding = "UTF-8")
  d <- utils::read.csv(path, colClasses = "character", check.names = FALSE)
  if (length(l) != nrow(d) + 1L) {
    stop(path, ": a quoted field spans lines; rows cannot be told from lines", call. = FALSE)
  }
  rows <- as.integer(rows)
  if (anyNA(rows) || any(rows < 1L | rows > nrow(d))) {
    stop(path, ": no data row ", paste(rows, collapse = ", "), call. = FALSE)
  }
  tf <- tempfile(fileext = ".csv")
  on.exit(unlink(tf))
  writeLines(l[c(1L, rows + 1L)], tf, useBytes = TRUE)
  unname(tools::md5sum(tf))
}

.knw_md5 <- function(path) unname(tools::md5sum(path))

# ---- formatting ------------------------------------------------------------------------------------------------

# a page's computed numbers: whole numbers with thousands separators, others to `digits` decimals (a percentage goes
# through `.knw_pct()`, and numbers inside a table's strings, such as a rule, are printed as the table holds them)
# or three significant figures
.knw_fmt <- function(x, digits = NULL) {
  if (is.null(x) || !length(x)) stop("nothing to format", call. = FALSE)
  if (is.character(x)) return(paste(x, collapse = ", "))
  if (is.logical(x)) stop("a logical has no form on a page; write the words in the block", call. = FALSE)
  if (!is.numeric(x)) stop("cannot format a ", class(x)[1], call. = FALSE)
  one <- function(v) {
    if (is.na(v)) return("NA")
    if (!is.null(digits)) return(formatC(v, format = "f", digits = digits, big.mark = ","))
    if (abs(v - round(v)) < 1e-9) return(formatC(round(v), format = "d", big.mark = ","))
    format(signif(v, 3), big.mark = ",", scientific = FALSE, trim = TRUE, drop0trailing = TRUE)
  }
  paste(vapply(x, one, character(1)), collapse = ", ")
}

# a table's number as the table holds it (0.1049, not three figures' 0.105), whole numbers with thousands separators
.knw_fmt_held <- function(v) {
  if (is.na(v)) return("NA")
  if (abs(v - round(v)) < 1e-9) return(formatC(round(v), format = "d", big.mark = ","))
  format(v, digits = 15, scientific = FALSE, trim = TRUE)
}

# a fraction as a percentage, as the rules write gradients (0.0549 as 5.49 %)
.knw_pct <- function(x, digits = 2) {
  paste0(format(round(x * 100, digits), scientific = FALSE, trim = TRUE, drop0trailing = TRUE), " %")
}

# a rule of the tuning grid in words
.knw_rule_words <- function(rule) {
  m <- regmatches(rule, regexec("^(mad|width)>=([0-9.]+)\\|g<=([0-9.]+)\\|(none|Q([0-9.]+)@D([0-9]+))$", rule))[[1]]
  if (!length(m)) stop("not a rule of the tuning grid: ", rule, call. = FALSE)
  size <- if (m[2] == "mad") paste0("MAD \u2265 ", m[3], " m\u00b3/s") else paste0("channel width \u2265 ", m[3], " m")
  near <- if (m[5] == "none") "no near-a-river allowance" else
    paste0("a \u2265 ", m[6], " m\u00b3/s river within ", .knw_fmt(as.numeric(m[7])), " m")
  paste0(size, ", gradient \u2264 ", .knw_pct(as.numeric(m[4])), ", ", near)
}

# a rule's three parts in words, for a before/after table
.knw_report_rule_parts <- function(rule) {
  w <- strsplit(.knw_rule_words(rule), ", ", fixed = TRUE)[[1]]
  # the river's distance carries its own comma only past 999 m, inside "1,000": rejoin what the split cut
  c(size = w[1], gradient = w[2], near = paste(w[-(1:2)], collapse = ", "))
}

# ---- the block -------------------------------------------------------------------------------------------------

.knw_report_block <- function(path) {
  if (!requireNamespace("yaml", quietly = TRUE)) stop("yaml is needed to read a block", call. = FALSE)
  b <- yaml::read_yaml(path)
  where <- function(...) stop(basename(path), ": ", ..., call. = FALSE)
  if (!is.list(b) || is.null(names(b))) where("not a map of fields")
  f <- .knw_report_block_fields
  miss <- setdiff(f$required, names(b))
  if (length(miss)) where("no field ", paste(miss, collapse = ", "))
  extra <- setdiff(names(b), c(f$required, f$optional))
  if (length(extra)) where("unknown field ", paste(extra, collapse = ", "))
  str1 <- function(x, what) {
    if (!is.character(x) || length(x) != 1L || is.na(x)) {
      where(what, " must be one quoted string or block scalar (YAML read it as ",
            if (is.null(x)) "NULL" else class(x)[1], ")")
    }
    x
  }
  for (k in setdiff(f$required, "expect")) str1(b[[k]], k)
  if (!is.null(b$draws)) str1(b$draws, "draws")
  maps <- function(field, keys) {
    x <- b[[field]]
    if (is.null(x)) return(list())
    if (!is.list(x) || !is.null(names(x))) where(field, " must be a list of entries")
    lapply(seq_along(x), function(i) {
      e <- x[[i]]
      if (!is.list(e) || !setequal(names(e), keys)) {
        where(field, " entry ", i, " must have exactly ", paste(keys, collapse = ", "))
      }
      for (k in keys) str1(e[[k]], paste0(field, " entry ", i, " ", k))
      e[keys]
    })
  }
  b$expect <- maps("expect", c("name", "test"))
  if (!length(b$expect)) where("no expectation")
  b$literature <- maps("literature", .knw_report_lit_fields)
  b$sources <- maps("sources", c("name", "path"))
  b$allow <- maps("allow", c("text", "why"))
  for (e in b$expect) {
    ex <- tryCatch(parse(text = e$test), error = function(x) NULL)
    if (is.null(ex) || length(ex) != 1L) {
      where("expectation `", e$name, "` is not one R expression")
    }
  }
  b
}

# the prose fields a block holds, by name
.knw_report_prose <- function(b) {
  k <- c("title", "issues", "walk", "prior", "draws", "left_open", "not")
  k <- k[vapply(k, function(x) !is.null(b[[x]]), logical(1))]
  stats::setNames(lapply(k, function(x) b[[x]]), k)
}

# block prose may hold a digit only inside a placeholder, in an issue reference (`#211`, `link#331`), in the word md5
# or in a literal the block allows with its reason
.knw_report_digits <- function(b) {
  out <- character()
  for (k in names(.knw_report_prose(b))) {
    txt <- .knw_report_prose(b)[[k]]
    ph <- regmatches(txt, gregexpr("\\{[^{}]+\\}", txt))[[1]]
    for (x in ph) {
      lit <- .knw_report_literals(substr(x, 2L, nchar(x) - 1L))
      if (length(lit)) out <- c(out, paste0(k, ": a typed number inside a placeholder (", x, ")"))
    }
    t <- gsub("\\{[^{}]*\\}", "", txt)
    t <- gsub("(^|[^A-Za-z0-9])([A-Za-z]+)?#[0-9]+(?![0-9]|\\s*%)", "\\1", t, perl = TRUE)
    t <- gsub("\\bmd5\\b", "", t, perl = TRUE)
    for (a in b$allow) t <- gsub(a$text, "", t, fixed = TRUE)
    # any digit, ASCII or not, bar the superscripts of a unit (cubic metres per second)
    hit <- regmatches(t, gregexpr("[^ ]*(?![\u00b2\u00b3])\\p{N}[^ ]*", t, perl = TRUE))[[1]]
    if (length(hit)) out <- c(out, paste0(k, ": a typed number (", paste(unique(hit), collapse = " "), ")"))
  }
  out
}

# the numeric literals of a placeholder, and its string constants holding a digit, that are not a cited row's number
# (`lrow()`, `yr()`) or a formatter's digits (the second argument of `num()` or `pct()`); an expression that does not
# parse is left to the fill, which stops
.knw_report_literals <- function(code) {
  e <- tryCatch(parse(text = code, keep.source = FALSE), error = function(x) NULL)
  if (is.null(e)) return(character())
  out <- character()
  walk <- function(x, ok = FALSE) {
    if (is.numeric(x) && !ok) out <<- c(out, format(x))
    # a digit inside a string constant (`{"0.75"}`, `{rule("mad>=0.5|g<=0.07|none")}`) is typed too
    if (is.character(x) && !ok && any(grepl("(?![\u00b2\u00b3])\\p{N}", x, perl = TRUE))) out <<- c(out, x)
    if (!is.call(x)) return(invisible())
    fn <- if (is.name(x[[1]])) as.character(x[[1]]) else ""
    args <- as.list(x)[-1]
    for (j in seq_along(args)) {
      if (is.name(args[[j]]) && !nzchar(as.character(args[[j]]))) next
      walk(args[[j]], ok = fn %in% c("lrow", "yr") || (fn %in% c("num", "pct") && j == 2L))
    }
    if (!is.name(x[[1]])) walk(x[[1]])
  }
  for (x in as.list(e)) walk(x)
  out
}

# ---- the facts -------------------------------------------------------------------------------------------------

# the tune row of a rule as a list, with its words
.knw_report_row <- function(tune, rule) {
  r <- tune[tune$rule == rule, , drop = FALSE]
  if (nrow(r) != 1L) stop("the tuning table holds ", nrow(r), " rows of rule ", rule, call. = FALSE)
  r <- as.list(r)
  r$words <- .knw_rule_words(rule)
  r
}

# the best converged rule among the rows given, or NULL where none is
.knw_report_best <- function(tune, keep) {
  t <- tune[keep & tune$converged %in% TRUE, , drop = FALSE]
  if (!nrow(t)) return(NULL)
  t <- t[order(t$ddev_best, t$rule, method = "radix"), , drop = FALSE]
  .knw_report_row(tune, t$rule[1])
}

.knw_report_facts <- function(key, root, block = NULL) {
  if (!key %in% names(.knw_report_pages)) stop("no page is named for key ", key, call. = FALSE)
  p <- function(...) file.path(root, ...)
  sp <- sub("_.*$", "", key)
  st <- sub("^[^_]*_", "", key)
  summ <- .knw_report_csv(p("data", "tune", paste0(key, "_summary.csv")))
  if (nrow(summ) != 1L) stop(key, "_summary.csv must hold one row", call. = FALSE)
  summ <- as.list(summ)
  tune <- .knw_report_csv(p("data", "tune", paste0(key, "_tune.csv")))
  record <- as.list(.knw_report_csv(p("data", "tune", paste0(key, "_grades_record.csv"))))
  honest <- .knw_report_csv(p("data", "tune", paste0(key, "_honest.csv")))
  cmp <- .knw_report_csv(p("data", "compare", paste0(key, "_compare.csv")))
  chg <- .knw_report_csv(p("data", "compare", paste0(key, "_change.csv")))
  thr <- .knw_report_csv(p("data", "thresholds.csv"))
  thr <- thr[thr$species_code == sp & thr$stage == st, , drop = FALSE]

  # what the run check refuses
  pick <- summ$rule_recommended
  same <- function(a, b, what) {
    if (!identical(as.character(a), as.character(b))) {
      stop(key, ": ", what, " (", paste(a, collapse = ", "), " against ", paste(b, collapse = ", "), ")", call. = FALSE)
    }
  }
  same(record$tune_run, summ$tune_run, "the grade record's tuning run is not the summary's")
  same(record$run_uid, summ$run_uid, "the grade record's link build is not the summary's")
  same(record$evidence_md5, summ$evidence_md5, "the grade record's evidence is not the summary's")
  same(record$rule, pick, "the grade record's rule is not the summary's pick")
  for (x in list(list(cmp, "_compare.csv"), list(chg, "_change.csv"))) {
    bad <- unique(x[[1]]$tuned_rule[x[[1]]$tuned_rule != pick])
    if (length(bad)) {
      stop(key, x[[2]], "'s tuned_rule ", paste(bad, collapse = ", "), " is not the summary's pick ", pick,
           call. = FALSE)
    }
  }
  bad <- unique(cmp$config_sha[cmp$config_sha != record$link_sha])
  if (length(bad)) {
    stop(key, "_compare.csv's config_sha ", paste(bad, collapse = ", "), " is not the grade record's link_sha",
         call. = FALSE)
  }
  if (!nrow(thr)) stop("data/thresholds.csv has no ", key, " rows", call. = FALSE)
  bad <- unique(thr$rule[thr$rule != pick])
  if (length(bad)) {
    stop("data/thresholds.csv's ", key, " rule ", paste(bad, collapse = ", "), " is not the summary's pick",
         call. = FALSE)
  }

  dflt <- tune$rule[tune$is_default %in% TRUE]
  if (length(dflt) != 1L) stop(key, "_tune.csv must mark one default rule", call. = FALSE)
  rows <- list(pick = .knw_report_row(tune, pick), default = .knw_report_row(tune, dflt),
               best = .knw_report_row(tune, summ$rule_best))
  if (!is.na(summ$rule_link_tuned)) rows$link_tuned <- .knw_report_row(tune, summ$rule_link_tuned)
  if (!is.na(summ$rule_recommended_flow)) rows$flow <- .knw_report_row(tune, summ$rule_recommended_flow)
  pk <- rows$pick
  without <- list(
    near_river = .knw_report_best(tune, is.na(tune$exc_q)),
    other_size = .knw_report_best(tune, tune$size_var != pk$size_var),
    default_gradient = .knw_report_best(tune, abs(tune$grad_max - rows$default$grad_max) < 1e-12)
  )
  region <- tune[tune$in_region %in% TRUE, , drop = FALSE]

  structure <- unique(cmp$tuned_structure)
  if (length(structure) != 1L) stop(key, "_compare.csv names ", length(structure), " tuned structures", call. = FALSE)
  # the comparison's totals are its `ALL` row; the groups are every other row
  door <- cmp[cmp$structure == structure, , drop = FALSE]
  all_row <- door[door$watershed_group_code == "ALL", , drop = FALSE]
  if (nrow(all_row) != 1L) stop(key, "_compare.csv has ", nrow(all_row), " ALL rows for ", structure, call. = FALSE)
  door <- door[door$watershed_group_code != "ALL", , drop = FALSE]
  door <- door[order(door$watershed_group_code, method = "radix"), , drop = FALSE]
  tot <- function(x) all_row[[x]]
  # a group where `default` draws nothing has no change to measure (its `change_pct` is 0/0, written blank, or x/0,
  # written Inf); a change that is not finite where `default` draws km is neither, and stops
  blank <- door$default_km == 0
  if (any(!blank & !is.finite(door$change_pct))) {
    stop(key, "_compare.csv has a change_pct that is not finite where default draws km: ",
         paste(door$watershed_group_code[!blank & !is.finite(door$change_pct)], collapse = ", "), call. = FALSE)
  }
  meas <- door[!blank, , drop = FALSE]
  if (!nrow(meas)) stop(key, "_compare.csv has no group with a change to measure", call. = FALSE)
  ord <- order(meas$change_pct, meas$watershed_group_code, method = "radix")
  draws <- list(
    structure = structure, groups = nrow(door), accessible_km = tot("accessible_km"), default_km = tot("default_km"),
    tuned_km = tot("tuned_km"), gained_km = tot("gained_km"), lost_km = tot("lost_km"),
    gained_exception_km = tot("gained_exception_km"), default_graded_km = tot("default_graded_km"),
    tuned_graded_km = tot("tuned_graded_km"), change_pct = tot("change_pct"),
    groups_measured = nrow(meas), groups_gaining = sum(meas$tuned_km > meas$default_km),
    median_pct = stats::median(meas$change_pct),
    least = as.list(meas[ord[1], c("watershed_group_code", "change_pct", "tuned_km", "default_km")]),
    most = as.list(meas[ord[nrow(meas)], c("watershed_group_code", "change_pct", "tuned_km", "default_km")]),
    unmeasured = door$watershed_group_code[blank], unmeasured_tuned_km = sum(door$tuned_km[blank]),
    default_label = unique(door$default_rule)
  )
  # the change by direction and reason, summed over stream orders, with the order-1 streams' share beside it
  chg <- chg[chg$structure == structure, , drop = FALSE]
  grp <- paste(chg$direction, chg$reason, sep = "\r")
  u <- sort(unique(grp), method = "radix")
  chg <- data.frame(direction = sub("\r.*$", "", u), reason = sub("^.*\r", "", u),
                    km = vapply(u, function(g) sum(chg$km[grp == g]), numeric(1)),
                    km_order1 = vapply(u, function(g) sum(chg$km[grp == g & as.character(chg$order) == "1"]),
                                       numeric(1)),
                    row.names = NULL)
  chg <- chg[order(chg$direction, -chg$km, chg$reason, method = "radix"), , drop = FALSE]
  fp <- p("data", "compare", "floodplain.csv")
  # whether every floodplain row of the key names this tuning run; no code prints their hectares either way
  fp_named <- FALSE
  if (file.exists(fp)) {
    fpd <- utils::read.csv(fp, colClasses = "character", check.names = FALSE)
    fpd <- fpd[fpd$species_code == sp & fpd$stage == st, , drop = FALSE]
    fp_named <- "tune_run" %in% names(fpd) && nrow(fpd) > 0 && all(fpd$tune_run == summ$tune_run)
  }

  base <- .knw_report_csv(p("inst", "method", "baselines.csv"))
  base <- base[base$species_code == sp & base$stage == st, , drop = FALSE]
  timing <- .knw_report_csv(p("data", "life_history_timing.csv"))
  timing <- timing[timing$species_code == sp, , drop = FALSE]
  timing <- timing[order(timing$wsg_code, timing$start, timing$life_stage, method = "radix"), , drop = FALSE]

  facts <- list(key = key, page = .knw_report_pages[[key]], species_code = sp, stage = st, summary = summ,
                pick = pk, default = rows$default, best = rows$best, link_tuned = rows$link_tuned,
                flow = rows$flow, without = without, region = region, thresholds = thr,
                checks = .knw_checks_eval(key, root, reg = .knw_checks_read(p("inst", "method", "checks.csv")),
                                          settings = .knw_settings_read(p("inst", "method", "settings.csv"))),
                register = .knw_checks_read(p("inst", "method", "checks.csv")), record = record, honest = honest,
                draws = draws, change = chg,
                floodplain_named = fp_named, baselines = base, timing = timing, lit = list(), src = list())
  if (!is.null(block)) {
    if (!identical(block$key, key)) stop("the block is ", block$key, "'s, not ", key, "'s", call. = FALSE)
    lit_path <- p("data", "literature_evidence.csv")
    lit <- utils::read.csv(lit_path, colClasses = "character", na.strings = character(), check.names = FALSE)
    for (e in block$literature) {
      r <- suppressWarnings(as.integer(e$row))
      if (is.na(r) || r < 1L || r > nrow(lit)) stop("literature row ", e$row, " is no data row", call. = FALSE)
      for (k in setdiff(.knw_report_lit_fields, c("row", "md5"))) {
        if (!identical(lit[[k]][r], e[[k]])) {
          stop("literature row ", r, "'s ", k, " is `", lit[[k]][r], "`, where the block expects `", e[[k]], "`",
               call. = FALSE)
        }
      }
      got <- .knw_lines_md5(lit_path, r)
      if (!identical(got, e$md5)) {
        stop("literature row ", r, "'s line has md5 ", got, ", where the block expects ", e$md5, call. = FALSE)
      }
      facts$lit[[paste0("r", r)]] <- as.list(lit[r, , drop = FALSE])
    }
    for (s in block$sources) {
      path <- p(s$path)
      if (grepl("^(/|~)|(^|/)\\.\\.(/|$)", s$path)) {
        stop("declared source ", s$path, " is outside the tree", call. = FALSE)
      }
      if (!file.exists(path)) stop("declared source ", s$path, " is not in the tree", call. = FALSE)
      if (dir.exists(file.path(root, ".git")) || file.exists(file.path(root, ".git"))) {
        tracked <- suppressWarnings(system2("git", c("-C", shQuote(root), "ls-files", "--error-unmatch", "--",
                                                     shQuote(s$path)), stdout = FALSE, stderr = FALSE))
        if (!identical(tracked, 0L)) stop("declared source ", s$path, " is not tracked", call. = FALSE)
      }
      facts$src[[s$name]] <- if (grepl("\\.rds$", path)) readRDS(path) else .knw_report_csv(path)
    }
  }
  facts
}

# what a page is pinned to: the md5 of the files the generator reads for it (whole file, or its rows), the check
# register's tables taken from its `tables` column, the generator's code and whether the key's article exists;
# `block_rel` is the block's path from the root
.knw_report_pins <- function(facts, root, block = NULL, block_rel = NULL) {
  p <- function(...) file.path(root, ...)
  k <- facts$key
  sp <- facts$species_code
  st <- facts$stage
  files <- c(paste0("data/tune/", k, "_", c("summary", "tune", "honest", "seeds", "smoke", "grades_record"), ".csv"),
             paste0("data/compare/", k, "_", c("compare", "change", "checks"), ".csv"),
             "inst/method/checks.csv", "inst/method/settings.csv", "R/tuning_report.R", "R/checks_register.R",
             "R/rows_md5.R")
  reg <- .knw_checks_read(p("inst", "method", "checks.csv"))
  regt <- unique(unlist(lapply(reg$tables, function(x) gsub("<key>", k, .knw_checks_tables(x), fixed = TRUE))))
  files <- c(files, sort(setdiff(regt, files), method = "radix"))
  out <- data.frame(source = files, rows = "all", md5 = vapply(p(files), .knw_md5, character(1)))
  add <- function(source, rows, md5) out <<- rbind(out, data.frame(source = source, rows = rows, md5 = md5))
  add("data/thresholds.csv", paste(sp, st), .knw_rows_md5(p("data", "thresholds.csv"), sp, st))
  # a key may have no baselines rows: the header alone is pinned then
  bl <- utils::read.csv(p("inst", "method", "baselines.csv"), colClasses = "character", check.names = FALSE)
  br <- which(bl$species_code == sp & bl$stage == st)
  add("inst/method/baselines.csv", if (length(br)) paste(sp, st) else "header (no rows)",
      .knw_lines_md5(p("inst", "method", "baselines.csv"), br))
  fp <- p("data", "compare", "floodplain.csv")
  add("data/compare/floodplain.csv", "all", if (file.exists(fp)) .knw_md5(fp) else "absent")
  art <- paste0("vignettes/tuning-", gsub("_", "-", facts$page), ".Rmd")
  add(art, "exists", if (file.exists(p(art))) "yes" else "no")
  tl <- utils::read.csv(p("data", "life_history_timing.csv"), colClasses = "character", check.names = FALSE)
  tr <- which(tl$species_code == sp)
  add("data/life_history_timing.csv", if (length(tr)) paste(sp, "rows") else "header (no rows)",
      .knw_lines_md5(p("data", "life_history_timing.csv"), tr))
  if (!is.null(block)) {
    lr <- vapply(block$literature, function(e) as.integer(e$row), integer(1))
    lr <- sort(lr, method = "radix")
    if (length(lr)) {
      add("data/literature_evidence.csv", paste("rows", paste(lr, collapse = ", ")),
          .knw_lines_md5(p("data", "literature_evidence.csv"), lr))
    }
    for (s in block$sources) add(s$path, "all", .knw_md5(p(s$path)))
    add(block_rel, "all", .knw_md5(p(block_rel)))
  }
  rownames(out) <- NULL
  out
}

# ---- rendering a block's prose -----------------------------------------------------------------------------------

# an environment for a block's placeholders and expectations: the facts, strictly, and three formatters
.knw_report_env <- function(facts) {
  env <- .knw_strict_env()
  assign("facts", .knw_strict(facts), envir = env)
  assign("num", function(x, digits = NULL) .knw_fmt(x, digits), envir = env)
  assign("pct", function(x, digits = 2) .knw_pct(x, digits), envir = env)
  assign("rule", function(x) .knw_rule_words(x), envir = env)
  # a cited literature row named by its number, and the year of its citation key; each must be a row the block cites
  cited <- function(n) {
    k <- paste0("r", n)
    if (!k %in% names(facts$lit)) stop("literature row ", n, " is not cited by the block", call. = FALSE)
    facts$lit[[k]]
  }
  assign("lrow", function(n) {
    cited(n)
    paste("row", n)
  }, envir = env)
  assign("yr", function(n) {
    y <- regmatches(cited(n)$citation_key, regexpr("[0-9]{4}", cited(n)$citation_key))
    if (length(y) != 1L) stop("literature row ", n, "'s citation key carries no year", call. = FALSE)
    y
  }, envir = env)
  env
}

.knw_report_fill <- function(text, env, field) {
  m <- gregexpr("\\{[^{}]+\\}", text)
  ph <- regmatches(text, m)[[1]]
  vals <- vapply(ph, function(x) {
    e <- substr(x, 2L, nchar(x) - 1L)
    v <- tryCatch(eval(parse(text = e, keep.source = FALSE)[[1]], env),
                  error = function(err) stop(field, ": placeholder {", e, "}: ", conditionMessage(err), call. = FALSE))
    .knw_fmt(v)
  }, character(1))
  regmatches(text, m) <- list(unname(vals))
  .knw_report_unwrap(text)
}

# a block's wrapped prose as the page writes it: a paragraph on one line, a list item ("- ") on one line, paragraphs
# apart at a blank line
.knw_report_unwrap <- function(text) {
  out <- character()
  for (l in strsplit(text, "\n", fixed = FALSE)[[1]]) {
    if (!nzchar(trimws(l))) {
      out <- c(out, "")
    } else if (grepl("^- ", l) || !length(out) || !nzchar(out[length(out)])) {
      out <- c(out, trimws(l, "right"))
    } else {
      out[length(out)] <- paste(out[length(out)], trimws(l))
    }
  }
  paste(out, collapse = "\n")
}

.knw_report_expect <- function(block, env) {
  for (e in block$expect) {
    r <- tryCatch(eval(parse(text = e$test, keep.source = FALSE)[[1]], env),
                  error = function(err) stop("expectation `", e$name, "`: ", conditionMessage(err), call. = FALSE))
    if (!(is.logical(r) && length(r) == 1L && isTRUE(r))) {
      stop("expectation `", e$name, "` does not hold (", paste(utils::capture.output(print(r)), collapse = " "), ")",
           call. = FALSE)
    }
  }
  invisible(TRUE)
}

# ---- the page ----------------------------------------------------------------------------------------------------

.knw_md_table <- function(d) {
  esc <- function(x) gsub("|", "\\|", x, fixed = TRUE)
  c(paste0("| ", paste(esc(names(d)), collapse = " | "), " |"),
    paste0("|", paste(rep("---", ncol(d)), collapse = "|"), "|"),
    apply(d, 1, function(r) paste0("| ", paste(esc(r), collapse = " | "), " |")))
}


.knw_site <- "https://newgraphenvironment.github.io/knowledge/articles/"

.knw_report_render <- function(facts, block, pins, root) {
  env <- .knw_report_env(facts)
  .knw_report_expect(block, env)
  fill <- function(field) .knw_report_fill(block[[field]], env, field)
  s <- facts$summary
  pk <- facts$pick
  df <- facts$default
  f1 <- function(x) .knw_fmt(x, 1)
  km <- function(x) .knw_fmt(round(x))
  rate <- function(x) paste0(.knw_fmt(100 * x, 1), " %")
  sp_name <- gsub("_", " ", sub("_[^_]*$", "", facts$page))
  stage_word <- sub("^.*_", "", facts$page)
  # what the key measured: rearing's response is the species caught (`U`), spawning's spawner evidence (`S`,
  # `knw_spawner_evidence()`), whose population is visits that caught the species and maturity-coded one of its fish
  resp <- s$response
  if (is.null(resp) || length(resp) != 1L || !resp %in% c("U", "S")) {
    stop(facts$key, "_summary.csv's response is not U or S", call. = FALSE)
  }
  outcomes <- if (resp == "U") paste(sp_name, "caught and missed") else "spawner evidence found and not found"
  n_word <- function(n, one, many) paste(km(n), if (isTRUE(all.equal(n, 1))) one else many)
  settings <- .knw_settings_read(file.path(root, "inst", "method", "settings.csv"))
  setting <- function(k) .knw_settings_value(settings$value[settings$key == k])
  article <- paste0("tuning-", gsub("_", "-", facts$page))
  has_article <- file.exists(file.path(root, "vignettes", paste0(article, ".Rmd")))
  lines <- character()
  add <- function(...) lines <<- c(lines, ...)
  para <- function(...) add(paste0(...), "")

  # 1. the header
  add(paste0("# ", fill("title")), "")
  # the run's own date, so the page carries no wall-clock date and a regeneration of the same tables is the same page
  run_date <- sub("^([0-9]{4})([0-9]{2})([0-9]{2})_.*$", "\\1-\\2-\\3", s$tune_run)
  para("**Verified:** ", run_date, ", the date of tuning run `", s$tune_run, "`, on link build `", s$run_uid,
       "` (link ",
       facts$record$link_version,
       ", `", substr(facts$record$link_sha, 1, 8), "`) \u00b7 **Issues:** ", fill("issues"),
       " \u00b7 **Produced by:** `data-raw/tuning_reports.R` from the tables under \"Provenance\"",
       " \u00b7 **Status:** generated ",
       "from the published tables; nothing on this page is applied in link.")
  para("This page is generated. Edit its prose in `research/tuning/blocks/", facts$page, ".yml` and run `KEYS=",
       facts$key, " Rscript data-raw/tuning_reports.R`; never edit the page. The method is the methodology article, <",
       .knw_site, "tuning-method.html>.")

  # 2. the plain-language walk
  add("## In plain words", "")
  para(fill("walk"))
  pp <- .knw_report_rule_parts(pk$rule)
  dp <- .knw_report_rule_parts(df$rule)
  ba <- data.frame(c("Stream size", "Gradient", "Near a river", "Held-out score (lower is better)",
                     paste0("Stream km drawn (", facts$draws$structure, ")")),
                   c(dp, f1(df$dev_heldout), km(facts$draws$default_km)),
                   c(pp, f1(pk$dev_heldout), km(facts$draws$tuned_km)))
  names(ba) <- c(" ", "link's default", "tuned")
  add(.knw_md_table(ba), "")

  # 3. #64's sections
  add("## Life history and prior", "")
  para(fill("prior"))
  b <- facts$baselines
  if (nrow(b)) {
    para("The baselines register (`inst/method/baselines.csv`) holds ", nrow(b), " rows for ", sp_name, " ", stage_word,
         ", each the value we stand behind for a part of link's `default`:")
    add(.knw_md_table(data.frame(part = b$link_parameter, value = vapply(b$value, .knw_fmt_held, character(1)),
                                 unit = b$unit, `link version` = b$link_version, purpose = b$purpose,
                                 standing = b$standing,
                                 sources = gsub(";", "; ", b$source, fixed = TRUE), check.names = FALSE)), "")
  } else {
    para("The baselines register (`inst/method/baselines.csv`) holds no row for ", sp_name, " ", stage_word, ".")
  }
  para("Where link's values appear on this page: `default` and `default_tuned` are link ", facts$record$link_version,
       "'s, the build the tuning scored; a baselines row is link's `default` at the version it names, or `proposed`, ",
       "in no release.")

  add("## Evidence", "")
  if (resp == "U") {
    para(km(s$visits_in), " electrofishing visits in ", km(s$groups),
         " watershed groups were in the tuning's population, ", km(s$detections), " of them with ", sp_name,
         ". The ", km(s$groups_both), " groups where ", sp_name,
         " were both caught and missed hold the ", km(pk$n_visits), " visits that were scored, ", km(pk$n_detect),
         " with ", sp_name, ". The tuned rule admits ", km(pk$n_in), " of them and ", sp_name, " were caught on ",
         rate(pk$raw_rate_in), " of those, against ", rate(pk$raw_rate_out), " outside it; link's `default` admits ",
         km(df$n_in), ", ", rate(df$raw_rate_in), " against ", rate(df$raw_rate_out), ".")
  } else {
    para(km(s$visits_in), " electrofishing visits in ", km(s$groups),
         " watershed groups were in the tuning's population, each a visit that caught ", sp_name,
         " and maturity-coded at least one of its fish; ", km(s$detections), " of them carried spawner evidence. ",
         "The ", km(s$groups_both), " groups where spawner evidence was both found and not found hold the ",
         km(pk$n_visits), " visits that were scored, ", km(pk$n_detect), " with spawner evidence. The tuned rule ",
         "admits ", km(pk$n_in), " of them and spawner evidence was found on ", rate(pk$raw_rate_in),
         " of those, against ", rate(pk$raw_rate_out), " outside it; link's `default` admits ", km(df$n_in), ", ",
         rate(df$raw_rate_in), " against ", rate(df$raw_rate_out), ".")
  }

  add("## What the data supports", "")
  para(km(s$region_n), " rules score within one standard error of the best (the region). The best is ",
       facts$best$words, ", ", f1(facts$best$dev_heldout), " held-out against ", f1(s$dev_null),
       " for no rule. The published region by part (`data/thresholds.csv`):")
  th <- facts$thresholds
  # a pick without the near-a-river allowance has no value for its two parts; any other blank pick stops
  near_part <- th$component %in% c("exception_q", "exception_d")
  if (any(is.na(th$value) & (!near_part | !is.na(pk$exc_q)))) {
    stop("data/thresholds.csv's ", facts$key, " rows have a blank value the pick does not explain", call. = FALSE)
  }
  add(.knw_md_table(data.frame(part = th$component, `link parameter` = th$link_parameter,
                               picked = vapply(th$value, function(v) if (is.na(v)) "none" else .knw_fmt_held(v),
                                               character(1)),
                               `region from` = vapply(th$range_lo, .knw_fmt_held, character(1)),
                               to = vapply(th$range_hi, .knw_fmt_held, character(1)), unit = th$unit,
                               check.names = FALSE)), "")
  para("The best rule without each part, each as deviance behind the best with the standard error of that difference:")
  wo <- facts$without
  lab <- c(near_river = "without a near-a-river allowance",
           other_size = paste0("on ", if (pk$size_var == "mad") "channel width" else "MAD", " instead of ",
                               if (pk$size_var == "mad") "MAD" else "channel width"),
           default_gradient = paste0("at link's `default` gradient, ", .knw_pct(df$grad_max)))
  cell <- function(n, f, none = "") if (is.null(wo[[n]])) none else f(wo[[n]])
  wt <- data.frame(unname(lab),
                   vapply(names(lab), cell, "", f = function(x) x$words, none = "none in the grid"),
                   vapply(names(lab), cell, "", f = function(x) f1(x$ddev_best)),
                   vapply(names(lab), cell, "", f = function(x) f1(x$se_diff)),
                   vapply(names(lab), cell, "", f = function(x) if (isTRUE(x$in_region)) "yes" else "no"))
  names(wt) <- c(" ", "best rule there", "behind the best", "SE", "in the region")
  add(.knw_md_table(wt), "")

  add("## Recommended, and why", "")
  one <- function(x, what) {
    u <- unique(x)
    if (length(u) != 1L) {
      stop("data/thresholds.csv's ", facts$key, " rows carry ", length(u), " values of ", what, call. = FALSE)
    }
    u
  }
  r196 <- one(th$rule_196, "rule_196")
  rf196 <- one(th$rule_flow_196, "rule_flow_196")
  flow_txt <- if (!is.null(facts$link_tuned) && !is.null(facts$flow)) {
    paste0("From link's flow version of the rule (`default_tuned`: ", facts$link_tuned$words, ") the pick is ",
           facts$flow$words, ", ", f1(facts$flow$ddev_best), " behind the best. ")
  } else {
    ""
  }
  scope <- one(th$near_river_scope, "near_river_scope")
  para("The pick is the region rule with the fewest departures from link's `default`, ties to the lower score: ",
       pk$words, ", ", n_word(pk$departures, "departure", "departures"), " from `default` and ", f1(pk$ddev_best),
       " behind the best. ",
       flow_txt, "At the stricter bar of ", .knw_fmt(setting("se_strict")), " standard errors the pick is ",
       if (is.na(r196)) "none" else .knw_rule_words(r196),
       if (!is.na(rf196)) paste0(", and from the flow start ", .knw_rule_words(rf196)) else "", ".",
       if (!is.na(scope)) paste0(" The near-a-river pair is published with scope `", scope, "`.") else "")

  add("## What it draws", "")
  d <- facts$draws
  near_pick <- !is.na(pk$exc_q)
  if (!near_pick && !isTRUE(all.equal(d$gained_exception_km, 0))) {
    stop(facts$key, "_compare.csv gains ", d$gained_exception_km, " km through an allowance the pick does not have",
         call. = FALSE)
  }
  gain <- if (near_pick) {
    paste0(km(d$gained_km), " km gained, ", km(d$gained_exception_km), " of them through the near-a-river allowance, ",
           "and ", km(d$lost_km), " km lost")
  } else {
    paste0(km(d$gained_km), " km gained and ", km(d$lost_km), " km lost")
  }
  graded_na <- is.na(d$default_graded_km) || is.na(d$tuned_graded_km)
  if (isTRUE(s$grade_withheld) != graded_na) {
    stop(facts$key, "_compare.csv's graded km are ", if (graded_na) "missing" else "present", " where the grade is ",
         if (isTRUE(s$grade_withheld)) "withheld" else "published", call. = FALSE)
  }
  graded <- if (graded_na) {
    "Grades are withheld (\"The grade\", below), so no km are weighted by grade."
  } else {
    paste0("Weighted by grade, ", km(d$default_graded_km), " km under `default` become ", km(d$tuned_graded_km), ".")
  }
  across <- if (length(d$unmeasured)) paste0("Across the ", km(d$groups_measured), " groups with a change to measure, ")
  else "Across groups "
  unmeasured <- if (length(d$unmeasured)) {
    paste0(" ", n_word(length(d$unmeasured), "group", "groups"), " (", paste(d$unmeasured, collapse = ", "), ") ",
           if (length(d$unmeasured) == 1L) "draws" else "draw", " no km under `default`, ",
           if (d$unmeasured_tuned_km > 0) paste0("and ", km(d$unmeasured_tuned_km), " km under the tuned rule") else
             "nor under the tuned rule",
           ", so ", if (length(d$unmeasured) == 1L) "has" else "have", " no change to measure.")
  } else {
    ""
  }
  para("On link's segments in ", km(d$groups), " watershed groups, link's `default` (`", d$default_label, "`) draws ",
       km(d$default_km), " km and the tuned rule, under the `", d$structure, "` structure, ", km(d$tuned_km), " km (",
       f1(d$change_pct), " %): ", gain, ". ", graded, " ", across, "the change runs from ", f1(d$least$change_pct),
       " % (", d$least$watershed_group_code, ") to ", f1(d$most$change_pct), " % (", d$most$watershed_group_code,
       "), median ", f1(d$median_pct), " %; ",
       if (length(d$unmeasured)) paste0(km(d$groups_gaining), " of them ",
                                        if (d$groups_gaining == 1) "gains" else "gain", ".")
       else paste0(km(d$groups_gaining), " of the ", km(d$groups), " groups gain."),
       unmeasured)
  ch <- facts$change
  add(.knw_md_table(data.frame(direction = ch$direction, reason = ch$reason, km = vapply(ch$km, km, ""),
                               `of it, first-order streams` = vapply(ch$km_order1, km, ""), check.names = FALSE)), "")
  para("The table counts each changed segment once, under one reason, with through-wetland lines and connectivity ",
       "taken first",
       if (!is.na(facts$pick$exc_q)) ", so its near-a-river row is less than the allowance's whole gain above" else "",
       ".")
  if (!is.null(block$draws)) para(fill("draws"))
  if (facts$floodplain_named) {
    para("The rows of `data/compare/floodplain.csv` for this key name this tuning run; this page does not yet print ",
         "their hectares.")
  } else {
    para("Floodplain hectares are withheld: no rows of `data/compare/floodplain.csv` for this key name this tuning ",
         "run, so they cannot be told to be this rule's. Rows that do need a comparison and a promotion, and this ",
         "generator does not yet print them.")
  }
  fig <- if (has_article) paste0("; until then they are the article's, <", .knw_site, article, ".html>") else ""
  para("The figures follow in #398", fig, ".")

  add("## Left open", "")
  pw <- facts$checks$direction[facts$checks$check == "power"]
  para(km(s$groups_both), " groups had both outcomes, ", outcomes, ", against the ", .knw_fmt(setting("power_wsg")),
       " under which a fit is underpowered: ", if (isTRUE(pw)) "a fit with power." else "underpowered.")
  tm <- facts$timing
  if (nrow(tm)) {
    para("The timing table (`data/life_history_timing.csv`) holds ", nrow(tm), " ", sp_name, " rows, ",
         if (any(grepl(stage_word, tm$life_stage, fixed = TRUE))) "among them" else "none of them for", " ",
         stage_word, ":")
    blank_na <- function(x) ifelse(is.na(x), "", x)
    add(.knw_md_table(data.frame(group = tm$wsg_code, stage = tm$life_stage, start = blank_na(tm$start),
                                 end = blank_na(tm$end), source = blank_na(tm$source))), "")
  } else {
    para("The timing table (`data/life_history_timing.csv`) holds no ", sp_name, " row.")
  }
  para(fill("left_open"))

  # 4. the specification
  add("## Specification", "", "### The checks", "")
  para("In the register's order (`inst/method/checks.csv`), each with what it counts, its value, what that is set ",
       "against and the way it points.")
  ck <- facts$checks
  reg <- facts$register
  vfmt <- function(x) {
    # a check not run for the stage has no value: a dash, as the README writes one
    one_v <- function(v) {
      if (is.na(v)) return("\u2014")
      .knw_fmt(v, if (abs(v - round(v)) < 1e-9) NULL else if (abs(v) >= 10) 1 else 3)
    }
    if (length(x) == 1L && is.null(names(x))) return(one_v(x))
    paste0(names(x), " ", vapply(x, one_v, ""), collapse = ", ")
  }
  dir_words <- function(i) {
    if (ck$reported[i]) return("reported")
    if (is.na(ck$direction[i])) return("not run for this stage")
    paste(if (ck$direction[i]) "towards" else "away from", ck$points[i])
  }
  add(.knw_md_table(data.frame(check = paste0("`", ck$check, "`"), counts = reg$counts[match(ck$check, reg$check)],
                               question = reg$question[match(ck$check, reg$check)],
                               value = vapply(ck$value, vfmt, ""), `set against` = vapply(ck$limit, vfmt, ""),
                               direction = vapply(seq_len(nrow(ck)), dir_words, ""), check.names = FALSE)), "")
  h <- facts$honest
  add("### Nested selection by fold", "")
  add(.knw_md_table(data.frame(fold = h$fold, groups = h$n_wsg, `rule picked` = vapply(h$rule, .knw_rule_words, ""),
                               `held-out, pick` = vapply(h$dev_rec, f1, ""),
                               `held-out, default` = vapply(h$dev_default, f1, ""), check.names = FALSE)), "")
  rec <- facts$record
  add("### The grade", "")
  para(if (resp == "U") "The detection curve" else "The spawner-evidence curve", " (`", s$curve_edf, "`, prior SD ",
       .knw_fmt(s$curve_prior_sd), " on `", s$curve_grad,
       "`) scores ", f1(s$dev_curve), " held-out on its own visits against ", f1(s$null_heldout_curve),
       " for no rule, so grades are ", if (isTRUE(s$grade_withheld)) "withheld" else "published",
       ". The grade walks to a \u2265 ", rec$q_walk, " m\u00b3/s river (walk `", rec$walk,
       "`), against the reference population `", rec$ref_population,
       "` on edge types ", gsub(";", ", ", rec$ref_edge, fixed = TRUE), ".")
  add("### What it is not", "")
  para(fill("not"))
  add("### Provenance", "")
  para("Tuning run `", s$tune_run, "`, on the evidence of `", s$evidence_ledger, "` (`", s$evidence_dir, "`, md5s `",
       s$evidence_md5, "`), and link build `", s$run_uid, "`: link ", rec$link_version, " at `", rec$link_sha,
       "`, tokens `", paste(rec$token_cut, rec$token_acc, rec$token_grad, rec$token_flow), "`. Flow load: ",
       rec$discharge_load, ".")
  para("The generator refuses a summary whose tuning run, link build, evidence or rule is not the grade record's, ",
       "a comparison or change table whose `tuned_rule` is not the summary's pick, a comparison whose `config_sha` ",
       "is not the grade record's `link_sha`, and thresholds rows of another rule. The comparison tables carry no ",
       "tuning run, so a comparison of the same rule on the same link commit from another tuning run cannot be told ",
       "from this one.")
  add(.knw_md_table(data.frame(source = paste0("`", pins$source, "`"), rows = pins$rows,
                               md5 = paste0("`", pins$md5, "`"))))
  lines
}

# ---- the table across keys ---------------------------------------------------------------------------------------

# one row per key with a summary in `data/tune/`, its values typed: what the tuning found for each species and stage.
# The README table formats these rows and `data-raw/vignette_method.R` bundles them as the methodology bundle's
# `outcomes` (#291), so the research pages and the outcomes article read one source. A key with no tune table (`tuned`
# FALSE) has NA in every column after `rule_tuned`, and `NULL` in `checks`. `rule_default` is `link`'s rule as the
# grid writes it (the tune table's `is_default` row); `rule_default_compare` is the rule the comparison drew for
# `default`, which for chinook rearing adds an allowance on wetland lines the grid cannot write. The checks are
# `inst/method/checks.csv`'s names, joined by "; ", "" for none. `checks` (#455) is a list column holding, for a tuned
# key, a data frame of every check that is not `reported`, in the register's order, with the `value`, `limit` (list
# cells) and `direction` `.knw_checks_eval()` gives it, so the outcomes article can say which part of a check pointed
# away; `NULL` for a key with no tune table.
.knw_report_outcomes <- function(root) {
  p <- function(...) file.path(root, ...)
  files <- sort(list.files(p("data", "tune"), pattern = "_summary\\.csv$"), method = "radix")
  cmp <- .knw_report_csv(p("data", "compare", "compare.csv"))
  reg <- .knw_checks_read(p("inst", "method", "checks.csv"))
  settings <- .knw_settings_read(p("inst", "method", "settings.csv"))
  rows <- lapply(files, function(f) {
    s <- as.list(.knw_report_csv(p("data", "tune", f)))
    key <- sub("_summary\\.csv$", "", f)
    tuned <- file.exists(p("data", "tune", paste0(key, "_tune.csv")))
    has_rule <- !is.null(s$rule_recommended) && !is.na(s$rule_recommended)
    out <- data.frame(key = key, species_code = s$species_code, stage = s$stage, status = s$status, tuned = tuned,
                      rule_tuned = if (has_rule) s$rule_recommended else NA_character_,
                      rule_default = NA_character_, rule_default_compare = NA_character_, default_km = NA_real_,
                      tuned_km = NA_real_, change_pct = NA_real_, grade_withheld = NA, checks_away = NA_character_,
                      checks_not_run = NA_character_, groups = NA_integer_, groups_both = NA_integer_,
                      honest_dev_rec = NA_real_, honest_dev_default = NA_real_, link_version = NA_character_,
                      checks = I(list(NULL)), stringsAsFactors = FALSE)
    if (!tuned) return(out)
    c1 <- cmp[cmp$species_code == s$species_code & cmp$stage == s$stage & cmp$structure == cmp$tuned_structure &
                cmp$watershed_group_code == "ALL", , drop = FALSE]
    # the page's refusals, for the table's rows: the comparison is of this summary's rule, on its record's commit
    rec <- as.list(.knw_report_csv(p("data", "tune", paste0(key, "_grades_record.csv"))))
    if (!identical(rec$tune_run, s$tune_run) || !identical(rec$rule, s$rule_recommended)) {
      stop(key, "'s grade record is not its summary's run and rule", call. = FALSE)
    }
    other <- nrow(c1) == 1L &&
      (!identical(c1$tuned_rule, s$rule_recommended) || !identical(c1$config_sha, rec$link_sha))
    if (other) {
      stop("data/compare/compare.csv's ", key, " ALL row is not the summary's rule on the grade record's link commit",
           call. = FALSE)
    }
    if (nrow(c1) != 1L) {
      stop("data/compare/compare.csv holds ", nrow(c1), " ALL rows of ", key, "'s tuned structure", call. = FALSE)
    }
    tune <- .knw_report_csv(p("data", "tune", paste0(key, "_tune.csv")))
    def <- unique(tune$rule[tune$is_default %in% TRUE])
    if (length(def) != 1L) stop(key, "'s tune table marks ", length(def), " rules as default", call. = FALSE)
    e <- .knw_checks_eval(key, root, reg = reg, settings = settings)
    out$rule_default <- def
    out$rule_default_compare <- c1$default_rule
    out$default_km <- as.numeric(c1$default_km)
    out$tuned_km <- as.numeric(c1$tuned_km)
    out$change_pct <- as.numeric(c1$change_pct)
    out$grade_withheld <- isTRUE(s$grade_withheld)
    out$checks_away <- paste(e$check[!e$reported & e$direction %in% FALSE], collapse = "; ")
    out$checks_not_run <- paste(e$check[!e$reported & is.na(e$direction)], collapse = "; ")
    out$groups <- as.integer(s$groups)
    out$groups_both <- as.integer(s$groups_both)
    out$honest_dev_rec <- as.numeric(s$honest_dev_rec)
    out$honest_dev_default <- as.numeric(s$honest_dev_default)
    out$link_version <- as.character(rec$link_version)
    ch <- e[!e$reported, c("check", "value", "limit", "direction")]
    rownames(ch) <- NULL
    out$checks <- I(list(ch))
    out
  })
  do.call(rbind, rows)
}

.knw_report_readme <- function(root, pages) {
  o <- .knw_report_outcomes(root)
  code <- function(x) if (nzchar(x)) paste0("`", strsplit(x, "; ", fixed = TRUE)[[1]], "`", collapse = ", ")
  rows <- lapply(seq_len(nrow(o)), function(i) {
    r <- o[i, ]
    rule <- if (is.na(r$rule_tuned)) "\u2014" else .knw_rule_words(r$rule_tuned)
    km <- "\u2014"
    grade <- "\u2014"
    firm <- "\u2014"
    if (r$tuned) {
      km <- paste0(.knw_fmt(round(r$tuned_km - r$default_km)), " (", .knw_fmt(r$change_pct, 1), " %)")
      grade <- if (r$grade_withheld) "withheld" else "published"
      firm <- paste(c(code(r$checks_away),
                      if (nzchar(r$checks_not_run)) paste0("not run: ", code(r$checks_not_run))),
                    collapse = "; ")
      if (!nzchar(firm)) firm <- "none"
    }
    page <- if (r$key %in% names(pages)) paste0("[", pages[[r$key]], ".md](", pages[[r$key]], ".md)") else ""
    data.frame(key = r$key, status = r$status, rule = rule, `km changed` = km, grade = grade,
               `checks away or not run` = firm, page = page, check.names = FALSE)
  })
  do.call(rbind, rows)
}

.knw_report_readme_lines <- function(root, pages) {
  tab <- .knw_report_readme(root, pages)
  opening <- readLines(file.path(root, "research", "tuning", "blocks", "_opening.md"), encoding = "UTF-8")
  # the opening is never filled, so a placeholder in it would print as typed
  if (any(grepl("{", opening, fixed = TRUE))) {
    stop("_opening.md holds a placeholder, which it never fills", call. = FALSE)
  }
  dg <- .knw_report_digits(list(issues = paste(opening, collapse = "\n"), allow = list()))
  if (length(dg)) stop("_opening.md: ", paste(dg, collapse = "; "), call. = FALSE)
  st <- table(factor(tab$status, levels = sort(unique(tab$status), method = "radix")))
  c(opening, "",
    paste0(nrow(tab), " keys have a summary in `data/tune/`: ",
           paste0(as.integer(st), " ", names(st), collapse = ", "), ". \"km changed\" is the tuned rule's stream km ",
           "less `default`'s under the comparison's tuned structure, its `ALL` row; \"checks away or ",
           "not run\" names the checks of `inst/method/checks.csv` that point away from their rule or were not run ",
           "for the stage, the reported checks aside."), "",
    .knw_md_table(tab))
}

# ---- writing -----------------------------------------------------------------------------------------------------

# every page and the README for the keys given, into `out` (a directory standing for `research/tuning/`); stops on
# the first refusal or failed expectation and writes nothing then
.knw_report_write <- function(root, out, keys = NULL) {
  blocks <- list.files(file.path(root, "research", "tuning", "blocks"), pattern = "\\.yml$")
  have <- stats::setNames(sub("\\.yml$", "", blocks), sub("\\.yml$", "", blocks))
  pages <- .knw_report_pages[.knw_report_pages %in% have]
  if (is.null(keys)) keys <- names(pages)
  miss <- setdiff(keys, names(pages))
  if (length(miss)) stop("no block for ", paste(miss, collapse = ", "), call. = FALSE)
  docs <- list()
  for (k in sort(keys, method = "radix")) {
    rel <- file.path("research", "tuning", "blocks", paste0(pages[[k]], ".yml"))
    bp <- file.path(root, rel)
    b <- .knw_report_block(bp)
    dg <- .knw_report_digits(b)
    if (length(dg)) stop(basename(bp), ": ", paste(dg, collapse = "; "), call. = FALSE)
    f <- .knw_report_facts(k, root, b)
    pins <- .knw_report_pins(f, root, b, rel)
    docs[[paste0(pages[[k]], ".md")]] <- .knw_report_render(f, b, pins, root)
  }
  docs[["README.md"]] <- .knw_report_readme_lines(root, pages)
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  for (n in names(docs)) {
    con <- file(file.path(out, n), open = "wb")
    writeBin(charToRaw(enc2utf8(paste0(paste(docs[[n]], collapse = "\n"), "\n"))), con)
    close(con)
  }
  invisible(file.path(out, names(docs)))
}
