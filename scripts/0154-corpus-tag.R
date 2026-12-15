# scripts/0154-corpus-tag.R
# ---------------------------------------------------------------------------
# Content-tag the harvested report corpus so themes are findable without farming.
#
# WHY:
#   The only decision we make per report is a binary farm/skip, taken on a
#   TITLE-keyword regex in the triage step. That is invisible (nothing records
#   what a report contains or why it was skipped) and judges by title rather
#   than content — e.g. EcoCat 53762 "Hydrology and Water Use ..." was skipped as
#   narrative, when it ranks 28 salmon streams by 10 sensitivity indices and
#   flags Beaver Creek's licensed demand as exceeding its 7-day low flow.
#   Farming everything is not the fix (expensive, and most reports yield no
#   priority rows). Knowing what we have is.
#
# WHAT IT DOES:
#   Reads the ragnar store (text is already there — no re-download), scores each
#   document against content signals drawn from table captions, headings and the
#   opening text, and writes a diffable manifest. Cheap: regex over stored text,
#   no LLM pass.
#
# OUTPUT: data/corpus_tags.csv — one row per document:
#   file, watershed_group_code, report_id, n_table_captions, tags, origin_kind, n_priority_rows, farmed
#   file is the document's key as the key map keys it: cred's origin_id (`storage/<attachment key>/<file>`) in a
#   cred-built store, else the base name. origin_kind is `cred` in a cred-built store (one holding cred's item record,
#   cred_items, or any document under /storage/<key>/, decided from the path, never the file name), else read from
#   the file name (harvest `EXTENT__reportId.pdf`, zotero-key `<attachment key>.pdf`, filename otherwise).
#   watershed_group_code and report_id are the key map's (#374).
#   `farmed`/`n_priority_rows` come from priority_farmed_all.csv, so the manifest
#   also answers "which table-dense reports were never farmed?" (the 53762 class).
#
# INPUT: data/rag/<STORE>.duckdb (STORE env, default fraser; RAG_DIR= to read it elsewhere)
#        data/zotero_key_map.csv (the store's rows: each store document joined to its Zotero item, report id and
#          watershed group, written by data-raw/store_key_map.R; rerun that after a build, update or ingest, before
#          this)
#        data/priority_farmed_all.csv (optional, for the farmed flag)
# ---------------------------------------------------------------------------
suppressMessages({library(DBI); library(dplyr); library(stringr); library(readr); library(purrr)})

store_name <- if (nzchar(Sys.getenv("STORE"))) Sys.getenv("STORE") else "fraser"
store_path <- file.path(Sys.getenv("RAG_DIR", file.path("data", "rag")), paste0(store_name, ".duckdb"))
# The store comes from s3://fresh-bc/rag/ (cred); pull it once rather than rebuilding:
#   Rscript -e 'cred::crd_store_connect("<store>", dir = "data/rag")'
if (!file.exists(store_path)) stop("Store not found locally: ", store_path,
  "\n  Pull it with cred::crd_store_connect(\"", store_name, "\", dir = \"data/rag\") -- do not rebuild.")

con <- dbConnect(duckdb::duckdb(), store_path, read_only = TRUE)
docs <- dbGetQuery(con, "SELECT origin, text FROM documents")
RE_STORAGE <- "^.*/(storage/[A-Z0-9]{8}/[^/]+)$"
cred_built <- "cred_items" %in% dbListTables(con) || any(grepl(RE_STORAGE, docs$origin))
rec <- if ("cred_items" %in% dbListTables(con)) dbGetQuery(con, "SELECT origin_id FROM cred_items")$origin_id else
  character()
