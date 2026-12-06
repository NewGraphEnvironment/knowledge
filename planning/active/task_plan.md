# Task: Backlog move 35: fraser's twice-filed reports merged, pine and peace rebuilt through cred (#382)

**If we do it:** each EcoCat report has one item in the group library, `fraser` stops returning 11 reports twice, and
`pine` and `peace` are built by cred, so each of their documents carries its Zotero item record. **If we never do:**
`0153` skips eight `fraser` reports as ambiguous on every run, 11 reports get two chances at every `fraser` search,
and `pine` and `peace` keep textless documents and documents that join no item.

Backlog move 35 in `planning/backlog.md`: batch 52 (#372, #373) and batch 53 (#375, #376), one phase per member, one
PR. Moves 33 (#357) and 34 (#358), which it waited on, merged on 2026-12-06. Move 36 (#374, the `fraser` rebuild)
waits on this move, and move 28 waits on it.

## Decided at the gate

No plan gate ran in this pane. A running coordinator dispatched the move after the owner's yes, so the coordinator's
plan gate reads this plan, and the owner answers what is left under `## Open decisions`. The decisions below are
mechanism, decided in the plan (2026-12-06, the planning session; the Plan review's corrections folded in, see
`review-plan.md`):

- **The dedup runs before the merges** (review finding 1). Ten of the 11 `twin_same` rows are key-named `fraser`
  documents whose parent is one of #372's duplicate copies, and the key map joins a key-named document only through a
  live parent. A map rerun after the merges would turn those rows `none` with no twin, and `0156` would drop fewer
  than 11 while the store's md5 still passes. So Phase 1 runs #373 on the committed map (`fraser` at `642d874e…`),
  and Phase 2 merges. The map is rerun after the merges, and `0154` after that last rerun.
- **How a merge is recorded:** as a `0275` `merge-items` row in `data/zotero_attachment_verdicts.csv`, the way move
  33 recorded its merges. Where no copy holds a PDF, as move 33 did it: one `patch` row on the kept item (the union of
  collections and `dc:replaces` as a list, its current `relations` read first, since a PATCH replaces the whole
  object), and one `{"deleted": 1}` `patch` row on each other copy, all named in `--only`. The verdicts stay the record
  of what was done to each item, and a re-run of `0275` changes nothing already done.
- **Which item is kept:** the one whose key committed documents cite, searched in every local checkout and through
  GitHub code search, as CLAUDE.md asks before trashing either copy of a pair. Uncited copies of one report: the copy
  holding the attachment a store document is named by (`fraser`'s and `peace`'s key-named documents), so the document
  keeps its join (review finding 8); else the one in its extent's collection holding a stored file (the key map's
  rule); else the one holding a PDF; else the un-suffixed Better BibTeX key. A report id whose copies are all cited is
  decision 1 below. Where a citation forces trashing the copy a store document is named by, the expected `none` row
  is listed in `findings.md` before the run.
- **Moving attachments between copies:** each `merge-items` row names, after the other copy, the attachments to
  move onto the kept item (`attachments=<other>;<att>;<att>`). Any content type can move: a different document of one
  EcoCat report keeps its xls or zip files too. A same-text pair names none, so only the kept item's file stays.
  `0275` moves the named attachments (PATCH `parentItem`, CLAUDE.md's merge recipe), then refuses to trash the other
  copy unless the kept item holds a stored PDF, counting in a dry run the files that would move. A row is `done` only
  when each named attachment's `parentItem` is the kept item. Today `merge-items` moves nothing and refuses a kept
  item with no PDF; report 58639's cited `hooft2014PrinceGeorge` and 8931's cited `ncfdc1998` keys hold no PDF.
- **A report id is not always one work.** Report 7296's four parents are three works: Baxter & Oliver 1997, Pollard
  2001, and a 1999 metapopulation sample collection report under two author orders (`DRKN3NIU`, `S3WI5MTG`, same
  title, different md5s). The three works are not merged with each other. The 1999 pair, and every pair whose PDFs
  differ (52264, 52313, 50797, the FWCP pair), are compared by text, 5-word shingles as `data-raw/store_key_map.R`
  does it. The same text means one work: merge, keeping the kept item's file. Different documents of one EcoCat report
  get one parent, the other copy's attachments moved onto it, which is how `0153` files a report
  (`file_report(all_docs=)`). Different works are not merged.
- **Copies with no report id:** Phase 1 also searches the group by title for copies of each work that carry no report
  id (review finding 6). Beaudry 2014's PDF sits on `IWJYZFS6` (`beaudry2014Assessmentassignment`), which
  `data/grayling_members.csv` names in place of report 51634's PDF-less `YQVI79FL`. A copy found this way joins its
  report's merge, and its key is weighed like the others.
- **Report 51630's `I2JGLSKW`**, whose key `newgraphenvironment/regions/parsnip` was set by hand in its Extra: it
  holds 51630's only PDF and no committed document cites it. If it is merged into a cited copy, its PDF moves to that
  copy. If it is kept, its `Citation Key:` line comes out of Extra, so Better BibTeX derives the key.
- **The FWCP 2017 grayling synthesis:** `stamford_etal2017FWCPArctic` (`DWW6U2TF`) is kept. It is cited by
  `data/literature_evidence.csv`, `data/grayling_members.csv`, five `research/` files and reports in other
  repositories, and `WVTFGPUT`'s key by nothing committed. Report id 52757 sits on `WVTFGPUT`, and the merge carries
  it onto `DWW6U2TF` (a `patch` of Extra if it is absent there). `data-raw/store_key_map.R`'s listed entry for
  `pine`'s copy is repointed to the kept key, and `data/grayling_members.csv` already names it.
- **Cred-built stores the merges touch are updated** (review finding 5), as move 33 did: a patch changes a kept item's
  version, so `ACTION=check` reads `changed` for it. `DWW6U2TF` is in `species/grayling`, which feeds
  `bull_trout_grayling` and `habitat_modelling`. Phase 2 lists every cred-built store holding a kept or trashed
  item, and runs `0150 ACTION=update` on each with its whole build list (from `scripts/README.md`), then pushes it.
  Where a kept item's PDF changes, `0280` runs for the evidence rows and `research/` quotes citing it.
- **Tredger & Wightman 1977 is OCRed before the build:** its PDF (`5QHVCWSE`) holds 1 word in `pdftotext`, measured
  2026-12-06. The OCR goes in as a `replace` row and `0275`, as Stuart & Chislett 1979's did. Stuart & Chislett's item
  already holds its OCR'd PDF (18,886 words).
- **`pine` and `peace` are built from collections of their own, under Fisheries** (`0270`'s default parent), not
  from a keys input to `0150`. `0270 --collection pine` and `--collection peace` file them from
  `data/pine_members.csv` and `data/peace_members.csv` (citation keys and a `source` column, as `0270` reads them), so
  `0150 ACTION=build` and `ACTION=update` work on them unchanged, and `scripts/README.md` lists their build lists as it
  lists every other store's. A keys input would leave `update` with no build list. They are not built from the
  extent collections (`0150`'s header example), because those hold items the stores never held: a collection of
  their own rebuilds what the store holds, so the comparison with the old store is document for document. Membership
  is direct, so the new collections add nothing to any other store.
- **The key map shrinks with the stores.** Once `pine` and then `peace` are cred-built, `data-raw/store_key_map.R`'s
  `stores` drops each (cred records their items), its `pine` listed entries go in the same commit (its unused-entry
  check refuses otherwise), and its header and CLAUDE.md's lines say which stores it covers. `data/corpus_tags.csv`
  holds `fraser` rows only, so `0154` is rerun for `fraser` alone.
- **How "every document holds text" is checked:** `ACTION=check` reads item status, not text, so each build's text
  is read from the store's `documents` table (characters per document; none empty), beside `ACTION=check`'s all `ok`.

## Open decisions

1. **A report id whose copies are all cited by committed documents** (measured 2026-12-06 in every local checkout;
   Phase 1 re-checks with GitHub code search and splits each count into a `.bib` entry and a citation in text, which
   move 33's reviews kept apart). Report 8931, the 1998 Mid-Bulkley detailed fish habitat assessment, has three items
   whose keys are all in committed repositories: `mackay_etal1998MidBulkleyDetailed`, which holds the PDF, in one
   report repository; `ncfdc1998MidBulkleyDetailed` in six; `ncfdc1998MidBulkleyDetaileda` in one. Report 51630 has
   `beaudry2013Assessmentassignmenta` (nine repositories) and `beaudry2013Assessmentassignmentb` (two). Report 51633
   has `beaudry2014Assessmentassignmenta` (seven) and `beaudry2014Assessmentassignmentb` (five), and the copy holding
   Beaudry 2014's PDF may be `IWJYZFS6`, which this repository cites. None of the three is a `fraser` report, and
   `0153` reads none of their collections. Options:
   (a) merge them, keep the key current work cites in its text (the newest committed documents), move the PDF onto
   it, and file an issue in each repository whose text cites a trashed key, naming the swap. This is what the owner
   chose for move 33's two cited pairs ("merge, keep the newer key"). A citing repository keeps building from its
   committed `.bib` until it next rebuilds its bibliography from Zotero. **Recommended.**
   (b) leave the three report ids unmerged, and record why in #372's closing note.
   (c) merge them and keep the key whose item holds the PDF.
2. **How New Graph's own five reports enter the group library** (#376). `peace` holds the four `MACK` reports and
   the Parsnip fish habitat confirmations report as the EcoCat copies, which are the stale submitted versions. None
   joins a group item. The reference convention cites one of our reports by its repository name, from that
   repository's `CITATION.cff`, and never through Zotero. A Better BibTeX key is never set by hand. Options:
   (a) file each as a group item from its report repository's published PDF (copied into the ignored `data/rag/pdf/`)
   and the metadata in its `CITATION.cff`, through a `data/peace_additions.csv` row for `0270`, with the key Better
   BibTeX derives. The item exists so stores can read it, and documents keep citing our reports by repository name.
   The row carries a published site's URL only where that report repository is public, and names no repository
   otherwise. This delivers #376's Plan. **Recommended.**
   (b) leave our own reports out of `peace`: the rebuild drops the five, which are read from their repositories.
   #376's first task is then declined, and the PR closes #376 with that reason.
   (c) rebuild `peace` now without them, and leave #376 open for the filing alone, which the PR does not close.

## Phase 1: Batch 52, fraser's copies dropped and the store pushed (#373)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 382 <branch> --batch 52`
  (T from `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing of this batch: write the
  line under `## Open decisions` and stop.
- [ ] Pull `fraser` verified (`cred::crd_store_connect("fraser")`). Its md5 is the committed map's `store_md5` for
  `fraser` (`642d874e…`). If it is not, stop: the map no longer describes the store, and a rerun after any merge
  loses the twins.
- [ ] `STORE=fraser DRY_RUN=1 Rscript scripts/0156-rag-dedup.R` drops exactly the 11 `twin_same` rows, then the run
  itself, on the committed map.
- [ ] Check the store: 283 documents to 272, no orphaned embeddings, a query returns. Push
  (`ACTION=push STORE=fraser CONFIRM=TRUE`), reading the push's result before any verified connect.

## Phase 2: Batch 52, the twice-filed reports merged (#372)

- [ ] Read each of the 29 report ids' parents and the FWCP pair through a `crd_zot_snapshot()` copy: each copy's
  title, PDF md5, text (5-word shingles against the other copy), other attachments, collections and citation key.
  Search the group by title for copies with no report id (Beaudry 2013 and 2014 at least). Find every repository
  citing each key (a grep of every local checkout and GitHub code search), split into `.bib` entries and citations in
  text. Class each id as one work, different documents of one report, or different works, and name its kept item by
  the rule above. List the store documents that will read `none` after the merges, and the cred-built stores holding
  any copy. Write it all to `findings.md`: report ids, item keys and counts, other repositories never by name.
- [ ] `0275`: `merge-items` moves the attachments a row names after the other copy, as the rule above says.
  `--dry-run` says what would move. Prove it in a dry run on report 58639's pair, and prove that `main`'s `0275`
  refuses the same row.
- [ ] Add a verdicts row for each merge (`merge-items`, or the `patch` pair where no copy holds a PDF), each row's
  `why` naming #372, its report id and the key kept, with decision 1's three report ids as the owner answered.
- [ ] `0275 --dry-run --only <the new rows' items>`, then the live run, then a second run reading `done` throughout.
  Wait for Zotero to sync before any read, since a build before the sync gives no sign it read the old state.
- [ ] After the sync: every kept citation key unchanged, report id 52757 on `DWW6U2TF`, each trashed copy deleted.
- [ ] Per decision 1: for each trashed key a committed document cites in its text, file an issue in the citing
  repository naming the swap (our own repositories, so no approval needed). Name them in #372's closing note in words.
- [ ] `0150 ACTION=update` on each cred-built store the read listed (`bull_trout_grayling` and `habitat_modelling`
  at least), each with its whole build list, then `ACTION=check` all `ok` and a push, reading each push's result.
  `0280` where a kept item's PDF changed.
- [ ] `data-raw/store_key_map.R`: `pine`'s FWCP listed entry names `stamford_etal2017FWCPArctic`. Commit, rerun the
  map on the deduped `fraser`: no `fraser` row `ambiguous`, and the `none` rows exactly the ones listed.
- [ ] `STORE=fraser Rscript scripts/0154-corpus-tag.R`: `data/corpus_tags.csv` loses the 11 dropped rows, and the
  report ids of the listed `none` rows, nothing else.
- [ ] `python3 scripts/0153-reports-to-zotero.py --from-store data/rag/fraser.duckdb --dry-run`: no report ambiguous
  in BOWR, MCGR or WILL.

## Phase 3: Batch 53, pine rebuilt through cred (#375)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 382 <branch> --batch 53`. On a non-zero
  exit or any line but `FREE`, build nothing of this batch: write the line under `## Open decisions` and stop.
- [ ] OCR Tredger & Wightman 1977 (`ocrmypdf --deskew` into the ignored `data/rag/pdf/`). Add a `replace` row on its
  item (attachment `5QHVCWSE`), run `0275` dry, then live, and wait for the sync.
- [ ] `data/pine_members.csv` with the five keys and their sources (`culling1999BurntRiver`,
  `stamford_etal2017FWCPArctic`, `guppy2007PeaceRiver`, `stuart_chislett1979AspectsLife`,
  `tredger_wightman1977ReconnaissanceFish`), then `0270 --collection pine` (parent Fisheries), dry, then live, and
  wait for the sync.
- [ ] `ACTION=build STORE=pine COLLECTIONS=<key> OVERWRITE=TRUE Rscript scripts/0150-store.R`. One document per live
  PDF of the five items (an item holding several PDFs gives several), none without text, and `ACTION=check` all `ok`.
  Push, reading the result.
- [ ] `data-raw/store_key_map.R` drops `pine` from `stores` and its listed entries in one commit. Rerun the map.

## Phase 4: Batch 53, peace rebuilt through cred (#376)

- [ ] Per decision 2. Under (a): identify each of the five from its text (title page), find its report repository's
  published version, and add a `data/peace_additions.csv` row for it, as decision 2(a) says.
- [ ] `data/peace_members.csv`: the citation key of each `peace` document's item, read from the committed map as it
  stood before the merges (the copy of it in the `0156` commit) and translated through Phase 2's merge table, so a
  document whose copy was trashed (both copies of 8088, 23772's `AG4ZUSRD`, 154's `9U26CVS5`) names its kept item.
  The FWCP copy names `stamford_etal2017FWCPArctic`, and `XDKIU3UA`, the trashed scan, names Stuart & Chislett's
  item. Then `0270 --collection peace` (parent Fisheries), dry, then live, and wait for the sync.
- [ ] `ACTION=build STORE=peace COLLECTIONS=<key> OVERWRITE=TRUE`. Compare it with the store it replaces: the
  expected count is one document per live PDF of the members (8088's pair becomes one; an item holding several PDFs
  gives several; the five under decision 2), each document's text against its predecessor's, and every document
  `0150` lists as dropped. None without text, and `ACTION=check` all `ok`. Push, reading the result.
- [ ] `data-raw/store_key_map.R` drops `peace` from `stores`, and its header says it covers `fraser` alone until move
  36. Rerun the map.

## Phase 5: Documentation

- [ ] `scripts/README.md`: `pine` and `peace` gain build lines beside the other cred-built stores, and its lines
  calling them stores outside Zotero storage, and the key map's line, change.
- [ ] `scripts/0150-store.R`: the header example that builds `peace` from extent collections, and the comments on
  the three harvest stores and the key map, name `fraser` alone.
- [ ] `data-raw/store_key_map.R`: its header lines on `peace`'s `XDKIU3UA`, its INPUT and the FWCP comment.
- [ ] CLAUDE.md: the lines on stores outside Zotero storage, on `peace` being key-named with 4 `MACK` documents, and
  on the key map's scope (`zotero_key_map.csv`'s line among them) name `fraser` alone.
- [ ] `planning/backlog.md`: tick move 35 and batches 52 and 53.

## Owed at the end (reported, done after merge)

- [ ] Mark #374 (move 36) unblocked by hand once this PR merges: its body's "Blocked by" task ticked.

## Validation

- [ ] Tests pass (`devtools::test()`)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved:

- The dedup: 283 documents to 272, no orphaned embeddings, a query returns, and the push log names `fraser`'s entry
  alone.
- Merges: `0275`'s second live run reads `done` throughout. The map's rerun has no `fraser` row `ambiguous` and only
  the listed `none` rows. `0153 --dry-run` reads no report ambiguous. The Web API shows each trashed copy `deleted`,
  every kept key unchanged, and each kept item that had a PDF still holding one.
- `0275`'s attachment move: a dry run on report 58639's pair says what would move, `main`'s `0275` refuses the same
  row, and the live run leaves the PDF on the kept item, its md5 unchanged.
- The updated cred-built stores: `ACTION=check` all `ok`, and each push log names its own entry alone.
- Each rebuild: no document without text, `ACTION=check` all `ok`, document counts and texts match the store it
  replaces with every difference named, and the push log names that store's entry alone.
- The logs go under `scripts/logs/rag/`, dated, and the archive README's Evidence cites their prefix.
