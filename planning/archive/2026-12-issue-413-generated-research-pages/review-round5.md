# Code-check round 5 of #413: the round-4 fixes, the enumeration's completeness, and the merge of origin/main

## Checklist read

- `code-check-python.md`: in full. The diff has no Python.
- `code-check.md`: the prose of every H3 under `## Mechanisms`, table rows skipped. "A guard's scope, escape hatches,
  and remedies", "A proxy is not the property", "A fix lands in one of two callers that share a harness" (its merge
  paragraph) and "Restore the bug and prove the guard fires" were read closely. The other sections were skimmed for
  their rules. The 23 stand-alone, security and spreadsheet headings were not read, because nothing in the diff uses
  them.
- `code-check-r.md`: read by heading for the shapes the diff uses: "`nzchar(NA)` is TRUE", "`ifelse()` with an all-NA
  test returns a logical vector…", "R's `yaml` returns a mixed int/float sequence as a list…", "testthat counts an
  uncaught error under `error`, not `failed`" and "`testthat::test_file()` does NOT set `NOT_CRAN`" (the
  `r-packages.md` pitfall, applied to the test runs below). About 115 headings were not read.
- `code-check-shell.md`, `code-check-spatial.md`: no heading names a tool, shape or pattern this diff uses, so none
  were read.

Index, diff and changed files read from file.

## What was checked

- **Round-4 fix 1.** The chinook `left_open` line now reads "`README.md` lists every tuned key and links the pages
  generated so far". `.knw_report_readme()` writes one row per `data/tune/*_summary.csv` (22, a superset of the
  tuned keys). It links a page only where `.knw_report_write()` found a block (`pages` is `.knw_report_pages`
  intersected with the block files). Both halves hold, and the enumeration records the row.
- **Round-4 fix 2.** BT_spawn-21's clause and the `river-polygon` expectation are gone from the block and the page,
  and the enumeration row records the cut and why. BT_rear-26's expectation is a different case. It matches
  `through-wetland`, which `R/compare_rules.R` assigns by edge type (1050, 1150) after the fall-through. It is not a
  fall-through label, so it is not the round-4 proxy. The rearing change table holds 41.8 km gained and 12,222.9 km
  lost under it.
- **Completeness of the bull trout rows, both ways.** Each of the 49 enumerated texts appears verbatim in its rendered
  page, checked by script. In the other direction, `.knw_report_fill()` was run over `walk`, `prior`, `left_open` and
  `not` of both blocks with `.knw_report_env(facts)`, split at sentence ends (51 pieces). Every piece is contained in
  the enumeration.
- **The "Other sentences" table** was checked against every non-page hunk of the diff: `CLAUDE.md`, `NEWS.md`,
  `inst/method/checks.csv`, `research/README.md`, `research/bt_spawning.md`, `research/bull_trout_{forms,juveniles,
  migration,redds}.md`, `research/bull_trout_tuned.md` and its archive copy, `research/habitat_thresholds_tuned.md`,
  `research/habitat_weights.md` and the `test-tune_repick.R` title. No tracked file outside the archive, the logs and
  `planning/` still cites `research/bull_trout_tuned.md` as the tuned record.
- **The merge.** All checks ran in a scratch worktree detached at HEAD (8c126ee4), since removed:
  - `test-tuning-report.R` gave 27 results: 0 failed, 0 errors, 0 skipped.
  - `data-raw/tuning_reports.R` rewrote all three pages and the README, and `git status` stayed clean, so the
    committed pages equal a fresh run byte for byte.
  - `test-tune_repick.R` (7), `test-checks-register.R` (6) and `test-settings-register.R` (10) all passed, run with
    `NOT_CRAN=true`.
  - Stub blocks for `CO_rear`, `GR_rear`, `ST_rear` and `WCT_rear` all render through `.knw_report_write()`, which
    holds NEWS's "a true page for every key it fits" with Phase 1's per-key reading in `findings.md`.
  - origin/main's added lines since the old merge base (`git diff fd3ece4f ab51a1da`, archive and logs excluded)
    carry none of the forms this branch changed (`bull_trout_tuned`, `tuning/`, `habitat_thresholds_tuned`,
    `checks.csv`, `tuning_report`).
  - NEWS keeps its development section above `# knowledge 0.13.1`, as the repo's earlier merges did.

## Findings

- **[severity: fragile]** `planning/active/review-enumeration.md`, the `CLAUDE.md` row of "Other sentences": the
  "held by" cell says the generator's refusals are "the four `stop()`s, tested in `test-tuning-report.R`". Two
  things are wrong:
  - `CLAUDE.md:122-124` names five refusals: the response, graded km against the verdict, a non-finite
    `change_pct`, a blank threshold the pick does not explain, and a gain through an absent allowance.
  - One of the five has no test. No `expect_error` reaches "a blank value the pick does not explain"
    (`R/tuning_report.R`, the `near_part` check in the "What the data supports" section).

  The guard does fire. In a scratch worktree, the test file's own `fixture_root()` was run with `thresholds$value`
  blanked on rows 1, 2 and 3, and with `exception_q` blanked under a pick that carries the allowance. Each stopped
  with that message. So the claim in `CLAUDE.md` holds by the code, but the record's "tested" does not hold for that
  refusal. Either add the one-line `expect_error` the other four refusals have, or correct the row.
  - **Rule:** code-check.md "Restore the bug and prove the guard fires"

- **[severity: fragile]** `CLAUDE.md:128-131` (added in 935d1bf5): the new sentence is missing from the
  enumeration. The sentence reads "A block written from another key's carries that key's assumptions (a
  juvenile-only catch, a search row covering every source cited, every group drawing `default` km)". The
  enumeration's `CLAUDE.md` row was written before that commit, and 935d1bf5 did not touch the enumeration. Checked
  against chinook, two of the three examples hold, and one does not:
  - The juvenile-only catch holds. Every measured chinook in the FDIS fish table is at most 200 mm.
  - Every group drawing `default` km holds. All 136 groups of `CH_rear_compare.csv` under the tuned structure draw
    `default` km.
  - The search row does not hold. Chinook's block cites rows 12, 37, 40, 45, 50, 57, 120, 403 and 412, all of them
    `hsi`, `expert` or `max_obs`, so none is a search record. That assumption came from the bull trout drafts, not
    from chinook's key. Round 3's planning note says the same and is the source of the wording.

  Drop that example, or say "assumptions written for that key" instead of "that key's assumptions", and add the
  sentence to the enumeration.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Enumeration note (no finding)

The `issues` field of both bull trout blocks renders a clause on the page's Issues line: "the record of #57 and #73 is
archived at `planning/archive/2026-10-issue-73-rebuild-evidence-retune-bank/bull_trout_tuned.md`". The enumeration
covers only `walk`, `prior`, `left_open` and `not`, so the clause is outside it. It holds:
- the path exists, as the copy in this diff;
- that file's Issues line names #57 and #73;
- the block's `allow` lists the path.

No other member is missing, and every other row's "held by" holds as written.

## Verdict

No bugs. The two round-4 fixes hold and are recorded correctly. The merge broke nothing the pages or tests read. The
two items above are gaps in the record and in one example of the new `CLAUDE.md` sentence, not in published output.