dbDisconnect(con, shutdown = TRUE)
# a cred document is keyed by cred's origin_id, and the store's documents and item record must match one to one (cred
# writes the record inside a handler that only warns), as data-raw/store_key_map.R holds them
if (cred_built) {
  key <- ifelse(grepl(RE_STORAGE, docs$origin), sub(RE_STORAGE, "\\1", docs$origin), NA_character_)
  if (anyNA(key) || anyDuplicated(key) || anyDuplicated(rec) || !setequal(key, rec)) {
    stop(store_name, " is cred-built and its documents and item record (cred_items) do not match one to one; rebuild it")
  }
} else {
  key <- basename(docs$origin)
}

# ---- content signals -> tags ----------------------------------------------
# Matched against table captions + headings + the opening text, NOT the title.
# Deliberately generous: a report can carry several themes and should get all of them.
RULES <- list(
  `crossing-inventory`      = "culvert|stream crossing|fish passage|barrier result|embedment|outlet drop|fish barrier score",
  `habitat-recon`           = "reconnaissance|1:20[ ,.]?000|fish and fish habitat inventory|reach (break|summary)|channel width|wetted width",
  `restoration-prescription`= "deactivat|prescription|cross[- ]ditch|water bar|road rehabilit|work completion",
  `riparian`                = "riparian|riparian vegetation type|\\bRVT\\b|streamside",
  `hydrology`               = "hydrograph|mean annual flow|discharge|water survey of canada|low flow|peak flow|7[- ]day",
  `water-demand`            = "water licen[cs]e|licensed demand|withdrawal|irrigation|water use",
  `sensitivity-ranking`     = "sensitivity ind|sensitive streams|ranking|ranked",
  `fish-sampling`           = "electrofish|minnow trap|gill net|catch per unit|fish collection permit",
  `nfc-evidence`            = "no fish captured|\\bNFC\\b|non[- ]fish[- ]bearing|nil catch|no fish observed",
  `floodplain`              = "floodplain|flood plain|off[- ]channel",
  `terrain-sediment`        = "terrain stability|sediment source|landslide|mass wasting|surface erosion",
  `water-quality`           = "water quality|turbidity|temperature monitoring",
  `planning-priority`       = "priority (rank|list|site|crossing)|high priority|prioriti[sz]"
)

classify <- function(txt) {
  L <- str_trim(str_split(txt, "\n")[[1]]); L <- L[nzchar(L)]
  caps <- grep("^Table\\s+[0-9]+\\s*[.:]?", L, value = TRUE)          # table captions (spacing varies)
  heads <- L[str_detect(L, "^[0-9]+(\\.[0-9]+)*\\s+[A-Z]") | str_detect(L, "^[A-Z][A-Z /&-]{6,60}$")]
  probe <- str_to_lower(paste(c(head(L, 120), caps, head(heads, 60)), collapse = " \n "))
  tags <- names(RULES)[map_lgl(RULES, ~ str_detect(probe, .x))]
  list(tags = paste(tags, collapse = ";"), n_caps = length(caps))
}

res <- map(docs$text, classify)

out <- tibble(
  file = key,
  n_table_captions = map_int(res, "n_caps"),
  tags = map_chr(res, "tags")
)

# ---- origin kind, report id and watershed group ------------------------------------
# A document's name need not carry its report id or group: a cred-built store names each document by its attachment
# path, and in a harvest store an earlier build downloaded PDFs from Zotero by ATTACHMENT KEY (e.g. T4S54PZH.pdf).
# Without the map those look un-farmed even when they were farmed under their report id (the first run mislabelled the
# Masse/Triton McGregor reports as "never farmed"). data/zotero_key_map.csv gives each of the store's documents a
# reportId (a harvest name's own, else the reportId of the Zotero item the document joins; blank where the item has
# none, or where no single item was joined: its `join` reads ambiguous or none) and a watershed group (the item's
# extent collections for a cred document, a harvest name's extent; see data-raw/store_key_map.R). Its rows describe one
# copy of the store, named by store_md5, so a store whose md5 differs is refused, and so is a document the map lacks:
# rerun data-raw/store_key_map.R on it.
out <- out %>%
  mutate(origin_kind = case_when(cred_built ~ "cred",
                                 str_detect(file, "^[A-Za-z]+__[0-9]+\\.pdf$") ~ "harvest",
                                 str_detect(file, "^[A-Z0-9]{8}\\.pdf$") ~ "zotero-key",
                                 TRUE ~ "filename"))
