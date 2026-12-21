# The generated research pages (#211, #232): `data-raw/tuning_reports.R` writes research/tuning/ from the tracked
# tables and a hand-written block per page. These tests hold the generator's refusals on a small hand-made root (so
# they run wherever the package is installed) and, where the source tree's research/ and data/ are present, hold every
# committed page and the README to a fresh regeneration, byte for byte.

root <- testthat::test_path("..", "..")
has_tree <- file.exists(file.path(root, "research", "tuning", "README.md")) &&
  file.exists(file.path(root, "data", "tune", "CH_rear_summary.csv"))

w <- function(d, path) {
  dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)
  utils::write.csv(d, path, row.names = FALSE, na = "")
}

pick_q <- "mad>=0.75|g<=0.09|Q3@D1000"
pick_none <- "mad>=0.5|g<=0.09|none"
dflt <- "width>=1.5|g<=0.0549|none"

# a root holding one key's tables, made up, with only the columns the generator reads: chinook rearing by default, any
# key `.knw_report_pages` names (its summary's `response` is rearing's `U` or spawning's `S`), and `pick` the tuned rule
fixture_root <- function(block = NULL, edit = NULL, key = "CH_rear", pick = pick_q) {
  dir <- withr::local_tempdir(.local_envir = parent.frame())
  m <- function(...) file.path(dir, ...)
  sp <- sub("_.*$", "", key)
  st <- sub("^[^_]*_", "", key)
  page <- .knw_report_pages[[key]]
  if (is.null(block)) block <- fixture_block(key = key)
  near <- !endsWith(pick, "|none")
  for (f in c("checks.csv", "settings.csv", "baselines.csv")) {
    dir.create(m("inst", "method"), recursive = TRUE, showWarnings = FALSE)
    file.copy(system.file("method", f, package = "knowledge"), m("inst", "method", f))
  }
  rules <- c(dflt, pick_q, "mad>=0.28|g<=0.0549|none", "mad>=0.28|g<=0.09|Q3@D1000", pick_none)
  tabs <- list()
  summ <- list(
    species_code = sp, stage = st, response = if (st == "rear") "U" else "S", status = "fitted", visits_in = 900,
    detections = 60, groups = 20, groups_both = 12, rule_recommended = pick, rule_best = pick,
    rule_link_tuned = rules[3],
    rule_recommended_flow = rules[4], region_n = 2, dev_null = 500, default_ddev = 30, default_se = 10,
    default_in_region = FALSE, link_tuned_ddev = 5, link_tuned_se = 10, link_tuned_in_region = TRUE,
    honest_dev_rec = 90, honest_dev_default = 100, seeds_rec_in_region = 3, seeds_default_in_region = 1,
    seeds_n = 4, seeds_same_rec = 2, boot_rec_share = 0.1, dev_curve = 80, null_heldout_curve = 95,
    grade_withheld = FALSE, curve_edf = "s(grad)=2", curve_prior_sd = 2.5, curve_grad = "segment_gradient",
    tune_run = "20990101_0000", run_uid = "run-a", evidence_md5 = "e1;e2;e3", evidence_ledger = "ledger.csv",
    evidence_dir = "data/fdis/derived"
  )
  tabs$summary <- as.data.frame(summ)
  tabs$tune <- data.frame(rule = rules, size_var = c("width", "mad", "mad", "mad", "mad"),
                          size_min = c(1.5, 0.75, 0.28, 0.28, 0.5), grad_max = c(0.0549, 0.09, 0.0549, 0.09, 0.09),
                          exc_q = c(NA, 3, NA, 3, NA), exc_d = c(NA, 1000, NA, 1000, NA), departures = c(0, 3, 1, 3, 1),
                          converged = TRUE, dev_heldout = c(430, 400, 405, 404, 420), ddev_best = c(30, 0, 5, 4, 20),
                          se_diff = c(10, 0, 10, 9, 8), in_region = c(FALSE, TRUE, TRUE, TRUE, FALSE),
                          is_default = c(TRUE, FALSE, FALSE, FALSE, FALSE), n_visits = 800, n_detect = 50,
                          n_in = c(400, 300, 350, 320, 310), raw_rate_in = 0.1, raw_rate_out = 0.02)
  tabs$record <- data.frame(species_code = sp, stage = st, rule = pick, run_uid = "run-a",
                            tune_run = "20990101_0000", evidence_md5 = "e1;e2;e3", link_sha = "sha1",
                            link_version = "0.1.0", ref_population = "stream_branch", ref_edge = "1000;1100",
                            q_walk = 3, walk = "bank", discharge_load = "a load", token_cut = "cut-min",
                            token_acc = "acc-v5", token_grad = "grad-seg", token_flow = "q-fwapg")
  tabs$honest <- data.frame(fold = 1:2, rule = c(pick, rules[4]), n_wsg = 6, dev_rec = c(40, 50),
                            dev_default = c(45, 55))
  tabs$seeds <- data.frame(seed = 55, recommended = pick)
  tabs$smoke <- data.frame(check = c("null_ratio", ""), value = c(1, NA), limit = c(1.25, NA), pass = c("TRUE", ""),
                           table = c("checks", "rules"))
  cmp <- data.frame(watershed_group_code = c("AAAA", "BBBB"), species_code = sp, stage = st, structure = "door",
                    accessible_km = 100, default_km = c(50, 40), tuned_km = c(45, 48), gained_km = c(5, 10),
                    lost_km = c(10, 2), gained_exception_km = if (near) c(4, 8) else 0, default_graded_km = 30,
                    tuned_graded_km = 33, change_pct = c(-10, 20), default_rule = "width>=1.5", tuned_rule = pick,
                    tuned_structure = "door", config_sha = "sha1")
  tabs$compare <- cmp
  tabs$change <- data.frame(direction = c("gained", "lost"), reason = c("exception", "size"), order = c("1", "2"),
                            km = c(12, 9), structure = "door", tuned_rule = pick)
  fdis <- data.frame(check = "fdis_visits", rule = rep(c("default", "door"), each = 2),
                     segment = rep(c("rearing", "accessible_not_rearing"), 2), n = 100, n_detect = c(10, 5, 20, 2),
                     lift_lo = NA, tuned_structure = "door")
  obs <- data.frame(check = "bcfishobs_outside", rule = "door_minus_default", segment = "", n = 50, n_detect = NA,
                    lift_lo = 0.2, tuned_structure = "door")
  tabs$checks <- rbind(fdis, obs)
  tabs$thresholds <- data.frame(species_code = sp, stage = st,
                                component = c("size", "gradient", "exception_q", "exception_d"),
                                link_parameter = paste0(st, c("_mad_min", "_gradient_max", "_river_discharge_min",
                                                              "_river_distance_max")),
                                value = c(if (near) 0.75 else 0.5, 0.09, if (near) c(3, 1000) else c(NA, NA)),
                                range_lo = c(0.28, 0.0549, 3, 1000), range_hi = c(0.75, 0.09, 3, 1000),
                                unit = c("m3/s", "fraction", "m3/s", "m"), rule = pick, rule_196 = rules[3],
                                rule_flow_196 = rules[3], near_river_scope = if (near) "both" else NA)
  tabs$timing <- data.frame(wsg_code = "AAAA", species_code = sp, life_stage = "spawning", start = "08-01",
                            end = "09-15", source = "a_source", note = "")
  # rows 1 and 2 are twins: the same eight fields, another quote
  tabs$lit <- data.frame(species_code = "CH", life_stage = "rearing", variable = "discharge",
                         parameter = "rear_mad_min", bound = "min", value_min = c("0.28", "0.28", "0.5"),
                         value_max = "", unit = "m3/s",
                         citation_key = c("smith2009A", "smith2009A", "jones2015B"), page = "13",
                         quote = c("a quote", "another quote", "a third"))
  # one edit (`tab`, `col`, `row`, `val`), or a function of the tables, before the ALL row is summed
  if (is.function(edit)) {
    tabs <- edit(tabs)
  } else if (!is.null(edit)) {
    tabs[[edit$tab]][[edit$col]][edit$row] <- edit$val
  }
  cmp <- tabs$compare
  all_row <- cmp[1, ]
  all_row$watershed_group_code <- "ALL"
  for (k in c("accessible_km", "default_km", "tuned_km", "gained_km", "lost_km", "gained_exception_km",
              "default_graded_km", "tuned_graded_km")) all_row[[k]] <- sum(cmp[[k]])
  all_row$change_pct <- 100 * (all_row$tuned_km - all_row$default_km) / all_row$default_km
  tabs$compare <- rbind(cmp, all_row)
  kf <- function(x) paste0(key, "_", x, ".csv")
  w(tabs$summary, m("data", "tune", kf("summary")))
  w(tabs$tune, m("data", "tune", kf("tune")))
  w(tabs$record, m("data", "tune", kf("grades_record")))
  w(tabs$honest, m("data", "tune", kf("honest")))
  w(tabs$seeds, m("data", "tune", kf("seeds")))
  w(tabs$smoke, m("data", "tune", kf("smoke")))
  w(tabs$compare, m("data", "compare", kf("compare")))
  w(tabs$compare, m("data", "compare", "compare.csv"))
  w(tabs$change, m("data", "compare", kf("change")))
  w(tabs$checks, m("data", "compare", kf("checks")))
  w(tabs$thresholds, m("data", "thresholds.csv"))
  w(tabs$timing, m("data", "life_history_timing.csv"))
  w(tabs$lit, m("data", "literature_evidence.csv"))
  dir.create(m("research", "tuning", "blocks"), recursive = TRUE)
  writeLines(c("# Tuning pages", "", "One page per key, held to #232."),
             m("research", "tuning", "blocks", "_opening.md"))
  writeLines(sub("<MD5>", .knw_lines_md5(m("data", "literature_evidence.csv"), 1), block, fixed = TRUE),
             m("research", "tuning", "blocks", paste0(page, ".yml")))
  dir
}

