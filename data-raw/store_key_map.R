# data-raw/store_key_map.R
# ---------------------------------------------------------------------------
# Give each document of fraser its Zotero item, report id and watershed group, and write data/zotero_key_map.csv, one
# row per store document (#338, #374). 0154 reads the map's report ids and groups, so it runs from the store and
# tracked files with no Zotero on the machine.
#
# fraser is cred-built (0150, #374): cred records each document's parent item in the store (`cred_items`, #14), keyed by
# `origin_id` (`storage/<attachment key>/<file>`). A store is read from that record, one row per `origin_id`, joined
# `cred_item` to the record's `item_key` (never re-derived from the attachment, which a `replace` changes), and the
# script stops unless the store's documents and the record match one to one (cred writes the record inside a handler
# that only warns, so a store can hold documents and no record). A store holding no record and no document under
# `/storage/<8-character key>/` is not cred-built and is refused. The citation key and report id are the item's, read
# from the group library (the report id in either form the library uses: `EcoCat reportId: N`, `EcoCat reportId N;
# extent X`, `reportId=N`, in Extra or url). Every item is resolved inside the group, never across the whole database
# (citation keys are not unique across libraries).
#
# A document's watershed group (decisions 2 and 3 of #374) is the extent collections (0153's COLLECTIONS) holding its
# item, sorted and joined by `;` for an item in several, else the region's code (the extent collections' one parent,
# `regions/fraser`, read as `fraser`) for an item in it and in none of the extent collections, whatever else holds
# the item, else blank.
#
# COLUMNS store, store_md5 (the md5 of the store file the row was read from: 0154 refuses a store whose md5 differs,
#         since the map describes that copy only), file (cred's origin_id), origin_kind (cred), item_key, citation_key,
#         report_id, watershed_group_code, join (cred_item)
# INPUT   data/rag/<store>.duckdb for each store STORES= names (default fraser; RAG_DIR= to read them elsewhere, opened
#         read-only), ~/Zotero/zotero.sqlite through cred's crd_zot_snapshot() (cred >= 0.13.0),
#         scripts/0153-reports-to-zotero.py (its COLLECTIONS)
# OUTPUT  data/zotero_key_map.csv, rewritten (OUT= to write it elsewhere); the counts by group on stdout
# RUN     Rscript data-raw/store_key_map.R   (from the repo root, with this script committed; rerun after any build or
#         update of fraser, before 0154). LOG=scripts/logs/rag/<yyyymmdd>_<name>.txt writes the run's log, sanitized
#         (R/run_ledger.R, #419); a log piped by hand is not.
# ---------------------------------------------------------------------------
source(file.path("R", "run_ledger.R"))
.knw_log_relaunch()   # with LOG=, runs this script again and writes its output, sanitized, to LOG
suppressMessages({library(DBI); library(dplyr); library(readr)})

dirty <- system2("git", c("status", "--porcelain", "--", "data-raw/store_key_map.R"), stdout = TRUE)
if (!is.null(attr(dirty, "status"))) stop("git status failed")
if (length(dirty)) stop("commit data-raw/store_key_map.R first, so the map is the code that wrote it")
if (utils::packageVersion("cred") < "0.13.0") {
  stop("store_key_map.R needs cred >= 0.13.0, the floor 0150 holds, not ", utils::packageVersion("cred"),
       ": pak::pak(\"NewGraphEnvironment/cred\")")
}

rag_dir <- Sys.getenv("RAG_DIR", file.path("data", "rag"))
group_id <- as.integer(Sys.getenv("GROUP_ID", "4733734"))
stores <- strsplit(Sys.getenv("STORES", "fraser"), ",")[[1]]
out_path <- Sys.getenv("OUT", file.path("data", "zotero_key_map.csv"))
RE_STORAGE <- "^.*/(storage/[A-Z0-9]{8}/[^/]+)$"
RE_RID <- "reportId[=:]?\\s*([0-9]+)"

# 0153's extent collections, read from its source so there is one copy
src153 <- readLines("scripts/0153-reports-to-zotero.py")
blk <- paste(src153[seq(grep("^COLLECTIONS = \\{", src153), grep("^\\}", src153)[1])], collapse = " ")
cm <- regmatches(blk, gregexpr('"([A-Z]+)": "([A-Z0-9]{8})"', blk))[[1]]
COLLECTIONS <- setNames(sub('.*: "([A-Z0-9]{8})"', "\\1", cm), sub('"([A-Z]+)".*', "\\1", cm))
stopifnot("no collections read from 0153" = length(COLLECTIONS) > 0)

# ---- the stores and their item records ------------------------------------------------------------
docs <- bind_rows(lapply(stores, function(s) {
  f <- file.path(rag_dir, paste0(s, ".duckdb"))
  if (!file.exists(f)) stop("store not found: ", f, "; pull it with cred::crd_store_connect(\"", s, "\") or set RAG_DIR")
  md5 <- unname(tools::md5sum(f))
  cat(s, "md5", md5, "\n")
  con <- dbConnect(duckdb::duckdb(), f, read_only = TRUE)
  on.exit(dbDisconnect(con, shutdown = TRUE))
  d <- dbGetQuery(con, "SELECT origin FROM documents")
  has_rec <- "cred_items" %in% dbListTables(con)
  if (!has_rec && !any(grepl(RE_STORAGE, d$origin))) stop(s, " is not cred-built: it holds no cred item record")
  rec <- if (has_rec) dbGetQuery(con, "SELECT origin_id, item_key FROM cred_items") else
    data.frame(origin_id = character(), item_key = character())
  id <- ifelse(grepl(RE_STORAGE, d$origin), sub(RE_STORAGE, "\\1", d$origin), NA_character_)
  if (anyNA(id) || anyDuplicated(id) || anyDuplicated(rec$origin_id) || !setequal(id, rec$origin_id)) {
    stop(s, " is cred-built and its documents and item record (cred_items) do not match one to one: ",
         sum(is.na(id)), " documents outside storage/, ", length(setdiff(id[!is.na(id)], rec$origin_id)),
         " with no record, ", length(setdiff(rec$origin_id, id)), " records with no document; rebuild it")
  }
  tibble(store = s, store_md5 = md5, file = id, rec_item = rec$item_key[match(id, rec$origin_id)])
}))

