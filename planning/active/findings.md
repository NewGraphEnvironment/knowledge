# Findings — Backlog move 67: the central Zotero library's wrong document, unfiled items and duplicate records (#511)

## Issue context

**If we do it:** the Missinka River inventory's record holds that report, the fish passage methods items sit in the
collections their subject belongs to, and the duplicate records the owner agrees to are merged. **If we never do:** a search of the `peace`
store returns a lake inventory under the river report's name, and a citation key can name the copy without the PDF.

Move 67 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 67, and places it nowhere in the backlog file.

## Batch 85: The central Zotero library: a wrong document, items to file, a title and a profile lookup

**Why here:** one sitting of writes to the group library: both batches' writes first, then one sync, one rerun of the
library triage and one push per store. If batch 86 is split off, `peace` and `habitat_modelling` are pushed alone.

**Touches:** `data/zotero_attachment_verdicts.csv`, `data/zotero_library_merges.csv`, `data/zotero_library_triage.csv`,
`data/peace_members.csv`, `scripts/0270-habitat-collection-build.py`, `vignettes/planning-method.bib`,
`research/zotero_libraries.md`.

**To decide at the plan gate:** nothing of the work's own; a person is present for the live library writes and each store
push.

| issue | title |
|---|---|
| #477 | Put the Missinka River inventory report on its central record (backlog move 28) |
| #483 | File the personal library's fish passage methods items and one chinook document in their subject collections |
| #484 | base_attachment_path() reads whichever Zotero profile a glob returns first |
| #495 | Hooft (2015) title prints in lower case in the planning-method article's references |

## Batch 86: Duplicate central Zotero records merged

**Why here:** one triage rerun and one push per store serve it and batch 85. On 2026-12-22, 22 DOIs and
82 title-and-year pairs sat on more than one central record; the lists overlap and some pairs are different works.

**Touches:** `data/zotero_attachment_verdicts.csv`, `data/zotero_library_triage.csv`, `data/zotero_key_map.csv`,
`research/zotero_libraries.md`, and the members list of each store that held a trashed key.

**To decide at the plan gate:** which duplicates are merged: only those a cited key, a store or the triage meets, or
every pair the reviewed list confirms. A person is present, as for batch 85.

| issue | title |
|---|---|
| #482 | Merge duplicate central Zotero records of one work |


## Measured while planning, 2026-12-23

Read from a guarded copy of the local Zotero database (`0270`'s `db()`), with the triage script's own `items()`.

**The Missinka record (#477).** `AQQGPKSX` holds one PDF, `9U26CVS5`, 42 pages, whose title page reads "Reconnaissance
Lake Inventory of unnamed lake, WSC: 236-614900, Waterbody Identifier: 00549PARS", Kristine Mason, Triton Environmental
Consultants Ltd., July 1999. The personal library's two copies of the river report are one file (md5 `16191b10...`, 70
pages, August 1999). `AQQGPKSX` sits in `Fisheries/peace`, `parsnip` and `parsnip arm - PARA`.

**The fish passage items (#483).** Two central copies sit outside `Fisheries/Fish Passage`: `9X2YUIGR` (no collection)
and `UVBBU9X7` (`methods/restoration_monitoring`). `9X2YUIGR` is also in a duplicate group with `XEN469RH` (the same
bytes, already in `Fish Passage/methods`) and `62KS7YAA` (no file). `RNTR3EHK` is in `Fisheries` alone.

**The profile lookup (#484).** The machine this was read on has one Zotero profile, marked `Default=1`, so the fault
does not show there and needs fixtures.

**The Hooft title (#495).** The title page reads "Prince George Forest District: Willow, Tabor and Bowron Watersheds –
787 locations".

**The duplicates (#482).** 2,584 live central records, the 310 standalone attachments left out. 22 DOIs, 86 title-and-year pairs and 44 PDFs sit on more than one
record; joined, 106 groups of 225 records.

| what meets the group | groups |
|---|---|
| a store's build collections hold a copy | 39 |
| a local checkout's `.Rmd` or `.qmd` cites a copy | 50 |
| a triage row names a copy | 43 |
| an evidence row cites a copy | 5 |
| any of these | 85 |
| two or more copies cited | 15 |
| two or more copies in stores | 12 |

| files in the group | groups |
|---|---|
| every PDF the same bytes | 41 |
| one copy holds a PDF | 24 |
| no copy holds a PDF | 24 |
| PDFs with different bytes | 17 |

The citation counts come from local checkouts as they stood, so they are a floor; Phase 2 searches the whole
organisation. Groups by store: `habitat_modelling` 23, `fraser` 11, `bull_trout_grayling` 8, `peace` 5, `bull_trout` 5,
`coho` 4, `temperature` 3, `flow` 2, and one each in `fish_passage`, `sturgeon` and `sockeye_kokanee`.

Of the 39 groups a store reads, 9 hold two copies with a PDF in the same store, 8 have two or more copies cited, 7 hold
PDFs with different bytes, 10 mix records with and without an EcoCat report id, and 4 carry different ids. Five of their
records hold a child note.

Some groups are different works that share a file or a title: the Nechako and the Naver and Hixon floodplain maps, and
the volumes of one commission evidence.

**The stores.** The local copies of `peace`, `habitat_modelling`, `fraser` and `pine` in the main checkout differ from
the bucket's manifest, so an update starts from a fresh pull.

## For the build, not in a phase

- Groups that look like different works and need reading first (#482): `3H7AW369`/`5F63ZQUX` and
  `7W87XRIH`/`9GHT7ZEA`/`RU5B223S`, whose EcoCat report ids differ; `CK58G2CK`/`U37J8U34`; and
  `5MDDIF4S`/`KVBB5YHK`/`WIM9WILI`.
- A citation key can name a client project. Where the public sweep objects to one, leave `citation_key` blank in the
  tracked row; the item key is enough.
- `TEEK5HKA` is in the `fraser` store, so after its title patch `0150 ACTION=check STORE=fraser` reads that document
  `changed` until a rebuild. That alone calls for no `fraser` update (#495).
- `data-raw/zotero_upload_check.py` runs in no workflow, so the profile cases added there (#484) are run by hand.

## The 39 groups, as read (2026-12-24, #482)

- The verdicts and their reasons are `data/zotero_duplicate_groups.csv`. A citation counts where a document, or this
  repository's evidence and research, uses the key; a whole-library export of the bibliography does not.
- `IXYZ76XT`'s address serves the same 79-page Fish-stream Identification Guidebook (second edition, version 2.1, August
  1998) as `Z8QAMA2U`'s file. Its own fields (Land management handbook 45, 57 pages) did not describe that file.
- `5F63ZQUX` (EcoCat report 51903) is titled as the Whittier Creek inventory, but its PDF is an unnamed lake's, and
  `3H7AW369` (52094) holds the same lake PDF beside the Whittier report. Not a merge; carried to #521.
- `25MBK2XE;Z6PQNRMJ`: the record with the EcoCat id had a citation key holding `;`, which pandoc cannot cite, so
  `Z6PQNRMJ` was kept and given the id.
- `data/zotero_attachment_verdicts.csv` does not round-trip through Python's csv writer (one row carries redundant
  quotes), so rows are appended as text. The merges and triage tables do round-trip.
- The lake inventory's file keeps the name `PARA__154.pdf`, the Missinka report's EcoCat id, on its new record `J3VG32IZ`.
- After the merges: 2,563 live records, 83 groups; none of the 225 records' citation keys changed.

## Errors Encountered

| Error | Resolution |
|-------|------------|