fixture_block <- function(walk = "The pick reads {facts$pick$size_var} at {num(facts$pick$size_min)} (#211).",
                          test = "!facts$summary$default_in_region", row = "1", extra = character(),
                          key = "CH_rear") {
  c("key: |-", paste0("  ", key), "title: |-", "  Chinook rearing", "issues: |-", "  #232",
    "walk: |-", paste0("  ", walk), "prior: |-", "  As {yr(1)} has it ({lrow(1)}): {facts$lit$r1$value_min}.",
    "left_open: |-", "  Nothing.", "not: |-", "  - Not a limit.",
    "literature:", paste0("  - row: \"", row, "\""), "    citation_key: \"smith2009A\"", "    page: \"13\"",
    "    variable: \"discharge\"", "    parameter: \"rear_mad_min\"", "    bound: \"min\"", "    value_min: \"0.28\"",
    "    value_max: \"\"", "    unit: \"m3/s\"", "    md5: \"<MD5>\"",
    "expect:", "  - name: \"default is outside\"", "    test: |-", paste0("      ", test), extra)
}

gen <- function(dir, key = "CH_rear") .knw_report_write(dir, file.path(dir, "out"), key)
page_of <- function(dir, key = "CH_rear") {
  gen(dir, key)
  readLines(file.path(dir, "out", paste0(.knw_report_pages[[key]], ".md")), encoding = "UTF-8")
}
has <- function(page, x) any(grepl(x, page, fixed = TRUE))

