# The build-list PDFs a cred build or update would read whose file is not on this machine (#440). A build run after a
# Web API upload can find an attachment's row before its file has downloaded; cred then leaves it out, and names its
# citation key only in a warning printed after the whole run (#374). scripts/0150-store.R calls this before cred reads
# a file.
#
# The rows are the ones cred ingests for a citation key: live PDF attachments, of any linkMode but a web link (3), of
# live items in ONE library (a citation key is not unique across libraries).
#
# An absent file stops the run unless Zotero expects none. That is a row with no file hash whose syncState is 0 (never
# uploaded) or 2 (in sync, as a download that finds no file on the server leaves it): a stub from a failed upload, or a
# linked file. It is named and passed, since waiting never clears it. A hash alone cannot tell a stub from a file still
# to download: Zotero writes the hash only when it downloads or uploads the file, so a new row waiting for its file has
# none (syncState 1, or 4 for a replaced file).
#
# Not seen: an attachment whose row has not synced at all, and one synced before its upload finished, which reads as a
# stub until the next sync. After a Web API write, check the new attachment keys themselves (#217).
#
# `con` is a connection to a copy of zotero.sqlite, `library_id` its libraryID (not the group id). Nothing printed
# holds a directory, so a log of it can be committed. Returns the absent rows, `stub` marking the ones passed.
.knw_zot_check_files <- function(con, keys, library_id, zotero_dir = "~/Zotero", allow_missing = FALSE) {
  att <- DBI::dbGetQuery(con, paste0("
    SELECT a.key AS att_key, idv.value AS citation_key, ia.path, ia.storageHash, ia.syncState
    FROM itemAttachments ia
    JOIN items     a  ON a.itemID  = ia.itemID
    JOIN items     p  ON p.itemID  = ia.parentItemID
    JOIN itemData  id ON id.itemID = p.itemID
    JOIN fields    f  ON f.fieldID = id.fieldID AND f.fieldName = 'citationKey'
    JOIN itemDataValues idv ON idv.valueID = id.valueID
    LEFT JOIN deletedItems dp ON dp.itemID = p.itemID
    LEFT JOIN deletedItems da ON da.itemID = a.itemID
    WHERE p.libraryID = ? AND ia.contentType = 'application/pdf' AND (ia.linkMode IS NULL OR ia.linkMode <> 3)
      AND dp.itemID IS NULL AND da.itemID IS NULL
      AND idv.value IN (", paste(rep("?", length(keys)), collapse = ", "), ")
    ORDER BY a.key"), params = c(list(library_id), as.list(keys)))
  path <- as.character(att$path)
  stored <- !is.na(path) & startsWith(path, "storage:")
  name <- sub("^storage:", "", path[stored])
  # Replaced by index, not with ifelse(): over no rows ifelse() returns a logical, which file.exists() refuses.
  file <- path.expand(path)
  file[stored] <- file.path(path.expand(zotero_dir), "storage", att$att_key[stored], name)
  att$shown <- basename(path)
  att$shown[stored] <- file.path("storage", att$att_key[stored], name)
  att$shown[is.na(path)] <- "(no file name)"
  att <- att[!file.exists(file), , drop = FALSE]
  att$stub <- is.na(att$storageHash) & att$syncState %in% c(0, 2)
  if (!nrow(att)) return(invisible(att))

  lines <- paste0("  ", att$att_key, "  ", att$citation_key, "  ", att$shown,
                  ifelse(att$stub, "  (no file Zotero would download: passed)", ""))
  message(sprintf("%d build-list PDF(s) whose file is not on disk:\n%s", nrow(att), paste(lines, collapse = "\n")))
  wanted <- sum(!att$stub)
  if (wanted) {
    if (!allow_missing) {
      stop(wanted, " of them Zotero expects: let Zotero finish syncing, then run it again. ",
           "ALLOW_MISSING_FILES=TRUE goes on without them.", call. = FALSE)
    }
    message("ALLOW_MISSING_FILES=TRUE: going on. None of these is read: a new one is not added to the store, and an ",
            "update keeps a document the store already holds.")
  }
  invisible(att)
}
