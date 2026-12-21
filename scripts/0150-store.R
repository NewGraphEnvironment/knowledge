# scripts/0150-store.R
# ---------------------------------------------------------------------------
# Ragnar store build / query / push, through `cred`. Replaces the four scripts
# cred 0.3.0 superseded: 0150 (build from a PDF dir), 0151 (build from the
# Zotero Web API), 0155 (query) and 0157 (push/pull with log.json).
#
#   ACTION=build STORE=peace COLLECTIONS=TU9SEDAI                        Rscript scripts/0150-store.R
#   (COLLECTIONS takes names or 8-character Zotero keys, resolved in the NGE group
#    library only; GROUP_ID= for another group. An ambiguous name is refused.)
#   ACTION=update STORE=sturgeon COLLECTIONS=WEUFTSDC                      Rscript scripts/0150-store.R
#   (update brings an existing local store up to date with Zotero through cred's
#    crd_store_update(): new and changed PDFs are ingested, documents whose source no
#    longer resolves are dropped, the rest are kept unread. COLLECTIONS must be the
#    store's whole build list, as in scripts/README.md: a document outside it is dropped.
#    Pull the store first (ACTION=query VERIFY=TRUE). An update records the item of each kept
#    document but reads no page range for it; a build reads both.)
#   ACTION=query STORE=fraser QUERY="beaver dam culvert" TOPK=5           Rscript scripts/0150-store.R
#   (query opens an existing local store unverified; VERIFY=TRUE re-checks it
#    against the manifest and REPLACES it if the md5 differs. Set AWS_PROFILE
#    if your bucket credentials live under a named profile.)
#   ACTION=check STORE=coho                                               Rscript scripts/0150-store.R
#   (check compares each document's recorded Zotero item with the local Zotero now, through
#    cred's crd_store_check(): counts by status, then every row that is not "ok". A store built
#    before cred 0.13.0 reads not_recorded until it is rebuilt or updated.)
#   ACTION=push  STORE=peace                                              Rscript scripts/0150-store.R
#   (push prints a dry run, then uploads and merges the manifest with CONFIRM=TRUE.)
#
# build and update hold the PDF reader (R/pdf_reader.R, #447): with UV_CONSTRAINT unset they set it to
# scripts/uv_constraints.txt, and say so; a value the caller set is left as it is (research/pdf_reader.md).
#
# build and update first list the build-list PDFs whose current file is not on this machine, and stop on any Zotero
# expects there (R/zot_check_files.R, #440): let Zotero finish
# syncing and run it again. ALLOW_MISSING_FILES=TRUE goes on without them. ZOTERO_DIR=<dir> names another Zotero data
# directory than ~/Zotero for a build or update, which the check and cred both read.
#
# A log to be committed: add LOG=scripts/logs/rag/<yyyymmdd>_<name>.log to any of these. The script writes it itself,
# sanitized (the home directory as `~`, duckdb's tempdir notice dropped), and refuses a LOG that exists or output it
# cannot clean (R/run_ledger.R, #419). A log piped by hand is not sanitized.
#
# Every action needs cred >= 0.13.0, checked first: 0.13.0 records each document's Zotero item
# (parent key, library, attachment, version) and adds crd_store_check(); 0.12.0 brought the read
# of zotero.sqlite with its -wal (crd_zot_snapshot(), cred#45); 0.9.0's push prints only the
# pushed store's manifest entry (#290); 0.8.1's update compacts the store (cred#48); 0.5.0
# resolves a key inside one library (cred#40).
#
# What changed from 0151, and why it matters downstream:
#   - cred reads the LOCAL ~/Zotero/zotero.sqlite (read-only), not the Web API.
#     No API key, no `op`. The Zotero data dir must be synced on this machine.
#     A cred build, update or check reads a consistent copy of the file and its -wal whenever
#     the -wal holds commits (cred 0.12.0, cred#45, #127), and collection_keys() reads through
#     the same copy, so a build sees what Zotero has synced and not yet checkpointed. (The keys a
#     query names fall back to the live file, with a warning, when the copy is refused.)
#   - cred takes ONE collection or a vector of citation keys. The old build
#     unioned several collections, so `build` here resolves each named
#     collection to its citation keys and passes the union.
#   - A cred-built store is built from Better BibTeX citation keys and names each
#     document by its attachment path (storage/<attachment key>/<file>), not by
#     `<EXTENT>__<reportId>.pdf`; cred records the parent item, library and version beside
#     it (#14), which ACTION=check reads. It has no watershed-group attribution: for fraser,
#     cred-built from regions/fraser and its extent collections since #374 (pine and peace
#     since #375 and #376), data/zotero_key_map.csv, written by data-raw/store_key_map.R from
#     that record, gives each document its report id and the watershed group of the extent
#     collections its item sits in (fraser for an item in regions/fraser and none of them), which 0154 reads. Items with
#     no citation key or no PDF attachment are absent; build names each one
#     (a standalone PDF a keyed item of the build also holds is not listed, #122), and cred
#     skips a PDF it reads no text from, naming it only in a warning.
#     For fraser's rebuild, data-raw/store_rebuild_compare.R listed them (#374); #437 OCRed all but one, a vector map.
#   - The source of truth is s3://fresh-bc/rag/ (options(cred.store_source) in
#     .Rprofile). Pull with cred::crd_store_connect("<store>"); a local write
#     (a build or an update here) must be followed by ACTION=push, because
#     the next verified connect replaces an unpushed local file.
# ---------------------------------------------------------------------------
source(file.path("R", "run_ledger.R"))
source(file.path("R", "env_flag.R"))
source(file.path("R", "zot_check_files.R"))
source(file.path("R", "pdf_reader.R"))
.knw_log_relaunch()   # with LOG=, runs this script again and writes its output, sanitized, to LOG
suppressPackageStartupMessages(library(cred))

