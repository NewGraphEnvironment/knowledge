# Task: Rebuild fraser through cred from the group library (#374)

**If we do it:** `fraser` is built by cred from the group library, so every document carries its Zotero item record
and `0150 ACTION=check` can read it. **If we never do:** `fraser` stays a harvest store that joins its items only
through `data/zotero_key_map.csv`.

Decision 2 of backlog move 34 (#358): the three stores cred did not build are not rebuilt in #358; one issue per store.
Every `fraser` harvest report is filed in the group library (all 255, each with a stored file since #358 re-filed FRAN
59949 onto `B69BRMZQ`), so a cred build from the extent collections can replace the harvest store. A rebuild names
every document by its attachment path, so `0154`, `0156` and the key map, which read harvest names for the watershed
group, need to read the group another way first. Backlog move 36, batch 54; a one-issue move (its body lists no
member).

## Decided at the gate

No plan gate in this pane: a `park review` dispatched by the coordinator (2026-12-14), so nobody approved this draft
here. The stored-data and scope forks were put to the owner by the coordinator; the answers are below. The
choices below are mechanism, made while planning, each with its reason; the owner may overrule any of them. The Plan
review ran before the baseline (`review-plan.md`): its corrections are folded into the phases below.

- **Every blocker is done.** #372, #373, #380 and #399 were ticked in the body; #407 merged in PR #423 (2026-12-14), so
  Phase 0 ticks its line.
- **The 75 textless documents are not OCRed here.** The issue says to read them in the comparison as textless scans,
  as `peace`'s were. The route for OCRing scans exists (`ocrmypdf --deskew`, then `0275` `replace` rows, move 39, #395);
  Phase 4 files one issue to run it over the `fraser` PDFs the rebuild skips, rather than widening this one.
- **The harvest store is kept before it is replaced**, in Phase 0: the pulled harvest copy goes to the bucket's private
  `archive/` prefix (`archive/knowledge/rag/fraser_harvest_<md5>.duckdb`, 313 MB), where working files belong, with a
  row in `data/archive_index.csv`, the repo's record of what that prefix holds. A push overwrites the bucket's `fraser`
  and no other copy of the harvest store would stay.
- **A store is cred-built when it holds `cred_items` or any origin under `/storage/<8-character key>/`**, decided from
  the origin's path, never from its file name: 90 of the 298 PDFs in the build list carry harvest-shaped attachment
  names (`BOWR__<id>.pdf` and the like), which every base-name test would read as harvest documents. The map script and
  `0154` stop unless the store's documents and its `cred_items` rows match one to one (cred writes the record inside a
  handler that only warns, so a store can hold documents and no record).
- **A cred document is keyed by cred's own `origin_id`** (`storage/<attachment key>/<file name>`, read from
  `cred_items`), and its item is `cred_items.item_key`, never re-derived from the attachment (which a `replace`
  changes); only the citation key, report id and collections come from the Zotero snapshot. A harvest document keeps
  its base name. `0154` reads the same `origin_id` and stops on any document the map lacks.
- **The comparison is a committed script**, `data-raw/store_rebuild_compare.R`: it pairs the 17 key-named harvest
  documents with rebuilt ones by attachment key exactly and each harvest-named one with the rebuilt documents of its item
  (best 5-word shingle overlap), and prints the counts; every pair under 0.5 overlap, each explained (the #382 `peace`
  pairs of one attachment ran 0.28 to 1.00, median 0.90); every harvest document with no rebuilt counterpart; and every
  rebuilt document in three classes: another PDF of a held item, an item `fraser` never held, or the same attachment. It
  also lists the build list's live PDFs that `cred_items` lacks, which is the skipped (textless) set with item and
  citation keys: cred names those only in one warning that R cuts (the #382 `peace` build log ended truncated after 8 of
  17). Its output is the run's log.
- **`0161` reads no store.** Its `code` comes from the farm targets, which a caller takes from `data/corpus_tags.csv`;
  only its header's "harvest tag" wording moves ("the target's group"). No farm run is in scope.
- **The build waits for PR #424 (move 39) to merge and for its writes to sync.** Its live `0275` run replaced
  `2ZK7KDZI`'s scan (`fraser`'s `WILL__23772.pdf`) with an OCR, and it edits `scripts/README.md` and `NEWS.md`.

### Answered at the plan gate, 2026-12-15 (#374's body, by the owner)

1a, 2a, 3a, 4a and 5a: every recommended option, so the phases below stand as written. The decisions as they were put:

1. What does the rebuilt `fraser` hold? (Probe of 2026-12-14, the local Zotero through cred's snapshot: all 265 items
   `fraser`'s 272 documents join sit in `regions/fraser`, key `XC9H2B6Q`, or in its nine extent children; those ten
   collections hold 339 live items, 295 with a PDF, 298 PDFs. 30 of `fraser`'s documents, 19 of the 20 named
   `fraser__<id>`, the one `FRAS__<id>` and 10 key-named, join items that sit in `regions/fraser` itself and in no
   extent collection.)
    a. The `regions/fraser` collection and its nine extent children, `COLLECTIONS=XC9H2B6Q` plus the nine keys
       (recommended): every one of `fraser`'s items holding a PDF, and about 30 items with a PDF it never held. A later
       `0153` filing lands in an extent collection, so an update with the same build list takes it in with no list to
       keep; so does anything any workflow later files into `regions/fraser` itself, some of whose items also sit in
       `peace`, `mackenzie` or `species/chinook`.
    b. Only the 265 items `fraser` holds now, from a `data/fraser_members.csv` key list filed into a collection of its
       own by `0270`, as `pine` and `peace` were: the document set stays as it is, and every later filing must be
       added to the list by hand.
2. Where does each document's watershed group live once its name no longer carries it?
    a. In `data/zotero_key_map.csv` (recommended): `data-raw/store_key_map.R` reads `fraser`'s documents from cred's
       item record, and `0154` reads the group and the report id there, so it keeps running from the store and tracked
       files with no Zotero, as now. The map gains `watershed_group_code` (the extent collections the item sits in,
       sorted and joined by `;` for the 5 items in two or three, which can never be one farm target's `code`: move 11
       should know), its `file` key becomes cred's `origin_id` for a cred document (in `data/corpus_tags.csv` too),
       `origin_kind` gains `cred`, and the twin columns go, since no harvest name is left to pair. This reverses the
       map script's stated plan to retire once `fraser` is cred-built.
    b. Read live, the `pine` and `peace` precedent: `0154` reads cred's item record and a snapshot of the local Zotero
       itself (report id from Extra or url, group from collection membership), and the key map and
       `data-raw/store_key_map.R` retire. One file fewer, and `0154` then needs a synced Zotero on the machine that runs
       it.
    c. On the items: each item's Extra gains `extent <code>` through the Web API (about 265 item edits), and `0154`
       reads it as in b. The library carries the group for every reader, at the cost of writing it there and keeping
       it right when an item moves between collections.
3. What group does an item in `regions/fraser` alone carry? (Today 20 `data/corpus_tags.csv` rows read `fraser` and one
   `FRAS`, from their harvest names.)
    a. `fraser`, the region's own code, as the 20 harvest names wrote it (recommended): the one `FRAS` row becomes
       `fraser`, and every document keeps a group.
    b. Blank: the item sits in no watershed group's collection, so it claims none, and those 21 rows lose the group
       they carry now.
4. What happens to harvest text the rebuild cannot carry? `HESXZD5I` (`FRAN__16181.pdf`, report 16181, the third most
   table-dense document in `data/corpus_tags.csv`, 54 captions) holds only two `.xls` files and no PDF, so cred leaves
   it out; the comparison may find more (a pair under 0.5 overlap where the harvest took a PDF `0153` never filed).
    a. Attach the PDF to its item before the build (recommended): the report's EcoCat page fetched again and the PDF
       uploaded through the Web API onto the existing item (`0153 --top-up` never attaches a PDF, so this is a `0275`
       row or a one-off upload logged), then a sync; any further case the comparison finds is listed and put to the owner
       before the push.
    b. Accept the loss: the build goes ahead, and every harvest document with no rebuilt counterpart is listed in the
       comparison log and the archive README.
5. What becomes of `0152`, `0156` and `0153 --from-store`? After the push no harvest store remains anywhere: `0152`
   ingests harvest files into a store, `0156` drops a key-named copy whose text is its harvest-named twin's, and
   `--from-store` reads report ids out of harvest names.
    a. Retire them (recommended): `0152` and `0156` are deleted, `--from-store` is removed from `0153`, and the run
       order says a new report reaches `fraser` through `0153` into its extent collection and `0150 ACTION=update` with
       the store's build list; the harvest workflows stay, since `0153` files from their harvest dir.
    b. Keep them, each refusing a cred-built store and naming that route: they stay usable on a harvest store built
       again some day, and `0156` can then run on no store at all.

### Answered in this session, 2026-12-15 (the owner, through the question tool)

6a: attach all 25.

