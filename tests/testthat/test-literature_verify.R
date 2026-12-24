# Each case is one page: what pdftotext's default output gives, and what the lines of -bbox-layout give.
restore <- function(text, box) .knw_hyphen_restore(text, box)

test_that("a hyphen dropped between two digits at a line's end is put back", {
  expect_identical(restore("a (CV) of 36% are", "a (CV) of 3-\n6% are\n"), "a (CV) of 3-6% are")
  expect_identical(restore("slope of 1.52.5 percent", "slope of 1.5-\n2.5 percent\n"), "slope of 1.5-2.5 percent")
  expect_identical(restore("in 19941996 at", "in 1994-\n1996 at\n"), "in 1994-1996 at")
  # a space before the hyphen leaves two numbers, not one joined
  expect_identical(restore("between 10 12.5 cm/s", "between 10 -\n12.5 cm/s\n"), "between 10 -12.5 cm/s")
  # a dash or a soft hyphen that ends the line is the same range
  expect_identical(restore("of 36% are", "of 3\u2013\n6% are\n"), "of 3-6% are")
  expect_identical(restore("of 36% are", "of 3\u00ad\n6% are\n"), "of 3-6% are")
})

test_that("each place is found when a page breaks several ranges, or one number after another", {
  expect_identical(restore("x 36 y 19941996 z", "x 3-\n6 y 1994-\n1996 z\n"), "x 3-6 y 1994-1996 z")
  expect_identical(restore("a 123 b", "a 1-\n2-\n3 b\n"), "a 1-2-3 b")
  # the same digits printed as one number stay one number
  expect_identical(restore("36% here, 36% there", "36% here, 3-\n6% there\n"), "36% here, 3-6% there")
})

test_that("a hyphen the default text kept is not doubled, and a soft hyphen is not taken for one", {
  expect_identical(restore("of 3-\n6% are", "of 3-\n6% are\n"), "of 3-\n6% are")
  expect_identical(restore("of 3\u2212\n6% are", "of 3\u2212\n6% are\n"), "of 3\u2212\n6% are")
  # the gate deletes a soft hyphen, which would leave "3 6"
  expect_identical(restore("of 3\u00ad\n6% are", "of 3\u00ad\n6% are\n"), "of 3\u00ad\n-6% are")
})

test_that("a sign, a unit or a word before the hyphen makes no difference, nor a decimal point after it", {
  expect_identical(restore("as low as 40 C", "as low as -\n40 C\n"), "as low as -40 C")
  expect_identical(restore("regression =14.2%", "regression =-\n14.2%\n"), "regression =-14.2%")
  expect_identical(restore("depths of 0.5 ft", "depths of 0-\n.5 ft\n"), "depths of 0-.5 ft")
  expect_identical(restore("habitat of 49%58%", "habitat of 49%-\n58%\n"), "habitat of 49%-58%")
  expect_identical(restore("the pH8 site", "the pH-\n8 site\n"), "the pH-8 site")
})

test_that("a hyphen alone on its line, before a letter or before another sign is left out", {
  # an axis tick above its label, or an empty cell above a number
  expect_identical(restore("Depth\n\n1.00\n", "Depth\n-\n1.00\n"), "Depth\n\n1.00\n")
  expect_identical(restore("40 C", "-\n40 C\n"), "40 C")
  expect_identical(restore("the habitat 10fold", "the habi-\ntat 10-\nfold\n"), "the habitat 10fold")
  expect_identical(restore("of 3<6", "of 3-\n<6\n"), "of 3<6")
  expect_identical(restore("no hyphen", "no hyphen\n"), "no hyphen")
  expect_identical(restore("", ""), "")
  expect_identical(restore(character(), character()), character())
})

test_that("a page whose hyphen cannot be placed is emptied and named; one with none is left alone", {
  text <- c("of 36% are", "of 36% were", "no hyphen here")
  box <- c("of 3-\n6% are\n", "of 3-\n6% was\n", "other words\n")
  expect_message(out <- .knw_hyphen_restore(text, box, "paper.pdf"), "paper.pdf, PDF page 2: ", fixed = TRUE)
  expect_identical(out, c("of 3-6% are", "", "no hyphen here"))
  expect_error(.knw_hyphen_restore(text, box[1:2], "paper.pdf"), "paper.pdf: pdftotext gives 3 page.* and 2 of boxes")
})

test_that("the box output is read by page and line, its entities decoded", {
  box <- c("<doc>", "  <page width=\"612\" height=\"792\">", "<line xMin=\"72\">",
           "  <word xMin=\"72\" yMin=\"64\">&lt;5</word>", "  <word xMin=\"80\">&amp;lt;</word>", "</line>",
           "<line xMin=\"72\">", "  <word xMin=\"72\">R&amp;D</word>", "</line>", "  </page>",
           "  <page width=\"612\" height=\"792\">", "  </page>",
           "  <page width=\"612\" height=\"792\">", "<line xMin=\"72\">", "  <word xMin=\"72\">3-</word>", "</line>",
           "  </page>", "</doc>")
  expect_identical(.knw_box_text(box), c("<5 &lt;\nR&D\n", "", "3-\n"))
  expect_identical(.knw_box_text(character()), character())
})

