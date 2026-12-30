# Review round 6 (#557): the merge resolution

Commit reviewed: 2d68192c (parents 32f7cd92, the branch, and 57e74e6f, main at 0.24.3).

## Checklist read

- code-check-python.md: in full (the diff holds no Python).
- code-check-r.md: "`identical()` on two reader results tests the reader, not the file"; the other 141 headings not read, since the resolution touches no R.
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's" and "Git plumbing calls whose default answers a different question" (most of it; long output was cut); the other 77 not read.
- code-check-spatial.md: no heading read (103), since the resolution holds no spatial operation.
- code-check.md: the prose of the 14 H3s under Mechanisms, table rows and evidence blocks skipped, with "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it"; the other 23 headings not read.
- index, diff and changed files read from file

## Clean

No issues found.

What was checked:

- **`NEWS.md`.** Its first four lines are byte for byte the branch's, and everything after them is byte for byte main's whole file. No conflict marker is left, no version heading appears twice, and `git diff --check` is quiet.
- **The rest of the merge.** The two sides share one changed path, `NEWS.md`. The files that differ from main are exactly the branch's, and those that differ from the branch are exactly main's, so nothing was dropped or hand-edited elsewhere. Repeating the merge gives the same single conflict.
- **Pinned md5s.** All 87 tracked sources `method.rds` pins are present and match the merged tree. Main changed none of them. `method.rds`, its script and the articles do not read `data/literature_evidence.csv` or `inst/method/baselines.csv`, which main did change.
- **Cited evidence rows.** Main appended 14 rows (1,332 to 1,346) and moved none. Of the older rows it edited only the notes of seven, 98, 99, 116, 124, 482, 486 and 547, all bull trout's. No cutthroat row changed.
- **Meaning, main against the branch.** Main moves no threshold, pick, km or grade, so the branch's numbers and its "No published definition, km or grade changes" hold. The outcomes article's bull trout sentences rest on sources main did not reread, and nothing in the new rows contradicts them. No line main added speaks of the outcomes or methodology articles, or repeats the wording about cutthroat that the branch replaced.
- **Meaning, the branch against main.** The branch states no evidence row count, baseline or bull trout value that main moved.
- **The articles' guards.** Both articles were rendered from an export of the merged tree into a scratch folder. Every guard passed, and the rendered cutthroat sentences carry the numbers the `NEWS.md` bullet gives (109 of 317 visits, 8.49 %, limits of 4 and of 13 to 30 %, three visits between 20 and 25 %).
- **Earlier rounds' mechanism.** The merge changed no sentence of either article and no population behind one, so it reopens none of rounds 1 to 5.
- **Private text.** The resolution adds no home path, host name or private repository name.
- `CITATION.cff` reads 0.24.2 beside `DESCRIPTION`'s 0.24.3. That is main's state at 57e74e6f, the usual lag until its automatic update runs, not a fault of the merge.
