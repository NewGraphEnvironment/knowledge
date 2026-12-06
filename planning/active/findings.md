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
  11639, 11657, 14397, 14725 (three), 19665, 19694, 23005, 23056, 23772, 34087, 51910, 59227, 8088, 10110, 214.
  Copies whose PDFs differ: 52264, 52313, 50797, the FWCP pair. Copies where only one holds a PDF: 154, 8931, 58639.
  Copies with no PDF on any copy: 51631, 51633, 51634; 51630 has one PDF, on `I2JGLSKW`.
- Report 7296: four different works, each with its own PDF (Baxter & Oliver 1997, the 1999 metapopulation sample
  collection report under two author orders, Pollard 2001). `pollard2001LifeHistory` is cited by
  `research/bull_trout_forms.md` and `research/bull_trout_juveniles.md`. The two 1999 copies (`DRKN3NIU`, `S3WI5MTG`) have the same title and
  different md5s, so Phase 1 compares them by text.
- Keys a committed document cites, among the duplicates: `stamford_etal2017FWCPArctic` (knowledge and report
  repositories), `mackay_etal1998MidBulkleyDetailed` (1 repository), `ncfdc1998MidBulkleyDetailed` (6),
  `ncfdc1998MidBulkleyDetaileda` (1), `beaudry2013Assessmentassignmenta` (9), `…b` (2), `…c` (1, report 51631, whose
  other copy is cited nowhere), `beaudry2014Assessmentassignmenta` (7), `…b` (5), `hooft2014PrinceGeorge` (2, no PDF),
  `hooft2015Fishpassage` (report repositories), `pollard2001LifeHistory` (knowledge). Counts are repositories whose
  `.bib` or text holds the key, not yet split into the two. No other duplicate key is
  cited.
- `I2JGLSKW`'s key `newgraphenvironment/regions/parsnip` is not Better BibTeX's formula, so it was set by hand in
  Extra.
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

## Errors Encountered

| Error | Resolution |
|-------|------------|
