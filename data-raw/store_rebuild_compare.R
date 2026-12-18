# data-raw/store_rebuild_compare.R
# ---------------------------------------------------------------------------
# Compare fraser rebuilt through cred with the harvest store it replaces (#374), document by document, before the
# rebuilt store is pushed. Its output is the run's log.
#
# Each harvest document is paired with the rebuilt documents of its item: a key-named one (`<attachment key>.pdf`) with
# the rebuilt document of that attachment, exactly; a harvest-named one (`<EXTENT>__<reportId>.pdf`) with the rebuilt
# document of its item whose text holds the largest share of the harvest document's 5-word shingles (the overlap, as
# #382 measured `peace`'s pairs: 0.28 to 1.00, median 0.90, for copies of one attachment read by two readers). It
# prints:
#   - the counts of both stores, by document and item;
#   - every pair under 0.5 overlap, to be explained in the run's record;
#   - every harvest document with no rebuilt counterpart, and every harvest item with no rebuilt document, each read
#     against the textless documents (no text in the harvest store) and the skipped set;
#   - every rebuilt document in one of three classes: paired with a harvest document, another PDF of an item the
#     harvest store held, or an item it never held;
#   - the skipped set: the build list's live PDFs that the rebuilt store's item record lacks, with item and citation
#     keys (cred names them only in one warning, which R cuts).
# The build list is 0153's extent collections (COLLECTIONS) and their one parent, the region (`regions/fraser`), as
# 0150 built it.
#
# INPUT   data/rag/fraser_harvest.duckdb (the harvest store, as pulled before the rebuild) and data/rag/fraser.duckdb
#         (rebuilt, with cred's item record), RAG_DIR= to read them elsewhere, both opened read-only;
#         data/zotero_key_map.csv as written from the harvest store (no `ambiguous` or `none` row, store_md5 the
#         harvest copy's md5: run this from a commit before the map is rewritten from the rebuilt store);
#         ~/Zotero/zotero.sqlite through cred's crd_zot_snapshot(); scripts/0153-reports-to-zotero.py (COLLECTIONS)
# OUTPUT  stdout only
# RUN     Rscript data-raw/store_rebuild_compare.R > scripts/logs/rag/<yyyymmdd>_0150_374_compare_fraser.txt
# ---------------------------------------------------------------------------
suppressMessages({library(DBI); library(dplyr); library(readr)})

rag_dir <- Sys.getenv("RAG_DIR", file.path("data", "rag"))
group_id <- as.integer(Sys.getenv("GROUP_ID", "4733734"))
f_old <- file.path(rag_dir, "fraser_harvest.duckdb")
f_new <- file.path(rag_dir, "fraser.duckdb")
for (f in c(f_old, f_new)) if (!file.exists(f)) stop("store not found: ", f)
RE_STORAGE <- "^.*/(storage/[A-Z0-9]{8}/[^/]+)$"
LOW <- 0.5

# share of a's 5-word shingles that occur in b (NA when a has none), the words split on runs outside A-Z, a-z and 0-9
shingles <- function(x, k = 5L) {
  w <- tolower(unlist(strsplit(x, "[^A-Za-z0-9]+")))
  w <- w[nzchar(w)]
  n <- length(w) - k + 1L
  if (n < 1L) return(character())
  unique(do.call(paste, lapply(seq_len(k) - 1L, function(o) w[seq_len(n) + o])))
}
overlap <- function(a, b) if (length(a)) mean(a %in% b) else NA_real_

read_store <- function(f) {
  con <- dbConnect(duckdb::duckdb(), f, read_only = TRUE)
  on.exit(dbDisconnect(con, shutdown = TRUE))
  d <- dbGetQuery(con, "SELECT origin, text FROM documents")
  rec <- if ("cred_items" %in% dbListTables(con)) {
    dbGetQuery(con, "SELECT origin_id, item_key, attachment_key FROM cred_items")
  } else NULL
  list(docs = d, rec = rec)
}

