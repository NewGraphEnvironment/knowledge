# Code-check round 5 of #374 (branch diff e0eafede...HEAD, HEAD 9ea97c41)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms` (table rows skipped). Applied below: "A guard's
  scope, escape hatches, and remedies" (its termination and compression paragraphs: a restatement names its
  population by member list), "One fact derived twice" (line numbers re-derived at one commit), "Written data outlives
  the fix". From `## Rules that stand alone`: "Documentation Staleness". The other 13 headings of that part, Security
  (6) and Spreadsheets and PDFs not read: the diff uses none of their tools.
- `code-check-r.md`, by heading (7 read): "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a
  `tryCatch(error =)` around it never fires", "`on.exit()` at a script's top level never fires", "`match()` treats NA
  as a matchable VALUE, so two unknowns join to each other", "`sort()` and `order()` collate by `LC_COLLATE`, so a
  canonical form is locale-dependent", "`dbConnect(SQLite(), path)` CREATES the file, so a read has a write side
  effect", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "Copy a live SQLite
  database with its `-wal`" (and "`ifelse()` with an all-NA test…", its first paragraph). About 140 not read: the diff
  uses none of their tools.
- `code-check-shell.md`, `code-check-spatial.md`: no heading read. The diff changes no shell script and no spatial code.
- Commit 9ea97c41 changes comments and prose only (12 insertions, 10 deletions outside `planning/`), so no code path
  moved since round 4; round 4's code verdicts (`system2` status read, `on.exit` inside the `lapply` function, no NA key
  into `match()`, radix sorts) still hold at HEAD.

## Probe (read-only)

`zotero.sqlite` copied with its `-wal` into a scratch directory, read with Python's `sqlite3`, then the copy removed.
Against `data/zotero_key_map.csv` at HEAD (255 rows, 234 items):

- every row's `watershed_group_code` equals what `coll_group()`'s rule gives from the live collections: 0 differ;
- 3 of the items whose rows read `fraser` sit in other collections too (as round 4 measured);
- **26 documents on 26 items sit in an extent collection, carry no report id, and none of the 26 items is in
  `regions/fraser` itself** (FRAN 1, LCHL 1, NECR 20, TABR 2, UFRA 2). `0153` stamps `EcoCat reportId: N` in the Extra
  of every item it creates (`0153:539-540`) and finds an existing parent only by report id (`0153:249-260`), so none of
  the 26 was filed by `0153`; by citation key they include COSEWIC and DFO assessments, Fraser Basin Council and Nechako
  roundtable and sturgeon-initiative documents, which are not EcoCat reports at all.

## (1) 9ea97c41's fixes against the code

| place at HEAD | text | verdict | evidence |
|---|---|---|---|
| `data-raw/store_key_map.R:17-20` | extents joined by `;`, else `fraser` "for an item in it and in none of the extent collections, whatever else holds the item, else blank" | holds | `coll_group()`, `:126-131`: `ext` first, then `REGION %in% cl`, else `NA`; probe: 0 rows differ |
| `data-raw/store_key_map.R:125` | "its extent codes, else the region's for an item in the region" | holds | same |
| `scripts/0150-store.R:51` | "(fraser for an item in regions/fraser and none of them)" | holds | "them" = the extent collections of `:50`; same code |
| `CLAUDE.md:309-310`, `data-raw/README.md:88-89`, `NEWS.md:3` | "`fraser` for one/an item in `regions/fraser` and none of its extent collections" | holds | same code |
| `scripts/0153-reports-to-zotero.py:9-13` | built "from the collections this files into and their parent, regions/fraser" | holds | `COLLECTIONS` `:82-86` (nine keys); the build line's tenth key `XC9H2B6Q` is their one parent (`store_key_map.txt`: `region fraser XC9H2B6Q`) |
| `scripts/README.md:18` | "fraser is built from the collections it files into" | **stale** | finding 1 |
| `scripts/README.md:308` | "`fraser` is built from the collections this files into, so a harvested report that is not filed never reaches the store" | **stale** (premise); conclusion holds | finding 1 |
| `scripts/README.md:791` | "`fraser` is built from those PDFs and from items filed in `regions/fraser` itself" | **stale** | finding 2 |

## Findings

