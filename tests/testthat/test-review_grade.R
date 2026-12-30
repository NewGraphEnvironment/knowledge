# the review grades (#302): the key table says what link draws beside what was published, worked out from the build's
# own thresholds; every segment says why it has no grade; and a build that is not the one meant is refused

# link's threshold cells for the seven species as its tuned build logged them (run 20261226_011920-2e8703f0) and as
# link's `default` holds them: text, as link logs them
link_cells <- function(which) {
  x <- data.frame(
    species_code = c("BT", "CH", "CO", "GR", "SK", "ST", "WCT"),
    spawn_gradient_max = c("0.0549", "0.0449", "0.0549", "0.0249", "0.0249", "0.0449", "0.0549"),
    spawn_channel_width_min = c("2", "4", "2", "3", "2", "4", "2"), spawn_channel_width_max = "9999",
    spawn_mad_min = c("0.041", "0.46", "0.164", "0.2", "0.175", "0.447", "0.164"),
    spawn_mad_max = c(rep("9999", 6), "59.15"),
    rear_gradient_max = c("0.1049", "0.0549", "0.0549", "0.0549", NA, "0.0849", "0.0849"),
    rear_channel_width_min = "1.5", rear_channel_width_max = "9999",
    rear_mad_min = c("0.021", "0.5", "0.03", "0.021", NA, "0.02", "0.03"),
    rear_mad_max = c("9999", "100", "40", "9999", NA, "60", "40"),
    spawn_river_measure = NA_character_, spawn_river_discharge_min = NA_character_,
    spawn_river_channel_width_min = NA_character_, spawn_river_distance_max = NA_character_,
    rear_river_measure = c(NA, "model", NA, NA, NA, NA, NA), rear_river_discharge_min = c(NA, "3", NA, NA, NA, NA, NA),
    rear_river_channel_width_min = c(NA, "15", NA, NA, NA, NA, NA),
    rear_river_distance_max = c(NA, "1000", NA, NA, NA, NA, NA), stringsAsFactors = FALSE)
  if (which == "default") return(x)
  set <- function(sp, ...) {
    v <- list(...)
    for (n in names(v)) x[[n]][x$species_code == sp] <<- v[[n]]
  }
  set("BT", rear_mad_min = "0.35", spawn_river_measure = "discharge", spawn_river_discharge_min = "1",
      spawn_river_distance_max = "500")
  set("CH", rear_mad_min = "0.75", rear_gradient_max = "0.09", rear_river_measure = "discharge",
      rear_river_channel_width_min = NA)
  set("CO", rear_mad_min = "0.1", rear_river_measure = "discharge", rear_river_discharge_min = "3",
      rear_river_distance_max = "2000")
  set("ST", rear_mad_min = "0.5", rear_river_measure = "discharge", rear_river_discharge_min = "1",
      rear_river_distance_max = "250")
  x
}
link_scope <- function(ch) {
  data.frame(species = c("BT", "CH", "CO", "GR", "SK", "ST", "WCT"),
             rear_near_river = c("both", ch, "both", "both", "both", "both", "both"))
}
bundle <- function(which, method) {
  list(thresholds = link_cells(which), dimensions = link_scope(if (which == "default") "wetland_flow" else "both"),
       method = c(MORR = method, BULK = method, PINE = method, SETN = method))
}
groups_of <- list(BT = c("BULK", "MORR", "PINE", "SETN"), CH = c("BULK", "MORR", "SETN"), CO = c("BULK", "MORR", "SETN"),
                  GR = "PINE", SK = c("BULK", "MORR", "SETN"), ST = c("BULK", "MORR", "SETN"))

# a published thresholds table in data/thresholds.csv's columns: one row per component of a tuned rule, one per other key
thr_key <- function(sp, stage, status, var = NA, size = NA, grad = NA, q = NA, d = NA, scope = NA) {
  base <- data.frame(rule_id = paste(sp, stage, "v1", sep = "_"), species_code = sp, stage = stage, status = status)
  if (is.na(var)) {
    return(cbind(base, component = NA, model = NA, value = NA, near_river_scope = NA, rule = NA, n_wsg = NA))
  }
  rule <- paste0(if (var == "cw") "width>=" else "mad>=", size, "|g<=", grad, "|",
                 if (is.na(q)) "none" else paste0("Q", q, "@D", d))
  cbind(base[rep(1, 4), ], component = c("size", "gradient", "exception_q", "exception_d"), model = var,
        value = c(size, grad, q, d), near_river_scope = scope, rule = rule, n_wsg = 27)
}
thr_all <- function() {
  spawn <- lapply(c("CH", "CO", "GR", "SK", "ST", "WCT"), thr_key, stage = "spawn", status = "no_response")
  do.call(rbind, c(list(
    thr_key("BT", "rear", "fitted", "mad", 0.35, 0.1049), thr_key("BT", "spawn", "fitted", "cw", 2, 0.25, 1, 500, "both"),
    thr_key("CH", "rear", "fitted", "mad", 0.75, 0.09, 3, 1000, "both"),
    thr_key("CO", "rear", "fitted", "mad", 0.1, 0.0549, 3, 2000, "both"),
    thr_key("GR", "rear", "fitted", "cw", 1.5, 0.0549), thr_key("SK", "rear", "no_stream_rule"),
    thr_key("ST", "rear", "fitted", "mad", 0.5, 0.0849, 1, 250, "both"),
    thr_key("WCT", "rear", "underpowered", "mad", 0.03, 0.25)), spawn))
}
withheld_of <- c(BT_rear = FALSE, BT_spawn = FALSE, CH_rear = FALSE, CO_rear = TRUE, GR_rear = FALSE, ST_rear = FALSE,
                 WCT_rear = TRUE)