action <- match.arg(Sys.getenv("ACTION", "query"), c("build", "update", "query", "check", "push"))
# One floor for every action (see the header): below 0.13.0 a store carries no item record, and
# below 0.9.0 a push prints every repository's manifest entry into its log.
if (utils::packageVersion("cred") < "0.13.0") {
  stop("ACTION=", action, " needs cred >= 0.13.0, which records each document's Zotero item and reads ",
       "zotero.sqlite with its -wal (0.12.0), not ", utils::packageVersion("cred"),
       ": pak::pak(\"NewGraphEnvironment/cred\")")
}
store  <- Sys.getenv("STORE")
stopifnot("STORE=<name> is required" = nzchar(store))
store_path <- file.path("data", "rag", paste0(store, ".duckdb"))
dir.create(dirname(store_path), recursive = TRUE, showWarnings = FALSE)

# Citation keys of every item with a PDF attachment in the given collections,
# from the local Zotero database. Collections are resolved inside ONE library
# (the NGE group by default; GROUP_ID= to change it), by name or by their
# 8-character Zotero key. The same name appears in several libraries (a personal
# `habitat_modelling` beside the group's) and more than once in one library
# (`hydrology`, `salmon`), and IN (...) on the name would silently union them;
# an ambiguous name is refused and its keys are printed, so pass a key instead.
# Collections in the Zotero trash are not candidates.
collection_keys <- function(collections, zotero_dir = "~/Zotero",
                            group_id = Sys.getenv("GROUP_ID", "4733734"), allow_missing = FALSE) {
  db <- file.path(path.expand(zotero_dir), "zotero.sqlite")
  stopifnot("zotero.sqlite not found; sync Zotero on this machine" = file.exists(db))
  # cred's consistent copy of the file and its -wal, folded into one file (cred 0.12.0). It
  # refuses a try during which Zotero wrote; a sync can write for longer than its own tries,
  # so it is called up to 6 times, 15 s apart (0150's own copy tried 6 times, 15 s after each refusal).
  snap <- NULL
  for (i in 1:6) {
    snap <- tryCatch(crd_zot_snapshot(zotero_dir, tries = 6), cred_zot_snapshot_unstable = function(e) e)
    if (!inherits(snap, "cred_zot_snapshot_unstable")) break
    if (i == 6) stop(conditionMessage(snap), call. = FALSE)
    Sys.sleep(15)
  }
  on.exit(unlink(dirname(snap), recursive = TRUE), add = TRUE)
  con <- DBI::dbConnect(RSQLite::SQLite(), snap, flags = RSQLite::SQLITE_RO)
  on.exit(DBI::dbDisconnect(con), add = TRUE, after = FALSE)
  lib <- DBI::dbGetQuery(con, "SELECT libraryID FROM groups WHERE groupID = ?",
                         params = list(as.integer(group_id)))$libraryID
  if (length(lib) != 1) stop("Zotero group ", group_id, " is not in this Zotero database")
  colls <- DBI::dbGetQuery(con, "
    SELECT c.collectionID, c.key, c.collectionName, p.collectionName AS parent
    FROM collections c LEFT JOIN collections p ON p.collectionID = c.parentCollectionID
    LEFT JOIN deletedCollections dc ON dc.collectionID = c.collectionID
    WHERE c.libraryID = ? AND dc.collectionID IS NULL", params = list(lib))
  ids <- vapply(collections, function(x) {
    hit <- colls[colls$collectionName == x | colls$key == x, ]
    if (nrow(hit) == 0) stop("No collection named or keyed '", x, "' in group ", group_id)
    if (nrow(hit) > 1) stop("Collection '", x, "' is ambiguous in group ", group_id, ": ",
      paste(sprintf("%s (key %s, in %s)", hit$collectionName, hit$key,
                    ifelse(is.na(hit$parent), "top level", hit$parent)), collapse = "; "),
      "\n  Pass the key instead of the name.")
    hit$collectionID
  }, numeric(1))
  sql <- sprintf("
    SELECT DISTINCT ci.collectionID, idv.value AS citation_key
    FROM collectionItems ci
    JOIN items           i  ON i.itemID        = ci.itemID
    JOIN itemData        id ON id.itemID       = i.itemID
    JOIN itemDataValues idv ON id.valueID      = idv.valueID
    JOIN fields          f  ON id.fieldID      = f.fieldID
    JOIN itemAttachments ia ON ia.parentItemID = i.itemID
    LEFT JOIN deletedItems dd ON dd.itemID = i.itemID
    LEFT JOIN deletedItems da ON da.itemID = ia.itemID
    WHERE f.fieldName = 'citationKey'
      AND ia.contentType = 'application/pdf'
      AND dd.itemID IS NULL AND da.itemID IS NULL
      AND ci.collectionID IN (%s)", paste(ids, collapse = ", "))
  res <- DBI::dbGetQuery(con, sql)
  # Every live member the build leaves out, and why. cred is handed keys, so it never
  # sees a member with no key or no PDF; this is the only place they can be named. A
  # standalone PDF whose bytes a keyed item of this build also holds (0270 gives a standalone
  # a parent and leaves it in its collection) is covered, and is not listed.
  mem <- DBI::dbGetQuery(con, sprintf("
    SELECT DISTINCT i.itemID, i.key AS item_key, it.typeName AS item_type, sa.storageHash AS standalone_hash,
      (SELECT idv.value FROM itemData id JOIN itemDataValues idv ON idv.valueID = id.valueID
         JOIN fields f ON f.fieldID = id.fieldID
       WHERE id.itemID = i.itemID AND f.fieldName = 'citationKey') AS citation_key,
      (SELECT idv.value FROM itemData id JOIN itemDataValues idv ON idv.valueID = id.valueID
         JOIN fields f ON f.fieldID = id.fieldID
       WHERE id.itemID = i.itemID AND f.fieldName = 'title') AS title
    FROM collectionItems ci
    JOIN items      i  ON i.itemID      = ci.itemID
    JOIN itemTypes  it ON it.itemTypeID = i.itemTypeID
    LEFT JOIN itemAttachments sa ON sa.itemID = i.itemID AND sa.parentItemID IS NULL
    LEFT JOIN deletedItems    d  ON d.itemID  = i.itemID
    WHERE d.itemID IS NULL AND it.typeName <> 'note' AND ci.collectionID IN (%s)
    ORDER BY i.key", paste(ids, collapse = ", ")))
  # Only a keyed item this build ingests covers a standalone: one outside the named
  # collections holds the file but never reaches the store.
  held <- DBI::dbGetQuery(con, "
    SELECT DISTINCT ia.storageHash, idv.value AS citation_key
    FROM itemAttachments ia
    JOIN items     p  ON p.itemID  = ia.parentItemID
    JOIN itemData  id ON id.itemID = p.itemID
    JOIN fields    f  ON f.fieldID = id.fieldID AND f.fieldName = 'citationKey'
    JOIN itemDataValues idv ON idv.valueID = id.valueID
    LEFT JOIN deletedItems dp ON dp.itemID = p.itemID
    LEFT JOIN deletedItems da ON da.itemID = ia.itemID
    WHERE p.libraryID = ? AND ia.contentType = 'application/pdf' AND ia.storageHash IS NOT NULL
      AND dp.itemID IS NULL AND da.itemID IS NULL", params = list(lib))
  held <- held$storageHash[held$citation_key %in% res$citation_key]
  standalone <- mem$item_type == "attachment"
  why <- ifelse(standalone,
    ifelse(!is.na(mem$standalone_hash) & mem$standalone_hash %in% held, NA,
           "standalone attachment, no keyed item in this build holds its file"),
    ifelse(is.na(mem$citation_key), "no citation key",
           ifelse(mem$citation_key %in% res$citation_key, NA, "no live PDF")))
  out <- mem[!is.na(why), ]
  if (nrow(out)) message(sprintf("%d of %d members left out:\n%s", nrow(out), nrow(mem),
    paste(sprintf("  %s  %s  (%s)", out$item_key,
                  ifelse(is.na(out$citation_key), substr(out$title, 1, 60), out$citation_key),
                  why[!is.na(why)]), collapse = "\n")))
  missing <- collections[!ids %in% res$collectionID]
  if (length(missing)) stop("No keyed PDF items in collection(s): ", paste(missing, collapse = ", "))
  message(sprintf("%d keys across %d collections", length(unique(res$citation_key)), length(collections)))
  # Before cred reads any file.
  .knw_zot_check_files(con, unique(res$citation_key), lib, zotero_dir = zotero_dir, allow_missing = allow_missing)
  unique(res$citation_key)
}

if (action %in% c("build", "update")) {
  # Before anything is read: cred's ragnar workers inherit what is set here (R/pdf_reader.R, #447).
  .knw_pdf_reader_constraint()
  colls <- trimws(strsplit(Sys.getenv("COLLECTIONS"), ",")[[1]])
  stopifnot("COLLECTIONS=<name>[,<name>] is required for build and update" =
              length(colls) > 0 && all(nzchar(colls)))
  doc_origins <- function() {
    con <- DBI::dbConnect(duckdb::duckdb(), store_path, read_only = TRUE)
    on.exit(DBI::dbDisconnect(con, shutdown = TRUE))
    DBI::dbGetQuery(con, "SELECT DISTINCT origin FROM documents")$origin
  }
  # A rebuild over an existing store re-reads every PDF and skips any it finds no text in, which cred names
  # only in a warning R cuts at warning.length (1,000 characters); so a rebuild, like an update, lists what
  # it dropped from the store it replaced (#194).
  # A build replaces a file it cannot read (empty, not duckdb, no documents table), so an unreadable prior store
  # means nothing to compare, not a refusal; an update reads the store it changes, so there it still stops.
  before <- if (!file.exists(store_path)) {
    character(0)
  } else if (action == "update") {
    doc_origins()
  } else {
    tryCatch(doc_origins(), error = function(e) {
      message("The store being replaced cannot be read, so no dropped list follows: ", conditionMessage(e))
      character(0)
    })
  }
  if (action == "update") {
    if (!file.exists(store_path)) {
      stop(store_path, " is not here to update: pull it first with ACTION=query STORE=", store, " VERIFY=TRUE")
    }
    # crd_store_update() keeps a document only where its origin is a Zotero attachment
    # (storage/<8-character key>/<file>), cred's own test; anything else (a harvest file, a PDF
    # ingested from a local directory) never resolves and would be dropped. Every store built by 0150
    # is none, fraser included since #374. The file name decides nothing: a Zotero
    # attachment named PINE__56963.pdf (habitat_modelling) resolves.
    harvest <- !grepl("/storage/[A-Z0-9]{8}/[^/]+$", before)
    if (any(harvest)) {
      stop(store_path, " holds ", sum(harvest), " documents from outside Zotero (", basename(before[harvest][1]), ", ...), ",
           "which an update would drop: rebuild it, or bring them into Zotero first")
    }
  }
  zotero_dir <- Sys.getenv("ZOTERO_DIR")
  if (!nzchar(zotero_dir)) zotero_dir <- "~/Zotero"
  keys <- collection_keys(colls, zotero_dir, allow_missing = .knw_env_flag("ALLOW_MISSING_FILES"))
  lib <- as.integer(Sys.getenv("GROUP_ID", "4733734"))
  if (action == "build") {
    crd_store_build(store_path, citation_keys = keys, library = lib, zotero_dir = zotero_dir,
                    overwrite = identical(Sys.getenv("OVERWRITE"), "TRUE"))
  } else {
    crd_store_update(store_path, citation_keys = keys, library = lib, zotero_dir = zotero_dir)
  }
  if (length(before)) {
    after <- doc_origins()
    message(sprintf("%d documents before, %d after: %d added, %d dropped", length(before), length(after),
                    length(setdiff(after, before)), length(setdiff(before, after))))
    if (length(setdiff(before, after))) message("dropped:\n  ", paste(setdiff(before, after), collapse = "\n  "))
  }
  message(if (action == "build") "Built " else "Updated ", store_path, ". It is not in the bucket until ACTION=push.")
} else if (action == "query") {
  # A verified connect replaces a local file whose md5 differs from the manifest.
  # That is the state after a build or an update, so an existing local store is
  # opened UNVERIFIED unless VERIFY=TRUE; a missing one is always downloaded.
  verify <- !file.exists(store_path) || identical(Sys.getenv("VERIFY"), "TRUE")
  s <- crd_store_connect(store, dir = dirname(store_path), verify = verify)
  res <- crd_search(s, Sys.getenv("QUERY"), top_k = as.integer(Sys.getenv("TOPK", "5")))
  print(res)
} else if (action == "check") {
  if (!file.exists(store_path)) {
    stop(store_path, " is not here to check: pull it first with ACTION=query STORE=", store, " VERIFY=TRUE")
  }
  chk <- crd_store_check(store_path)
  message(sprintf("%s: %d document-item rows", store_path, nrow(chk)))
  print(as.data.frame(table(status = chk$status), responseName = "rows"), row.names = FALSE)
  bad <- chk[chk$status != "ok", c("origin", "citation_key", "item_key", "status")]
  if (nrow(bad)) {
    message(nrow(bad), " not ok:")
    print(as.data.frame(bad), row.names = FALSE, right = FALSE)
  }
} else {
  crd_store_push(store_path, dry_run = TRUE)
  if (!identical(Sys.getenv("CONFIRM"), "TRUE")) {
    message("Dry run above. Re-run with CONFIRM=TRUE to upload and merge the manifest.")
  } else {
    crd_store_push(store_path)
  }
}
