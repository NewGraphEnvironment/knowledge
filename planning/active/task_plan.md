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
plan gate reads this plan; the owner answered both open decisions in #382's body (below). The decisions below are
mechanism, decided in the plan (2026-12-06, the planning session; the Plan review's corrections folded in, see
`review-plan.md`):

- **The dedup runs before the merges** (review finding 1). Ten of the 11 `twin_same` rows are key-named `fraser`
  documents whose parent is one of #372's duplicate copies, and the key map joins a key-named document only through a
  live parent. A map rerun after the merges would turn those rows `none` with no twin, and `0156` would drop fewer
  than 11 while the store's md5 still passes. So Phase 1 runs #373 on the committed map (`fraser` at `642d874e…`),
  and Phase 2 merges. The map is rerun after the merges, and `0154` after that last rerun.
- **How a merge is recorded:** as a `0275` `merge-items` row in `data/zotero_attachment_verdicts.csv`, the way move
  33 recorded its merges. Where no copy holds a PDF, as move 33 did it: one `patch` row on the kept item (the union of
  collections and `dc:replaces` (as run: a single URI, written as a string, as move 33's single-replace row did), its current `relations` read first, since a PATCH replaces the whole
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
  item with no PDF; report 58639's `hooft2014PrinceGeorge` and 8931's `ncfdc1998` keys hold no PDF (Phase 2 found `hooft2014PrinceGeorge`
  in bibliographies only, cited in no text, so 58639 kept the copy holding the PDF).
- **A report id is not always one work.** Report 7296's four parents are four works (as read in Phase 2; the plan
  said three, taking `DRKN3NIU` and `S3WI5MTG` for one 1999 report under two author orders): Baxter & Oliver 1997,
  Pollard 2001, and the 1999 metapopulation sample collection reports for the Pine River and for the Murray River
  (different titles, 1 % shared shingles). None is merged with another. The 1999 pair, and every pair whose PDFs
  differ (52264, 52313, 50797, the FWCP pair), are compared by text, 5-word shingles as `data-raw/store_key_map.R`
  does it. The same text means one work: merge, keeping the kept item's file. Different documents of one EcoCat report
  get one parent, the other copy's attachments moved onto it, which is how `0153` files a report
  (`file_report(all_docs=)`). Different works are not merged.
- **Copies with no report id:** Phase 1 also searches the group by title for copies of each work that carry no report
  id (review finding 6). Beaudry 2014's PDF sits on `IWJYZFS6` (`beaudry2014Assessmentassignment`), which
  `data/grayling_members.csv` names in place of report 51634's PDF-less `YQVI79FL`. A copy found this way joins its
  report's merge, and its key is weighed like the others.
- **Report 51630's `I2JGLSKW`**, whose key `newgraphenvironment/regions/parsnip` was set by hand (in its `citationKey` field, not Extra, as code-check
  round 4 read it): it
  holds 51630's only PDF and no committed document cites it. If it is merged into a cited copy, its PDF moves to that
  copy. It was merged into the cited copy, so its key left the library with it.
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

### Answered at the plan gate, 2026-12-06 (the owner, in #382's body)

- **Decision 1, a report id whose copies are all cited by committed documents:** the owner's line: "(a) merge them,
  keep the key current work cites, move the PDF onto it, file an issue in each repository citing a trashed key".
  Applied with this plan's split of a `.bib` entry from a citation in the text: a key counts as cited where a
  document's text cites it, since a `.bib` entry alone breaks no build, so swap issues went to the repositories whose
  text cites a trashed key.
- **Decision 2, how New Graph's own five reports enter the group library:** the owner's line: "(a) file each as a
  group item from its published PDF and CITATION.cff through a data/peace_additions.csv row for 0270"; the plan's
  option (a) adds the key Better BibTeX derives and a URL only where the report repository is public.
- **Decision 2 as carried out (2026-12-07):** the group library already held a live item for each of the five reports
  (`V99NSE84`, `CQXEXDQ8`, `K9GF8QAW`, `YYXBQE24`, `DD8VHZGY`, keys Better BibTeX derived), which the plan's read had
  missed: `peace`'s copies were named by EcoCat report id or by an attachment key outside the group, so none joined
  them. Filing new items would have made the twice-filed items this move removes, so no `peace_additions.csv` was
  written: the existing items joined `peace`'s collection. The four whose repositories publish a PDF hold that PDF (two
  uploaded where the item had none, a `replace` row where it held an earlier version, one already held it); the 2020
  Parsnip report's repository publishes HTML only, and its item keeps the PDF it held, dated as the site is. Four of the
  five repositories carry a `CITATION.cff` (the 2020 Parsnip one does not); the plan's read of local checkouts missed
  them, and the items' metadata was left as it was, which is decision 3 below.


## Open decisions

