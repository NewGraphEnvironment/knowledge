# Code-check round 4 of #358: closing enumeration

Branch `358-backlog-move-34-zotero-tooling-after-mov` at `2b3ad296`, diff against `origin/main` (merge-base
`78bbd2ab`), `planning/` excluded. Mechanism under test (named by round 3): agreement on an identifier or a typical
member is taken as agreement on the whole it names.

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows skipped); the 25 H3s outside it not read.
- `code-check-r.md`: read in full the sections "Read-back shape must match write-back shape", "`on.exit()` at a
  script's top level never fires", "A `data-raw/` script must load the source tree, not the installed package",
  "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "`paste()` with a zero-length argument returns length
  ONE, not zero", "`strsplit()` drops a trailing empty field, so a trailing separator vanishes", "`identical()` on two
  reader results tests the reader, not the file", "`dbConnect(SQLite(), path)` CREATES the file, so a read has a write
  side effect", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`match()` treats NA as
  a matchable VALUE, so two unknowns join to each other", "Long non-ASCII text makes base R extraction crawl",
  "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never
  fires", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "Copy a live SQLite
  database with its `-wal`" (14), plus parts of 8 adjacent sections; 122 not read.
- `code-check-shell.md`: "Git plumbing calls whose default answers a different question" (the diff's only shell-level
  call is `git status --porcelain` through `system2()`); 76 not read.
- `code-check-spatial.md`: no heading's index line names a tool, shape or pattern this diff uses; 0 read, 101 not.

index, diff and changed files read from file.

## How the sets were built

- Set A: every `+` line of the branch diff in `.md` files outside `planning/` and `scripts/logs/` (52 lines) and every
  added comment or docstring line in `.R` and `.py` files (111 `#` lines plus the changed docstrings of `0153` and
  `data-raw/zotero_upload_check.py`), split into sentences; plus a repo search (outside `planning/archive/` and
  `scripts/logs/`) for each old fact: `snapshot()`, `49-row`/`49 row`, `zotero_key,`, `already in the collection`,
  `numChildren`, `key-named`, `harvest-named copy`, `existing_report_ids`, `WHICH COPY WINS`, `legacy Zotero`,
  `attachment->parent`, `maps legacy`.
