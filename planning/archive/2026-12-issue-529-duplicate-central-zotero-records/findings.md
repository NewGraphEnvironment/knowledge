# Findings — Backlog move 73: Duplicate central Zotero records, the groups no search store reads (#529)

## Issue context

**If we do it:** every group of central Zotero records that look like one work has been read and settled, so a citation
key names one record wherever our own documents allow it. **If we never do:** those keys go on naming whichever copy a
report happened to cite, some of them the copy without the file; no search store is affected.

Move 73 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request. It
waits on no move. When the plan finds that a batch, or one of its members, is more than one pull request's work, it
carries the first piece and files each other piece as its own issue naming move 73, and places it nowhere in the backlog
file.

## Batch 92: Duplicate central Zotero records no search store reads

**Why here:** one search of our repositories for the citation keys, one read of the groups and one triage rerun serve
both issues. #521 holds the work: 67 groups of 141 records with no verdict (counted 2026-12-25). #482 is what is left of
the 39 groups move 67 read: 13 still hold more than one record. #521
merges `GGQI5PI7` and `JQ79N33U`, and `TV74532E`, whose group holds no stored PDF, by `patch` rows.
Four of the 13 can be settled here, the plan deciding which copy stays: the groups of `PJKEP8P6`, `DSV49VIG` and
`87KUWYF3`, whose keys only this repository cites (code search of 2026-12-25, default branches only), and
`8YL29334;ZBQX4NDZ`, held only by its note. The other nine stay for the reasons in `data/zotero_duplicate_groups.csv`.

The 67 touch no search store, and the rest of this work can. The plan names the stores it updates and pushes.

18 of the 67 groups hold no PDF on any record. The `merge-items` action of `scripts/0275-zotero-attachments-tidy.py` refuses
those, and its `patch` rows merge them (`scripts/README.md`), as move 67 did for three groups; `patch` rows check nothing, so
read first what only the copy to go holds, a saved web page or a note. 11 of the 67 hold a record with a note, which
`merge-items` leaves behind unless the row names it (read in the script, so dry-run it first).

**Touches:** `data/zotero_duplicate_groups.csv`, `data-raw/zotero_duplicate_groups.py`,
`data/zotero_attachment_verdicts.csv`, `data/zotero_library_triage.csv`, `data/zotero_library_merges.csv`,
`data/zotero_key_map.csv`, `data/corpus_tags.csv`,
`research/zotero_libraries.md`, `research/README.md`, `scripts/README.md`, `CLAUDE.md`, and, where a cited
key changes or a listed copy goes, `data/literature_evidence.csv`, `data/habitat_modelling_members.csv`, `data/coho_members.csv`, `data/bull_trout_members.csv`,
`data/temperature_members.csv`, `research/kokanee_sockeye.md`, `research/coho_rearing.md`, `research/coho_smolts.md`,
`research/coho_overwintering.md`, `vignettes/planning-method.Rmd`, `vignettes/planning-method.bib`

