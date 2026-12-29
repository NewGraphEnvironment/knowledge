# scripts/0280-literature-verify.R
# ---------------------------------------------------------------------------
# Gate for data/literature_evidence.csv: every cited value is checked against
# the PDF it cites, in the NGE group library.
#
#   Rscript scripts/0280-literature-verify.R          (from the repo root)
#   EVIDENCE=<csv> REGISTRY=<csv> QUOTED="<md> ..." LOG=<csv> to check draft tables or
#   research files without touching the committed logs (the registry log is LOG with
#   "_ip_registry" before ".csv", the research log LOG with "_research")
#   ONLY=research LOG=<csv> [QUOTED="<md> ..."] checks the research files' quotes alone (#444):
#   it reads the tables and resolves keys as the full run does, and skips the evidence rows,
#   the registry quotes, the model links, the timing sources, link's species and the coverage,
#   thermal, flow and access grids. It writes only the research log and exits 1 when a research
#   file fails (any status but verified_text or verified_ocr, its form's included), or when the
#   tables or Zotero cannot be read, as the full run would. It refuses before any work with no
#   LOG (the day's committed _research log would be overwritten with a subset) and with QUOTED
#   set but empty (it would check nothing); QUOTED
#   unset checks the default list. Any ONLY but research refuses (ONLY= empty reads as unset).
#
# WHY: the table is hand-built, much of it ported from another review, and a
# quote that is not in its source is worse than no quote. A row passes only when:
#   - it reads through knw_literature_read() (schema and vocabularies);
#   - its citation key names exactly one live item in the group library, with a
#     PDF on disk that is Zotero's current one. A quote found in none of the item's
#     current files fails by what was not read (#498): `pdf_out_of_date` (Zotero has a
#     newer file to download, or one in conflict with it, and the one on disk is not read), `pdf_not_downloaded`
#     (its file has not arrived; let Zotero sync), `pdf_not_on_disk` (it was here and is
#     gone), else `quote_not_found`; `no_pdf_in_group` is an item with no PDF. The key is resolved HERE, inside the group, rather than through
#     cred::crd_zot_src_lookup(): before cred 0.5.0 that took the newest attachment
#     for a key from any library (cred#40), and one citation key names different
#     papers in two libraries;
#   - its quote is found in that PDF, compared token by token (see "text" below).
#     How depends on `quote_source`:
#       text  - the quote's tokens occur contiguously in the text (fragments split
#               at an ellipsis or a [bracketed insert] must occur in order, close
#               together), and it does not stop inside a number or a range. The text is
#               pdftotext's reading order with the hyphens it drops at a line's end put
#               back where a number starts the next line (.knw_pdf_text(), #475);
#       table - on the -layout text, the row's tokens in order and close together,
#               within a few lines of one page (reading order emits tables by column);
#       ocr   - as `text`, against an OCR of the PDF (a scan with no text layer).
#               There is no fuzzy tier: a garbled word is quoted around with "...".
#       abstract - as `text`, against the item's abstract (Zotero's abstractNote,
#               which 0270 takes from CrossRef), for a work whose PDF cannot be had.
#               The key resolves as above but needs no PDF; an item that HAS a PDF,
#               one still to download here included, fails (`abstract_but_pdf_held`),
#               so a row is re-quoted from the paper once the paper arrives.
#   - every value is stated by the quote itself (see value_in_quote()).
# Research files that quote sources (QUOTED, #198) are checked too: each
# "<passage>" (<citekey>, p. N) as a registry quote is (see "quotes in research files").
# It also checks that the timing table's `source` keys resolve in the group,
# and that every species x model parameter in COVERAGE has at least one row
# (a value, or a `none` row saying what was searched). THERMAL is the same check
# for temperature limits and degree-day totals, by species x cell (see below), and
# FLOW for flow needs and the depth and velocity a fish meets. ACCESS asks, of every species link
# models or has paused, whether its access gradient has been looked for (#234).
#
# The intrinsic-potential model registry (data/ip_model_registry.csv, read with
# knw_ip_read()) is gated the same way: each row's flow quote, and its validation
# quote when it claims one, must be in the cited PDF. The registry holds no
# numbers; a model's thresholds are evidence rows carrying its model_id. So the
# link is checked both ways, on model_id x species x life stage x life-history
# form (blank matching blank): every tagged
# evidence row names a registry row, and every registry row has at least one
# tagged evidence row (a model whose thresholds were never written is not
# registered, it is unread).
#
# NEEDS   cred >= 0.13.0 (crd_zot_snapshot()); pdftotext; ocrmypdf for an OCR row; commonmark, xml2
#         and stringi for the research files
# INPUT   data/literature_evidence.csv, data/ip_model_registry.csv,
#         data/life_history_timing.csv,
#         link::lnk_config("default") (the modelled and paused species the access grid asks about),
#         ~/Zotero/zotero.sqlite (cred 0.13.0's crd_zot_snapshot(): the file and its -wal, folded)
# OUTPUT  scripts/logs/habitat/<yyyymmdd>_literature_verify.csv, one row per
#         evidence row (status, PDF file, every PDF page the quote matches), and
#         <yyyymmdd>_literature_verify_ip_registry.csv, one row per registry quote;
#         <yyyymmdd>_literature_verify_research.csv, one row per research quote or failure;
#         a summary on stdout.
#         OCR text is cached in data/rag/ocr/ (gitignored), keyed by PDF md5.
#         Exits non-zero when any row, registry quote, model link, timing source,
#         coverage cell, thermal cell, flow cell or access cell fails.
# ---------------------------------------------------------------------------
only <- Sys.getenv("ONLY")
if (!only %in% c("", "research")) {
  stop("ONLY=", only, " is not a mode: ONLY=research checks the research files' quotes alone, ",
       "and ONLY unset runs every check", call. = FALSE)
}
research_only <- identical(only, "research")
if (research_only && !nzchar(Sys.getenv("LOG"))) {
  stop("ONLY=research needs LOG=<csv>: without it the day's committed research log would be ",
       "overwritten with a subset", call. = FALSE)
}
if (research_only && !is.na(Sys.getenv("QUOTED", unset = NA)) && !nzchar(trimws(Sys.getenv("QUOTED")))) {
  stop("ONLY=research with QUOTED set but empty would check nothing: name the research files, ",
       "or leave QUOTED unset for the default list", call. = FALSE)
}

pkgload::load_all(quiet = TRUE)   # the source tree, not an installed copy

