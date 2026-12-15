ev_fx <- function() {
  data.frame(site_visit = c("1:1", "1:1", "1:1", "2:1", "3:4"), species_code = c("BT", "BT", "CH", "RB", "CH"),
             size_class = c("fry", "adult", "unmeasured", "unmeasured", "unmeasured"),
             n = c(2, 1, 4, 1, 2), n_caught = c(3, 3, 4, 1, 2), watershed_group_code = "COTR",
             blue_line_key = c(1, 1, 1, 2, 3), downstream_route_measure = c(10, 10, 10, 20, 30),
             month = 8, year = c(2015, 2015, 2015, 2016, 2017),
             method = c("electrofishing", "electrofishing", "electrofishing", "electrofishing", "minnow trapping"),
             stringsAsFactors = FALSE)
}
s2_fx <- function() {
  data.frame(site_key = c("1:1", "1:1", "2:1"), sampling_method = c("EF", "EF", "MT"), haul_pass = c(2, 1, 1),
             ef_seconds = c(250, 300, NA), length_m = c(50, 50, 10), width_m = c(2, 2.5, 1),
             ef_length_m = c(NA, 48, NA), ef_width_m = c(NA, NA, NA), stringsAsFactors = FALSE)
}

test_that("one row per site and species, effort from the step-2 passes", {
  out <- knw_fiss_visits(ev_fx(), s2_fx())
  expect_equal(nrow(out), 4)
  bt <- out[out$site_visit == "1:1" & out$species_code == "BT", ]
  expect_equal(bt$n_caught, 3)
  expect_equal(bt$fishing_time_s, 550)
  # pass 1: ef_length 48 over length 50, width 2.5 (120 m2); pass 2: length 50, width 2 (100 m2). The area sums over
  # the passes and the length is the longest pass's (#386)
  expect_equal(bt$fished_length_m, 50)
  expect_equal(bt$area_m2, 220)
  expect_true(bt$scores)
  expect_equal(unique(out$data_set), "FISS_WORKBOOK")
})

test_that("a site with no electrofishing effort, or another method, does not score", {
  out <- knw_fiss_visits(ev_fx(), s2_fx())
  expect_false(out$scores[out$site_visit == "2:1"])
  expect_true(is.na(out$fishing_time_s[out$site_visit == "2:1"]))
  expect_false(out$scores[out$site_visit == "3:4"])
  out2 <- knw_fiss_visits(ev_fx(), NULL)
  expect_true(all(!out2$scores))
})

test_that("two counts for one site, species and method are refused; two methods are two rows", {
  ev <- ev_fx()
  ev$n_caught[2] <- 5
  expect_error(knw_fiss_visits(ev, NULL), "two counts")
  ev <- ev_fx()
  ev$method[2] <- "dip netting"
  ev$n_caught[2] <- 1
  out <- knw_fiss_visits(ev, s2_fx())
  bt <- out[out$site_visit == "1:1" & out$species_code == "BT", ]
  expect_equal(nrow(bt), 2)
  expect_equal(bt$scores, c(FALSE, TRUE))
  expect_true(is.na(bt$fishing_time_s[bt$method == "dip netting"]))
})

# one site's evidence row, for the effort tests below
ev1 <- function(site = "9:1", method = "electrofishing") {
  data.frame(site_visit = site, species_code = "BT", n_caught = 1, watershed_group_code = "COTR",
             blue_line_key = 1, downstream_route_measure = 10, month = 8, year = 2015, method = method,
             stringsAsFactors = FALSE)
}
s2_row <- function(site = "9:1", method = "EF", pass = 1, secs = 300, mn = "1", species = "BT") {
  data.frame(site_key = site, sampling_method = method, method_number = mn, haul_pass = pass, ef_seconds = secs,
             length_m = 50, width_m = 2, ef_length_m = NA, ef_width_m = NA, species = species,
             stringsAsFactors = FALSE)
}

test_that("the spelled-out electrofishing label reads effort as EF does (#346)", {
  for (m in c("electrofishing", "Electrofishing", "EF")) {
    out <- knw_fiss_visits(ev1(), s2_row(method = m, secs = 1936))
    expect_equal(out$fishing_time_s, 1936)
    expect_true(out$scores)
  }
})

test_that("species rows repeating one pass's seconds count it once; passes sum (#346)", {
  one <- rbind(s2_row(species = "CC"), s2_row(species = "GR"), s2_row(species = "LNC"))
  expect_equal(knw_fiss_visits(ev1(), one)$fishing_time_s, 300)
  two <- rbind(one, s2_row(pass = 2, secs = 200, species = "CC"), s2_row(pass = 2, secs = 200, species = "GR"))
  expect_equal(knw_fiss_visits(ev1(), two)$fishing_time_s, 500)
  # two method numbers at one site are two efforts of the same method
  mn2 <- rbind(one, s2_row(mn = "2", secs = 100))
  expect_equal(knw_fiss_visits(ev1(), mn2)$fishing_time_s, 400)
})

