# Code-check round 4 of #374 (branch diff e0eafede...HEAD, HEAD f8f94a8c)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms`, table rows skipped. Applied below: "A guard's
  scope, escape hatches, and remedies" (its compression and termination paragraphs), "A fix lands in one of two
  callers that share a harness", "Written data outlives the fix", "Serialization loses meaning silently", "One fact
  derived twice". From `## Rules that stand alone`: "Documentation Staleness". The rest of that part, Security, and
  Spreadsheets and PDFs not read (about 25 headings): the diff uses none of their tools.
- `code-check-r.md`, by heading: "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a
  `tryCatch(error =)` around it never fires", "`on.exit()` at a script's top level never fires", "`match()` treats NA
  as a matchable VALUE, so two unknowns join to each other", "`sort()` and `order()` collate by `LC_COLLATE`, so a
  canonical form is locale-dependent", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and
  `no` are", "`dbConnect(SQLite(), path)` CREATES the file, so a read has a write side effect", "CSV whitespace:
  `trim_ws` and `strip.white` do not do what the name suggests". About 140 headings not read: the diff uses none of
  their tools.
- `code-check-shell.md`, `code-check-spatial.md`: no heading read. The diff changes no shell script and no spatial
  code.

## (1) Round 3's five fixes, checked against the code and logs

| fix | text at HEAD | verdict | evidence |
|---|---|---|---|
| 1 | `scripts/README.md:782`: "A farm target names one of them" | holds | `0161:58-62` refuses a joined code; `0161:106-111` keeps the target's group |
| 2 | `scripts/README.md:308-311`: "`fraser` is built from what this files, so a harvested report that is not filed never reaches the store" (+ dated history) | conclusion holds; **premise stale** | finding A: `fraser` is also built from `regions/fraser`, which `0153` never files into |
| 3 | `scripts/README.md:790-792`: "`fraser` is built from the PDFs it files"; (b) cut to the FPCI spreadsheets | (a), (b) hold; **"built from the PDFs it files" stale** | finding A; (b): cred ingests PDFs only (build list "323 PDFs", update log) |
| 4 | `scripts/0154-corpus-tag.R:101-107`: the map gives "the reportId of its Zotero item (blank where the item carries none) and a watershed group" | holds | `store_key_map.R:118-121,137-142`; 33 blank (`scripts/logs/rag/20261215_store_key_map.txt:6`) |
| 5 | `scripts/0150-store.R:51`: "(fraser for an item in regions/fraser alone)" | **stale ("alone")** | finding B: 3 of the 24 `fraser` rows' items sit in other collections too |

## Findings

- **[severity: fragile]** `scripts/README.md:18`, `scripts/README.md:308`, `scripts/README.md:791`,
  `scripts/0153-reports-to-zotero.py:9-10` — four copies name what `0153` files as `fraser`'s source ("the fraser store
  is built from what it files"; "`fraser` is built from what this files"; "`fraser` is built from the PDFs it files";
  "the fraser store is built by cred from the collections this files into"). `0153` files only into its nine extent
  collections (`COLLECTIONS`, `0153:81-85`; any other code is refused, `:703`, `:791`), while the build list is
  `regions/fraser` plus those nine (`scripts/README.md:212-214`, which itself says "and the items filed in
  regions/fraser itself"; `CLAUDE.md:305-306`; `NEWS.md:3`; `0150-store.R:47`). Measured at HEAD: 24 of the 255
  documents come from items in `regions/fraser` and no extent collection (`data/zotero_key_map.csv`, group `fraser`),
  among them non-EcoCat literature with no report id; and 33 documents' items carry no report id
  (`scripts/logs/rag/20261215_store_key_map.txt:6`), while every item `0153` creates gets `EcoCat reportId: <id>` in
  its Extra (`0153:538-539`). So a third of a hundred-odd documents never passed through `0153`. Round 3's fix 2 and fix
  3 wrote two of these copies; the other two (`:18`, the `0153` docstring) were marked "holds" in round 3's table. This
  is round 3's kind 3 (a copy that lost the qualifier its siblings carry). A reader taking these at their word expects
  every `fraser` document to be an EcoCat report with a report id and an extent, which 33 and 24 rows contradict.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "Documentation Staleness"
- **[severity: fragile]** `data-raw/store_key_map.R:17-19` and `:124`, `scripts/0150-store.R:51`, `CLAUDE.md:309-310`,
  `data-raw/README.md:89`, `NEWS.md:3` — six copies state the region case as an item "in `regions/fraser` alone"
  (`store_key_map.R:19`: "for an item in that collection alone, else blank"). The code (`store_key_map.R:125-130`)
  gives `fraser` to any item in `regions/fraser` and in no extent collection, whatever other collections hold it. Read
  against a copy of the group library (2026-12-15, the cred-snapshot-style pair copied with its `-wal`), 3 of the 24
  items whose rows read `fraser` also sit outside the build list: two in `species/chinook`, one in `regions/mackenzie`
  and `Fisheries/peace` (item keys `AR6FBVQ7`, `XIH7YESL`, `JK7APJ2G`). By the header's own three-way rule those three
  would be blank; the map gives them `fraser`. The sentences hold only if "alone" is read as "of the build's ten
  collections", which none of them says. Round 3 praised these copies for keeping the case; fix 5 copied the word.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a comment worded more narrowly than the
    code reaches; compression)

