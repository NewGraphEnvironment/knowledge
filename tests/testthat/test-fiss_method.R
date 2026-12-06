# every distinct sampling_method label in the five groups' tracked Step 2 and Step 3 forms (2026-12-06), with its reading
labels <- c(
  "EF" = "electrofishing",
  "electrofishing" = "electrofishing",
  "Electrofishing" = "electrofishing",
  "boat electrofishing" = "boat electrofishing",
  "MT" = "minnow trapping",
  "minnow trapping" = "minnow trapping",
  "Minnow trapping" = "minnow trapping",
  "GN" = "gill netting",
  "gill netting" = "gill netting",
  "AG" = "angling",
  "angling" = "angling",
  "SN" = "SN",
  "TN" = "TN",
  "RS" = "RS",
  "VO" = "VO",
  "DN" = "DN",
  "MN" = "MN",
  "CR" = "CR",
  "seining" = "seining",
  "dip netting" = "dip netting",
  "swimming/snorkeling" = "swimming/snorkeling",
  "trap net" = "trap net",
  "dead capture" = "dead capture",
  "visual observation above water" = "visual observation above water",
  "method unknown" = "method unknown",
  "fish weir" = "fish weir",
  "NA" = "NA"
)

test_that("every label in the forms reads as pinned", {
  expect_identical(knw_fiss_method(names(labels)), unname(labels))
  # a blank cell, where a reader keeps one rather than reading it as missing
  expect_identical(knw_fiss_method(""), "")
})

test_that("missing stays missing, spacing and case of a code do not matter", {
  expect_identical(knw_fiss_method(c(NA, " ef ", "e f", "Ef", "mt")),
                   c(NA, "electrofishing", "e f", "electrofishing", "minnow trapping"))
  expect_identical(knw_fiss_method(character()), character())
  expect_identical(knw_fiss_method(factor("EF")), "electrofishing")
})