test_that("rows with no pass number are one pass; a pass recording two seconds reads none (#346)", {
  nop <- rbind(s2_row(pass = NA, species = "CC"), s2_row(pass = NA, species = "GR"))
  expect_equal(knw_fiss_visits(ev1(), nop)$fishing_time_s, 300)
  clash <- rbind(s2_row(pass = NA, secs = 883), s2_row(pass = NA, secs = 728, species = "CC"))
  out <- knw_fiss_visits(ev1(), clash)
  expect_true(is.na(out$fishing_time_s))
  # an ambiguous pass withholds the area and length too, so the site does not score (#386)
  expect_true(is.na(out$area_m2))
  expect_true(is.na(out$fished_length_m))
  expect_false(out$scores)
  # a clash on one pass withholds the site's seconds, not only that pass's
  clash2 <- rbind(s2_row(pass = 1, secs = 300), s2_row(pass = 2, secs = 151), s2_row(pass = 2, secs = 195))
  expect_true(is.na(knw_fiss_visits(ev1(), clash2)$fishing_time_s))
  # a missing seconds beside a recorded one is no clash
  gap <- rbind(s2_row(secs = 300), s2_row(secs = NA, species = "CC"))
  expect_equal(knw_fiss_visits(ev1(), gap)$fishing_time_s, 300)
})

test_that("boat electrofishing stays presence-only and never lends its effort (#346)", {
  boat <- s2_row(method = "boat electrofishing", secs = 1200)
  out <- knw_fiss_visits(ev1(method = "boat electrofishing"), boat)
  expect_false(out$scores)
  expect_true(is.na(out$fishing_time_s))
  expect_true(is.na(out$area_m2))
  # at a site fished both ways, the boat seconds never sum into the backpack rows
  both <- rbind(boat, s2_row(secs = 300))
  ev <- rbind(ev1(), ev1(method = "boat electrofishing"))
  out <- knw_fiss_visits(ev, both)
  expect_equal(out$fishing_time_s[out$method == "electrofishing"], 300)
  expect_true(is.na(out$fishing_time_s[out$method == "boat electrofishing"]))
})

test_that("a report bound from two groups' forms reads as it does from one (#346)", {
  one <- rbind(s2_row(species = "CC"), s2_row(pass = 2, secs = 200, species = "CC"))
  expect_equal(knw_fiss_visits(ev1(), rbind(one, one))$fishing_time_s, 500)
})

test_that("a form with no electrofishing rows leaves every site presence-only", {
  out <- knw_fiss_visits(ev1(), s2_row(method = "MT"))
  expect_false(out$scores)
  expect_true(is.na(out$fishing_time_s))
})

test_that("area sums over the passes, the length is the longest pass's, each pass once (#386)", {
  p <- function(pass, len, wid, species = "BT", secs = 300) {
    r <- s2_row(pass = pass, secs = secs, species = species)
    r$length_m <- len
    r$width_m <- wid
    r
  }
  # three passes over one reach, each on two species rows: 3 x 100 m2, not one pass's 100
  three <- rbind(p(1, 50, 2), p(1, 50, 2, "CC"), p(2, 50, 2), p(2, 50, 2, "CC"), p(3, 50, 2))
  out <- knw_fiss_visits(ev1(), three)
  expect_equal(out$area_m2, 300)
  expect_equal(out$fished_length_m, 50)
  expect_equal(out$fishing_time_s, 900)
  # passes of different lengths: the longest pass's length, each pass's own area
  out <- knw_fiss_visits(ev1(), rbind(p(1, 50, 2), p(2, 80, 2)))
  expect_equal(out$fished_length_m, 80)
  expect_equal(out$area_m2, 260)
  # a pass that records no area adds none; the others still sum
  out <- knw_fiss_visits(ev1(), rbind(p(1, 50, 2), p(2, NA, NA), p(3, 40, 2)))
  expect_equal(out$area_m2, 180)
  expect_equal(out$fishing_time_s, 900)
  # a pass whose rows record two lengths is ambiguous: its site reads no seconds, length or area
  out <- knw_fiss_visits(ev1(), rbind(p(1, 50, 2), p(2, 60, 2), p(2, 70, 2, "CC")))
  expect_true(is.na(out$fishing_time_s))
  expect_true(is.na(out$fished_length_m))
  expect_true(is.na(out$area_m2))
  # nor a site with no length or width anywhere reads 0
  out <- knw_fiss_visits(ev1(), p(1, NA, NA))
  expect_true(is.na(out$area_m2))
  expect_true(is.na(out$fished_length_m))
})
