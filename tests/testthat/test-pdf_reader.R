constraint_file <- function(line = "markitdown==0.1.5", name = "uv_constraints.txt", env = parent.frame()) {
  f <- file.path(withr::local_tempdir(.local_envir = env), name)
  writeLines(line, f)
  f
}

test_that("an unset or empty UV_CONSTRAINT is set to the constraint file's absolute path, and says so (#447)", {
  f <- constraint_file()
  want <- file.path(normalizePath(dirname(f)), basename(f))
  for (v in c(NA, "")) {
    withr::local_envvar(UV_CONSTRAINT = v)
    msg <- testthat::capture_messages(withr::with_dir(dirname(f), .knw_pdf_reader_constraint(basename(f))))
    expect_identical(Sys.getenv("UV_CONSTRAINT"), want)
    expect_length(msg, 1)
    expect_match(msg, "set to uv_constraints.txt", fixed = TRUE)
    expect_false(grepl(dirname(f), msg, fixed = TRUE))
  }
})

test_that("a caller's UV_CONSTRAINT is left as it is, and the output says whose it is (#447)", {
  held <- constraint_file("markitdown[pdf] == 0.1.5", name = "mine.txt")
  other <- constraint_file(c("# markitdown is not held here", "markitdown-mcp==1.0", "pdfminer.six==1"),
                           name = "other.txt")
  for (v in c(held, paste(other, held), paste0("  ", held, "  https://example.org/c.txt "))) {
    withr::local_envvar(UV_CONSTRAINT = v)
    msg <- testthat::capture_messages(.knw_pdf_reader_constraint("not/read"))
    expect_identical(Sys.getenv("UV_CONSTRAINT"), v)
    expect_length(msg, 1)
    expect_match(msg, "caller", fixed = TRUE)
    expect_false(grepl("may not be held", msg, fixed = TRUE))
    expect_false(grepl(dirname(held), msg, fixed = TRUE))
  }
  for (v in c(other, "https://example.org/c.txt", " ")) {
    withr::local_envvar(UV_CONSTRAINT = v)
    msg <- testthat::capture_messages(.knw_pdf_reader_constraint("not/read"))
    expect_identical(Sys.getenv("UV_CONSTRAINT"), v)
    expect_match(msg, "caller", fixed = TRUE)
    expect_match(msg, "may not be held", fixed = TRUE)
  }
})

test_that("an entry that is not a file at that path stops, however R or a URL parser would read it (#447)", {
  f <- constraint_file()
  g <- constraint_file(name = "second.txt")
  # uv splits on spaces only, so a tab or a newline stays in the name. A file: URL stops even where uv would open it:
  # uv reads one as a URL parser does, which this does not copy (probed, uv 0.12.5).
  for (v in c(paste0(f, "\t", g), paste0(f, "\n", g), paste0(f, "\n"), paste0("file://", f),
              paste0("file://localhost", f), paste0("file:", f), paste0("FILE://", f))) {
    withr::local_envvar(UV_CONSTRAINT = v)
    expect_error(.knw_pdf_reader_constraint("not/read"), "file: URL", fixed = TRUE)
  }
  # Characters a URL reads specially are plain in a path.
  for (name in c("h#x.txt", "q?x.txt", "p%20x.txt")) {
    withr::local_envvar(UV_CONSTRAINT = constraint_file(name = name))
    expect_message(.knw_pdf_reader_constraint("not/read"), "caller", fixed = TRUE)
  }
})

test_that("a ~ in UV_CONSTRAINT stops: R expands it and uv does not (#447)", {
  home <- list.files("~", all.files = TRUE)
  home <- home[file.exists(file.path("~", home)) & !dir.exists(file.path("~", home)) & !grepl(" ", home)]
  skip_if_not(length(home) > 0, "no file in the home directory to name")
  withr::local_envvar(UV_CONSTRAINT = paste0("~/", home[1]))
  expect_error(.knw_pdf_reader_constraint("not/read"), "UV_CONSTRAINT", fixed = TRUE)
})

test_that("a constraint uv could not apply stops, naming the file without its directory (#447)", {
  f <- constraint_file()
  d <- dirname(f)
  stops <- function(expr) {
    e <- expect_error(expr)
    expect_false(grepl(d, conditionMessage(e), fixed = TRUE))
    conditionMessage(e)
  }
  withr::local_envvar(UV_CONSTRAINT = NA)
  expect_match(stops(.knw_pdf_reader_constraint(file.path(d, "gone.txt"))), "gone.txt", fixed = TRUE)
  expect_identical(Sys.getenv("UV_CONSTRAINT"), "")

  spaced <- file.path(d, "a repo")
  dir.create(spaced)
  file.copy(f, spaced)
  expect_match(stops(.knw_pdf_reader_constraint(file.path(spaced, basename(f)))), "space")
  expect_identical(Sys.getenv("UV_CONSTRAINT"), "")

  for (v in c(file.path(d, "gone.txt"), paste(f, file.path(d, "gone.txt")), d)) {
    withr::local_envvar(UV_CONSTRAINT = v)
    expect_match(stops(.knw_pdf_reader_constraint("not/read")), "UV_CONSTRAINT", fixed = TRUE)
  }
})

test_that("the repo's constraint file holds markitdown at one version (#447)", {
  f <- testthat::test_path("..", "..", "scripts", "uv_constraints.txt")
  skip_if_not(file.exists(f), "scripts/ is not in the installed package")
  expect_length(grep("^markitdown==[0-9.]+$", readLines(f)), 1)
})

test_that("0150 holds the reader for a build or update, before it reads anything (#447)", {
  src <- testthat::test_path("..", "..", "scripts", "0150-store.R")
  skip_if_not(file.exists(src), "scripts/ is not in the installed package")
  code <- readLines(src)
  expect_length(grep('^source\\(file.path\\("R", "pdf_reader.R"\\)\\)$', code), 1)
  branch <- grep('^if \\(action %in% c\\("build", "update"\\)\\) \\{$', code)
  call <- grep("^  \\.knw_pdf_reader_constraint\\(\\)$", code)
  # The first thing that reads: the store being replaced, then Zotero and the PDFs.
  reads <- grep("^  doc_origins <- function\\(\\) \\{$", code)
  keys <- grep("^  keys <- collection_keys\\(", code)
  next_branch <- grep('^\\} else if \\(action == "query"\\) \\{$', code)
  expect_length(c(branch, call, reads, keys, next_branch), 5)
  expect_true(all(diff(c(branch, call, reads, keys, next_branch)) > 0))
})