3. **The four Peace reports' items and their `CITATION.cff`** (found by code-check round 4, 2026-12-07). Decision 2(a)
   named each report repository's `CITATION.cff` as the metadata source. Four of the five repositories carry one; the
   existing items keep their own metadata, two of whose titles carry grant codes (`CQXEXDQ8`, `K9GF8QAW`) where the
   `CITATION.cff` titles read "Restoring Fish Passage in the Peace Region 2021" and "2022". Options: (a) a `patch` row
   per item setting title, creators and date from its `CITATION.cff` (keys unchanged; a report citing one of these keys
   prints the new title at its next bibliography rebuild), as a follow-up issue; (b) leave the items as they are.
   Recommended: (a), filed as its own issue, since the stores read the PDFs, not the titles.

## Phase 1: Batch 52, fraser's copies dropped and the store pushed (#373)

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 382 <branch> --batch 52`
  (T from `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing of this batch: write the
  line under `## Open decisions` and stop.
- [x] Pull `fraser` verified (`cred::crd_store_connect("fraser")`). Its md5 is the committed map's `store_md5` for
  `fraser` (`642d874e…`). If it is not, stop: the map no longer describes the store, and a rerun after any merge
  loses the twins.
- [x] `STORE=fraser DRY_RUN=1 Rscript scripts/0156-rag-dedup.R` drops exactly the 11 `twin_same` rows, then the run
  itself, on the committed map.
- [x] Check the store: 283 documents to 272, no orphaned embeddings, a query returns. Push
  (`ACTION=push STORE=fraser CONFIRM=TRUE`), reading the push's result before any verified connect.

## Phase 2: Batch 52, the twice-filed reports merged (#372)

- [x] Read each of the 29 report ids' parents and the FWCP pair through a `crd_zot_snapshot()` copy: each copy's
  title, PDF md5, text (5-word shingles against the other copy), other attachments, collections and citation key.
  Search the group by title for copies with no report id (Beaudry 2013 and 2014 at least). Find every repository
  citing each key (a grep of every local checkout and GitHub code search), split into `.bib` entries and citations in
  text. Class each id as one work, different documents of one report, or different works, and name its kept item by
  the rule above. List the store documents that will read `none` after the merges, and the cred-built stores holding
  any copy. Write it all to `findings.md`: report ids, item keys and counts, other repositories never by name.
- [x] `0275`: `merge-items` moves the attachments a row names after the other copy, as the rule above says.
  `--dry-run` says what would move. Prove it in a dry run on report 58639's pair (as run: on 51630's row, since
  58639 has no cited copy and its kept item holds the PDF, so its row moves nothing), and prove that `main`'s `0275`
  refuses the same row.
- [x] Add a verdicts row for each merge (`merge-items`, or the `patch` pair where no copy holds a PDF), each row's
  `why` naming #372, its report id and the key kept, with decision 1's three report ids as the owner answered.
- [x] `0275 --dry-run --only <the new rows' items>`, then the live run, then a second run reading `done` throughout.
  Wait for Zotero to sync before any read, since a build before the sync gives no sign it read the old state.
- [x] After the sync: every kept citation key unchanged, report id 52757 on `DWW6U2TF`, each trashed copy deleted.
- [x] Per decision 1: for each trashed key a committed document cites in its text, file an issue in the citing
  repository naming the swap (our own repositories, so no approval needed). Name them in #372's closing note in words.
- [x] `0150 ACTION=update` on each cred-built store the read listed (`bull_trout_grayling` and `habitat_modelling`
  at least), each with its whole build list, then `ACTION=check` all `ok` and a push, reading each push's result.
  (As run: both updates left the files byte-identical to the bucket, so nothing was pushed, and `ACTION=check` reads
  every row `ok` or `changed`, none missing or trashed; `findings.md`, "Phase 2 after the merges", says why.)
  `0280` where a kept item's PDF changed.
- [x] `data-raw/store_key_map.R`: `pine`'s FWCP listed entry names `stamford_etal2017FWCPArctic`. Commit, rerun the
  map on the deduped `fraser`: no `fraser` row `ambiguous`, and the `none` rows exactly the ones listed (as run: those and `peace/FK5CABQ2.pdf`, whose item move 33
  merged after the committed map was written).
- [x] `STORE=fraser Rscript scripts/0154-corpus-tag.R`: `data/corpus_tags.csv` loses the 11 dropped rows, and the
  report ids of the listed `none` rows, nothing else.
- [x] `python3 scripts/0153-reports-to-zotero.py --from-store data/rag/fraser.duckdb --dry-run`: no report ambiguous
  in BOWR, MCGR or WILL.

## Phase 3: Batch 53, pine rebuilt through cred (#375)

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 382 <branch> --batch 53`. On a non-zero
  exit or any line but `FREE`, build nothing of this batch: write the line under `## Open decisions` and stop.
