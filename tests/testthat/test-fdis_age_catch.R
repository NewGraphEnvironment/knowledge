fx_age <- function() {
  passes <- data.frame(
    KEY = c("1_1_1_1_1", "1_1_1_1_2", "1_1_2_1_1", "9_9_9_1_1"),
    site_visit = c("1_1_1", "1_1_1", "1_1_2", "9_9_9"),
    method_number = 1L, haul_or_pass = c(1L, 2L, 1L, 1L), date = as.Date("2005-08-01"),
    fishing_time_s = 300, fished_length_m = 50, fished_width_m = 4, area_m2 = 200,
    flag_effort_sentinel = FALSE,
    stringsAsFactors = FALSE
  )
  counts <- data.frame(
    KEY = c(
      "1_1_1_1_1", "1_1_1_1_1",               # two ages of BT on pass 1
      "1_1_1_1_1", "1_1_1_1_1",               # two length bins of one CH age on pass 1
      "1_1_1_1_2", "1_1_1_1_2",               # CO 1+: a sentinel beside a real count
      "1_1_1_1_2",                            # CO 2+: a sentinel alone
      "1_1_1_1_2",                            # RB with no age recorded
      "1_1_1_1_2", "1_1_1_1_2",               # RB 1+ recorded with 0 caught; a not-fish code
      "1_1_2_1_1",                            # NFC
      "1_1_1_1_9",                            # a KEY with no pass row, on a kept visit
      "9_9_9_1_1"                             # a visit outside keep
    ),
    species_code = c("BT", "BT", "CH", "CH", "CO", "CO", "CO", "RB", "RB", "TP", "NFC", "BT", "BT"),
    age_code = c("0+", "1+", "0+", "0+", "1+", "1+", "2+", NA, "1+", NA, NA, "1+", "0+"),
    n = c(3, 2, 4, 6, NA, 5, NA, 7, 0, 9, 0, 4, 8),
    flag_count_sentinel = c(FALSE, FALSE, FALSE, FALSE, TRUE, FALSE, TRUE, FALSE, FALSE, FALSE, FALSE, FALSE,
                            FALSE),
    min_length_mm = c(30, 60, 35, 50, NA, 70, NA, NA, NA, NA, NA, 55, 40),
    max_length_mm = c(45, 90, 49, 65, NA, 95, NA, NA, NA, NA, NA, 80, 50),
    stringsAsFactors = FALSE
  )
  counts$site_visit <- sub("^([^_]+_[^_]+_[^_]+)_.*$", "\\1", counts$KEY)
  codes <- data.frame(code = c("BT", "CH", "CO", "RB", "NFC", "TP"),
                      catch_class = c("fish", "fish", "fish", "fish", "zero_catch", "not_fish"),
                      stringsAsFactors = FALSE)
  ages <- data.frame(age_code = c(NA, "0+", "1+", "2+"), stringsAsFactors = FALSE)
  list(passes = passes, counts = counts, codes = codes, ages = ages, keep = c("1_1_1", "1_1_2"))
}

age_run <- function(x = fx_age()) knw_fdis_age_catch(x$counts, x$passes, x$keep, x$codes, x$ages)

test_that("two ages on one pass and species keep two rows and sum to the pass count", {
  x <- fx_age()
  r <- age_run(x)
  bt <- r$pass_age[r$pass_age$KEY == "1_1_1_1_1" & r$pass_age$species_code == "BT", ]
  expect_identical(bt$age_code, c("0+", "1+"))
  expect_identical(bt$n_counted, c(3, 2))
  pc <- knw_fdis_passes(x$passes, x$counts, data.frame(KEY = character(), species_code = character(),
                                                       is_nfc = logical()), x$keep, x$codes)$pass_catch
  expect_identical(sum(bt$n_counted), pc$n_counted[pc$KEY == "1_1_1_1_1" & pc$species_code == "BT"])
})

test_that("length bins of one age sum to one row with the envelope of their bounds", {
  r <- age_run()
  ch <- r$pass_age[r$pass_age$species_code == "CH", ]
  expect_identical(nrow(ch), 1L)
  expect_identical(ch$n_counted, 10)
  expect_identical(c(ch$min_length_mm, ch$max_length_mm), c(35, 65))
  chv <- r$visit_age[r$visit_age$species_code == "CH", ]
  expect_identical(c(chv$n_counted, chv$min_length_mm, chv$max_length_mm), c(10, 35, 65))
})