test_that("a fixture root generates a page and a README, every number from its tables", {
  dir <- fixture_root()
  out <- gen(dir)
  expect_setequal(basename(out), c("chinook_rearing.md", "README.md"))
  page <- readLines(file.path(dir, "out", "chinook_rearing.md"), encoding = "UTF-8")
  expect_true(any(grepl("The pick reads mad at 0.75 (#211).", page, fixed = TRUE)))
  expect_true(any(grepl("As 2009 has it (row 1): 0.28.", page, fixed = TRUE)))
  expect_true(any(grepl("Floodplain hectares are withheld", page, fixed = TRUE)))
  # a rerun writes the same bytes
  a <- tools::md5sum(out)
  gen(dir)
  expect_identical(unname(tools::md5sum(out)), unname(a))
  readme <- readLines(file.path(dir, "out", "README.md"))
  expect_true(any(grepl("^\\| CH_rear \\| fitted \\|", readme)))
})

test_that("a false expectation stops the generator and names it, and nothing is written", {
  dir <- fixture_root(fixture_block(test = "facts$summary$default_in_region"))
  expect_error(gen(dir), "expectation `default is outside` does not hold")
  expect_false(dir.exists(file.path(dir, "out")))
})

test_that("an expectation over a fact the facts lack is an error, never TRUE", {
  dir <- fixture_root(fixture_block(test = "all(facts$sumary$default_in_region == 2)"))
  expect_true(all(NULL == 2))
  expect_error(gen(dir), "no element `sumary`")
})

