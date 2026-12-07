# Code-check round 5 of #382 (closing enumeration)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence lines skipped).
- The index's headings for code-check-r.md, -shell.md and -spatial.md; no code is in this round's candidate set.
- index, diff and changed files read from file.

## Method

Candidate set, by construction: the 487 lines of `claims_round5.txt` (4 file headers; 42 new verdict rows; the added
lines of `planning/active/findings.md`, `progress.md` and `task_plan.md`, each file read whole) plus every line
`7997d334` changed (10 verdict lines, 3 in findings.md, 25 in task_plan.md; all of them already among the 487). Each line stating a checkable fact was
checked against its artifact:

- a read-only copy of `zotero.sqlite` (its `-wal` was empty) for every verdict row: kept and dropped citation keys,
  each dropped copy `deleted`, every PDF md5 quoted (`~/Zotero/storage`), "holds no PDF", moved attachments now
  children of the kept item, named store PDFs on the kept item, collection phrases, Extra patches (`IWJYZFS6`,
  `DWW6U2TF`, `HBJPTW37`), the two `patch` pairs' collections; `I2JGLSKW` has no Extra and holds its key in
  `citationKey`; `M4MDENDH` (5 items) and `TU9SEDAI` (115) under Fisheries; the five New Graph items' titles, dates,
  URLs and PDFs;
- `pdftotext`/`pdfinfo`: Tredger OCR 48 pp and 5,632 words (original 0), Stuart & Chislett 18,886, report 214's
  25,663 and 1,432, the 2020 Parsnip PDF 139 pp dated August 30, 2020; the 2022 report's published PDF downloaded,
  md5 `8ccff8bc` = `K9GF8QAW`'s;
- the logs `scripts/logs/rag/20261207_*` (dedup 283 to 272, 22,883 to 22,132 chunks, 75 empty texts, 0 orphans;
  push md5s `1ea95f22`, `17285479`, `adb6539b`; updates 208 and 511, 0 added, 0 dropped; checks 109 of 208 and 140
  of 511 `changed`, `IWJYZFS6` and `DWW6U2TF` among them; peace 115 PDFs in, 98 documents, 17 skipped, 98 `ok`;
  pine 5 documents, 2,285 against 1,795 chunks, two textless before; `0153` 0 ambiguous, BOWR 32, MCGR 19, WILL 11;
  whole-file dry run 115 rows, all `done`);
- the key map at the merge base, `c5033e28` and `HEAD` (10 fraser `ambiguous` rows and five `none` before; 11 rows
  gone, 10 ambiguous joined, six harvest joins moved, `64UB6N3T` to `F9V4WDAD`, pine FWCP to `DWW6U2TF`, `none`
  gaining `BX22PVXS`, `ZBQMA24R`, `FK5CABQ2`; 272 fraser rows after), `corpus_tags.csv` (the 11 rows only);
  `FK5CABQ2`'s join written 04:22 and move 33's merge committed 10:39 on 2026-12-06;
