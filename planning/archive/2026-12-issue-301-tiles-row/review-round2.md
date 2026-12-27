# Review round 2 (#301)

## Checklist read

This round's prepared inputs were incomplete: the index was empty, and the diff, the changed files, both copies of the
issue and four of the five checklists were missing, still so at the end. Used instead: the branch's diff against
`origin/main` at `d53eda16` and the files in the checkout; the issue body live on GitHub, and its body before the edit
from its edit history; and the index and checklists prepared for round 1.

- `code-check-python.md`: in full, this round's copy
- `code-check.md`: the prose of the 14 sections under "Mechanisms", and "Documentation Staleness", "A link to a
  repo-hosted artifact must be *tracked*, not merely present" and ""Public bucket" ≠ listable: GetObject vs ListBucket"
  (round 1's copy); 22 headings not read
- `code-check-shell.md`: "`gh` CLI", "A verification command can be shadowed by a shell function or alias", "A failed
  `git fetch` leaves the comparison you make next reading stale refs" and "`gh api` prints an HTTP error's body on stdout
  and exits 1, ignoring `--jq`" (round 1's copy); 74 not read
- `code-check-spatial.md`: "tippecanoe stamps its command line into the file and tiles past an input it cannot open" and
  "Test HTTP range support by a 206, not by `Accept-Ranges`" (round 1's copy); 101 not read
- `code-check-r.md`: none, since the diff has no R; 139 not read
- index (headings only), diff and changed files read, but not from this round's prepared files, as said above

## Clean

No issues found.

## Checked

- **The tiles row, for whoever files it:** the reader of the Members table lists it directly after link's GeoParquet, as a
  row naming no issue, and next is still link's GeoParquet. By the reader's code, once that issue closes as completed the
  row is reported as one to file. Replacing its first cell with the number, as the row says, leaves one row: the attach
  step labels an issue already in the table and adds nothing.
- **The tiles entry, for whoever builds it:** its status words and its three answers for what link draws are those of
  link's GeoParquet issue, of #302 and of `research/review_grades.md`. link's current tile contract has no column for a
  grade, a status or what is drawn, and says a change of columns is a new version; the change tiles have a contract of
  their own. The limits it points to are there.
- **Contradictions elsewhere:** none found in the rest of the issue body, `planning/backlog.md`,
  `research/review_grades.md` or the 0326 entry of `scripts/README.md`. The row for link's first tiles piece, which sends
  the reader to "To file when reached", still holds.
- **The date round 1 changed:** 2026-12-27 now stands in the issue's row and in the plan. GitHub closed #302 at
  2026-12-27T00:42:30Z, and the closing dates in the other rows are UTC too.
- **The issue edit:** the #302 row, the new row, the tiles entry, and blank lines at the end.
- **The notes:** round 1's correction is in its commit as described, `main` has not moved past the branch, and the earlier
  branch the plan names is PR #538's.
- **Private text:** the public sweep's `tree` gives the three known hits in `.gitleaks.toml` and `commits` none. Home paths
  and host names were searched for in the plan, the findings and the two reviews, with none found.
