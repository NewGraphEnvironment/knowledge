# What the dormant Zotero group libraries and the personal library held, and where it went

**Verified:** 2026-11-29 (the groups), 2026-12-21 (the personal library) · **Issues:** #13 (the triage), #251 (the
merges and the retirement, carried by #273, backlog move 21), #295 (the personal library's triage, carried by #313,
backlog move 28), #477, #483, #484, #495 and #482 (one wrong document, two items to file, the linked-file folder, a
title and the central library's duplicates, carried by #511, backlog move 67, 2026-12-24), #521 (the rest of the
duplicates, carried by #529, backlog move 73, 2026-12-26), #14 (store identity, which
waits on one library) ·
**Produced by:** `data-raw/zotero_library_triage.py` on the local `zotero.sqlite` (read through `0270`'s guarded copy),
writing `data/zotero_library_triage.csv`; `scripts/0276-zotero-libraries-merge.py` from
`data/zotero_library_merges.csv`; `scripts/0275-zotero-attachments-tidy.py` for three file replacements, one record and
the duplicates; `data-raw/zotero_duplicate_groups.py` and `data/zotero_duplicate_groups.csv` for the duplicates

## The answer

Every one of the 168 live items in the five satellite group libraries is now held by the central `NewGraphEnvironment`
library (group 4733734) with every file worth keeping, or was let go: 164 `present`, 4 `discard`. 51 were copied in by
`0276` on 2026-11-29, each with its files and a note naming the group and item it came from; 12 central copies that
held no file took the satellite's; 3 took a better copy of their file; and 16 rows record that a satellite file need
not be kept, being the same document as one the central library holds. Four of the five groups are retired; the fifth, shared with us by a collaborator who
owns it, is kept. The personal library's 868 items are triaged too (below): 597 are held by the central
library, 16 of them copied in, and 271 stay where they are.

| group | items | present (already held) | merged | discard | now |
|---|---|---|---|---|---|
| 2517476 | 46 | 14 | 29 | 3 | kept (another account owns it) |
| 2769586 | 20 | 19 | 0 | 1 | retired |
| 2796581 | 24 | 23 | 1 | 0 | retired (deleted) |
| 2796596 | 59 | 43 | 16 | 0 | retired |
| 4573988 | 19 | 14 | 5 | 0 | retired |
| total | 168 | 113 | 51 | 4 | |

The groups are named here by id only: one's name is a client project, and the items' titles can carry client and
project names, which nothing tracked in this repository may (`CLAUDE.md`, "One discipline").

## How an item counts as held

The script takes the strongest evidence first, and a match on it settles the item: a live PDF with the same bytes
(`storageHash`) as a central PDF, then the same DOI, the same title (letters and digits only), and the same title before
its first colon or its first 60 characters (at least 20). On 2026-11-21, before the merges, 43 matched by bytes, 27 by
DOI, 40 by title, none by prefix and 58 not at all; #13's first count, by title alone, had 65. Three of the 58 were
recorded `present` by hand under a corrected or extended central title. A row the script matched and no longer does
comes back undecided, so a matched verdict never outlives its evidence; a row marked `hand` (`decided_by`) is kept on a
re-run. The 40 title matches were not each read, so a title shared by two works could hide one.

## Whether the central library holds the file, not only the work

`present` says the central library has a record of the work; `central_file` says whether it holds the satellite's file
bytes (`same`, `part`, `other`, `none`, or blank for no file). On 2026-11-21 27 `present` items held a file the central
library lacked. Each was read against its central copy's file (text, pages, words, and the share of 5-word runs in
common):

- **The same document (12, and 3 carried in part):** identical text, or the central copy's file holds all of the
  satellite's and more (a cover page, appendices), or a scan with no text whose OCR matches the central copy's text.
  The row is a hand `present` whose reason starts `same document:`, which the script counts as held while the central copy holds a file. The verdict covers the files the item held
when it was judged, so a file added later to an item of the kept group is not seen: re-judge that group's rows
before it is ever retired. Three more rows
  carry that reason because only one of an item's files was carried: two items held one PDF twice (the same bytes), and one merged
  paper held its accepted manuscript and a submitted version.
