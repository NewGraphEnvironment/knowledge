# Findings — Backlog move 35: fraser's twice-filed reports merged, pine and peace rebuilt through cred (#382)

## Issue context

**If we do it:** each EcoCat report has one item in the group library, `fraser` stops returning 11 reports twice, and
`pine` and `peace` are built by cred, so each of their documents carries its Zotero item record. **If we never do:**
`0153` skips eight `fraser` reports as ambiguous on every run, 11 reports get two chances at every `fraser` search,
and `pine` and `peace` keep textless documents and documents that join no item.

Backlog move 35 in `planning/backlog.md`. It waits on move 34 (#358), which writes `data-raw/store_key_map.R` and the
key map's `twin_same` column that both batches read, and on move 33 (#357), which writes the attachment verdicts table
this move's OCR and recorded merges write too; moves 28 and 36 (#374, the `fraser` rebuild) wait on this move. Run
`/planning-init <this issue>` once moves 33 and 34 have merged: one phase per batch, one PR. When the plan finds that a batch,
or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own
issue naming move 35, and places it nowhere in the backlog file.

## Batch 52: fraser's twice-filed reports merged, copies dropped

**Why here:** both split from move 34 at its gate (2026-12-06) and found by its batch 49; one sitting with Zotero
synced: the merges through the Web API by the instructions file's merge recipe, the kept item being the one a
committed document cites, then `0156`'s drop of the 11 copies the key map marks `twin_same`, the store checked,
tagged and pushed (reading the push's result before any verified connect), then one rerun of the key map. #374 is
blocked by both. The FWCP 2017 grayling synthesis pair is one of the merges: its cited key is kept, so the key map
script's hand-joined entry for `pine`'s copy is repointed to it, and #375's key list follows.

**Touches:** `data/zotero_key_map.csv`, `data/corpus_tags.csv`, `data-raw/store_key_map.R`,
`data/zotero_attachment_verdicts.csv`, `data/grayling_members.csv`

**Gate:** a report id whose two parents are both cited by a committed document: which key stays; whether the merges
are recorded as `0275` `merge-items` rows.

| issue | title |
|---|---|
| #372 | Merge the EcoCat reports filed twice in the group library (29 report ids, 20 of them fraser's) |
| #373 | Drop fraser's 11 key-named copies whose text is their harvest twin's, and push the store |

## Batch 53: pine and peace rebuilt through cred

**Why here:** both split from move 34 at its gate (one rebuild issue per store); after batch 52, whose FWCP merge
changes one of `pine`'s keys; the same build-check-push chain, and the key map rerun once after the stores move. An
OCR goes through a `replace` row in the attachment verdicts table and `0275`. Once both stores are cred-built, the
instructions file's lines on stores outside Zotero storage and on `peace` being key-named change, and
`scripts/README.md`'s store build lines gain them: line edits.

**Touches:** `data-raw/store_key_map.R`, `data/zotero_key_map.csv`, `scripts/0150-store.R`,
`data/zotero_attachment_verdicts.csv`

**Gate:** how New Graph's own five reports enter the group library from their report repos (the reference convention
keys one of our reports by its repository name, so the plan settles which key a group item carries); whether Tredger
& Wightman 1977 is OCRed before the build; whether `pine` is built from a new collection or from a keys input to
`0150`.

| issue | title |
|---|---|
| #375 | Rebuild pine through cred from its five group items |
| #376 | Rebuild peace through cred, with New Graph's own reports filed as items |



## Exploration, 2026-12-06

Read through a `crd_zot_snapshot()` copy of the group library, and every local checkout grepped for the parents'
citation keys (committed `.bib`, `.Rmd`, `.md` and `.csv` files; backups, logs, archives and worktree copies left out).
GitHub code search re-checks it in Phase 1.

- All 67 parent items #372 names, and the FWCP pair, are live. Copies with the same PDF md5: 10632, 11418, 11430,
  11639, 11657, 14397, 14725 (three), 19665, 19694, 23005, 23056, 23772, 34087, 51910, 59227 (three), 8088, 10110, and
  two of 214's three (the Phase 2 read found the third, `HGLU4WNZ`, holds another document of the report).
  Copies whose PDFs differ: 52264, 52313, 50797, the FWCP pair. Copies where only one holds a PDF: 154, 8931, 58639.
  Copies with no PDF on any copy: 51631, 51633, 51634; 51630 has one PDF, on `I2JGLSKW`.
- Report 7296: four different works, each with its own PDF (Baxter & Oliver 1997, the 1999 metapopulation sample
  collection reports for the Pine and Murray rivers, Pollard 2001; this bullet first read the two 1999 reports as one,
  corrected by the Phase 2 read). `pollard2001LifeHistory` is cited by
  `research/bull_trout_forms.md` and `research/bull_trout_juveniles.md`. The two 1999 items (`DRKN3NIU`, `S3WI5MTG`) were first read as one
  title; Phase 2 found their titles and texts differ.
- Keys a committed document cites, among the duplicates: `stamford_etal2017FWCPArctic` (knowledge and report
  repositories), `mackay_etal1998MidBulkleyDetailed` (1 repository), `ncfdc1998MidBulkleyDetailed` (6),
  `ncfdc1998MidBulkleyDetaileda` (1), `beaudry2013Assessmentassignmenta` (9), `…b` (2), `…c` (1, report 51631, whose
  other copy is cited nowhere), `beaudry2014Assessmentassignmenta` (7), `…b` (5), `hooft2014PrinceGeorge` (2, no PDF),
  `hooft2015Fishpassage` (report repositories), `pollard2001LifeHistory` (knowledge). Counts are repositories whose
  `.bib` or text holds the key, not yet split into the two. No other duplicate key is
  cited.
- `I2JGLSKW`'s key `newgraphenvironment/regions/parsnip` is not Better BibTeX's formula, so it was set by hand, in
  its `citationKey` field (it has no Extra; this bullet first said Extra).
- Tredger & Wightman 1977's PDF (`5QHVCWSE`, `tredger_wightman_1977_ne_coal_barriers.pdf`) holds 1 word in
  `pdftotext`. Stuart & Chislett 1979's item holds `stuart_chislett1979AspectsLife_ocr.pdf` (`6V6ET4BB`, 18,886
  words).
