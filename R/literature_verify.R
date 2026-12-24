# The readings scripts/0280-literature-verify.R, the evidence gate, takes from outside its own tables: the text of a PDF,
# whether an item holds a PDF at all, and whether this machine holds its current file. Its matcher stays in the script. They sit here so that
# tests/testthat/test-literature_verify.R can reach them.
#
# WHY THE TEXT IS REPAIRED (#475). pdftotext's default output, the reading order a `text` quote is matched on, drops a
# hyphen that ends a line, and where no space came before it joins the next line on. So a page that prints "3-" and, on
# the next line, "6%" reads "36%", and one that prints "as low as -" and "40" reads "as low as 40". The hyphen is gone
# before the gate sees the text, so a quote with the false number passed and one with the page's failed. pdftotext's
# -bbox-layout output prints the same characters in the same order and keeps the hyphen, so it says where one belongs.
# It is not read in place of the default, because it splits words elsewhere, at a superscript for one ("oC").
#
# Only a hyphen that ends a line of text and has a number (".5" too) starting the next line is put back. Before a letter
# it stays out: a broken word's, or one like "10-" / "fold" that reads "10fold". Before another sign it stays out too,
# and a number can still read wrong there: "1-" / the one-half sign as one and a half, "3-" / "-5" as "3-5", "0-" / ",5"
# as "0,5". A hyphen alone on its line is an axis tick or an empty cell, not the next number's sign.

# Dashes other than "-", and the soft hyphen, as escapes. In a character class "-" goes after them, last: first, it
# reads as the start of a range.
.knw_dashes <- "\u2010\u2011\u2012\u2013\u2014\u2015\u2212"
.knw_soft_hyphen <- "\u00ad"

# pdftotext's output for one file. It is an error when pdftotext fails, since no text would read as a quote not found.
.knw_pdftotext <- function(file, args = character()) {
  out <- system2("pdftotext", c("-q", "-enc", "UTF-8", args, shQuote(file), "-"), stdout = TRUE, stderr = FALSE)
  if (!is.null(attr(out, "status"))) stop("pdftotext failed on ", basename(file), call. = FALSE)
  Encoding(out) <- "UTF-8"
  out
}

# The text of -bbox-layout's lines of XHTML, one string per page: the words of a line joined by a space, and a line
# break after each line.
.knw_box_text <- function(lines) {
  is_word <- grepl("<word ", lines, fixed = TRUE)
  page <- cumsum(grepl("<page ", lines, fixed = TRUE))
  line <- cumsum(grepl("<line ", lines, fixed = TRUE))[is_word]
  word <- sub("</word>.*$", "", sub("^.*<word [^>]*>", "", lines[is_word]))
  for (e in list(c("&lt;", "<"), c("&gt;", ">"), c("&quot;", "\""), c("&apos;", "'"), c("&#39;", "'"),
                 c("&amp;", "&"))) {   # "&amp;" last, so that "&amp;lt;" is the text "&lt;"
    word <- gsub(e[1], e[2], word, fixed = TRUE)
  }
  end <- !duplicated(line, fromLast = TRUE)
  word <- paste0(word, ifelse(end, "\n", " "))
  out <- character(max(page, 0L))
  text <- vapply(split(word, page[is_word]), paste, "", collapse = "")
  out[as.integer(names(text))] <- text
  out
}

