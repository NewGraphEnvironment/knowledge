## Outcome

Chinook rearing's research page is now generated from the tracked tables
(`research/tuning/chinook_rearing.md`), and so is the table across all 22 keys (`research/tuning/README.md`).
`data-raw/tuning_reports.R` writes both through `R/tuning_report.R`, using a hand-written block per page
(`research/tuning/blocks/<page>.yml`):
- the prose types no digit outside a `{expression}` placeholder;
- expectations stop the generator when a claim they test no longer holds;
- each cited literature row is held to its eight fields and its line's md5;
- each page pins the md5 of the files it reads.

The check register `inst/method/checks.csv` (read by `R/checks_register.R`) gives the eleven stability checks in the
order every page prints them, each with what it counts and which way it points. `test-tuning-report.R` holds the
committed pages to a fresh run, byte for byte. The old hand-written page and its four figures moved to
`planning/archive/2026-10-issue-54-chinook-rearing-tuned/`, with a pointer at the old path. The figures for the generated
pages are #398.

What was learned:
- The comparison tables carry a per-structure `ALL` row. Summing every row double-counts.
- An internal helper with the same name as another in `R/` silently replaced it (filed with our shared coding conventions).
- Three review rounds kept finding the same thing. A universal sentence ("every number", "every file", "when a claim
  no longer holds") was held by a hand-written list that happened to match today's data. The fix was to narrow each
  claim to what the code enforces, or to derive the list in code (`review-enumeration.md`).

## Measurement

Chinook rearing on link's minimal build, door structure, 136 watershed groups: link's `default` draws 104,751 km and
the tuned rule 87,606 km (−16.4 %). The first draft added the `ALL` row to the groups and double-counted this.
Code-check took three branch rounds:
- round 1: 9 findings;
- round 2: 3, all inside round 1's fixes;
- round 3: 9, the mechanism.

It ended on an enumeration of round 3's 44 claims and 19 routes for a typed number (`review-verdict.md`). Full suite at
9a3ca6e0: 3,064 expectations, 0 failed, 4 skipped.

## Owed

- File the issue for the other six keys' pages (BT rearing and spawning, CO, GR, ST and WCT rearing), with
      pointer files at their old `_tuned.md` paths, once this PR has merged (#211's "Next").
- File the issue for #90 item 7 (one data bundle per key, the readiness test read from the check register, and
      example watershed groups ranked from the data) once this PR has merged.

Closed by: the pull request for branch 232-backlog-move-13-one-research-page-per-ke