**To decide at the plan gate:** whether #482 closes once those four are settled, the other nine left recorded in the verdict
table (recommended), or stays open for them, when the plan writes what it waits on; and whether the live library writes and
any store push run unattended, as batch 86's did by the owner's answer (decision 3 of #511).

| issue | title |
|---|---|
| #521 | Settle the duplicate central Zotero records no search store reads (backlog move 67) |
| #482 | Merge duplicate central Zotero records of one work |

## Measured while planning, 2026-12-25

Read from a guarded copy of the local Zotero database, through `data-raw/zotero_duplicate_groups.py --detail`.

- 2,563 live records, 83 groups of 178 records. 16 groups have a copy a store reads, all settled; the other 67, of 141
  records, have no verdict. Of the 67, 61 are pairs, 5 are threes and one is a four.
- 18 of the 67 hold no PDF on any record; 11 hold a record with a note; none holds a highlight, and none carries two EcoCat ids.
- Copies cited, by the documents, tables and notes of the local checkouts (a floor): 32 groups none, 29 one, 6 two or more.
- The notes are short: an access date, a publisher, a library's name, or `0276`'s line saying where a copy came from.
- The triage reads current (`--check`), 0 undecided.

**The four groups of #482.**

| group | cited in our reports | cited here | PDF |
|---|---|---|---|
| `4ICU2XDB;87KUWYF3` | neither | `87KUWYF3`: 77 evidence rows, two members lists; `4ICU2XDB`: one members row | 27 pages, 352 words; 28 pages, 14,412 words |
| `9CKC9KTU;GGQI5PI7;PJKEP8P6` | `9CKC9KTU` | `PJKEP8P6`: one research file, one article | one file, three times |
| `DSV49VIG;JQ79N33U;YYK6JRBL` | `YYK6JRBL` | `DSV49VIG`: three research files, two members lists | on `DSV49VIG` only |
| `8YL29334;ZBQX4NDZ` | neither (both stand in one table's backup) | `8YL29334`: one members row | one file, twice |

**Groups that are not one work.** `2RTLND8G;3A5VXPLL;9JVGFBKQ` are volumes 2, 3 and 1. `AER4JWWP;MZV4TX6M;ZB8AQFH5` are one
description dated February, August and April 2022 (107, 101 and 109 pages). `BD8JM2JR` and `GW7NM72E` are two papers with
different DOIs holding one PDF, which is `GW7NM72E`'s. `5MDDIF4S` (36 pages) is not the file `KVBB5YHK` and `WIM9WILI`
share (34 pages).

**The Whittier Creek pair.** `EDINI3TJ` on `5F63ZQUX` and `VWNBGD34` on `3H7AW369` are the same 58 pages, whose title page
prints "Reconnaissance Lake Inventory of Unnamed Lake (Whittier Cr.)", July 1999 (an image, which the text layer lacks). `3XTQH26K` on `3H7AW369` is the Whittier Creek report, 49 pages.

**One paper, two downloads.** The seven eDNA, limnology, carbon and restoration papers whose PDFs differ in bytes share a DOI or a
title page; `H36VCWPX` holds the accepted manuscript (37 pages) and `QVZF8SRL` the published paper (9 pages).

## For the build, not in a phase

- Tokenise files and look the keys up: one regular expression per key per file ran past two minutes, where `git grep -wF -f`
  over every checkout, six at a time, took 17 seconds.
- `data/zotero_attachment_verdicts.csv` does not round-trip through a csv writer, so rows are appended as text.
- A citation key can name a client project: where the public sweep objects, leave `citation_key` blank in the row.
- After the Swales and Levings PDF moves, the stores name the document by the same path, so only its recorded item changes.

## Learned while building, 2026-12-26

- **Searching every repository for 356 keys.** `git grep -wF -f <keys>` took 13 s on one report repository and ran out of
  time over all of them, against the 17 s measured while planning. Reading each text blob once (`git cat-file --batch`),
  splitting it into tokens and looking them up in a set searched 228 repositories in a few minutes on 8 processes.
- **`0275` in parts.** Each API call takes a second or two, so the 340-row dry run takes about 100 s in six parts at once. A part
  must hold whole merge groups (items joined through `attachments` and `dc:replaces`), since a group's rows run in order.
- **A `patch` can change an item's type.** Zotero took `itemType` with the new type's fields, for document to report and
  journalArticle to bookSection, and the citation key held.
- **The local database moves only while Zotero is open.** It was closed at the first check after the writes; once opened it
  had synced within seconds.
- **A title page can be an image on a page that has text**, so `pdftotext` shows the running header as if it were the title.
- **Which triage rows lose their bytes** is found by the rerun, not by reading: a title match whose file equals a saved page
  that went is not named for that record.

## Errors Encountered

| Error | Resolution |
|-------|------------|
