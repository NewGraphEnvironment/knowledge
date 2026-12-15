# Code-check round 3 of #374 (branch diff e0eafede...HEAD)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms`, table rows skipped. "A guard's scope, escape
  hatches, and remedies" (its compression and termination paragraphs), "A fix lands in one of two callers that share
  a harness", "Written data outlives the fix" and "Serialization loses meaning silently" are the ones applied below.
  From `## Rules that stand alone`, read: "Documentation Staleness". The rest of that part, and Security and
  Spreadsheets and PDFs, not read (about 25 headings): the diff uses none of their tools.
- `code-check-r.md`, by heading: "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a
  `tryCatch(error =)` around it never fires", "`on.exit()` at a script's top level never fires", "`match()` treats NA
  as a matchable VALUE, so two unknowns join to each other", "`dbConnect(SQLite(), path)` CREATES the file, so a read
  has a write side effect", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`$` on a
  list partial-matches, so a longer sibling key answers for a missing one", "Inside a dplyr verb, a column named like a
  local variable wins", "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent",
  "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are". About 140 headings not read:
  the diff uses none of their tools.
- `code-check-shell.md`, `code-check-spatial.md`: no heading read. The diff changes no shell script and no spatial code,
  only README command lines.

## Mechanism

Each fact the branch changed is written out by hand in several places: the instructions file's working notes, the
scripts README's gotchas and per-script sections, the script docstrings and headers, and the data-raw README. Nothing
ties these copies together. Before the branch they agreed only because each was correct about the harvest store.
The branch edited the copies its plan named, and the ones a search for the retired tokens found (`0152`, `0156`,
`--from-store`, "harvest store", `twin`). Three kinds of copy fell outside both nets:
1. **A copy that states the old fact in other words.** It holds no retired token, so the search missed it. Examples:
   "Harvest tags it with one extent", "harvested + ingested", "a harvest name's own … `join` reads ambiguous or none",
   "the extent collections its item sits in".
2. **A rewritten copy that gained a quantifier.** Round 2's fix rewrote the gotcha as "the store holds each report's
   main PDF" and checked it against neither the build log nor the NEWS bullet beside it, which counts the 60 items that
   are missing.
3. **A copy that lost a qualifier its siblings carry.** The `0150` header has no `fraser`-region case.

Rounds 1 and 2 found instances of kinds 1 and 2. A fix to one copy leaves the other copies wrong. The termination
below is an enumeration over every copy, not a search for words.

## Findings

- **[severity: fragile]** `scripts/README.md:782-783`: the gotcha still reads "A report can span several watershed
  groups. Harvest tags it with one extent". The branch rewrote the instructions file's copy of this fact
  (`CLAUDE.md:360-363`) to say that a farm target names one of the report's groups in `data/corpus_tags.csv`, which
  joins several with `;`, and that `0161` refuses a joined code. The group no longer comes from a harvest tag:
  `0154` takes it from the key map (`scripts/0154-corpus-tag.R:128`), and 6 of 255 rows carry a joined code
  (`scripts/logs/rag/20261215_store_key_map.txt`). This copy describes the old source and says nothing of the
  refusal.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "Documentation Staleness"
- **[severity: fragile]** `scripts/README.md:308-311`: "A group harvested + ingested but not filed silently vanishes
  on the next rebuild or on another machine" describes the `0152` ingest that this branch retired. A harvested report
  now reaches `fraser` only through `0153`'s filing and an `0150` update, so there is nothing to ingest without
  filing. The branch rewrote `0153`'s own docstring copy of this sentence (`scripts/0153-reports-to-zotero.py:8-12`)
  and added a new bullet under this one (`:312`), so the section now states both pipelines.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "Documentation Staleness"
