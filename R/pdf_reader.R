# The PDF reader a 0150 build or update holds (#447). ragnar converts each PDF with markitdown, which it takes
# unpinned, in mirai workers that inherit this process's environment, so the version is held through UV_CONSTRAINT
# (research/pdf_reader.md). This goes when cred holds the reader's version itself (cred#82).
#
# A UV_CONSTRAINT the caller set is left as it is, and the output says where no local file of it has a markitdown line
# (a URL is not fetched and a file's -c include not followed, so it says "may"). Unset, it is set to the absolute path
# of `path`.
#
# Both stop on an entry uv could not open: the conversion then fails in every worker, and cred reads each PDF with
# another reader and carries on. A caller's value is read as uv 0.12.5 reads it (probed): split on spaces only, so a
# tab or newline stays in the name; `~` not expanded, though R would expand it; a lower-case file:// a local file,
# percent-decoded; http(s):// fetched; anything else a path as written. Output names files without their directory, so
# a LOG= log is never refused for a path.
.knw_pdf_reader_constraint <- function(path = file.path("scripts", "uv_constraints.txt")) {
  set <- Sys.getenv("UV_CONSTRAINT")
  if (nzchar(set)) {
    entries <- strsplit(set, " ", fixed = TRUE)[[1]]
    files <- entries[nzchar(entries) & !grepl("^https?://", entries)]
    url <- grepl("^file://", files)
    files[url] <- vapply(sub("^file://(localhost)?", "", files[url]), utils::URLdecode, "", USE.NAMES = FALSE)
    gone <- files[startsWith(files, "~") | !file.exists(files) | dir.exists(files)]
    if (length(gone)) {
      stop("UV_CONSTRAINT names ", paste(basename(gone), collapse = ", "), ", which uv cannot open as written (it ",
           "splits the value on spaces only and expands no ~): fix it, or unset it", call. = FALSE)
    }
    named <- vapply(files, function(f) {
      any(grepl("^[[:space:]]*markitdown([^A-Za-z0-9._-]|$)", readLines(f, warn = FALSE), ignore.case = TRUE))
    }, logical(1))
    message("UV_CONSTRAINT is the caller's: 0150 adds nothing to it",
            if (!any(named)) ", and sees no markitdown line in a local file of it, so the PDF reader may not be held")
    return(invisible(set))
  }
  if (!file.exists(path)) {
    stop(basename(path), ", which holds the PDF reader, is not here: run from the repo root", call. = FALSE)
  }
  full <- file.path(normalizePath(dirname(path), mustWork = TRUE), basename(path))
  if (grepl(" ", full, fixed = TRUE)) {
    stop("The path to ", basename(path), " holds a space, which UV_CONSTRAINT cannot carry: run from a checkout ",
         "whose path has none", call. = FALSE)
  }
  Sys.setenv(UV_CONSTRAINT = full)
  message("UV_CONSTRAINT was unset: set to ", basename(path), ", to hold the PDF reader")
  invisible(full)
}
