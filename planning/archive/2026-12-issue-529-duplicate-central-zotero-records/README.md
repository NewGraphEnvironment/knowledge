## Outcome

Backlog move 73 (#529, with #521 and #482): the 67 groups of look-alike records in the central Zotero library that no search
store reads, and the 13 groups an earlier move left. Every one is read and has a verdict in
`data/zotero_duplicate_groups.csv`; 69 duplicate records were merged into 65 kept ones through
`scripts/0275-zotero-attachments-tidy.py`, and no citation key changed. The groups our documents cite under two keys stay
double, as decided at the gate. `data-raw/zotero_duplicate_groups.py` now covers every group, so a new look-alike with no
verdict fails it. The method and the counts are in `research/zotero_libraries.md`.

What was learned: choosing the kept record by its citations keeps the key our reports use and not always the better
fields. Ten kept records had a wrong or missing author, kind, DOI, page range, title, place or address that their copy or
their own file had right. The first pass set five of them, two only in part, and the review found the rest a record
at a time until a round compared every field of every kept record with its copies. That comparison belongs before the live run.

## Measurement

- Of 106 groups (225 records), 84 are one record now, 15 stay double and 7 were different works; 67 had no verdict before.
- 178 of 178 citation keys read the same on the server before and after the merges.
- Six stores were updated: `habitat_modelling` 521 to 520 documents, `fraser` 320 to 319, the other four unchanged in number.
- The evidence gate still verified every quote: 1,310 evidence rows, 117 registry and 703 research quotes.
- The wrong turns are in the review files: a title taken from a running header because the title page was an image, and one
  sentence about what a merge carries that was found wrong in rounds 3 and 4 and then cut.

## Evidence

`scripts/logs/zotero/20261226_*`, `scripts/logs/rag/20261226_*_529.log`, `scripts/logs/habitat/20261226_*`

Closed by: the pull request for branch 529-backlog-move-73-duplicate-central-zotero
