# Code-check round 6 (#354): the #339 closure

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms` (tables and evidence blocks skipped); no other
  heading read (the diff is markdown and GitHub text, no code).
- code-check-shell.md: "`gh` CLI", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`",
  "Reading a file line-by-line drops the last line without a trailing newline", "`grep -c` prints the count AND exits 1
  when it is zero"; the other headings not read (no shell code in the diff).
- code-check-r.md: no heading read (no R in the diff).
- code-check-spatial.md: no heading read (nothing spatial in the diff).

Index, diff and changed files read from file.

Sources, all taken 2026-12-05 UTC: `origin/main` 3f725956 (fetched this round); the parser (`list`, `next`, `lanes`,
`prwaits`, `unplaced`) on the branch file at d0b08814; `data/archive_index.csv` on `origin/main`;
`inst/vignette-data/method.rds`'s `meta$md5_local`; `gh` reads of #339 (body and comments), #219, #301 (body and its
edit history), #177, #345, #357, #358, #359, #354 and #132; `umbrella.sh next` and `members` on #301 (read-only).

## What holds

| check | result |
|---|---|
| parser on the branch file | `list`, `next` (`/planning-init #307`), `lanes` (three FREE, no CLASH, no UNKNOWN), `prwaits` (empty) all rc 0 |
| `unplaced` with the 88-issue `## Frozen set` minus #354 | prints nothing, rc 0 |
| positive control | with the new `## Closed and transferred` line removed, `unplaced` prints #339: the closed entry is what now places it |
| #339 elsewhere in `planning/backlog.md` | only lines 66 and 70 (earlier passes' provenance), 81 (the new closure wording) and 943 (the closed entry); none names it open or on a track |
| batch 46 | the dropped clause was the only mention; #177's batch 46 section never named #339 |
| #339 in other bodies | #177, #345, #357, #358, #359, #354 and #132 name it nowhere |
| batch `20261129T005822Z-df34a038` stores `fdis_sites.csv` at `081ef5be…` as evidence build `cf4f0020…` | `data/archive_index.csv`: holds; the seven earlier batches all `2de46c60…` |
| the methodology bundle pins `081ef5be…` | `method.rds` `meta$md5_local`: holds |
| #219 records a fresh `PULL=TRUE` restore at `15a08d58` (2026-12-04) that gave `081ef5be…` | #219's v3 task, its "Blocked (2026-12-04)" note: holds |
| v3 to carry `081ef5be…` (Al, 2026-12-02); the v3 upload still owed | #219's decisions and its unticked v3 task: holds |
| "a new build, not a replacement inside the old one" | new `evidence_id` `cf4f0020…` beside the old: holds |

## Findings

- **[severity: fragile]** #301's body, `## Members`, the #339 row (the round-6 edit at 07:16 UTC) — The piece cell now
  says every ask is met and #339 closes with this pass's PR, but its `waits on` cell still reads "#219's
  `knowledge/fdis/v3` upload". #339's closing comment says the opposite of that cell: the v3 order "no longer changes
  anything". The sentence under the table, "Rows 1 and 2 do not wait on each other", also contradicts it, since row 1
  is #219 and row 2 is #339. That sentence predates the pass: #339 was inserted as row 2 on 2026-12-04, and every
  revision since keeps both. But this round's rewording kept the cell. A reader of the track umbrella sees a closed
  member that still waits on an open upload. Fix: set the cell to `-`, as #276's done row has.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** #339's own body, `## Problem`, the "Status at the 2026-12-04 backlog pass" paragraph — It
  still ends "it stays open on the owner's word to close it". Once the PR merges, the closed issue's body says it stays
  open, and its three Proposed tasks stay unticked. The comment is the closure record, but the body is what a reader
  takes as the spec. Fix: change that sentence to say the issue closes with the pass's PR on the owner's word
  (2026-12-05), or tick the tasks as the comment settles them.
  - **Rule:** none

- **[severity: fragile]** #219's body, outside the diff and not written by this pass, but it is the source #339's
  closing comment and `planning/backlog.md:943` cite — In two places #219 still describes the state #339 was filed
  against. The decision line on `fdis_sites.csv` says the run archive still holds the old copy, so a `0336 PULL=TRUE`
  restore brings back `2de46c60…` until the archive takes the new one. The `PUBLISH=TRUE 0299` task says the
  `fdis_sites.csv` to use is not the archived one and should be copied in by hand. Both contradict the same body's
  "Blocked (2026-12-04)" note and `data/archive_index.csv`'s batch of 2026-11-29. Someone who follows the closing
  comment to #219 finds both sides of the claim the closure rests on. Fix (the owner's, since #219 is outside the pass):
  bring the two lines in line with the Blocked note. The same task's host reference, reported in rounds 3 and 4, is
  still there.
  - **Rule:** code-check.md "Written data outlives the fix"

## Notes (not findings)

- `planning/active/review-verdict.md` records `reviewed: 9551dae9…`, but d0b08814 edits `planning/backlog.md`
  after that. So `task_plan.md`'s ticks for "`/code-check` after the last edit" and "`/code-check` clean" run ahead of
  the record until this round's result is folded in and the verdict is rewritten at the new HEAD.
- No PR is open yet, so this round could not check the plan's "the PR body closes it beside #354". When it opens, read
  `closingIssuesReferences` for #339 and #354 rather than grepping the body.
