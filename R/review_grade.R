# The review grades (#302): link's tuned build of a few watershed groups, graded with the published curves on the
# published reference rates, for the review map link draws (#301). scripts/0326-review-grade.R reads the build and
# writes the set; what can be decided without a database is here, so it is tested without one.

# thresholds.csv's status codes in the four words the review map shows. A code not here stops: the map never shows a
# status nobody chose the word for
.knw_review_status <- c(fitted = "tuned", underpowered = "underpowered", no_response = "no response",
                        no_stream_rule = "no stream rule")
# link writes "no upper limit" as 9999
.knw_review_no_max <- 9999

# The two tables' columns and types, as published and in order: link's reader is written against them, so a change here
# is a change there
.knw_review_types <- function() {
  list(
    grades = c(blue_line_key = "integer", downstream_route_measure = "double", upstream_route_measure = "double",
               watershed_group_code = "string", linear_feature_id = "integer", length_metre = "double",
               species_code = "string", stage = "string", accessible = "boolean", stream_branch = "boolean",
               grade = "double", grade_class = "string", no_grade = "string", rule_id = "string"),
    keys = c(rule_id = "string", species_code = "string", stage = "string", status = "string",
             rule_published = "string", drawn = "string", rule_drawn = "string", difference = "string",
             grades = "string", reference = "double", groups = "string", tune_run = "string", link_config = "string",
             link_run_uid = "string"))
}

.knw_review_num <- function(x) {
  x <- as.character(x)
  x[x %in% c("", "NA")] <- NA
  v <- suppressWarnings(as.numeric(x))
  if (any(!is.na(x) & is.na(v))) stop("a threshold is not a number: ", x[!is.na(x) & is.na(v)][1], call. = FALSE)
  v
}

# the one way a bundle sizes the groups, "mad" or "cw"
.knw_review_method <- function(bundle, wsg = names(bundle$method)) {
  m <- unique(unname(bundle$method[wsg]))
  if (length(m) != 1L || !m %in% c("mad", "cw")) {
    stop("the groups are sized in more than one way, or in none known: ", paste(m, collapse = ", "), call. = FALSE)
  }
  m
}

# One species x stage of a link bundle as a rule: its size test under the bundle's sizing method, its gradient, its
# near-river pair and the pair's scope. `measure` is how the pair's river is sized
.knw_review_rule <- function(bundle, species, stage) {
  row <- bundle$thresholds[bundle$thresholds$species_code == species, , drop = FALSE]
  dim <- bundle$dimensions[bundle$dimensions$species == species, , drop = FALSE]
  if (nrow(row) != 1L || nrow(dim) != 1L) {
    stop(species, ": not one row in link's thresholds and dimensions", call. = FALSE)
  }
  cell <- function(nm) .knw_review_num(row[[paste0(stage, "_", nm)]])
  var <- .knw_review_method(bundle)
  size <- if (var == "mad") "mad" else "channel_width"
  max <- cell(paste0(size, "_max"))
  measure <- as.character(row[[paste0(stage, "_river_measure")]])
  if (measure %in% c("", "NA")) measure <- NA_character_
  pair <- !is.na(measure)
  list(size_var = var, size_min = cell(paste0(size, "_min")),
       size_max = if (max %in% .knw_review_no_max) NA_real_ else max, grad_max = cell("gradient_max"), measure = measure,
       exc_q = if (pair) cell("river_discharge_min") else NA_real_,
       exc_d = if (pair) cell("river_distance_max") else NA_real_,
       # link's spawning rules have no line through a wetland, so its spawning pair has one scope
       scope = if (!pair) NA_character_ else if (stage == "spawn") "both" else as.character(dim$rear_near_river))
}

# the published rule of a tuned key, in the same shape
.knw_review_published <- function(thr) {
  v <- function(cmp) .knw_review_num(thr$value[thr$component == cmp])
  q <- v("exception_q")
  list(size_var = unique(thr$model), size_min = v("size"), size_max = NA_real_, grad_max = v("gradient"),
       measure = if (is.na(q)) NA_character_ else "discharge", exc_q = q, exc_d = v("exception_d"),
       scope = if (is.na(q)) NA_character_ else unique(thr$near_river_scope))
}