# ---- the harvest store and its map --------------------------------------------------------------
old <- read_store(f_old)
if (!is.null(old$rec)) stop(f_old, " holds cred's item record: it is not the harvest store")
km <- read_csv(file.path("data", "zotero_key_map.csv"), col_types = cols(.default = "c")) |> filter(store == "fraser")
md5_old <- unname(tools::md5sum(f_old))
if (!identical(unique(km$store_md5), md5_old)) {
  stop("data/zotero_key_map.csv was not written from ", f_old, " (md5 ", md5_old, "): run this from a commit whose ",
       "map is the harvest store's")
}
if (any(km$join %in% c("ambiguous", "none"))) stop("the key map holds ambiguous or none rows")
o <- tibble(file = basename(old$docs$origin), text = old$docs$text) |>
  left_join(select(km, file, origin_kind, item_key, report_id), by = "file")
if (anyNA(o$item_key) || nrow(o) != nrow(km)) stop("the key map and the harvest store do not hold the same documents")
o$chars <- nchar(o$text)
o$sh <- lapply(o$text, shingles)

# ---- the rebuilt store ------------------------------------------------------------------------
new <- read_store(f_new)
if (is.null(new$rec)) stop(f_new, " holds no cred item record (cred_items): it is not cred-built")
id <- ifelse(grepl(RE_STORAGE, new$docs$origin), sub(RE_STORAGE, "\\1", new$docs$origin), NA_character_)
if (anyNA(id) || anyDuplicated(id) || !setequal(id, new$rec$origin_id)) {
  stop(f_new, ": documents and item record do not match one to one")
}
n <- tibble(origin_id = id, text = new$docs$text) |> left_join(new$rec, by = "origin_id")
n$chars <- nchar(n$text)
n$sh <- lapply(n$text, shingles)

