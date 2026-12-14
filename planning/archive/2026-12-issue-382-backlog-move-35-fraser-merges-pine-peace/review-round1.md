# Code check, round 1 (#382)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, table rows and evidence blocks skipped; no
  other section (the remaining standalone, Security and Spreadsheets/PDFs headings name no tool or shape this diff
  uses; 30 not read).
- `code-check-r.md`: "Read-back shape must match write-back shape", "CSV whitespace: `trim_ws` and `strip.white` do
  not do what the name suggests", "`on.exit()` at a script's top level never fires", "`paste()` with a zero-length
  argument returns length ONE, not zero", "`read.delim()` quotes by default, so a `"` in a field silently swallows
  rows"; 131 not read.
- `code-check-shell.md`: none read in full (the diff's shell content is logs only); 77 not read.
- `code-check-spatial.md`: none read (nothing spatial in the diff); 101 not read.

What was checked beyond reading: `scripts/0275-zotero-attachments-tidy.py`'s new `do_merge_items()` traced through
the first run, a crash after the move and before the trash, a rerun, and the dry run's `pending` set; every
`#372` `merge-items` row's dropped copy compared, attachment by attachment, with its kept item's live attachments in
a read-only copy of `zotero.sqlite` (every trashed copy's PDF is either on the kept item by md5, moved onto it, or one
of the two pairs the verdicts call the same text; nothing unique went to the trash); the verdicts file and both new
members files parsed; the counts in NEWS, CLAUDE.md, the verdict `why` cells' md5s and the members `source` cells
checked against the logs, the key map, `corpus_tags.csv` and the Zotero copy; added lines grepped for home paths,
hosts and private names.

## Findings

- **[severity: fragile]** `data/zotero_attachment_verdicts.csv`:103-104 (the `F5WWNW8K` and `AJTTPI8P`
  `merge-items` rows) — the `why` cell is unquoted and holds a comma ("…is the same EcoCat report, filed with another
  of its documents…"), so each row parses as 8 fields against the header's 7. `readr::read_csv()` reports two parsing
  problems ("7 columns / 8 columns") and keeps only the text before the comma; Python's `csv.DictReader` (what 0275
  uses) truncates `why` at the comma and files the rest under the key `None`. 0275 never reads `why`, so the live run
  was not affected, but the file is the record ("The verdicts are the record") and every reader of it now gets half of
  these two decisions, and any reader that holds the file to its column count refuses it. Quote the two cells, as the
  other rows with commas are quoted.
  - **Rule:** code-check.md "A shared working tree, and what generators leave in it"

- **[severity: fragile]** `CLAUDE.md`:44-45 (diff lines; the sentence ending the "names each document by its
  attachment's path" paragraph) and `scripts/README.md` (the new `0150 ACTION=build STORE=peace` line's note) — both
  say `peace` holds New Graph's five Peace and Parsnip reports "with each report repository's published PDF" / "with
  their published PDFs". `planning/active/findings.md` ("Phases 3 and 4") records that the 2020 Parsnip report
  publishes HTML only and that its item's own 139-page PDF was kept, and NEWS says "the four whose repositories
  publish a PDF". The "each" / "their" is false for one of the five, in the file every session loads.
  - **Rule:** none

- **[severity: security]** `planning/active/progress.md`:15 and :28 — the phase headings carry a machine label
  (kind: host name) in a public repository's committed planning file. The machine is not the subject of a measurement
  there, so the label serves no reader; no archive in `planning/archive/` uses the form. Drop it from both headings.
  - **Rule:** none

No defect found in `do_merge_items()`: the re-parent runs before the trash, the PDF check counts the row's own moved
PDFs and is repeated after the move, a rerun after a crash between move and trash finds the moved attachments on the
kept item and finishes the trash, and the dry run's `pending` set is read only in dry runs. `store_key_map.R` with
`LISTED <- character()` and `stores <- "fraser"` runs its paths cleanly (an empty lookup returns `NA`, the unused
check gets `NULL`).

index, diff and changed files read from file