- **[severity: fragile]** `scripts/README.md:790-792`: "`fraser` is built from what it files, so the store holds each
  report's main PDF". The quantifier came in with round 2's fix, and the run's own logs refute it:
  - cred skipped 68 PDFs for "no text" (`scripts/logs/rag/20261215_0150_374_build_fraser.log:429`);
  - 60 harvest items have no document in the rebuilt store (`scripts/logs/rag/20261215_0150_374_compare_fraser.txt:163`);
  - `NEWS.md:3` says those 60 leave the corpus tags until #437 OCRs them;
  - a main report over `MAX_MB` is attached, but any other chosen file over it is not.

  Consequence (b) in the same sentence says the inventory map sheets are "**not** in the rag". The rebuilt store holds
  an overview-map PDF (`storage/5JEKQ3IW/…OverviewMap…`, a row of `data/corpus_tags.csv`), so (b) does not hold
  either. That PDF was probably already in the harvest store, but the branch's rewrite of this paragraph now says
  "another PDF only where one was filed", and filed map sheets are in the rag.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression gains a quantifier)
- **[severity: fragile]** `scripts/0154-corpus-tag.R:104-107` (comment): it says the key map gives each document "a
  reportId (a harvest name's own, else the reportId of the Zotero item …; blank where … no single item was joined:
  its `join` reads ambiguous or none) and a watershed group (… a harvest name's extent …)". The branch's
  `data-raw/store_key_map.R` no longer writes any of these:
  - it refuses a store that is not cred-built (`:65`);
  - it writes `join = "cred_item"` on every row (`:142`). All 255 rows of `data/zotero_key_map.csv` read `cred_item`,
    with no `ambiguous` or `none` rows;
  - it takes the group only from collections (`:125-130`).

  The comment describes the writer that was replaced. This is a copy of the key map's columns that the branch left
  behind; the accepted tradeoff covers `0154`'s harvest-name classification code, not this claim about what the map
  holds.
  - **Rule:** code-check.md "Written data outlives the fix" (enumerate every artifact quoting a changed fact) ;
    code-check.md "Documentation Staleness"
- **[severity: fragile]** `scripts/0150-store.R:47-51` (header): says the key map "gives each document its report id
  and the watershed group of the extent collections its item sits in". 24 of the 255 documents sit in no extent
  collection and carry `fraser`, the region's code (`scripts/logs/rag/20261215_store_key_map.txt`;
  `data-raw/store_key_map.R:129`). The sibling copies keep that case: `CLAUDE.md:309-310`, `data-raw/README.md:89`,
  `NEWS.md:3` and the script's own header (`data-raw/store_key_map.R:17-19`). This copy dropped the qualifier.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression drops a condition)

No code defect found in `store_key_map.R`, `0154`, `0161` or `0153`'s argument handling, against the R rules listed
above:
- every `system2` status is read;
- `on.exit` is used only inside functions;
- `match` gets no NA key, because a missing recorded item stops at `gone`;
- each `sort` that builds a joined code uses `method = "radix"`;
- `0161`'s joined-code refusal runs before any row is flattened.

## Enumeration

Part (1) lists every sentence the branch wrote or changed in tracked prose and headers. Part (2) lists every copy
elsewhere of a fact the branch changed: tracked files outside `planning/archive/` and `scripts/logs/`, found by
searching `git grep` for `0152`, `0156`, `from-store`, `harvest`, `fraser`, `twin`, `zotero_key_map`, `corpus_tags`,
`ambiguous`/`none`, `EXTENT__`, `reportId`, "rag store", "first PDF" and "extent", then reading each hit in place.
"Holds" is checked against the code or the committed log named.

### (1) Sentences the branch wrote or changed