test_that("an expectation that returns anything but one TRUE stops", {
  for (t in c("as.logical(NA)", "c(TRUE, TRUE)", "sum(1)", "logical(0)")) {
    expect_error(gen(fixture_root(fixture_block(test = t))), "does not hold", info = t)
  }
})

test_that("a typed number in block prose stops; a placeholder, an issue reference or an allowed literal does not", {
  expect_error(gen(fixture_root(fixture_block(walk = "The floor is 0.75 m3/s (#211)."))), "a typed number \\(0.75")
  expect_error(gen(fixture_root(fixture_block(walk = "Twelve groups, in 2026."))), "a typed number \\(2026.\\)")
  dir <- fixture_root(fixture_block(walk = "In 2026 (link#331).",
                                    extra = c("allow:", "  - text: \"2026\"", "    why: \"a year\"")))
  expect_no_error(gen(dir))
})

test_that("a number typed inside a placeholder or into the title stops; a row number or digits argument does not", {
  expect_error(gen(fixture_root(fixture_block(walk = "It is {0.75} m (#211)."))), "inside a placeholder \\(\\{0.75\\}")
  expect_error(gen(fixture_root(fixture_block(walk = "It is {num(0.75, 1)} m."))), "inside a placeholder")
  expect_error(gen(fixture_root(fixture_block(walk = "It is {\"0.75\"} m."))), "inside a placeholder")
  b <- fixture_block(walk = "It is {rule(\"mad>=0.5|g<=0.07|none\")}.")
  expect_error(gen(fixture_root(b)), "inside a placeholder")
  b <- fixture_block(walk = "It is {num(facts$pick$size_min, 2)} ({lrow(1)}, {yr(1)}).")
  expect_no_error(gen(fixture_root(b)))
  b[which(b == "  Chinook rearing")] <- "  Chinook rearing in 2026"
  expect_error(gen(fixture_root(b)), "title: a typed number")
})

test_that("a non-ASCII digit, an issue reference with a percent, a placeholder in the opening stop", {
  expect_error(gen(fixture_root(fixture_block(walk = "It is \uff17 m."))), "a typed number")
  expect_error(gen(fixture_root(fixture_block(walk = "It is #7 % steep."))), "a typed number")
  expect_no_error(gen(fixture_root(fixture_block(walk = "It reads m\u00b3/s (#211)."))))
  dir <- fixture_root()
  cat("{7 %}\n", file = file.path(dir, "research", "tuning", "blocks", "_opening.md"), append = TRUE)
  expect_error(gen(dir), "_opening.md holds a placeholder")
})

test_that("a declared source outside the tree stops", {
  src <- function(path) fixture_block(extra = c("sources:", "  - name: \"x\"", paste0("    path: \"", path, "\"")))
  expect_error(gen(fixture_root(src("../x.csv"))), "outside the tree")
  expect_error(gen(fixture_root(src("/etc/x.csv"))), "outside the tree")
})

test_that("the README stops on a tuned key with no ALL row", {
  dir <- fixture_root()
  cmp <- utils::read.csv(file.path(dir, "data", "compare", "compare.csv"), check.names = FALSE)
  utils::write.csv(cmp[cmp$watershed_group_code != "ALL", ], file.path(dir, "data", "compare", "compare.csv"),
                   row.names = FALSE, na = "")
  expect_error(gen(dir), "holds 0 ALL rows")
})

