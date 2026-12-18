# A made-up Zotero database holding only the tables and columns .knw_zot_check_files() reads, with a storage directory
# beside it. Each attachment row is one way a file can be present, absent or out of scope.
zot_fixture <- function(env = parent.frame()) {
  dir <- withr::local_tempdir(.local_envir = env)
  linked <- file.path(dir, "elsewhere", "linked_gone.pdf")
  # att: key, parent item, linkMode, content type, file name, hash, syncState, file written
  att <- tibble::tribble(
    ~key,       ~parent, ~mode, ~type,             ~file,              ~hash, ~state, ~on_disk,
    "PRESENT1", 1L,      1L,    "application/pdf", "present.pdf",      "aaa", 2L,     TRUE,
    "HASHED01", 1L,      1L,    "application/pdf", "hashed_gone.pdf",  "bbb", 2L,     FALSE,
    "TODOWN01", 2L,      0L,    "application/pdf", "to_download.pdf",  NA,    1L,     FALSE,
    "FORCED01", 2L,      1L,    "application/pdf", "force_down.pdf",   NA,    4L,     FALSE,
    "STUBSY02", 3L,      1L,    "application/pdf", "stub_insync.pdf",  NA,    2L,     FALSE,
    "STUBUP00", 3L,      0L,    "application/pdf", "stub_upload.pdf",  NA,    0L,     FALSE,
    "TRASHATT", 1L,      1L,    "application/pdf", "trashed_att.pdf",  "ccc", 2L,     FALSE,
    "TRASHPAR", 4L,      1L,    "application/pdf", "trashed_item.pdf", "ddd", 2L,     FALSE,
    "LINKED01", 1L,      2L,    "application/pdf", "linked_gone.pdf",  NA,    0L,     FALSE,
    "WEBLINK1", 1L,      3L,    "application/pdf", "web.pdf",          NA,    0L,     FALSE,
    "NOTAPDF1", 1L,      1L,    "text/csv",        "data.csv",         "eee", 2L,     FALSE,
    "OTHERLIB", 5L,      1L,    "application/pdf", "other_lib.pdf",    "fff", 2L,     FALSE,
    "NOTASKED", 6L,      1L,    "application/pdf", "not_asked.pdf",    "ggg", 2L,     FALSE
  )
  for (i in which(att$on_disk)) {
    d <- file.path(dir, "storage", att$key[i])
    dir.create(d, recursive = TRUE)
    writeLines("x", file.path(d, att$file[i]))
  }
  # parent items: 5 is in another library under item 1's citation key; 6 is a key the run does not ask for
  parents <- data.frame(itemID = 1:6, key = sprintf("ITEM%04d", 1:6), libraryID = c(9L, 9L, 9L, 9L, 8L, 9L))
  cite <- c("one", "two", "three", "gone", "one", "six")
  ids <- 100L + seq_len(nrow(att))
  con <- DBI::dbConnect(RSQLite::SQLite(), file.path(dir, "zotero.sqlite"))
  withr::defer(DBI::dbDisconnect(con), envir = env)
  DBI::dbWriteTable(con, "items", rbind(parents,
    data.frame(itemID = ids, key = att$key, libraryID = parents$libraryID[att$parent])))
  DBI::dbWriteTable(con, "fields", data.frame(fieldID = 1L, fieldName = "citationKey"))
  DBI::dbWriteTable(con, "itemData", data.frame(itemID = 1:6, fieldID = 1L, valueID = 1:6))
  DBI::dbWriteTable(con, "itemDataValues", data.frame(valueID = 1:6, value = cite))
  DBI::dbWriteTable(con, "itemAttachments", data.frame(
    itemID = ids, parentItemID = att$parent, linkMode = att$mode, contentType = att$type,
    path = ifelse(att$mode == 2L, linked, paste0("storage:", att$file)),
    storageHash = att$hash, syncState = att$state))
  DBI::dbWriteTable(con, "deletedItems", data.frame(itemID = c(ids[att$key == "TRASHATT"], 4L)))
  list(con = con, dir = dir)
}

check <- function(z, ...) .knw_zot_check_files(z$con, c("one", "two", "three", "gone"), 9L, zotero_dir = z$dir, ...)

absent_keys <- c("FORCED01", "HASHED01", "LINKED01", "STUBSY02", "STUBUP00", "TODOWN01")

test_that("it lists the absent live PDFs of the asked keys in one library, and marks the ones expected nowhere", {
  skip_if_not_installed("RSQLite")
  z <- zot_fixture()
  out <- suppressMessages(check(z, allow_missing = TRUE))
  expect_identical(out$att_key, absent_keys)
  expect_identical(out$att_key[out$stub], c("LINKED01", "STUBSY02", "STUBUP00"))
})

test_that("an absent file Zotero expects stops the run, hashed or still to download", {
  skip_if_not_installed("RSQLite")
  z <- zot_fixture()
  msg <- testthat::capture_messages(expect_error(check(z), "3 of them Zotero expects.*ALLOW_MISSING_FILES=TRUE"))
  msg <- paste(msg, collapse = "")
  expect_match(msg, "6 build-list PDF(s) whose file is not on disk", fixed = TRUE)
  expect_match(msg, "TODOWN01  two  storage/TODOWN01/to_download.pdf", fixed = TRUE)
  expect_match(msg, "STUBSY02  three  storage/STUBSY02/stub_insync.pdf  (no file Zotero would download", fixed = TRUE)
  # a log is committed: neither the storage directory nor a linked file's directory may be printed
  expect_false(grepl(z$dir, msg, fixed = TRUE))
})

test_that("stubs and linked files alone are named and the run goes on", {
  skip_if_not_installed("RSQLite")
  z <- zot_fixture()
  expect_message(out <- .knw_zot_check_files(z$con, "three", 9L, zotero_dir = z$dir), "2 build-list PDF")
  expect_identical(out$att_key, c("STUBSY02", "STUBUP00"))
})

test_that("nothing absent says nothing", {
  skip_if_not_installed("RSQLite")
  z <- zot_fixture()
  expect_silent(out <- .knw_zot_check_files(z$con, "six", 8L, zotero_dir = z$dir))
  expect_identical(nrow(out), 0L)
})