reference_of <- c(BT_rear = 0.2283, BT_spawn = 0.2169, CH_rear = 0.1605, GR_rear = 0.0971, ST_rear = 0.1766)
keys_of <- function(thr = thr_all(), drawn = bundle("tuned", "mad"), default = bundle("default", "cw"),
                    withheld = withheld_of, reference = reference_of) {
  .knw_review_keys(thr, withheld, reference, drawn, default, groups_of)
}
row_of <- function(k, id) k[k$rule_id == paste0(id, "_v1"), ]

test_that("the 14 keys say their status, what link draws and whether they carry grades", {
  k <- keys_of()
  expect_identical(nrow(k), 14L)
  expect_false(anyDuplicated(k$rule_id) > 0)
  st <- stats::setNames(k$status, sub("_v1$", "", k$rule_id))
  expect_identical(names(st)[st == "tuned"], c("BT_rear", "BT_spawn", "CH_rear", "CO_rear", "GR_rear", "ST_rear"))
  expect_identical(st[["WCT_rear"]], "underpowered")
  expect_identical(st[["SK_rear"]], "no stream rule")
  expect_identical(st[["CH_spawn"]], "no response")
  dr <- stats::setNames(k$drawn, names(st))
  expect_identical(names(dr)[dr == "published"], "BT_rear")
  expect_identical(names(dr)[dr == "part"], c("BT_spawn", "CH_rear", "CO_rear", "ST_rear"))
  expect_true(all(dr[c("GR_rear", "WCT_rear", "SK_rear", "SK_spawn", "BT_rear")] == c(rep("default", 4), "published")))
  gr <- stats::setNames(k$grades, names(st))
  expect_identical(names(gr)[gr == "graded"], names(reference_of))
  expect_identical(names(gr)[gr == "withheld"], c("CO_rear", "WCT_rear"))
  expect_equal(k$reference[k$grades == "graded"], unname(reference_of))
  expect_true(all(is.na(k$reference[k$grades != "graded"])))
  expect_identical(row_of(k, "GR_rear")$groups, "PINE")
  expect_true(is.na(row_of(k, "WCT_rear")$groups))
})

test_that("the difference is said in words, from both rules' own values", {
  k <- keys_of()
  expect_true(is.na(row_of(k, "BT_rear")$difference))
  expect_identical(row_of(k, "BT_rear")$rule_drawn, "mad>=0.35|g<=0.1049|none")
  sp <- row_of(k, "BT_spawn")
  expect_match(sp$difference, "gradient of 5.49 %, not the published 25 %", fixed = TRUE)
  expect_match(sp$difference, "mean annual flow of at least 0.041 m3/s, not by the published channel width of at least 2 m",
               fixed = TRUE)
  expect_no_match(sp$difference, "near-river")
  ch <- row_of(k, "CH_rear")
  expect_match(ch$difference, "above 100 m3/s", fixed = TRUE)
  expect_no_match(ch$difference, "near-river|gradient")
  expect_identical(ch$rule_drawn, "mad>=0.75&mad<=100|g<=0.09|Q3@D1000")
  # default's thresholds, but default itself sizes these groups by width: the lines are not default's own
  gr <- row_of(k, "GR_rear")$difference
  expect_match(gr, "published channel width of at least 1.5 m", fixed = TRUE)
  expect_match(gr, "link's default sizes these groups by channel width", fixed = TRUE)
  expect_match(row_of(k, "CH_spawn")$difference, "link's default sizes these groups by channel width", fixed = TRUE)
  # with one sizing method in both, that sentence goes
  same <- keys_of(default = bundle("default", "mad"))
  expect_no_match(row_of(same, "CH_spawn")$difference, "by channel width")
  expect_match(row_of(k, "SK_rear")$difference, "lakes")
})