.knw_review_same <- function(a, b) {
  (is.na(a) && is.na(b)) || (!is.na(a) && !is.na(b) && (if (is.numeric(a)) abs(a - b) < 1e-9 else identical(a, b)))
}

.knw_review_g <- function(x) format(x, digits = 6, scientific = FALSE, trim = TRUE)

# a rule in the tuning's own notation, with link's upper size limit where it has one
.knw_review_text <- function(r) {
  if (is.na(r$grad_max)) return(NA_character_)
  v <- if (r$size_var == "mad") "mad" else "width"
  paste0(v, ">=", .knw_review_g(r$size_min), if (!is.na(r$size_max)) paste0("&", v, "<=", .knw_review_g(r$size_max)),
         "|g<=", .knw_review_g(r$grad_max), "|",
         if (is.na(r$measure)) "none" else paste0("Q", .knw_review_g(r$exc_q), "@D", .knw_review_g(r$exc_d)))
}

# How the drawn rule differs from the published one: `words`, one clause per difference, and `shared`, whether any of
# the published size, gradient or near-river pair is drawn as published
.knw_review_diff <- function(drawn, pub) {
  unit <- c(mad = "m3/s", cw = "m")
  name <- c(mad = "mean annual flow", cw = "channel width")
  w <- character()
  same_var <- drawn$size_var == pub$size_var
  same_min <- same_var && .knw_review_same(drawn$size_min, pub$size_min)
  atleast <- function(r) paste0("at least ", .knw_review_g(r$size_min), " ", unit[[r$size_var]])
  if (!same_var) {
    w <- c(w, sprintf("sizes streams by a %s of %s, not by the published %s of %s", name[[drawn$size_var]],
                      atleast(drawn), name[[pub$size_var]], atleast(pub)))
  } else if (!same_min) {
    w <- c(w, sprintf("draws streams with a %s of %s, not the published %s", name[[drawn$size_var]], atleast(drawn),
                      atleast(pub)))
  }
  if (!is.na(drawn$size_max)) {
    w <- c(w, sprintf("leaves out streams above %s %s, a limit the published rule does not have",
                      .knw_review_g(drawn$size_max), unit[[drawn$size_var]]))
  }
  same_grad <- .knw_review_same(drawn$grad_max, pub$grad_max)
  if (!same_grad) {
    w <- c(w, sprintf("stops at a gradient of %s %%, not the published %s %%", .knw_review_g(100 * drawn$grad_max),
                      .knw_review_g(100 * pub$grad_max)))
  }
  pair <- function(r) sprintf("%s m3/s within %s m", .knw_review_g(r$exc_q), .knw_review_g(r$exc_d))
  same_pair <- .knw_review_same(drawn$exc_q, pub$exc_q) && .knw_review_same(drawn$exc_d, pub$exc_d)
  if (is.na(drawn$measure) && !is.na(pub$measure)) {
    w <- c(w, sprintf("has no near-river exception, where the published rule has %s", pair(pub)))
  } else if (!is.na(drawn$measure) && is.na(pub$measure)) {
    w <- c(w, sprintf("adds a near-river exception of %s, which the published rule does not have", pair(drawn)))
  } else if (!same_pair) {
    w <- c(w, sprintf("its near-river exception is %s, not the published %s", pair(drawn), pair(pub)))
  }
  if (!is.na(drawn$measure) && !is.na(pub$measure) && !.knw_review_same(drawn$scope, pub$scope)) {
    w <- c(w, if (identical(drawn$scope, "wetland_flow")) {
      "holds its near-river exception to lines through wetlands only"
    } else {
      sprintf("applies its near-river exception with the scope %s, not the published %s", drawn$scope, pub$scope)
    })
  }
  list(words = w, shared = same_min || same_grad || (!is.na(pub$measure) && !is.na(drawn$measure) && same_pair))
}