- `peace`'s `ZBQMA24R.pdf` is `WVTFGPUT`'s attachment (the FWCP copy that is merged away), and `pine`'s FWCP document
  is joined to `WVTFGPUT` through the key map's listed entry.
- `0275`'s `merge-items` refuses when the kept item holds no stored PDF, and it never re-parents an attachment.
  `0270` builds a collection from `data/<collection>_members.csv` and `_additions.csv` (`--collection`, `--parent`).
  `0150 ACTION=build` takes collections only.
- `data/corpus_tags.csv` holds `fraser`'s documents only.
- The key map's `fraser` ambiguous rows: BOWR 23005, 23056, 34087, 52264, 52313; MCGR 10632, 19694; WILL 214; fraser
  14397, 19665. `peace`'s `none` rows: `KH425PGQ.pdf` and `MACK__60017`, `62435`, `63072`, `63248`.

## Plan review, 2026-12-06

`review-plan.md` holds the review and each verdict. Checked against the data before folding:

- 10 of the 11 `twin_same` rows are key-named `fraser` documents on duplicate parents (`HMR5NEN5`, `JJWKXC6Q`,
  `MN9BA98H`, `JFH5SDMT`, `7MA9CHXI`, `RM52JQPV`, `N5VWQAJJ`, `4BPAPKZJ`, `IGD2QX28`, `ZD3SN6XP`); `0.pdf` is the
  eleventh, on `XTMQHJGT`. So the dedup runs before the merges.
- `peace` holds both copies of 8088 (`BX22PVXS` on `652MPRPR`, `6G7NQIFD` on `HBJPTW37`), `AG4ZUSRD` on `2ZK7KDZI`
  (23772) and `9U26CVS5` on `AQQGPKSX` (154).
- Seven more key-named `fraser` documents sit on duplicate parents: `739GVVR4` (19665), `BBV9ASC8` (11418),
  `KB8IS939` (11430), `MEIE2K79` (11639), `PF66XB2S` (11657), `KAW3R6X7` (52313), `P69J24RE` (52264).
