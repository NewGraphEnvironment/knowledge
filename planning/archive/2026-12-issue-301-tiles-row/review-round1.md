# Review round 1 (#301)

## Checklist read

- `code-check-python.md`: in full
- `code-check.md`: the prose of the 14 sections under "Mechanisms", and "Documentation Staleness", "A link to a
  repo-hosted artifact must be *tracked*, not merely present" and "Public bucket ≠ listable: GetObject vs ListBucket";
  22 headings not read
- `code-check-shell.md`: "`gh` CLI", "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "A
  verification command can be shadowed by a shell function or alias", "A failed `git fetch` leaves the comparison you
  make next reading stale refs" and "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`"; 73
  not read
- `code-check-spatial.md`: "tippecanoe stamps its command line into the file and tiles past an input it cannot open";
  102 not read
- `code-check-r.md`: none, since the diff has no R; 139 not read
- index, diff and changed files read from file

## Findings

- **[severity: fragile]** issue #301, `## Members`, the row for #302 (body line 64), and
  `planning/active/task_plan.md:42` — the closing date is a day off the one GitHub records, and off the clock the rest
  of the table uses. The row now says "closed 2026-12-26 by PR #538". GitHub records the merge at 2026-12-27T00:42:29Z
  and the closing at 00:42:30Z. The plan picked the Vancouver date on purpose, but the row does not say so, and its
  neighbours are in UTC: #365's row says "closed 2026-12-18" for a closing at 2026-12-18T03:55:52Z (2026-12-17 in
  Vancouver), and the target-group build's row says "exported 2026-12-26" for an export at 2026-12-26T01:57Z
  (2026-12-25 in Vancouver). `agent-operations.md` keeps issue bodies in UTC. A reader who checks the date finds it
  wrong, and one who orders the rows by date mixes two clocks. Write 2026-12-27 in the row and correct the plan's line.
  `planning/backlog.md` gives no closing date, so it needs no change.
  - **Rule:** none

## Checked and found true

- **States on GitHub:** #219, #339, #365, #276 and #302 closed, #303 open; link's thresholds read, target-group build and
  first tiles piece closed; its GeoParquet and province-wide build open. link's GeoParquet has no comments, no assignee
  and no claim label, and link has no open pull request.
- **The Members table, run through its own reader:** next is link's GeoParquet; the new row reads as naming no issue,
  directly after it; its waits-on cell reads as that issue merged. Every other row reads as it did before the edit. The
  plan's claim that the province-wide build would otherwise come next holds.
- **The issue edit:** the live body equals the copy given for review. It differs from the earlier one in the #302 row, the
  new row, the tiles entry and one blank line at the end. The issue text in `findings.md` equals the earlier body byte
  for byte.
- **link's tile contracts:** the second version has no column for a grade, a status or what is drawn, and says a change of
  columns is a new version; the change tiles have a contract of their own.
- **The build:** the grades' manifest and link's published export both name run `20261226_011920-2e8703f0` at link
  `ec033c70`, and the export is dated 2026-12-26.
- **The two copies** of the order, in the issue and in the backlog, agree, and so do the notes.
- **The public sweep:** `tree` gives the three known hits in `.gitleaks.toml` (lines 28, 46 and 64), `commits` none, and
  move 75 is the one for them. Home paths, host names and private repository names were searched for in the planning
  files, with none found.