# The key table: one row per species x stage, 14 for the seven species. What link draws is worked out from the
# thresholds the build logged (`drawn`), the published table (`thr`, data/thresholds.csv) and link's own `default` at
# the build's commit, never typed. A bundle is a list: `thresholds` (link's columns), `dimensions` (`species`,
# `rear_near_river`) and `method`, the sizing method named by watershed group. `withheld` is a logical and `reference`
# a rate, each named by key; `groups` lists the target groups the build models each species in.
.knw_review_keys <- function(thr, withheld, reference, drawn, default, groups,
                             species = c("BT", "CH", "CO", "GR", "SK", "ST", "WCT"), stages = c("rear", "spawn")) {
  sized <- c(drawn = .knw_review_method(drawn), default = .knw_review_method(default, names(drawn$method)))
  grid <- expand.grid(stage = stages, species_code = species, stringsAsFactors = FALSE)
  rows <- lapply(seq_len(nrow(grid)), function(i) {
    sp <- grid$species_code[i]
    st <- grid$stage[i]
    key <- paste(sp, st, sep = "_")
    t <- thr[thr$species_code == sp & thr$stage == st, , drop = FALSE]
    code <- unique(t$status)
    if (length(code) != 1L) stop(key, ": ", length(code), " statuses in the thresholds table, not one", call. = FALSE)
    if (!code %in% names(.knw_review_status)) {
      stop(key, ": the thresholds table's status ", code, " has no word on the review map", call. = FALSE)
    }
    status <- .knw_review_status[[code]]
    d <- .knw_review_rule(drawn, sp, st)
    # under the build's own sizing method, so default's cells are read as this build reads them
    df <- default
    df$method <- drawn$method
    df <- .knw_review_rule(df, sp, st)
    is_default <- all(mapply(.knw_review_same, d, df))
    if (!d$measure %in% c(NA, "discharge")) {
      stop(key, ": link's near-river pair is measured by ", d$measure, ", not by discharge as the published pairs are",
           call. = FALSE)
    }
    words <- character()
    if (status == "tuned") {
      df_pub <- .knw_review_diff(d, .knw_review_published(t))
      words <- df_pub$words
      what <- if (!length(words)) "published" else if (is_default) "default" else "part"
      if (what == "part" && !df_pub$shared) stop(key, ": link draws nothing of its published rule", call. = FALSE)
    } else if (status == "underpowered") {
      # tuned on too few groups to be adopted: link draws the published rule whole, to be looked at, or its own default
      whole <- !length(.knw_review_diff(d, .knw_review_published(t))$words)
      if (!whole && !is_default) {
        stop(key, ": the rule link draws is neither its published rule nor link's default", call. = FALSE)
      }
      what <- if (whole) "published" else "default"
    } else {
      if (!is_default) stop(key, ": the rule link draws is neither tuned nor link's default", call. = FALSE)
      what <- "default"
    }
    if (what == "default") {
      words <- c(words, if (is.na(d$grad_max)) {
        "draws rearing in lakes, as link's default does, and none in streams"
      } else if (sized[["drawn"]] == sized[["default"]]) {
        "draws link's default rule"
      } else {
        name <- c(mad = "mean annual flow", cw = "channel width")
        sprintf(paste("draws link's default thresholds read by %s; link's default sizes these groups by %s,",
                      "so its own lines differ"), name[[sized[["drawn"]]]], name[[sized[["default"]]]])
      })
    }
    has_rule <- status %in% c("tuned", "underpowered")
    if (has_rule && !key %in% names(withheld)) stop(key, ": a scored key with no grade record", call. = FALSE)
    grades <- if (!has_rule) "none" else if (withheld[[key]]) "withheld" else "graded"
    ref <- if (grades == "graded") unname(reference[key]) else NA_real_
    if (grades == "graded" && is.na(ref)) stop(key, ": a graded key with no reference rate", call. = FALSE)
    g <- sort(as.character(groups[[sp]]), method = "radix")
    data.frame(rule_id = paste0(key, "_v1"), species_code = sp, stage = st, status = status,
               rule_published = if (has_rule) unique(t$rule) else NA_character_, drawn = what,
               rule_drawn = .knw_review_text(d),
               difference = if (length(words)) paste(words, collapse = "; ") else NA_character_,
               grades = grades, reference = ref, groups = if (length(g)) paste(g, collapse = ";") else NA_character_)
  })
  do.call(rbind, rows)
}

