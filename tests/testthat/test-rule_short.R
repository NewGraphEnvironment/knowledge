# the short form the articles' tables print (#500). `nb()` writes the no-break space that holds a number to its unit
nb <- function(s) gsub("_", "\u00a0", s, fixed = TRUE)

test_that("a definition sized by width or by flow reads as its size and its slope", {
  expect_identical(.knw_rule_short("width>=2|g<=0.0549|none"), nb("\u2265_2_m wide, \u2264_5.49_%"))
  expect_identical(.knw_rule_short("mad>=0.35|g<=0.25|none"), nb("\u2265_0.35_m\u00b3/s, \u2264_25_%"))
})

test_that("a slope limit keeps three significant figures, as the articles' prose prints it", {
  expect_identical(.knw_rule_short("width>=1.5|g<=0.1049|none"), nb("\u2265_1.5_m wide, \u2264_10.5_%"))
})

test_that("a river allowance repeats the slope limit and gives the river's flow and distance", {
  expect_identical(.knw_rule_short("width>=2|g<=0.25|Q1@D500"),
                   nb("\u2265_2_m wide, \u2264_25_%; or \u2264_25_% above a \u2265_1_m\u00b3/s river within 500_m"))
  # kilometres from 1,000 m, as the articles' sentences have them
  expect_identical(.knw_rule_short("mad>=0.75|g<=0.09|Q3@D1000"),
                   nb("\u2265_0.75_m\u00b3/s, \u2264_9_%; or \u2264_9_% above a \u2265_3_m\u00b3/s river within 1_km"))
})

test_that("anything but one rule of the tuning grid stops", {
  # the comparison's chinook rule, whose wetland allowance the short form has no words for
  wetland <- "width>=1.5|g<=0.0549|cw channel_width>=15@D1000; mad discharge>=3@D1000 on wetland_flow"
  expect_error(.knw_rule_short(wetland), "not a rule of the tuning grid")
  expect_error(.knw_rule_short(NA_character_), "one rule")
  expect_error(.knw_rule_short(character(0)), "one rule")
  expect_error(.knw_rule_short(rep("width>=2|g<=0.0549|none", 2)), "one rule")
})

test_that("every definition the articles' tables print has a short form", {
  x <- readRDS(system.file("vignette-data", "method.rds", package = "knowledge", mustWork = TRUE))
  o <- as.data.frame(x$outcomes)
  o <- o[o$tuned, ]
  rules <- c(o$rule_default, o$rule_tuned, x$picks$default, x$picks$pick, x$picks$pick_strict)
  expect_gt(length(rules), 0)
  short <- vapply(rules, .knw_rule_short, "")
  # two different rules never read the same
  expect_identical(length(unique(short)), length(unique(rules)))
})