- **A better copy (3):** the typeset paper over an accepted manuscript, a third edition onto a record dated for it that
  held an earlier printing, and a later revision of a Word file. `0275` replaced the central file
  (`data/zotero_attachment_verdicts.csv`).
- **No central file (12):** `0276` uploaded the satellite's.

## What was decided for the 55 with no match

- **merge (51):** eDNA, occupancy and detection-error methods (26, into `statistics/detection`, #216, their keys
  appended to `data/detection_members.csv`); fish passage and connectivity (16, into `Fisheries/Fish
  Passage/references`); a salmon thermal-tolerance review (`Fisheries/temperature`, its key appended to
  `data/temperature_members.csv`); two evidence and decision-making papers (`statistics`); a sockeye and a chinook paper
  (their species collections); three Columbia basin reports (`regions/kootenays`); and a provincial water-quality
  report (`Fisheries`). Two had no PDF, so the copy carries the record. One was filed as a book titled with its title's
  last words; its record was set from its PDF.
- **discard (4, approved by Al 2026-11-28):** a standalone image file that is not a work, two papers outside BC
  freshwater fisheries, and a PDF-less duplicate of a work merged from another satellite library.

Copies carry no tags or relations (the satellite tags were a topic tag the collections already say and a dozen subject
tags; the relations all pointed to a group outside our Zotero) and no linked URLs; no satellite item had a child note
or an annotation. Placement, the counts and every check are in the #273 archive.

## The retirement

On 2026-11-29 Al deleted 2796581, which Al's account owned. Al's account was already out of 2769586, 2796596 and
4573988 (absent from the web library; the API key read 404 for each), so retiring them was removing the copies one
Mac's Zotero still held. 2517476 belongs to a collaborator who shares it with us: it is kept, since everything in it
worth keeping is in the central library and keeping it costs nothing. The triage script lists the four retired groups
in `RETIRED` and carries their rows; it refuses a listed group the database still holds or one whose carried rows,
as last read, were not all ready, warns when the central copy a carried row names later goes, or, for a
same-document row, loses its stored file, and refuses any other group missing from the database. 2517476 stays live
in the triage, so an item its owner adds later that the central library does not hold comes back undecided.

## The personal library

The personal library is read as one more library, `user` in `group_id`, with the same matching, and is never retired:
an item it keeps stays where it is, with its notes and highlights. The script refuses a personal library holding fewer
than half the item keys it records, since item keys are random and another account's library shares none. Of its 868
live items on 2026-12-21, 595 were `present` and 273 `keep` (597 and 271 since #477); none is left to merge or undecided, and
the central library holds every file of every `present` row that is worth keeping.

Most of its PDFs are linked files, recorded as paths on an old Windows machine. `0270`'s `attachment_file()` rebases
them onto Zotero's base attachment folder, where 176 of the 177 are on disk (the last is on no disk checked, and the
script stops on any other it cannot find); Windows drops a trailing dot from a
folder name ("Ltd." is "Ltd" there), which hid six until the rule read it. Hashing them moved 93 items from a DOI or
title match, or none, to a byte match. The matches, before the copies: 386 by bytes, 18 by DOI, 171 by title, 2 by
title prefix and 291 none; a second pass found four more by hand (a central title found in the item's own file text, or a
misspelt central title), and two leads that read as matches were not (another volume of a guide; another document of
the same project, below).