# One key's segments as published: every segment of the groups, graded or not, keyed by position on the Freshwater
# Atlas line because link's segment ids change from build to build, with why a grade is missing. `x` is
# knw_grade_species()'s grades or, for a key whose grades are withheld, knw_link_segments()'s rows. A segment with no
# gradient is one an accessible segment is not walked for (`no_walk`), which is the only reason it is not
.knw_review_rows <- function(x, species, stage, edge_stream, withheld = FALSE) {
  key <- paste(species, stage, sep = "_")
  pos <- paste(x$blue_line_key, sprintf("%.17g", x$downstream_route_measure))
  if (anyDuplicated(pos)) stop(key, ": ", sum(duplicated(pos)), " segments share a position", call. = FALSE)
  acc <- x$accessible %in% TRUE
  if (withheld) {
    grade <- rep(NA_real_, nrow(x))
    cls <- rep(NA_character_, nrow(x))
    why <- rep("withheld", nrow(x))
  } else {
    grade <- x$grade
    cls <- x$grade_class
    why <- ifelse(!acc, "not_accessible", ifelse(x$dist_status == "no_walk", "no_gradient",
                                                 ifelse(is.na(x$size) | x$size <= 0, "no_size", NA_character_)))
    if (any(is.na(grade) & is.na(why))) {
      stop(key, ": ", sum(is.na(grade) & is.na(why)), " accessible segments have no grade and no reason for it",
           call. = FALSE)
    }
    if (any(!is.na(grade) & !is.na(why))) {
      stop(key, ": ", sum(!is.na(grade) & !is.na(why)), " segments are graded that should not be", call. = FALSE)
    }
  }
  data.frame(blue_line_key = as.integer(x$blue_line_key), downstream_route_measure = x$downstream_route_measure,
             upstream_route_measure = x$upstream_route_measure, watershed_group_code = x$watershed_group_code,
             linear_feature_id = as.integer(x$linear_feature_id), length_metre = x$length_metre, species_code = species,
             stage = stage, accessible = acc, stream_branch = x$edge_type %in% edge_stream, grade = signif(grade, 5),
             grade_class = as.character(cls), no_grade = why, rule_id = paste0(key, "_v1"))
}

# How one key's grades stand to the published ones, group by group: NA where a group is within the limits (`mean`, the
# most its length-weighted mean grade may move; `km`, the most its graded km may, as a share), "none accessible" where
# neither set has an accessible segment there, which is a pass with nothing to compare, and otherwise why it fails. `r`
# has a row per group: the segments and accessible segments each set holds (`n_`, `acc_`), the km accessible in both,
# and over that km each set's graded km and mean grade. A missing mean or km is a failure, not a pass
.knw_review_moved <- function(r, mean = 0.1, km = 0.1) {
  n <- r[c("n_new", "n_pub", "acc_new", "acc_pub")]
  if (anyNA(n)) stop("a count of segments is missing", call. = FALSE)
  within <- function(x, lim) !is.na(x) & abs(x) <= lim + 1e-12
  ok <- within(r$mean_new - r$mean_pub, mean) & within(r$km_new / r$km_pub - 1, km)
  ifelse(r$n_new == 0 | r$n_pub == 0, "no segments in one of the sets",
         ifelse(r$acc_new == 0 & r$acc_pub == 0, "none accessible",
                ifelse(r$acc_new == 0 | r$acc_pub == 0, "accessible in one set and not in the other",
                       ifelse(is.na(r$km) | r$km == 0, "no stretch in common",
                              ifelse(ok, NA_character_, "over the limit")))))
}

# The segments' CSV, which knw_publish() reads back: the measures in full (17 significant digits), because link joins on
# them and readr's 15 do not return every double, so an exact join would lose rows
.knw_review_write <- function(rows, path) {
  for (cl in c("downstream_route_measure", "upstream_route_measure")) {
    if (anyNA(rows[[cl]])) stop(cl, " is missing on ", sum(is.na(rows[[cl]])), " segments", call. = FALSE)
    rows[[cl]] <- sprintf("%.17g", rows[[cl]])
  }
  utils::write.csv(rows, path, row.names = FALSE, na = "")
}

