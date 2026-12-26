# Code-check round 1: branch review, 2026-12-26

## Findings

- **[severity: bug]** data/zotero_attachment_verdicts.csv:339 — the new title of `5F63ZQUX` is not its title page's. The scanned title page of `EDINI3TJ` (page 1, read as an image) prints "Reconnaissance Lake Inventory of Unnamed Lake (Whittier Cr.)", then "WSC: 100-484600-58000" and "Waterbody Identifier: 01033COTR". The row sets "Reconnaissance Inventory of unnamed lake, WSC: …": the wording is the running header of the pages after it, joined to the title page's code lines, and it drops "Lake" and "(Whittier Cr.)". The PDF's text layer lacks the title box, so `pdftotext` shows the running header first. The wrong title is live in Zotero. Three tracked sentences repeat it as the title page's:
  - research/zotero_libraries.md:165, "Its title now follows its title page"
  - planning/active/findings.md:73-74, "whose title page reads …"
  - planning/active/task_plan.md:41, "Its title is set from its title page"
  - Fix: patch the record again with the printed title and change row 339's `fields` to match, since a later `0275 --dry-run` compares the two. Then the sentences in the research file and the task plan are true, and findings.md needs the printed words. NEWS.md:3 ("has its own title") stands once the title is right.
  - **Rule:** code-check.md "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers"

- **[severity: bug]** data/zotero_library_triage.csv, row `user,CTZWH3RL` — the reason "another snapshot of the same web page" is false. Its file `ZH37CVWY` has md5 17ba5e24…, the same as `WR4C4HIQ` on the kept record `RGKJQP3C`: it is the same snapshot, byte for byte, which is why its `central_file` reads `same`. Its sibling `Y94PT2WG` is the one whose bytes (bff5b17c…) went with `88WPEGW9`. No hand verdict was needed: the script's own rules give `title,RGKJQP3C,same,script,present`, and that row counts as held. The hand row also makes two statements wrong:
  - research/zotero_libraries.md:121, "Five more rows read so since 2026-12-26: the central copy that held their bytes was merged into another". That is true of four (`9HNITKP6`, `C7Z6PS28`, `DRJK6SCK`, `Y94PT2WG`).
  - planning/active/progress.md, Phase 3, "Five personal rows became `same document:` rows"
  - Fix: return the row to the script, rerun the triage, and say four.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/zotero_libraries.md:156-158 — "A kept record can be the poorer one, so it takes what it lacked" and "Reports citing these print the corrected reference" claim more than was done. Comparing the server's records before and after the merges, three cited kept records still lack what only the trashed copy holds:
  - `SYCKI4RW` is a book chapter filed as a journal article. It took the authors, DOI and pages, but the book's title, publisher and ISBN stayed on `N8Z5EH7M`. A report citing it prints pages 181-194 of no named book.
  - `8F7KPPAN` has no abstract; `ABB3JNI6` holds one.
  - `HNUI9PKQ` has no abstract, publisher, place or ISBN; `DTTAGKU4` and `ZF8NLL4U` hold all four.
  - `SYCKI4RW` is the one that changes a printed reference. Fix: a `patch` row giving it `itemType` bookSection, `bookTitle`, `publisher` and `ISBN` (its key does not change, as `9CKC9KTU`'s did not), and the abstracts if wanted; or narrow both sentences to the fields that were taken. planning/active/task_plan.md ("four more kept records take what only the copy to go held") has the same reach.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and found true

- Counts: 106 groups = 84 + 15 + 7; 13 + 2 still double; 3 of the 13 lost an uncited copy; 65 new merge rows and 69 records trashed; 93 records into 88 kept; 2,563 to 2,494 live. The listing script exits 0 with 21 groups (15 left and 6 different; `3H7AW369` and `5F63ZQUX`, the seventh, no longer share a title or a file).
- Server state before and after: no citation key changed on the 178 records, no collection was lost, every `dc:replaces` is present, no older relation was dropped, 9 children moved, and no kept record is trashed.
- All 76 new verdict rows against the stored facts: every "byte for byte" claim by md5, every "only PDF", note, saved-page and page-count claim, the thirteen and six authors, the three dated editions, working units 8 and 4, and the letter's title and date. The PDF pairs that differ in bytes were compared by text.
- Every "cited", "neither cited" and "cite both" reason against the saved search. The hits on a trashed key are planning files, bibliographies, backups and notes, which the plan does not count.
- The key map and corpus tags each lose the `VWNBGD34` row; nothing else moves but `store_md5`. No trashed item, attachment or citation key is left in a tracked file outside `planning/`, the logs and the two verdict tables.
- The evidence logs: 1,310, 117 and 703 rows, none failing. The whole-table dry run: 340 rows, 0 not done, 0 failed.
- Private text: the changed files were searched for home paths and network addresses, and the changed prose and rows were read for repositories named beside a key they cite; nothing found.

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3 under Mechanisms (table rows skipped; a few very long lines were cut in display), and "Documentation Staleness", "A preview flag is only safe if it previews" and "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers". 22 other H3 not read in full.
- code-check-r.md: "Copy a live SQLite database with its `-wal`", "Read-back shape must match write-back shape", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests". The other 135 by index only.
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's". The other 76 by index only; the diff changes no shell code.
- code-check-spatial.md: none of 103 in full, index only; the diff changes no spatial code.
- The key map's 639 changed lines were compared by script, not read line by line.
- index, diff and changed files read from file
