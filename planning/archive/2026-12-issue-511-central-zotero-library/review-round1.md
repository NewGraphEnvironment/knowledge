## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose, without table rows, of all 14 headings under Mechanisms, and 8 others: "Documentation Staleness"; "A preview flag is only safe if it previews"; "Percent-encode a URL at construction, not at consumption"; "A link to a repo-hosted artifact must be *tracked*, not merely present"; "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers"; "An assertion that matches an interpolated value cannot see the claim around it" (first 3,500 characters); "Secrets in Committed Files"; "Test the cold/create path of idempotent code, not just the warm no-op". 17 headings not read.
- `code-check-r.md`: 2 read, "Copy a live SQLite database with its `-wal`" and "`dbConnect(SQLite(), path)` CREATES the file, so a read has a write side effect". 136 headings not read.
- `code-check-shell.md`: 2 read, "Paths" and "A list read page by page repeats an item when the list grows between pages". 75 headings not read.
- `code-check-spatial.md`: 0 read, no heading matches the diff. 103 headings not read.

index, diff and changed files read from file

## Guard tokens against what the guarded code reads

| guard | token is computed from | what it does not cover | wrong answer? |
|---|---|---|---|
| `0275` "done", per row | the row's own end state (a live child of `item` with the file's name) | a later row that moves that child to another record | yes, finding 1 |
| `zotero_duplicate_groups.py`, group settled | the pairs of item keys the verdict rows hold | whether a `merge` row was carried out | yes, finding 3 |
| `zotero_duplicate_groups.py`, merge carried out | the number of the row's keys still live | which key is live, `kept` or another | yes, finding 4 |
| `zotero_duplicate_groups.py`, verdict rows | item keys and verdict | the files, citations and notes the verdict was read from; the table is a record of a reading | none measured |
| `zotero_duplicate_groups.py`, scope | the `0150 ACTION=build` lines of `scripts/README.md` | a build line in another form; none exists today (14 stores read) | no |
| triage `same document:` rows | the central copy is live and holds a stored file | whether its bytes are still the judged ones; documented | no |

## Findings

- **[severity: bug]** data/zotero_attachment_verdicts.csv:184 — the new row at line 223 (#482) moved attachment 5S9NHZV2, the OCRed file row 184 had uploaded to 3UNU9UVQ, onto GQU3NN9Y and trashed 3UNU9UVQ, so row 184's end state no longer holds. A full `0275 --dry-run` now ends "244 rows; 2 not done; 2 failed". One of the two was a 502 from the server that read done on a re-run; the other is this row, `3UNU9UVQ replace FAILED: ... is not here to upload`, which failed again on a re-run (exit 1). So every full run fails where the ignored OCR file is absent. Where the file is present, the code path (`do_replace()`, read and not run) finds no live child of that name on 3UNU9UVQ and uploads the file again, to the trashed record. It also makes the row's own reason false ("where the file is gone leave it absent: the row then reads done"). The logged re-run did not show it because it took only the new rows. A fix is to have row 184 name the record that now holds the file, GQU3NN9Y, if `0275` then reads it done; I did not test that.
  - **Rule:** code-check.md "Written data outlives the fix"
- **[severity: bug]** data/zotero_duplicate_groups.csv:25 — the reason for `CK58G2CK;U37J8U34` says "no five-word run of their text is shared". That is false. On the two stored PDFs (WZ6FI5QB, 121 pages, and 6KXSZJ6H, 413 pages), plain `pdftotext` text shares 75 distinct five-token runs in lower case with punctuation dropped, 8 of them all words, and 15 when split on white space with case kept, 4 of them all words ("beaver dam to the west", "large beaver pond to the"). The verdict `different` still looks right: 75 runs is under 0.4 % of either document's. Only the stated evidence is wrong; either give the measured overlap or drop the clause.
  - **Rule:** none
- **[severity: fragile]** data-raw/zotero_duplicate_groups.py:160-171 — the docstring (lines 23-25) says a group is settled only when "no `merge` row holds more than one live record", but `left` and the exit status ignore `todo`. In a copy of the table with `8YL29334;ZBQX4NDZ` (both live) turned into a `merge` row, the script printed "merge not run", then "16 of 16 groups in scope settled; 1 merges not yet carried out", and exited 0. A merge decided and never run therefore passes a check of the exit status, and the printed count contradicts the definition.
  - **Rule:** code-check.md "A guard that fails toward pass"
- **[severity: fragile]** data-raw/zotero_duplicate_groups.py:163 — a merge counts as carried out when at most one of the row's keys is live, whichever it is. In a copy of the table where `kept` for `3FBEEBF7;NCS2F8F8` names 3FBEEBF7, the trashed record, the script reported "0 merges not yet carried out" and exited 0. A merge run the wrong way round, or a kept record trashed later, is therefore not reported. No row is in that state today.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: fragile]** research/zotero_libraries.md:20-21 — "The answer" still says 595 of the personal library's items are held by the central library and "273 stay where they are". Line 96, changed by this branch, and `research/README.md` say 597 and 271 since #477, which is what `zotero_library_triage.py --check` counts now. The sentence carries the date 2026-12-21, so this is minor, but the summary is the part most readers take the number from.
  - **Rule:** code-check.md "Documentation Staleness"

## What was checked and held

- `zotero_duplicate_groups.py` (exit 0, 16 of 16 in scope settled), `zotero_upload_check.py` (57 of 57) and `zotero_library_triage.py --check` (0 undecided) pass.
- Against a database backup of 2026-12-19, before the merges: the 39 verdict rows are the 39 groups then in scope; the 24 records gone are the 24 named; no citation key changed; no collection or EcoCat id was lost.
- Verdict reasons: every "byte for byte" claim holds by md5; the page counts read (146 and 141, 121 and 413, 71, 79, 21) hold; C2QDHEWH's PDF holds every five-word run of the other's. Which outside reports cite a key was not checked, since that list is kept outside the repo.
- The trashed keys remain in no members list and no evidence row.
- Private text: `public_sweep.py` in tree mode reported no hits, and reading the diff for client and project identifiers, hosts, home paths, ports, logins, credential paths and private links found none. Its other modes were not run.
- Not reviewed: the commits that landed during the review (store pushes, key map, corpus tags, the quote-check logs).