# A file of a link bundle as it was at a commit, from the bundle or the one it extends: the build logs its thresholds
# and dimensions but not how it sizes each group, and logs nothing of `default`
.knw_link_bundle_file <- function(repo, sha, config, file) {
  show <- function(cfg, f) {
    tryCatch(.knw_git(repo, "show", paste0(sha, ":inst/extdata/configs/", cfg, "/", f)), error = function(e) NULL)
  }
  if (is.null(tryCatch(.knw_git(repo, "cat-file", "-e", paste0(sha, "^{commit}")), error = function(e) NULL))) {
    stop("the link checkout ", basename(repo), " does not hold the build's commit ", sha, ": fetch it", call. = FALSE)
  }
  seen <- character()
  cfg <- config
  while (!cfg %in% seen) {
    seen <- c(seen, cfg)
    x <- show(cfg, file)
    if (!is.null(x)) return(utils::read.csv(text = x, colClasses = "character", na.strings = c("", "NA")))
    y <- show(cfg, "config.yaml")
    up <- sub("^extends:[[:space:]]*([A-Za-z0-9_]+).*$", "\\1", grep("^extends:", y, value = TRUE))
    if (length(up) != 1L) break
    cfg <- up
  }
  stop("no ", file, " in link's bundle ", paste(seen, collapse = " or "), " at ", sha, call. = FALSE)
}

# The build is the one meant: link's `config`, finished, for exactly the target groups in both its logs and its
# segments, by one run at one clean commit of link and of fresh, which cuts and classifies the segments, under one config; its gradient the minimal parent's, which link stores in the
# segment's own column; and the flow load and the walk the published grades were made on. `b` holds `recompute` and
# `log` (one row per group: run, config, commit and whether it finished), `streams` (the groups with segments) and
# `record` (knw_build_record()).
.knw_review_build_check <- function(b, wsg, config, discharge_load, walk_md5) {
  want <- sort(wsg, method = "radix")
  held <- function(got, where) {
    g <- sort(unique(got), method = "radix")
    if (!identical(g, want)) {
      stop(where, " holds ", paste(g, collapse = ", "), ", not exactly ", paste(want, collapse = ", "), call. = FALSE)
    }
  }
  for (nm in c("recompute", "log")) {
    where <- if (nm == "log") "log" else "log_recompute"
    x <- b[[nm]]
    held(x$watershed_group_code, where)
    twice <- unique(x$watershed_group_code[duplicated(x$watershed_group_code)])
    if (length(twice)) stop(where, " holds ", paste(twice, collapse = ", "), " more than once", call. = FALSE)
    open <- x$watershed_group_code[!x$finished %in% TRUE]
    if (length(open)) stop(where, ": ", paste(open, collapse = ", "), " has not finished", call. = FALSE)
  }
  held(b$streams, "streams")
  both <- rbind(b$recompute, b$log)
  runs <- unique(c(both$run_uid, b$record$run_uid))
  if (length(runs) != 1L) {
    stop("the schema was built by ", length(runs), " runs: ", paste(runs, collapse = ", "), call. = FALSE)
  }
  off <- setdiff(unique(both$config_name), config)
  if (length(off)) stop("the schema was built from config ", paste(off, collapse = ", "), ", not ", config, call. = FALSE)
  hash <- unique(both$config_hash)
  if (length(hash) != 1L) stop("the schema was built from ", length(hash), " configs of that name", call. = FALSE)
  sha <- c(link = NA_character_, fresh = NA_character_)
  for (pkg in names(sha)) {
    v <- unique(both[[paste0(pkg, "_sha")]])
    if (length(v) != 1L || is.na(v)) {
      stop("the schema was built at ", length(v), " ", pkg, " commits, or at one it does not name", call. = FALSE)
    }
    if (!all(both[[paste0(pkg, "_dirty")]] %in% FALSE)) {
      stop("the schema was built by a ", pkg, " with uncommitted changes, or one that did not say", call. = FALSE)
    }
    sha[[pkg]] <- v
  }
  if (!grepl("^grad-parent(-[0-9]+)?$", b$record$tokens[["grad"]])) {
    stop("the build's gradient is ", b$record$tokens[["grad"]], ", not its minimal parent's (grad-parent), which the ",
         "curves were fitted on", call. = FALSE)
  }
  if (!identical(b$record$discharge_load, discharge_load)) {
    stop("the database's flow load is not the one the curves were graded on:\n  live:   ", b$record$discharge_load,
         "\n  graded: ", discharge_load, call. = FALSE)
  }
  if (!identical(b$record$walk_md5, walk_md5)) {
    stop("this tree's walk is not the one the published grades were walked by", call. = FALSE)
  }
  list(run_uid = runs, config_hash = hash, link_sha = sha[["link"]], fresh_sha = sha[["fresh"]])
}