6. Harvest text the rebuild does not carry (decision 4a: "any further case the comparison finds is listed and put
   to the owner before the push"). The first build (2026-12-15, 230 documents) carries no text for 25 harvest
   documents that held some: 18 pairs whose rebuilt document is another document of the report (the harvest took an
   appendix, field forms, a lake inventory or a cross-section sheet; 0153 filed the main report), and 7 items whose
   filed PDF reads no text where the harvest's did (`HESXZD5I` among them, its file not yet synced). The other 15
   pairs under 0.5 are one document read by two readers.
    a. Attach the harvest's document to each of the 25 items (recommended): its EcoCat page read again, the PDF whose
       text matches the harvest document found by shingle overlap, uploaded onto the item through 0153's `attach()`,
       then a sync, `ACTION=update` with the build list, the comparison rerun, and the push.
    b. Push as built: the 25 documents' text leaves the store (it stays in the archived harvest copy), each listed in
       the archive README.
    c. Restore only the 7 items left with no text at all, and accept the 18 whose main report the store now holds.

## Phase 0: Ready the inputs

- [x] Re-read #374's body for answers the coordinator wrote (`### Answered at the plan gate`), record them under
  "Decided at the gate", move them out of `## Open decisions`, and revise Phases 1 to 4 to the answers (the phases
  below are written for 1a, 2a, 3a, 4a and 5a).
- [x] Tick the #407 line of #374's body (merged in PR #423).
- [x] Wait for PR #424 to merge, then `git fetch -q origin && git merge origin/main`, and confirm Zotero has synced its
  writes (`2ZK7KDZI`'s attachment is the OCRed file).
- [x] Pull `fraser` into this worktree's `data/rag/` from the bucket (`cred::crd_store_connect("fraser", dir =
  "data/rag")`), never from the main checkout's copy (a stale July file, md5 `642d874e`); check its md5 is the
  manifest's (`1ea95f22` at the park) and the key map's `store_md5`. Copy it to `data/rag/fraser_harvest.duckdb`, then
  to the bucket's archive (decided above) with its `data/archive_index.csv` row.
- [x] Check cred is at least 0.13.0 (0.17.0 at the park), Ollama answers `nomic-embed-text` (the manifest's embedder,
  768), and Zotero is synced.
- [x] Count the 265 items holding a live PDF in the build list (264 at the park, `HESXZD5I` the one without), and
  attach `HESXZD5I`'s PDF by decision 4, then re-count.

## Phase 1: Read the group from the item, not the name (before the build)

- [x] Baseline: rerun `data-raw/store_key_map.R` unchanged at HEAD on the harvest `fraser` and diff against the
  committed map, so a Zotero change since the map was written is told from the code change.
- [x] `data-raw/store_key_map.R`: a cred-built store (decided above) is read from `cred_items`, one row per `origin_id`
  (`join` = `cred_item`), with the one-to-one stop; `watershed_group_code` for a cred row from the extent collections
  holding the item (0153's `COLLECTIONS`, already read from its source; `fraser` for `regions/fraser` alone, by
  decision 3), for a harvest row its name's extent as written (`fraser` stays lower case, as `data/corpus_tags.csv`
  holds it), and blank for a key-named row (`corpus_tags.csv` holds `NA` there). On the 255 harvest rows it also prints
  the extent read from collection membership (not stored) and stops unless the name's extent is among them for every
  item in an extent collection, listing the 21 in `regions/fraser` alone: the collection rule's check before the build.
  An `OUT=` path lets it write elsewhere. Rewrite its header (it says the map retires with #374).
- [x] Commit, rerun on the harvest `fraser`: every row equal to the baseline but the new column, and that column the
  name's extent on all 255 harvest rows; commit the map.
- [x] `scripts/0154-corpus-tag.R`: `watershed_group_code` from the map's column, the document key as the map keys it,
  `origin_kind` `cred` decided by origin path first, the one-to-one stop for a cred-built store, a stop on any document
  the map lacks, and its duplication block reworded (in a cred store a shared report id is several PDFs of one item).
  Header lines 21-31 and 86-97 revised. Rerun on the harvest `fraser`, with `data/priority_farmed_all.csv` unchanged:
  `data/corpus_tags.csv` unchanged byte for byte.
- [x] Dry run of the cred branch on `pine` (5 documents, cred-built, pulled into `data/rag/`), the map written to
  `OUT=` in the scratch directory: 5 rows, all `cred_item`, no stop. No script here has a test; these reruns are the
  check, and a helper shared by two scripts stays in both (the package takes code that has run on two regions), each
  guarded by the map's stop.

## Phase 2: Build, compare, push

- [x] `data-raw/store_rebuild_compare.R` (decided above): committed before it runs; reads `RAG_DIR`'s
  `fraser_harvest.duckdb` with the committed key map (no `ambiguous` or `none` row, `store_md5` the harvest copy's), the
  rebuilt `fraser.duckdb` with its item record, and the Zotero snapshot for the build list's live PDFs.
- [x] `ACTION=build STORE=fraser COLLECTIONS=XC9H2B6Q,KVAZMDU9,8PE924W9,TD384BBA,6MAEDJJK,9GE8WK2K,E8SC2MAW,JVPHQ8KK,UKKDUN7W,977GE58E OVERWRITE=TRUE Rscript scripts/0150-store.R`,
  logged to `scripts/logs/rag/<yyyymmdd>_0150_374_build_fraser.log`. Its members left out (no key, no live PDF) are
  failures to fix before the push, not explanations; its dropped list is every harvest origin and says nothing.
- [x] Run the comparison into `scripts/logs/rag/<yyyymmdd>_0150_374_compare_fraser.txt`. A pass: every one of the 265
  items present unless all its harvest documents are among the 75 textless ones (`documents.text` empty, counted
  2026-12-07) or its PDF is in the skipped set; `2ZK7KDZI` expected present with text the harvest copy lacked; every
  pair under 0.5 explained; every added document in one of the three classes. Expected size: about 300 documents from
  298 PDFs less the skipped set.
- [x] `ACTION=check STORE=fraser`: every row `ok`, any other explained, logged.
- [x] `ACTION=push STORE=fraser CONFIRM=TRUE`, logged; read the push's result, then the manifest's md5, documents and
  chunks against the local file before any verified connect.

## Phase 3: Downstream on the rebuilt store

- [x] Remove the harvest, key-name and listed paths and the twin comparison from `data-raw/store_key_map.R` and commit;
  then rerun it on the rebuilt `fraser` (about 300 rows, all `cred_item`, none `none`, every group filled) and commit
  the map in a second commit (the script refuses to run uncommitted).
- [x] Rerun `0154`: `data/corpus_tags.csv` from the rebuilt store; report the tag counts and the farmed join beside
  the harvest run's.
- [x] By decision 5a: delete `scripts/0152-rag-add-harvest.R` and `scripts/0156-rag-dedup.R`, remove `--from-store`
  and `ids_from_store()` from `0153` with its docstring lines 55-56 and 65-67, and prove `0153 --dry-run --top-up`
  reads as before. (Under 5b instead: each refuses first, before any other read, proved with `--dry-run` and
  `DRY_RUN=1`, and `0156`'s harvest-copy proof runs before the map loses its harvest rows.)
- [x] `0161`'s header: "harvest tag" reads as the farm target's group. `scripts/0150-store.R`: header lines 44-57
  (including "Prefer the harvest path ... for anything group-scoped", now wrong advice) and the comment at 210-214.

## Phase 4: Records

- [x] The instructions file: line 4's pipeline ("harvest → Zotero → ragnar store"), the key map's `data/` root entry
  (128-130), the Ragnar section (287's local writes, 293's update refusal, 304-311 on `fraser` as the one store cred did
  not build), the EcoCat section's "the store holds one document's text per report" (352-356) and 360's "the harvest
  tags one extent".
- [x] `scripts/README.md`: the run-order block (15-34: `0152`, `0154` after `0152`, `0156` before pushing, the key-map
  note), `--from-store` (271, 309-310), the `0150` update clause (349), 712's "a harvest store waits for its next `0152`
  build", a `fraser` build line beside the other cred-built stores, and the `0152`, `0154` and `0156` sections.
  `data-raw/README.md`'s key-map lines and a line for `store_rebuild_compare.R`. Grep `research/` for `fraser` as a
  harvest store.
- [x] `planning/backlog.md`: batch 54's Touches line gains `data-raw/store_rebuild_compare.R`, `data-raw/README.md`,
  `scripts/README.md`, the instructions file, `NEWS.md` and `data/archive_index.csv`.
- [x] `NEWS.md` bullet under the development heading.
- [x] File the follow-up issue: OCR the `fraser` PDFs the rebuild skips as no text, by the move 39 route, with the
  count and item keys from the comparison's skipped list.

## Owed at the end (reported, done after merge)

- [ ] Tick move 36 and batch 54 in `planning/backlog.md`, with the PR link; moves 11 and 28 waited on this move.
- [ ] Mark #374's two open tasks done by hand once the PR has merged.

## Validation

- [x] Tests pass (`devtools::test()`, 0 failed)
- [x] `/code-check branch`: three rounds at least, ended on an enumeration of every claim the diff wrote
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion; its README carries the Measurement (documents, chunks, md5 before and after,
  skipped and added counts, the archived harvest copy) and the Evidence prefix `scripts/logs/rag/<yyyymmdd>_0150_374_*`
- [x] The public sweep holds at its baseline (`public_sweep.py` from the #56 archive) over the branch; after the merge of v0.13.2, `python3 -I data-raw/public_sweep.py tree` (#411's copy) reads no hits at the base and at HEAD

How each change is proved: the map (against an unchanged baseline) and `corpus_tags.csv` reproduced on the harvest
store, and the cred branch run on `pine`, before the build (Phase 1); the comparison and check logs for the build; the
manifest read back after the push; and the retired paths shown gone without moving `0153`'s other modes.