# ---- the group library, through cred's consistent copy (as 0150 and 0280 read it) -----------------
snap <- NULL
for (i in 1:6) {
  snap <- tryCatch(cred::crd_zot_snapshot("~/Zotero", tries = 6), cred_zot_snapshot_unstable = function(e) e)
  if (!inherits(snap, "cred_zot_snapshot_unstable")) break
  if (i == 6) stop(conditionMessage(snap), call. = FALSE)
  Sys.sleep(15)
}
con <- dbConnect(RSQLite::SQLite(), snap, flags = RSQLite::SQLITE_RO)
lib <- dbGetQuery(con, "SELECT libraryID FROM groups WHERE groupID = ?", params = list(group_id))$libraryID
if (length(lib) != 1) stop("Zotero group ", group_id, " is not in this Zotero database")
# live parent items (neither attachment nor note) and the fields the join reads
parents <- dbGetQuery(con, "
  SELECT i.itemID, i.key FROM items i
  LEFT JOIN deletedItems x ON x.itemID = i.itemID
  LEFT JOIN itemAttachments ia ON ia.itemID = i.itemID LEFT JOIN itemNotes n ON n.itemID = i.itemID
  WHERE i.libraryID = ? AND x.itemID IS NULL AND ia.itemID IS NULL AND n.itemID IS NULL", params = list(lib))
fields <- dbGetQuery(con, "
  SELECT id.itemID, f.fieldName, v.value FROM itemData id
  JOIN itemDataValues v ON v.valueID = id.valueID JOIN fields f ON f.fieldID = id.fieldID
  JOIN items i ON i.itemID = id.itemID
  WHERE i.libraryID = ? AND f.fieldName IN ('extra', 'url', 'citationKey')", params = list(lib))
coll_items <- dbGetQuery(con, "
  SELECT c.key AS coll, ci.itemID FROM collectionItems ci JOIN collections c ON c.collectionID = ci.collectionID
  LEFT JOIN deletedCollections dc ON dc.collectionID = c.collectionID
  WHERE c.libraryID = ? AND dc.collectionID IS NULL", params = list(lib))
# the region the extent collections sit in (regions/fraser): one parent, whose name is the region's code
region <- dbGetQuery(con, sprintf("
  SELECT DISTINCT p.key, p.collectionName FROM collections c JOIN collections p ON p.collectionID = c.parentCollectionID
  WHERE c.libraryID = ? AND c.key IN ('%s')", paste(COLLECTIONS, collapse = "','")), params = list(lib))
dbDisconnect(con)
unlink(dirname(snap), recursive = TRUE)   # on.exit() does nothing at a script's top level
if (nrow(region) != 1) stop("0153's extent collections sit in ", nrow(region), " parent collections, not one")
REGION <- setNames(region$key, tolower(region$collectionName))
cat("region", names(REGION), REGION, "\n")

field <- function(ids, name) {
  f <- fields[fields$fieldName == name, ]
  f$value[match(ids, f$itemID)]
}
parents$citation_key <- field(parents$itemID, "citationKey")
blob <- paste(coalesce(field(parents$itemID, "extra"), ""), coalesce(field(parents$itemID, "url"), ""))
rid_hits <- regmatches(blob, gregexpr(RE_RID, blob))
parents$rids <- vapply(rid_hits, function(h) paste(sort(unique(sub(RE_RID, "\\1", h)), method = "radix"),
                                                   collapse = ";"), "")

# ---- the join -------------------------------------------------------------------------------
# an item's watershed group from its collections: its extent codes, else the region's for an item in the region
coll_group <- function(id) {
  cl <- coll_items$coll[coll_items$itemID == id]
  ext <- sort(names(COLLECTIONS)[COLLECTIONS %in% cl], method = "radix")
  if (length(ext)) return(paste(ext, collapse = ";"))
  if (REGION %in% cl) names(REGION) else NA_character_
}
p <- parents[match(docs$rec_item, parents$key), ]
gone <- is.na(p$key)
if (any(gone)) {
  stop(sum(gone), " documents' recorded items are not live group items (", paste(head(docs$rec_item[gone], 3),
       collapse = ", "), "): rerun after Zotero has synced, or rebuild the store")
}
if (any(grepl(";", p$rids))) {
  stop("an item carries more than one report id: ", paste(unique(p$key[grepl(";", p$rids)]), collapse = ", "))
}
out <- tibble(store = docs$store, store_md5 = docs$store_md5, file = docs$file, origin_kind = "cred",
              item_key = p$key, citation_key = p$citation_key, report_id = na_if(p$rids, ""),
              watershed_group_code = vapply(p$itemID, coll_group, ""), join = "cred_item")
out <- out[order(match(out$store, stores), out$file, method = "radix"), ]
write_csv(out, out_path, na = "")

cat("\nwrote", out_path, ":", nrow(out), "rows,", n_distinct(out$item_key), "items\n")
cat("\nwith no report id:", sum(is.na(out$report_id)), "; with no group:", sum(is.na(out$watershed_group_code)), "\n")
cat("\ngroups:\n")
print(as.data.frame(count(out, store, watershed_group_code)), row.names = FALSE)