No code defect found in `store_key_map.R`, `0154`, `0161` or `0153`'s argument handling against the R rules listed:
every `system2` status is read; `on.exit` sits inside the `lapply` function only, and the snapshot is removed by
`unlink()` at top level; `match()` gets no NA key (`id` is checked `anyNA` first, and a missing item stops at `gone`);
each joined code uses `sort(method = "radix")`; `0154`'s `read_csv` trims a map `file` with edge whitespace, which
fails toward the `lacks` stop, not a silent join; `0161`'s joined-code refusal runs before any row is flattened.
Not counted (predates the branch): `0161:22` ("else first, flagged *-ambig") against `choose()` returning `NULL`.

## (2) Enumeration at HEAD

Candidate set: round 3's two tables (its part 1, 37 rows, and part 2, 18 rows), extended with every sentence
f8f94a8c wrote (rows marked `f8f9`) and re-verified at HEAD, line numbers re-read at f8f94a8c. Rows that round 3
held as one and that carry two facts with different verdicts are split. Plus two copies a search for "ingest" found.

### Part 1: sentences the branch wrote or changed

| # | place | claim | verdict | evidence |
|---|---|---|---|---|
| 1 | `CLAUDE.md:3-4` | reports filed to Zotero → stores built by cred → content tags | holds | `0153` → `0150` → `0154` |
| 2 | `CLAUDE.md:128-130` | key map: one row per `fraser` document from cred's item record, item, report id, group; read by `0154` | holds | `store_key_map.R:56-75,140-142`; 255 rows |
| 3 | `CLAUDE.md:286-287` | after a build or an update the local md5 differs | holds | `0150` push path |
| 4 | `CLAUDE.md:292-293` | update refuses a store with documents outside Zotero storage (a harvest store) | holds | `0150-store.R:216-219` |
| 5 | `CLAUDE.md:304-307` | name carries no group; `fraser` cred-built from `regions/fraser` + nine extents; harvest store archived, key `rag_fraser` | holds | `scripts/README.md:212`; `data/archive_index.csv` (1 `rag_fraser` row) |
| 6 | `CLAUDE.md:307-311` | map gives report id and group: extents, `;`-joined, "`fraser` for one in `regions/fraser` alone"; `0154` refuses another md5 | **stale** ("alone") | finding B; rest holds (`0154:117-120`) |
| 7 | `CLAUDE.md:353-356` | harvest takes the first PDF; `0153` files main PDF and data files "to Zotero, from which `fraser` is built" | holds | "which" is Zotero; `0153` docstring |
| 8 | `CLAUDE.md:360-363` | a farm target names one group; `corpus_tags.csv` joins with `;`; `0161` refuses a joined code | holds | `0161:58-62` |
| 9 | `NEWS.md:3` | 255 documents, 37,829 chunks, all `ok`; 25 gained the harvest PDF; 60 items leave until #437; retirements; archive | holds | check, push, update logs; compare log |
| 10 | `NEWS.md:3` | "`fraser` for an item in `regions/fraser` alone" | **stale** | finding B |
| 11 | `data-raw/README.md:86-88, 89-92` | one-to-one record, item, key, report id; `RAG_DIR`/`STORES`/`OUT`; refuses uncommitted; rerun after build/update | holds | `store_key_map.R:33-75` |
| 12 | `data-raw/README.md:88-89` | group: extents (0153's), `;`-joined, "`fraser` for one in `regions/fraser` alone" | **stale** ("alone") | finding B |
| 13 | `data-raw/README.md:94-99` | compare script; shingles; skipped PDFs; runs at a harvest-map commit; its output path | holds | `store_rebuild_compare.R:60-72`; compare log |
| 14 | `scripts/README.md:18` | `0153` "do not skip: the fraser store is built from what it files" | **stale** | finding A |
| 15 | `scripts/README.md:19` | `0150 ACTION=update STORE=fraser` with its build list | holds | `0150` update path |
| 16 | `scripts/README.md:27-30` | map from item record after build/update, before `0154`, which refuses another md5 | holds | `0154:117-120` |
| 17 | `scripts/README.md:212-215` | build line: region + nine extents by key, "every report 0153 files and the items filed in regions/fraser itself"; 68 scans skipped (#437) | holds | 10 keys = `XC9H2B6Q` + `COLLECTIONS`; update log (68 no text) |
| 18 | `scripts/README.md:271` | `--reports` takes the ids a harvest names | holds | `0153` main |
| 19 | `scripts/README.md:283-286` | top-up needs no store; `--all-docs` refused | holds | `0153:777-778` |
| 20 | `scripts/README.md:308-309` (f8f9) | "`fraser` is built from what this files" | **stale** | finding A |
| 21 | `scripts/README.md:309` (f8f9) | "a harvested report that is not filed never reaches the store" | holds | build list is Zotero collections only; no ingest path remains |
| 22 | `scripts/README.md:309-311` (f8f9) | "before #374, when the harvest was ingested into the store directly", July 2026 | holds (history) | |
| 23 | `scripts/README.md:312` | a filed report joins `fraser` at its next update | holds | `0150` update |
| 24 | `scripts/README.md:316-319` | `file` is `origin_id`, `origin_kind` `cred`; harvest store read from the name | holds (harvest arm accepted) | `0154:49-62,108-112` |
| 25 | `scripts/README.md:326-328` | report id and group from the map; no Zotero; stops on a document the map lacks | holds | `0154:121-127` |
| 26 | `scripts/README.md:339` | update refuses a harvest store, as `fraser` was | holds | `0150-store.R:216` |
| 27 | `scripts/README.md:347` | push after a rebuild or an update | holds | `0150` |
| 28 | `scripts/README.md:360-361` | cred records the item; `store_key_map.R` reads report id and group for `fraser` | holds | `store_key_map.R` |
| 29 | `scripts/README.md:701-702` | every store is cred-built since #374 | holds | `fraser` was the one harvest store |
| 30 | `scripts/README.md:782-783` (f8f9) | "A farm target names one of them" | holds | `0161:58-62` |
| 31 | `scripts/README.md:788-791` (f8f9) | harvest takes the first PDF; `0153` files main PDF and data files | holds | `0153` docstring, `select_docs()` |
| 32 | `scripts/README.md:791` (f8f9) | "`fraser` is built from the PDFs it files" | **stale** | finding A |
| 33 | `scripts/README.md:791-792` (f8f9) | (a) first PDF not always main (52264); (b) FPCI spreadsheets not in the rag | holds | cred ingests PDFs only; build list counts PDFs |
| 34 | `scripts/0150-store.R:44-50` | cred-built names; `fraser` cred-built from `regions/fraser` and its extents since #374; map from that record gives report id and extent group | holds | `store_key_map.R` |
| 35 | `scripts/0150-store.R:51` (f8f9) | "(fraser for an item in regions/fraser alone)" | **stale** ("alone") | finding B |
| 36 | `scripts/0150-store.R:52-55` | cred skips a PDF with no text, naming it only in a warning; the compare script listed them | holds | update log:110-; compare log:3 (68) |
| 37 | `scripts/0150-store.R:57-59, 211-215, 239` | a build or update must be pushed; update keeps only storage origins, `fraser` included | holds | `0150-store.R:216` |
| 38 | `scripts/0153-reports-to-zotero.py:9-12` | "the fraser store is built by cred from the collections this files into"; a report reaches it only once filed and updated | **stale** (first clause) | finding A; second clause holds |
| 39 | `scripts/0153-reports-to-zotero.py:52-55, 64` | top-up reads every parent; `--reports` are harvest ids | holds | `0153` |
| 40 | `scripts/0153-reports-to-zotero.py:261-264` (unchanged) | `store_key_map.R` holds the same parent definition in SQL | holds | `store_key_map.R:89-93` |
| 41 | `scripts/0154-corpus-tag.R:21-27` | `file`, `origin_kind`, map columns | holds | `0154:49-62,108-112,126` |
| 42 | `scripts/0154-corpus-tag.R:31-34` | map rows; "rerun that after a build, update or ingest" | holds | "ingest" read as a cred build; no false quantity |
| 43 | `scripts/0154-corpus-tag.R:101-107` (f8f9) | cred names by attachment path; the map gives the item's reportId, blank where none, and a group; md5 and lacking-document refusals | holds | `store_key_map.R:141`; `0154:117-125` |
| 44 | `scripts/0154-corpus-tag.R:157-159` | a shared id is several PDFs of one item in a cred store | holds | repeated report ids in `corpus_tags.csv` |
| 45 | `scripts/0161-priority-farm-reconcile.R:6-24, 58-62, 100-115` | a target names one group, joined codes refused, target's group kept | holds | code |
| 46 | `data-raw/store_key_map.R:1-16, 21-30` | header bar the group rule | holds | code |
| 47 | `data-raw/store_key_map.R:17-19, 124` | "for an item in that collection alone, else blank" | **stale** | finding B |
| 48 | `data-raw/store_rebuild_compare.R:1-27` | header | holds (one-time, accepted) | compare log |
| 49 | `data-raw/zotero_upload_check.py:98, 1009, 1154` | case (ar) | holds | argparse rejects `--from-store` |
| 50 | `planning/backlog.md:1116-1117` | Touches list | holds (record) | |

### Part 2: copies elsewhere of a fact the branch changed

| # | place | fact | verdict | evidence |
|---|---|---|---|---|
| 51 | `scripts/README.md:384-386` | 0161: "a report tagged to one group often covers several" | holds | a farm target carries one group |
| 52 | `scripts/README.md:1, 17, 256-261` | harvest workflows write `<EXTENT>__<reportId>.pdf` | holds | workflows unchanged |
| 53 | `scripts/README.md:205-207` | pine/peace "the reports the harvest store held" | holds (history, accepted) | |
| 54 | `scripts/README.md:349` | "an unpushed ingest is simply gone" | holds | generic; a build or update is the write |
| 55 | `CLAUDE.md:280` heading | "a local ingest must be pushed" | holds | body says build or update |
| 56 | `CLAUDE.md:367` | don't harvest our own reports | holds | |
| 57 | `scripts/0154-corpus-tag.R:3` | "harvested report corpus" | holds | the reports are EcoCat's |
| 58 | `scripts/0153-reports-to-zotero.py:5, 16-19` | files harvested reports; harvest grabs the first PDF | holds | |
| 59 | `scripts/wf_bowr_mcgr_harvest.js:3` | "Feeds the fraser.duckdb ragnar store" | holds, indirectly | via `0153` filing and an update |
| 60 | `scripts/wf_farm_priority.js:11, 22` | compact target path `<harvest_dir>/<code>__<id>.pdf` | holds | caller supplies code or `pdf_path`; `fraser` code predates (accepted) |
| 61 | `inst/NOTICE.md:107-108` | `corpus_tags.csv` under EcoCat report text | holds | as before the branch: the harvest store also held region-only literature |
| 62 | `.gitignore:3-6` | harvested PDFs go to Zotero; stores in S3 | holds | |
| 63 | `data/context_bowron_mcgregor.md:6` | "19-report Fraser corpus" | stale before the branch (dated draft) | not a fact the branch changed |
| 64 | `planning/backlog.md:113, 1025, 1108-1112, 1238` | `0156`/`--from-store` as work targets | holds (record, accepted) | |
| 65 | `NEWS.md:15` (0.13.1) | "`data/zotero_key_map.csv` now covers `fraser` alone"; twins | holds (dated release note) | |
| 66 | `R/`, `tests/`, `vignettes/`, `research/`, root `README` | any of the facts | none found | `git grep` for `0152`, `0156`, `from-store`, `twin`, `EXTENT__`, `first PDF`, `harvest store`, `ingest`, `alone` |

Size: 66 rows (50 in part 1, 16 in part 2; round 3's part-2 rows for `scripts/README.md:782-783`, `:308-311`,
`0154:104-107` and `0150:47-51` are merged into their part-1 rows). Stale at HEAD: 9 rows (6, 10, 12, 14, 20, 32, 35,
38, 47), which are findings A and B. Every other row holds.

index, diff and changed files read from file
