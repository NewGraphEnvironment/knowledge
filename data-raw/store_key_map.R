# data-raw/store_key_map.R
# ---------------------------------------------------------------------------
# Join each document of fraser to its Zotero item, report id and watershed group, and write data/zotero_key_map.csv,
# one row per store document (#338, #374). 0154 reads the map's report ids and groups, so it runs from the store and
# tracked files with no Zotero on the machine, and 0156 reads its twin verdicts.
#
# A store is cred-built when it holds cred's item record (`cred_items`) or any document under
# `/storage/<8-character key>/`, decided from the origin's path and never from its file name (a cred document can carry
# a harvest-shaped attachment name, `BOWR__<id>.pdf`). Its documents are read from that record (#14): one row per
# `origin_id` (`storage/<attachment key>/<file>`), joined `cred_item` to the record's `item_key`, and the script stops
# unless the documents and the record match one to one (cred writes the record inside a handler that only warns, so a
# store can hold documents and no record). Any other store is a harvest store, joined by what each name carries:
#   harvest     `<EXTENT>__<reportId>.pdf`: the group's parent items carrying that report id, in either form the
#               library uses (`EcoCat reportId: N`, `EcoCat reportId N; extent X`, `reportId=N`, in Extra or url).
#               One parent: that one. Several: the one in the extent's collection (0153's COLLECTIONS) holding a
#               stored file, when exactly one does; else `ambiguous`, with every parent's key in `item_key`.
#   zotero-key  `<attachment key>.pdf` (an earlier build downloaded PDFs by attachment key): the attachment's parent
#               item, when that item is live, and its report id (either form).
#   filename    any other name: LISTED below, by store and file name, each entry a citation key checked against the
#               group library (exactly one live item, holding a PDF; its title is printed). An entry is added only
#               once the document has been identified from its text, or, for a store document with no text, from a
#               name that only one item fits.
# A document that joins nothing is a `none` row, printed. Every item is resolved inside the group, never across the
# whole database (citation keys are not unique across libraries).
#
# A document's watershed group (decisions 2 and 3 of #374): for a cred document, the extent collections (0153's
# COLLECTIONS) holding its item, sorted and joined by `;` for an item in several, else the region's code (the extent
# collections' parent, `regions/fraser`, read as `fraser`) for an item in that collection alone, else blank; for a
# harvest document, its name's extent as written; blank for any other. On a harvest store the script also reads each
# joined harvest document's group from its item's collections and stops when a name's extent is an extent code the
# item's collections lack, then prints what the collections give each name whose extent is not one (`fraser`, `FRAS`).
#
# A non-harvest document whose report id a harvest document of the same store carries has a `twin`, compared by text
# (decision 1 of #358): `twin_same` is TRUE when at least 95 % of each document's 5-word shingles occur in the other,
# FALSE when both hold text and do not, and NA when either holds none, so text cannot tell. 0156 drops only a TRUE row.
#
# COLUMNS store, store_md5 (the md5 of the store file the row was read from: 0154 and 0156 refuse a store whose md5
#         differs, since the map's file names and twin verdicts describe that copy only), file (the document's key:
#         cred's origin_id for a cred document, else its base name), origin_kind (cred, harvest, zotero-key,
#         filename), item_key, citation_key, report_id, watershed_group_code, join (cred_item, report_id,
#         attachment_key, listed, ambiguous, none), twin, twin_same
# INPUT   data/rag/<store>.duckdb for each store STORES= names (default fraser; RAG_DIR= to read them elsewhere, opened
#         read-only), ~/Zotero/zotero.sqlite through cred's crd_zot_snapshot() (cred >= 0.13.0),
#         scripts/0153-reports-to-zotero.py (its COLLECTIONS)
# OUTPUT  data/zotero_key_map.csv, rewritten (OUT= to write it elsewhere); the none, ambiguous and twin rows and the
#         harvest group check on stdout
# RUN     Rscript data-raw/store_key_map.R   (from the repo root, with this script committed; rerun after any build,
#         update or ingest of fraser, before 0154 and 0156)
# ---------------------------------------------------------------------------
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
RE_HARVEST <- "^([A-Za-z]+)__([0-9]+)[.]pdf$"
RE_KEY <- "^[A-Z0-9]{8}[.]pdf$"
RE_RID <- "reportId[=:]?\\s*([0-9]+)"