group_id <- Sys.getenv("GROUP_ID", "4733734")
evidence_path <- Sys.getenv("EVIDENCE", "data/literature_evidence.csv")
registry_path <- Sys.getenv("REGISTRY", "data/ip_model_registry.csv")
ocr_dir <- file.path("data", "rag", "ocr")
# Research files whose quotes are checked (see "quotes in research files"); QUOTED= replaces the
# list (space-separated), and QUOTED= with nothing checks none.
QUOTED_DEFAULT <- c(paste0("research/bull_trout_", c("forms", "migration", "redds", "juveniles"), ".md"),
                    paste0("research/grayling_", c("forms", "movements", "spawning", "spawning_sites", "fry", "summer"), ".md"),
                    paste0("research/coho_", c("spawning", "incubation", "rearing", "overwintering", "smolts",
                                               "interior_fraser"), ".md"),
                    "research/coho_upper_fraser.md", "research/kokanee_sockeye.md", "research/large_rivers.md",
                    "research/segment_low_flow.md", "research/thermal_requirements.md")
COVERAGE <- list(
  species = c("CH", "BT", "CO", "ST"),
  parameter = c("spawn_gradient_max", "spawn_gradient_min", "spawn_channel_width_min",
                "spawn_mad_min", "rear_gradient_max", "rear_channel_width_min", "rear_mad_min",
                "rear_lake_ha_min", "rear_wetland_ha_min", "access_gradient_max",
                "cluster_bridge_gradient", "cluster_bridge_distance"))

# Each species link's default models has an access gradient (parameters_fresh.csv's access_gradient_max). The species
# come from link itself, as 0310 asks it (link::lnk_config("default")), not from re-reading its parameter table, which
# also holds species link does not model: the modelled ones and the paused ones, which keep their class and return. A
# species' cell is met by any row bearing on that parameter: a value, a qualitative statement, or a `none` row
# saying what was searched. A standard for FISH, SALMON or SALMONIDS fills no species' cell.
if (!research_only) {
  link_cfg <- link::lnk_config("default")
  ACCESS <- list(species = unique(c(link_cfg[["species"]], link_cfg[["species_paused"]])),
                 parameter = "access_gradient_max")
  if (!length(link_cfg[["species"]]) || anyNA(ACCESS$species) || any(!nzchar(ACCESS$species))) {
    stop("link::lnk_config(\"default\") names no modelled species, or a blank one", call. = FALSE)
  }
}

# A cell is a water-temperature limit or a degree-day total for one life stage. A valued
# row meets an upper cell with bound max or range and a lower cell with min or range;
# an optimum is not a limit. A degree-day cell is met by a valued row whose window is
# one the cell names. A `none` row meets a cell by the same bound (or window): the
# search was made and found nothing. air_temperature never meets a cell, and neither
# does a qualitative row, which has no value.
THERMAL <- list(
  species = c("BT", "WCT", "CH", "CO", "ST"),
  cells = data.frame(
    variable = c(rep("temperature", 6), rep("degree_days", 4)),
    life_stage = c("spawning", "spawning", "incubation", "incubation", "rearing", "rearing",
                   "incubation", "emergence", "rearing", "overwintering"),
    side = c("upper", "lower", "upper", "lower", "upper", "lower", NA, NA, NA, NA),
    window = c(rep(NA, 6), "to_hatch", "to_emergence", "growing_season", "growing_season"),
    stringsAsFactors = FALSE))

# A flow cell is a flow need, or the depth or velocity a fish meets, for one life stage.
# An instream_flow need is met by a valued row with bound min, range or optimum: a
# minimum flow, a span, or an optimum (a PHABSIM peak, a percent of MAD) all answer
# "how much water does this stage need". Depth is a lower limit (min or range) and
# velocity an upper one (max or range); a bankfull depth is stream size and never meets
# a cell. A `none` row meets a cell by the same bound. SK rears in lakes, so it has no
# flow-need cell for rearing or overwintering and no rearing velocity cell.
FLOW <- list(
  species = c("CH", "CO", "SK", "BT", "GR", "WCT", "ST"),
  cells = data.frame(
    variable = c(rep("instream_flow", 5), "depth", "depth", "velocity", "velocity"),
    life_stage = c("spawning", "incubation", "rearing", "overwintering", "migration",
                   "spawning", "migration", "spawning", "rearing"),
    side = c(rep("need", 5), "lower", "lower", "upper", "upper"),
    stringsAsFactors = FALSE),
  skip = data.frame(species_code = "SK", variable = c("instream_flow", "instream_flow", "velocity"),
                    life_stage = c("rearing", "overwintering", "rearing"), stringsAsFactors = FALSE),
  bounds = list(need = c("min", "range", "optimum"), lower = c("min", "range"),
                upper = c("max", "range")))

ev <- knw_literature_read(evidence_path)
reg <- knw_ip_read(registry_path)

# --- Zotero: cred's consistent copy of the database ------------------------
# Reads go to a copy, never the live file: Zotero runs the database in WAL mode, so a commit can
# sit in zotero.sqlite-wal, and a copy of the main file alone silently misses it
# (research/zotero_database.md, #127). cred's crd_zot_snapshot() copies the file with its -wal,
# keeps the pair only when neither moved across the copy, and folds the log into one file (#337).
# It refuses a try during which Zotero wrote; a sync can write for longer than its own tries, so
# it is called up to 6 times, 15 s apart, as 0150's collection_keys() does.
if (utils::packageVersion("cred") < "0.13.0") {
  stop("0280 needs cred >= 0.13.0, the floor 0150 holds, which reads zotero.sqlite with its -wal ",
       "(0.12.0), not ", utils::packageVersion("cred"), ": pak::pak(\"NewGraphEnvironment/cred\")")
}
snap <- NULL
for (i in 1:6) {
  snap <- tryCatch(cred::crd_zot_snapshot("~/Zotero", tries = 6),
                   cred_zot_snapshot_unstable = function(e) e)
  if (!inherits(snap, "cred_zot_snapshot_unstable")) break
  if (i == 6) stop(conditionMessage(snap), call. = FALSE)
  Sys.sleep(15)
}
con <- DBI::dbConnect(RSQLite::SQLite(), snap, flags = RSQLite::SQLITE_RO)
lib <- DBI::dbGetQuery(con, "SELECT libraryID FROM groups WHERE groupID = ?",
                       params = list(as.integer(group_id)))$libraryID
stopifnot("group not in this Zotero database" = length(lib) == 1)
group_items <- DBI::dbGetQuery(con, "
  SELECT idv.value AS citation_key, i.itemID
  FROM items i
  JOIN itemData id ON id.itemID = i.itemID JOIN itemDataValues idv ON idv.valueID = id.valueID
  JOIN fields f ON f.fieldID = id.fieldID
  LEFT JOIN deletedItems d ON d.itemID = i.itemID
  WHERE f.fieldName = 'citationKey' AND i.libraryID = ? AND d.itemID IS NULL",
  params = list(lib))