test_that("an expectation over a fact that is NULL stops, rather than passing on NULL", {
  dir <- fixture_root(fixture_block(test = "all(facts$link_tuned$grad_max > 99)"),
                      edit = list(tab = "summary", col = "rule_link_tuned", row = 1, val = NA))
  expect_error(gen(dir), "element `link_tuned` is NULL")
})

test_that("a key with no baselines rows is generated, and says so", {
  dir <- fixture_root()
  b <- utils::read.csv(file.path(dir, "inst", "method", "baselines.csv"), check.names = FALSE)
  utils::write.csv(b[0, ], file.path(dir, "inst", "method", "baselines.csv"), row.names = FALSE)
  gen(dir)
  page <- readLines(file.path(dir, "out", "chinook_rearing.md"), encoding = "UTF-8")
  expect_true(any(grepl("holds no row for chinook rearing", page, fixed = TRUE)))
  expect_true(any(grepl("`inst/method/baselines.csv` | header (no rows) |", page, fixed = TRUE)))
})

test_that("floodplain hectares are withheld unless the key's rows name this tuning run", {
  fp <- function(run) {
    dir <- fixture_root()
    utils::write.csv(data.frame(species_code = "CH", stage = "rear", tune_run = run, ha = 1),
                     file.path(dir, "data", "compare", "floodplain.csv"), row.names = FALSE)
    gen(dir)
    readLines(file.path(dir, "out", "chinook_rearing.md"), encoding = "UTF-8")
  }
  expect_true(any(grepl("Floodplain hectares are withheld", fp("20980101_0000"), fixed = TRUE)))
  expect_true(any(grepl("name this tuning run; this page does not yet print", fp("20990101_0000"), fixed = TRUE)))
})

test_that("the README refuses a comparison of another rule", {
  dir <- fixture_root()
  cmp <- utils::read.csv(file.path(dir, "data", "compare", "compare.csv"), check.names = FALSE)
  cmp$tuned_rule[cmp$watershed_group_code == "ALL"] <- dflt
  utils::write.csv(cmp, file.path(dir, "data", "compare", "compare.csv"), row.names = FALSE, na = "")
  expect_error(gen(dir), "compare.csv's CH_rear ALL row is not the summary's rule")
})

test_that("a cited literature row swapped for its twin stops", {
  # row 2 has row 1's eight fields; the block's md5 is row 1's line
  expect_error(gen(fixture_root(fixture_block(row = "2"))), "literature row 2's line has md5")
  dir <- fixture_root(edit = list(tab = "lit", col = "page", row = 1, val = "14"))
  expect_error(gen(dir), "literature row 1's page is `14`")
})

test_that("a comparison of another rule, or of another link commit, or a record of another run, stops", {
  expect_error(gen(fixture_root(edit = list(tab = "compare", col = "tuned_rule", row = 2, val = dflt))),
               "tuned_rule .* is not the summary's pick")
  expect_error(gen(fixture_root(edit = list(tab = "change", col = "tuned_rule", row = 1, val = dflt))),
               "_change.csv's tuned_rule")
  expect_error(gen(fixture_root(edit = list(tab = "compare", col = "config_sha", row = 1, val = "sha2"))),
               "config_sha sha2 is not the grade record's link_sha")
  expect_error(gen(fixture_root(edit = list(tab = "record", col = "tune_run", row = 1, val = "20990102_0000"))),
               "the grade record's tuning run is not the summary's")
  expect_error(gen(fixture_root(edit = list(tab = "thresholds", col = "rule", row = 1, val = dflt))),
               "data/thresholds.csv's CH_rear rule")
})

test_that("a block field YAML reads as anything but a string is refused", {
  b <- fixture_block()
  expect_error(gen(fixture_root(sub("  - row: \"1\"", "  - row: 1", b, fixed = TRUE))), "row must be one quoted string")
  b2 <- b
  b2[which(b2 == "title: |-") + 0:1] <- c("title: no", "# dropped")
  expect_error(gen(fixture_root(b2)), "title must be one quoted string .*logical")
})