test_that("another near-river pair, or another scope for it, is a difference", {
  d <- bundle("tuned", "mad")
  d$dimensions$rear_near_river[d$dimensions$species == "ST"] <- "wetland_flow"
  x <- row_of(keys_of(drawn = d), "ST_rear")
  expect_identical(x$drawn, "part")
  expect_match(x$difference, "near-river exception to lines through wetlands only", fixed = TRUE)
  d <- bundle("tuned", "mad")
  d$thresholds$rear_river_distance_max[d$thresholds$species_code == "ST"] <- "500"
  expect_match(row_of(keys_of(drawn = d), "ST_rear")$difference,
               "near-river exception is 1 m3/s within 500 m, not the published 1 m3/s within 250 m", fixed = TRUE)
  d$thresholds$rear_river_measure[d$thresholds$species_code == "ST"] <- NA
  expect_match(row_of(keys_of(drawn = d), "ST_rear")$difference, "no near-river exception", fixed = TRUE)
  d <- bundle("tuned", "mad")
  bt <- d$thresholds$species_code == "BT"
  d$thresholds$rear_river_measure[bt] <- "discharge"
  d$thresholds$rear_river_discharge_min[bt] <- "3"
  d$thresholds$rear_river_distance_max[bt] <- "1000"
  x <- row_of(keys_of(drawn = d), "BT_rear")
  expect_identical(x$drawn, "part")
  expect_match(x$difference, "which the published rule does not have", fixed = TRUE)
  # a river measured another way than the published pair cannot be put beside it
  d$thresholds$rear_river_measure[bt] <- "model"
  expect_error(keys_of(drawn = d), "measured by model")
})

test_that("an underpowered key draws its published rule or default's, and nothing else", {
  # as link's review bundle draws westslope cutthroat rearing: the tuned gradient, and no upper flow
  tuned_wct <- function(grad = "0.25", max = "9999") {
    d <- bundle("tuned", "mad")
    w <- d$thresholds$species_code == "WCT"
    d$thresholds$rear_gradient_max[w] <- grad
    d$thresholds$rear_mad_max[w] <- max
    d
  }
  x <- row_of(keys_of(drawn = tuned_wct()), "WCT_rear")
  expect_identical(x$status, "underpowered")
  expect_identical(x$drawn, "published")
  expect_identical(x$rule_drawn, "mad>=0.03|g<=0.25|none")
  expect_identical(x$rule_drawn, x$rule_published)
  expect_true(is.na(x$difference))
  expect_identical(x$grades, "withheld")
  expect_true(is.na(x$reference))
  # only that key's row moves
  a <- keys_of()
  b <- keys_of(drawn = tuned_wct())
  expect_identical(a[a$rule_id != "WCT_rear_v1", ], b[b$rule_id != "WCT_rear_v1", ])
  expect_identical(row_of(a, "WCT_rear")$drawn, "default")
  # part of the published rule is neither, on either side
  expect_error(keys_of(drawn = tuned_wct(max = "40")), "WCT_rear.*neither its published rule nor link's default")
  expect_error(keys_of(drawn = tuned_wct(grad = "0.0849")), "WCT_rear.*neither its published rule nor link's default")
})

test_that("a key that says one thing and draws another is refused", {
  bad <- thr_all()
  bad$status[bad$rule_id == "CH_spawn_v1"] <- "maybe"
  expect_error(keys_of(thr = bad), "status maybe")
  # an untuned key must be drawn with default's thresholds
  d <- bundle("tuned", "mad")
  d$thresholds$spawn_mad_min[d$thresholds$species_code == "CH"] <- "0.6"
  expect_error(keys_of(drawn = d), "CH_spawn.*neither tuned nor link's default")
  # a tuned key drawn with nothing of its rule and nothing of default's
  d <- bundle("tuned", "mad")
  bt <- d$thresholds$species_code == "BT"
  d$thresholds$rear_mad_min[bt] <- "9"
  d$thresholds$rear_gradient_max[bt] <- "0.01"
  d$thresholds$rear_river_measure[bt] <- "discharge"
  d$thresholds$rear_river_discharge_min[bt] <- "3"
  d$thresholds$rear_river_distance_max[bt] <- "1000"
  expect_error(keys_of(drawn = d), "BT_rear.*nothing of its published rule")
  # the groups are sized one way, a tuned key has a grade record, a graded one a reference
  d <- bundle("tuned", "mad")
  d$method[["PINE"]] <- "cw"
  expect_error(keys_of(drawn = d), "more than one way")
  expect_error(keys_of(withheld = withheld_of[-1]), "BT_rear.*no grade record")
  expect_error(keys_of(reference = reference_of[-1]), "BT_rear.*no reference")
  expect_error(keys_of(thr = thr_all()[thr_all()$rule_id != "CO_rear_v1", ]), "CO_rear")
})

seg_fx <- function() {
  data.frame(id_segment = 1:6, watershed_group_code = "PINE", linear_feature_id = 11:16, blue_line_key = 101:106,
             downstream_route_measure = 0.5, upstream_route_measure = 100.5, length_metre = 100,
             edge_type = c(1000L, 1000L, 1250L, 1000L, 1000L, 1000L),
             accessible = c(TRUE, FALSE, TRUE, TRUE, TRUE, TRUE), size = c(3, 3, 30, NA, 3, 0),
             dist_status = c("found", "no_walk", "none", "found", "no_walk", "found"),
             grade = c(0.4, NA, 1, NA, NA, NA), grade_class = c("0.2-0.4", NA, "0.8-1", NA, NA, NA))
}