group_pdfs <- DBI::dbGetQuery(con, "
  SELECT ia.parentItemID AS itemID, a.key AS att_key, ia.path, ia.storageHash, ia.syncState
  FROM itemAttachments ia JOIN items a ON a.itemID = ia.itemID
  LEFT JOIN deletedItems d ON d.itemID = a.itemID
  WHERE a.libraryID = ? AND d.itemID IS NULL AND ia.contentType = 'application/pdf'
    AND ia.linkMode IN (0, 1) AND ia.path LIKE 'storage:%'", params = list(lib))
group_pdfs$file <- file.path(path.expand("~/Zotero/storage"), group_pdfs$att_key,
                             sub("^storage:", "", group_pdfs$path))
# An item whose PDF is in the group but not yet downloaded here still has a PDF: an abstract
# row for it must be re-quoted from the paper, whatever this machine holds. Zotero writes a
# row's hash only once the file is here, so a row with none is either waiting for its file or a
# stub left by a failed upload, and its syncState tells the two apart (.knw_zot_pdf_held(), #471).
# Any other quote is read only from files that are here and current (.knw_zot_pdf_state(), #498).
on_disk <- file.exists(group_pdfs$file)
held <- .knw_zot_pdf_held(group_pdfs$storageHash, group_pdfs$syncState, on_disk)
pdf_items <- unique(group_pdfs$itemID[!is.na(group_pdfs$itemID) & held])
group_pdfs$state <- .knw_zot_pdf_state(group_pdfs$storageHash, group_pdfs$syncState, on_disk)
group_abstracts <- DBI::dbGetQuery(con, "
  SELECT id.itemID, idv.value AS abstract
  FROM itemData id JOIN itemDataValues idv ON idv.valueID = id.valueID
  JOIN fields f ON f.fieldID = id.fieldID JOIN items i ON i.itemID = id.itemID
  WHERE f.fieldName = 'abstractNote' AND i.libraryID = ?", params = list(lib))
DBI::dbDisconnect(con)
unlink(dirname(snap), recursive = TRUE)   # on.exit() does nothing at a script's top level

resolve <- function(key, abstract = FALSE) {
  ids <- group_items$itemID[group_items$citation_key == key]
  if (length(ids) == 0) return(list(status = "key_not_in_group"))
  if (length(ids) > 1) return(list(status = "key_ambiguous_in_group"))
  # %in%, not ==: a standalone PDF has no parent (itemID NA), and == would put an NA in every
  # key's list (sort() used to drop it, so PDF rows never showed it).
  pdfs <- group_pdfs[group_pdfs$itemID %in% ids, ]
  if (abstract) {
    if (ids %in% pdf_items) return(list(status = "abstract_but_pdf_held"))
    a <- group_abstracts$abstract[group_abstracts$itemID %in% ids]
    if (length(a) != 1 || !nzchar(trimws(a))) return(list(status = "no_abstract_in_group"))
    return(list(status = "ok", abstract = a))
  }
  # What a quote in none of the current files reads as, and the files that says it of
  missed <- .knw_zot_pdf_status(pdfs$state)
  of <- switch(missed, pdf_out_of_date = "out_of_date", pdf_not_downloaded = "to_download", pdf_not_on_disk = "gone",
               "current")
  named <- paste(sort(basename(pdfs$file[pdfs$state == of])), collapse = "; ")
  if (!any(pdfs$state == "current")) return(list(status = missed, named = if (nzchar(named)) named else NA))
  list(status = "ok", files = sort(pdfs$file[pdfs$state == "current"]), missed = missed, named = named)
}

# --- text ---------------------------------------------------------------------
# Quote and page are compared as TOKEN SEQUENCES, not as normalized strings. The
# gate's earlier string form passed fabrications twice over (code-check rounds 1-2
# on #19), always by one mechanism: a lossy version of the claim was looked for in a
# lossy version of the page. Normalization that merged "1. 5" into "1.5", dropped
# "<" and ">", read "13" inside "13.2" or "one" inside "none" each widened what
# counted as a match. So here nothing is dropped or merged:
#   - light cleaning only: ligatures spelled out, curly quotes and primes straight,
#     every dash and the minus sign to "-", soft hyphens and zero-width characters
#     removed, no-break spaces to spaces, lower case. No NFKC (it turns "1½" into
#     "11⁄2" and a superscript "³" into "3").
#   - tokens: a number as written ("20,653", "13,2" and "1.5" are three different
#     tokens), a word, or any other single non-space character ("<", "≥", "%", "°").
#   - a match is the quote's tokens contiguous in the page's tokens. A quote may not
#     stop inside a number or a range: when its last token is a number the page must
#     not continue with "-", "." or "," and a digit, and likewise before a first number.
clean <- function(x) {
  x <- chartr("‘’‚′`“”„″", "''''\"\"\"\"\"", x)
  x <- gsub("[‐-―−]", "-", x)
  x <- gsub("[­​-‍﻿]", "", x)
  x <- gsub("[  -  ]", " ", x)
  x <- gsub("ﬀ", "ff", x); x <- gsub("ﬁ", "fi", x); x <- gsub("ﬂ", "fl", x)
  x <- gsub("ﬃ", "ffi", x); x <- gsub("ﬄ", "ffl", x)
  x <- gsub("[º˚]", "°", x)
  tolower(x)
}
TOKEN <- "[0-9]+(?:[.,][0-9]+)*|[[:alpha:]]+|[^[:space:][:alnum:]]"
tokens <- function(x) regmatches(x, gregexpr(TOKEN, x, perl = TRUE))[[1]]
is_num <- function(t) grepl("^[0-9]", t)

# Pages of a PDF as token streams, in two variants: a line-end hyphen between two
# letters joined ("habi-\ntat" -> "habitat") and every hyphen kept. Each token carries
# its page and, for layout text, its line. A hyphen pdftotext dropped before a number is
# already back in .knw_pdf_text()'s text; -layout and an OCR keep theirs.
pdf_pages <- local({
  cache <- new.env()
  function(file, ocr = FALSE, layout = FALSE) {
    id <- paste0(if (ocr) "ocr:" else if (layout) "layout:" else "", file)
    if (!is.null(cache[[id]])) return(cache[[id]])
    raw <- if (ocr) ocr_text(file) else if (layout) paste(.knw_pdftotext(file, "-layout"), collapse = "\n") else
      .knw_pdf_text(file)
    cache[[id]] <- text_pages(raw)
    cache[[id]]
  }
})

# Text as token streams, one per page ("\f" between pages): pdf_pages() for a PDF, and
# an abstract as a single page.
text_pages <- function(raw) {
  Encoding(raw) <- "UTF-8"
  pages <- strsplit(clean(raw), "\f", fixed = TRUE)[[1]]
  stream <- function(pages) {
    tok <- page <- line <- vector("list", length(pages))
    for (i in seq_along(pages)) {
      lines <- strsplit(pages[i], "\n", fixed = TRUE)[[1]]
      lt <- lapply(lines, tokens)
      tok[[i]] <- as.character(unlist(lt))   # NULL would delete the element
      page[[i]] <- rep(i, length(tok[[i]]))
      line[[i]] <- rep(seq_along(lt), lengths(lt))
    }
    list(tok = unlist(tok), page = unlist(page), line = unlist(line))
  }
  joined <- gsub("([[:alpha:]])-[ \t]*\n[ \t]*([[:alpha:]])", "\\1\\2", pages, perl = TRUE)
  list(joined = stream(joined), kept = stream(pages))
}

ocr_text <- function(file) {
  dir.create(ocr_dir, recursive = TRUE, showWarnings = FALSE)
  side <- file.path(ocr_dir, paste0(unname(tools::md5sum(file)), ".txt"))
  if (!file.exists(side)) {
    # ocrmypdf and tesseract work in TMPDIR. Use a directory inside the (gitignored) OCR
    # cache: R's tempdir() is under /tmp, which tesseract could not read in a sandboxed
    # shell, and the OCR failed there.
    # A directory per run, so two runs OCR-ing at once do not delete each other's files.
    work <- tempfile("work_", tmpdir = ocr_dir)
    dir.create(work, showWarnings = FALSE)
    on.exit(unlink(work, recursive = TRUE), add = TRUE)
    tmp_pdf <- file.path(work, "out.pdf")
    # The sidecar is written in the work dir and renamed into the cache only once
    # complete, so a killed or concurrent run never leaves a truncated cache entry.
    tmp_side <- file.path(work, "sidecar.txt")
    # A signed PDF (govinfo signs its scans) is refused unless told the signature may be
    # invalidated; only the throwaway OCR copy in `work` is altered, never the stored PDF.
    rc <- system2("ocrmypdf", c("-q", "--force-ocr", "--invalidate-digital-signatures", "--sidecar",
                                shQuote(tmp_side), shQuote(file), shQuote(tmp_pdf)),
                  stdout = FALSE, stderr = FALSE,
                  env = paste0("TMPDIR=", shQuote(normalizePath(work))))
    if (rc != 0 || !file.exists(tmp_side) || !file.rename(tmp_side, side)) {
      stop("ocrmypdf failed on ", file)
    }
  }
  paste(readLines(side, encoding = "UTF-8", warn = FALSE), collapse = "\n")
}

MIN_FRAG <- 3       # tokens in every fragment of a text quote
MAX_GAP <- 200      # tokens allowed between consecutive fragments (committed rows need < 150)
TABLE_HOP <- 0      # tokens a table row may skip: none (skipping let a fabricated row collect real cells)
TABLE_LINES <- 3    # layout lines a table row may span

# Fragments of a quote as token vectors, split at an ellipsis or a [bracketed
# insert]. NULL when there is none, or one has fewer than MIN_FRAG tokens.
fragments <- function(quote) {
  f <- strsplit(clean(quote), "\\s*(\\.\\.\\.|…|\\[[^]]*\\])\\s*", perl = TRUE)[[1]]
  f <- lapply(f[nzchar(trimws(f))], tokens)
  if (!length(f) || any(lengths(f) < MIN_FRAG)) return(NULL)
  f
}

# Positions where `frag` occurs contiguously in `tok`, not cut inside a number or range.
occurs <- function(frag, tok, from = 1, to = length(tok)) {
  n <- length(frag)
  if (to - from + 1 < n) return(integer(0))
  cand <- from - 1 + which(tok[from:(to - n + 1)] == frag[1])
  keep <- vapply(cand, function(i) {
    if (!all(tok[i:(i + n - 1)] == frag)) return(FALSE)
    after <- i + n
    if (is_num(frag[n]) && after + 1 <= length(tok) && tok[after] %in% c("-", ".", ",") &&
        is_num(tok[after + 1])) return(FALSE)
    if (is_num(frag[1]) && i - 2 >= 1 && tok[i - 1] %in% c("-", ".", ",") && is_num(tok[i - 2]))
      return(FALSE)
    TRUE
  }, TRUE)
  cand[keep]
}

# Every PDF page on which the whole quote starts: its fragments in order, each within
# MAX_GAP tokens of the one before. integer(0) when there is no such place.
find_quote <- function(frags, pages) {
  found <- integer(0)
  for (v in c("joined", "kept")) {
    s <- pages[[v]]
    for (i in occurs(frags[[1]], s$tok)) {
      at <- i + length(frags[[1]])
      ok <- TRUE
      for (f in frags[-1]) {
        j <- occurs(f, s$tok, at, min(length(s$tok), at + MAX_GAP + length(f)))
        if (!length(j)) { ok <- FALSE; break }
        at <- j[1] + length(f)
      }
      if (ok) found <- c(found, s$page[i])
    }
  }
  sort(unique(found))
}

# A table row, on the -layout text: its tokens (symbols such as "<" and "≥" included)
# adjacent and in order, all on one page and within TABLE_LINES consecutive layout
# lines. A multi-line cell or a label printed beside its cells spans lines; nothing
# spans a page. Letting the match skip tokens (12 were allowed once) let a fabricated
# row "BF < 3.7 m High High High" collect "High"s from the next rows of the table.
table_pages <- function(quote, pages) {
  q <- tokens(clean(quote))
  if (length(q) < 3 || !any(is_num(q)) || !any(grepl("^[[:alpha:]]", q))) return(NULL)
  found <- integer(0)
  for (v in c("joined", "kept")) {
    s <- pages[[v]]
    for (i in which(s$tok == q[1])) {
      at <- i
      ok <- TRUE
      for (t in q[-1]) {
        # Past the last token there is nothing to match, and (at + 1):n would count down.
        if (at >= length(s$tok)) { ok <- FALSE; break }
        win <- (at + 1):min(length(s$tok), at + 1 + TABLE_HOP)
        j <- win[s$tok[win] == t & s$page[win] == s$page[i]]
        if (!length(j)) { ok <- FALSE; break }
        at <- j[1]
      }
      if (ok && s$line[at] - s$line[i] < TABLE_LINES) found <- c(found, s$page[i])
    }
  }
  sort(unique(found))
}

# Each value must be stated by the quote itself. Numbers are read from the quote's
# own fragments (a [bracketed insert] is the editor's, not the source's), as whole
# tokens; a number after a "-" that does not follow a number may be read with either
# sign; number words must be whole words ("non-zero" is two, so it states a 0). The only rescalings are the ones a unit
# can carry: percent (and percent MAD) from a proportion (x100), mm from cm (x10), and m and
# km for a bridge distance (x1000; applied to no other variable, see value_in_quote()). Depth
# and velocity are kept in the unit the source wrote (knw_literature_vocab()), so cm/s has no
# rescale to m/s.
NUMBER_WORDS <- c(zero = 0, one = 1, two = 2, three = 3, four = 4, five = 5, six = 6, seven = 7, eight = 8,
                  nine = 9, ten = 10, first = 1, second = 2, third = 3, fourth = 4, fifth = 5,
                  sixth = 6, seventh = 7, eighth = 8, ninth = 9, tenth = 10)
# A unit with no entry here is read at scale 1: a new unit fails closed rather than inheriting a
# rescale from its spelling (a "^m" fallback once gave m3/s and wetted widths a x1000).
SCALE <- list(percent = c(1, 100), "percent MAD" = c(1, 100), mm = c(1, 10), km = c(1, 1e-3),
              m = c(1, 1e3), "m/s" = 1, "m3/s" = 1, "m bankfull" = 1, "m wetted" = 1, mi2 = 1)
MONTHS <- c("january", "february", "march", "april", "may", "june", "july", "august",
            "september", "october", "november", "december")

quote_numbers <- function(quote) {
  q <- gsub("\\[[^]]*\\]", " ", clean(quote))
  # a unit's exponent is not a stated value: "50 km2" states 50, not 2; "0.5 m3/s" states 0.5, not 3
  q <- gsub("(?<![[:alpha:]])(km|mi|cm|mm|m|ft)[23](?![0-9])", "\\1", q, perl = TRUE)
  tok <- tokens(q)
  out <- numeric(0)
  for (i in seq_along(tok)) {
    t <- tok[i]
    if (is_num(t)) {
      v <- if (grepl("^[0-9]{1,3}(,[0-9]{3})+$", t)) as.numeric(gsub(",", "", t)) else
        suppressWarnings(as.numeric(t))
      if (is.na(v)) next
      # after "-" the sign is ambiguous ("3.3° -13.3°" is a range): accept both signs,
      # unless the "-" follows a number directly, which makes it a range for certain
      signed <- i > 1 && tok[i - 1] == "-" && (i == 2 || !is_num(tok[i - 2]))
      out <- c(out, v, if (signed) -v)
    }
    # fused text-layer words such as "fourthorder" start with the number word
    w <- names(NUMBER_WORDS)[startsWith(t, names(NUMBER_WORDS)) &
                               (nchar(t) == nchar(names(NUMBER_WORDS)) | t %in% paste0(names(NUMBER_WORDS), "order"))]
    if (length(w)) out <- c(out, NUMBER_WORDS[w])
  }
  out
}

value_in_quote <- function(r) {
  vals <- c(r$value_min, r$value_max)
  vals <- vals[!is.na(vals)]
  if (!length(vals)) return(TRUE)
  if (r$variable == "timing") return(timing_in_quote(r))
  have <- quote_numbers(r$quote)
  # m and km rescale each other for a bridge distance only; any other value in m is read as
  # written, so a depth or width cannot verify at 1000x a number in its quote.
  sc <- if (!is.null(SCALE[[r$unit]]) && (!r$unit %in% c("m", "km") || r$variable == "bridge_distance"))
    SCALE[[r$unit]] else 1
  ok_set <- unique(c(outer(have, sc)))
  all(vapply(as.numeric(vals), function(v) any(abs(ok_set - v) < 1e-9 * max(1, abs(v))), TRUE))
}

# A timing value's month must be named as a whole word (full name, or a three-letter
# abbreviation other than "may", "mar" and "jun", which are words or prefixes of them);
# where every mention of that month gives a day ("August 23"), the day must be one of
# them; and the start's month must be named before the end's.
timing_in_quote <- function(r) {
  q <- gsub("\\[[^]]*\\]", " ", clean(r$quote))
  tok <- tokens(q)
  month_at <- function(m) {
    names <- c(MONTHS[m], if (!substr(MONTHS[m], 1, 3) %in% c("may", "mar", "jun")) substr(MONTHS[m], 1, 3))
    which(tok %in% names)
  }
  pos <- list()
  for (which_v in c("value_min", "value_max")) {
    v <- r[[which_v]]
    if (is.na(v)) next
    m <- as.integer(substr(v, 1, 2)); d <- as.integer(substr(v, 4, 5))
    at <- month_at(m)
    if (!length(at)) return(FALSE)
    days <- suppressWarnings(as.integer(tok[at + 1]))
    stated <- !is.na(days) & days >= 1 & days <= 31
    # the day binds only when every mention of the month gives one ("first week of
    # September ... September 10" names the month without a day, too)
    if (all(stated) && !d %in% days) return(FALSE)
    pos[[which_v]] <- at
  }
  if (length(pos) == 2 && min(pos$value_min) > max(pos$value_max)) return(FALSE)
  TRUE
}

check_row <- function(r) {
  fail <- function(status, file = NA) list(status = status, file = file, pages = NA)
  if (r$kind == "none") return(fail("none_row"))
  res <- resolve(r$citation_key, abstract = r$quote_source == "abstract")
  if (res$status != "ok") return(fail(res$status, if (is.null(res$named)) NA else res$named))
  frags <- if (r$quote_source != "table") fragments(r$quote)
  if (r$quote_source != "table" && is.null(frags)) return(fail("quote_fragment_too_short"))
  if (!value_in_quote(r)) return(fail("value_not_in_quote"))
  if (r$quote_source == "abstract") {
    if (length(find_quote(frags, text_pages(res$abstract)))) {
      return(list(status = "verified_abstract", file = "abstract", pages = NA))
    }
    return(fail("quote_not_found", "abstract"))
  }
  for (f in res$files) {
    pages <- pdf_pages(f, ocr = r$quote_source == "ocr", layout = r$quote_source == "table")
    pg <- if (r$quote_source == "table") table_pages(r$quote, pages) else find_quote(frags, pages)
    if (is.null(pg)) return(fail("table_quote_needs_numbers_and_words"))
    if (length(pg)) return(list(status = paste0("verified_", r$quote_source), file = basename(f),
                                pages = paste(pg, collapse = ";")))
  }
  fail(res$missed, res$named)
}

# A registry or research quote is checked as a cited evidence row with no value: same key
# resolution, same matcher, same statuses.
quote_row <- function(key, quote, quote_source) {
  list(kind = "registry", citation_key = key, quote = quote, quote_source = quote_source,
       variable = NA, value_min = NA, value_max = NA)
}

PASS <- c("none_row", "verified_text", "verified_table", "verified_ocr", "verified_abstract")
if (!research_only) {
  res <- lapply(seq_len(nrow(ev)), function(i) check_row(ev[i, ]))
  out <- data.frame(
    data_row = seq_len(nrow(ev)), species_code = ev$species_code, parameter = ev$parameter,
    variable = ev$variable, metric = ev$metric, citation_key = ev$citation_key, model_id = ev$model_id,
    quote_source = ev$quote_source,
    status = vapply(res, `[[`, "", "status"),
    pdf_file = vapply(res, function(x) as.character(x$file), ""),
    pdf_pages = vapply(res, function(x) as.character(x$pages), ""))
  pass <- out$status %in% PASS

  # --- the IP model registry ----------------------------------------------------
  reg_checks <- rbind(
    data.frame(data_row = seq_len(nrow(reg)), quote_of = rep("flow", nrow(reg)), key = reg$citation_key,
               quote = reg$quote, quote_source = reg$quote_source),
    data.frame(data_row = seq_len(nrow(reg)), quote_of = rep("validation", nrow(reg)),
               key = ifelse(is.na(reg$validation_citation_key), reg$citation_key,
                            reg$validation_citation_key),
               quote = reg$validation_quote, quote_source = reg$validation_quote_source)
  )
  reg_checks <- reg_checks[!is.na(reg_checks$quote), ]
  reg_res <- lapply(seq_len(nrow(reg_checks)), function(i) {
    with(reg_checks[i, ], check_row(quote_row(key, quote, quote_source)))
  })
  reg_out <- data.frame(
    data_row = reg_checks$data_row, model_id = reg$model_id[reg_checks$data_row],
    species_code = reg$species_code[reg_checks$data_row],
    life_stage = reg$life_stage[reg_checks$data_row], quote_of = reg_checks$quote_of,
    citation_key = reg_checks$key, quote_source = reg_checks$quote_source,
    status = vapply(reg_res, `[[`, "", "status"),
    pdf_file = vapply(reg_res, function(x) as.character(x$file), ""),
    pdf_pages = vapply(reg_res, function(x) as.character(x$pages), ""))
  reg_out <- reg_out[order(reg_out$data_row, reg_out$quote_of), ]
  reg_pass <- reg_out$status %in% PASS
}   # the evidence rows and the registry quotes: the full run only

# --- quotes in research files ---------------------------------------------------
# A research file that states what sources say (QUOTED) quotes them in one form,
#   "<passage>" (<citekey>, p. N)    or (<citekey>, pp. N-M), with ", OCR" before the ")"
#   for a scan with no text layer,
# and each passage is checked as a registry quote is: same key resolution, same matcher,
# same statuses, never an OCR fallback after a text miss. The file is read through the renderer,
# not a model of Markdown: commonmark's cmark-gfm, which GitHub renders with, gives the text a
# reader sees, block by block, with its source line, entities decoded and code, links, emphasis
# and HTML as nodes of their own. Only a straight double quote delimits a passage, so curly marks
# may sit inside one. Then what would let a quote escape the check fails, each from a defined set:
#   - a quotation mark in rendered text outside a parsed passage: every character with Unicode's
#     Quotation_Mark property (RESEARCH_QM, 30) and every character clean() reads as a quote mark,
#     taken by running clean() (so the two lists cannot part), except that an apostrophe (' or
#     U+2019) after a letter or digit, or as "'s" before a non-letter, is prose;
#   - HTML (a block or inline node) holding a <q> or <blockquote> tag, a character reference or a
#     quotation mark, any case;
#   - code, a link, an image, a footnote mark, inline HTML or emphasis inside a passage
#     (code_in_quote, link_in_quote,
#     html_in_quote, emphasis_in_quote: text the PDF holds differently, or not at all);
#   - in a block quote, any text outside a parsed passage, and any block but a paragraph;
#   - a fragment of fewer than RESEARCH_FRAG word tokens (0280's MIN_FRAG counts punctuation);
#   - a listed file that is missing, and one with no quote at all.
# A source's own [brackets] read as an insert, as in every quote, so a passage starts or stops
# around them. The cited page is printed and is not checked here: the log gives every PDF page
# the passage matched, for the meaning audit.
quoted <- Sys.getenv("QUOTED", unset = NA)
quoted <- if (is.na(quoted)) QUOTED_DEFAULT else strsplit(trimws(quoted), "[[:space:]]+")[[1]]
quoted <- quoted[nzchar(quoted)]
RESEARCH_FRAG <- 4L
RESEARCH_QUOTE <- paste0("\"([^\"]+)\"[[:space:]]*\\(([^[:space:],()]+),[[:space:]]*pp?\\.[[:space:]]*",
                         "([0-9ivxlc]+(?:[-", intToUtf8(0x2013), "][0-9ivxlc]+)?)(,[[:space:]]*OCR)?\\)")
# The marks a reader can take for quotation marks, from three defined sets: Unicode's
# Quotation_Mark property (PropList.txt), every character of the Basic Multilingual Plane that
# clean() turns into a quote mark, and every punctuation mark, symbol or modifier letter in planes
# 0 and 1 that Unicode classes as an initial or final quote (Pi, Pf) or whose name (stringi)
# names a quotation mark, quote, prime, ditto mark, geresh, gershayim, apostrophe, double acute,
# or a turned or reversed comma. Letters and combining marks
# are left out by their category, so Erdős and Wetʼsuwetʼen are text. The apostrophes (', U+2019,
# and the modifier letters U+02BB and U+02BC that BC place names use) are prose after a letter or
# digit, or as "'s" before a non-letter.
RESEARCH_QM <- c(0x22, 0x27, 0xAB, 0xBB, 0x2018:0x201F, 0x2039, 0x203A, 0x2E42, 0x300C:0x300F,
                 0x301D:0x301F, 0xFE41:0xFE44, 0xFF02, 0xFF07, 0xFF62, 0xFF63)
RESEARCH_APOS <- c(0x27, 0x2019, 0x02BB, 0x02BC)
RESEARCH_QM_NAME <- paste0("QUOTATION MARK|QUOTE|PRIME|DITTO|GERESH|GERSHAYIM|APOSTROPHE|",
                           "DOUBLE ACUTE|TURNED COMMA|REVERSED COMMA")
research_marks <- local({
  bmp <- setdiff(0x20:0xFFFD, c(0xD800:0xDFFF, 0xFDD0:0xFDEF))   # no surrogates or noncharacters
  ch <- vapply(bmp, intToUtf8, "")
  p01 <- setdiff(0x20:0x1FFFF, c(0xD800:0xDFFF, 0xFDD0:0xFDEF, 0xFFFE, 0xFFFF))
  ch01 <- intToUtf8(p01, multiple = TRUE)
  named <- grepl(RESEARCH_QM_NAME, stringi::stri_trans_general(ch01, "Any-Name")) &
    !stringi::stri_detect_regex(ch01, "^[\\p{Lu}\\p{Ll}\\p{Lt}\\p{Lo}\\p{M}]$")
  named <- named | stringi::stri_detect_regex(ch01, "^[\\p{Pi}\\p{Pf}]$")   # initial and final quotes
  sort(unique(c(RESEARCH_QM, bmp[clean(ch) %in% c("'", "\"")], p01[named])))
})
research_stray <- local({
  # the characters themselves, not \x{} escapes: R runs PCRE in UTF mode only when a string is
  # UTF-8, and an ASCII-only file with an escaped pattern is an invalid regular expression
  cls <- function(cp) paste0("[", intToUtf8(cp), "]")
  paste0("(*UCP)", cls(setdiff(research_marks, RESEARCH_APOS)), "|",
         "(?<![[:alnum:]])", cls(RESEARCH_APOS), "(?!s(?![[:alpha:]]))")
})
research_html <- paste0("(*UCP)(?i)<[[:space:]]*/?[[:space:]]*(?:q|blockquote)\\b|&|",
                        "[", intToUtf8(research_marks), "]")
research_parse <- function(path) {
  row <- function(line, key = NA_character_, page = NA_character_, quote = NA_character_,
                  src = NA_character_, status = NA_character_) {
    data.frame(file = path, line = line, citation_key = key, page = page, quote = quote,
               quote_source = src, status = status, stringsAsFactors = FALSE)
  }
  if (!file.exists(path)) return(row(NA_integer_, status = "file_missing"))
  lines <- readLines(path, encoding = "UTF-8", warn = FALSE)
  if (!all(validUTF8(lines))) return(row(which(!validUTF8(lines))[1], status = "file_not_utf8"))
  # footnotes on, as GitHub renders them: off, a footnote's text can read as a link definition or
  # an indented code block, which nothing checks
  doc <- xml2::read_xml(commonmark::markdown_xml(paste(lines, collapse = "\n"), extensions = TRUE,
                                                 sourcepos = TRUE, footnotes = TRUE))
  xml2::xml_ns_strip(doc)
  line_of <- function(node) {
    sp <- xml2::xml_attr(node, "sourcepos")
    if (is.na(sp)) NA_integer_ else as.integer(sub(":.*", "", sp))
  }
  out <- list()
  add <- function(r) out[[length(out) + 1]] <<- r
  # A leaf block's rendered text as characters, each with what holds it (t text, c code, l link,
  # h inline HTML, e emphasis; the innermost of higher rank wins) and its source line.
  rank <- c(t = 0, e = 1, h = 2, l = 3, c = 4)
  inline <- function(node, kind = "t") {
    nm <- xml2::xml_name(node)
    up <- function(k) if (rank[[k]] > rank[[kind]]) k else kind
    leaf <- function(ch, k) list(s = ch, k = rep(k, length(ch)), l = rep(line_of(node), length(ch)))
    if (nm == "text") return(leaf(strsplit(xml2::xml_text(node), "")[[1]], kind))
    if (nm %in% c("softbreak", "linebreak")) return(list(s = "\n", k = kind, l = NA_integer_))
    if (nm == "code") return(leaf(rep("x", nchar(xml2::xml_text(node))), up("c")))
    if (nm == "html_inline") return(leaf(rep("x", nchar(xml2::xml_text(node))), up("h")))
    # an inline node this walk does not know is read as HTML: inside a passage it fails
    k <- switch(nm, paragraph = , heading = , table_cell = kind, emph = , strong = , strikethrough = up("e"),
                link = , image = , fnref = up("l"), up("h"))
    parts <- lapply(xml2::xml_children(node), inline, kind = k)
    got <- list(s = unlist(lapply(parts, `[[`, "s")), k = unlist(lapply(parts, `[[`, "k")),
                l = unlist(lapply(parts, `[[`, "l")))
    # a link, image or footnote mark with no text still shows the reader something
    if (!length(got$s)) got <- leaf("x", k)
    got
  }
  for (h in xml2::xml_find_all(doc, "//html_block | //html_inline")) {
    if (grepl(research_html, xml2::xml_text(h), perl = TRUE)) {
      add(row(line_of(h), status = "html_quote"))
    }
  }
  # every text node is read through a leaf block below; one that is not would go unchecked
  for (t in xml2::xml_find_all(doc, "//text[not(ancestor::paragraph or ancestor::heading or
                                    ancestor::table_cell)]")) {
    add(row(line_of(t), status = "text_outside_a_block"))
  }
  for (b in xml2::xml_find_all(doc, "//block_quote//*[self::code_block or self::html_block or
                                     self::thematic_break or self::table]")) {
    add(row(line_of(b), status = "blockquote_text_outside_quote"))
  }
  for (b in xml2::xml_find_all(doc, "//paragraph | //heading | //table_cell")) {
    r <- inline(b)
    if (!length(r$s)) next
    for (i in seq_along(r$l)) {   # a line break's line is the line before it
      if (is.na(r$l[i])) r$l[i] <- if (i == 1) line_of(b) else r$l[i - 1]
    }
    m <- gregexpr(RESEARCH_QUOTE, paste(r$s, collapse = ""), perl = TRUE)[[1]]
    if (m[1] > 0) {
      st <- attr(m, "capture.start")
      ln <- attr(m, "capture.length")
      txt <- paste(r$s, collapse = "")
      cap <- function(i, j) substr(txt, st[i, j], st[i, j] + ln[i, j] - 1L)
      for (i in seq_along(m)) {
        at <- m[i]:(m[i] + attr(m, "match.length")[i] - 1L)
        q <- gsub("[[:space:]]+", " ", trimws(cap(i, 1)))
        src <- if (ln[i, 4] > 0) "ocr" else "text"
        frags <- fragments(q)
        words <- vapply(frags, function(f) sum(grepl("^[[:alnum:]]", f)), 0)
        held <- r$k[at]
        status <- if ("c" %in% held) "code_in_quote" else if ("l" %in% held) "link_in_quote" else
          if ("h" %in% held) "html_in_quote" else if ("e" %in% held) "emphasis_in_quote" else
            if (is.null(frags) || any(words < RESEARCH_FRAG)) "quote_fragment_too_short" else NA
        add(row(r$l[m[i]], cap(i, 2), cap(i, 3), q, src, status))
        r$s[at] <- " "
      }
    }
    left <- paste(r$s, collapse = "")
    stray <- gregexpr(research_stray, left, perl = TRUE)[[1]]
    if (stray[1] > 0) for (p in stray) add(row(r$l[p], status = "stray_quote_mark"))
    if (length(xml2::xml_find_all(b, "ancestor::block_quote")) && grepl("[^[:space:]]", left)) {
      add(row(r$l[regexpr("[^[:space:]]", left)], status = "blockquote_text_outside_quote"))
    }
  }
  if (!length(out) || all(is.na(do.call(rbind, out)$citation_key))) {
    add(row(NA_integer_, status = "no_quotes_in_file"))
  }
  do.call(rbind, out)
}
res_out <- do.call(rbind, c(list(research_parse("")[0, ]), lapply(quoted, research_parse)))
res_out$pdf_file <- res_out$pdf_pages <- rep(NA_character_, nrow(res_out))
for (i in which(is.na(res_out$status))) {
  r <- check_row(quote_row(res_out$citation_key[i], res_out$quote[i], res_out$quote_source[i]))
  res_out$status[i] <- r$status
  res_out$pdf_file[i] <- as.character(r$file)
  res_out$pdf_pages[i] <- as.character(r$pages)
}
res_out$several_pages <- grepl(";", res_out$pdf_pages)
res_pass <- res_out$status %in% c("verified_text", "verified_ocr")

if (!research_only) {
  # The link, both ways, on model_id x species x life stage x life-history form: the form is
  # part of a registry row's identity (knw_ip_read()), so a row for one form is not satisfied
  # by evidence for another. A blank form matches only a blank form.
  link_key <- function(x) {
    paste(x$model_id, x$species_code, x$life_stage, ifelse(is.na(x$life_history_form), "-",
                                                            x$life_history_form), sep = " / ")
  }
  ev_links <- unique(link_key(ev[!is.na(ev$model_id), ]))
  reg_links <- unique(link_key(reg))
  unregistered <- setdiff(ev_links, reg_links)   # evidence naming no registry row
  unread <- setdiff(reg_links, ev_links)         # registry rows with no thresholds

  # --- timing sources and coverage ---------------------------------------------
  timing <- knw_timing_read("data/life_history_timing.csv")
  t_keys <- unique(trimws(unlist(strsplit(timing$source[!is.na(timing$source)], ";"))))
  t_bad <- t_keys[!t_keys %in% group_items$citation_key]
  cov <- expand.grid(species_code = COVERAGE$species, parameter = COVERAGE$parameter,
                     stringsAsFactors = FALSE)
  cov$rows <- mapply(function(s, p) sum(ev$species_code == s & ev$parameter %in% p),
                     cov$species_code, cov$parameter)
  access <- data.frame(species_code = ACCESS$species, stringsAsFactors = FALSE)
  access$rows <- vapply(access$species_code, function(s) sum(ev$species_code == s & ev$parameter %in% ACCESS$parameter),
                        integer(1))

  valued <- !is.na(ev$value_min) | !is.na(ev$value_max)
  meets <- function(sp, cell) {
    hit <- ev$species_code == sp & ev$variable == cell$variable & ev$life_stage == cell$life_stage &
      (valued | ev$kind == "none")
    if (cell$variable == "degree_days") return(sum(hit & ev$metric %in% cell$window))
    b <- if (cell$side == "upper") "max" else "min"
    sum(hit & ev$bound %in% c(b, "range"))
  }
  thermal <- merge(data.frame(species_code = THERMAL$species), THERMAL$cells, by = NULL)
  thermal$rows <- vapply(seq_len(nrow(thermal)), function(i) meets(thermal$species_code[i], thermal[i, ]),
                         integer(1))
  meets_flow <- function(sp, cell) {
    hit <- ev$species_code == sp & ev$variable == cell$variable & ev$life_stage == cell$life_stage &
      (valued | ev$kind == "none") & !ev$unit %in% "m bankfull"
    sum(hit & ev$bound %in% FLOW$bounds[[cell$side]])
  }
  flow <- merge(data.frame(species_code = FLOW$species), FLOW$cells, by = NULL)
  skip_key <- function(d) paste(d$species_code, d$variable, d$life_stage)
  flow <- flow[!skip_key(flow) %in% skip_key(FLOW$skip), ]
  flow$rows <- vapply(seq_len(nrow(flow)), function(i) meets_flow(flow$species_code[i], flow[i, ]),
                      integer(1))
}   # the model links, timing sources and grids: the full run only

log_csv <- Sys.getenv("LOG", file.path("scripts", "logs", "habitat",
                                      paste0(format(Sys.Date(), "%Y%m%d"), "_literature_verify.csv")))
dir.create(dirname(log_csv), recursive = TRUE, showWarnings = FALSE)
reg_log <- file.path(dirname(log_csv), sub("(\\.csv)?$", "_ip_registry.csv", basename(log_csv)))
res_log <- file.path(dirname(log_csv), sub("(\\.csv)?$", "_research.csv", basename(log_csv)))
if (!research_only) {
  utils::write.csv(out, log_csv, row.names = FALSE, na = "")
  utils::write.csv(reg_out, reg_log, row.names = FALSE, na = "")
}
utils::write.csv(res_out, res_log, row.names = FALSE, na = "")

if (!research_only) {
  cat(sprintf("%d rows | %s\n", nrow(out),
              paste(names(table(out$status)), table(out$status), sep = " ", collapse = " | ")))
  if (any(!pass)) print(out[!pass, c("data_row", "citation_key", "quote_source", "status", "pdf_file")],
                        row.names = FALSE)
  cat(sprintf("registry: %d rows, %d quotes | %s\n", nrow(reg), nrow(reg_out),
              paste(names(table(reg_out$status)), table(reg_out$status), sep = " ", collapse = " | ")))
  if (any(!reg_pass)) print(reg_out[!reg_pass, c("data_row", "model_id", "quote_of", "status", "pdf_file")],
                            row.names = FALSE)
}
cat(sprintf("research: %d files, %d quotes | %s\n", length(quoted), sum(!is.na(res_out$citation_key)),
            paste(names(table(res_out$status)), table(res_out$status), sep = " ", collapse = " | ")))
if (any(!res_pass)) print(res_out[!res_pass, c("file", "line", "citation_key", "status", "pdf_file")],
                          row.names = FALSE)
if (any(res_out$several_pages)) cat(sprintf("research: %d quotes match on more than one PDF page (see the log)\n",
                                            sum(res_out$several_pages)))
if (research_only) {
  cat("wrote", res_log, "(ONLY=research: no evidence, registry, link, timing or grid check ran)\n")
  if (any(!res_pass)) quit(status = 1)
  quit(status = 0)
}
cat(sprintf("model links: %d evidence rows name no registry row, %d registry rows have no evidence row\n",
            length(unregistered), length(unread)))
for (u in unregistered) cat("  unregistered:", u, "\n")
for (u in unread) cat("  unread:", u, "\n")
cat(sprintf("timing sources: %d keys, %d unresolved in the group%s\n", length(t_keys), length(t_bad),
            if (length(t_bad)) paste0(": ", paste(t_bad, collapse = ", ")) else ""))
cat(sprintf("coverage: %d of %d species x parameter cells have a row\n", sum(cov$rows > 0), nrow(cov)))
if (any(cov$rows == 0)) print(cov[cov$rows == 0, c("species_code", "parameter")], row.names = FALSE)
cat(sprintf("thermal: %d of %d species x cells have a row\n", sum(thermal$rows > 0), nrow(thermal)))
if (any(thermal$rows == 0)) {
  print(thermal[thermal$rows == 0, c("species_code", "variable", "life_stage", "side", "window")],
        row.names = FALSE)
}
cat(sprintf("flow: %d of %d species x cells have a row\n", sum(flow$rows > 0), nrow(flow)))
if (any(flow$rows == 0)) {
  print(flow[flow$rows == 0, c("species_code", "variable", "life_stage", "side")], row.names = FALSE)
}
cat(sprintf("access: %d of %d species have an access-gradient row\n", sum(access$rows > 0), nrow(access)))
if (any(access$rows == 0)) cat("  none for:", paste(access$species_code[access$rows == 0], collapse = ", "), "\n")
cat("wrote", log_csv, ",", reg_log, "and", res_log, "\n")
if (any(!pass) || any(!reg_pass) || any(!res_pass) || length(unregistered) || length(unread) || length(t_bad) ||
    any(cov$rows == 0) || any(thermal$rows == 0) || any(flow$rows == 0) || any(access$rows == 0)) quit(status = 1)
