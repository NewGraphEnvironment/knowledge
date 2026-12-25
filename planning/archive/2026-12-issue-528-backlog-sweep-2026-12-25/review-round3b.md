## Checklist read

- The round's own checklist folder was incomplete: its index was empty and `code-check.md`, and the -r, -shell and -spatial files, were missing. The index and `code-check.md` were read from round 2's folder instead (round 1's `code-check.md` is byte-identical to it, and round 2's `code-check-python.md` is byte-identical to this round's).
- code-check-python.md: in full (9 headings).
- code-check.md: the prose of all 14 headings under Mechanisms (table rows skipped); the other headings not read.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: no section read; the diff holds no R, no shell script and no spatial code.

index, diff and changed files read from file (the index from round 2's folder)

## Findings

- **[severity: bug]** planning/backlog.md:1173-1176 (the same claim in planning/active/backlog_pass.py:70-74 and in the bodies of #491 and #303, sentences 122, 123 and 139 below) — "the first evidence build made with that release or a later one deals the coho rearing groups into other folds" is false. `knw_tune_score()` keeps only groups with both outcomes (`.tune_modelled()`, R/tune_score.R:119 and 222) before it deals the folds, and no FDIS visit in the Nazko caught coho, so the group is dropped and never dealt a fold. Measured on the published evidence (its md5s are the coho summary's), with the Nazko put in range: the population goes from 6,184 visits in 92 groups to 6,235 in 93, as #520 says, but the scorer keeps the same 63 groups and the same visits, the folds are identical on all five seeds (54 to 58), and the shipped scorer returns identical rules on a three-rule grid. The published folds in `data/tune/CO_rear_groups.csv` come back exactly from the 63. The curve makes the same cut (R/tune_curve.R:95). The claim comes from #520's own "Why the pick can move", which was measured by calling the fold function on the whole population, past that cut (44 of the shared groups do change fold there); the pass repeated it into three more places. A session on #303 or #491 would hunt for, or credit, a move in the pick that the wider range cannot make by itself. Say that the range adds graded km in the Nazko and cannot move the pick or its folds while no visit there caught coho, correct #520's section, and put to the owner whether #520 is answered now.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: bug]** planning/backlog.md:2149 and 2153 (the same text at planning/active/backlog_pass.py:95 and 99, planning/active/task_plan.md:155-156, and #529's gate, sentence 102 below) — the reason given for closing #482, "what they wait on is outside this repository", is false for at least four of the 13 groups.
  - In three of the ten groups held by citations, one copy is cited only by this repository, so changing the key here would leave every document citing one key: `PJKEP8P6` (research/kokanee_sockeye.md:53, vignettes/planning-method.Rmd:116 and its bibliography) beside `9CKC9KTU`; `DSV49VIG` (research/coho_overwintering.md, coho_rearing.md and coho_smolts.md) beside `YYK6JRBL`; and `87KUWYF3` (rows of data/literature_evidence.csv) beside `4ICU2XDB`. Read by exact key in the local checkouts; move 67's archived round 4 reads the organisation-wide search the same way for all three.
  - The group `8YL29334;ZBQX4NDZ` waits on no document at all, only on a note. `0275`'s `merge-items` moves any child of the other copy that the row names, a note included: its check reads `parentItem` alone. Run offline with the network stubbed, a row naming the note moved it to the kept record and then trashed the other; a row not naming it left the note behind. `0275`'s header speaks only of attachments, so try it as a dry run first.
  - The owner would be recommended to close #482 on a reason that hides four groups this repository could settle. Round 1 passed this sentence because this repository cites at most one key of each group; that is true, and it is why these can be settled here. Say which groups can be settled here, and give "outside this repository" as the reason for the others that citations hold; the two with different EcoCat report ids wait on nothing, by move 67's rule.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** #529, "Three records in those are cited by no document" (sentence 91 below; the same at planning/active/task_plan.md:141) — "those" is the 13 groups, and the count is of the ten that citations hold, as planning/backlog.md:2148 says. In the other three groups, `WMPP6SK2`, `7W87XRIH`, `9GHT7ZEA`, `RU5B223S`, `8YL29334` and `ZBQX4NDZ` are cited by no document either (local checkouts: only data tables name them). The issue and the backlog therefore disagree, and the issue hides that the note group has no citation holding it. Write "Three records in the ten that citations hold".
  - **Rule:** code-check.md "One fact derived twice"

## Enumeration

| n | verdict | source read |
|---|---|---|
| 78 | holds | the aim, no more than #521's and #482's plans; `data-raw/zotero_duplicate_groups.py` reads a shared work as a lead, as said |
| 79 | holds | `--detail`: 14 of the 67 groups pair a copy with a PDF and one without; 3 of the copies without are cited in report documents (local checkouts); no record of the 67 is in a store's build collections |
| 80 | holds | planning/backlog.md:388 |
| 81 | holds | planning/backlog.md, "How to use this file"; row 73 holds one batch |
| 82 | holds | planning/backlog.md:388, waits `—`; the move-order parser lists it free |
| 83 | holds | the same rule in planning/backlog.md, "How to use this file" |
| 84 | no claim | heading; batch 92 is move 73's in planning/backlog.md:388 |
| 85 | no claim | heading, as planning/backlog.md "### 92." |
| 86 | holds | #521's plan (search, read, triage rerun) and #482's; the three records of #482 are in #521 |
| 87 | holds | #521 body |
| 88 | holds | listing script rerun: 83 groups of 178, 16 in scope; `--detail`: 67 groups, 141 records out of scope, none with a verdict row |
| 89 | holds | `data/zotero_duplicate_groups.csv`: 39 rows; #482, "Where it came out" |
| 90 | holds | `data/zotero_duplicate_groups.csv`: 13 `left` rows, every record live in `--detail` (the 3 `different` groups are other works) |
| 91 | wrong | third finding; `data/zotero_duplicate_groups.csv` and an exact-key search of the local checkouts |
| 92 | holds | `data/zotero_duplicate_groups.csv`; `do_merge_items()` and `do_patch()` in `scripts/0275-zotero-attachments-tidy.py`; `--detail`: no PDF in `TV74532E`'s group, a stored PDF in the other two |
| 93 | holds | `--detail`: no store on any of the 141 records |
| 94 | holds | #521, "Three records to look at with them"; `--detail` |
| 95 | holds | `--detail`: both in `fraser` |
| 96 | no claim | instruction; stores are updated by `0150 ACTION=update` and pushed, `scripts/README.md` |
| 97 | holds | `--detail`: 18, of which 7 hold no attachment |
| 98 | holds | `do_merge_items()` run offline refuses; `scripts/README.md:789-791`; `data/zotero_attachment_verdicts.csv` lines 227-228, 233-234, 236-237 |
| 99 | holds | `do_patch()` compares only the fields it sets; `--detail`: saved web pages and notes are what the 18 hold |
| 100 | holds | `--detail`: 11 groups; a merge row leaves a note behind unless the row names it (second finding) |
| 101 | holds | #521's plan; the files of PR #522; the item keys of the 67 stand only in the verdicts and triage tables. If the second finding's groups are settled here, `data/literature_evidence.csv`, the research files and the planning-method article join it |
| 102 | wrong | second finding; `data/zotero_duplicate_groups.csv`, `git grep` of the keys here, move 67's archived `review-round4.md` |
| 103 | no claim | table heading |
| 104 | no claim | table rule |
| 105 | holds | #521 title, open |
| 106 | holds | #482 title, open |
| 107 | holds | the research-file check's own header (3,000 words) |
| 108 | holds | the research-file check, run: flagged on words |
| 109 | holds | the research-file check, run: 3,472 words, limit 3,000 |
| 110 | holds | the check on each past version: 3,713 before #431, 2,980 after it (closed 2026-12-18), 3,031 after #219, 3,472 after #499 and #277 |
| 111 | no claim | instruction; dates and issues are in the file as it presumes |
| 112 | holds | `CLAUDE.md:551`, `scripts/0230-fdis-load.R:59`, `research/habitat_thresholds_tuned.md:171` ("Placement"); `research/discharge_resolution.md:54` ("The site span"); no other heading is cited by name |
| 113 | holds | #322 and #491 bodies, both open; of the other open issues that name the file, none adds to it |
| 114 | holds | planning/backlog.md:296-298; not placed in this pass |
| 115 | holds | planning/backlog.md:388 and batch 92 |
| 116 | holds | #482, "Where it came out"; #529's gate |
| 117 | holds | #162, open; planning/backlog.md:380 |
| 118 | holds | PRs #518 (#496), #525 (#512) and #502 (#474), all merged; #491, "The FDIS build it reads" |
| 119 | holds | planning/backlog.md:364, waits 65 |
| 120 | holds | planning/backlog.md:380; link's move for the province-wide builds still waiting in its backlog, #162 open |
| 121 | holds | planning/backlog.md:1135-1137 |
| 122 | wrong | first finding; `R/tune_score.R:119, 222-240`, `R/tune_run.R:316`, `scripts/0310-evidence-build.R:231-259`, and the run on the published evidence. The release does mark coho present in the Nazko (link v0.116.0) |
| 123 | wrong | first finding: the wider range alone moves neither the folds nor the pick |
| 124 | holds | #303 and #520 say the same |
| 125 | holds | #520 title, open |
| 126 | holds | #491's table and batch 46; its reason is the first finding's |
| 127 | holds | #303, third box |
| 128 | holds | #506 (closed), #491, #303 |
| 129 | holds | planning/backlog.md:388 |
| 130 | holds | PR #522; planning/archive/2026-12-issue-511-central-zotero-library/README.md |
| 131 | holds | the sentences that follow it, below |
| 132 | holds | `data/zotero_duplicate_groups.csv` rows of the three groups; move 67's archived `review-round4.md`; local checkouts: a bibliography file each and no document |
| 133 | holds | `--detail`: `9CKC9KTU`, `PJKEP8P6` and `DSV49VIG` hold stored PDFs, so `merge-items` accepts |
| 134 | holds | `--detail`: one saved web page in the group, no PDF; `scripts/README.md:789-791`; the verdicts lines of row 98 |
| 135 | holds | `do_merge_items()`, `do_patch()`; `data/zotero_library_triage.csv` names records of the 67 on 46 lines |
| 136 | holds | planning/backlog.md:389 |
| 137 | holds | planning/backlog.md:389, waits `—`; the parser lists it free |
| 138 | holds | `data-raw/segment_low_flow_flag.R:228`; wet v0.15.0 notes; the function at v0.14.1 returns no `area_source` (it would still read the mended `log_area`) |
| 139 | wrong | first finding |
| 140 | holds | #520 says it closes there |
| 141 | holds | each issue exists and is about this work |

64 rows: 53 holds, 5 wrong, 6 no claim.
