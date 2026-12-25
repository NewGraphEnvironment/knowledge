Round 5 of the branch review: every sentence round 4's fix wrote or changed, the present bodies of #529 and #482, and the whole of batch 92 (section, Order row, Moves row), read as the session that plans move 73 would.

## Checklist read

- code-check-python.md: in full (9 headings).
- code-check.md: the prose of all 14 headings under Mechanisms (table rows skipped), and "Documentation Staleness"; the other headings not read.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: no section read; the fix holds no R, shell or spatial code.

index: its Python part only; the round 4 fix diff read in full from file; of the changed files, batch 92 and its rows in planning/backlog.md, the move 73 parts of task_plan.md, and review-round4.md read from file.

## Clean

No issues found.

## Enumeration

"Groups run" is the listing script and its `--detail`, rerun this round: 83 groups of 178 records, 16 in scope and all settled, 67 out of scope holding 141 records, 18 of them with no PDF, 11 with a note, no record of the 67 in any store.
"Key search" is each citation key searched exactly in this tree, in every local checkout of the other repositories, and by code search of the organisation.

### What round 4's fix wrote or changed (planning/backlog.md, planning/active/task_plan.md)

| n | sentence | verdict | source read |
|---|---|---|---|
| 1 | the 67 touch no store, and the rest of this work can (task_plan.md "Why here, 92"; backlog.md; #529) | holds | groups run. The rest: `5F63ZQUX` and `3H7AW369` in `fraser`; `PJKEP8P6` in 2 stores, `DSV49VIG` in 4, the `87KUWYF3` pair in 3 |
| 2 | #521 merges `GGQI5PI7` and `JQ79N33U`, and `TV74532E`, whose group holds no stored PDF, by `patch` rows | holds | #521's body; groups run: no record of that group holds a PDF; `scripts/README.md` 791 to 792. For the other two, a record of the group holds a PDF |
| 3 | four of the 13 can be settled here, the plan deciding which copy stays | holds | 13 `left` rows in `data/zotero_duplicate_groups.csv`; each of the four can lose a copy with edits in this repository alone |
| 4 | the keys of `PJKEP8P6`, `DSV49VIG` and `87KUWYF3` are cited only by this repository | holds | key search. Code search finds the first two in this repository alone. Its one hit elsewhere for the third is the longer key of `4ICU2XDB`. The local checkouts add only bibliography files that no document there cites, and one app bundle that embeds such a file; by #521's rule those are not citations |
| 5 | code search of 2026-12-25, default branches only | holds | run again today, the same result |
| 6 | `8YL29334;ZBQX4NDZ` is held only by its note | holds | the verdict table's reason; groups run: one note, on `ZBQX4NDZ`; no document cites either key |
| 7 | the other nine stay for the reasons in the verdict table | holds | seven citation groups and two with different report ids; 4 + 9 = 13 |
| 8 | the plan says which stores it updates and pushes, with the key map and corpus tags where that is `fraser` | holds | `data/zotero_key_map.csv` lists `5F63ZQUX` and `3H7AW369`; both files are in Touches |
| 9 | Touches: where a cited key changes or a listed copy goes, eleven files | holds | key search: the keys of `PJKEP8P6`, `DSV49VIG`, `87KUWYF3` and `4ICU2XDB` stand in exactly these eleven files outside planning, logs and the verdict table; `data/habitat_modelling_members.csv` holds `4ICU2XDB`'s. All 22 paths exist. For the note group, `data/peace_members.csv` would change only if the copy `peace` reads were the one to go; the verdict table has the other going, and no open move names that file |
| 10 | 18 hold no PDF, 11 hold a note, corrected at rounds 2 and 3 (task_plan.md) | holds | groups run |

### #529, whole body

| n | sentence | verdict | source read |
|---|---|---|---|
| 11 | if we do it: every group read and settled, one key per record where our documents allow | holds | the verdict table allows `left`; the nine stay |
| 12 | if we never do: no search store is affected | holds | leaving the records alone changes no store; it does not contradict 1 |
| 13 | how to start; waits on no move | holds | the move-order parser: move 73 free, no wait |
| 14 | a piece too large is filed as its own issue | no claim | instruction; matches backlog.md |
| 15 | one search, one read and one triage rerun serve both issues | holds | #521's plan |
| 16 | #521 holds the work: 67 groups of 141 records | holds | groups run |
| 17 | #482 is what is left of the 39 groups: 13 hold more than one record | holds | 39 verdict rows: 23 merge, 13 left, 3 different |
| 18 to 21 | the three merges; the four; the nine; the stores | holds | as 2, 3 to 6, 7, 1 |
| 22 | 18 of the 67 hold no PDF; `merge-items` refuses those, `patch` rows merge them | holds | groups run; `do_merge_items()` in `0275`; `scripts/README.md` 791 |
| 23 | as move 67 did for three groups | holds | `data/zotero_attachment_verdicts.csv`: 3 of the 23 merged groups have `patch` rows only |
| 24 | `patch` rows check nothing, so read what only the copy to go holds | holds | `do_patch()` against the PDF check in `do_merge_items()` |
| 25 | 11 hold a note, which `merge-items` leaves behind unless named | holds | `do_merge_items()` moves only the named attachments, and tests `parentItem` alone |
| 26 | Touches | holds | as 9; equal to backlog.md's and the plan's, compared by script |
| 27 | to decide at the plan gate | holds | #511: answer 3 is b, and its archived plan reads "no, go ahead unattended"; the four and the nine as 3 and 7 |
| 28 | members | holds | titles of #521 and #482 |

### #482, whole body

| n | sentence | verdict | source read |
|---|---|---|---|
| 29 | if we do it, if we never do | no claim | unchanged purpose text |
| 30 | in move 73 (#529), with #521 | holds | #529's members; the Moves row |
| 31 | what is left here is the 13 groups that still hold more than one record | holds | 13 `left` rows; the sentence no longer carries a gate of its own, so it agrees with #529 |
| 32 | what the triage of #313 found; three ticked tasks | no claim | history, not changed by the pass |
| 33 | 106 groups of 225; 23 merged, 13 left (ten, two, one), 3 different | holds | verdict table; `research/zotero_libraries.md` 138 to 140 |
| 34 | the other 67 are #521 | holds | groups run |

### Batch 92 in planning/backlog.md, the rest

| n | sentence | verdict | source read |
|---|---|---|---|
| 35 | Moves row 73 | holds | parser: open, lane W, free; two issues |
| 36 | Order row 92, with its gate | holds | the same gate as #529 and the section |
| 37 | heading; carried by move 73, #529 | holds | #529 open |
| 38 | #521, filed 2026-12-24, split from #482: 67 groups, 141 records, no verdict | holds | #521's creation date and body; groups run |
| 39 | search, read, write the verdict, merge, point the triage, widen the script | holds | #521's plan, task by task |
| 40 | move 67's rules for leaving a group | holds | #521's third task; the verdict table |
| 41 | 18 with no PDF, `patch` rows, 11 with a note | holds | as 22 to 25 |
| 42 | #482, left open by PR #522: own tasks done, 13 of 39 left, ten, two and one | holds | #482's ticks; PR #522 merged; the reasons the verdict table records |
| 43 | the changed middle of the section | holds | as 1 to 8. After the cuts each sentence still has what it refers to: "those four" is the four just named, "the 13" the count before it |
| 44 | more than one pull request's work: carry the first piece, file the rest | no claim | instruction; matches #529 |
| 45 | gate | holds | as 27 |
| 46 | members | holds | as 28 |
| 47 | Touches | holds | as 9 and 26 |

47 rows (18 to 21 share one line): 43 hold, 0 wrong, 4 make no claim (14, 29, 32, 44).

**Copies.** #529's "Why here" text equals the plan's draft, and the three Touches lists are equal, both by script. The removed wording ("side items can", "frees it", "Three records in the ten") stands in none of planning/backlog.md, task_plan.md, backlog_pass.py, findings.md, progress.md, #529, #482 or #521. #521 names its three uncited records without a count and agrees. `backlog_pass.py`, rerun on the file at e0c57f43 with 529, writes planning/backlog.md byte for byte.
