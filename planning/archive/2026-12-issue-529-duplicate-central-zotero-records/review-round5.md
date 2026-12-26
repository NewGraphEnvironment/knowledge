# Code-check round 5 (the merge resolution): commit 66b22cf3, 2026-12-26

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 headings under Mechanisms (table rows skipped), and "Documentation Staleness"; 24 other headings not read.
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "Git plumbing calls whose default answers a different question", "A failed `git fetch` leaves the comparison you make next reading stale refs"; 74 not read.
- code-check-r.md: no heading names anything this diff uses; 138 not read.
- code-check-spatial.md: no heading names anything this diff uses; 103 not read.

index, diff and changed files read from file

## Clean

No issues found.

- **Conflict markers:** a search of every tracked file at HEAD for the four marker shapes found none. The only lines opening with a run of `=` seen are ruled separators in an older planning archive. The index has no unmerged path and the tree is clean.
- **NEWS.md against origin/main:** NEWS.md at HEAD, less its first four lines, is byte-identical to origin/main's NEWS.md (19decca5), so the 0.23.1 section with its two bullets and every older section are unchanged and in order.
- **NEWS.md against 27c54293:** the first four lines (the development heading, its one bullet and the blank lines) are byte-identical to the branch's, and everything from the 0.23.0 heading down is byte-identical too. No bullet is lost, repeated, altered or under another heading. 681 lines = 677 on main + 4.
- **Headings against the release:** DESCRIPTION reads 0.23.1 on both origin/main and HEAD, and the tag v0.23.1 is behind origin/main's tip, so the unreleased bullet belongs above that section.
- **Other files of the merge:** `git show --remerge-diff --stat HEAD` names NEWS.md only. Each file that one side alone changed has that side's blob at HEAD. The files both sides changed are NEWS.md, research/README.md and scripts/README.md.
- **research/README.md and scripts/README.md:** a fresh three-way merge of each is conflict-free and byte-identical to HEAD. The two sides edited different entries (the Zotero libraries row and the segment low flow row; the duplicate-groups script and the low-flow script). The entries agree with the merged files they describe: the script stops below wet 0.15.0 and logs the main-flow-tree segments, the duplicates script has `--table` and `--detail`, and research/zotero_libraries.md gives 106 groups, all settled.
- **One side made false by the other:** none of the 146 Zotero item and citation keys parsed from this branch's added verdict rows as merged away or deleted appears in the lines origin/main added, and no line this branch added outside planning and logs names wet 0.14 or the replaced wording about the segments' upstream area.
- **Private text:** the hand resolution's lines hold no home path, local host or port, environment file, password variable or password-manager reference.
