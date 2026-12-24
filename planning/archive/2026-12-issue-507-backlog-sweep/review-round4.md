# Review round 4: the merge of `origin/main` (678c09c7) into the branch (merge commit e9e40848)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (all fourteen), table rows skipped. None of the
  `## Rules that stand alone`, Security or Spreadsheets headings names a tool, shape or pattern this diff uses; not
  read (26 headings).
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's" and "Git plumbing
  calls whose default answers a different question"; the other headings not read (about 100).
- `code-check-r.md`: no heading names a tool or shape this diff uses (a Markdown table resolved by hand); none read.
- `code-check-spatial.md`: likewise; none read.

## What was checked

1. Inputs: the given branch-side and main-side diffs match `git diff <merge-base 12f0bc26> 47d79057` and
   `git diff 12f0bc26 678c09c7` on `planning/backlog.md` byte for byte, and the "changed" file is `HEAD`'s
   `planning/backlog.md` (after its one header line).
2. Nothing lost from either side (the remainder compare from "A proxy is not the property"): main's diff applied to the
   branch tip's file applies four of five hunks and rejects only the conflicted one; putting main's two ticked rows 63
   and 64 in place of the branch's open ones gives a file identical to `HEAD`'s. So `HEAD` is exactly the branch's
   file plus every change main made: row 55 ticked (it merged without conflict), rows 63 and 64 ticked with their PR
   links, and the three "Carried by move" lines of sections 74, 82 and 83 ticked with their links. The branch's own
   changes all survive: row 65's dependencies read `68, 69`, and rows 66 to 71 and every new section and header are
   present.
3. No conflict markers: no line of `HEAD`'s file begins `<<<<<<<`, `=======` or `>>>>>>>`.
4. The table is well formed: 71 move rows, numbered 1 to 71 with none skipped or repeated, every row with the same 8
   column separators, and no issue number on two rows.
5. The rest of the tree: `git diff --stat 47d79057 HEAD` equals main's own change since the merge base, file for file
   and line for line, and `git diff --stat 678c09c7 HEAD` equals the branch's own change. The merge touched no other
   file.
6. Main's added lines checked against what the branch says (the merge paragraph of "A fix lands in one of two callers
   that share a harness"): the branch's prose that names moves 55, 63 and 64 says that their pull requests were open
   when the pass was made (the header's "Verified" line) or that whichever merged second brings `main` in. Both still
   read correctly now that they have merged. Row 66 depends on move 55, which is done, so its `open` state is correct.
7. Private text: the merge's resolution adds no line beyond those of its two parents. I searched the resolved region
   for home paths, host names and private repository names and found none.

## Clean

No issues found.

Index, diff and changed files read from file.
