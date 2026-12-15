# Review, round 1 (#413)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check-r.md: by heading. Read: "`$` on a list partial-matches, so a longer sibling key answers for a missing one",
  "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "`paste()` with a zero-length
  argument returns length ONE, not zero", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "`match()` treats NA
  as a matchable VALUE, so two unknowns join to each other" (5); the rest not read (about 140), since none names a tool
  or shape this diff uses.
- code-check-shell.md: no heading read; the diff has no shell.
- code-check-spatial.md: no heading read; the diff has no spatial code.
- code-check.md: the prose of every H3 under `## Mechanisms` skimmed, with "A guard that fails toward pass", "A fixture
  that cannot reach the failure mode", "A proxy is not the property", "Verification that reads its own output",
  "Zero-length, empty, and unset are three different things" and "A guard's scope, escape hatches, and remedies" read
  in full; under the standalone rules "Documentation Staleness" (1); the others not read.

Probes (read-only, from the branch's tracked tables): `data/tune/BT_{rear,spawn}_{summary,tune,honest}.csv`,
`data/compare/BT_{rear,spawn}_{compare,change,checks}.csv`, `data/thresholds.csv`, the cited rows of
`data/literature_evidence.csv` and their neighbours, `R/spawner_evidence.R`, `R/tune_run.R`, and both generated pages.

## Findings

- **[fragile]** research/tuning/blocks/bull_trout_rearing.yml, `not`, second bullet: "the floor is the cut that best
  separates held-out detection" is false for the pick. The pick's floor is MAD 0.35 (`mad>=0.35|g<=0.1049|none`). The
  best rule's is 0.1 (`mad>=0.1|g<=0.2|Q20@D100`), and the page itself says the pick trails it by 65.3 and is "not the
  best rule". The pick is the close call with the fewest departures, not the best separator. No expectation tests the
  sentence, and the facts contradict it.
  - **Rule:** none

- **[fragile]** research/tuning/blocks/bull_trout_rearing.yml, `left_open`: "The close calls run from {min} to {max},
  the top of the ladder" has no expectation. It is true today: the region's highest limit and the grid's are both 0.3.
  But the facts hold only the region and a few named rows, not the grid, so no expectation can see a run whose region
  stops below the grid's top. The block's rule is that a claim with no expectation is not tested, and nothing would stop
  this one when a promotion moves it.
  - **Rule:** none

- **[fragile]** research/tuning/blocks/bull_trout_spawning.yml, `prior`: "O'Brien ({yr(80)}) found redds in Duncan
  tributary sections averaging {r80} %" makes one statement plural. Row 80 is a single section, Houston Creek section II
  (its note: "a reach with confirmed redds (section-average gradient)"). O'Brien's other section with redd sites, row 81
  (Westfall River section II), averages 1.9 %, so "sections averaging 1.3 %" misstates what the row says.
  - **Rule:** none

- **[fragile]** research/tuning/blocks/bull_trout_spawning.yml has three claims that no expectation tests:
  - `walk` says link draws spawning where a stream is "at least {num(facts$default$size_min)} m wide". No expectation
    checks `facts$default$size_var == "width"`. The rearing block has that check; this block checks only the pick's
    `size_var`.
  - `prior` says "and none sets a value for nearness to a river". It cites no row, and no expectation tests it.
  - `prior` says "The expectation, then, is a size floor near link's". The expectation that covers it tests only that
    the cited floors are at least `default`'s (`>=`). Bustard's floor is 7 m against link's 2, so the test would pass at
    any multiple. It does not test "near".
  - **Rule:** none

- **[fragile]** research/habitat_thresholds_tuned.md, lines 47-48, 58-59, 72, 84, 90 and 99: these send every key to
  "its page" in `tuning/` for its nested score and fold picks, its 1.96 picks, its grade scores, its km by direction and
  its check values. Only CH rearing and the two BT keys have pages. CO, GR, ST and WCT rearing have none, and their
  species files read #73's run, not the published one. So the removed tables were the only research-file record of
  those four keys' published numbers. `tuning/README.md` carries their rule, km changed and grade verdict, but no
  nested score, no 1.96 pick and no grade scores. The prose left behind still states those results: line 61 ("For GR,
  ST and WCT the choosing on four folds does worse on the fifth than `default`") and lines 74-77 ("Four of seven keep
  `default` at 1.96 ... coho goes to `default`'s width and limit with a nearer exception"). For four keys it now points
  to pages that do not exist. Line 62's hedge, "(until it has one, its species file)", covers one sentence, and the
  species file it names reads another run.
  - **Rule:** code-check.md "Documentation Staleness"

The R changes (`R/tuning_report.R`) read correctly against the branch's tables. On both BT keys the guards pass where
they should:
- the response is `U` for rearing and `S` for spawning;
- the graded km are present because both grades are published;
- rearing has no gain through the allowance (`gained_exception_km` 0), and its blank `exception_q`/`exception_d`
  values are explained by a pick with none;
- no group has a blank `change_pct`.

The new branches read only exact names (`response`, `exc_q`, `unmeasured`), so no `$` partial match reaches them. The
check-not-run dash formats the spawning page's `fdis_inside` row as intended. The spawner-evidence definition in the
spawning `walk` matches `knw_spawner_evidence()`: SP or ST at any date, M in August to October, among visits with a
coded fish.

index, diff and changed files read from file