- **[severity: fragile]** `scripts/README.md:18`, `scripts/README.md:308` — round 4's class A is fixed in two of its
  four copies only. 9ea97c41 replaced "built from what it files" with "built from the collections it files into", which
  names nine of the build list's ten collections and still leaves out `regions/fraser` itself, the very part round 4's
  finding A named ("leaving out items filed in regions/fraser itself"). The commit's own message says fraser "is built
  from regions/fraser as well as the collections 0153 files into", and the build line in the same file
  (`scripts/README.md:212`) lists `XC9H2B6Q` first. Measured: 24 of the 255 documents come from items in
  `regions/fraser` and no extent collection (`data/zotero_key_map.csv`, group `fraser`). The `0153` docstring and
  `:791` were given the parent; these two were not. A reader of the run order or of `0153`'s section takes the nine
  extent collections as the whole source.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "Documentation Staleness"
- **[severity: fragile]** `scripts/README.md:791` (written by 9ea97c41) and `scripts/README.md:213-214` (round 4 row 17)
  — both list what `fraser` is built from as two members, "the PDFs `0153` files" / "every report 0153 files" and "the
  items filed in `regions/fraser` itself". The build list's nine extent collections also hold items `0153` never
  filed: 26 documents on 26 items with no report id, none of them in `regions/fraser` (probe above; 20 in NECR), among
  them COSEWIC and DFO assessments and Fraser Basin Council documents. `0153` gives every item it creates a report id
  and matches existing parents only by one, so these 26 are neither of the two named members. Round 4 checked row 17's
  ten keys against `COLLECTIONS`, not the gloss after the colon, and 9ea97c41 copied that gloss into `:791`. This is a
  restatement by member list (the compression paragraph's second way): the sentence names a population and misses a
  member that a third of NECR's rows are. The right form is the one CLAUDE.md:305-306 and NEWS.md:3 use: the ten
  collections, by name, with no claim about who filed what.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "Documentation Staleness"

No code defect: 9ea97c41 touches comments and prose only, and the probe found the map's groups equal to the rule its
comments now state.

## (2) Enumeration at HEAD

Candidate set: round 4's 66 rows, re-verified at HEAD (line numbers re-read at 9ea97c41), plus every sentence
9ea97c41 wrote: those that replace a round-4 row are re-judged in that row (6, 10, 12, 14, 20, 32, 35, 38, 47), and two
new rows (67, 68). Files 9ea97c41 did not touch are byte-identical to f8f94a8c (`git diff --stat f8f94a8c HEAD`); their
rows were re-read at HEAD all the same.

### Part 1: sentences the branch wrote or changed

| # | place | claim | verdict | evidence |
|---|---|---|---|---|
| 1 | `CLAUDE.md:3-4` | reports filed to Zotero → stores built by cred → content tags | holds | `0153` → `0150` → `0154` |
| 2 | `CLAUDE.md:128-130` | key map: one row per `fraser` document from cred's item record, item, report id, group; read by `0154` | holds | `store_key_map.R:56-75,141-143`; 255 rows |
| 3 | `CLAUDE.md:286-287` | after a build or an update the local md5 differs | holds | `0150` push path |
| 4 | `CLAUDE.md:292-293` | update refuses a store with documents outside Zotero storage (a harvest store) | holds | `0150-store.R:216-220` |
| 5 | `CLAUDE.md:304-307` | name carries no group; `fraser` cred-built from `regions/fraser` + nine extents; harvest store archived, key `rag_fraser` | holds | `scripts/README.md:212`; `data/archive_index.csv:276` |
| 6 | `CLAUDE.md:307-311` | map gives report id and group: extents, `;`-joined, `fraser` for one in `regions/fraser` and none of its extents; `0154` refuses another md5 | holds (fixed) | `coll_group()`; probe 0 differ; `0154:117-120` |
| 7 | `CLAUDE.md:353-354` | `0153` files main PDF and data files "to Zotero, from which `fraser` is built" | holds | "which" is Zotero |
| 8 | `CLAUDE.md:358-361` | a farm target names one group; `corpus_tags.csv` joins with `;`; `0161` refuses a joined code | holds | `0161:58-62` |
| 9 | `NEWS.md:3` | 255 documents, 37,829 chunks, all `ok`; 25 gained the harvest PDF; 60 items leave until #437; retirements; archive | holds | check log (`ok 255`), update log (`added: 25`, `chunks: 37829`), compare log, archive log |
| 10 | `NEWS.md:3` | "`fraser` for an item in `regions/fraser` and none of its extent collections" | holds (fixed) | `coll_group()` |
| 11 | `data-raw/README.md:84-90` | one-to-one record, item, key, report id; `RAG_DIR`/`STORES`/`OUT`; refuses uncommitted; rerun after build/update | holds | `store_key_map.R:34-75` |
| 12 | `data-raw/README.md:86-89` | group: extents (0153's), `;`-joined, `fraser` for one in `regions/fraser` and none of its extents | holds (fixed) | `coll_group()` |
| 13 | `data-raw/README.md:92-97` | compare script; shingles; skipped PDFs; runs at a harvest-map commit; output path | holds | `store_rebuild_compare.R:3-27`; compare log |
| 14 | `scripts/README.md:18` | `0153` "do not skip: fraser is built from the collections it files into" | **stale** | finding 1 (24 documents from `regions/fraser` alone) |
| 15 | `scripts/README.md:19` | `0150 ACTION=update STORE=fraser` with its build list | holds | `0150` update path |
| 16 | `scripts/README.md:27-30` | map from item record after build/update, before `0154`, which refuses another md5 | holds | `0154:117-120` |
| 17 | `scripts/README.md:212-215` | build line: region + nine extents by key (holds); gloss "every report 0153 files and the items filed in regions/fraser itself" | **stale** (gloss) | finding 2 (26 documents neither); 68 scans skipped holds (update log) |
| 18 | `scripts/README.md:271` | `--reports` takes the ids a harvest names | holds | `0153` main |
| 19 | `scripts/README.md:283-286` | top-up needs no store; `--all-docs` refused | holds | `0153:778-779` |
| 20 | `scripts/README.md:308` | "`fraser` is built from the collections this files into" | **stale** | finding 1 |
| 21 | `scripts/README.md:308-309` | "a harvested report that is not filed never reaches the store" | holds | build list is Zotero collections only; no ingest path remains |
| 22 | `scripts/README.md:309-311` | "before #374, when the harvest was ingested into the store directly", July 2026 | holds (history) | |
| 23 | `scripts/README.md:312` | a filed report joins `fraser` at its next update | holds | `0150` update |
| 24 | `scripts/README.md:316-319` | `file` is `origin_id`, `origin_kind` `cred`; harvest store read from the name | holds (harvest arm accepted) | `0154:108-112` |
| 25 | `scripts/README.md:326-328` | report id and group from the map; no Zotero; stops on a document the map lacks | holds | `0154:121-127` |
| 26 | `scripts/README.md:339` | update refuses a harvest store, as `fraser` was | holds | `0150-store.R:216` |
| 27 | `scripts/README.md:347` | push after a rebuild or an update | holds | `0150` |
| 28 | `scripts/README.md:359-361` | cred records the item; `store_key_map.R` reads report id and group for `fraser` | holds | `store_key_map.R` |
| 29 | `scripts/README.md:701-702` | every store is cred-built since #374 | holds | `fraser` was the one harvest store |
| 30 | `scripts/README.md:782-783` | "A farm target names one of them" | holds | `0161:58-62` |
| 31 | `scripts/README.md:788-790` | harvest takes the first PDF; `0153` files main PDF and data files | holds | `0153` docstring, `select_docs()` |
| 32 | `scripts/README.md:791` | "`fraser` is built from those PDFs and from items filed in `regions/fraser` itself" | **stale** | finding 2 |
| 33 | `scripts/README.md:791-792` | (a) first PDF not always main (52264); (b) FPCI spreadsheets not in the rag | holds | cred ingests PDFs only |
| 34 | `scripts/0150-store.R:44-50` | cred-built names; `fraser` cred-built from `regions/fraser` and its extents since #374; map gives report id and group | holds | `store_key_map.R` |
| 35 | `scripts/0150-store.R:51` | "(fraser for an item in regions/fraser and none of them)" | holds (fixed) | `coll_group()` |
| 36 | `scripts/0150-store.R:52-55` | cred skips a textless PDF, naming it only in a warning; the compare script listed them | holds | update log; compare log (68) |
| 37 | `scripts/0150-store.R:57-59, 211-215, 239` | a build or update must be pushed; update keeps only storage origins, `fraser` included | holds | `0150-store.R:216` |
| 38 | `scripts/0153-reports-to-zotero.py:9-13` | built by cred "from the collections this files into and their parent, regions/fraser"; a report reaches it once filed and updated | holds (fixed) | `COLLECTIONS:82-86`; region `XC9H2B6Q` |
| 39 | `scripts/0153-reports-to-zotero.py:53-56, 65` | top-up reads every parent; `--reports` are harvest ids | holds | `0153` |
| 40 | `scripts/0153-reports-to-zotero.py:262-265` | `store_key_map.R` holds the same parent definition in SQL | holds | `store_key_map.R:89-93` |
| 41 | `scripts/0154-corpus-tag.R:21-27` | `file`, `origin_kind`, map columns | holds | `0154:108-112,126` |
| 42 | `scripts/0154-corpus-tag.R:31-34` | map rows; rerun "after a build, update or ingest" | holds | "ingest" read as a cred build; no quantity |
| 43 | `scripts/0154-corpus-tag.R:101-107` | the map gives the item's reportId, blank where none, and a group; md5 and lacking-document refusals | holds | `store_key_map.R:141-143`; `0154:117-125` |
| 44 | `scripts/0154-corpus-tag.R:157-159` | a shared id is several PDFs of one item in a cred store | holds | repeated ids in `corpus_tags.csv` |
| 45 | `scripts/0161-priority-farm-reconcile.R:6-24, 58-62, 100-115` | a target names one group, joined codes refused, target's group kept | holds | code |
| 46 | `data-raw/store_key_map.R:1-16, 22-30` | header bar the group rule | holds | code |
| 47 | `data-raw/store_key_map.R:17-20` | group rule: extents, else region "for an item in it and in none of the extent collections, whatever else holds the item, else blank" | holds (fixed) | `:126-131`; probe |
| 48 | `data-raw/store_rebuild_compare.R:1-27` | header (incl. `:19`, build list = extents and their parent) | holds (one-time, accepted) | compare log |
| 49 | `data-raw/zotero_upload_check.py:22, 98` | case (ar) | holds | argparse rejects `--from-store` |
| 50 | `planning/backlog.md:1116-1117` | Touches list | holds (record) | |
| 67 | `data-raw/store_key_map.R:125` (9ea9) | "its extent codes, else the region's for an item in the region" | holds | `:126-131` |
| 68 | commit message of 9ea97c41 | fraser built from `regions/fraser` as well as 0153's collections; group `fraser` for an item in `regions/fraser` and none of its extents, whatever else holds it | holds | build line; `coll_group()` (immutable; listed for completeness) |

### Part 2: copies elsewhere of a fact the branch changed

| # | place | fact | verdict | evidence |
|---|---|---|---|---|
| 51 | `scripts/README.md:384-386` | 0161: "a report tagged to one group often covers several" | holds | a farm target carries one group |
| 52 | `scripts/README.md:1, 17, 256-261` | harvest workflows write `<EXTENT>__<reportId>.pdf` | holds | workflows unchanged |
| 53 | `scripts/README.md:205-207` | pine/peace "the reports the harvest store held" | holds (history, accepted) | |
| 54 | `scripts/README.md:349` | "an unpushed ingest is simply gone" | holds | generic |
| 55 | `CLAUDE.md:280` heading | "a local ingest must be pushed" | holds | body says build or update |
| 56 | `CLAUDE.md:367` | don't harvest our own reports | holds | |
| 57 | `scripts/0154-corpus-tag.R:3` | "harvested report corpus" | holds | |
| 58 | `scripts/0153-reports-to-zotero.py:5, 17-20` | files harvested reports; harvest grabs the first PDF | holds | |
| 59 | `scripts/wf_bowr_mcgr_harvest.js:3` | "Feeds the fraser.duckdb ragnar store" | holds, indirectly | via `0153` filing and an update |
| 60 | `scripts/wf_farm_priority.js:11, 22` | compact target path `<harvest_dir>/<code>__<id>.pdf` | holds | caller supplies code or `pdf_path` (accepted) |
| 61 | `inst/NOTICE.md:107-108` | `corpus_tags.csv` under EcoCat report text | holds | as before the branch |
| 62 | `.gitignore:3-6` | harvested PDFs go to Zotero; stores in S3 | holds | |
| 63 | `data/context_bowron_mcgregor.md:6` | "19-report Fraser corpus" | stale before the branch (dated draft) | not a fact the branch changed |
| 64 | `planning/backlog.md:113, 1025, 1108-1112, 1238` | `0156`/`--from-store` as work targets | holds (record, accepted) | |
| 65 | `NEWS.md:15` (0.13.1) | "`data/zotero_key_map.csv` now covers `fraser` alone" | holds (dated release note) | |
| 66 | `R/`, `tests/`, `vignettes/`, `research/`, root `README` | any of the facts | none found | `git grep` at HEAD for `0152`, `0156`, `from-store`, `twin_same`, `EXTENT__`, `first PDF`, `harvest store`, `ingest`, `fraser store`, `fraser.duckdb`, `regions/fraser`, `0153's`: no hit |

Size: 68 rows (52 in part 1: round 4's 50 plus rows 67 and 68; 16 in part 2). Stale at HEAD: 4 rows (14, 17, 20, 32),
which are findings 1 and 2. Round 4's nine stale rows: six fixed (6, 10, 12, 35, 38, 47), three still stale (14, 20,
32: 14 and 20 keep round 4's class A, 32 is a new member list); row 17, held by round 4, is stale on its gloss. Every
other row holds.

index, diff and changed files read from file (the diff's code and prose hunks in full; its data, log and planning hunks
spot-read)