| place | claim | verdict | evidence |
|---|---|---|---|
| `CLAUDE.md:3-4` | reports filed to Zotero → stores built by cred → content tags | holds | `0153` → `0150` → `0154` |
| `CLAUDE.md:128-130` | key map: one row per `fraser` document from cred's item record, with item, report id, group; read by `0154` | holds | `store_key_map.R:56-75,140-142`; 255 rows |
| `CLAUDE.md:286-287` | after a local write (a build or an update) the local md5 differs | holds | `0150` push path |
| `CLAUDE.md:292-293` | `0150` update refuses a store with documents outside Zotero storage (a harvest store) | holds | `0150-store.R:216-219` |
| `CLAUDE.md:304-311` | name carries no group; `fraser` cred-built from `regions/fraser` + nine extents; harvest store archived under `rag_fraser`; map gives report id and group, `;`-joined or `fraser`; `0154` refuses another md5 | holds | `0153` COLLECTIONS (9); `data/archive_index.csv` last row, column `key`; `store_key_map.R:125-130`; `0154:119-122` |
| `CLAUDE.md:353-356` | harvest takes the first PDF; `0153` files main PDF and data files, from which `fraser` is built | holds | `0153` docstring; build list in `scripts/README.md:212` |
| `CLAUDE.md:360-363` | a farm target names one group; `corpus_tags.csv` joins with `;`; `0161` refuses a joined code | holds | `0161:58-62` |
| `NEWS.md:3` | 255 documents, 37,829 chunks, all `ok`; 25 gained the harvest PDF; 60 items leave; every harvest document with text has a counterpart; `0152`/`0156`/`--from-store` retired; harvest store archived | holds | check log (255 ok); push log (255, 37829); update log:106 (25 added); compare log:95-162 (65 unmatched, all textless), :163 (60) |
| `data-raw/README.md:86-92` | `store_key_map.R`: one-to-one record, item, key, report id, group rule, `RAG_DIR`/`STORES`/`OUT`, refuses uncommitted, rerun after build/update | holds | `store_key_map.R:33-75,125-130` |
| `data-raw/README.md:94-99` | compare script paired by shingles; skipped PDFs "for want of text"; runs only at a harvest-map commit | holds | build log:429 (68, all "no text") = compare log:3 (68); `store_rebuild_compare.R:63-68` |
| `scripts/README.md:18-19` | `0153` then `0150 ACTION=update STORE=fraser` | holds | `0150` update path |
| `scripts/README.md:27-30` | map from item record before `0154`, which refuses another md5 | holds | `0154:119-122` |
| `scripts/README.md:212-215` | build line: region + nine extents by key; 68 scans skipped (#437) | holds | 10 keys = `XC9H2B6Q` + `0153` COLLECTIONS; build log:429 |
| `scripts/README.md:271` | `--reports` takes the ids a harvest names | holds | `0153` main |
| `scripts/README.md:283-286` | top-up needs no store; `--all-docs` refused | holds | `0153:777-778` |
| `scripts/README.md:308-311` | harvested + ingested but not filed vanishes | **stale** | finding 2 |
| `scripts/README.md:312` | a filed report joins `fraser` at its next update | holds | `0150` update |
| `scripts/README.md:316-320` | `file` is `origin_id`, `origin_kind` `cred`; harvest store read from the name | holds (harvest arm accepted) | `0154:55-62,110-114` |
| `scripts/README.md:326-328` | report id and group from the map; no Zotero; stops on a document the map lacks | holds | `0154:123-128` |
| `scripts/README.md:339` | update refuses a harvest store, as `fraser` was | holds | `0150-store.R:216` |
| `scripts/README.md:347` | push after every build or update | holds | `0150` |
| `scripts/README.md:360-361` | cred records the item; `store_key_map.R` reads report id and group for `fraser` | holds | `store_key_map.R` |
| `scripts/README.md:701-702` | every store is cred-built since #374 | holds | `fraser` was the only harvest store (instructions file before the branch) |
| `scripts/README.md:782-783` | (unchanged; the copy of a changed fact) harvest tags one extent | **stale** | finding 1 |
| `scripts/README.md:788-794` | store holds each report's main PDF; map sheets not in the rag | **stale** | finding 3 |
| `scripts/0150-store.R:44-55` | map gives the group of the extent collections; compare script listed skipped PDFs (past) | **stale** (group clause); rest holds | finding 5; build log:429 |
| `scripts/0150-store.R:57-59, 211-215, 239` | a build or update must be pushed; update keeps only storage origins, `fraser` included | holds | `0150-store.R:216` |
| `scripts/0153-reports-to-zotero.py:8-12` | `fraser` built from the collections `0153` files into | holds | build line |
| `scripts/0153-reports-to-zotero.py:52-55, 64` | top-up reads every parent; `--reports` are harvest ids | holds | `0153` |
| `scripts/0153-reports-to-zotero.py:261-264` (unchanged) | `store_key_map.R` holds the same parent definition in SQL | holds | `store_key_map.R:89-93` still excludes attachments and notes |
| `scripts/0154-corpus-tag.R:21-35` | `file`, `origin_kind`, map columns | holds | code |
| `scripts/0154-corpus-tag.R:100-109` | map gives harvest-name ids, `ambiguous`/`none` joins, harvest extents | **stale** | finding 4 |
| `scripts/0154-corpus-tag.R:158-161` | a shared id is several PDFs of one item in a cred store | holds | 21 repeated report ids in `corpus_tags.csv` |
| `scripts/0161-priority-farm-reconcile.R:6-24, 58-62, 100-115` | a target names one group, joined codes refused, target's group kept | holds | code |
| `data-raw/store_key_map.R:1-30` | header | holds | code; "else blank" never occurs (0 per log) |
| `data-raw/store_rebuild_compare.R:1-27` | header | holds (one-time, accepted) | output log |
| `data-raw/zotero_upload_check.py:98, 1009, 1154` | case (ar) text | holds | argparse now rejects `--from-store` itself |
| `planning/backlog.md:1116-1117` | Touches list | holds (record) | |

### (2) Copies elsewhere of a fact the branch changed

| place | fact | verdict | evidence |
|---|---|---|---|
| `scripts/README.md:782-783` | group from the harvest's extent | **stale** | finding 1 |
| `scripts/README.md:308-311` | ingest without filing | **stale** | finding 2 |
| `scripts/README.md:384-386` | 0161 section: "a report tagged to one group often covers several" | holds | a farm target carries one group |
| `scripts/README.md:1, 17, 256-261` | harvest workflows write `<EXTENT>__<reportId>.pdf` | holds | the workflows are unchanged |
| `scripts/README.md:205-207` | pine/peace "the reports the harvest store held" | holds (history, accepted) | |
| `CLAUDE.md:280` heading | "a local ingest must be pushed" | holds | general sense, body says build or update |
| `CLAUDE.md:367` | don't harvest our own reports | holds | |
| `scripts/0154-corpus-tag.R:3` | "harvested report corpus" | holds | the reports are EcoCat's |
| `scripts/0154-corpus-tag.R:104-107` | key map `join` values, harvest ids | **stale** | finding 4 |
| `scripts/0150-store.R:47-51` | group of the extent collections | **stale** | finding 5 |
| `scripts/0153-reports-to-zotero.py:5, 16` | files harvested reports; harvest grabs the first PDF | holds | |
| `scripts/wf_bowr_mcgr_harvest.js:3` | "Feeds the fraser.duckdb ragnar store" | holds, indirectly | the harvest names the report ids `0153` files, and `fraser` is built from them |
| `scripts/wf_farm_priority.js:11, 22` | compact target path `<harvest_dir>/<code>__<id>.pdf` | holds | the caller supplies the harvest's code or a full `pdf_path`; a wrong path fails that target loudly; a `fraser` code predates the branch (accepted) |
| `inst/NOTICE.md:108` | `corpus_tags.csv` as EcoCat report text | holds | still derived from the store's text |
| `.gitignore:3,5` | harvested PDFs go to Zotero; stores live in S3 | holds | |
| `data/context_bowron_mcgregor.md:6` | "19-report Fraser corpus (`data/rag/fraser.duckdb`)" | stale before the branch (a dated draft) | not a fact the branch changed |
| `planning/backlog.md:113, 1025, 1108-1112, 1238` | `0156`/`--from-store` as work targets | holds (record, accepted) | |
| `R/`, `tests/`, `vignettes/`, `research/`, root `README` | any of the facts | none found | `git grep` |

index, diff and changed files read from file