kmf <- file.path("data", "zotero_key_map.csv")
if (!file.exists(kmf)) stop(kmf, " not found; write it with data-raw/store_key_map.R")
km <- read_csv(kmf, col_types = cols(.default = "c")) %>% filter(store == store_name)
if (!nrow(km)) stop(kmf, " has no row for store ", store_name, "; rerun data-raw/store_key_map.R")
if (!identical(unique(km$store_md5), unname(tools::md5sum(store_path)))) {
  stop(kmf, " was written from another copy of ", store_name, " (store_md5 ", paste(unique(km$store_md5), collapse = ","),
       "); rerun data-raw/store_key_map.R on this one")
}
lacks <- setdiff(out$file, km$file)
if (length(lacks)) {
  stop(kmf, " lacks ", length(lacks), " of ", store_name, "'s documents (", paste(head(lacks, 3), collapse = ", "),
       "); rerun data-raw/store_key_map.R")
}
out <- out %>% left_join(select(km, file, watershed_group_code, report_id), by = "file") %>%
  select(file, watershed_group_code, report_id, n_table_captions, tags, origin_kind)

# ---- join the farm outcome so "table-dense but never farmed" is visible ----
pf <- file.path("data", "priority_farmed_all.csv")
if (file.exists(pf)) {
  farmed <- read_csv(pf, show_col_types = FALSE) %>%
    mutate(report_id = as.character(report_id)) %>%
    count(report_id, name = "n_priority_rows")
  out <- out %>% left_join(farmed, by = "report_id") %>%
    mutate(n_priority_rows = coalesce(n_priority_rows, 0L), farmed = n_priority_rows > 0)
} else {
  out <- out %>% mutate(n_priority_rows = NA_integer_, farmed = NA)
}

out <- out %>% arrange(desc(n_table_captions))
write_csv(out, file.path("data", "corpus_tags.csv"))

message("tagged ", nrow(out), " documents -> data/corpus_tags.csv\n")
message("tag frequency:")
tagfreq <- out$tags %>% str_split(";") %>% unlist() %>% discard(~ .x == "") %>% table() %>% sort(decreasing = TRUE)
print(tagfreq)
message("\ntable-dense (>=5 captions) but NEVER farmed — the 53762 class:")
cand <- out %>% filter(n_table_captions >= 5, !farmed, !is.na(report_id)) %>%
  select(watershed_group_code, report_id, origin_kind, n_table_captions, tags)
print(as.data.frame(head(cand, 25)), row.names = FALSE)
message("(", nrow(cand), " documents with a known reportId; ",
        sum(out$n_table_captions >= 5 & !out$farmed & is.na(out$report_id)),
        " more are dense+unfarmed but have no reportId — non-EcoCat references)")

# ---- duplication: one report id carried by several documents ---------------
# A shared report id is not a duplicate by itself: an EcoCat report is several documents, so in a cred-built store a
# shared id is several PDFs of one item (or items carrying one id), and in a harvest store a key-named copy can be
# another document of the report (data/zotero_key_map.csv's twin_same says which are the same text; 0156 drops those).
dup <- out %>% filter(!is.na(report_id)) %>% count(report_id, name = "n_copies") %>% filter(n_copies > 1)
message("\nSHARED REPORT IDS — one EcoCat report id on more than one document: ", nrow(dup), " report(s), ",
        sum(dup$n_copies) - nrow(dup), " extra document(s)")
if (nrow(dup)) {
  d <- out %>% filter(report_id %in% dup$report_id) %>%
    arrange(report_id) %>% select(report_id, file, origin_kind, watershed_group_code)
  print(as.data.frame(head(d, 20)), row.names = FALSE)
}
