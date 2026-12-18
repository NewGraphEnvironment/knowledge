codes <- data.frame(code = c("RB", "BT", "NFC", "ZZZ"), catch_class = c("fish", "fish", "zero_catch", "zero_catch"))

s2_row <- function(site_key, species = NA, total_number = NA, ef_seconds = NA, soak_time = NA, comments = NA,
                   sampling_method = "EF", haul_pass = "1", ef_length_m = NA, length_m = NA) {
  data.frame(site_key = site_key, sampling_method = sampling_method, haul_pass = haul_pass, species = species,
             total_number = total_number, ef_seconds = ef_seconds, ef_length_m = ef_length_m, length_m = length_m,
             width_m = NA, soak_time = soak_time, comments = comments)
}

test_that("knw_fiss_nfc() separates submitted, derived, conflicting and unknown no-fish sites", {
  s2 <- rbind(
    s2_row("a", "Rainbow Trout", "4", "300"),
    s2_row("b", "No Fish Caught", NA, "450", comments = "fished 120 m"),
    s2_row("c", "Rainbow Trout", "0", "600"),
    s2_row("d", "NFC", NA, NA, "24", sampling_method = "MT"),
    s2_row("d", "RB", "3", NA, "24", sampling_method = "MT"),
    s2_row("e", NA, NA, "500"),
    s2_row("f", "RB", NA, "200"),
    s2_row("g", NA, "0", NA)
  )
  out <- knw_fiss_nfc(s2, codes)
  expect_identical(out$site_key, letters[1:7])
  expect_identical(out$nfc, c(FALSE, TRUE, TRUE, FALSE, FALSE, FALSE, FALSE))
  expect_identical(out$nfc_source, c(NA, "submitted", "derived", NA, NA, NA, NA))
  expect_identical(out$nfc_conflict, c(FALSE, FALSE, FALSE, TRUE, FALSE, FALSE, FALSE))
  # a named species with no count was caught; a blank count is never a zero
  expect_identical(out$any_caught, c(TRUE, FALSE, FALSE, TRUE, FALSE, TRUE, FALSE))
  expect_identical(out$fish_counted, c(TRUE, FALSE, TRUE, TRUE, FALSE, FALSE, TRUE))
  # an explicit zero lists the species without catching it
  expect_identical(out$species_list[3], "Rainbow Trout")
  expect_identical(out$species_caught[3], "")
  expect_identical(out$species_list[4], "RB")
  expect_identical(out$methods_used[4], "MT")
  expect_identical(out$max_soak_time, c(NA, NA, NA, 24, NA, NA, NA))
  # electrofishing seconds; a site that records none (d trapped, g no seconds) reads NA, never 0 (#381)
  expect_identical(out$total_ef_secs, c(300, 450, 600, NA, 500, 200, NA))
  expect_identical(out$total_boat_ef_secs, rep(NA_real_, 7))
  expect_identical(out$comments_fish[2], "fished 120 m")
  # g: a zero count with no effort recorded is not a no-fish site
  expect_identical(out$effort_recorded[7], FALSE)
})

test_that("knw_fiss_nfc() reads zero-catch codes from the code table, case and space folded", {
  s2 <- rbind(s2_row("a", " zzz ", NA, "100"), s2_row("b", "nfc", NA, "100"))
  out <- knw_fiss_nfc(s2, codes)
  expect_identical(out$nfc_source, c("submitted", "submitted"))
  expect_identical(out$species_list, c("", ""))
  expect_error(knw_fiss_nfc(s2, data.frame(code = "RB", catch_class = "fish")), "no zero_catch")
})

test_that("knw_fiss_nfc() rolls up the fixture workbooks' Step 2 as 0220 would", {
  f <- system.file("testdata", "fiss", "pre2012_step_banner.xls", package = "knowledge")
  s2 <- knw_fiss_parse_step(f, "11293", "step2_fish_coll")$data
  out <- knw_fiss_nfc(s2, codes)
  expect_identical(out$site_key, c("11293:1", "11293:2", "11293:3"))
  expect_identical(out$nfc_source, c("submitted", NA, NA))
  expect_identical(out$nfc_conflict, c(FALSE, TRUE, FALSE))
  expect_identical(out$total_fish, c(0, 3, 0))
})

