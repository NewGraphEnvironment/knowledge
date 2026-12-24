## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose, without table rows, of all 14 headings under Mechanisms, and 5 others: "Documentation Staleness"; "A preview flag is only safe if it previews"; "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it"; "Test the cold/create path of idempotent code, not just the warm no-op"; "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers". 20 headings not read.
- `code-check-r.md`: 2 read, "Copy a live SQLite database with its `-wal`" and "`dbConnect(SQLite(), path)` CREATES the file, so a read has a write side effect". 136 headings not read.
- `code-check-shell.md`: 2 read, "Paths" and "A list read page by page repeats an item when the list grows between pages". 75 headings not read.
- `code-check-spatial.md`: 0 read, no heading matches the diff. 103 headings not read.

index, diff and changed files read from file

The bulk rows of the diff (key map, corpus tags, quote-check logs) were compared by script, not read line by line.

## Guard tokens against what the guarded code reads

| guard | token is computed from | what it does not cover | wrong answer? |
|---|---|---|---|
| `zotero_duplicate_groups.py`, group settled | the pairs of item keys the verdict rows hold | files, citations and notes changed since the reading; the table is a record of a reading | none today: each reason that could be checked here still holds |
| `zotero_duplicate_groups.py`, merge carried out (changed by round 1) | the row's live keys, which must be exactly `kept` | whether files, collections, `dc:replaces` or the EcoCat id moved | none today: checked record by record; `0275`'s own done test reads collections, `dc:replaces` and moves |
| `zotero_duplicate_groups.py`, scope | the `0150 ACTION=build` lines of `scripts/README.md` | a build line in another form | no; 14 stores read, none missed |
| `0275` `replace` done (changed by round 1) | nothing of the replacement's name live on the record, the original trashed, the record trashed | whether the replacement is on the record it was merged into | none today: 5S9NHZV2 is live on GQU3NN9Y, and that record's `merge-items` row checks it |
| triage `same document:` rows | the central copy is live and holds a stored file | whether its bytes are still the judged ones; documented | no |
| `0270` `base_attachment_path()` | `Default=1` in a `[Profile*]` section of `profiles.ini` | a default named only in an `[Install…]` section | no; the local file has one profile and no such section |

## Findings

- **[severity: fragile]** data/zotero_attachment_verdicts.csv:222 — the `extra` this row writes on GQU3NN9Y (and the live record now carries) says "Not attached (7 of 9 docs …)" and lists `endako_1111018814827_…` among the seven. That document is the report's main PDF and is attached to the record: XZ9L7MP5 has the same md5 as 5BDH6833, the merged record's copy filed under that EcoCat name. Six of the nine are not attached. The text was copied from 3UNU9UVQ, where it was already wrong. No script reads it back (`0153` only writes it), so the harm is a reader sent to EcoCat for a file the record holds.
  - **Rule:** code-check.md "Written data outlives the fix"
- **[severity: fragile]** research/zotero_libraries.md:120 — the bullet is still headed "What stays (273)." Its own text now says two of the "four more" read `present`, and lines 21 and 96 give 271, which is what `zotero_library_triage.py --check` counts. Round 1's fix changed 273 to 271 in the answer and missed this copy.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** research/zotero_libraries.md:145 — "24 records went into the 23 kept, with their collections and any file the kept one lacked" is not true of four of the 24. PH4TJMKJ, PXERPTZG, 3XFEFP3L and U37AMQK6 each held a PDF with other bytes than the kept record's, and those PDFs (UFWD3QHV, 7PSLFQCI, NTHEBN5A, TXIAA2NG) stayed on the trashed records, as the plan decided (one PDF per record). No content is lost: UFWD3QHV's text is wholly in the kept PDF, and the others differ by a download footer or a cover page. But the sentence tells a reader that the trash holds no file the central library lacks, which is what they would check before emptying it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## What was checked and held

- `zotero_duplicate_groups.py`: exit 0, 83 groups of 178 records, 16 of 16 in scope settled, 0 merges not carried out. The prose counts follow from it: 106 groups of 225 records before, 39 in scope, 67 others, 24 gone into 23, and 23 / 13 / 3 by verdict (10, 2 and 1 within `left`).
- `zotero_upload_check.py`: 57 of 57. `zotero_library_triage.py --check`: current, 0 undecided, 597 present and 271 kept.
- Round 1's `0275` fix, on the live library: `--dry-run --only` for 3UNU9UVQ, GQU3NN9Y, ZHKFI5KG, AQQGPKSX and NDTB37G6 reads done on all nine rows, 0 failed. The other rows were not rerun, and `0276` was not run.
- All 24 merged records are trashed and all 23 kept are live. Every "byte for byte" reason holds by md5, and the EcoCat ids moved. Every key in the `*_members.csv` files names one live record.
- Key map: 320 rows, all with the pushed `fraser` copy's md5, each naming a live item with the same citation key and report id. `corpus_tags.csv` holds the same 320 files.
- The updated `fraser` text of the five PDFs added or given an id shows no run-together words: under 1 % of words are longer than 25 characters in each. For three of the five the word count equals an earlier build's for the same bytes; CVEAJS5T's is higher, and TUNRPMWC was not compared.
- The quote-check logs: 1,307 evidence, 117 registry and 703 research rows, none failed.
- Private text: the tracked tree and the added lines were searched for hosts, home and temporary paths, addresses, ports, credential paths, password-manager references, project identifiers and private-repository links; none found. Issue text, commit messages and history were not searched.
- Not checked: which outside reports cite a key, since that list is kept outside the repo.