# store/file -> citation key, for documents named by file name; how each was identified is in the comment. None since
# pine was rebuilt through cred (#375), which records its items; fraser's 0.pdf went with #373's dedup.
LISTED <- character()

# 0153's extent collections, read from its source so there is one copy
src153 <- readLines("scripts/0153-reports-to-zotero.py")
blk <- paste(src153[seq(grep("^COLLECTIONS = \\{", src153), grep("^\\}", src153)[1])], collapse = " ")
cm <- regmatches(blk, gregexpr('"([A-Z]+)": "([A-Z0-9]{8})"', blk))[[1]]
COLLECTIONS <- setNames(sub('.*: "([A-Z0-9]{8})"', "\\1", cm), sub('"([A-Z]+)".*', "\\1", cm))
stopifnot("no collections read from 0153" = length(COLLECTIONS) > 0)

# ---- the stores -----------------------------------------------------------------------------
docs <- bind_rows(lapply(stores, function(s) {
  f <- file.path(rag_dir, paste0(s, ".duckdb"))
  if (!file.exists(f)) stop("store not found: ", f, "; pull it with cred::crd_store_connect(\"", s, "\") or set RAG_DIR")
  md5 <- unname(tools::md5sum(f))
  cat(s, "md5", md5, "\n")
  con <- dbConnect(duckdb::duckdb(), f, read_only = TRUE)
  on.exit(dbDisconnect(con, shutdown = TRUE))
  d <- dbGetQuery(con, "SELECT origin, text FROM documents")
  has_rec <- "cred_items" %in% dbListTables(con)
  if (has_rec || any(grepl(RE_STORAGE, d$origin))) {
    rec <- if (has_rec) dbGetQuery(con, "SELECT origin_id, item_key FROM cred_items") else
      data.frame(origin_id = character(), item_key = character())
    id <- ifelse(grepl(RE_STORAGE, d$origin), sub(RE_STORAGE, "\\1", d$origin), NA_character_)
    if (anyNA(id) || anyDuplicated(id) || anyDuplicated(rec$origin_id) || !setequal(id, rec$origin_id)) {
      stop(s, " is cred-built and its documents and item record (cred_items) do not match one to one: ",
           sum(is.na(id)), " documents outside storage/, ", length(setdiff(id[!is.na(id)], rec$origin_id)),
           " with no record, ", length(setdiff(rec$origin_id, id)), " records with no document; rebuild it")
    }
    return(tibble(store = s, store_md5 = md5, file = id, text = d$text, origin_kind = "cred",
                  rec_item = rec$item_key[match(id, rec$origin_id)]))
  }
  tibble(store = s, store_md5 = md5, file = basename(d$origin), text = d$text, origin_kind = NA_character_,
         rec_item = NA_character_)
}))
if (anyDuplicated(docs[c("store", "file")])) stop("a store holds two documents of one key")
docs <- docs |>
  mutate(origin_kind = case_when(!is.na(origin_kind) ~ origin_kind, grepl(RE_HARVEST, file) ~ "harvest",
                                 grepl(RE_KEY, file) ~ "zotero-key", TRUE ~ "filename"),
         name_rid = ifelse(origin_kind == "harvest", sub(RE_HARVEST, "\\2", file), NA_character_),
         name_extent = ifelse(origin_kind == "harvest", sub(RE_HARVEST, "\\1", file), NA_character_),
         extent = toupper(name_extent))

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
  WHERE i.libraryID = ? AND f.fieldName IN ('extra', 'url', 'citationKey', 'title')", params = list(lib))