# A PDF of one page per element, each a vector of lines, written by hand: R's pdf() device draws a hyphen as a minus
# sign, which pdftotext keeps at a line's end.
pdf_of <- function(pages, file) {
  n <- length(pages)
  kids <- 3 + 2 * seq_len(n) - 1
  obj <- c("<< /Type /Catalog /Pages 2 0 R >>",
           sprintf("<< /Type /Pages /Kids [%s] /Count %d >>", paste(kids, "0 R", collapse = " "), n),
           "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>")
  for (i in seq_len(n)) {
    body <- paste0("BT /F1 11 Tf 14 TL 72 720 Td\n",
                   paste0("(", gsub("([()\\\\])", "\\\\\\1", pages[[i]]), ") Tj T*", collapse = "\n"), "\nET")
    obj <- c(obj, sprintf(paste("<< /Type /Page /Parent 2 0 R /MediaBox [0 0 612 792] /Contents %d 0 R",
                                "/Resources << /Font << /F1 3 0 R >> >> >>"), kids[i] + 1),
             sprintf("<< /Length %d >>\nstream\n%s\nendstream", nchar(body), body))
  }
  out <- "%PDF-1.4\n"
  at <- integer()
  for (i in seq_along(obj)) {
    at[i] <- nchar(out)
    out <- paste0(out, i, " 0 obj\n", obj[i], "\nendobj\n")
  }
  end <- nchar(out)
  writeBin(charToRaw(paste0(out, "xref\n0 ", length(obj) + 1, "\n0000000000 65535 f \n",
                            paste(sprintf("%010d 00000 n \n", at), collapse = ""), "trailer\n<< /Size ",
                            length(obj) + 1, " /Root 1 0 R >>\nstartxref\n", end, "\n%%EOF\n")), file)
}

test_that("a PDF page that breaks a range across a line is read as it prints", {
  skip_if(!nzchar(Sys.which("pdftotext")), "pdftotext is not installed")
  file <- withr::local_tempfile(fileext = ".pdf")
  pages <- list(c("Coefficients of variation of the count, with a (CV) of 3-", "6% are associated with the habi-",
                  "tat survey, and 36% elsewhere"),
                "",
                c("a velocity between 10 -", "12.5 cm/s, in air as low as -", "40 C"))
  pdf_of(pages, file)
  default <- paste(.knw_pdftotext(file), collapse = "\n")
  expect_match(default, "(CV) of 36% are", fixed = TRUE,
               info = "poppler no longer drops a line-end hyphen: R/literature_verify.R may not be needed")
  text <- .knw_pdf_text(file)
  expect_match(text, "(CV) of 3-6% are associated with the habitat", fixed = TRUE)
  expect_match(text, "and 36% elsewhere", fixed = TRUE)
  expect_match(text, "between 10 -12.5 cm/s", fixed = TRUE)
  expect_match(text, "as low as -40 C", fixed = TRUE)
  # the pages keep their breaks, an empty one too
  expect_identical(lengths(regmatches(text, gregexpr("\f", text))), 3L)
})

test_that("a file pdftotext cannot read is an error naming it", {
  skip_if(!nzchar(Sys.which("pdftotext")), "pdftotext is not installed")
  file <- withr::local_tempfile(pattern = "broken", fileext = ".pdf")
  writeLines("not a PDF", file)
  expect_error(suppressWarnings(.knw_pdf_text(file)), paste("pdftotext failed on", basename(file)), fixed = TRUE)
})

test_that("an attachment waiting for its file counts as a held PDF, and a failed upload's stub does not", {
  att <- data.frame(
    state = c("downloaded", "hashed, file gone", "to download", "replaced elsewhere", "state missing",
              "stub, never uploaded", "stub, in sync", "just added here"),
    hash = c("aaa", "bbb", NA, NA, NA, NA, NA, NA),
    sync = c(2, 2, 1, 4, NA, 0, 2, 0),
    here = c(TRUE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, TRUE))
  held <- .knw_zot_pdf_held(att$hash, att$sync, att$here)
  expect_identical(att$state[!held], c("stub, never uploaded", "stub, in sync"))
  expect_identical(.knw_zot_pdf_held(character(), integer(), logical()), logical())
})

test_that("each attachment row is named by whether this machine holds its current file", {
  att <- data.frame(
    want = c("current", "current", "out_of_date", "out_of_date", "to_download", "to_download", "gone", "gone",
             "stub", "stub", "to_download", "to_download", "current", "out_of_date", "to_download", "to_download"),
    hash = c("aaa", NA, "aaa", NA, "aaa", NA, "aaa", "aaa", NA, NA, NA, NA, "aaa", "aaa", "aaa", NA),
    # 3 is a forced upload, 5 a conflict between this machine's file and the server's
    sync = c(2, 0, 4, 1, 4, 1, 2, NA, 0, 2, NA, 3, 3, 5, 5, 5),
    here = c(TRUE, TRUE, TRUE, TRUE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, TRUE, TRUE, FALSE, FALSE))
  state <- .knw_zot_pdf_state(att$hash, att$sync, att$here)
  expect_identical(state, att$want)
  # the abstract rows' reading agrees: every row but a stub is a PDF the item holds
  expect_identical(state != "stub", .knw_zot_pdf_held(att$hash, att$sync, att$here))
  expect_identical(.knw_zot_pdf_state(character(), integer(), logical()), character())
})

test_that("a quote in no current file is reported by the file that was not read, before one that was", {
  expect_identical(.knw_zot_pdf_status("current"), "quote_not_found")
  expect_identical(.knw_zot_pdf_status(c("current", "stub")), "quote_not_found")
  expect_identical(.knw_zot_pdf_status(c("current", "gone")), "pdf_not_on_disk")
  expect_identical(.knw_zot_pdf_status(c("gone", "to_download", "current")), "pdf_not_downloaded")
  expect_identical(.knw_zot_pdf_status(c("to_download", "gone", "current", "out_of_date")), "pdf_out_of_date")
  expect_identical(.knw_zot_pdf_status("stub"), "no_pdf_in_group")
  expect_identical(.knw_zot_pdf_status(character()), "no_pdf_in_group")
  expect_error(.knw_zot_pdf_status("held"), "held")
})