test_that("a spawning key's page says its response is spawner evidence, never a catch", {
  page <- page_of(fixture_root(key = "BT_spawn"), "BT_spawn")
  expect_true(has(page, paste0("900 electrofishing visits in 20 watershed groups were in the tuning's population, each ",
                               "a visit that caught bull trout and maturity-coded at least one of its fish; 60 of them ",
                               "carried spawner evidence.")))
  expect_true(has(page, "The 12 groups where spawner evidence was both found and not found hold the 800 visits"))
  expect_true(has(page, "spawner evidence was found on 10.0 % of those, against 2.0 % outside it"))
  expect_false(has(page, "were caught on"))
  expect_false(has(page, "of them with bull trout"))
  expect_true(has(page, "The spawner-evidence curve ("))
  expect_false(has(page, "detection curve"))
  expect_false(has(page, "caught and not caught"))
  expect_true(has(page, "12 groups had both outcomes, spawner evidence found and not found,"))
  # rearing keeps its catch words
  page <- page_of(fixture_root(key = "BT_rear"), "BT_rear")
  expect_true(has(page, "60 of them with bull trout"))
  expect_true(has(page, "The detection curve ("))
  expect_true(has(page, "12 groups had both outcomes, bull trout caught and missed,"))
})

test_that("a summary with no response the generator knows stops", {
  dir <- fixture_root(edit = list(tab = "summary", col = "response", row = 1, val = "X"))
  expect_error(gen(dir), "response")
})

test_that("a withheld grade prints no graded km and says why; graded km missing where it is published stops", {
  withhold <- function(tabs) {
    tabs$summary$grade_withheld <- TRUE
    tabs$compare$default_graded_km <- NA
    tabs$compare$tuned_graded_km <- NA
    tabs
  }
  page <- page_of(fixture_root(edit = withhold))
  expect_false(has(page, "NA km"))
  expect_false(has(page, "Weighted by grade"))
  expect_true(has(page, "Grades are withheld (\"The grade\", below), so no km are weighted by grade."))
  missing <- function(tabs) {
    tabs$compare$default_graded_km <- NA
    tabs
  }
  expect_error(gen(fixture_root(edit = missing)), "graded km")
})

test_that("a group with no km under default is left out of the range, the median and the count, and is named", {
  empty <- function(tabs) {
    z <- tabs$compare[1, ]
    z$watershed_group_code <- "CCCC"
    for (k in c("accessible_km", "default_km", "tuned_km", "gained_km", "lost_km", "gained_exception_km",
                "default_graded_km", "tuned_graded_km")) z[[k]] <- 0
    z$change_pct <- NA
    tabs$compare <- rbind(tabs$compare, z)
    tabs
  }
  page <- page_of(fixture_root(edit = empty))
  expect_true(has(page, paste0("Across the 2 groups with a change to measure, the change runs from -10.0 % (AAAA) to ",
                               "20.0 % (BBBB), median 5.0 %; 1 of them gains. 1 group (CCCC) draws no km under ",
                               "`default`, nor under the tuned rule, so has no change to measure.")))
  expect_false(has(page, "NA %"))
  # x/0 is written Inf, not blank: a group where default draws nothing and the tuned rule draws km is named too
  grows <- function(tabs) {
    tabs <- empty(tabs)
    z <- tabs$compare$watershed_group_code == "CCCC"
    tabs$compare$tuned_km[z] <- 5
    tabs$compare$gained_km[z] <- 5
    tabs$compare$change_pct[z] <- Inf
    tabs
  }
  page <- page_of(fixture_root(edit = grows))
  expect_true(has(page, paste0("median 5.0 %; 1 of them gains. 1 group (CCCC) draws no km under `default`, and 5 km ",
                               "under the tuned rule, so has no change to measure.")))
  expect_false(has(page, "Inf %"))
  # a change that is not finite where default draws km is not explained by that sentence, so it stops
  for (v in c(NA, Inf)) {
    odd <- function(tabs) {
      tabs$compare$change_pct[1] <- v
      tabs
    }
    expect_error(gen(fixture_root(edit = odd)), "change_pct", info = v)
  }
})