test_that("every segment is kept, with the reason a grade is missing", {
  r <- .knw_review_rows(seg_fx(), "BT", "rear", edge_stream = c(1000L, 1100L, 2000L, 2300L))
  expect_identical(nrow(r), 6L)
  expect_identical(r$no_grade, c(NA, "not_accessible", NA, "no_size", "no_gradient", "no_size"))
  expect_identical(r$stream_branch, c(TRUE, TRUE, FALSE, TRUE, TRUE, TRUE))
  expect_identical(unique(r$rule_id), "BT_rear_v1")
  expect_identical(names(r), names(.knw_review_types()$grades))
  # a withheld key's segments are all there, and none is graded
  w <- .knw_review_rows(seg_fx()[, setdiff(names(seg_fx()), c("grade", "grade_class", "size", "dist_status"))], "CO",
                        "rear", edge_stream = 1000L, withheld = TRUE)
  expect_identical(unique(w$no_grade), "withheld")
  expect_true(all(is.na(w$grade)) && identical(names(w), names(r)))
})

test_that("an ungraded segment with no reason, a graded one with one, or a repeated position is refused", {
  s <- seg_fx()
  s$grade[1] <- NA
  expect_error(.knw_review_rows(s, "BT", "rear", 1000L), "1 accessible segments .* no reason")
  s <- seg_fx()
  s$grade[2] <- 0.3
  expect_error(.knw_review_rows(s, "BT", "rear", 1000L), "graded .* should not be")
  s <- seg_fx()
  s$blue_line_key[2] <- 101L
  expect_error(.knw_review_rows(s, "BT", "rear", 1000L), "share a position")
})

build_fx <- function() {
  wsg <- c("MORR", "BULK", "PINE", "SETN")
  uid <- "20261226_011920-2e8703f0"
  list(recompute = data.frame(watershed_group_code = wsg, run_uid = uid, config_name = "default_tuned_parent",
                              config_hash = "sha256:33", link_sha = "ec03", link_dirty = FALSE, fresh_sha = "3ad8",
                              fresh_dirty = FALSE, finished = TRUE),
       log = data.frame(watershed_group_code = wsg, run_uid = uid, config_name = "default_tuned_parent",
                        config_hash = "sha256:33", link_sha = "ec03", link_dirty = FALSE, fresh_sha = "3ad8",
                        fresh_dirty = FALSE, finished = TRUE),
       streams = wsg,
       record = list(run_uid = uid, tokens = c(cut = "cut-full-top-5", acc = "acc-v11", grad = "grad-parent-2",
                                               flow = "q-wet-fill"),
                     discharge_load = "wet 2026-10-24", walk_md5 = "w1"))
}
check_fx <- function(b) {
  .knw_review_build_check(b, wsg = c("BULK", "MORR", "PINE", "SETN"), config = "default_tuned_parent",
                          discharge_load = "wet 2026-10-24", walk_md5 = "w1")
}

test_that("only link's finished tuned-parent build of exactly the target groups is graded", {
  ok <- check_fx(build_fx())
  expect_identical(ok, list(run_uid = "20261226_011920-2e8703f0", config_hash = "sha256:33", link_sha = "ec03",
                           fresh_sha = "3ad8"))
  bad <- function(change, msg) {
    b <- build_fx()
    b <- change(b)
    expect_error(check_fx(b), msg)
  }
  bad(function(b) { b$recompute <- b$recompute[-1, ]; b }, "log_recompute holds BULK, PINE, SETN")
  bad(function(b) { b$recompute$finished[2] <- FALSE; b }, "log_recompute: BULK has not finished")
  bad(function(b) { b$recompute <- rbind(b$recompute, b$recompute[1, ]); b }, "log_recompute.*MORR more than once")
  bad(function(b) { b$log$finished[2] <- FALSE; b }, "log: BULK has not finished")
  bad(function(b) { b$streams <- c(b$streams, "MORK"); b }, "streams holds BULK, MORK, MORR, PINE, SETN")
  bad(function(b) { b$recompute$run_uid[1] <- "other"; b }, "2 runs")
  bad(function(b) { b$log$run_uid <- "other"; b }, "2 runs")
  bad(function(b) { b$record$run_uid <- "other"; b }, "2 runs")
  bad(function(b) { b$recompute$config_name <- "default_tuned"; b }, "config default_tuned")
  bad(function(b) { b$log$config_hash[1] <- "sha256:44"; b }, "2 configs")
  bad(function(b) { b$log$link_sha[1] <- "ffff"; b }, "2 link commits")
  bad(function(b) { b$recompute$link_dirty[1] <- NA; b }, "a link with uncommitted")
  bad(function(b) { b$log$fresh_sha[1] <- "ffff"; b }, "2 fresh commits")
  bad(function(b) { b$log$fresh_sha <- b$recompute$fresh_sha <- NA; b }, "does not name")
  bad(function(b) { b$log$fresh_dirty[1] <- TRUE; b }, "a fresh with uncommitted")
  bad(function(b) { b$record$tokens[["grad"]] <- "grad-seg"; b }, "grad-seg")
  bad(function(b) { b$record$discharge_load <- "wet 2026-12-25"; b }, "flow load")
  bad(function(b) { b$record$walk_md5 <- "w2"; b }, "walk")
})