# A key's curve, read from disk and held to what is tracked about it: the file's md5 in the run archive's index
# (`index`, knw_archive_index_read()), which covers the fitted model itself, and the fields the key's grade record names.
# The file is ignored by git, so a checkout can hold an older run's
.knw_review_curve <- function(path, rec, index) {
  if (!file.exists(path)) stop(path, " is not here: restore it with PULL=TRUE scripts/0336-archive.R", call. = FALSE)
  at <- index$event == "archived" & index$key == paste(rec$species_code, rec$stage, sep = "_") &
    index$tune_run == rec$tune_run & index$run_uid == rec$run_uid & basename(index$source) == basename(path)
  want <- unique(index$source_md5[at %in% TRUE])
  if (length(want) != 1L) {
    stop(basename(path), ": the archive index names ", length(want), " files of tuning run ", rec$tune_run, ", not one",
         call. = FALSE)
  }
  if (!identical(unname(tools::md5sum(path)), want)) {
    stop(path, " is not the curve tuning run ", rec$tune_run, " archived: move it aside, then restore it with PULL=TRUE ",
         "scripts/0336-archive.R", call. = FALSE)
  }
  cv <- readRDS(path)
  .knw_review_curve_check(cv, rec)
  cv
}

# Everything tracked that the grading (0326) and its checks read: the profile R starts with, in the workers too, the
# package they load, the two scripts with the limits they hold a set to, the published thresholds, the reference rates,
# the archive index the curves are held to, and the grade records. What they read that is not tracked is held
# elsewhere: the curves and grade tables to md5s in these files; 0326's build, flows and walk by
# .knw_review_build_check(), and link's bundle files by the commit that build logged; the known answers' build and
# flows by knw_build_record() and by the published grades they must reproduce. Link's published export, which
# STAGE=export reads, is pinned by nothing: that check is that the set joins to it, row for row, with `accessible` the
# same. A file a script comes to read is added here
.knw_review_reads <- c(".Rprofile", "DESCRIPTION", "NAMESPACE", "R", "inst", "scripts/0326-review-grade.R",
                       "data-raw/review_grade_check.R", "data/thresholds.csv", "data/archive_index.csv",
                       "data/tune/grade_reference.csv")

# The code a run is, as one token: the git object of each of those, with the R and mgcv that predict the rates. Taken as
# a script starts, since that is the code it loaded, and asked again at its end (.knw_review_code_held()), since some of
# these files are opened as it runs. Refused where a tracked file differs from HEAD or a file git does not hold lies
# among them, because load_all() runs every .R file in R/, and where data/ holds one, which it runs too. The scripts
# load with helpers = FALSE, so the tests' helpers are not code they run. At the end only the files read are asked about
# (`tree = FALSE`): a note edited meanwhile, or a tracked log the run itself appends to, changes nothing it ran
.knw_review_code <- function(root = ".", tree = TRUE) {
  recs <- .knw_git(root, "ls-tree", "--name-only", "HEAD", "data/tune/")
  reads <- c(.knw_review_reads, grep("_grades_record[.]csv$", recs, value = TRUE))
  off <- c(if (tree) .knw_git(root, "status", "--porcelain", "--untracked-files=no"),
           .knw_git(root, "status", "--porcelain", "--untracked-files=all", "--ignored", "--", reads))
  if (length(off)) {
    stop("the tree holds changes no commit has, so a run could not name its code: ",
         paste(utils::head(unique(off), 5), collapse = "; "), call. = FALSE)
  }
  stray <- list.files(file.path(root, "data"), "[.](R|r|rda|RData|rdata)$")
  if (length(stray)) stop("data/", stray[1], " would be loaded with the package: move it out of data/", call. = FALSE)
  id <- .knw_git(root, "rev-parse", paste0("HEAD:", reads))
  paste(c(paste(reads, id, sep = "="), paste0("R=", getRversion()), paste0("mgcv=", utils::packageVersion("mgcv"))),
        collapse = ";")
}