# every attachment, with whether it and its file are live, for the attachment-key join and the stored-file test
atts <- dbGetQuery(con, "
  SELECT a.key AS att_key, ia.parentItemID AS itemID, ia.contentType, ia.storageHash,
         (x.itemID IS NOT NULL) AS deleted
  FROM itemAttachments ia JOIN items a ON a.itemID = ia.itemID
  LEFT JOIN deletedItems x ON x.itemID = a.itemID
  WHERE a.libraryID = ?", params = list(lib))
coll_items <- dbGetQuery(con, "
  SELECT c.key AS coll, ci.itemID FROM collectionItems ci JOIN collections c ON c.collectionID = ci.collectionID
  LEFT JOIN deletedCollections dc ON dc.collectionID = c.collectionID
  WHERE c.libraryID = ? AND dc.collectionID IS NULL", params = list(lib))
# the region the extent collections sit in (regions/fraser): one parent, whose name is the region's code
region <- dbGetQuery(con, sprintf("
  SELECT DISTINCT p.key, p.collectionName FROM collections c JOIN collections p ON p.collectionID = c.parentCollectionID
  WHERE c.libraryID = ? AND c.key IN ('%s')", paste(COLLECTIONS, collapse = "','")), params = list(lib))
dbDisconnect(con)
if (nrow(region) != 1) stop("0153's extent collections sit in ", nrow(region), " parent collections, not one")
REGION <- setNames(region$key, tolower(region$collectionName))
cat("region", names(REGION), REGION, "\n")
unlink(dirname(snap), recursive = TRUE)   # on.exit() does nothing at a script's top level

field <- function(ids, name) {
  f <- fields[fields$fieldName == name, ]
  f$value[match(ids, f$itemID)]
}
parents$citation_key <- field(parents$itemID, "citationKey")
parents$title <- field(parents$itemID, "title")
blob <- paste(coalesce(field(parents$itemID, "extra"), ""), coalesce(field(parents$itemID, "url"), ""))
rid_hits <- regmatches(blob, gregexpr(RE_RID, blob))
parents$rids <- vapply(rid_hits, function(h) paste(sort(unique(sub(RE_RID, "\\1", h)), method = "radix"),
                                                   collapse = ";"), "")
live_file <- atts[!atts$deleted & !is.na(atts$storageHash) & !is.na(atts$itemID), ]
parents$holds_file <- parents$itemID %in% live_file$itemID
parents$holds_pdf <- parents$itemID %in% live_file$itemID[live_file$contentType == "application/pdf"]
rid_long <- parents[nzchar(parents$rids), c("itemID", "key", "citation_key", "holds_file", "rids")] |>
  tidyr::separate_rows(rids, sep = ";") |> rename(rid = rids)

one_rid <- function(r, what) {
  if (is.na(r) || !nzchar(r)) return(NA_character_)
  if (grepl(";", r)) stop(what, " carries more than one report id: ", r)
  r
}

# an item's watershed group from its collections: its extent codes, else the region's for an item in the region alone
coll_group <- function(key) {
  id <- parents$itemID[match(key, parents$key)]
  cl <- coll_items$coll[coll_items$itemID == id]
  ext <- sort(names(COLLECTIONS)[COLLECTIONS %in% cl], method = "radix")
  if (length(ext)) return(paste(ext, collapse = ";"))
  if (REGION %in% cl) names(REGION) else NA_character_
}

# ---- the join -------------------------------------------------------------------------------
join_one <- function(store, file, kind, name_rid, extent, rec_item) {
  out <- list(item_key = NA_character_, citation_key = NA_character_, report_id = name_rid, join = "none")
  if (kind == "cred") {
    p <- parents[parents$key == rec_item, ]
    if (nrow(p) != 1) stop(store, "/", file, ": its recorded item ", rec_item, " is not one live group item")
    out[c("item_key", "citation_key", "report_id", "join")] <-
      list(p$key, p$citation_key, one_rid(p$rids, p$key), "cred_item")
  } else if (kind == "harvest") {
    p <- rid_long[rid_long$rid == name_rid, ]
    if (nrow(p) > 1) {
      cl <- COLLECTIONS[extent]
      pick <- if (is.na(cl)) p[0, ] else p[p$holds_file & p$itemID %in% coll_items$itemID[coll_items$coll == cl], ]
      if (nrow(pick) == 1) p <- pick
    }
    if (nrow(p) == 1) {
      out[c("item_key", "citation_key", "join")] <- list(p$key, p$citation_key, "report_id")
    } else if (nrow(p) > 1) {
      out[c("item_key", "join")] <- list(paste(sort(p$key, method = "radix"), collapse = ";"), "ambiguous")
    }
  } else if (kind == "zotero-key") {
    a <- atts[atts$att_key == sub("[.]pdf$", "", file), ]
    p <- parents[parents$itemID %in% a$itemID, ]
    if (nrow(p) == 1) {
      out[c("item_key", "citation_key", "report_id", "join")] <-
        list(p$key, p$citation_key, one_rid(p$rids, p$key), "attachment_key")
    }
  } else {
    ck <- LISTED[paste0(store, "/", file)]
    if (!is.na(ck)) {
      p <- parents[!is.na(parents$citation_key) & parents$citation_key == ck, ]
      if (nrow(p) != 1 || !p$holds_pdf) {
        stop("listed key ", ck, " for ", store, "/", file, " names ", nrow(p), " live group item(s)",
             if (nrow(p) == 1) " holding no PDF")
      }
      cat("listed", store, "/", file, "->", ck, p$key, ":", substr(p$title, 1, 90), "\n")
      out[c("item_key", "citation_key", "report_id", "join")] <- list(p$key, ck, one_rid(p$rids, p$key), "listed")
    }
  }
  out
}
unused <- setdiff(names(LISTED), paste0(docs$store, "/", docs$file))
if (length(unused)) stop("listed but in no store: ", paste(unused, collapse = ", "))
j <- bind_rows(lapply(seq_len(nrow(docs)), function(i) {
  as_tibble(join_one(docs$store[i], docs$file[i], docs$origin_kind[i], docs$name_rid[i], docs$extent[i],
                     docs$rec_item[i]))
}))
map <- bind_cols(docs, j)
map$watershed_group_code <- case_when(
  map$origin_kind == "cred" ~ vapply(map$item_key, coll_group, ""),
  map$origin_kind == "harvest" ~ map$name_extent,
  TRUE ~ NA_character_)

# ---- the harvest group check: a name's extent against its item's collections, before a cred build reads the latter ----
hv <- map[map$origin_kind == "harvest" & !is.na(map$item_key) & map$join == "report_id", ]
hv$coll <- vapply(hv$item_key, coll_group, "")
ext_name <- hv$extent %in% names(COLLECTIONS)
bad <- hv[ext_name & !mapply(function(e, c) e %in% strsplit(c, ";")[[1]], hv$extent, coalesce(hv$coll, "")), ]
if (nrow(bad)) {
  print(as.data.frame(bad[c("store", "file", "item_key", "coll")]), row.names = FALSE)
  stop(nrow(bad), " harvest documents name an extent their item's collections lack")
}
cat("\nharvest group check:", sum(ext_name), "documents named by an extent code, each in that extent's collection;",
    sum(!ext_name), "named otherwise, read from their items' collections:\n")
print(as.data.frame(count(hv[!ext_name, ], name_extent, coll)), row.names = FALSE)

# ---- twins: a non-harvest document whose report id a harvest document of its store carries ------------
shingles <- function(x, k = 5L) {
  w <- tolower(unlist(strsplit(x, "[^A-Za-z0-9]+")))
  w <- w[nzchar(w)]
  if (length(w) < k) return(character())
  unique(vapply(seq_len(length(w) - k + 1L), function(i) paste(w[i:(i + k - 1L)], collapse = " "), ""))
}
harv <- map[map$origin_kind == "harvest", c("store", "file", "report_id", "text")]
map$twin <- NA_character_
map$twin_same <- NA
for (i in which(map$origin_kind != "harvest" & !is.na(map$report_id))) {
  tw <- harv[harv$store == map$store[i] & harv$report_id == map$report_id[i], ]
  if (!nrow(tw)) next
  if (nrow(tw) > 1) stop(map$store[i], " holds ", nrow(tw), " harvest documents of report ", map$report_id[i])
  map$twin[i] <- tw$file
  a <- shingles(map$text[i])
  b <- shingles(tw$text)
  if (length(a) && length(b)) map$twin_same[i] <- mean(a %in% b) >= 0.95 && mean(b %in% a) >= 0.95
}

out <- map |>
  select(store, store_md5, file, origin_kind, item_key, citation_key, report_id, watershed_group_code, join, twin,
         twin_same)
out <- out[order(match(out$store, stores), out$file, method = "radix"), ]
write_csv(out, out_path, na = "")

cat("\nwrote", out_path, ":", nrow(out), "rows\n")
print(as.data.frame(count(out, store, origin_kind, join)), row.names = FALSE)
cat("\ngroups:\n")
print(as.data.frame(count(out, store, origin_kind, watershed_group_code)), row.names = FALSE)
cat("\nambiguous:\n")
print(as.data.frame(filter(out, join == "ambiguous") |> select(store, file, report_id, item_key)), row.names = FALSE)
cat("\nnone (joined to no item):\n")
print(as.data.frame(filter(out, join == "none") |> select(store, file, origin_kind, report_id)), row.names = FALSE)
cat("\ntwins:\n")
print(as.data.frame(filter(out, !is.na(twin)) |> select(store, file, report_id, twin, twin_same)), row.names = FALSE)