test_that("a curve is graded with only where it is its record's", {
  rec <- list(species_code = "BT", stage = "rear", rule = "r1", run_uid = "u1", evidence_md5 = "a;b;c",
              curve_grad = "segment_gradient", grade_withheld = "FALSE", ref_edge = "1000;1100", q_walk = "10",
              curve_prior_sd = "2.5", null_heldout_curve = "6414.8183")
  cv <- list(species_code = "BT", stage = "rear", pick = list(rule = "r1", exc_q = NA_real_), run_uid = "u1",
             evidence_md5 = "a;b;c", grade_withheld = FALSE, null_heldout_curve = 6414.81831,
             curve = list(cols = c(grad = "segment_gradient"), edge_stream = c(1000L, 1100L), q = 10, prior_sd = 2.5))
  expect_true(.knw_review_curve_check(cv, rec))
  bad <- function(change) expect_error(.knw_review_curve_check(change(cv), rec), "BT_rear.*0336")
  bad(function(x) { x$species_code <- "CH"; x })
  bad(function(x) { x$pick$rule <- "r2"; x })
  bad(function(x) { x$run_uid <- "u2"; x })
  bad(function(x) { x$evidence_md5 <- "a;b;d"; x })
  bad(function(x) { x$curve$cols[["grad"]] <- "fwa_gradient"; x })
  bad(function(x) { x$curve$edge_stream <- 1000L; x })
  bad(function(x) { x$curve$q <- 3; x })
  bad(function(x) { x$curve$prior_sd <- 1; x })
  bad(function(x) { x$null_heldout_curve <- 6000; x })
  bad(function(x) { x$grade_withheld <- TRUE; x })
})

test_that("a curve file is held to the bytes the run archived, so an altered model is refused", {
  d <- withr::local_tempdir()
  f <- file.path(d, "BT_rear_curve.rds")
  rec <- list(species_code = "BT", stage = "rear", rule = "r1", run_uid = "u1", evidence_md5 = "a;b;c",
              curve_grad = "segment_gradient", grade_withheld = "FALSE", ref_edge = "1000", q_walk = "10",
              curve_prior_sd = "2.5", null_heldout_curve = "6414.8183", tune_run = "t1")
  cv <- list(species_code = "BT", stage = "rear", pick = list(rule = "r1", exc_q = NA_real_), run_uid = "u1",
             evidence_md5 = "a;b;c", grade_withheld = FALSE, null_heldout_curve = 6414.8183,
             curve = list(cols = c(grad = "segment_gradient"), edge_stream = 1000L, q = 10, prior_sd = 2.5,
                          model = list(coefficients = 1)))
  saveRDS(cv, f)
  index <- data.frame(event = c("archived", "archived", "promoted"), key = "BT_rear", tune_run = c("t1", "t0", "t1"),
                      run_uid = "u1", source = "data/tune/BT_rear_curve.rds",
                      source_md5 = c(unname(tools::md5sum(f)), "old", NA))
  expect_identical(.knw_review_curve(f, rec, index)$curve$model$coefficients, 1)
  cv$curve$model$coefficients <- 0.5
  saveRDS(cv, f)
  expect_true(.knw_review_curve_check(cv, rec))   # its own account of itself cannot tell
  expect_error(.knw_review_curve(f, rec, index), "is not the curve tuning run t1 archived")
  expect_error(.knw_review_curve(f, rec, index[2, ]), "names 0 files")
  expect_error(.knw_review_curve(file.path(d, "none.rds"), rec, index), "is not here")
})

test_that("an upload needs all three passes of this code, and two of this very set", {
  f <- withr::local_tempfile()
  man <- function(sha) {
    list(files = list(list(parts = list(list(path = "g/b", sha256 = sha), list(path = "g/a", sha256 = "1"))),
                      list(path = "keys.parquet", sha256 = "3")))
  }
  set <- .knw_review_set(man("2"))
  expect_identical(set, "g/a=1;g/b=2;keys.parquet=3")
  expect_error(.knw_review_passed(f, "c1", set), "STAGE=known, STAGE=published, STAGE=export")
  .knw_review_pass(f, "known", "c1")
  .knw_review_pass(f, "published", "c1", set)
  expect_error(.knw_review_passed(f, "c1", set), "STAGE=export of")
  .knw_review_pass(f, "export", "c0", set)
  expect_error(.knw_review_passed(f, "c1", set), "STAGE=export of")   # passed, on other code
  .knw_review_pass(f, "export", "c1", set)
  expect_true(.knw_review_passed(f, "c1", set))
  expect_error(.knw_review_passed(f, "c2", set), "STAGE=known, STAGE=published, STAGE=export .* this code")
  expect_error(.knw_review_passed(f, "c1", .knw_review_set(man("9"))), "STAGE=published, STAGE=export .* this set")
})