# the token is still the one taken at the start, or what ran is not one commit's code
.knw_review_code_held <- function(code, root = ".") {
  if (!identical(.knw_review_code(root, tree = FALSE), code)) {
    stop("the code or a table this run reads was committed to while it ran: run it again", call. = FALSE)
  }
  invisible(TRUE)
}

.knw_review_parts <- function(manifest) {
  unlist(lapply(manifest$files, function(f) {
    p <- if (is.null(f$parts)) list(f) else f$parts
    stats::setNames(vapply(p, function(x) x$sha256, character(1)), vapply(p, function(x) x$path, character(1)))
  }))
}

.knw_review_set <- function(manifest) {
  p <- .knw_review_parts(manifest)
  p <- p[order(names(p), method = "radix")]
  paste(names(p), p, sep = "=", collapse = ";")
}

# What a check passed, kept beside the set so an upload can ask: `code`, the token above, and `set`, the sha256 of every
# part of the set it read (NA for the known answers, which read no set)
.knw_review_pass <- function(path, stage, code, set = NA_character_) {
  row <- data.frame(stage = stage, code = code, set = set)
  old <- if (file.exists(path)) utils::read.csv(path, colClasses = "character", na.strings = "") else NULL
  utils::write.csv(rbind(old, row), path, row.names = FALSE, na = "")
}

# An upload is refused unless the three checks passed on this very code, and the two of a set on this very set, byte for
# byte: the run that uploads builds the set again, so what it built is held to what was checked
.knw_review_passed <- function(path, code, set) {
  x <- if (file.exists(path)) utils::read.csv(path, colClasses = "character", na.strings = "") else
    data.frame(stage = character(), code = character(), set = character())
  x <- x[x$code %in% code, , drop = FALSE]
  ok <- c(known = any(x$stage %in% "known"), published = any(x$stage %in% "published" & x$set %in% set),
          export = any(x$stage %in% "export" & x$set %in% set))
  if (!all(ok)) {
    stop("not uploaded: STAGE=", paste(names(ok)[!ok], collapse = ", STAGE="), " of data-raw/review_grade_check.R has not ",
         "passed on this code", if (any(!ok[-1])) " and this set", call. = FALSE)
  }
  invisible(TRUE)
}

# the curve's own account of itself is its record's
.knw_review_curve_check <- function(cv, rec) {
  q <- if (is.na(cv$pick$exc_q)) cv$curve$q else cv$pick$exc_q
  ok <- c(key = identical(c(cv$species_code, cv$stage), c(rec$species_code, rec$stage)),
          rule = identical(cv$pick$rule, rec$rule), run = identical(cv$run_uid, rec$run_uid),
          evidence = identical(cv$evidence_md5, rec$evidence_md5),
          gradient = identical(unname(cv$curve$cols[["grad"]]), rec$curve_grad),
          edges = .knw_grade_edge_ok(rec, cv), river = isTRUE(all.equal(as.numeric(q), as.numeric(rec$q_walk))),
          prior = isTRUE(all.equal(as.numeric(cv$curve$prior_sd), as.numeric(rec$curve_prior_sd))),
          deviance = isTRUE(abs(cv$null_heldout_curve - as.numeric(rec$null_heldout_curve)) < 1e-3),
          withheld = identical(format(isTRUE(cv$grade_withheld)), rec$grade_withheld))
  if (!all(ok)) {
    stop(rec$species_code, "_", rec$stage, ": the curve on disk is not the one its record describes (",
         paste(names(ok)[!ok], collapse = ", "), "): move it aside, then restore it with PULL=TRUE scripts/0336-archive.R",
         call. = FALSE)
  }
  TRUE
}
