## Checklist read

- code-check-python.md: in full (9 headings).
- code-check.md: the prose of all 14 headings under Mechanisms (table rows and evidence blocks skipped), and "Documentation Staleness"; 24 headings not read.
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "A failed `git fetch` leaves the comparison you make next reading stale refs" (in part), "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`"; the others not read.
- code-check-r.md: none read; the diff holds no R.
- code-check-spatial.md: none read; the diff holds no spatial code.

index, diff and changed files read from file

## Findings

- **[severity: bug]** planning/backlog.md:2143-2144 and 2148 (the same text in planning/active/backlog_pass.py's batch 92, planning/active/task_plan.md's "Why here, 92" and umbrella draft, and the bodies of #529 and #521) — The batch gives the plan two choices for a group with no stored PDF: leave it with that reason, or "give `0275` a checked path". `0275` already has the path, and it is documented and used. scripts/README.md:789-791 says "A pair with no PDF on either item is merged by `patch` rows (the kept item's `collections` and `relations`, then `{"deleted": 1}` on each duplicate, #357)". Move 67 decided the same for #482 ("A pair where neither holds a PDF is merged by `patch` rows, since `merge-items` refuses it", its archived task_plan.md:41) and merged three such groups that way: data/zotero_attachment_verdicts.csv:227-228, 233-234 and 236-237, whose reasons read "so merge-items refuses". Only the `merge-items` action refuses, not `0275`. A session following batch 92 would leave up to 19 groups unmerged for a reason that does not hold (the 18, and `TV74532E`'s), or write code the script does not need, and #482's recommended close would record that reason. `TV74532E` is the plainest case: it holds no attachment, no note and no collection, so `patch` rows trash it and lose nothing. This hits earlier change 1: round 1 read only `do_merge_items()`, and its remedy ("the same choice as the 18") carried the false choice to `TV74532E` and into #521. Say that `merge-items` refuses these and that `patch` rows merge them, as move 67 did. The plan still has to check what only the trashed copy holds: in the 18, some groups have a saved web page on one record, or on each, and some have notes, and `patch` rows check neither.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "One fact derived twice"

## Checked and holding

- Earlier change 2 (the water balance's flow): agrees with `research/segment_low_flow.md`, wet 0.15.0's release text and wet#374, which is open. #527's body opens the same point with "the published flow" and names the water balance's flow in the same sentence, so it does not contradict the file.
- Earlier change 3 (#303's task): #303, #491, #520 and batch 46 now agree on which pick report closes #520.
- `backlog_pass.py`, rerun on origin/main's file with 529, writes planning/backlog.md byte for byte.
- Zotero counts, from a rerun of the listing script and its detail: 2,563 live records; 83 groups of 178; 16 in scope, all settled; 67 groups of 141 with no verdict; 18 with no PDF, 7 with no attachment, 11 with a note. The 13 left groups split ten, two and one, and `5F63ZQUX` and `3H7AW369` are both in `fraser`. `JQ79N33U` holds no attachment, and `GGQI5PI7` holds one PDF.
- Batch 93: the five segments' areas, the 0 km of changed outcome, the version guard, the script's block and note, the gauge table reading no segment area, and the three descriptions on its Touches line match the script, its last log and the write-up. The catchment manifest reads built 2026-12-25 and the monthly flows' 2026-12-05.
- Batch 46: link 0.116.0 marks coho present in the Nazko, and `0310` reads the installed link's `default` overrides.
- The 18 issues in the new closed bullets are closed as completed, and each named pull request is merged and closes them; #482 stays open under PR #522.
- No pull request is open. #531, filed after the frozen list, is the only open issue beyond the 57, #529 and #530, so it is left for the next pass.
- The move-order parser lists moves 73 and 74 as open and free, with the one new clash between them that the plan names.
- Private text: the public sweep's tree and commits modes report no hits in the repository's own text.