- [x] OCR Tredger & Wightman 1977 (`ocrmypdf --deskew` into the ignored `data/rag/pdf/`). Add a `replace` row on its
  item (attachment `5QHVCWSE`), run `0275` dry, then live, and wait for the sync.
- [x] `data/pine_members.csv` with the five keys and their sources (`culling1999BurntRiver`,
  `stamford_etal2017FWCPArctic`, `guppy2007PeaceRiver`, `stuart_chislett1979AspectsLife`,
  `tredger_wightman1977ReconnaissanceFish`), then `0270 --collection pine` (parent Fisheries), dry, then live, and
  wait for the sync.
- [x] `ACTION=build STORE=pine COLLECTIONS=<key> OVERWRITE=TRUE Rscript scripts/0150-store.R`. One document per live
  PDF of the five items (an item holding several PDFs gives several), none without text, and `ACTION=check` all `ok`.
  Push, reading the result.
- [x] `data-raw/store_key_map.R` drops `pine` from `stores` and its listed entries in one commit. Rerun the map.

## Phase 4: Batch 53, peace rebuilt through cred (#376)

- [x] Per decision 2. Under (a): identify each of the five from its text (title page), find its report repository's
  published version, and add a `data/peace_additions.csv` row for it, as decision 2(a) says (as run: no additions
  file, the five being existing items; "Decision 2 as carried out").
- [x] `data/peace_members.csv`: the citation key of each `peace` document's item, read from the committed map as it
  stood before the merges (the copy of it in the `0156` commit) and translated through Phase 2's merge table, so a
  document whose copy was trashed (both copies of 8088, 23772's `AG4ZUSRD`, 154's `9U26CVS5`) names its kept item.
  The FWCP copy names `stamford_etal2017FWCPArctic`, and `XDKIU3UA`, the trashed scan, names Stuart & Chislett's
  item. Then `0270 --collection peace` (parent Fisheries), dry, then live, and wait for the sync.
- [x] `ACTION=build STORE=peace COLLECTIONS=<key> OVERWRITE=TRUE`. Compare it with the store it replaces: the
  expected count is one document per live PDF of the members (8088's pair becomes one; an item holding several PDFs
  gives several; the five under decision 2; as run: 98 for 115 members, cred skipping 17 PDFs with no text, #397), each document's text against its predecessor's, and every document
  `0150` lists as dropped. None without text, and `ACTION=check` all `ok`. Push, reading the result.
- [x] `data-raw/store_key_map.R` drops `peace` from `stores`, and its header says it covers `fraser` alone until move
  36. Rerun the map.

## Phase 5: Documentation

- [x] `scripts/README.md`: `pine` and `peace` gain build lines beside the other cred-built stores, and its lines
  calling them stores outside Zotero storage, and the key map's line, change.
- [x] `scripts/0150-store.R`: the header example that builds `peace` from extent collections, and the comments on
  the three harvest stores and the key map, name `fraser` alone.
- [x] `data-raw/store_key_map.R`: its header lines on `peace`'s `XDKIU3UA`, its INPUT and the FWCP comment.
- [x] CLAUDE.md: the lines on stores outside Zotero storage, on `peace` being key-named with 4 `MACK` documents, and
  on the key map's scope (`zotero_key_map.csv`'s line among them) name `fraser` alone.
- [ ] `planning/backlog.md`: tick move 35 and batches 52 and 53, with the PR link, after the merge, as move 33's tick was
  (`dafdddd4`); moved to "Owed at the end".

## Owed at the end (reported, done after merge)

- [ ] Tick move 35 and batches 52 and 53 in `planning/backlog.md`, with the PR link.

- [ ] Mark #374 (move 36) unblocked by hand once this PR merges: its body's "Blocked by" task ticked.

## Validation

- [x] Tests pass (`devtools::test()`)
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved:

- The dedup: 283 documents to 272, no orphaned embeddings, a query returns, and the push log names `fraser`'s entry
  alone.
- Merges: `0275`'s second live run reads `done` throughout. The map's rerun has no `fraser` row `ambiguous` and only
  the listed `none` rows (as run: and `peace/FK5CABQ2.pdf`, from move 33). `0153 --dry-run` reads no report ambiguous. The Web API shows each trashed copy `deleted`,
  every kept key unchanged, and each kept item that had a PDF still holding one.
- `0275`'s attachment move: a dry run on report 51630's row (the plan said 58639's) says what would move, `main`'s
  `0275` refuses the same row, and the live run leaves the PDF on the kept item, its md5 unchanged.
- The updated cred-built stores: `ACTION=check` all `ok`, and each push log names its own entry alone (as run: rows
  `ok` or `changed`, none missing or trashed; no push, the files being the bucket's bytes).
- Each rebuild: no document without text, `ACTION=check` all `ok`, document counts and texts match the store it
  replaces with every difference named, and the push log names that store's entry alone.
- The logs go under `scripts/logs/rag/`, dated, and the archive README's Evidence cites their prefix.
