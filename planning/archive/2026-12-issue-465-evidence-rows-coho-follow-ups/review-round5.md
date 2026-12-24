## Checklist read

The merge commit ee7f3646 (parents cdf3fa98, the branch, and 4354c71d, origin/main at v0.20.2), with its
remerge diff (`resolution.diff`), and at HEAD: NEWS.md's top sections and every `# knowledge` heading,
DESCRIPTION's `Version`, and CITATION.cff's `version` and `date-released`. Conventions applied:
r-packages.md ("Releasing"), code-check.md ("A shared working tree, and what generators leave in it").

Checks run:

- Remerge diff: the hand resolution removed the three conflict markers, kept the branch's
  `# knowledge (development version)` heading and bullet, and placed main's `# knowledge 0.20.2` section
  below it; nothing else differs from git's own merge.
- NEWS.md at HEAD: the development heading is line 1, the branch's bullet sits under it and above
  `# knowledge 0.20.2` (line 5) and every older release; 0.20.2's heading and bullet are byte-identical
  to origin/main's; no conflict marker in NEWS.md, DESCRIPTION or CITATION.cff; no duplicated
  `# knowledge` heading (one development heading).
- `git diff origin/main HEAD -- NEWS.md DESCRIPTION CITATION.cff`: only NEWS.md's four added lines (the
  heading, the bullet and two blank lines). DESCRIPTION reads `Version: 0.20.2` and CITATION.cff
  `version: 0.20.2` with main's release date, both main's.
- No lost lines: every file the branch changed since the merge base (6bffe6fd), bar NEWS.md, is
  byte-identical at HEAD to the branch tip, and every file main changed since the merge base, bar
  NEWS.md, is byte-identical at HEAD to origin/main; no file but NEWS.md was changed by both sides.
  `git diff mergebase cdf3fa98 --stat` equals `git diff origin/main HEAD --stat` (31 files, 3561+/124-),
  and `git diff mergebase origin/main --stat` equals `git diff cdf3fa98 HEAD --stat` (25 files,
  918+/96-).

## Clean
No issues found.