- `data/grayling_members.csv` names `beaudry2014Assessmentassignment` (`IWJYZFS6`, holding the PDF) in place of
  report 51634's `YQVI79FL`.
- `stamford_etal2017FWCPArctic` is cited by five `research/` files (grayling forms, fry, movements, spawning sites,
  summer), not seven.

## Phase 2 read, 2026-12-07 (UTC)

Read through a `crd_zot_snapshot()` copy (each copy's fields, collections, attachments, PDF md5 and `pdftotext` words,
and 5-word shingle overlap between copies' PDFs), every local main checkout grepped (`git grep -w -F`, tracked files,
archives and logs left out), and every key to be trashed searched with GitHub code search (2026-12-07). Citations are
split into a `.bib` entry and a citation in text: two whole-library exports and one 1,067-entry bibliography hold
nearly every key and cite none, so a `.bib` entry alone counts as uncited.

- **Copies with no report id**, found by title: `IWJYZFS6` (Beaudry 2014, Table watershed, report 51634, its url
  `…/r51634/…`, holding the PDF) and `5DJNPC7Y` (`stamford_etal2017FWCPArctica`, a third FWCP copy with no PDF, in
  `references`). Both join their merges. No other title within Jaccard 0.7 of a copy is the same work.
- **Report 7296 is four works, not three**: `DRKN3NIU` is the Pine River sample collection report and `S3WI5MTG` the
  Murray River one (titles differ; 1 % shared shingles). Nothing in 7296 is merged.
- **Different documents of one report**: 214 (`HGLU4WNZ`'s 25,663-word complete report against the 1,432-word
  harvest PDF), 52264 and 52313 (0.3 to 0.5 % shared shingles). The other copy's PDF moves onto the kept item.
- **Same text, different md5**: 50797 and the FWCP pair (shingles 1.0 both ways). Nothing moves.
- **Keys cited in text** (all others are cited nowhere, or only in whole-library bibliographies):
  `hooft2015Fishpassage`, `stamford_etal2017FWCPArctic`, `beaudry2014Assessmentassignment` (and this repository's
  `data/grayling_members.csv`), `beaudry2013Assessmentassignmenta` (2021 to 2025 Peace reports and proposals),
  `beaudry2013Assessmentassignmentc` (the 2025 Peace report), `beaudry2014Assessmentassignmenta` (a 2021 progress
  update and the 2025 Peace report), `beaudry2014Assessmentassignmentb` (the 2023 Peace report),
  `mackay_etal1998MidBulkleyDetailed` (a 2024 restoration report, cited there 2026-01 to 2026-03),
  `ncfdc1998MidBulkleyDetailed` (a 2020 Bulkley report and a chinook report, cited there 2026-02).
  `hooft2014PrinceGeorge` (58639) is in three bibliographies and cited in no text, so 58639 has no cited copy: its
  kept item is the one holding the PDF `peace` names.
- **Decision 1 applied**: 8931 keeps `mackay_etal1998MidBulkleyDetailed` (the newest text citation, and the PDF);
  51630 keeps `beaudry2013Assessmentassignmenta`, with `I2JGLSKW`'s PDF moved onto it; 51633 keeps
  `beaudry2014Assessmentassignmenta`. Swap issues go to the two repositories citing `ncfdc1998MidBulkleyDetailed`
  and the one citing `beaudry2014Assessmentassignmentb` in text.