- Set B: every place in the diff where one artifact stands for another (name, key, md5, page, regex, file name).
- Measurements, all read-only: a guarded copy of the group library through `cred::crd_zot_snapshot()` into the scratch
  directory (library 9); the three stores opened `read_only` (md5 of each identical before and after:
  fraser `642d874e…`, pine `f8356685…`, peace `970dc5ca…`, equal to the map's `store_md5`); the committed map and
  `data/corpus_tags.csv`; one mutation of `doc_name()` in a detached worktree (removed after).

## Set A: claims

Sentences with no checkable claim (section rules, `# ---- the stores ----` style headings, `RUN` lines restating the
invocation, issue references alone): 21, grouped as "no claim".

| # | Where | Claim | Verdict and evidence |
|---|---|---|---|
| A1 | CLAUDE.md:108 | map: one row per document of fraser, pine, peace, joined to its item where one is found | holds: 405 rows = 283 + 5 + 117 store documents (counted in the stores); 390 joined, 15 `ambiguous`/`none` |
| A2 | CLAUDE.md:279 | the three stores cred did not build (fraser, pine, peace) carry no item record | holds: the same three `0150` refuses as holding documents from outside Zotero storage |
| A3 | CLAUDE.md:280-281 | the map joins each of their documents to its item and report id where one is found; `ambiguous`/`none` say where not | holds (join_one; counts as A1) |
| A4 | CLAUDE.md:281-282 | `twin_same`: which non-harvest copy holds its harvest twin's text, the only copies `0156` drops | holds: `0156` drop = inner join on `twin_same == "TRUE"` only |
| A5 | CLAUDE.md:282-283 | each row names its store copy (`store_md5`); `0154` and `0156` refuse another | holds: both compare `unique(km$store_md5)` with `tools::md5sum()` of the store and stop |
| A6 | CLAUDE.md:283 | `peace` is key-named but for 4 harvest-named `MACK` documents | holds: 113 `zotero-key`, 4 `MACK__*.pdf` `harvest`; "never deduped; the manifest says so" pre-existing, not re-read |
| A7 | CLAUDE.md:301 | `collection_keys()` and `0280` read through cred's copy; `0270`'s `db()` alone keeps its own guard | holds: every reader of `zotero.sqlite` grepped; `zotero_library_triage.py` and `0276` read through `0270`'s `db()`; `store_key_map.R` reads through cred (not named; the sentence is not exhaustive) |
| A8 | CLAUDE.md:305 | `zotero_copy_check.R` runs cred's snapshot and read path and `0270`'s guard | holds: `guards` list (cred guard, cred read, `0270 db()`) |
| A9 | CLAUDE.md:307 | each piece measured by removing it from the three scripts' guards as they stood on 2026-10-31 | holds: the check's `guards` at `504f3722` (2026-10-31) are `0280 snapshot()`, `0150 snapshot()`, `0270 db()` |
| A10 | data-raw/README.md:57 | one row per document of the three stores cred did not build | holds (A1) |
| A11 | data-raw/README.md:58-59 | joined to its group item and report id where found; `ambiguous`/`none` rows say where not | holds |
| A12 | data-raw/README.md:59-60 | joined by the harvest name's report id, a key-named file's attachment key, or a checked list | holds (join_one's three arms; LISTED stops unless one live item holding a PDF) |
| A13 | data-raw/README.md:60-62 | twin verdict for a non-harvest copy of a report its store holds under its harvest name; the only copies `0156` drops | holds |
| A14 | data-raw/README.md:62-63 | reads Zotero through `crd_zot_snapshot()` and the stores read-only (`RAG_DIR=`) | holds (`read_only = TRUE`, `SQLITE_RO` on the folded copy) |
| A15 | data-raw/README.md:63 | refuses to run with its own code uncommitted | holds (`git status --porcelain -- data-raw/store_key_map.R`; accepted shape) |
| A16 | data-raw/README.md:64 | rerun after any ingest into those stores, before `0154` and `0156` | holds (instruction; both refuse a stale md5) |
| A17 | research/README.md:12 | guard lives in cred (0150 since #306, 0280 since #337) and `0270`'s own | holds |
| A18 | research/zotero_database.md:3-8 | since #337 the check runs cred's guards and `0270`'s (`20261206_zotero_copy_check.txt`) | holds: the log exists, prints cred 0.17.0, names no `0280` guard |
| A19 | research/zotero_database.md:41 | `0280` reads through it the same way since #337 | holds: `crd_zot_snapshot("~/Zotero", tries = 6)` up to 6 times 15 s apart, as `collection_keys()` |
| A20 | research/zotero_database.md:41-42 | its three logs byte-identical to its own guard's on one Zotero state (2026-12-06) | holds: findings.md "Batch 48, #337": `cmp` identical, Zotero files' mtime and size unchanged across both runs |
| A21 | research/zotero_database.md:58-59 | measured on the three scripts' guards as of 2026-10-31 (`0270`, `0280`, `0150`), of which only `0270`'s remains | holds (A9; only `0270`'s `db()` remains in the tree) |
| A22 | scripts/README.md:27 | `store_key_map.R` joins fraser, pine and peace's documents -> the map | holds |
| A23 | scripts/README.md:28-29 | rerun after an ingest or `0156` run; `0154` and `0156` both refuse a store whose md5 is not `store_md5` | holds |
| A24 | scripts/README.md:260 | one listing of the collection, live children only, each with its `md5` | holds: code; measured read-only on one collection (findings.md, `/collections/<key>/items` lists the live child with `md5`, omits the trashed one) |
| A25 | scripts/README.md:261-262 | report id read in either form the library uses (three spellings), parent items only | holds: all 811 Extra/url values in the group carrying "reportid" enumerated; every occurrence is one of the three spellings except one `tex.reportid:` in a parent's Extra (lower case, missed), whose url carries the same id; no parent carries two ids; children skipped |
| A26 | scripts/README.md:262-263 | Filed: one parent holding a live attachment with a stored file: skipped, partial included | holds (sort_reports; accepted) |
| A27 | scripts/README.md:263-266 | Re-file: attached to that parent; children re-read; a held name not attached twice; empty one of a document's name trashed once its file lands | holds (file_report; trash `empty_only`; cases w, aa) |
| A28 | scripts/README.md:266 | Ambiguous: printed with keys, skipped | holds (case x) |
| A29 | scripts/README.md:266-267 | New: no parent in two listings, so a parent a paged read missed gets no twin | holds (second listing before filing; case ae) |
| A30 | scripts/README.md:267 | `--dry-run` prints the sets with the parent keys and writes nothing | **wrong in part**: the filed set is printed only as a count in the header line; its report ids are never printed. Writes nothing: holds |
| A31 | scripts/README.md:272-274 | a later `0153` re-file clears an empty attachment of a document's name once that file lands; any other waits | holds (conditional on a re-file) |
| A32 | scripts/README.md:287 | `0154`'s columns | holds: `data/corpus_tags.csv` header is exactly that list |
| A33 | scripts/README.md:288 | `origin_kind` read from the file name: harvest, zotero-key, filename | holds (0154's regexes; same patterns as the map's) |
| A34 | scripts/README.md:295-296 | reportId from the name, else from the map, so a key-named or filename-named document is not read as un-farmed | holds (coalesce; 21 non-harvest rows of fraser gain an id) |
| A35 | scripts/README.md:302-303 | `0156` drops only a `twin_same` document and keeps the harvest-named copy | holds |
| A36 | scripts/README.md:303-304 | a shared reportId alone is not a duplicate: a key-named copy can be another document | holds: `KAW3R6X7.pdf` and `P69J24RE.pdf` are `twin_same` FALSE |
| A37 | scripts/README.md:339 | cred records each document's item instead | holds (cred >= 0.13.0 item record, #14) |
| A38 | scripts/0150-store.R:47-50 | the three stores carry no such record; the map joins each document where found; 0154 and 0156 read it | holds |
| A39 | 0153 docstring:24-27 | matched to parent items of the collection by report id in Extra or url, either form the library uses | holds (A25) |
| A40 | 0153 docstring:27 | each report falls in one of four sets, printed per collection | holds (header line per collection) |
| A41 | 0153 docstring:28-31 | filed; a report with some documents attached reads as filed; telling partial needs an EcoCat read per report | holds (accepted) |
| A42 | 0153 docstring:32-34 | re-file: no stored file; documents attached to that parent, no new item | holds (case u) |
| A43 | 0153 docstring:35-36 | ambiguous: printed with keys, skipped | holds |
| A44 | 0153 docstring:37 | new: no parent in two listings: a new item is filed | holds (non-dry run) |
| A45 | 0153 docstring:38-41 | trashed attachments not counted: the listing returns live children with md5, `numChildren` counts trashed | holds (measured, findings.md #334; code also skips `deleted`) |
| A46 | 0153 docstring:43 | `--reports COTR:48,80;FRAN:80,...` | holds (parser splits `;`, then `:`, then `,`) |
| A47 | 0153 docstring:49-50 | `--dry-run` prints the four sets per collection, with re-file and ambiguous parent keys, and writes nothing | **wrong in part**: as A30, the filed set is a count only |
| A48 | 0153:170-173 | `#` in EcoCat names (59949's), a raw href's fetch reads it as a fragment (404); `%` kept safe so an existing escape is not doubled; `doc_name()` unquotes back to the same name | holds: the live log names the document; `quote(safe="/%")`; `doc_name()` is `unquote(last segment)[:120]` (but see B5: no case calls it) |
| A49 | 0153:196-210 | the listing returns parents and live children with md5; a parent holds a file when a live attachment has md5; ids read from parents only | holds (code; case z) |
| A50 | 0153:207-210 | an offset read can skip an item shifted by a write between pages; dateAdded keeps an added item from doing so; the caller lists again before creating a parent | holds (scope stated; only `new` is re-listed, as written) |
| A51 | 0153:236 | sort_reports returns the four sets | holds |
| A52 | 0153:352-354 | an empty attachment is cleared by a later 0270 run, or by a 0153 re-file once a file of its name lands | holds |
| A53 | 0153:395 | `doc_name()`: the attachment name 0153 gives a document, unquoted, 120 characters | holds (`upload()` sets `title` and `filename` to it) |
| A54 | 0153:399-401 | `live_children()`: held names (filename or title with md5), empty names; None on a failed read | holds |
| A55 | 0153:418-421 | `file_report(parent=)`: no item created; children re-read; held names skipped; empty ones trashed `empty_only` once the file lands | holds |
| A56 | 0153:534-536 | a parent missed by one paged read gets no second parent: create only a report missing from a second listing | holds (case ae) |
| A57 | 0154:22-24 | output columns; origin_kind from the name; report_id the name's, else the map's | holds (A32-A34) |
| A58 | 0154:28-30 | INPUT: `RAG_DIR=`; the map's rows, rerun the map after an ingest | holds |
| A59 | 0154:87-88 | an earlier build downloaded PDFs by attachment key (e.g. `T4S54PZH.pdf`), some ingested under their own name | holds as history: `T4S54PZH` is a group attachment key (the 59949 log); no current store document has that name, and the sentence is past tense; 6 filename-named documents today |
| A60 | 0154:88-90 | without the map they look un-farmed (the McGregor reports, first run) | holds as history |
| A61 | 0154:90-92 | the map gives each document a reportId: a harvest name's own, else the joined item's (blank where none, or `ambiguous`/`none`) | holds: harvest rows carry `name_rid` whatever the join; non-harvest rows carry the parent's single id or NA |
| A62 | 0154:93-94 | rows describe one copy named by `store_md5`; another is refused | holds |
| A63 | 0154:139-140 | a shared report id is not a duplicate by itself; `twin_same` says which are the same text; `0156` drops those | holds (A36) |
| A64 | 0156:15-20 | which copy goes: `twin_same` TRUE, not harvest-named, twin in the same store; the harvest copy stays; a report is 3 to 19 documents, only the first PDF harvested; FALSE and NA are not dropped | holds: all 5 NA rows have empty text on both sides; 2 FALSE; 11 TRUE |
| A65 | 0156:28 | INPUT: the store's rows of the map | holds |
| A66 | 0156:52-53 | the verdicts were measured on one copy; on another a same-named document may hold other text | holds (rationale; md5 check) |
| A67 | 0280:53-54, 58 | needs cred >= 0.13.0 for `crd_zot_snapshot()`: the file and its `-wal`, folded | holds (installed cred 0.17.0 source: copies the pair, folds by `wal_checkpoint(TRUNCATE)` and `journal_mode = DELETE`) |
| A68 | 0280:135-141 | copies with the `-wal`, keeps the pair only when neither moved, folds; refuses a try Zotero wrote during; called up to 6 times 15 s apart as `collection_keys()` | holds (cred source; `0150` lines 89-95) |
| A69 | zotero_copy_check.R:29-32 | guards: cred's snapshot (0150 since #306, 0280 since #337), cred's read path, `0270`'s `db()`, the one script with a guard of its own | holds (A7, A8) |
| A70 | zotero_copy_check.R:42-43 | cred's guards 3 tries 0.5 s apart; `0270`'s `db()` 500 tries 5 ms apart | holds (line 304: `tries = if cred 3 else 500, wait = 0.005`) |
| A71 | zotero_copy_check.R:128-129 | cred's called as installed; `0270`'s `db()` loaded from its script, never retyped | holds |
| A72 | zotero_copy_check.R:187-188 | `py_guard()` counts `0270`'s `shutil.copyfile()` calls, main then `-wal`, so `on` lands between the same two copies | holds (`0270` lines 116-118; cred's `pair` order main then `-wal`) |
| A73 | zotero_upload_check.py:5-6 | checks 0153's `upload()` and re-filing and 0270's PDF handling, no network | holds |
| A74 | zotero_upload_check.py:12-15 | fake follows the API as measured: children and collection listings omit trashed children; the collection listing lists each parent followed by its live children, paged | holds for omission and paging (measured); the parent-then-children order is the fake's, not measured on the API (0153 asks `sort=dateAdded`); nothing in 0153 reads the order (it collects `held` across all pages first): harmless |
| A75 | zotero_upload_check.py:15-17 | `numChildren` on `/items/top` counts trashed children; an md5 only once registered | holds (measured) |
| A76 | zotero_upload_check.py:17-18 | stubbed `report_page()` returns two chosen documents; `fetch()` serves their bytes | holds (`select_docs` takes `report_<id>.pdf` as main and the `.xls` as data) |
| A77 | zotero_upload_check.py:19-20 | cases (u)-(ac) run 0153's own `__main__` via `ast` | holds ((ae) does too; the sentence does not say otherwise) |
| A78 | zotero_upload_check.py:45-54 | cases (u) to (ac) and (ae) as described | each holds against its case body and the 31/31 log |
| A79 | zotero_upload_check.py:56-58 | (ad) report_page() percent-encodes `#`, keeps an escape, **and `doc_name()` gives the name back** | **wrong**: case_ad computes the name inline (`urllib.parse.unquote(docs[0].rsplit("/", 1)[-1])[:120]`, line 564) and never calls `z.doc_name()`; with `doc_name()` mutated to return the quoted segment, the check prints 31 of 31 passed (detached worktree, measured) |
| A80 | store_key_map.R:3-6 | the three stores were built from a harvest and from PDFs downloaded by name; 0154 reads its report ids, 0156 its twin verdicts | holds (store origins: harvest directories, `_pdfs/<store>` key downloads, a named-PDF directory for pine) |
| A81 | store_key_map.R:9-12 | harvest join: parents carrying the id (three spellings); several: the extent-collection parent holding a file when exactly one; else ambiguous with every key | holds (join_one; 10 ambiguous fraser rows) |
| A82 | store_key_map.R:13-15 | zotero-key: the attachment's parent when live, its id; a trashed attachment still names its work: peace's `XDKIU3UA` is Stuart & Chislett 1979's textless scan, trashed when an OCR'd PDF replaced it | holds: `XDKIU3UA` deleted, parent `6JK88BUF`, whose live PDF is the `_ocr` file |
| A83 | store_key_map.R:16-19 | filename: LISTED; one live item holding a PDF; title printed; an entry added only once identified from text or, with no text, a name only one item fits | holds for the code; per entry, A86-A91 |
| A84 | store_key_map.R:20-21 | a document that joins nothing is a printed `none` row; every item resolved inside the group | holds (libraryID filter on every query) |
| A85 | store_key_map.R:23-25 | twin: TRUE at >= 95 % shingles each way, FALSE when both hold text and do not, NA when either holds none | holds on the data (all NA rows have 0 characters on both sides); the code also gives NA under 5 words, the safe direction |
| A86 | store_key_map.R:57 | `fraser/0.pdf`: the 2016 Batnuni-area assessment (title page): `WILL__52388.pdf`'s text | holds: text opens with that title; the listed item's PDF is stored as `WILL__52388.pdf`; `twin_same` TRUE |
| A87 | store_key_map.R:59 | culling: the item's PDF carries the file name; text matches | holds for the name (stored file of the same name) |
| A88 | store_key_map.R:61 | fwcp: two items hold the text (`DWW6U2TF`, `WVTFGPUT`); this one's PDF carries the name | holds (`WVTFGPUT`'s stored file has the name; `DWW6U2TF` holds another file name) |
| A89 | store_key_map.R:63 | guppy: Peace River crossing inventory 2006 (title page); PDF carries the name | holds |
| A90 | store_key_map.R:65 | stuart_chislett: no text in the store; the only Stuart & Chislett 1979 Sukunka grayling item | holds: 0 characters; one live group item of that title |
| A91 | store_key_map.R:67 | tredger: no text; the item's PDF carries the name | holds: 0 characters; stored file of the same name |
| A92 | store_key_map.R:71 | COLLECTIONS read from 0153's source, one copy | holds: 9 entries parsed = 9 keys in 0153's `COLLECTIONS` (AST) |
| A93 | store_key_map.R:107 | live parent items (neither attachment nor note) | holds as stated; the set also holds annotation items, which carry no Extra, url or citation key and join nothing |
| A94 | store_key_map.R:118 | every attachment, with whether it and its file are live | holds |
| A95 | store_key_map.R:27-36 | COLUMNS, INPUT, OUTPUT | holds: CSV header is exactly the listed columns; `store_md5` per store equals each store file's md5 |

Copies elsewhere of facts the branch changed:

| # | Where | Text | Verdict |
|---|---|---|---|
| C1 | scripts/0152-rag-add-harvest.R:12-15 | key-named docs cannot be mapped to a reportId from the filename, so a report present only under a key may slip through as a near-dup | holds: `0152` dedups by the harvest name alone and reads no map |
| C2 | planning/backlog.md:72-73 | "`0280` keeps its own `snapshot()`; `existing_report_ids()` reads `numChildren`; the map holds 49 rows" | holds as a dated record (`Verified: 2026-12-04 … against origin/main 09fd5291`) |
| C3 | planning/backlog.md:902-910 (move 49) | plan text: a map read "without changing `origin_kind`"; `peace` rebuilt; "Eleven documents are named by filename" | plan and issue premise, not a statement about the tree; `task_plan.md` records the 11 as #14's count and today's as 6; outside the diff's prose |
| C4 | NEWS.md:19 | `0150` reads Zotero through `crd_zot_snapshot()` | holds (release history) |
| C5 | every other hit of the searched phrases | `planning/active/` records of this branch | records of the work, not claims about the tree |

Out of scope, pre-existing and unchanged by the branch (noted, not findings): `scripts/0156-rag-dedup.R`'s header says
OUTPUT "compacted" and HOW "we compact by copying the database", while its body says it is not compacted; the `0153`
section of `scripts/README.md` and `0153`'s "WHY ALL DOCUMENTS" say every document is attached, while the default
policy attaches the main PDF and data files only.

## Set B: joins

| # | Where | Links | What would make them disagree | Verdict |
|---|---|---|---|---|
| B1 | 0153 `RID_RE` on collection parents | a parent's Extra/url ↔ the report id 0153 writes | a parent carrying another report's id, or a spelling the regex misses | harmless, measured: 811 values in the group, every occurrence one of the three spellings but one lower-case `tex.reportid` whose url carries the same id; 0 parents carry two ids |
| B2 | 0153 `ids_from_store` / map `RE_HARVEST` / 0154's regex | a harvest file name ↔ extent and report id | divergent patterns | guarded: one pattern `^([A-Za-z]+)__(\d+)\.pdf$` in all three; no leading-zero ids in the map |
| B3 | 0153 `/collections/<key>/items` | a listing ↔ every parent and live child of the collection | children not listed; a write between pages shifting an item | measured (live dry run: 27 of 32 BOWR filed, which needs children listed); the shift is race-only (0153 writes nothing to a collection while listing it), documented, and `new` is re-listed; a missed child turns filed into re-file, where `live_children()` re-reads and skips held names: harmless |
| B4 | 0153 `sort_reports` | one parent holding any file ↔ report filed | partial filing | accepted |
| B5 | 0153 `doc_name(u)` ↔ attachment `filename`/`title` | a document ↔ the attachment that holds it | names written by another route; a change to `doc_name()` | the comparison itself: harmless (both sides use `doc_name()`; another route's name only re-attaches a document on a re-file); the round trip `report_page()` → `doc_name()` for an escaped name: **unguarded** by its test: case (ad) checks an inline copy of `doc_name()`'s body; mutating `doc_name()` leaves 31/31 (finding 1) |
| B6 | 0153 empty-attachment trash by name | a live empty attachment of a document's name ↔ that document's failed upload | a file lands on it after the read | guarded: `trash(empty_only=True)` re-reads and refuses one holding a file (case t) |
| B7 | 0153 `report_page` percent-encoding | EcoCat href ↔ fetch URL ↔ attachment name | a literal `%` that is not an escape | harmless: fetch fails loudly (`fetch-fail`), as before the change; encoding cannot create or break a `report|final` or SUPPORTING match (hex digits only) |
| B8 | 0153 second listing | first listing's `new` ↔ second listing's `new` | an item missed by both | accepted residue (left for the next run) |
| B9 | map `basename(origin)` ↔ 0154/0156 `file` | a document's base name ↔ its row | two documents of one base name | guarded: the map stops on a duplicate; 0154/0156 hold the store to `store_md5` |
| B10 | `store_md5` ↔ "the copy the verdicts describe" | whole-file md5 ↔ document texts | any byte change | guarded: equality refuses any other copy (a no-content byte change refuses, the safe side); a duckdb `.wal` beside the store is outside the md5, but new documents then fail `0156`'s missing-document check and a removed one only drops a join: harmless |
| B11 | map harvest join | `name_rid` ↔ parents' ids, collection membership, `holds_file` | an unrelated item carrying the id | harmless: measured (B1); nothing downstream reads a harvest row's `item_key` (0154 takes the name's id; 0156 reads only twin rows) |
| B12 | map zotero-key join | file stem ↔ attachment key inside the group | a key from another library | guarded: resolved within library 9; a miss is a printed `none` row; any twin verdict rests on text |
| B13 | map LISTED | store/file ↔ citation key | a key naming another item | guarded: exactly one live group item holding a PDF or stop; unused entries stop; entries are human judgements (A86-A91 checked) |
| B14 | map twin | non-harvest row's report id ↔ the harvest row of that id in the same store | an item id on the wrong report | guarded: the verdict is the text comparison, not the id; more than one harvest row stops |
| B15 | 0156 drop | map `file`/`twin_same` ↔ store `doc_id` | stale map, missing documents, absent twin | guarded: md5 equality, missing-document stop, twin-presence stop |
| B16 | 0154 report id | map `file` ↔ store document | stale map | guarded: md5 equality |
| B17 | 0154 vs map `origin_kind` | two copies of the same regexes | one edited | harmless today: identical patterns |
| B18 | map COLLECTIONS from 0153's source | parsed dict ↔ 0153's dict | an entry in another spelling | harmless: 9 = 9 measured; a dropped entry only turns a pick into `ambiguous`; an empty parse stops |
| B19 | 0280 / map snapshot path | `crd_zot_snapshot()` result ↔ `unlink(dirname(snap))` | cred returning a file in the session tempdir | guarded: cred 0.17.0 creates `dest` as its own directory (`tempfile(prefix)`, `dir.create`) and returns `dest/zotero.sqlite` |
| B20 | upload check `run_main` | 0153's `__main__` ↔ the module the fake patches | two main blocks; a copy of 0153 | guarded: asserts one block; runs in `z.__dict__`, whose `api`, `fetch`, `report_page` are the fake's |
| B21 | copy check `py_guard` vs `cred_guard` | the `on`-th copy in each | different copy order | guarded: main then `-wal` in both (A72) |
| B22 | re-file `chosen` ↔ what was filed | default policy ↔ an earlier `--all-docs` filing | different policy | harmless: re-file happens only when no file is held |

## Findings

1. **[fragile]** `data-raw/zotero_upload_check.py:58`, `:564` — case (ad) says it shows `doc_name()` gives the name
   back, but it computes the name with its own copy of `doc_name()`'s body
   (`urllib.parse.unquote(docs[0].rsplit("/", 1)[-1])[:120]`) and never calls `z.doc_name()`. No other case has an
   escaped document name, so nothing tests `doc_name()`'s unquote: with `doc_name()` changed to return the quoted
   segment, `python3 data-raw/zotero_upload_check.py` printed "31 of 31 passed" (measured in a detached worktree).
   Such a change would name every attachment of an escaped EcoCat document `…%20…%23…` with no test going red. Fix:
   call `z.doc_name(docs[0])` in case_ad.
   - **Rule:** `code-check.md`, "A fixture that cannot reach the failure mode" (a test that redefines the function
     holding the guard runs a copy of it: call the shipped function).

2. **[fragile]** `scripts/0153-reports-to-zotero.py:49` and `scripts/README.md:267` — "`--dry-run` prints the four
   sets per collection" / "prints the sets with the parent keys": the dry run prints the new ids, each re-file with its
   parent, each ambiguous report with its parents, and the filed set only as a count in the header line. A reader
   checking which reports a run will skip gets no list. The upload check's own case (ac) states it correctly ("prints
   the new, re-file and ambiguous sets"). Fix: say the filed set is counted, or print it.
   - **Rule:** `code-check.md`, "A guard's scope, escape hatches, and remedies" (a restatement naming its population by
     a member list or universal quantifier is checked per member).

All other Set A sentences hold and all other Set B joins are guarded or harmless.