- **What was carried (#313's decisions 2 and 4).** Every item a committed document of ours cites, every item in the
  personal fish passage collection, and reports on BC freshwater fish and their habitat. 16 were copied in by `0276`,
  each with its file and a note naming the personal library and item key: 7 cited, 3 fish passage and 6 BC reports.
  Three were standalone files, so each got a record read from its title page. 35 central copies that held no file (34)
  or only a web snapshot (1) took the personal one. Two items carried their main report only, one copied and one
  uploaded (one PDF per item, as #126 settled; an appendix table and a map sheet stay). Five central copies of
  personal fish passage items joined `Fisheries/Fish Passage/references` beside where they sat. No store reads a
  collection that changed.
- **What was the same document (34).** Read file against file, as the groups' were: identical text in other bytes, the
  central file holding all of this one's text and more, the same typeset paper, a scan with no text whose OCR of a page
  matches the central text on that page, another snapshot of one web page, an earlier revision or another version, or
  the merged PDF #126 made from the several files the item still holds. No personal file was a better copy than the central one.
  Four more rows read so since 2026-12-26: the central copy that held their bytes was merged into another (#521).
- **What stays (271).** 123 are R packages' citations, which a document cites from the package's own `citation()`
  through knitr's `packages.bib`, never from Zotero (most were imported twice: the 50 duplicate key pairs). 146 are
  reading: not cited, not fish passage and not a BC fish report, which covers personal and project working files too.
  Two more stayed for a reason of their own. Two others stayed until 2026-12-24 (#477): they held the Missinka River
  inventory, whose central record held a lake inventory of the same project instead. That record now holds the report, the
  lake inventory has a record of its own, and both items read `present`.
- **Who cites what.** A key is cited where a repository's `.bib` (other than knitr's `packages.bib`) holds it and its
  documents cite it: every organisation repository was searched, the 39 with no local checkout through shallow clones.
  14 personal keys the central library lacked were cited. The 7 carried came out with the same key; the other 7 name
  works the central library already held under another key, so the reports citing them change those keys at their
  next bibliography rebuild (#313's decision 3). Each report and its keys are listed for that rebuild outside this
  repository.

Not carried: child notes, highlights, tags and relations; `0276` copies fields, creators and files. The 11 items with
several PDFs that #126 left to this triage are each settled against the central record, in #295's body.

## Duplicates inside the central library

**Read:** 2026-12-24 (39 groups; #482, #511) and 2026-12-26 (the other 67; #521, #529). Two records of one work let a
citation key name the copy without the PDF, and a store hold one report twice. `data-raw/zotero_duplicate_groups.py` lists
the records that share a DOI, a title and year, or a stored PDF's bytes: 106 groups of 225 records among 2,586 at the first
count. A search store read a copy in 39 of them. All 106 are read, file against file, and settled: 93 records went into 88
kept, and 2,494 live records remain.

| outcome | groups | what it means |
|---|---|---|
| one record | 84 | one work: the other copies went into the kept record, with their collections, and the file, note or saved page only they held; another copy of a document the kept record holds stayed on the record that went |
| still double | 15 | in 13 our reports or this repository cite two keys or more, and in 2 the copies carry different EcoCat report ids; in 3 of the 13 a copy no document cites was merged |
| different works | 7 | two reports that shared one file, a report and its site data, two rivers' floodplain maps, three volumes under one DOI, three dated editions of one project description, one firm's inventories of two working units (one held twice, now once), and two papers of one author holding one PDF |

- **A shared DOI, title or file is a lead, not a verdict.** Seven of the 106 groups were different works, and a merge on the
  match alone would have lost one of each.
- **Where a report cites one copy, that copy is kept**, found by searching the organisation's repositories and local checkouts
  for each key. No key changed: every record's key read the same before and after its merge.
- **A kept record can be the poorer one.** Five of the kept records took authors, a DOI, pages or a book's details that their
  copy held or their PDF's first page prints: two named one author where the page names three, one of them a book chapter
  filed as a journal article, and the inventory standard's named a committee as its author. A report citing one of
  them prints it so at its next bibliography rebuild. Other fields that differed, an abstract or a publisher, stayed on the copy that went.
- **The EcoCat report id moves with the record.** Where only the copy that went carried it, the kept record was given it,
  because `0153` finds a filed report by that id and would file the report again without it.
- **One record holds another paper's file.** `BD8JM2JR` (DOI 10.1139/cjfas-2013-0646) holds the PDF of `GW7NM72E`, another
  2014 paper by the same first author. An open copy of its own paper was looked for on 2026-12-26 and not found; two
  repositories and ResearchGate refuse scripts and were not searched, so a browser may still find one.
- **One record had another report's title.** `5F63ZQUX` (EcoCat 51903) is an unnamed lake's inventory and was titled as the
  Whittier Creek inventory. Its title is now the one its title page prints, and `3H7AW369` (52094), the Whittier Creek report, no longer
  holds a copy of the lake's.
- **What stays double is recorded.** `data/zotero_duplicate_groups.csv` holds every verdict and its reason, by Zotero key, and
  the script exits 1 on a new group that has no verdict. A group left because two keys are cited can be merged once the reports
  citing one of them are rebuilt with the other; nothing tracks that as open work (decided 2026-12-26).