test_that("knw_fiss_nfc() counts a pass's seconds once, not once per species row (#381)", {
  # site 17042:72's shape: six species rows of one pass, each repeating its 327 s
  sp <- c("CC", "CSU", "GR", "LNC", "LSU", "RSC")
  one <- do.call(rbind, lapply(sp, function(x) s2_row("72", x, "3", "327", ef_length_m = "100")))
  out <- knw_fiss_nfc(one, codes)
  expect_identical(out$total_ef_secs, 327)
  expect_identical(out$total_ef_len_m, 100)
  # passes sum; the length is the longest pass's, falling back from ef_length_m to length_m
  two <- rbind(one, s2_row("72", "CC", "1", "200", haul_pass = "2", length_m = "120"))
  out <- knw_fiss_nfc(two, codes)
  expect_identical(out$total_ef_secs, 527)
  expect_identical(out$total_ef_len_m, 120)
  # a pass recording two seconds leaves the site with none
  clash <- rbind(s2_row("x", "RB", "1", "300"), s2_row("x", "BT", "1", "200"))
  expect_true(is.na(knw_fiss_nfc(clash, codes)$total_ef_secs))
})

test_that("knw_fiss_nfc() reads boat electrofishing on its own and drops other methods' seconds (#381)", {
  s2 <- rbind(
    s2_row("boat", "RB", "2", "1200", sampling_method = "Boat Electrofishing", ef_length_m = "800"),
    s2_row("boat", "BT", "1", "1200", sampling_method = "Boat Electrofishing", ef_length_m = "800"),
    s2_row("mt", "RB", "2", "86400", sampling_method = "MT"),
    s2_row("ef", "RB", "2", "300", sampling_method = "electrofishing")
  )
  out <- knw_fiss_nfc(s2, codes)
  expect_identical(out$site_key, c("boat", "ef", "mt"))
  expect_identical(out$total_boat_ef_secs, c(1200, NA, NA))
  expect_identical(out$total_boat_ef_len_m, c(800, NA, NA))
  expect_identical(out$total_ef_secs, c(NA, 300, NA))
  # the minnow trap's seconds are no electrofishing effort, but still effort recorded
  expect_identical(out$effort_recorded, c(TRUE, TRUE, TRUE))
})

test_that("knw_fiss_nfc() leaves estimates out of total_fish and nothing else (#391)", {
  s2 <- rbind(
    s2_row("est", "LNC", "120.5", "300"), s2_row("est", "CC", "8", "300"),
    s2_row("cnt", "RB", "4", "300"), s2_row("cnt", "BT", "2", "300"),
    s2_row("mix", "RB", "4", "300"), s2_row("mix", "BT", NA, "300")
  )
  out <- knw_fiss_nfc(s2, codes)
  expect_identical(out$site_key, c("cnt", "est", "mix"))
  # every total at a site with a fractional one is an estimate: the site counts none
  expect_identical(out$total_fish, c(6, NA, 4))
  expect_identical(out$any_caught, c(TRUE, TRUE, TRUE))
  expect_identical(out$fish_counted, c(TRUE, TRUE, TRUE))
  expect_identical(out$nfc, c(FALSE, FALSE, FALSE))
  expect_identical(.knw_fiss_estimated(s2$site_key, s2$total_number), c(TRUE, TRUE, FALSE, FALSE, FALSE, FALSE))
})

# a line of data/fiss_seen_rows.csv for a form row, as .knw_fiss_seen() keys it (#403)
seen_line <- function(s2, n_seen_in_total = "0", n_seen_beyond = NA, seen_species = NA) {
  cbind(s2[, c("report_id", "site_key", "species", "sampling_method", "method_number", "haul_pass", "total_number",
               "comments")],
        n_rows = "1", n_seen_in_total = n_seen_in_total, n_seen_beyond = n_seen_beyond, seen_species = seen_species)
}
keyed <- function(d) cbind(report_id = sub(":.*", "", d$site_key), method_number = "1", d)

