# Task: Backlog move 19: link-helper temp tables analysed, the score cache keyed on its reading (#271)

Batch 28 of the backlog: two small, tested fixes to code every run reads, with no published number moving. #255:
`knw_link_flow()` writes its segment ids to a temporary table the planner knows nothing about, so a call on a few
segments takes minutes (168 s on two ids against 3 s after `ANALYZE`). #260: `knw_tune_run()`'s score cache `spec`
records neither the stream-size column (`cols[["mad"]]`) nor the walk's flow source (`src`), so two readings sharing
a `cache_dir` read each other's scores.

## Decided at the gate

No plan gate in this pane: drafted for the coordinator's plan gate (a coordinator-dispatched park, 2026-11-28).

- **A cache written without `cols`/`src` is rescored** (the move's stated default). The published run's caches carry
  neither field, so the next grading reads them as moved and regrades; that is the cost of never serving a score of an
  unknown reading, and no published number moves. Mechanism, decided here.
- **Do not widen the `spec` check to ignore the new fields for the published reading.** Reading a record that lacks
  them as the defaults would be right for the published run and wrong for any window reading made before the fix.
- **The no-spec branch stops serving unknown readings** (review gap 1, decided here): a cache with no `spec` at all is
  still read back on `fwa_gradient`, and now only when `cols[["mad"]]` is `mad_pick` and `src` is `pick`, the reading
  every such cache was scored on; any other reading rescores. A spec that lacks `cols`/`src` is a different branch and
  already falls to rescore through the final `else if`.
- **Scope of #255**: the four named helpers only. The other temporary-table writers (`R/parent_read.R`, `R/link_place.R`,
  `R/compare_rules.R`, three `data-raw/` scripts, `scripts/0310`) are listed in `findings.md` as follow-ups, not changed.
- **Both fixes stay one PR**: they touch disjoint files and one live-database test run checks both.

## Phase 1: `ANALYZE` the helpers' temporary tables (#255)

- [ ] Time `knw_link_flow()`, `knw_link_width()`, `knw_link_regulated()` and `knw_link_barrier_dnstr()` on two ids
  (a few points for the last two) on the database's host, before any edit; record the seconds in `findings.md`
- [ ] Capture each helper's result on a fixed set of segments before the edit, the tied segments of #161 among them
  (`test-link_flow.R` names them), as the reference for the "result must not move" check
- [ ] `ANALYZE` after the `on.exit(DROP ...)` line that follows each `dbWriteTable(temporary = TRUE)`, as
  `knw_link_flow_window()` does (an error in `ANALYZE` still drops the table): `knw_link_flow()` (the 168 s case) and
  `knw_link_width()` (joins the table to the network); `knw_link_regulated()` and `knw_link_barrier_dnstr()` only where
  the timing shows it (barrier's table is a correlated `EXISTS` target with no join, so expect to leave it; if added,
  once before the species loop); leave a helper alone whose before-time is already seconds
- [ ] Rerun the timings and the reference sets: identical rows (`identical()` on the tibbles), and the live tie test
  in `test-link_flow.R` no longer takes minutes
- [ ] A test with `local_mocked_bindings` on `DBI::dbExecute`/`dbGetQuery`/`dbWriteTable` recording call order: `ANALYZE
  <tmp>` precedes the main query in each helper changed (runs with no database); the live tie test is the proof where
  a database exists. Precondition: `PG*` or `PGSERVICE` reachable on the database's host; with none, the live tests skip
  and Phase 1's timings and reference capture are owed (say so in the report, never tick them)

## Phase 2: the score cache's reading (#260)

- [ ] `R/tune_run.R`: add `chk::chk_string(src)`; add `cols = cols[c("grad", "width", "mad")]` (fixed order, so a reordered
  or extended `cols` does not rescore) and `src` to `spec`, beside `grad` (which `cols[["grad"]]` duplicates: keep both);
  the existing `.tune_spec_norm()` comparison then refuses a cache of another reading. `knw_tune_score()` builds its own
  `spec` (`R/tune_score.R:157`) without them, which is why they are patched on afterwards
- [ ] A spec lacking `cols` or `src` needs no new branch: `sc$spec[names(spec)]` of a missing name differs from `spec`, so
  `identical()` fails and the score is redone (the pre-#92 test, `test-tune_run.R:76-79`, relies on the same path); pin it
  by deleting `spec$cols` and `spec$src` as that test deletes `spec$grad`. In the no-spec branch (`R/tune_run.R:235-240`)
  add the `mad_pick`/`pick` requirement from the gate decision
- [ ] `sc$spec$cols` and `sc$spec$src` set where `sc$spec$evidence` and `$grad` are set (`R/tune_run.R:250-251`), so a saved
  cache carries them; check `scripts/0320-tune-run.R:83`'s comment that a cache is kept, and `scripts/0322` (its
  `data/tune/grad_ext` caches rescore once)
- [ ] `R/tune_run.R` roxygen for `cache_dir` names the two fields; regenerate `man/knw_tune_run.Rd`; `R/tune_score.R` needs no change
- [ ] `tests/testthat/test-tune_run.R`: with `knw_tune_score` mocked to `stop("rescored")` as the file does, a second run on
  another `cols[["mad"]]` and one on another `src` (walks carrying a second `src` label) each hit the mock against one
  `cache_dir`, and fail on `main` for that reason; a reordered `cols` does not; a cache saved without the two fields is
  rescored; a no-spec cache on `fwa_gradient` is read only with `mad_pick`/`pick`
- [ ] `CLAUDE.md` line ~562's list of `spec` fields gains `cols` and `src`, and the sentence that "the score cache records neither, so two readings in one directory read each other's
  scores" and `data-raw/chinook_window_tune.R`'s one-directory-per-reading workaround: the first is now false and is
  rewritten; `data-raw/chinook_window_tune.R` already separates readings through `evidence_id` (line 160) and a directory
  each, so it changes by a comment only; the hazard remains for callers that omit `evidence_id`

## Phase 3: verify, review, ship

- [ ] `devtools::test()` and `lintr::lint_package()` clean; the live-database run covers both fixes
- [ ] `NEWS.md` bullet under the development heading (code changed: do not end it "No package code changed"); `Bump: patch` in the PR body (0.4.52 to 0.4.53)
- [ ] `/code-check branch`

## Owed at the end (reported, done after merge)

- [ ] The ignored score caches (`data/tune/*_score.rds`, not the grade tables) rescore at the next `0320` under the new
  `spec`, about 50 min for every key on 14 workers (`research/database_builds.md`), and the rewrite replaces the file
  `0322` reads as its regression reference. A rescore is not claimed to leave every pick unchanged: after it, compare each
  key's `rules$recommended` and rounded `dev_heldout` with the tracked `data/tune/*_tune.csv`. Say so at the next
  retune's start (Al's word starts it)

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Proof: helpers' rows identical before and after on a fixed segment set including #161's ties; timings on two ids in
seconds; the two-reading cache test fails on `main` and passes on the branch.