test_that("the code token moves with every file the grading and its checks read, and refuses what no commit holds", {
  repo <- withr::local_tempdir()
  git <- function(...) system2("git", c("-C", repo, "-c", "user.name=t", "-c", "user.email=t@example.com", ...),
                               stdout = TRUE, stderr = FALSE)
  git("init", "-q")
  files <- c(ifelse(.knw_review_reads %in% c("R", "inst"), file.path(.knw_review_reads, "a.R"), .knw_review_reads),
             "data/tune/BT_rear_grades_record.csv")
  put <- function(f, x) {
    dir.create(dirname(file.path(repo, f)), recursive = TRUE, showWarnings = FALSE)
    writeLines(x, file.path(repo, f))
  }
  for (f in c(files, "notes.md")) put(f, "1")
  put(".gitignore", "R/hidden.R")
  commit <- function() {
    git("add", "-A")
    git("commit", "-qm", "x", "--no-verify")
  }
  commit()
  seen <- .knw_review_code(repo)
  for (f in files) {
    put(f, "2")
    expect_error(.knw_review_code(repo), "changes no commit has", info = f)
    commit()
    now <- .knw_review_code(repo)
    expect_false(now %in% seen, info = f)
    seen <- c(seen, now)
  }
  # a commit to anything else leaves the token, and an untracked file elsewhere is no change
  put("notes.md", "2")
  commit()
  put("log.txt", "x")
  expect_identical(.knw_review_code(repo), utils::tail(seen, 1))
  # load_all() would run these, tracked or not, ignored or not
  for (f in c("R/new.R", "R/hidden.R", "inst/new.csv")) {
    put(f, "x")
    expect_error(.knw_review_code(repo), basename(f), fixed = TRUE, info = f)
    unlink(file.path(repo, f))
  }
  # and what it loads from the top of data/, even committed
  for (f in c("data/x.R", "data/x.rda")) {
    put(f, "x")
    commit()
    expect_error(.knw_review_code(repo), "would be loaded with the package", info = f)
    unlink(file.path(repo, f))
    commit()
  }
  # a commit made while a run reads is caught at its end
  start <- .knw_review_code(repo)
  expect_true(.knw_review_code_held(start, repo))
  # an edit to a tracked file no run reads stops a start, never an end; one to a file it reads stops both
  put("notes.md", "3")
  expect_error(.knw_review_code(repo), "notes.md")
  expect_true(.knw_review_code_held(start, repo))
  put("inst/a.R", "x")
  expect_error(.knw_review_code_held(start, repo), "inst/a.R")
  put("inst/a.R", "3")
  commit()
  expect_error(.knw_review_code_held(start, repo), "while it ran")
})

test_that("the two scripts load the package without the tests' helpers, which the token does not hold", {
  root <- testthat::test_path("..", "..")
  skip_if_not(file.exists(file.path(root, "scripts/0326-review-grade.R")), "no source-tree scripts/ (installed package)")
  for (f in c("scripts/0326-review-grade.R", "data-raw/review_grade_check.R")) {
    calls <- Filter(function(e) is.call(e) && grepl("load_all", deparse(e)[1]), as.list(parse(file.path(root, f))))
    expect_length(calls, 1)
    expect_identical(calls[[1]]$helpers, FALSE, info = f)
  }
})

test_that("the two scripts ask for the code again at their end, and 0326 gates what it sends", {
  root <- testthat::test_path("..", "..")
  skip_if_not(file.exists(file.path(root, "scripts/0326-review-grade.R")), "no source-tree scripts/ (installed package)")
  # every call to `f` in a script, wherever it sits
  calls <- function(file, f) {
    walk <- function(e) {
      if (!is.recursive(e)) return(NULL)
      c(if (is.call(e) && identical(e[[1]], as.name(f))) list(e), unlist(lapply(as.list(e), walk), recursive = FALSE))
    }
    walk(as.list(parse(file.path(root, file))))
  }
  for (f in c("scripts/0326-review-grade.R", "data-raw/review_grade_check.R")) {
    expect_length(calls(f, ".knw_review_code_held"), 1)
  }
  pub <- calls("scripts/0326-review-grade.R", "knw_publish")
  expect_length(pub, 1)
  expect_match(paste(deparse(pub[[1]]$gate), collapse = " "), ".knw_review_passed(", fixed = TRUE)
})