test_that("a sentinel is NA with its flag only where every row of the age is one", {
  r <- age_run()
  co <- r$pass_age[r$pass_age$species_code == "CO", ]
  expect_identical(co$age_code, c("1+", "2+"))
  expect_identical(co$n_counted, c(5, NA))
  expect_identical(co$flag_count_sentinel, c(TRUE, TRUE))
  expect_identical(c(co$min_length_mm[2], co$max_length_mm[2]), c(NA_real_, NA_real_))
})

test_that("an age summing to 0 is dropped and no age is a row of its own", {
  r <- age_run()
  rb <- r$pass_age[r$pass_age$species_code == "RB", ]
  expect_identical(nrow(rb), 1L)
  expect_true(is.na(rb$age_code))
  expect_identical(rb$n_counted, 7)
  expect_false(rb$flag_count_sentinel)
})

test_that("zero-catch and not-fish codes are left out", {
  r <- age_run()
  expect_false(any(c("NFC", "TP") %in% c(r$pass_age$species_code, r$visit_age$species_code)))
  expect_false("1_1_2" %in% r$visit_age$site_visit)
})

test_that("a count on a KEY with no pass row is in the visit table, not the pass table", {
  r <- age_run()
  expect_false("1_1_1_1_9" %in% r$pass_age$KEY)
  bt <- r$visit_age[r$visit_age$site_visit == "1_1_1" & r$visit_age$species_code == "BT", ]
  expect_identical(bt$age_code, c("0+", "1+"))
  expect_identical(bt$n_counted, c(3, 6))
  expect_identical(c(bt$min_length_mm[2], bt$max_length_mm[2]), c(55, 90))
})

test_that("a visit outside keep is in neither table", {
  r <- age_run()
  expect_false("9_9_9" %in% c(r$pass_age$site_visit, r$visit_age$site_visit))
})

test_that("the tables have their columns, and the pass rows sum to the visit rows on the passes", {
  r <- age_run()
  expect_identical(names(r$pass_age), c("KEY", "site_visit", "species_code", "age_code", "n_counted",
                                        "flag_count_sentinel", "min_length_mm", "max_length_mm"))
  expect_identical(names(r$visit_age), c("site_visit", "species_code", "age_code", "n_counted",
                                         "flag_count_sentinel", "min_length_mm", "max_length_mm"))
  expect_identical(sum(r$pass_age$n_counted, na.rm = TRUE), 3 + 2 + 10 + 5 + 7)
  expect_identical(sum(r$visit_age$n_counted, na.rm = TRUE), 3 + 2 + 10 + 5 + 7 + 4)
})

test_that("a code missing from either table is refused", {
  x <- fx_age()
  x$counts$age_code[1] <- "3+"
  expect_error(age_run(x), "age codes not in the age code table: 3\\+")
  x <- fx_age()
  x$ages <- x$ages[!is.na(x$ages$age_code), , drop = FALSE]
  expect_error(age_run(x), "age codes not in the age code table: NA")
  x <- fx_age()
  x$counts$species_code[1] <- "ZZ"
  expect_error(age_run(x), "species codes not in the code table: ZZ")
})

test_that("an empty catch gives empty tables with their columns", {
  x <- fx_age()
  x$counts <- x$counts[0, ]
  r <- age_run(x)
  expect_identical(nrow(r$pass_age), 0L)
  expect_identical(nrow(r$visit_age), 0L)
  expect_identical(ncol(r$visit_age), 7L)
})

