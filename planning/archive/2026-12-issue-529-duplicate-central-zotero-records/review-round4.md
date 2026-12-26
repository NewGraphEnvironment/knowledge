# Code-check round 4 (closing): commit 362c0467, 2026-12-26

## Findings

- **[severity: fragile]** research/zotero_libraries.md:148, the "one record" row — "the file, note or saved page the kept one had none of" went into the kept record, and only copies stayed "where the kept one holds its own". Four notes stayed on the record that went although the kept record has no note: `QDBRZ6XQ` (kept `Y39WKK9S`), `YDXVTSRP` (`9X2YUIGR`), `U2WUGKVS` (`EJS2GSNL`) and `QV6K3VC6` (`99YCIHXX`). Nothing is lost: each repeats what the kept record's `extra` field says, as their reasons in data/zotero_duplicate_groups.csv state. Only the sentence is off. It sits inside round 3's fix: the old "only they held" was right for these four, and the new wording is not.
  - Fix, words only: "with their collections, and the file, note or saved page whose content the kept one lacked; a repeat, another version of a document, or another saved page stayed on the record that went".
  - **Rule:** code-check.md "Documentation Staleness"

No wrong value, no lost data, and no earlier row changed.

## Enumeration

**1. The five records' rows (3 added, 2 changed; 14 values): 14 right, 0 wrong.** The current records were read from the synced local database through the guarded loader, and compared field by field with the records before the fix. Only the fields the rows set differ, and citation keys, collections and children are as they were.

| record | value | source | result |
|---|---|---|---|
| `HNUI9PKQ` | `book` | title page (page 2) and cataloguing record; both merged copies | right |
| | two editors, Slaney then Zaldokas | title page, "Editors" | right |
| | publisher, place | both merged copies | right |
| | ISBN 978-0-7726-3320-0 | both copies; the PDF prints 0-7726-3320-7, the same number in ten digits (check digit recomputed) | right |
| `BV2K7LJI` | `document` | `Z6VDM4SN`; no file | right |
| `W4FWDTI2` | title | page 2's citation, without its "- Field Workbook"; the inside title is the same words | right |
| | Fitch, Adams, Hale | page 2's citation, in its order | right |
| `8YL29334` | Terrace, BC | title page, the preparer's address; `ZBQX4NDZ` | right |
| `WMNZLWDY` | title | the paper's first page (page 2 of the file); `NNW3Q4ZU` | right |
| | issue, pages | unchanged by this commit, still in the record | right |
| `BV2K7LJI` | collections, relation | unchanged by this commit, still in the record | right |

- The file parses: 343 rows, 7 columns each, every JSON cell parses, no repeated row, no carriage return. The first 244 rows equal `origin/main`'s in content and order. Against the commit before, only `BV2K7LJI`'s and `WMNZLWDY`'s rows changed (`fields` and `why`).
- The logs: the "done" log's 343 lines match the table's rows by item and action, all `done`, and its six parts sum to 343. The "fix" log names the five rows and the fields they set.
- After the title changes the listing script still exits 0 (2,494 live records, 21 of 21 groups settled, 0 merges not carried out), and the triage's `--check` reads current.

**2. Claims written or changed: 26. 25 true, 1 false.**

| # | claim | verdict |
|---|---|---|
| 1 | NEWS: ten kept records had a wrong or missing field put right | T: 13 records have a bibliographic field set; less `59EPEBS3`, `5F63ZQUX` and `3H7AW369`, ten |
| 2 | NEWS: such as an author, a DOI, the pages or the kind of record | T: each is in a row |
| 3 | NEWS: the lake inventory has its own title | T |
| 4 | research, outcome row: what went into the kept record | F as worded: the finding above |
| 5 | research, outcome row: another copy, version or saved page stayed where the kept one holds its own | T: no PDF or saved page was left behind where the kept record has none |
| 6 | research: ten kept records had fields set | T, as 1 |
| 7 | research: from the copy that went or the record's own file | T |
| 8 | research: the seven kinds of field listed | T: each is in at least one of the ten's rows |
| 9 | research: the table has each value | T |
| 10 | task_plan: nine more, and the nine keys | T: the ten less `9CKC9KTU`, which the plan had already |
| 11 | task_plan: their `patch` rows hold the values | T |
| 12 | task_plan: `3H7AW369`'s list; no open copy of `BD8JM2JR`'s paper | T in the table; the search was not repeated |
| 13 | progress: main merged at `d0406c75` | T |
| 14 | progress: round 3 was an enumeration, 3 findings | T |
| 15 | progress: five records held a wrong value whose right one went with the copy | T: type, type, "Streams", place, title. `W4FWDTI2`'s author list came from the PDF alone |
| 16 | progress: all five fixed live | T: read in the current records |
| 17 | progress: three new `patch` rows; 99 are this move's; 343 in all | T |
| 18 | progress: one outcome row reworded | T |
| 19 | `why`, `BV2K7LJI`: filed as a journal article until now | T |
| 20 | `why`, `WMNZLWDY`: loses the running head after a colon | T |
| 21 | `why`, `HNUI9PKQ`: a book with two editors, by its title page and cataloguing record; filed as an article | T |
| 22 | `why`, `HNUI9PKQ`: publisher, place and ISBN as both copies held them | T |
| 23 | `why`, `W4FWDTI2`: title and authors as page 2 gives them | T, less the "Field Workbook" ending |
| 24 | `why`, `W4FWDTI2`: named Hale twice and not Fitch | T |
| 25 | `why`, `8YL29334`: the preparer's town, by the title page and the copy; held the client's line | T |
| 26 | "done" log's header: after the live runs and code-check's re-patches, in six parts | T |

Not checked: progress's test counts on the merged tree (82 jobs, 4,085 expectations, 0 failed, 4 skipped), since the suite was not rerun.

**3. Copies elsewhere in tracked files: 0 stale.**

- The five item keys and their citation keys stand in the two verdict tables, the triage table, one members list, the backlog and `planning/active`. None of these states an old title, author, place or type of the central record. The triage's `journalArticle` for the personal copy of `BV2K7LJI` is that copy's own type.
- The old titles ("Stream and Small Rivers", the running head) and "six kept", "five more": 0 copies left outside the review reports.
- Row counts: 340 and 96 remain only in dated entries (progress.md:111, 112, 118 and 143; findings.md:92), each true of the run it describes. So does "the one change of item type" (progress.md:117).
- The public sweep's `tree` and `commits` modes: no hits.

## Checklist read

- code-check.md: "Documentation Staleness" in full; "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers" and "One fact derived twice", their opening paragraphs. The rest by index only.