# `pages`, the default output one string per page, with each hyphen put back that `box`, the same pages from
# .knw_box_text(), has at the end of a line of text with a number starting the next. A place is found by counting
# the characters that are neither a space nor a dash, which the two outputs share: the hyphen goes just before the
# number, unless a dash is already there. Where a page holds such a hyphen and those characters differ, the place cannot
# be found: the page is emptied, so no quote on it passes, and a message names it. `label` names the file in messages.
.knw_hyphen_restore <- function(pages, box, label = "the PDF") {
  if (length(pages) != length(box)) {
    stop(label, ": pdftotext gives ", length(pages), " page(s) of text and ", length(box), " of boxes", call. = FALSE)
  }
  skipped <- paste0("[[:space:]\u00a0", .knw_soft_hyphen, .knw_dashes, "-]")
  text <- sub("[", "[^", skipped, fixed = TRUE)
  dash <- paste0("[", .knw_dashes, "-]")
  at_line_end <- paste0(text, "[ \t]*[", .knw_soft_hyphen, .knw_dashes, "-][ \t", .knw_soft_hyphen, .knw_dashes,
                        "-]*\n\\s*(?=[.]?[0-9])")
  kept <- function(x) gsub(skipped, "", x)
  for (p in seq_along(pages)) {
    at <- gregexpr(at_line_end, box[p], perl = TRUE)[[1]]
    if (at[1] < 0) next
    if (kept(pages[p]) != kept(box[p])) {
      message(label, ", PDF page ", p, ": a hyphen that ends a line before a number could not be placed, ",
              "so the page is not read")
      pages[p] <- ""
      next
    }
    ch <- strsplit(pages[p], "")[[1]]
    place <- which(!grepl(skipped, ch))
    before <- vapply(at, function(a) nchar(kept(substr(box[p], 1, a))), 0L)
    number <- place[before + 1]
    # A soft hyphen there is not counted as the hyphen: the gate deletes it.
    dropped <- !vapply(before, function(b) any(grepl(dash, ch[place[b]:place[b + 1]])), TRUE)
    ch[number[dropped]] <- paste0("-", ch[number[dropped]])
    pages[p] <- paste(ch, collapse = "")
  }
  pages
}

# A PDF's text in reading order, its pages ended by "\f" as pdftotext ends them, with the dropped hyphens put back.
.knw_pdf_text <- function(file) {
  text <- paste(.knw_pdftotext(file), collapse = "\n")
  pages <- strsplit(text, "\f", fixed = TRUE)[[1]]
  pages <- .knw_hyphen_restore(pages, .knw_box_text(.knw_pdftotext(file, "-bbox-layout")), basename(file))
  paste0(pages, "\f", collapse = "")
}

# Whether an attachment row of Zotero's database stands for a PDF the item holds, on this machine or not (#471). Zotero
# writes `storageHash` only when this machine downloads or uploads the file, so a row waiting for its first download has
# none. As in R/zot_check_files.R, a row with no hash is a stub from a failed upload only at `syncState` 0 (never
# uploaded) or 2 (in sync, with no file on the server); any other state, a missing one too, counts as held.
#
# Not seen: a row synced between an upload's creation of the item and its registration of the file, which reads as a
# stub until the next sync.
.knw_zot_pdf_held <- function(hash, sync_state, on_disk) {
  on_disk | !is.na(hash) | !(sync_state %in% c(0, 2))
}

# What this machine holds of each attachment row (#498). A download is owed at `syncState` 1 (to download) or 4 (the file
# was replaced elsewhere), as R/zot_check_files.R reads them, and here at 5 too (in conflict: the file changed on this
# machine and on the server, and nobody has chosen one in Zotero). A file can still be on disk at any of them. At 0 (to
# upload), 2 (in sync) and 3 (to upload over the server's) the file on disk is the one Zotero means to keep.
#   current      the file is on disk and no download is owed;
#   out_of_date  a file is on disk, but Zotero has a newer one to download, or another one in conflict with it;
#   to_download  no file is on disk and one is owed, or the row says nothing that makes it a stub;
#   gone         Zotero downloaded or uploaded the file, and it is no longer on disk;
#   stub         a failed upload's row, which no file will ever come for.
.knw_zot_pdf_state <- function(hash, sync_state, on_disk) {
  owed <- sync_state %in% c(1, 4, 5)
  out <- rep("to_download", length(on_disk))
  out[on_disk & !owed] <- "current"
  out[on_disk & owed] <- "out_of_date"
  out[!on_disk & !owed & !is.na(hash)] <- "gone"
  out[!.knw_zot_pdf_held(hash, sync_state, on_disk)] <- "stub"
  out
}

# The gate's status for a quote found in none of an item's current files, from the states of all its files. A file that
# could not be read comes first, since the quote may be in it: a quote is "not found" only when every file was read.
.knw_zot_pdf_status <- function(states) {
  status <- c(out_of_date = "pdf_out_of_date", to_download = "pdf_not_downloaded", gone = "pdf_not_on_disk",
              current = "quote_not_found", stub = "no_pdf_in_group")
  unknown <- setdiff(states, names(status))
  if (length(unknown)) stop("not an attachment state: ", paste(unknown, collapse = ", "), call. = FALSE)
  if (!length(states)) return("no_pdf_in_group")
  status[[min(match(states, names(status)))]]
}