test_that("knw_fiss_nfc() reads 51767:8's 7 rainbow trout, seen and not captured, as no fish caught (#403)", {
  s2 <- keyed(s2_row("51767:8", "Rainbow Trout", "7", "631",
                     comments = "Observed 7 rainbow trout, approximately 90-160mm FL. Not captured or measured."))
  out <- knw_fiss_nfc(s2, codes, seen_line(s2, "7"))
  expect_identical(out$any_caught, FALSE)
  expect_identical(out$total_fish, 0)
  expect_identical(out$species_caught, "")
  expect_identical(out$species_list, "Rainbow Trout")
  expect_identical(out$fish_seen, TRUE)
  expect_identical(out$nfc, TRUE)
  expect_identical(out$nfc_source, "seen")
  # without the reading the 7 are caught, as before #403
  out0 <- knw_fiss_nfc(s2, codes, seen_line(s2, "0"))
  expect_identical(c(out0$any_caught, out0$total_fish, out0$nfc), c(TRUE, 7, FALSE))
  expect_identical(out0$fish_seen, FALSE)
})

test_that("knw_fiss_nfc() takes the seen fish of a partly seen total out of total_fish only (#403)", {
  s2 <- keyed(rbind(s2_row("58778:3", "Arctic Grayling", "2", "300", comments = "1 fish observed, 1 caught."),
                    s2_row("58778:3", "Bull Trout", "3", "300")))
  out <- knw_fiss_nfc(s2, codes, seen_line(s2[1, ], "1"))
  expect_identical(out$total_fish, 4)
  expect_identical(out$any_caught, TRUE)
  expect_identical(out$species_caught, "Arctic Grayling; Bull Trout")
  expect_identical(c(out$fish_seen, out$nfc), c(TRUE, FALSE))
  out0 <- knw_fiss_nfc(s2, codes, seen_line(s2[1, ], "0"))
  expect_identical(out0$total_fish, 5)
})

test_that("knw_fiss_nfc() keeps a no-fish row naming fish seen as submitted no fish, with fish_seen (#403)", {
  s2 <- keyed(s2_row("42618:5", "No Fish Caught", NA, "500", comments = "One dead 15cm Rainbow Trout observed"))
  out <- knw_fiss_nfc(s2, codes, seen_line(s2, "0", "1", "RB"))
  expect_identical(c(out$nfc, out$fish_seen), c(TRUE, TRUE))
  expect_identical(out$nfc_source, "submitted")
  out0 <- knw_fiss_nfc(s2, codes, seen_line(s2, "0"))
  expect_identical(out0$fish_seen, FALSE)
})

test_that("knw_fiss_nfc() reads a row whose method is an observation as seen, not caught (#403)", {
  s2 <- keyed(rbind(s2_row("1:1", "Bull Trout", "2", sampling_method = "visual observation above water"),
                    s2_row("1:2", "Bull Trout", "2", "300"),
                    s2_row("1:2", "RB", "3", sampling_method = "VO"),
                    # a species seen with no total: presence seen, not caught
                    s2_row("1:3", "Bull Trout", NA, sampling_method = "swimming/snorkeling")))
  out <- knw_fiss_nfc(s2, codes, seen_line(s2[1, ])[0, ])
  expect_identical(out$any_caught, c(FALSE, TRUE, FALSE))
  expect_identical(out$total_fish, c(0, 2, 0))
  expect_identical(out$fish_seen, c(TRUE, TRUE, TRUE))
  expect_identical(out$nfc, c(TRUE, FALSE, TRUE))
  expect_identical(out$nfc_source, c("seen", NA, "seen"))
  expect_identical(out$species_caught, c("", "Bull Trout", ""))
})

test_that("knw_fiss_nfc() without a seen list returns today's columns and values, fish_seen NA (#403)", {
  s2 <- rbind(s2_row("a", "Rainbow Trout", "4", "300"), s2_row("b", "No Fish Caught", NA, "450"),
              s2_row("c", "RB", "2", sampling_method = "VO"))
  out <- knw_fiss_nfc(s2, codes)
  expect_identical(out$fish_seen, rep(NA, 3))
  # the observation row is caught, as before #403
  expect_identical(out$any_caught, c(TRUE, FALSE, TRUE))
  expect_identical(out$total_fish, c(4, 0, 2))
  expect_identical(out$nfc_source, c(NA, "submitted", NA))
  expect_identical(setdiff(names(out), "fish_seen"),
                   c("site_key", "methods_used", "n_records", "total_ef_secs", "total_ef_len_m", "total_boat_ef_secs",
                     "total_boat_ef_len_m", "max_soak_time", "total_fish", "fish_counted", "species_list",
                     "any_no_fish", "any_caught", "species_caught", "effort_recorded", "comments_fish",
                     "nfc_conflict", "nfc", "nfc_source"))
})
