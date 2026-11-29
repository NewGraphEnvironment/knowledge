# What the dormant Zotero group libraries held, and where it went

**Verified:** 2026-11-29 · **Issues:** #13 (the triage), #251 (the merges and the retirement, carried by #273, backlog
move 21), #295 (the personal library's triage, split off), #14 (store identity, which waits on one library) ·
**Produced by:** `data-raw/zotero_library_triage.py` on the local `zotero.sqlite` (read through `0270`'s guarded copy),
writing `data/zotero_library_triage.csv`; `scripts/0276-zotero-libraries-merge.py` from
`data/zotero_library_merges.csv`; `scripts/0275-zotero-attachments-tidy.py` for three file replacements and one record

## The answer

Every one of the 168 live items in the five satellite group libraries is now held by the central `NewGraphEnvironment`
library (group 4733734) with every file worth keeping, or was let go: 164 `present`, 4 `discard`. 51 were copied in by
`0276` on 2026-11-29, each with its files and a note naming the group and item it came from; 12 central copies that
held no file took the satellite's; 3 took a better copy of their file; and 15 rows record that a satellite file need
not be kept, being the same document as one the central library holds. Four of the five groups are retired; the fifth, shared with us by a collaborator who
owns it, is kept. The personal library is a separate triage (#295), so until it lands the personal library still
answers for some of the group's keys.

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