test_that("the thresholds table prints a value as the table holds it, not to three figures", {
  page <- page_of(fixture_root(edit = list(tab = "thresholds", col = "range_lo", row = 2, val = 0.1049)))
  expect_true(has(page, "| gradient | rear_gradient_max | 0.09 | 0.1049 | 0.09 | fraction |"))
})

test_that("a pick without the near-a-river allowance prints none, no allowance's gain, and a singular departure", {
  page <- page_of(fixture_root(pick = pick_none))
  expect_true(has(page, "| exception_q | rear_river_discharge_min | none | 3 | 3 | m3/s |"))
  expect_true(has(page, "| exception_d | rear_river_distance_max | none | 1,000 | 1,000 | m |"))
  expect_false(has(page, "through the near-a-river allowance"))
  expect_true(has(page, "15 km gained and 12 km lost"))
  expect_true(has(page, ", 1 departure from `default` and"))
  # above the provenance table, whose pins of R/ read NA on a fixture root
  expect_false(any(grepl("\\bNA\\b", page[seq_len(match("### Provenance", page))])))
  # a pick with the allowance keeps its clause, and a plural
  page <- page_of(fixture_root())
  expect_true(has(page, "15 km gained, 12 of them through the near-a-river allowance, and 12 km lost"))
  expect_true(has(page, ", 3 departures from `default` and"))
  # a blank threshold the pick does not explain stops: a size part, or an allowance part under a pick that has one
  expect_error(gen(fixture_root(pick = pick_none, edit = list(tab = "thresholds", col = "value", row = 1, val = NA))),
               "blank value the pick does not explain")
  expect_error(gen(fixture_root(edit = list(tab = "thresholds", col = "value", row = 3, val = NA))),
               "blank value the pick does not explain")
  # a gain through an allowance the pick does not have stops
  expect_error(gen(fixture_root(pick = pick_none, edit = list(tab = "compare", col = "gained_exception_km", row = 1,
                                                             val = 4))), "allowance")
})

test_that("a check not run for the stage prints a dash for its value, not NA", {
  no_fdis <- function(tabs) {
    tabs$checks <- tabs$checks[tabs$checks$check != "fdis_visits", ]
    tabs
  }
  page <- page_of(fixture_root(key = "BT_spawn", edit = no_fdis), "BT_spawn")
  row <- grep("^\\| `fdis_inside` \\|", page, value = TRUE)
  expect_length(row, 1)
  expect_true(grepl("| \u2014 | \u2014 | not run for this stage |", row, fixed = TRUE))
})

test_that("a blank timing date prints blank, not NA", {
  page <- page_of(fixture_root(edit = list(tab = "timing", col = "end", row = 1, val = NA)))
  expect_true(has(page, "| AAAA | spawning | 08-01 |  | a_source |"))
})

test_that("every committed page and the README equal a fresh regeneration, byte for byte", {
  skip_if_not(has_tree, "no source-tree research/ and data/ (installed package)")
  out <- withr::local_tempdir()
  written <- .knw_report_write(root, out)
  for (f in written) {
    committed <- file.path(root, "research", "tuning", basename(f))
    expect_true(file.exists(committed), info = basename(f))
    expect_identical(unname(tools::md5sum(f)), unname(tools::md5sum(committed)),
                     info = paste(basename(f), "differs from a fresh run of data-raw/tuning_reports.R"))
  }
  committed <- list.files(file.path(root, "research", "tuning"), pattern = "\\.md$")
  expect_setequal(committed, basename(written))
})