test_that("every tracked file the two scripts open is in the code token", {
  root <- testthat::test_path("..", "..")
  skip_if_not(file.exists(file.path(root, "scripts/0326-review-grade.R")), "no source-tree scripts/ (installed package)")
  src <- unlist(lapply(c("scripts/0326-review-grade.R", "data-raw/review_grade_check.R"), function(f) {
    l <- readLines(file.path(root, f))
    strings <- function(e) if (is.character(e)) e else if (is.recursive(e)) unlist(lapply(as.list(e), strings))
    unlist(lapply(as.list(parse(text = l)), strings))
  }))
  # every path-like string literal: a tracked one is covered, any other is an output, ignored, or made at run time
  paths <- unique(grep("^(data|R|inst|scripts|data-raw)/[^ ]*$", src, value = TRUE))
  known <- c("data/tune", "data/publish", "data/publish/review_grade", "data/publish/review_grade_checks.csv",
             "data/publish/review_grade_grades.csv", "data/publish/review_grade_keys.csv")
  expect_setequal(setdiff(paths, known), c("data/thresholds.csv", "data/archive_index.csv", "scripts/0326-review-grade.R"))
  expect_true(all(setdiff(paths, known) %in% .knw_review_reads))
  # the scripts themselves, the profile, the package they load, and the rates they paste onto data/tune
  expect_true(all(c("scripts/0326-review-grade.R", "data-raw/review_grade_check.R", ".Rprofile", "DESCRIPTION",
                    "NAMESPACE", "R", "inst", "data/tune/grade_reference.csv") %in% .knw_review_reads))
  # and the names they paste onto data/tune: the reference and the records, which the token holds, and the curves and
  # grade tables, held to md5s in the index and the records
  under <- unique(grep("^(_[a-z]|[a-z_]+[.](csv|rds)$)", src, value = TRUE))
  expect_setequal(under, c("grade_reference.csv", "_curve.rds", "_grades.csv", "_grades_record.csv",
                           "_grades_record\\.csv$", "_v1", "parameters_habitat_method.csv",
                           "parameters_habitat_thresholds.csv", "dimensions.csv"))
})

test_that("the set publishes to the private path as declared, and a second, different build replaces it", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("jsonlite")
  tmp <- withr::local_tempdir()
  build <- function(grade1, reference = "r1") {
    s <- seg_fx()
    s$grade[1] <- grade1
    f <- file.path(tmp, c("grades.csv", "keys.csv"))
    s$downstream_route_measure[1] <- 1234.5678901234567
    .knw_review_write(.knw_review_rows(s, "BT", "rear", 1000L), f[1])
    utils::write.csv(cbind(keys_of(), tune_run = "t", link_config = "c", link_run_uid = "u"), f[2], row.names = FALSE,
                     na = "")
    recipe <- list(code = list(knowledge = list(commit = strrep("a", 40), dirty = FALSE)),
                   config = list(files = .knw_receipt_config_files("settings"), settings = list(tune_run = "t")),
                   inputs = list(link_build = list(version_id = "u"), flow = list(version_id = "f"),
                                 evidence = list(version_id = "e"), reference = list(version_id = reference)))
    list(tables = data.frame(table = c("grades", "keys"), source = f, script = "s", description = "d"),
         receipt = list(output = "review_grade", recipe = recipe,
                        summary = list(rows = 6L, graded_rows = 2L, km_graded = 0.2, grade_sum = 1 + grade1)))
  }
  store <- file.path(tmp, "bucket")
  key <- function(u) file.path(store, sub("^s3://b/", "", u))
  sent <- character()
  local_mocked_bindings(.knw_aws_ls = function(args) if (file.exists(key(args[3]))) "found" else character(),
                        .knw_aws = function(args) {
    from <- if (startsWith(args[3], "s3://")) key(args[3]) else args[3]
    to <- if (startsWith(args[4], "s3://")) key(args[4]) else args[4]
    if (startsWith(args[4], "s3://")) sent <<- c(sent, args[4])
    dir.create(dirname(to), recursive = TRUE, showWarnings = FALSE)
    file.copy(from, to, overwrite = TRUE)
    character()
  })
  pub <- function(b, out, ...) {
    knw_publish(b$tables, file.path(tmp, out), id = "habitat/review_grade", note = "n", s3 = "s3://b/", hive = "grades",
                types = .knw_review_types(), receipt = b$receipt, ...)
  }
  m <- pub(build(0.4), "o1", republish = TRUE)
  expect_true("s3://b/habitat/review_grade/grades/species_code=BT/stage=rear/part.parquet" %in% sent)
  expect_identical(utils::tail(sent, 1), "s3://b/habitat/review_grade/manifest.json")
  sch <- unlist(m$files[[1]]$schema)
  expect_identical(sch[c("accessible", "stream_branch", "grade", "blue_line_key", "no_grade")],
                   c(accessible = "bool", stream_branch = "bool", grade = "double", blue_line_key = "int32",
                     no_grade = "string"))
  # another build's contents: refused without republish, replaced with it
  expect_error(pub(build(0.7), "o2"), "different contents")
  pub(build(0.7), "o3", republish = TRUE)
  got <- arrow::read_parquet(key("s3://b/habitat/review_grade/grades/species_code=BT/stage=rear/part.parquet"))
  expect_identical(got$grade[1], 0.7)
  # the position is link's to the last bit, so an exact join holds
  expect_identical(got$downstream_route_measure[1], 1234.5678901234567)
  # a gate that refuses the files just written sends nothing
  n <- length(sent)
  seen <- NULL
  expect_error(pub(build(0.9), "o5", republish = TRUE, gate = function(m) {
    seen <<- .knw_review_set(m)
    stop("not checked")
  }), "not checked")
  expect_identical(length(sent), n)
  expect_identical(seen, .knw_review_set(jsonlite::read_json(file.path(tmp, "o5", "manifest.json"))))
  # and is not asked where nothing is to be sent
  b <- build(0.9)
  expect_no_error(knw_publish(b$tables, file.path(tmp, "o6"), id = "habitat/review_grade", note = "n", s3 = NULL,
                              hive = "grades", types = .knw_review_types(), receipt = b$receipt,
                              gate = function(m) stop("not checked")))
  # a changed reference is a changed recipe
  pub(build(0.4, reference = "r2"), "o4", republish = TRUE)
  v <- crate::crt_receipt_compare(file.path(tmp, "o1", "receipt.json"), file.path(tmp, "o4", "receipt.json"),
                                  keys = knw_receipt_keys("review_grade"))
  expect_identical(v$verdict, "different")
})

