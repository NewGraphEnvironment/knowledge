# Findings — Older issue and PR text trips the public sweep, among false positives (#463)

## Issue context

**If we do it:** `data-raw/public_sweep.py` reads clean on issue and PR text, so a new hit stands out. **If we never
do:** real hits stay public, and they sit among false ones that teach everyone to skip the output.

## Problem

`python3 -I data-raw/public_sweep.py github`, run 2026-12-18, exits 1. By item number only, so this body does not
repeat what it reports:

- A private repository named: issues #4, #5, #62, #75; PRs #9, #66, #78, #215.
- A report repository's project name: issue #417, PR #418.
- The report template's name: issue #108.
- A machine name: issue #4, PR #125.
- False positives: 15 hits, all in issue and PR comments or bodies that name the backlog sweep's own branch, which the
  project-name pattern matches.

## Proposed solution

Read each real hit against the repo's rule. GitHub keeps an edited body's history, so a leak that matters needs its
older revisions deleted in the web UI, or the item recreated. Tighten the project-name pattern, or allow the sweep
branch's name in GitHub text, so it stops matching.


## Measured while planning (2026-12-21)

Counts only; the matched text is not repeated here.

- `github` mode exits 1: 30 lines, by pattern 2 host, 8 private repository, 19 project name, 1 template name. 17 of the
  project-name lines are the sweep branch's own name (two more than the issue counted, from items written since).
- The other 13 lines sit on the 12 items the issue names.
- The mode prints one match per pattern per item. Reading every match in the flagged items' bodies and comments (one
  GraphQL query) shows more on #4, #62, #75, #417 and PRs #9, #66, #78, #125, #215, #418; `task_plan.md` Phase 2 gives
  the lines. Every item flagged for the branch name alone holds no other match.
- No pattern matches three of the lines to reword: #75 lines 10 and 34, #417 line 12.
- `history` mode exits 1: 149 lines on 44 items. 16 of those items are listed only for the sweep branch's name, so 28
  hold a real hit in an earlier version, 26 of them in a version dated before 2026-11-01. After the edits, #417 and PRs
  #9, #78, #125 and #215 gain their first, so about 33. A floor: `history` takes the first match only and then drops
  the tracking pointer, which can hide a later hit in a PR revision.
- All flagged bodies are LF-only.
- A `github` run costs some hundreds of REST calls (a timeline per issue and a review list per PR). Run beside
  `history` and a second reader it hit GitHub's secondary rate limit; GraphQL calls still answered.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| GitHub secondary rate limit after running two sweep modes and a reader at once | Waited 10 minutes; one reader at a time, and fetched only the flagged items in one GraphQL query |
