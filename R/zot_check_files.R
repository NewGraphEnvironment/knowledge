# The build-list PDFs a cred build or update would read whose current file is not on this machine (#440). A build run
# after a Web API upload can find an attachment's row before its file has downloaded; cred then leaves it out, and names
# its citation key only in a warning printed after the whole run (#374). scripts/0150-store.R calls this before cred
# reads a file.
#
# The rows are the ones cred ingests for a citation key: live PDF attachments, of any linkMode but a web link (3), of
# live items in ONE library (a citation key is not unique across libraries). A key on more than one live item there is
# left out, as cred reads none of its files and warns.
#
# Two cases stop the run:
#  - a download is owed: syncState 1 (to download) or 4 (the file was replaced elsewhere). At 4 the old file is still
#    on disk and cred would read it;
#  - the file is absent, unless Zotero expects none: a row with no file hash whose syncState is 0 (never uploaded) or 2
#    (in sync, as a download that finds no file on the server leaves it) is a stub from a failed upload, or a linked
#    file. It is named and passed, since waiting never clears it.
# A hash alone cannot tell a stub from a file still to download: Zotero writes the hash only when it downloads or uploads
# the file, so a new row waiting for its file has none.
#
# Not seen: an attachment whose row has not synced at all, and one synced before its upload finished, which reads as a
# stub until the next sync. After a Web API write, check the new attachment keys themselves (#217).
#
# `con` is a connection to a copy of zotero.sqlite, `library_id` its libraryID (not the group id). Nothing printed
# holds a directory, so a log of it can be committed. Returns the rows listed, `stub` marking the ones passed.
.knw_zot_check_files <- function(con, keys, library_id, zotero_dir = "~/Zotero", allow_missing = FALSE) {
  marks <- paste(rep("?", length(keys)), collapse = ", ")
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
      AND idv.value IN (
        SELECT v.value
        FROM items i
        JOIN itemData d ON d.itemID = i.itemID
        JOIN fields ff  ON ff.fieldID = d.fieldID AND ff.fieldName = 'citationKey'
        JOIN itemDataValues v ON v.valueID = d.valueID
        LEFT JOIN deletedItems x ON x.itemID = i.itemID
        WHERE i.libraryID = ? AND x.itemID IS NULL AND v.value IN (", marks, ")
        GROUP BY v.value HAVING COUNT(*) = 1)
    ORDER BY a.key"), params = c(list(library_id, library_id), as.list(keys)))
  path <- as.character(att$path)
  stored <- !is.na(path) & startsWith(path, "storage:")
  name <- sub("^storage:", "", path[stored])
  # Replaced by index, not with ifelse(): over no rows ifelse() returns a logical, which file.exists() refuses.
  file <- path.expand(path)
  file[stored] <- file.path(path.expand(zotero_dir), "storage", att$att_key[stored], name)
  att$shown <- basename(path)
  att$shown[stored] <- file.path("storage", att$att_key[stored], name)
  att$shown[is.na(path)] <- "(no file name)"
  here <- file.exists(file)
  owed <- att$syncState %in% c(1, 4)
  att$stub <- !here & is.na(att$storageHash) & att$syncState %in% c(0, 2)
  att$old <- here & owed
  att <- att[!here | owed, , drop = FALSE]
  if (!nrow(att)) return(invisible(att))

  lines <- paste0("  ", att$att_key, "  ", att$citation_key, "  ", att$shown)
  lines[att$stub] <- paste0(lines[att$stub], "  (no file Zotero would download: passed)")
  lines[att$old] <- paste0(lines[att$old], "  (an older file is on disk: the new one has not downloaded)")
  message(sprintf("%d build-list PDF(s) whose current file is not on disk:\n%s", nrow(att),
                  paste(lines, collapse = "\n")))
  wanted <- sum(!att$stub)
  if (wanted) {
    if (!allow_missing) {
      stop(wanted, " of them Zotero expects: let Zotero finish syncing, then run it again. ",
           "ALLOW_MISSING_FILES=TRUE goes on without them.", call. = FALSE)
    }
    message("ALLOW_MISSING_FILES=TRUE: going on. An absent file is not read (a new one is not added to the store, and ",
            "an update keeps a document it already holds); an older file on disk is read as it is.")
  }
  invisible(att)
}
