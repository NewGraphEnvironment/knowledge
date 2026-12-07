# The check register (`inst/method/checks.csv`, #211, #232) holds the tuning's stability checks in the order every
# research page prints them, with what each counts and the way it points. These tests hold its structure (on the
# shipped file, so they run wherever the package is installed), its evaluation on small hand-made tables (also
# everywhere), and its columns against the real tracked tables (only where the source tree's data/ is present).

root <- testthat::test_path("..", "..")
has_data <- file.exists(file.path(root, "data", "tune", "CH_rear_summary.csv"))

reg <- function() .knw_checks_read()
mod <- function(x, col, i, val) {
  x[[col]][i] <- val
  x
}
hit <- function(x, pattern) expect_match(paste(.knw_checks_check(x), collapse = "\n"), pattern)

# a root holding one rearing key's and one spawning key's tables, with only the columns the register reads; `edit`
# changes a cell of one table before it is written
fixture_root <- function(edit = NULL) {
  dir <- withr::local_tempdir(.local_envir = parent.frame())
  for (d in c("data/tune", "data/compare")) dir.create(file.path(dir, d), recursive = TRUE)
  summ <- function(sp, st) {
    data.frame(species_code = sp, stage = st, default_ddev = 30, default_se = 10, default_in_region = FALSE,
               link_tuned_ddev = 5, link_tuned_se = 10, link_tuned_in_region = TRUE, honest_dev_rec = 90,
               honest_dev_default = 100, seeds_rec_in_region = 3, seeds_default_in_region = 1, seeds_n = 4,
               seeds_same_rec = 2, boot_rec_share = 0.1, dev_curve = 80, null_heldout_curve = 95,
               grade_withheld = FALSE, groups_both = 12)
  }
  honest <- data.frame(fold = 1:2, rule = c("a", "b"), dev_rec = c(40, 50), dev_default = c(45, 55))
  smoke <- data.frame(check = c("null_ratio", "clamp", "", ""), value = c(1, 0, NA, NA), limit = c(1.25, 0, NA, NA),
                      pass = c("TRUE", "TRUE", "", ""), table = c("checks", "checks", "rules", "rules"))
  fdis <- data.frame(check = "fdis_visits", rule = rep(c("default", "door"), each = 2),
                     segment = rep(c("rearing", "accessible_not_rearing"), 2), n = c(100, 100, 100, 100),
                     n_detect = c(10, 5, 20, 2), lift_lo = NA, tuned_structure = "door")
  obs <- data.frame(check = "bcfishobs_outside", rule = c("default", "door", "door_minus_default"), segment = "",
                    n = 50, n_detect = NA, lift_lo = c(1.1, 1.4, 0.2), tuned_structure = "door")
  # the comparison writes its catch-rate rows for rearing only
  tabs <- list("data/tune/XX_rear_summary.csv" = summ("XX", "rear"),
               "data/tune/XX_spawn_summary.csv" = summ("XX", "spawn"),
               "data/tune/XX_rear_honest.csv" = honest, "data/tune/XX_spawn_honest.csv" = honest,
               "data/tune/XX_rear_smoke.csv" = smoke, "data/tune/XX_spawn_smoke.csv" = smoke,
               "data/compare/XX_rear_checks.csv" = rbind(fdis, obs), "data/compare/XX_spawn_checks.csv" = obs)
  if (!is.null(edit)) tabs[[edit$file]][[edit$col]][edit$row] <- edit$val
  for (f in names(tabs)) utils::write.csv(tabs[[f]], file.path(dir, f), row.names = FALSE, na = "")
  dir
}
dir_of <- function(e) stats::setNames(e$direction, e$check)

test_that("the register ships with the package and is well formed", {
  expect_true(nzchar(system.file("method", "checks.csv", package = "knowledge")))
  r <- reg()
  expect_identical(names(r), .knw_checks_cols)
  expect_false(anyDuplicated(r$check) > 0)
  expect_identical(.knw_checks_check(r), character())
  # every settings key it names is a key of settings.csv
  keys <- unlist(lapply(r$settings, .knw_split))
  expect_true(all(keys %in% .knw_settings_read()$key))
  expect_true(all(r$direction == "reported" | !is.na(vapply(r$direction, function(x) {
    tryCatch(length(parse(text = x)), error = function(e) NA_integer_)
  }, integer(1)))))
})

test_that("the structure check refuses a duplicate, a bad order, an unlisted column, an unknown key or table", {
  r <- reg()
  hit(rbind(r, r[1, ]), "duplicate check default_region")
  hit(mod(r, "order", 1, "2"), "order must run")
  hit(mod(r, "value", 1, "summary$default_ddev / summary$default_sd"), "reads `summary\\$default_sd`")
  hit(mod(r, "columns", 1, paste0(r$columns[1], ";summary$groups")), "lists `summary\\$groups`")
  hit(mod(r, "settings", 1, "se_wide"), "settings key `se_wide` is no key")
  hit(mod(r, "limit", 1, "se_strict"), "reads settings key `se_strict`, not listed")
  hit(mod(r, "tables", 1, "summary=data/tune/summary.csv"), "tables must be")
  hit(mod(r, "value", 1, "summary$default_ddev /"), "value does not parse")
  hit(mod(r, "points", which(r$direction == "reported")[1], "x"), "a reported check points nowhere")
  hit(mod(r, "points", 1, ""), "says what it points to")
  hit(r[, rev(names(r))], "columns must be")
})

