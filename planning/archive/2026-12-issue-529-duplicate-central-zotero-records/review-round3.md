# Code-check round 3: enumeration, 2026-12-26

## Findings

- **[severity: bug]** data/zotero_attachment_verdicts.csv:300-301 (`HNUI9PKQ`) and :292 (`BV2K7LJI`) — two kept records whose keys our reports cite have the wrong item type, and each record trashed into them had the right one. This is `SYCKI4RW`'s flaw again, on two records it was not looked for on.
  - `HNUI9PKQ` is a `journalArticle` with no journal. Its PDF (`2B8HRRU4`) is a book: page 2 names two editors, a series number and the cataloguing record with an ISBN. `DTTAGKU4` and `ZF8NLL4U`, both trashed, were `book` records with place, publisher and ISBN. A report citing the key prints an article in no named journal. Round 1 listed the blank publisher, place and ISBN; the type itself is a wrong value, not a blank one, and it is why those fields have nowhere to go.
  - `BV2K7LJI` is a `journalArticle`; it is a government order. `Z6VDM4SN`, trashed, was a `document`. Neither holds a file, so this one is judged from the title, author and address the two share.
  - Fix: `patch` rows, `HNUI9PKQ` to `book` with `publisher`, `place` and `ISBN` from `DTTAGKU4`, and `BV2K7LJI` to `document`. Both kinds of type change have held the key before (`9CKC9KTU`, `SYCKI4RW`). Then "Six kept records" (NEWS.md:3, research/zotero_libraries.md "A kept record can be the poorer one") and "five more kept records" (task_plan.md, "Decided while building") each count two more. All three are sentences an earlier round's fix wrote or changed.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** data/zotero_attachment_verdicts.csv:336 (`8YL29334`), :315 (`W4FWDTI2`), :321-322 (`WMNZLWDY`) — three kept records, none cited in a report, hold a value their own PDF contradicts where the trashed copy had a better one.
  - `8YL29334`: `place` holds the client line ("Prepared for …"), which is not a place. `ZBQX4NDZ` had the preparer's town, as the title page (`6MD4Q2EQ`) prints it. The client line is also the note the merge moved, so nothing is lost by correcting the field.
  - `W4FWDTI2`: `creators` lists one author twice (Hale, Adams, Hale), and the title reads "for Stream and Small Rivers". Page 2 of the PDF (`2YCLKLZU`) prints Fitch, Adams and Hale, and "for Streams and Small Rivers". `LR5HZSYX` had no repeated author and had "Streams", though it lacks Fitch too and runs two title words together, so take both from the PDF.
  - `WMNZLWDY`: the title carries the journal's running head in capitals after a colon. The paper's own first page (page 2 of `JKS7HXMV`, behind a ResearchGate cover that repeats the long form) prints the title without it, as `NNW3Q4ZU` had it. Round 1's flaw on `5F63ZQUX` was of this kind. This branch patched this record's issue and pages from the same copy and left the title.
  - Fix: one `patch` row each, or leave them and say so. Leaving them makes no sentence in the diff false.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/zotero_libraries.md:148, the outcome table's "one record" row — "the other copies went into the kept record, with their collections, and the file, note or saved page only they held" is not true of all 84. `XJPN9QVE`'s saved page (`8LWZAEIH`) is the web application's start page, and the kept `CNFCKRHA` holds its search page (`YYCCENJ3`): 83 words against 321, another page. It went to the trash with its record, as the plan decided (task_plan.md, "Where the kept record holds its own saved page, the other stays on the trashed record"). `88WPEGW9`'s 2020 snapshot differs from the kept 2022 one too, and `H36VCWPX`'s accepted manuscript is another version of the kept paper. The row's last clause covers only "another copy of a document the kept record holds".
  - Fix: end the row "another copy or version of a document, or another saved page, stayed on the record that went where the kept one holds its own".
  - **Rule:** code-check.md "Documentation Staleness"

None of the three hits a row or sentence changed by an earlier round's fix, except the counts named in the first finding's fix.

## Enumeration

**A. Kept records: 65 kept, 69 merged in (134 records), 575 field comparisons, 181 differ.** The current state was read from the synced local database through the guarded loader. It equals `server1.json` except for the three later fixes (`5F63ZQUX`, `SYCKI4RW`, `JXHRU58C`).

