# Task: Call fresh::frs_near_river_specs() instead of the internal .frs_near_river_specs() (#531)

**If we do it:** `knw_compare_rules()` resolves its near-river pairs through a function fresh exports, so a fresh release
cannot remove it unannounced. **If we never do:** `knw_compare_rules()` stops with an object-not-found error on the
first fresh that folds the internal into its export.

## Decided at the gate

Nobody approved this plan in the pane (it was parked for a plan gate, 2026-12-27). The drafting session took these
mechanism decisions; no stored-data, scope or priority fork was found.

- **fresh goes in a library of this work's own** (`R_LIBS`, a directory outside the repo): the newest release (0.67.0
  when drafted) for every run, and 0.62.0 in a second one to prove the new floor. The shared library is never written.
- **The version refusal reads the version through a small helper** (`.knw_fresh_version()`), so a test can mock it and
  call `knw_compare_rules()` itself.
- **The fixture is written by a script** (`data-raw/near_river_fixture.R`) from link's `default` at `193cb8aa`, the
  commit the tracked comparison and the check read, into `inst/testdata/near_river/`.
- **The check script gains one line** reporting the km the connectivity pass drops, so its run shows the call did
  something on the groups it ran.
- **Release:** `Bump: patch`, no version change on the branch.

## Phase 1: the two exported calls

- [x] Install fresh from its release tags into the two own libraries (review): make each directory first, since R
      drops a missing `R_LIBS` entry and installs into the user library; pass `lib =` and `upgrade = "never"`; check
      `.libPaths()[1]` is the new directory before installing; after, print `packageVersion("fresh")` under each, and
      confirm the shared library still reads what it read before.
- [x] `data-raw/near_river_fixture.R` writes `inst/testdata/near_river/parameters_habitat_thresholds.csv` (header and
      chinook's row) and `rules.yaml` (chinook's block) from link's `default` at `193cb8aa`; link is read with
      `git show`, never installed.
- [x] Failing tests first, in `tests/testthat/test-compare_rules.R`:
      (a) the helper returns `cw` = channel_width 15 within 1,000 m and `mad` = discharge 3 within 1,000 m from the
      fixture (`skip_if_not_installed("fresh", "0.62.0")`; the test never names the internal);
      (b) with the version helper mocked to `package_version("0.61.2")`, `knw_compare_rules()` stops naming 0.62.0,
      and mocked to `package_version("0.62.0")` it gets past that check and stops on the empty `link_dir`
      ("missing ..."). No skip: the mock answers for fresh (review).
- [x] `R/compare_rules.R`: add `.knw_near_river_specs(params, sp)` (the `"cw"` and `"mad"` calls to
      `fresh::frs_near_river_specs()`) and `.knw_fresh_version()` (`utils::packageVersion("fresh")`, or `NULL` when
      fresh is not installed); one check on it replaces the `requireNamespace()` line and refuses a fresh that is
      missing or older than 0.62.0, naming the version (review); in `.knw_compare_bin()` call `fresh::frs_habitat_connect()` with `conn`, `table`,
      `habitat`, `species`, `params`, `params_fresh` and `verbose = FALSE` in place of `.frs_run_connectivity`
      (the worker must stay self-contained: every call qualified).
- [x] `DESCRIPTION`: `fresh (>= 0.62.0)`.
- [x] Proof: the test file passes on fresh 0.62.0 and on the newest, with the helper test not skipped; swapping the two
      models in the helper turns it red, and removing the refusal turns its test red (both restored).

## Phase 2: the places that name the internals

- [x] Help text of `knw_compare_rules()`: name `fresh::frs_habitat_connect()` and the fresh floor; regenerate with
      `devtools::document()` and keep only this page's change.
- [x] `CLAUDE.md`, "link's CH rearing", stage 3: name `fresh::frs_habitat_connect()`.
- [x] `research/database_builds.md` (the line under "What a run reads from the database"): name
      `frs_habitat_connect()` and drop "0.42.0's" (that export did not exist then).
- [x] `NEWS.md` bullet under a new `# knowledge (development version)` heading above the released one (review).
- [x] `git grep` for both internals: what is left is the frozen `scripts/0298-ch-rule-compare.R`, `planning/`, and
      `data-raw/walk_bank_check.R`'s different internal.

## Phase 3: the run against the database

- [ ] `data-raw/compare_fresh_check.R`: one `say()` line per rule with the km the connectivity pass drops (segments
      flagged in `rearing_pre_<rule>` and not in `rearing_<rule>`).
- [ ] Run it with the newest fresh on `R_LIBS`, against the database holding the published build (connection from the
      environment). The worktree has no ignored inputs: link `data/tune/CH_rear_{curve.rds,grades.csv}` and
      `data/fdis/derived/{visits_link,visits_species,walks}.csv` from the main checkout file by file (the script
      refuses a wrong md5), and remove the links afterwards.
- [ ] Run it first under the 0.62.0 library, so the floor meets the database, and rename that log to
      `<date>_compare_fresh_check-fresh0620.txt`; then under the newest (review).
- [ ] Verdict, both runs: every group's `default` and tuned km equal the tracked rows, the log names that library's
      fresh, and the connectivity pass drops more than 0 km; if it drops none on `VICT` and `LKEL`, add a group
      (`GROUPS=`) where it does. Commit both logs.
- [ ] If km differ, run `origin/main`'s code on the same fresh (review): equal results from old and new code mean the
      move is fresh's, so report it and change no code to match.
- [ ] Coverage of the `"cw"` pair, only after the logs are committed, since a run overwrites the day's log (review):
      one throwaway run with the helper's `cw` entry returning the `mad` call (discharge 3), so the walk's rows do not
      match the channel-width pair the predicate asks for. Only different km count as coverage, never an error (a
      `cw` entry with no pair errors whatever the data). If km are equal, add a group with `GROUPS=` and try again;
      if none moves, the PR says only the unit test covers the pair. Restore the helper and the log.
- [ ] Whole test suite with the own library first on `R_LIBS`; lint count compared per file with `origin/main`.

## Phase 4: the pull request

- [ ] PR body says what a shared library needs once this merges: fresh 0.62.0 to 0.66.0, which still hold the
      internals link 0.56.0 to 0.115.0 take, or fresh 0.67.0 with link 0.115.1 or later. The drafting machine's shared
      library held fresh 0.61.2 and link 0.78.1 on 2026-12-27, so a comparison there is refused until fresh is raised.
- [ ] #101 also edits `R/compare_rules.R`: add one line to its body, that whichever merges second brings `main` in.

## Owed at the end (reported, done after merge)

- [ ] The shared R library the comparison runs on gets a fresh in that range before the next comparison there; this
      work reports the need and installs nothing in it.

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: the helper test pins the two pairs and fails on a swapped model; the refusal test fails without the
check; the database run reproduces the tracked km through both exported calls.