test_that("a segment with no position is refused, since nothing could join it", {
  r <- .knw_review_rows(seg_fx(), "BT", "rear", 1000L)
  r$upstream_route_measure[3] <- NA
  expect_error(.knw_review_write(r, withr::local_tempfile()), "upstream_route_measure is missing on 1 segments")
})

test_that("a bundle's file is read at the build's commit, from the bundle it extends where it has none", {
  repo <- withr::local_tempdir()
  git <- function(...) system2("git", c("-C", repo, "-c", "user.name=t", "-c", "user.email=t@example.com", ...),
                               stdout = TRUE, stderr = FALSE)
  git("init", "-q")
  cfg <- function(nm) file.path(repo, "inst/extdata/configs", nm)
  for (nm in c("base", "child")) dir.create(cfg(nm), recursive = TRUE)
  writeLines("name: base", file.path(cfg("base"), "config.yaml"))
  writeLines(c("name: child", "extends: base   # why"), file.path(cfg("child"), "config.yaml"))
  writeLines(c("watershed_group_code,model", "PINE,mad"), file.path(cfg("base"), "m.csv"))
  git("add", "-A")
  git("commit", "-qm", "one", "--no-verify")
  sha <- git("rev-parse", "HEAD")
  # what the checkout holds now is not what the build read
  writeLines(c("watershed_group_code,model", "PINE,cw"), file.path(cfg("base"), "m.csv"))
  expect_identical(.knw_link_bundle_file(repo, sha, "child", "m.csv")$model, "mad")
  expect_error(.knw_link_bundle_file(repo, sha, "child", "none.csv"), "child or base")
  expect_error(.knw_link_bundle_file(repo, strrep("0", 40), "child", "m.csv"), "does not hold the build's commit")
})

test_that("a set is held to the published grades group by group, and a group with nothing accessible in either passes", {
  r <- data.frame(wsg = c("BULK", "ELKR"), n_new = c(100, 90), n_pub = c(80, 70), acc_new = c(50, 0), acc_pub = c(40, 0),
                  km = c(12, NA), km_new = c(11, NA), km_pub = c(11.5, NA), mean_new = c(0.5, NA), mean_pub = c(0.52, NA))
  expect_identical(.knw_review_moved(r), c(NA_character_, "none accessible"))
  moved <- function(col, value, i = 2) {
    r[[col]][i] <- value
    .knw_review_moved(r)[i]
  }
  # accessible in one and not in the other, whichever way
  expect_match(moved("acc_new", 3), "accessible in one")
  expect_match(moved("acc_pub", 3), "accessible in one")
  expect_match(moved("acc_new", 0, 1), "accessible in one")
  # a group one side holds no segments of has nothing accessible there either, and is no pass
  expect_match(moved("n_pub", 0), "no segments")
  expect_match(moved("n_new", 0), "no segments")
  # accessible in both with no stretch in common, nothing graded on a side, and each limit
  expect_match(moved("km", NA, 1), "no stretch in common")
  expect_match(moved("mean_pub", NA, 1), "limit")
  expect_match(moved("mean_new", 0.63, 1), "limit")
  expect_match(moved("mean_new", 0.40, 1), "limit")
  expect_true(is.na(moved("mean_new", 0.61, 1)))
  expect_match(moved("km_new", 13, 1), "limit")
  expect_match(moved("km_new", NA, 1), "limit")
  expect_match(moved("km_pub", 0, 1), "limit")
  # a count that could not be read is not zero
  expect_error(moved("acc_new", NA), "count")
})