test_that("the sum check passes the tables it is given and refuses any whose counts are not the sibling's", {
  x <- fx_age()
  r <- age_run(x)
  pc <- knw_fdis_passes(x$passes, x$counts, data.frame(KEY = character(), species_code = character(),
                                                       is_nfc = logical()), x$keep, x$codes)$pass_catch
  expect_identical(.knw_age_sum_check(r$pass_age, pc, c("KEY", "species_code"), "pass_catch"), 0L)
  doubled <- r$pass_age
  doubled$n_counted <- doubled$n_counted * 2
  expect_error(.knw_age_sum_check(doubled, pc, c("KEY", "species_code"), "pass_catch"),
               "does not sum to pass_catch's n_counted")
  expect_error(.knw_age_sum_check(r$pass_age[0, ], pc, c("KEY", "species_code"), "pass_catch"),
               "does not sum to pass_catch's n_counted")
  extra <- rbind(r$pass_age, r$pass_age[1, ])
  extra$species_code[nrow(extra)] <- "RB"
  extra$KEY[nrow(extra)] <- "1_1_2_1_1"
  expect_error(.knw_age_sum_check(extra, pc, c("KEY", "species_code"), "pass_catch"), "1 with counted or sentinel fish")
  # a sibling row of 0 counted (fish measured) with its age rows dropped reads 0, not a difference
  zero <- rbind(pc, pc[1, ])
  zero$species_code[nrow(zero)] <- "RB"
  zero$KEY[nrow(zero)] <- "1_1_1_1_1"
  zero$n_counted[nrow(zero)] <- 0
  expect_identical(.knw_age_sum_check(r$pass_age, zero, c("KEY", "species_code"), "pass_catch"), 0L)
  # a sentinel-only group's age row dropped: its sibling's NA count would still match, but its flag does not
  so_age <- data.frame(KEY = "k", species_code = "CO", age_code = "2+", n_counted = NA_real_, flag_count_sentinel = TRUE)
  so_sib <- data.frame(KEY = "k", species_code = "CO", n_counted = NA_real_, flag_count_sentinel = TRUE)
  expect_identical(.knw_age_sum_check(so_age, so_sib, c("KEY", "species_code"), "pass_catch"), 0L)
  expect_error(.knw_age_sum_check(so_age[0, ], so_sib, c("KEY", "species_code"), "pass_catch"), "misses its sentinels")
  # a sentinel-only age group the sibling lacks is a difference, not a 0
  na_off <- r$pass_age[is.na(r$pass_age$n_counted), ]
  na_off$KEY <- "1_1_2_1_1"
  expect_error(.knw_age_sum_check(rbind(r$pass_age, na_off), pc, c("KEY", "species_code"), "pass_catch"),
               "1 with counted or sentinel fish")
})

test_that("the age code table's rules are checked", {
  ok <- data.frame(age_code = c(NA, "1+", "1+-2+", ">2", "REGEN", "J"), age_min = c(NA, 1, 1, 2, NA, NA),
                   age_max = c(NA, 1, 2, NA, NA, NA),
                   age_status = c("unknown", "known", "range", "open", "unreadable", "unknown"),
                   life_stage = c(NA, NA, NA, NA, NA, "juvenile"), note = NA, stringsAsFactors = FALSE)
  expect_silent(.knw_age_codes_check(ok))
  expect_error(.knw_age_codes_check(rbind(ok, ok[2, ])), "repeats a code: 1\\+")
  expect_error(.knw_age_codes_check(ok[-1, ]), "one row for no code")
  bad <- ok
  bad$age_status[2] <- "known?"
  expect_error(.knw_age_codes_check(bad), "outside the vocabularies: known\\?")
  bad <- ok
  bad$age_max[3] <- 1
  expect_error(.knw_age_codes_check(bad), "do not fit age_status for: 1\\+-2\\+")
  bad <- ok
  bad$age_min <- as.character(bad$age_min)
  bad$age_min[2] <- "1.5"
  expect_error(.knw_age_codes_check(bad), "not a whole number")
  bad <- ok
  bad$age_code[2] <- "1+ "
  expect_error(.knw_age_codes_check(bad), "leading or trailing space: '1\\+ '")
  expect_error(.knw_age_codes_check(rbind(ok, transform(ok[2, ], age_code = "NA"))), "written NA")
})

test_that("the tracked age code table keeps its rules", {
  f <- testthat::test_path("..", "..", "data", "fdis_age_codes.csv")
  skip_if_not(file.exists(f), "data/ is not in the built package")
  ages <- utils::read.csv(f, colClasses = "character", na.strings = "", strip.white = FALSE)
  expect_silent(.knw_age_codes_check(ages))
})
