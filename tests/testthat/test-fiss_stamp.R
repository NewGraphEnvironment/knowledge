# 0220 writes each group's GeoPackage with one fixed date (#449), so its gpkg_contents.last_change is the same at any
# commit and a rerun on unchanged workbooks writes the committed bytes. Skips where there is no source tree.

test_that("0220 gives OGR_CURRENT_DATE a literal, and every committed site GeoPackage carries it", {
  root <- testthat::test_path("..", "..")
  script <- file.path(root, "scripts", "0220-fiss-xls-parse-nfc.R")
  skip_if_not(file.exists(script), "no scripts/ (installed package)")
  skip_if_not_installed("RSQLite")

  pd <- utils::getParseData(parse(script, keep.source = TRUE))
  pd <- pd[pd$terminal & pd$token != "COMMENT", ]
  at <- which(pd$token == "SYMBOL_SUB" & pd$text == "OGR_CURRENT_DATE")
  expect_length(at, 1)
  # the whole value is one string: name, "=", string, then the end of the argument
  expect_identical(pd$token[at + 2], "STR_CONST")
  expect_true(pd$text[at + 3] %in% c(",", ")"))
  date <- gsub("^[\"']|[\"']$", "", pd$text[at + 2])

  files <- Sys.glob(file.path(root, "data", "*", "fiss_sites_*.gpkg"))
  expect_gte(length(files), 5)
  got <- vapply(files, function(f) {
    con <- DBI::dbConnect(RSQLite::SQLite(), f, flags = RSQLite::SQLITE_RO)
    on.exit(DBI::dbDisconnect(con))
    DBI::dbGetQuery(con, "SELECT last_change FROM gpkg_contents")$last_change
  }, "")
  names(got) <- basename(files)
  expect_identical(got, stats::setNames(rep(date, length(files)), basename(files)))
})
