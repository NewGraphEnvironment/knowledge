# Task: Older issue and PR text trips the public sweep, among false positives (#463)

`python3 -I data-raw/public_sweep.py github`, run 2026-12-18, exits 1. Its real hits sit on issues #4, #5, #62, #75,
#108 and #417 and PRs #9, #66, #78, #125, #215 and #418, among false positives where the project-name pattern matches
the backlog sweep's own branch name. Read each real hit against the repo's rule, and stop the pattern matching that
branch name, so a new hit stands out.

## Decided at the gate

No gate was held in the planning pane: these are the planning session's own calls (2026-12-21), mechanism rather than
the owner's forks. The Plan review's findings are folded in (`review-plan.md`).

- The false positive is fixed in the pattern (a lookahead on the project-name pattern's slug alternative), not by an
  allowance list: the pattern is matched along the whole line, so a real slug beside the branch name still matches.
- `github`, `commits` and `history` report every distinct match in an item, not the first per pattern. Today an item's
  second and later matches appear only after the first is edited, and each `github` run costs some hundreds of REST
  calls.
- Every hit that is not the sweep branch's name is real under the instructions file's rule and is reworded, the report
  repositories' names included (the rule bars project identifiers whatever the repository's visibility), and so are the
  lines the review found that no pattern matches.
- The R&D tracking cross-reference line in a PR body stays (the rule's one exception, which the sweep already exempts).
  A second mention of that issue elsewhere in a body is reworded.
- Whether an item is edited, has earlier versions deleted, or is recreated is the owner's (decision 1). With no answer
  the items are edited in place and nothing is deleted.

Answered at the plan gate, 2026-12-22 (the issue body):

- Decision 1 (how far the clean-up goes): (a), edit only. Nothing is deleted and no item is recreated.
- Decision 2 (the title-change entry on #4): (a), leave it and have the sweep accept that one entry.

## Phase 1: The sweep matches what it should

- [x] Before editing, write a scratch harness that loads `data-raw/public_sweep.py`, stubs `gh()` (for `github()`) and
      `subprocess.run` (`history()` and `commits()` call it directly), and records that the sweep branch's name is a hit
      today
- [x] `data-raw/public_sweep.py`: the project-name pattern's third alternative (the `<word>-<word>-20xx` slug) no
      longer matches the backlog sweep's branch name (`backlog-sweep-` followed by a year)
- [x] `github()`, `commits()` and `history()` report every distinct match, not the first per pattern. Keep the existing
      exemptions, applied to each match before de-duplicating: the tracking repository's full `owner/name` form in a
      PR's URL, every match of the formula term on issue 20, and `ALLOW` for commits. `history()` de-duplicates on pattern,
      URL plus revision time, and matched text, so the times needed for a deletion list survive
- [x] Decision 2 (a): an allowance keyed on the one rename event (its `created_at` or `id`, carried onto the
      rename entry) plus the matched text. Every retitle of an issue shares one URL string, so the URL alone is too wide
- [x] Harness cases: the branch name alone gives no hit; a client-style slug on the same line and on a later line still
      hits; two different private repositories in one body give two lines; a PR revision with the tracking pointer first
      and another private repository later still reports the second; two revisions with the same hit give two lines; a
      commit message with two matches gives two; the short `name#N` form of the tracking issue still reports; a second
      rename event on #4 with the same matched text still reports. Restore the old pattern and see the branch-name case
      fail; restore the first-match `search` and see the two-repository case fail
- [x] `data-raw/README.md` and the `CLAUDE.md` paragraph on the sweep (above the marker) say what changed, only where a
      sentence there stops being true or an allowance is added

## Phase 2: Reword the text on the 12 items

For each item: fetch the JSON right before editing, keep the original `.body` in the scratchpad (write it from the JSON
with Python and `newline=""`, since `--jq .body > file` adds a newline), change only the matched phrases, run the
sweep's patterns over the new body locally (the tracking line exempt), check that only the listed lines differ, then
`gh api -X PATCH repos/NewGraphEnvironment/knowledge/issues/<n> -F body=@<file>` (issues and PRs alike) and compare the
read-back with what was sent. Change every occurrence, not one per line of sweep output. Replacement words say what the
thing was for (a downstream repository's pull request, a convention, the report template, the other machine) and never
that anything was taken out. Line numbers are as read on 2026-12-21; go by the match, not the number.

- [ ] Issues #4 (lines 1, 42), #5 (line 10), #62 (line 185), #75 (lines 5, 10, 34, 41, 44; lines 10 and 34 name a
      repository bare, which no pattern matches). #4 is open and carries parked work: keep what it says
- [ ] Issues #108 (line 14) and #417 (lines 7 to 10: drop the repository column, since the report title column already
      says which report; line 12 names one more report repository, which no pattern matches)
- [ ] PRs #9 (lines 5, 9), #66 (lines 15, 21), #78 (lines 8, 22), #125 (line 28), #215 (line 22), #418 (line 29). Leave
      each tracking cross-reference line as it is

## Phase 3: Read it clean

- [ ] One `github` run, alone (never beside `history`: the two together hit GitHub's secondary rate limit; on a 403,
      wait at least 10 minutes). Read it line by line; expected exit 0. A new hit on an item not listed above (per-match
      reporting can show one) is read and handled under the same rule
- [ ] `tree` and `commits` exit 0
- [ ] One `history` run; record how many items have a real hit in an earlier version, and no matched text
- [ ] PR body says `Bump: none` (`data-raw/` is outside the package) and describes the change as tightening
      descriptions; it quotes none of the matched text

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

The script change is proved by the harness cases above, including the restored old pattern; the edits by the `github`
run's output.