test_that("every check evaluates to one TRUE, FALSE or NA on a fixture, and a stage it does not run is NA", {
  dir <- fixture_root()
  rear <- .knw_checks_eval("XX_rear", dir)
  spawn <- .knw_checks_eval("XX_spawn", dir)
  expect_identical(rear$check, reg()$check)
  for (e in list(rear, spawn)) {
    expect_true(is.logical(e$direction))
    expect_identical(is.na(e$direction[e$reported]), rep(TRUE, sum(e$reported)))
  }
  expect_identical(unname(dir_of(rear)[c("default_region", "link_tuned_region", "nested", "seeds_region",
                                         "curve_gate", "power", "smoke", "fdis_inside", "bcfishobs_lift")]),
                   c(TRUE, FALSE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE))
  expect_equal(rear$value[[which(rear$check == "nested")]], c(score = 90, folds_won = 2))
  expect_equal(rear$value[[which(rear$check == "fdis_inside")]], c(inside = 0.2, outside = 0.02))
  # the comparison writes no catch-rate rows for spawning: not run, never an error and never a verdict
  expect_true(is.na(dir_of(spawn)[["fdis_inside"]]))
  expect_false(spawn$reported[spawn$check == "fdis_inside"])
})

# restore the bug: one changed cell flips the direction that reads it, through the same function
test_that("one changed cell flips the direction that reads it", {
  flip <- function(edit, check) {
    expect_false(identical(dir_of(.knw_checks_eval("XX_rear", fixture_root()))[[check]],
                           dir_of(.knw_checks_eval("XX_rear", fixture_root(edit)))[[check]]), info = check)
  }
  flip(list(file = "data/tune/XX_rear_summary.csv", col = "default_in_region", row = 1, val = TRUE), "default_region")
  flip(list(file = "data/tune/XX_rear_summary.csv", col = "honest_dev_rec", row = 1, val = 120), "nested")
  flip(list(file = "data/tune/XX_rear_summary.csv", col = "grade_withheld", row = 1, val = TRUE), "curve_gate")
  flip(list(file = "data/tune/XX_rear_summary.csv", col = "groups_both", row = 1, val = 8), "power")
  flip(list(file = "data/tune/XX_rear_smoke.csv", col = "pass", row = 2, val = "FALSE"), "smoke")
  flip(list(file = "data/compare/XX_rear_checks.csv", col = "n_detect", row = 3, val = 5), "fdis_inside")
  flip(list(file = "data/compare/XX_rear_checks.csv", col = "lift_lo", row = 7, val = -0.1), "bcfishobs_lift")
})

test_that("a column or table the key lacks is an error, never NA", {
  dir <- fixture_root()
  s <- utils::read.csv(file.path(dir, "data/tune/XX_rear_summary.csv"))
  utils::write.csv(s[, names(s) != "default_se"], file.path(dir, "data/tune/XX_rear_summary.csv"), row.names = FALSE)
  expect_error(.knw_checks_eval("XX_rear", dir), "has no column default_se")
  expect_error(.knw_checks_eval("YY_rear", dir), "no table")
  # a misspelt column read through `$` where the structure check cannot see it (a local copy) stops at evaluation
  # rather than reading NULL
  r <- mod(reg(), "direction", 1, "!summary$default_in_region && is.null(local({s <- summary; s$default_in_regio}))")
  expect_identical(.knw_checks_check(r), character())
  expect_error(.knw_checks_eval("XX_rear", fixture_root(), reg = r), "no element `default_in_regio`")
  # a direction that is not one logical stops
  r <- mod(reg(), "direction", 1, "summary$default_ddev * !summary$default_in_region")
  expect_error(.knw_checks_eval("XX_rear", fixture_root(), reg = r), "one TRUE, FALSE or NA")
})

test_that("every table and column the register names exists for the seven keys with tune tables", {
  skip_if_not(has_data, "no source-tree data/ (installed package)")
  keys <- sub("_tune\\.csv$", "", list.files(file.path(root, "data", "tune"), pattern = "_tune\\.csv$"))
  expect_length(keys, 7L)
  for (k in keys) {
    e <- .knw_checks_eval(k, root)
    expect_identical(e$check, reg()$check, info = k)
    # the comparison writes its catch-rate rows for rearing only, so only spawning leaves that check unrun
    ran <- !e$reported & !is.na(e$direction)
    expect_true(all(ran[e$check != "fdis_inside" & !e$reported & e$check != "link_tuned_region"]), info = k)
    expect_identical(is.na(e$direction[e$check == "fdis_inside"]), grepl("_spawn$", k), info = k)
  }
})
