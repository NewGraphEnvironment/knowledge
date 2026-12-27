# Review round 3 (#301)

## Checklist read

- `code-check-python.md`: in full
- `code-check.md`: the prose of the 14 sections under "Mechanisms", and "Documentation Staleness", "A link to a
  repo-hosted artifact must be *tracked*, not merely present" and ""Public bucket" ≠ listable: GetObject vs ListBucket";
  22 headings not read
- `code-check-shell.md`: "`gh` CLI", "A verification command can be shadowed by a shell function or alias", "A failed
  `git fetch` leaves the comparison you make next reading stale refs" and "`gh api` prints an HTTP error's body on stdout
  and exits 1, ignoring `--jq`"; 74 not read
- `code-check-spatial.md`: "tippecanoe stamps its command line into the file and tiles past an input it cannot open"; 102
  not read
- `code-check-r.md`: none, since the diff has no R; 139 not read
- index, diff and changed files read from file

## Clean

No issues found.

## Checked

Round 1's mechanism, named: a fact copied from one clock, table or population into text that uses another. Each place the
changed text carries such a fact, against its source:

- **Dates, all in UTC.** #302 closed 2026-12-27T00:42:30Z by PR #538, merged a second earlier. The dates in the other
  closed rows agree with GitHub in UTC: #219 12-24, #339 12-05, #365 12-18, and link's four 12-05, 12-26, 12-01 and
  (its first tiles piece) 12-01. The owner's answer "of 2026-12-26" was written into the issue at 2026-12-26T01:59Z, so it
  is UTC too. The backlog sentence's build merged 2026-12-26T16:22Z, and the grades were run and uploaded after that and
  before 19:45Z the same day, when the issue first gave their count.
- **Counts.** 902,391 rows and 58,816 km are the run log's, and `research/review_grades.md`'s and link's GeoParquet
  issue's where they give them.
- **States.** Of this repo's members only #303 is open; of link's, the GeoParquet and the province-wide build. link's
  GeoParquet has no comment and no assignee, and link has no open pull request.
- **Words taken from another table.** The four status words and the three answers for what link draws are those of link's
  GeoParquet issue and of `research/review_grades.md`. link's current tile contract is its second version; it has no column
  for them and says a change of columns is a new version. The change tiles have a contract of their own.
- **References.** The Members table's reader gives link's GeoParquet as next and lists the new row directly after it, as one
  naming no issue. By the reader's code its waits-on cell reads as that issue merged. The backlog says the same.
- **The notes against what was done.** The live issue equals the copy given for review. It differs from the copy before the
  edit in the #302 row, the new row, the tiles entry and the blank lines at the end. The edit history has two edits today:
  the first carried 2026-12-26, the second corrected it and dropped the blank lines, as `progress.md` says. Its sentence on
  what changed, which an earlier round's fix reworded, is true of the live body. The issue text in `findings.md` equals the
  body before the edit. The commits hold what the notes say, and `main` has not moved past the branch.
- **Private text.** The public sweep's `tree` gives the three known hits in `.gitleaks.toml` and `commits` none. Home paths
  were searched for in the plan, the findings and the reviews, with none found.