# ---- the build list, from the Zotero snapshot -----------------------------------------------------
src153 <- readLines("scripts/0153-reports-to-zotero.py")
blk <- paste(src153[seq(grep("^COLLECTIONS = \\{", src153), grep("^\\}", src153)[1])], collapse = " ")
COLLECTIONS <- sub('.*: "([A-Z0-9]{8})"', "\\1", regmatches(blk, gregexpr('"[A-Z]+": "[A-Z0-9]{8}"', blk))[[1]])
stopifnot("no collections read from 0153" = length(COLLECTIONS) > 0)
snap <- cred::crd_zot_snapshot("~/Zotero", tries = 6)
con <- dbConnect(RSQLite::SQLite(), snap, flags = RSQLite::SQLITE_RO)
lib <- dbGetQuery(con, "SELECT libraryID FROM groups WHERE groupID = ?", params = list(group_id))$libraryID
if (length(lib) != 1) stop("Zotero group ", group_id, " is not in this Zotero database")
region <- dbGetQuery(con, sprintf("
  SELECT DISTINCT p.key FROM collections c JOIN collections p ON p.collectionID = c.parentCollectionID
  WHERE c.libraryID = ? AND c.key IN ('%s')", paste(COLLECTIONS, collapse = "','")), params = list(lib))$key
if (length(region) != 1) stop("0153's extent collections sit in ", length(region), " parents, not one")
build <- dbGetQuery(con, sprintf("
  SELECT DISTINCT i.key AS item_key, a.key AS attachment_key, ia.path, ck.value AS citation_key
  FROM collectionItems ci JOIN collections c ON c.collectionID = ci.collectionID
  JOIN items i ON i.itemID = ci.itemID LEFT JOIN deletedItems xi ON xi.itemID = i.itemID
  JOIN itemAttachments ia ON ia.parentItemID = i.itemID JOIN items a ON a.itemID = ia.itemID
  LEFT JOIN deletedItems xa ON xa.itemID = a.itemID
  LEFT JOIN (SELECT d.itemID, v.value FROM itemData d JOIN itemDataValues v ON v.valueID = d.valueID
             JOIN fields f ON f.fieldID = d.fieldID WHERE f.fieldName = 'citationKey') ck ON ck.itemID = i.itemID
  WHERE c.libraryID = ? AND c.key IN ('%s') AND xi.itemID IS NULL AND xa.itemID IS NULL
    AND ia.contentType = 'application/pdf'", paste(c(region, COLLECTIONS), collapse = "','")), params = list(lib))
dbDisconnect(con)
unlink(dirname(snap), recursive = TRUE)
build$origin_id <- paste0("storage/", build$attachment_key, "/", sub("^storage:", "", build$path))
skipped <- build[!build$origin_id %in% n$origin_id, ]

# ---- pairs --------------------------------------------------------------------------------------
o$match <- NA_character_
o$overlap <- NA_real_
for (i in seq_len(nrow(o))) {
  cand <- if (o$origin_kind[i] == "zotero-key") which(n$attachment_key == sub("[.]pdf$", "", o$file[i])) else
    which(n$item_key == o$item_key[i])
  if (!length(cand)) next
  ov <- vapply(cand, function(j) overlap(o$sh[[i]], n$sh[[j]]), 0)
  best <- if (all(is.na(ov))) 1L else which.max(ov)
  o$match[i] <- n$origin_id[cand[best]]
  o$overlap[i] <- ov[best]
}
o$textless <- o$chars == 0
n$class <- ifelse(n$origin_id %in% o$match, "paired",
                  ifelse(n$item_key %in% o$item_key, "another PDF of a held item", "an item fraser never held"))

# ---- report ---------------------------------------------------------------------------------------
cat("harvest store:", nrow(o), "documents,", n_distinct(o$item_key), "items,", sum(o$textless), "without text; md5",
    md5_old, "\n")
cat("rebuilt store:", nrow(n), "documents,", n_distinct(n$item_key), "items,", sum(n$chars == 0), "without text; md5",
    unname(tools::md5sum(f_new)), "\n")
cat("build list:", nrow(build), "live PDFs of", n_distinct(build$item_key), "items; skipped (no record in the rebuilt",
    "store):", nrow(skipped), "\n")

pr <- o[!is.na(o$overlap), ]
cat("\nharvest documents paired:", sum(!is.na(o$match)), "of", nrow(o), "; with text on both sides", nrow(pr),
    "; overlap median", round(stats::median(pr$overlap), 2), "range", round(min(pr$overlap), 2), "to",
    round(max(pr$overlap), 2), "\n")
cat("\npairs under", LOW, "overlap (", sum(pr$overlap < LOW), "):\n")
low <- pr[pr$overlap < LOW, ]
low$new_chars <- n$chars[match(low$match, n$origin_id)]
print(as.data.frame(low[order(low$overlap), c("file", "item_key", "match", "overlap", "chars", "new_chars")]),
      row.names = FALSE)
cat("\npaired with no text on one side (", sum(!is.na(o$match) & is.na(o$overlap)), "):\n")
nt <- o[!is.na(o$match) & is.na(o$overlap), ]
nt$new_chars <- n$chars[match(nt$match, n$origin_id)]
print(as.data.frame(nt[c("file", "item_key", "match", "chars", "new_chars")]), row.names = FALSE)

cat("\nharvest documents with no rebuilt counterpart (", sum(is.na(o$match)), "):\n")
lost <- o[is.na(o$match), ]
lost$item_skipped <- lost$item_key %in% skipped$item_key
print(as.data.frame(lost[c("file", "item_key", "origin_kind", "chars", "textless", "item_skipped")]), row.names = FALSE)
gone <- setdiff(o$item_key, n$item_key)
why <- vapply(gone, function(k) {
  if (all(o$textless[o$item_key == k])) "all its harvest documents textless" else
    if (k %in% skipped$item_key) "its PDF in the skipped set" else "UNEXPLAINED"
}, "")
cat("\nharvest items with no rebuilt document (", length(gone), "):", if (!length(gone)) "none", "\n")
if (length(gone)) print(data.frame(item_key = gone, reason = unname(why)), row.names = FALSE)
cat("unexplained:", sum(why == "UNEXPLAINED"), "\n")

cat("\nrebuilt documents by class:\n")
print(as.data.frame(count(n, class)), row.names = FALSE)
cat("\nrebuilt documents not paired:\n")
print(as.data.frame(n[n$class != "paired", c("origin_id", "item_key", "class", "chars")] |> arrange(class, item_key)),
      row.names = FALSE)

cat("\nskipped set (the build list's live PDFs the rebuilt store's record lacks; cred skips a PDF it reads no text",
    "from):\n")
skipped$held <- skipped$item_key %in% o$item_key
skipped$harvest_chars <- vapply(skipped$item_key, function(k) {
  if (k %in% o$item_key) as.integer(sum(o$chars[o$item_key == k])) else NA_integer_
}, 0L)
print(as.data.frame(skipped[order(skipped$item_key), c("item_key", "citation_key", "origin_id", "held",
                                                       "harvest_chars")]), row.names = FALSE)
