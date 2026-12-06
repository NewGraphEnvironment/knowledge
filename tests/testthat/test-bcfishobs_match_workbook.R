# units as data/fiss_site_species.csv holds them: one row per site x species x method
unit_row <- function(site, species_code = "BT", method = "electrofishing", n = 2, date = "2015-08-01",
                     e = 600000, nth = 6200000, report = "100", step1 = TRUE, placeable = TRUE, species = NA,
                     in_fdis = FALSE) {
  data.frame(site_key = site, report_id = report, wsg = "PINE", step1 = step1, date = as.Date(date),
             utm_zone = 10, utm_easting = e, utm_northing = nth, placeable = placeable,
             species_code = species_code, species = species, method = method, n_caught = n, in_fdis = in_fdis,
             stringsAsFactors = FALSE)
}
obs_row <- function(key, species_code = "BT", date = "2015-08-01", e = 600000, nth = 6200000, report = "100",
                    coll = 1) {
  data.frame(observation_key = key, fish_observation_point_id = 1, species_code = species_code,
             observation_date = as.Date(date), source = paste("FDIS Database: fshclctn_id", coll), utm_zone = 10,
             utm_easting = e, utm_northing = nth, report_id = report, stringsAsFactors = FALSE)
}
codes <- c("BT", "DV", "RB", "CH")

test_that("each unit takes the class of the records it matches", {
  units <- rbind(unit_row("100:1"), unit_row("100:2", e = 601000), unit_row("100:3", e = 602000))
  obs <- rbind(obs_row("a", coll = 1),                  # in the export
               obs_row("b", e = 601050, coll = 2),      # 50 m off, a collection the export lacks
               obs_row("c", e = 602000, date = "2015-08-03", coll = 1))   # two days off: no match
  out <- knowledge:::.knw_workbook_class(units, obs, export_collections = 1L, codes = codes)
  cl <- setNames(out$classes$class, out$classes$site_key)
  expect_equal(cl[["100:1"]], "in_export")
  expect_equal(cl[["100:2"]], "bcfishobs_only")
  expect_equal(cl[["100:3"]], "not_in_bcfishobs")
  expect_equal(out$classes$distance_m[out$classes$site_key == "100:2"], 50)
  expect_true(is.na(out$classes$observation_key[out$classes$site_key == "100:3"]))
  expect_equal(out$summary$units, c(1, 1, 1, 0))
  # the tolerances are the arguments
  wide <- knowledge:::.knw_workbook_class(units, obs, 1L, codes, distance_m = 100, days = 2)
  expect_equal(wide$classes$class[wide$classes$site_key == "100:3"], "in_export")
  tight <- knowledge:::.knw_workbook_class(units, obs, 1L, codes, distance_m = 40)
  expect_equal(tight$classes$class[tight$classes$site_key == "100:2"], "not_in_bcfishobs")
})

test_that("a record of another report, zone or species does not match", {
  units <- unit_row("100:1")
  for (o in list(obs_row("a", report = "200"), obs_row("a", species_code = "DV"))) {
    out <- knowledge:::.knw_workbook_class(units, o, 1L, codes)
    expect_equal(out$classes$class, "not_in_bcfishobs")
  }
  o <- obs_row("a")
  o$utm_zone <- 11
  expect_equal(knowledge:::.knw_workbook_class(units, o, 1L, codes)$classes$class, "not_in_bcfishobs")
})

test_that("an unmatchable unit carries its reason and no record", {
  units <- rbind(unit_row("100:1", step1 = FALSE, date = NA, placeable = FALSE),
                 unit_row("100:2", date = NA),
                 unit_row("100:3", placeable = FALSE),
                 unit_row("100:4", species_code = NA, species = "WSC"),
                 unit_row("100:5", species_code = NA, species = "ACT"))
  obs <- obs_row("a", species_code = "ACT")
  out <- knowledge:::.knw_workbook_class(units, obs, 1L, c(codes, "ACT"))
  cl <- out$classes
  expect_equal(cl$reason[1:4], c("no Step 1 site", "no date", "no placeable UTM", "species not in bcfishobs"))
  expect_equal(cl$class[1:4], rep("unmatchable", 4))
  # a label bcfishobs uses as a code matches as one
  expect_equal(cl$class[cl$site_key == "100:5"], "in_export")
  expect_equal(cl$species_code[cl$site_key == "100:5"], "ACT")
})

test_that("a unit's methods are one unit, its catch summed; a record matching two units is kept with each", {
  units <- rbind(unit_row("100:1", method = "electrofishing", n = 2), unit_row("100:1", method = "angling", n = 3),
                 unit_row("100:2", e = 600030))
  obs <- obs_row("a", e = 600010)
  out <- knowledge:::.knw_workbook_class(units, obs, 1L, codes)
  cl <- out$classes
  expect_equal(nrow(cl), 2)
  expect_equal(cl$methods[cl$site_key == "100:1"], "angling; electrofishing")
  expect_equal(cl$n_caught[cl$site_key == "100:1"], 5)
  expect_equal(cl$record_units, c(2L, 2L))
  expect_equal(sum(out$summary$n_caught), sum(units$n_caught))
})

test_that("a unit matching several records has a row for each, and any record in the export makes it in_export", {
  units <- unit_row("100:1")
  obs <- rbind(obs_row("a", coll = 2), obs_row("b", coll = 1), obs_row("c", species_code = "RB"))
  out <- knowledge:::.knw_workbook_class(units, obs, 1L, codes)
  expect_equal(out$classes$observation_key, c("a", "b"))
  expect_equal(unique(out$classes$class), "in_export")
  expect_equal(out$classes$record_in_export, c(FALSE, TRUE))
  expect_equal(out$summary$units, c(1, 0, 0, 0))
})

test_that("blank cells read as missing, as a table read with utils::read.csv() carries them", {
  units <- rbind(unit_row("100:1", species_code = "", species = "WSC"),
                 unit_row("100:1", species_code = "", species = "PMC"),
                 unit_row("100:2", method = ""), unit_row("100:2", method = "angling"))
  out <- knowledge:::.knw_workbook_class(units, obs_row("a")[0, ], 1L, codes)
  cl <- out$classes
  expect_equal(nrow(cl), 3)
  expect_setequal(cl$species_code[cl$site_key == "100:1"], c("WSC", "PMC"))
  expect_equal(cl$methods[cl$site_key == "100:2"], "angling")
})

test_that("no records at all leaves every matchable unit new", {
  out <- knowledge:::.knw_workbook_class(unit_row("100:1"), obs_row("a")[0, ], 1L, codes)
  expect_equal(out$classes$class, "not_in_bcfishobs")
})