- **Kept items** (report → kept, trashed): 154 `AQQGPKSX` ← `J4UGZDJH`; 214 `H8M4MGP5` ← `RM52JQPV`, `HGLU4WNZ`
  (`QLBT5RLP` moved); 8088 `HBJPTW37` ← `652MPRPR`; 8931 `ENVRJ3DM` ← `UJHD8ZSB`, `VVLITEIM`; 10110 `NB9NF8EJ` ←
  `HMR5NEN5`; 10632 `N5VWQAJJ` ← `CPG5ADIF`; 11418 `CDS995B7` ← `7CDK9MQX`; 11430 `DQWT52C2` ← `HTXHSZMQ`; 11639
  `V7QECUR2` ← `BEINHUPD`; 11657 `34TR7EQE` ← `WKEHAHP7`; 14397 `KFQLVT3X` ← `I6U4ZSDF`; 14725 `BG2EU9CJ` ←
  `MN9BA98H`, `XQP2PC2G`; 19665 `UUQZPCQJ` ← `4IUEQFBC`; 19694 `4BPAPKZJ` ← `V9RDT5JS`; 23005 `JFH5SDMT` ←
  `Q6F3MATP`; 23056 `ZNBK9JPW` ← `JJWKXC6Q`; 23772 `2ZK7KDZI` ← `82GFWH8M`; 34087 `IGD2QX28` ← `837T9JWW`; 50797
  `TEEK5HKA` ← `H5MI67K4`; 51630 `F9V4WDAD` ← `I2JGLSKW` (`64UB6N3T` moved), `CJA8M5QM`; 51631 `A3VR5X2P` ←
  `A7735EQR` (patch pair); 51633 `THRY4WL3` ← `SXKLBW47` (patch pair); 51634 `IWJYZFS6` ← `TUPPMGTM`, `YQVI79FL`;
  51910 `CP4ZESKQ` ← `7MA9CHXI`; 52264 `F5WWNW8K` ← `ZXGI8AHK` (`TFC86SZC` moved); 52313 `AJTTPI8P` ← `HQIRST3X`
  (`MM6WPM8K` moved); 58639 `68NCXWR3` ← `FXXN4G5W`; 59227 `5QI2M4EG` ← `979SCA42`, `ZD3SN6XP`; FWCP `DWW6U2TF` ←
  `WVTFGPUT`, `5DJNPC7Y`. 36 copies trashed into 29 kept items; 7296's four stay. `IWJYZFS6` and `DWW6U2TF` gain
  `EcoCat reportId 51634` and `52757` in Extra, since no copy left carries them.