| result | records or fields |
|---|---|
| wrong in the kept record, right value on the trashed copy | 5 records: `HNUI9PKQ`, `BV2K7LJI`, `8YL29334`, `W4FWDTI2`, `WMNZLWDY` (above) |
| wrong value set by this branch | 0 |
| blank in the kept record, filled on a trashed one (accepted) | 32 field cases on 15 records |
| abstract, accepted | 3 kept abstracts poorer than a trashed one (`625QHF8B`'s is JSTOR's own boilerplate; `SYCKI4RW`'s and `8F7KPPAN`'s short or blank) |
| older flaw no trashed copy corrects (accepted) | `3BQLPCSA` (one author's initial), `WYGYVUD5` (title made of the authors' agencies, on both copies) |
| all other differences | style, or the kept value is the better one |

- Differences that look wrong and are not: `YU6H5P6C` as a `presentation` (its file is a slide deck), `59EPEBS3`'s firm as author (its cover names the firm, its inside page the three people), `ULHHPFZ9`'s 2021 (the report is dated March 31, 2021), `IULJCJEM`'s January 2019 and `WMNZLWDY`'s 2018 (issue date and online date).
- By script on all 65: no collection, relation or citation key was lost, no kept record is trashed, every merged record is, and every `dc:replaces` is present. 9 children moved. Subject tags held only by 5 trashed records were not carried; no sentence says they were.

**B. Row values: 96 rows, 139 values and moved or trashed keys, 0 not in the current state.** All 96 `citation_key` cells match. Sources read:

- `625QHF8B`: page 1 of its PDF (three authors, volume 10, issue 5, October 2000, 1275-1287).
- `9CKC9KTU`: its title page (preparer, committee, April 2001, Version 2.0).
- `SYCKI4RW`: its first page (three authors, both editors, book, 181-194, publisher, Helsinki, DOI). The ISBN is `N8Z5EH7M`'s; the PDF prints none.
- `8F7KPPAN`: volume, issue and pages on its PDF agree with the DOI set. `WMNZLWDY`: the issue and pages are the trashed copy's; its PDF is the early online version, numbered 1-11, so it prints neither, and eleven pages agree with 3-13.
- `JXHRU58C`: its saved page `J2USZJN2` is "Channel Width 2021b" and carries the address set; the old address is `8X4HQCZI`'s.
- `5F63ZQUX`: its title page, read as an image, prints the title, WSC and waterbody identifier set.
- `3H7AW369`: the new list has 16 names, with the lake inventory in and the Whittier report out. `59EPEBS3`: EcoCat 43046.

**C. Claims, by place.** T true, F false, N not checkable here.

