fx_hauls <- function() {
  passes <- data.frame(
    KEY = c("1_1_1_1_1", "1_1_1_1_2", "1_1_1_1_3", "1_1_1_1_4", "1_1_2_1_1", "1_1_2_1_2", "1_1_3_1_1", "1_1_3_1_2"),
    site_visit = rep(c("1_1_1", "1_1_2", "1_1_3"), c(4, 2, 2)),
    method_number = 1L, haul_or_pass = c(1:4, 1:2, 1:2), date = as.Date("2013-07-02"),
    fishing_time_s = c(300, 300, 300, 210, 150, 150, 90, 90),
    fished_length_m = c(50, 50, 50, 50, NA, NA, 20, 20),
    fished_width_m = c(2, 2, 2, 2, NA, NA, 3, 3),
    flag_effort_sentinel = FALSE, stringsAsFactors = FALSE
  )
  passes$area_m2 <- passes$fished_length_m * passes$fished_width_m
  # 1_1_1: one haul on three rows, then a pass; 1_1_2: one haul with no length or width; 1_1_3 read and left
  hauls <- data.frame(KEY = passes$KEY[-4], haul = c(rep("1_1_1_1_1", 3), rep("1_1_2_1_1", 2), NA, NA),
                      stringsAsFactors = FALSE)
  counts <- data.frame(
    KEY = passes$KEY, site_visit = passes$site_visit,
    # RB on two rows of the first haul: one count split in two
    species_code = c("CO", "RB", "RB", "CO", "BT", "RB", "CO", "CO"),
    n = c(4, 2, 1, 1, 3, 1, 5, 2), flag_count_sentinel = FALSE, stringsAsFactors = FALSE
  )
  fish <- data.frame(KEY = c("1_1_1_1_2", "1_1_1_1_3"), species_code = "RB", is_nfc = FALSE, stringsAsFactors = FALSE)
  codes <- data.frame(code = c("CO", "RB", "BT", "NFC"), catch_class = c("fish", "fish", "fish", "zero_catch"),
                      stringsAsFactors = FALSE)
  list(passes = passes, hauls = hauls, counts = counts, fish = fish, codes = codes, keep = unique(passes$site_visit))
}
join <- function(x) knw_fdis_hauls(x$passes, x$hauls, x$passes$KEY)

test_that("a haul's time and area count once, on the row the list names", {
  p <- join(fx_hauls())$passes
  expect_identical(p$KEY, c("1_1_1_1_1", "1_1_1_1_4", "1_1_2_1_1", "1_1_3_1_1", "1_1_3_1_2"))
  expect_identical(p$n_rows, c(3L, 1L, 2L, 1L, 1L))
  expect_identical(tapply(p$fishing_time_s, p$site_visit, sum)[["1_1_1"]], 510)
  expect_identical(tapply(p$area_m2, p$site_visit, sum)[["1_1_1"]], 200)
  # missing on every row agrees
  expect_identical(p$fished_length_m[p$site_visit == "1_1_2"], NA_real_)
})

test_that("a visit the list leaves as recorded, and one it does not name, are untouched", {
  x <- fx_hauls()
  p <- join(x)$passes
  expect_identical(p[p$site_visit == "1_1_3", names(x$passes)], x$passes[7:8, ], ignore_attr = "row.names")
  x$hauls <- x$hauls[0, ]
  h <- join(x)
  expect_identical(h$passes[names(x$passes)], x$passes)
  expect_identical(h$keys$pass_KEY, h$keys$KEY)
})

test_that("every row maps to its pass, and a species on two joined rows sums", {
  x <- fx_hauls()
  h <- join(x)
  expect_identical(h$keys$KEY, x$passes$KEY)
  expect_identical(h$keys$pass_KEY[1:4], c(rep("1_1_1_1_1", 3), "1_1_1_1_4"))
  to <- function(d) transform(d, KEY = h$keys$pass_KEY[match(KEY, h$keys$KEY)])
  r <- knw_fdis_passes(h$passes, to(x$counts), to(x$fish), x$keep, x$codes)
  rb <- r$pass_catch[r$pass_catch$KEY == "1_1_1_1_1" & r$pass_catch$species_code == "RB", ]
  expect_identical(rb$n_counted, 3)
  expect_identical(rb$n_measured, 2L)
  expect_identical(sum(r$pass_catch$n_counted), sum(x$counts$n))
  expect_identical(r$passes$n_pass[r$passes$site_visit == "1_1_1"], c(2L, 2L))
})

test_that("n_rows is on the pass table where the input has it, and absent where not", {
  x <- fx_hauls()
  r <- knw_fdis_passes(join(x)$passes, x$counts, x$fish, x$keep, x$codes)
  expect_identical(r$passes$n_rows, c(3L, 1L, 2L, 1L, 1L))
  expect_false("n_rows" %in% names(knw_fdis_passes(x$passes, x$counts, x$fish, x$keep, x$codes)$passes))
})

test_that("rows that disagree are refused, a value missing on some rows among them", {
  for (cc in c("method_number", "fishing_time_s", "fished_length_m", "fished_width_m", "date")) {
    x <- fx_hauls()
    x$passes[[cc]][2] <- x$passes[[cc]][2] + 1L
    expect_error(join(x), paste("disagree on", cc), info = cc)
    x$passes[[cc]][2] <- NA
    expect_error(join(x), paste("disagree on", cc), info = cc)
  }
  x <- fx_hauls()
  x$hauls$haul[6:7] <- "1_1_2_1_1"
  expect_error(join(x), "disagree on site_visit")
})

test_that("a list that does not fit the passes is refused", {
  x <- fx_hauls()
  x$hauls <- rbind(x$hauls, x$hauls[1, ])
  expect_error(join(x), "KEY more than once: 1_1_1_1_1")
  x <- fx_hauls()
  x$hauls$KEY[7] <- "9_9_9_1_1"
  expect_error(join(x), "the passes lack: 9_9_9_1_1")
  x <- fx_hauls()
  x$hauls$haul[5] <- NA
  expect_error(join(x), "a haul of one row: 1_1_2_1_1")
  x <- fx_hauls()
  x$hauls$haul[1:3] <- "1_1_1_1_4"
  expect_error(join(x), "not one of its own: 1_1_1_1_4")
  x <- fx_hauls()
  expect_error(knw_fdis_hauls(x$passes, x$hauls, x$passes$KEY[-3]), "caught no fish: 1_1_1_1_3")
})

test_that("the tracked list is well formed: one reading a group, and a haul only where it reads one_haul", {
  f <- testthat::test_path("../../data/fdis_split_hauls.csv")
  skip_if_not(file.exists(f), "no data/ (an installed package)")
  x <- utils::read.csv(f, colClasses = "character", na.strings = "")
  expect_identical(anyDuplicated(x$KEY), 0L)
  expect_setequal(unique(x$reading), c("one_haul", "passes", "unsure"))
  expect_identical(!is.na(x$haul), x$reading == "one_haul")
  expect_false(anyNA(x$reason))
  expect_true(all(startsWith(x$KEY, paste0(x$site_visit, "_"))))
  hauls <- x[!is.na(x$haul), ]
  expect_true(all(hauls$haul %in% hauls$KEY))
  expect_true(all(table(hauls$haul) > 1))
})