test_that("every page's pins are the tracked sources' md5s", {
  skip_if_not(has_tree, "no source-tree research/ and data/ (installed package)")
  for (k in names(.knw_report_pages)) {
    rel <- file.path("research", "tuning", "blocks", paste0(.knw_report_pages[[k]], ".yml"))
    if (!file.exists(file.path(root, rel))) next
    b <- .knw_report_block(file.path(root, rel))
    pins <- .knw_report_pins(.knw_report_facts(k, root, b), root, b, rel)
    page <- readLines(file.path(root, "research", "tuning", paste0(.knw_report_pages[[k]], ".md")), encoding = "UTF-8")
    for (i in seq_len(nrow(pins))) {
      expect_true(any(grepl(paste0("`", pins$source[i], "` | ", pins$rows[i], " | `", pins$md5[i], "`"), page,
                            fixed = TRUE)), info = paste(k, pins$source[i]))
      # the pin is the file's own md5 where the page pins the whole file
      if (pins$rows[i] == "all" && pins$md5[i] != "absent") {
        expect_identical(pins$md5[i], unname(tools::md5sum(file.path(root, pins$source[i]))), info = pins$source[i])
      }
    }
  }
})

test_that("the README has one row per summary, and its status counts are the summaries'", {
  skip_if_not(has_tree, "no source-tree research/ and data/ (installed package)")
  files <- list.files(file.path(root, "data", "tune"), pattern = "_summary\\.csv$")
  status <- vapply(files, function(f) utils::read.csv(file.path(root, "data", "tune", f))$status, character(1))
  readme <- readLines(file.path(root, "research", "tuning", "README.md"), encoding = "UTF-8")
  rows <- grep("^\\| [A-Z]+_(rear|spawn) \\|", readme, value = TRUE)
  expect_setequal(sub("^\\| ([A-Z]+_[a-z]+) \\|.*$", "\\1", rows), sub("_summary\\.csv$", "", files))
  for (s in unique(status)) {
    expect_true(any(grepl(paste0(sum(status == s), " ", s, "[,.]"), readme)), info = s)
  }
})

# the outcomes article (#291) links each research page by hand, a short list a new page would leave stale unseen: hold
# it to the pages in research/tuning/
test_that("the outcomes article links every research page and no other", {
  skip_if_not(has_tree, "no source-tree research/ and data/ (installed package)")
  rmd <- file.path(root, "vignettes", "tuning-outcomes.Rmd")
  skip_if_not(file.exists(rmd), "no vignettes/ (installed package)")
  txt <- paste(readLines(rmd, encoding = "UTF-8"), collapse = "\n")
  linked <- unique(regmatches(txt, gregexpr("(?<=research/tuning/)[a-z_]+\\.md", txt, perl = TRUE))[[1]])
  pages <- setdiff(list.files(file.path(root, "research", "tuning"), pattern = "\\.md$"), "README.md")
  expect_gt(length(pages), 0)
  expect_setequal(linked, pages)
})

# the outcomes article words a check by its values (which half of fdis_inside pointed away, #455): the helper carries,
# per tuned key, every check that is not reported, with its value, limit and direction as the register evaluates them,
# and NULL for a key with no tune table
test_that("the outcomes carry each tuned key's checks with their values, and NULL for an untuned key", {
  dir <- fixture_root()
  w(data.frame(species_code = "RB", stage = "rear", status = "not_modelled"),
    file.path(dir, "data", "tune", "RB_rear_summary.csv"))
  o <- .knw_report_outcomes(dir)
  expect_identical(o$key, c("CH_rear", "RB_rear"))
  expect_true(is.list(o$checks))
  expect_null(o$checks[[2]])
  ch <- o$checks[[1]]
  e <- .knw_checks_eval("CH_rear", dir, reg = .knw_checks_read(file.path(dir, "inst", "method", "checks.csv")),
                        settings = .knw_settings_read(file.path(dir, "inst", "method", "settings.csv")))
  keep <- !e$reported
  expect_gt(sum(keep), 0)
  expect_identical(names(ch), c("check", "value", "limit", "direction"))
  expect_identical(ch$check, e$check[keep])
  expect_identical(unclass(ch$value), unclass(e$value[keep]))
  expect_identical(unclass(ch$limit), unclass(e$limit[keep]))
  expect_identical(ch$direction, e$direction[keep])
  # the names in checks_away and checks_not_run are the ones the values say point away or went unrun
  expect_identical(o$checks_away[1], paste(ch$check[ch$direction %in% FALSE], collapse = "; "))
  expect_identical(o$checks_not_run[1], paste(ch$check[is.na(ch$direction)], collapse = "; "))
})