- the git log (moves 33 and 34 merged 2026-12-06, `dafdddd4`, the baseline plan's option texts), `#382`'s body
  (both owner lines quoted exactly), `#397`'s title, the org issue search (three swap issues), and the report
  repositories on GitHub (four Peace repositories hold a `CITATION.cff` with the titles quoted; the 2020 Parsnip
  repository has none; the local checkouts lack it, so "stale local checkouts" holds).

Round 4's fixes were then `git grep`ped across the tracked tree outside `planning/archive`, `scripts/logs` and the
review files ("none has a `CITATION.cff`", "in Extra", "in its Extra", `Citation Key:`, "as a list", "cites in its
text", "whose text cites", the old md5 list, "hand-set").

## Findings

- **[fragile]** planning/active/task_plan.md:56-59 — "set by hand (in its `citationKey` field, not Extra, as Phase
  4's review read it)" and "It was merged into the cited copy, so its key went with it." No Phase 4 review exists:
  the read was code-check round 4's (review-round4.md, its second finding), which task_plan.md:111 itself names
  ("found by code-check round 4"); Phase 4 is the `peace` rebuild. And "its key went with it" can be read as the key
  moving onto the cited copy; the Zotero copy shows the key stayed on the trashed `I2JGLSKW`, and `F9V4WDAD` keeps
  `beaudry2013Assessmentassignmenta`. Suggested: "as code-check round 4 read it" and "so its key left the library
  with it".
  - **Rule:** none

No other claim fails. Every round-4 fix is complete: the tracked tree outside the excluded paths holds no other copy
of a corrected fact. The remaining hits are unrelated: CLAUDE.md's reference conventions, the workflow and the
package's own `CITATION.cff`, `store_key_map.R`'s "in Extra or url", the `HBJPTW37` row (its Extra does carry 8088),
findings.md's line on the two Extra patches, and task_plan.md:150's "cites in its text", the plan's stated reading
beside the quoted owner line.

## Enumeration

Verdicts: H holds, F does not hold (above), U unverifiable here (no artifact either way), P plan text quoted as
written with an "as run" note or a carried-out record beside it.

| file | candidate lines | lines with checkable facts | checked | verdict |
|---|---|---|---|---|
| data/zotero_attachment_verdicts.csv (42 new rows; 10 lines `7997d334` changed, among them) | 42 | 42 | 42 | H (36 dropped copies `deleted`, 29 kept items live with their keys; 20 md5 pairs; no-PDF copies; moved `QLBT5RLP`, `64UB6N3T`, `TFC86SZC`, `MM6WPM8K` on the kept items; named store PDFs; extent and "both in" collections; the two Extra patches; the five rewritten cells quote #382's decision 1 exactly; the "newest report (2026)" dating U) |
| planning/active/findings.md (incl. 3 lines `7997d334` changed) | 188 | ~95 | ~85 | H (67 keys in #372; the md5 classes as corrected; 7296's four titles and 1999 dates; `I2JGLSKW` no Extra; Tredger and Stuart & Chislett words; the merge-base ambiguous and `none` rows; the 10 and 7 key-named documents; 36 into 29; the map rerun; corpus 283 to 272; `0153` counts; update and check counts; three swap issues; the CITATION.cff sentence; versions and the 139-page PDF; 117 documents for 115 items; peace 98, 14,908, 17 skipped, 19 textless before). U: the repository counts in the Exploration bullet, the 1,067-entry bibliography, Jaccard 0.7, citation dates in other repositories, the 3- and 83-page prints, the compare log's shingle medians (round 4 read them) |
| planning/active/progress.md | 45 | ~28 | ~26 | H (642d874e; dedup and push numbers; whole-file dry run; three swap issues; Tredger 48 pp and 5,632 words, `ZGBHIQ7F`; `M4MDENDH`; pine 5 docs, 2,285 and 1,795 chunks, `17285479`; peace 115 keys, `TU9SEDAI`, 98, `adb6539b`; #397). U: `members_check.sh` output, the verified reconnect |
| planning/active/task_plan.md (incl. 25 lines `7997d334` changed) | 208 | ~70 | ~68 | F x1 (56-59). H: both owner quotes match #382's body word for word; the baseline plan's options carried "in its text", the Better BibTeX key and the public-only URL; `42PRL6XM`'s `dc:replaces` a string; `hooft2014PrinceGeorge`, `UJHD8ZSB` and `VVLITEIM` hold no PDF; four CITATION.cff and their titles; the two items with grant codes; 58639's row moves nothing; `FK5CABQ2`'s timing; 98 for 115 with 17 skipped; `dafdddd4`; moves 33 and 34 merged 2026-12-06. P: the ticked boxes and Validation lines round 4 named, each now with its "as run" note |
| file headers | 4 | 0 | - | - |
| **total** | **487** | **~235** | **~221** | **1 finding (fragile), in task_plan.md; no wrong number, key, md5 or count** |

## Triage (the session, 2026-12-07)

The one finding fixed with the wording it suggests. The enumeration ends the loop: no other candidate line sits above its
source.
