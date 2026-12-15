# .knw_fiss_seen(): the fish seen and not caught, read from Step 2 and data/fiss_seen_rows.csv (#403)

seen_of <- function(step2, seen) .knw_fiss_seen(step2, seen, zero_catch = c("NFC", "ZZZ"))

s2_row <- function(site_key = "9:1", species = "RB", sampling_method = "EF", method_number = "1", haul_pass = "1",
                   total_number = "7", comments = "Observed 7 RB, not captured") {
  data.frame(report_id = sub(":.*", "", site_key), site_key = site_key, species = species,
             sampling_method = sampling_method, method_number = method_number, haul_pass = haul_pass,
             total_number = total_number, comments = comments)
}
line <- function(..., n_rows = "1", n_seen_in_total = "0", n_seen_beyond = NA, seen_species = NA) {
  cbind(s2_row(...), n_rows = n_rows, n_seen_in_total = n_seen_in_total, n_seen_beyond = n_seen_beyond,
        seen_species = seen_species, reading = "test")
}

test_that("a listed total all seen is seen; an unlisted row is not", {
  s2 <- rbind(s2_row(), s2_row(species = "BT", total_number = "2", comments = NA))
  r <- seen_of(s2, line(n_seen_in_total = "7"))
  expect_equal(r$n_seen, c(7, 0))
  expect_equal(r$all_seen, c(TRUE, FALSE))
  expect_equal(nrow(r$beyond), 0)
})

test_that("part of a total seen is seen, and the row is not all seen", {
  s2 <- s2_row(species = "GR", total_number = "2", comments = "1 fish observed, 1 caught.")
  r <- seen_of(s2, line(species = "GR", total_number = "2", comments = "1 fish observed, 1 caught.",
                               n_seen_in_total = "1"))
  expect_equal(r$n_seen, 1)
  expect_false(r$all_seen)
})

test_that("a row whose method is an observation is seen by its method, and listing it refuses", {
  s2 <- rbind(s2_row(sampling_method = "VO", total_number = "3", comments = NA),
              s2_row(sampling_method = "visual observation above water", total_number = NA, comments = NA),
              s2_row(sampling_method = "EF", total_number = "4", comments = NA))
  r <- seen_of(s2, line(site_key = "8:1"))
  expect_equal(r$n_seen, c(3, NA, 0))
  expect_equal(r$all_seen, c(TRUE, TRUE, FALSE))
  expect_error(seen_of(s2, line(sampling_method = "VO", total_number = "3", comments = NA)),
               "observation")
})

test_that("a line matching no form row of a report the forms hold refuses; another report's line is not read", {
  s2 <- s2_row()
  expect_error(seen_of(s2, line(comments = "something else")), "matches no form row")
  expect_silent(r <- seen_of(s2, line(site_key = "8:1", comments = "something else")))
  expect_equal(r$n_seen, 0)
})

test_that("a line matching k identical rows needs n_rows k, and its beyond fish count once", {
  s2 <- rbind(s2_row(comments = "Observed 2 more RB."), s2_row(comments = "Observed 2 more RB."))
  ln <- line(comments = "Observed 2 more RB.", n_seen_beyond = "2", seen_species = "RB")
  expect_error(seen_of(s2, ln), "matches 2 form rows, not its n_rows 1")
  ln$n_rows <- "2"
  r <- seen_of(s2, ln)
  expect_equal(sum(r$beyond$n_seen), 2)
  expect_equal(r$n_seen, c(0, 0))
  ln$n_rows <- "3"
  expect_error(seen_of(s2, ln), "not its n_rows 3")
})

test_that("keys match on squished text, the NA set and totals as numbers", {
  s2 <- s2_row(method_number = "-", haul_pass = NA, total_number = "7.0",
               comments = "  Observed 7 RB,   not captured ")
  r <- seen_of(s2, line(method_number = NA, haul_pass = "n/a", total_number = "7", n_seen_in_total = "7"))
  expect_equal(r$n_seen, 7)
  expect_error(seen_of(s2, line(total_number = "8", n_seen_in_total = "7")), "matches no form row")
})

test_that("a comment copied across a pass's rows gives its beyond fish on one line only", {
  s2 <- rbind(s2_row(species = "MW", total_number = "1", comments = "Cell 2- 2 CCG observed"),
              s2_row(species = "MW", total_number = "2", comments = "Cell 2- 2 CCG observed"))
  ln <- rbind(line(species = "MW", total_number = "1", comments = "Cell 2- 2 CCG observed",
                   n_seen_beyond = "2", seen_species = "CCG"),
              line(species = "MW", total_number = "2", comments = "Cell 2- 2 CCG observed"))
  r <- seen_of(s2, ln)
  expect_equal(r$beyond$species, "CCG")
  expect_equal(sum(r$beyond$n_seen), 2)
  expect_equal(r$n_seen, c(0, 0))
})

test_that("several species beyond one row are listed in parallel; a mismatch refuses", {
  s2 <- s2_row(species = "BT", total_number = "1", comments = "scared off 3 MW and 1 LSU")
  ln <- line(species = "BT", total_number = "1", comments = "scared off 3 MW and 1 LSU", n_seen_beyond = "3;1",
             seen_species = "MW; LSU")
  r <- seen_of(s2, ln)
  expect_equal(r$beyond$species, c("MW", "LSU"))
  expect_equal(r$beyond$n_seen, c(3, 1))
  expect_equal(r$beyond$sampling_method, c("EF", "EF"))
  ln$seen_species <- "MW"
  expect_error(seen_of(s2, ln), "in parallel")
  ln$seen_species <- NA
  expect_error(seen_of(s2, ln), "in parallel")
})

test_that("more seen fish than the total, or a form row listed twice, refuses", {
  s2 <- s2_row()
  expect_error(seen_of(s2, line(n_seen_in_total = "8")), "not within the row's total")
  expect_error(seen_of(s2, rbind(line(), line())), "lists one form row twice")
})

test_that("an observation row that records no fish is not seen", {
  s2 <- rbind(s2_row(sampling_method = "VO", species = "No Fish Caught", total_number = "0", comments = NA),
              s2_row(sampling_method = "swimming/snorkeling", species = "NFC", total_number = NA, comments = NA),
              s2_row(sampling_method = "VO", species = NA, total_number = "0", comments = NA),
              s2_row(sampling_method = "VO", species = "BT", total_number = NA, comments = NA))
  r <- seen_of(s2, line(site_key = "8:1"))
  expect_equal(r$n_seen, c(0, 0, 0, NA))
  expect_equal(r$all_seen, c(FALSE, FALSE, FALSE, TRUE))
})

test_that("a blank n_seen_in_total refuses", {
  expect_error(seen_of(s2_row(), line(n_seen_in_total = NA)), "n_seen_in_total is blank")
})