- **Where the uncited rule lands differently from the plan's guess**: Phase 1's dedup already dropped the key-named
  `fraser` documents on 214, 10110, 10632, 14725, 19694, 23005, 23056, 34087, 51910 and 59227, so for those the next
  test (the extent's collection holding a file, then the un-suffixed key) chose. 23772 keeps `2ZK7KDZI` and 154 keeps
  `AQQGPKSX`, whose PDFs `peace` names, so `AG4ZUSRD` and `9U26CVS5` keep their joins.
- **Store documents expected to read `none` after the merges**: `peace/BX22PVXS.pdf` (8088's `652MPRPR`) and
  `peace/ZBQMA24R.pdf` (`WVTFGPUT`), besides the five already `none`. `pine`'s FWCP document is repointed to
  `stamford_etal2017FWCPArctic`. `peace/64UB6N3T.pdf` keeps its join: the attachment moves to `F9V4WDAD`.
- **Cred-built stores holding a copy**: only `IWJYZFS6` and `DWW6U2TF` (in `grayling`) and 7296's four (in
  `bull_trout`, not merged). So `bull_trout_grayling` and `habitat_modelling` are updated; no kept item in a store
  changes its PDF, so `0280` has nothing to re-verify.
- `0275`'s attachment move: `main`'s `0275` refuses 51630's row (`F9V4WDAD holds no stored PDF`); this branch's dry
  run moves `64UB6N3T` and trashes nothing it should not (`scripts/logs/rag/20261207_0275_382_dryrun.log`).

## Phase 2 after the merges, 2026-12-07 (UTC)

- **Swap issues** (decision 1): one each in the public 2020 Bulkley report repository and the public 2023 Peace report
  repository, and one in a private chinook report repository, each naming the dropped key, the kept key and the files
  citing it.
- **`bull_trout_grayling` and `habitat_modelling`**: `ACTION=update` with each whole build list kept every document
  (208 and 511, 0 added, 0 dropped) and left both files byte-identical to the bucket (`23594d79`, `5f0e1741`), so there
  was nothing to push. `ACTION=check` reads every row `ok` or `changed`, none missing or trashed: 109 of 208 and 140 of
  511 `changed`, two of them (`IWJYZFS6`, `DWW6U2TF`) this move's kept items and the rest library edits made before it.
  An update records no new item version for a document whose file is unchanged, so `changed` stays until a rebuild, as
  move 33 found (135 of its 138). No kept item in a store changed its PDF, so `0280` had nothing to check.
- **The key map's rerun** (`scripts/logs/rag/20261207_store_key_map.txt`): no `ambiguous` row. Against the committed
  map: the 11 dropped documents gone, fraser's 272 rows on the new `store_md5`, the 10 ambiguous harvest rows joined
  to the kept item, six harvest rows' joins moved to the kept item, `peace/64UB6N3T.pdf` following its moved
  attachment to `F9V4WDAD`, and `pine`'s FWCP document on `stamford_etal2017FWCPArctic`. `none` gained the two rows
  predicted (`BX22PVXS`, `ZBQMA24R`) and one not: `peace/FK5CABQ2.pdf`, whose item `A56NJA3Z` move 33 merged into
  `JSDILMU2` (`coxson_etal2020Ecosystemimpact`) after the committed map was written. Phase 4 translates it through
  move 33's verdict row. `fraser/0.pdf`'s listed entry went with the document (the unused-entry check refused it).
- **`0154`**: `data/corpus_tags.csv` 283 to 272 rows, the 11 dropped files and no other change.
- **`0153 --from-store data/rag/fraser.duckdb --dry-run`**: 0 ambiguous in every extent (BOWR 32, MCGR 19, WILL 11
  targeted, all filed).

## Phases 3 and 4, 2026-12-07 (UTC)

- **New Graph's five reports in `peace`** (title pages): the four *Restoring Fish Passage in the Peace Region*
  reports for 2021 to 2024 (`MACK__60017`, `62435`, `63072`, `63248`, EcoCat copies) and the 2020 *Parsnip River
  Watershed – Fish Habitat Confirmations* (`KH425PGQ`, an attachment key outside the group). Each has a public report
  repository; four have a `CITATION.cff` (not the 2020 one), which a read of stale local checkouts missed (open
  decision 3). The group already held each as a live item (decision 2 as carried out, in
  `task_plan.md`). Published PDFs: the 2021 to 2024 reports' `docs/` PDFs (versions 0.1.3 2022-11-09, 0.1.3
  2023-08-16, 0.1.1 2025-05-15, 0.1.3 2026-04-21); the 2020 report publishes HTML only, and its item already held a
  139-page PDF dated as the site is (August 30, 2020), so it was kept. A print of the tabbed site gave 3 pages, and of
  its linear form plus 17 appendix pages 83, both short of the item's PDF, and neither was used.
- **`peace`'s members** come from the committed map as it stood before the merges, translated through Phase 2's merge
  table and move 33's (`A56NJA3Z` → `JSDILMU2`): 117 documents, 115 items. `YYXBQE24` sat in `peace` twice (an earlier
  version of the 2023 report and its EcoCat copy), and 8088's two copies are one item.
- **`peace` rebuilt**: 98 documents, 14,908 chunks, none without text, `ACTION=check` 98 `ok`, pushed (`adb6539b`).
  The old store: 117 documents, 19 without text. The 17 textless scans cred skips are the 17 members with no new
  document, all 0 characters in the old store, so nothing searchable was lost; their OCR is #397. Of the 100
  documents that pair, 89 are the same attachment, whose text differs only by the reader (5-word shingles of the old
  document found in the new: median 0.90, range 0.28 to 1.00; the old store was ingested by `0151`'s path); the other
  11 are the two scans now OCRed, the four EcoCat copies now the published versions (0.66 to 0.87), the earlier version
  of the 2023 report (`F5RQI6F7`) now the published one (0.66), the 2020 report on its item's PDF (0.92), and the three
  that followed merges (8088's second copy, the FWCP copy, `FK5CABQ2`).
- **`pine` and `peace` leave the key map**, which covers `fraser` alone (272 rows, none `ambiguous`, none `none`).

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `0275` live run: `F9V4WDAD holds no stored PDF` on 51630's row, which moves the PDF itself (the dry run passed) | The pre-move check counted the row's own PDF only in a dry run; it now counts it in both, and checks again after the move. Nothing had been written; re-run after the fix |
| `store_key_map.R`: `listed but in no store: fraser/0.pdf` | The document was one of the 11 dropped twins: its listed entry removed |
