# Code-check round 2 (#280), branch 280-grayling-propose-link-s-default-from-the against origin/main 62c33fd1, at fafbbd30

## Checklist read

- code-check-python.md: in full. The diff has no Python.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, without their table rows. No standalone rule read.
- code-check-r.md: read 10 headings: "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a
  `tryCatch(error =)` around it never fires"; "`strsplit()` drops a trailing empty field, so a trailing separator
  vanishes"; "Tests that silently do not run"; "testthat counts an uncaught error under `error`, not `failed`"; "A
  `skip_if_not()` skips only its own `test_that()` block"; "Under `R CMD check`, tests run from a temp dir against the
  INSTALLED package"; "A `data-raw/` script must load the source tree, not the installed package"; "CSV whitespace:
  `trim_ws` and `strip.white` do not do what the name suggests"; "`$` on a list partial-matches, so a longer sibling
  key answers for a missing one"; "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`". The other
  126 were not read.
- code-check-shell.md, code-check-spatial.md: no heading read. The diff has no shell script and no spatial code.

## The guards' tokens: what each is computed from, against what the guarded code reads

| token / check | computed from | what the guarded code reads | input it does not cover (or covers beyond what is read) |
|---|---|---|---|
| register md5 in the 0320 DEV log and the repick log | every byte of `inst/method/baselines.csv` | the rows' `species_code`, `link_parameter` and `value` (and `link_version`, `standing` for the log line); link's `default` and `default_tuned` at `link_sha`; `knw_tune_grid()`'s formal ladders; the package code | Not covered: the `SPECIES` filter, link's thresholds, the ladders and code, as round 1 found; each has its own record or comes from code. Covered but never read by either run: `note`, `source`, `purpose`, `unit`. Round 1's own fix (fafbbd30, a note edit) moved the file to md5 c28a3e8c, so neither committed log's md5 (60375cc1) now names the committed register, though every value the runs read is unchanged (finding 4) |
| grid rule-set equality (`setequal(rule)`, `nrow`) standing for "the scores are the published start's" | `knw_tune_grid(pro, stage, extra = thx, <key's ladders>)` against `knw_tune_grid(cur, stage, extra = thx)` | `knw_tune_score()` reads the grid's rows through `rule_in()` (size, gradient and exception columns), groups them by visit pattern, and picks by `departures`/`departures_flow` and row order; the cache compares every grid column, so a control's cache is never read back by a START run | Re-checked round 1's analysis against `knw_tune_score()`: a rule's `dev_heldout`, `ddev_best`, `se_diff`, `in_region` and `converged` depend only on its pattern and the fold seed; equal ladder values give equal row order (`merge()` over sorted ladders); `%g` collisions are caught by the `nrow` arm. The extras (`honest`, `boot_rec_share`, `seeds`) do read `departures`, so they move with the start by design, and the prose's "scores" means the five compared columns, which `tune_table_compare.R`'s log names. No uncovered input changes a compared score |

## Findings

- **[severity: bug]** R/baselines_register.R:20 and :26. Round 1's `shQuote(link_repo)` fix breaks a `~` path. The
  quoted `'~/…'` reaches `git -C` unexpanded, so `git rev-parse` fails and `.knw_link_default_at()` returns NULL, read
  as "tag absent". Before the fix the shell expanded the `~`. The test accepts a `~` path on purpose
  (`test-baselines-register.R:344`, `^(/|~)`), and `has_link` is TRUE for it, because `dir.exists()` expands `~`. So
  with `LINK_REPO=~/<path to link>`, both link tests skip ("the link checkout lacks tag(s)"), and the check that every
  non-proposed value is link's `default` passes by skipping. Probed with the link checkout named by `~`:
  `.knw_link_default_at()` returned NULL, and `.knw_baselines_check(link_repo =)` reported "link has no tag v0.104.0"
  on all four versioned rows. The plain path worked. Fix: `shQuote(path.expand(link_repo))` (or `normalizePath()`
  once at the top).
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check-r.md "`system2(stdout = TRUE)` warns on a
    non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"

- **[severity: bug]** research/grayling_habitat.md:64-65, "The best rules on both readings carry … another width floor
  than the pick. Each pick sits two parts from them, as it did before". This is round 1's fix one axis over. The next
  line, as round 1 fixed it, says "every one-SE pick", which counts the flow-start picks. One of those breaks this
  sentence. On the published tables the flow pick `width>=2|g<=0.0549|none` has the best's own width floor
  (`width>=2|g<=0.0549|Q50@D500`). It sits one part from the best (the exception), not two:
  `20261204_baseline_repick-GR_rear.txt`, `flow_moved_allowed` 1 `exception` on the minimal rows, and
  `20261204_tune_anchor_check-gr-proposed.txt`. The same file's line 104 says so ("The flow pick sits one part from it
  … on the published tables"). Fix: say "the pick from `default`" in this bullet, or name the flow pick's one part.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/grayling_habitat.md:70-71, "Summer electrofishing records no spawning, so the tuning has
  no response for grayling spawning (`GR_spawn` is `no_response`)". The code gives another cause. `GR_spawn` has no
  response because `.tune_population()` (R/tune_run.R:322) returns none for a species without a row in `spawner`.
  0320 builds `spawner` for BT alone (scripts/0320-tune-run.R:330), and `knw_spawner_evidence()` refuses any species
  but BT ("defined for BT only"). Grayling visits fished in May and June, or carrying maturity codes, would still
  give `no_response`. The season is a reason the evidence is thin (line 214), not why the tuning has no response.
  Fix: "the tuning's spawning response is spawner evidence from maturity codes, defined for bull trout only, so
  `GR_spawn` is `no_response`", keeping the season as a separate point if wanted.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** scripts/logs/habitat/20261204_tune_run-gr-dev-proposed.txt:9 and
  20261204_baseline_repick-GR_rear.txt:1 name the register as md5 60375cc1. The committed `inst/method/baselines.csv`
  is md5 c28a3e8c since fafbbd30, which changed only row 1's note. research/grayling_habitat.md:113 points a reader
  to the log's md5 as the record of what was read. Checked against the committed file, the md5 names nothing, and the
  DEV log records no knowledge commit to find the old bytes by. The runs' inputs are not in doubt, because the log
  prints every replaced value. The token covers columns neither run reads, so any future edit to a note or source
  detaches every earlier log the same way. Fix: say in the research file which commit's register the logs name
  (2b79dbdc to 0b329aac), or log the md5 of the columns the run reads (or the knowledge commit) beside the file's.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** data-raw/baseline_repick.R:86-90. The provenance stamp's dirty check is `git status --porcelain
  --untracked-files=no -- R data-raw inst`, which does not see an untracked script. So the first run of a new script
  always reads clean, and a new script's first run is how a log like this one gets made. The committed log
  `20261204_baseline_repick-GR_rear.txt:1` says "at knowledge 5a376654" with no "(uncommitted changes)". But 5a376654
  holds no `data-raw/baseline_repick.R` (`git cat-file -e` fails; it entered in e7d10f15), so the log names a commit
  that lacks the code that wrote it. The same pattern in `tune_anchor_check.R` is pre-existing, but there the script
  was tracked. Fix: count the script itself as dirty when it is untracked or modified (`git ls-files --error-unmatch
  data-raw/baseline_repick.R`), or drop `--untracked-files=no` for `data-raw`.
  - **Rule:** code-check.md "A guard that fails toward pass"

- **[severity: fragile]** R/baselines_register.R:64-65. The "an empty source" check cannot fire on a trailing `;`.
  `strsplit()` drops the trailing empty field, so `"literature_evidence:1203;"` passes with no problem. Probed: a
  trailing `;` gives `character(0)`, and a leading `;` gives "an empty source". A trailing separator is the slip most
  likely in a hand-edited CSV cell.
  - **Rule:** code-check-r.md "`strsplit()` drops a trailing empty field, so a trailing separator vanishes"

- **[severity: bug]** NEWS.md:3 ("Retuned from the proposed start, grayling rearing's picks and scores do not move on
  either network") and research/grayling_habitat.md:58-60 ("We retuned grayling rearing from the proposed start. No
  score moved and no pick moved, on the published tables … or on #92's"). #92's full-network reading was not retuned.
  `baseline_repick.R` repicked it from its saved table at 5500b94a, as "How it was run" (lines 119-123) says. So "no
  score moved" there is the premise of the repick, not something the run measured. The DEV retune ran on the minimal
  network alone. #92's reading also differs from the published one in flow load and range, not only network
  (baseline_anchoring.md, "The two readings differ in the network, the flow load and each species' range at once").
  Fix: "retuned on the published tables, and repicked from #92's saved table".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Round 1's fixes, re-checked

- Fix 1 (row 1193 "medium"): the register note and the research table now cite 1194-1197 as low and 1193 as medium.
  Each cited row's quote and note was read: 1194, 1195 and 1196 say "low", 1197 says "relatively low", and 1193 says
  "medium". No other copy of "1193-1197" remains outside the archive. The pre-existing lines 238-239 cite 1190 and 1193
  as "medium" correctly.
- Fix 2 (one-SE scope): line 66 and baseline_anchoring.md:119 hold. All four one-SE picks (width and flow, both
  readings) are at `g<=0.0549`. The sentence before it does not hold (finding 2).
- Fix 3 (`shQuote`): fixes a path with a space, and breaks `~` (finding 1).

## Checked and found sound

- The retune table (grayling_habitat.md:89-92), its 1.96-SE column, the best rules, "two tied" (`best_n` 2), the parts,
  and baseline_anchoring.md's "after" figures (9.3/10.9, 10.0/5.5, one part, the size) all held against
  `20261204_baseline_repick-GR_rear.txt`, both anchor logs, both compare logs, and the DEV log's START and pick lines.
- The register rows' other claims held against data rows 1190-1192, 1203, 1215, 1223-1225, 1255, 1263 and 1272 (quote
  and note), `data/gr_use.csv` (5.49-8 %: 2 of 152; width and MAD drops matched by `any_fish_caught`), and the
  river-polygon sensitivity (0.625-0.785) in `20261126_grayling_use.txt`.
- `knw_tune_run()`'s per-key `grid_args`: a key with no entry leaves the shared args (`ga[NULL] <- NULL` is a no-op).
  A key's entry replaces only the names it carries, and the score cache compares every grid column. The DEV log line
  "the grid's 7740 rules are those from link's default" agrees with the compare logs.
- 0320's START guards (DEV only, a named `dev_<name>` directory, a register check before the species filter, a
  refused key on a different rule set) and `fail()` writing the log first.

Index, diff and changed files read from file.