| # | where | claims | verdict and evidence |
|---|---|---|---|
| 1-10 | NEWS.md:3 | 69 into 65; 106, 84, 7, 15 (13 + 2); no key changed; six records; the lake's title; the two re-keyings; the script's scope | 10 T: counts recomputed from the table (106 components, 225 records); 178 of 178 keys equal; six records by a before and after diff |
| 11-13 | CLAUDE.md | every group; exit 1 on two conditions; `--detail` prints titles | 3 T, from the code and a run (exit 0, 21 of 21 settled) |
| 14-16 | scripts/README.md | exit 1; `--table`; `--detail` | 3 T |
| 17 | research/README.md | all 106 settled | T |
| 18-22 | research/zotero_libraries.md, header and first paragraph | 39 + 67; 106 of 225 among 2,586; a store read 39; 93 into 88; 2,494 live | 5 T: 93 gone and 88 kept in the table; 2,494 from a run |
| 23 | same, "Four more rows read so" | four, by the bytes of a file that went | T: same-document rows of the personal library went from 37 to 41 |
| 24-32 | same, outcome table | 84; what moved; 15 = 13 + 2; 3 of 13; 7 and its seven kinds | 8 T; 1 F (what moved: the third finding) |
| 33-35 | same, two bullets | seven were different; the cited copy is kept; no key changed | 3 T |
| 36-41 | same, "A kept record can be the poorer one" | six records and what each was given | 6 T |
| 42 | same, EcoCat id | given where only the copy that went carried it | T: `59EPEBS3` |
| 43-46 | same, wrong file | DOI, 2014, first author, whose PDF; the search for a copy | 3 T, 1 N (which sites refused) |
| 47-51 | same, wrong title; what stays double | the title page's title; the lake's copy gone; every verdict held; exit 1; not tracked | 5 T |
| 52-60 | research/kokanee_sockeye.md, three coho files, three members lists, the article and its `.bib` | the kept key | 9 T: each is a live record's key; no trashed citation key is left in them |
| 61-72 | the listing script's header and messages | scope, settled, carried out, inputs, exits | 12 T |
| 73-104 | task_plan.md, decisions | keys, counts, which copy stays, six stores, 77 evidence rows, "five more" records | 32 T today (the first finding's fix would change "five more") |
| 105-132 | findings.md | 83 groups of 178; 67 of 141; 61, 5 and 1; 18 with no PDF; 11 with a note; no highlight; page counts; the pair's file | 26 T, 2 N (timings) |
| 133-166 | progress.md | 228 of 230 repositories; 26 files unread; 60, 4 and 6 rows; 65 and 69; 96 rows; 340 rows; 9 moved; store counts; 319 rows; evidence counts; rounds 1 and 2 | 32 T, 2 N (expectation count; "16 commits", now 18 with the release and citation commits since) |
| 167-243 | data/zotero_duplicate_groups.csv, 77 new or changed reasons (65 merge, 7 left, 5 different) | below | 77 T |
| 244-247 | data/zotero_library_triage.csv, 4 hand reasons | same document | 4 T; the 10 other changed rows are the script's, `--check` reads current, and no row names a trashed record |
| 248-343 | the 96 `why` cells | below | 96 T |

How the reasons and `why` cells were judged, over all of them by script:

- "The same PDF, byte for byte": the stored md5s are equal in every row that says so, and no other merge row has equal files.
- "Only PDF" and "only saved page": held by one record, and by the one named.
- "One DOI": equal and not blank. "Title, authors and year": equal, but for one title's garbled dash.
- "Repeats behind a cover page": at least 99.3 % of the kept PDF's five-word runs are in the other (three pairs). Page counts agree with the files.
- "Neither holds a file": true of all that say so. The notes left behind say what the kept record's `extra` or own note says.
- "The kept key is the cited one", "neither key is cited", "cite both" and "the three keys": 0 disagreements with the saved search, in its first pass (229 repositories) and its second. The key said to be cited in this repository is, in three research files. `CNFCKRHA`'s one hit is a working note, not a document, as its reason says.
- Each `why` cell repeats its group's reason word for word, except `JXHRU58C`'s, which says the same.

**D. Copies elsewhere in tracked files (outside planning/archive and scripts/logs).**

- 109 live records' keys, 69 trashed records' keys and 58 trashed attachments' keys searched. Trashed ones appear only in the two verdict tables and `planning/`: 0 stale.
- Store document counts changed for `habitat_modelling` (521 to 520) and `fraser` (320 to 319): no tracked prose states either.
- Key map and corpus tags: 320 to 319 rows each, one row gone, the other rows equal but for `store_md5`, which is one value and the pushed `fraser` file's.
- The old scope of the listing script ("a group a store reads"): 0 copies left. The old titles and keys of the standard, the lake inventory and Swales and Levings: 0 copies left. The `52094` and `51903` rows of the COTR priorities name report ids, which did not change.
- NEWS.md:23 (an earlier release's 23 works) is history and stands.

Private text: the public sweep's `tree` and `commits` modes were run, no hits; the new reasons and prose were read for repositories named beside a key they cite, none.

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3 under Mechanisms (table rows and evidence blocks skipped; the later paragraphs of the longest ones were cut in display); "Documentation Staleness", "A preview flag is only safe if it previews" and "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers". The other 22 H3 by index only.
- code-check-r.md: "Copy a live SQLite database with its `-wal`", "Read-back shape must match write-back shape", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests". The rest by index only.
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's". The rest by index only; the diff changes no shell code.
- code-check-spatial.md: none in full; the diff changes no spatial code.
- The index was read as headings, with its first sentences as the project instructions carry them. The diff was read through `git diff origin/main...HEAD`, not from the prepared copy; the key map was compared by script, and the logs by their counts.
- index, diff and changed files read from file, as qualified above
