# Review round 6 (#547): the merge resolution

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under "Mechanisms" (table rows skipped), "Documentation Staleness" and "Do not edit files a long test run is reading"; 23 headings not read.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "Git plumbing calls whose default answers a different question", "A verification command can be shadowed by a shell function or alias" and "A `git push` can land and still report failure, so confirm the ref rather than the exit code"; 75 headings not read.
- `code-check-r.md`: no section; 142 headings not read (the merge changes no R).
- `code-check-spatial.md`: no section; 103 headings not read (the merge changes no spatial code).
- index, diff and changed files read from file.

## Clean

No issues found.

What was checked, on merge commit 7c49e355 (parents 63d4905f and eded3658, merge base f94b6cc4):

- **NEWS.md against the base:** the merged file is four added lines (the development heading, a blank, the #547 bullet, a blank) and then the base's file, byte for byte. Against the branch it adds only the `# knowledge 0.24.2` section. Headings run development, 0.24.2, 0.24.1, 0.24.0; no heading or bullet is repeated, and there are no carriage returns.
- **Conflict markers:** none in any file either side changed.
- **Version:** `DESCRIPTION` and `CITATION.cff` are the base's blobs, at 0.24.2.
- **The automatic merge:** only NEWS.md and `research/README.md` changed on both sides. `research/README.md` holds both edits whole (the `habitat_literature.md` row from the branch, the `segment_low_flow.md` row from the base). Each file changed on one side only has that side's blob, and no file changed that neither side touched.
- **Meaning, base on branch:** the base changed the upper Bulkley low-flow tables, their script and their write-up, and the backlog's tick for #541. None of its added lines names bull trout, the baselines or the evidence table. The evidence table goes from 1,332 rows to 1,346, the bullet's 14. The branch's research log records quotes of `research/segment_low_flow.md` by line (23 to 27); the base's edit leaves those lines where they were.
- **Meaning, branch on base:** nothing the branch changed is read by the low-flow script or restated in its write-up. No current prose still gives the old evidence row count.
- **Tests on an export of the merge commit:** `test-tuning-report.R` (29 tests), `test-baselines-register.R` (12) and `test-checks-register.R` (6), none failed or skipped, so the generated bull trout page and its pinned md5s still match the merged tree.
- **Private text in the lines the merge brings to the branch:** searched for home paths, local addresses, ports, host names, local env files and password-manager references; none found.
