# Code-check round 2: branch review, 2026-12-26

## Findings

- **[severity: bug]** data/zotero_attachment_verdicts.csv, the `patch` row of `JXHRU58C` (Channel Width 2021b), and research/zotero_libraries.md, "A kept record can be the poorer one" (its last sentence was written by round 1's fix) — the kept record's own web address is another analysis's, and the record merged into it held the right one.
  - `JXHRU58C`'s `url` ends `1792764180/channel-width-21/`. That is Channel Width 2021 (Thorley and Irvine), the address of `8X4HQCZI`, a separate record. Its own saved page (`J2USZJN2`) is Channel Width 2021b, and both its canonical link and its suggested citation carry the number 859859031.
  - `TV74532E`, trashed by this branch, had `https://www.poissonconsulting.ca/f/859859031`, as `JEUEPK29` and `WZ5J8RP8` still do. The row took only `collections` and `relations`.
  - `JXHRU58C`'s key is cited (the verdict row says so), so a report citing it prints a link to a different analysis. The wrong address is older than the branch, but the merge trashed the copy with the right one, and the bullet tells the reader that what stayed behind was "an abstract or a publisher".
  - Fix: a `patch` row setting `JXHRU58C`'s `url` to `https://www.poissonconsulting.ca/f/859859031`, run live. Then the bullet and NEWS.md:3 count six kept records, not five, and name a web address among what was taken; task_plan.md's "four more kept records" becomes five. If it is not patched, the bullet has to say that this record still links to another analysis.
  - Measured, for the reach of the fix: comparing every kept record with the copies merged into it, field by field, this is the only one whose address leads to another work. Of the live records in these groups that hold a saved page, it is the only one whose address names another page than its snapshot's.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and found true

- Round 1's fixes:
  - `5F63ZQUX`: the title page, read as an image, prints the title, WSC and waterbody identifier the row sets, and the synced local record holds that title.
  - `SYCKI4RW`: the PDF's first page prints three authors, the book, both editors, pages 181 to 194, the publisher, its place and the DOI. The ISBN is `N8Z5EH7M`'s, not the page's, and no text says otherwise. The synced record is a `bookSection` with all of them and the same citation key.
  - `CTZWH3RL`: its script row (a title match to `NWZW24QX`, file `same`) follows the script's rules, because `central_file` looks at the whole central library; `--check` reads current. The four `same document:` rows of 2026-12-26 are the four the research file counts, and each one's bytes were on a record this branch trashed.
- Every other field a new `0275` row sets: `625QHF8B` (three authors, volume, issue, pages, October 2000 on the PDF's cover page), `9CKC9KTU` (preparer, committee, April 2001, Version 2.0 on the title page), `8F7KPPAN` and `WMNZLWDY` (the values of the copies merged in; the first's volume, issue and pages are on its PDF), `59EPEBS3` (EcoCat 43046, as its PDF's own address shows), and `3H7AW369`'s list (16 names, 17 documents, the lake inventory in it and the Whittier report out).
- The verdict reasons, against the files:
  - volumes 1 to 3 of the commission evidence; the February, August and April 2022 editions (107, 101 and 109 pages); working units 8 and 4 (36 and 34 pages);
  - the letter's subject line and date, read as an image; the thirteen and six authors; the master's project's author; the field workbook's edition; the grayling report's year;
  - the six paper pairs that differ in bytes, compared word by word: the text is the same but for a cover page, a download line or the library's notice;
  - the two encyclopedia snapshots, both "last edited on 19 November 2022"; the two First Voices pages, the same text; the old-growth page, the same bytes; the inventory application's two pages.
- No trashed item key or citation key is left in a tracked file outside `planning/`, the logs and the two verdict tables.
- `scripts/README.md`, `CLAUDE.md`, `research/README.md` and the listing script's header agree with the widened scope; nothing reads the renamed `--detail` field. The script exits 0 now (21 groups, 15 left and 6 different).
- The logs: 69 records trashed (51 by `merge-items`, 18 by `patch`), 9 children moved, one PDF trashed by the `keep` row; 340 rows, 0 not done; 1,310, 117 and 703 evidence rows, none failing; the store updates' drops and adds as progress.md gives them; the key map and corpus tags each lose one row and change only `store_md5`.
- Private text: the added lines and the logs were searched for home paths, temporary paths, network addresses, host names and email addresses, and the public sweep's `tree` and `commits` modes were run. Nothing found.

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3 under Mechanisms (table rows and evidence blocks skipped); "Documentation Staleness", "A preview flag is only safe if it previews" and "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers". The other 22 H3 by index only.
- code-check-r.md: "Copy a live SQLite database with its `-wal`", "Read-back shape must match write-back shape", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests". The rest by index only.
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's". The rest by index only; the diff changes no shell code.
- code-check-spatial.md: none in full, headings only; the diff changes no spatial code.
- The key map's changed lines were compared by script, not read line by line.
- The index's shell and spatial parts were read as headings, its other parts with first sentences cut at 170 characters. The diff was read through `git diff origin/main...HEAD`, not from the prepared copy; `planning/active/review-plan.md` was not read.
- index, diff and changed files read from file, as qualified above
