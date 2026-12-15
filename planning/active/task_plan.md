# Task: Backlog move 50: store logs written sanitized, the cred-built stores' checks read ok (#430)

**If we do it:** a store sitting's logs are committed as they are written, and `0150 ACTION=check` on each cred-built
store reads `ok` until something really changes. **If we never do:** every store sitting reads and sanitizes its logs
by hand (move 35 did; move 39's logs still carry duckdb's tempdir notice), and the checks of four stores keep reading
edited items as `changed`, so a new edit does not stand out.

Move 50 of `planning/backlog.md`, batch 69: #419 (store logs print the home path and duckdb's tempdir: write them
sanitized) and #420 (rebuild `bull_trout_grayling` and `habitat_modelling` so their checks read ok). One phase for the
batch, one pull request. It runs after move 39 (which pushed the same four stores) and after move 36 (PR #438,
2026-12-15), which retired `scripts/0156-rag-dedup.R`: the fix reaches two scripts, `scripts/0150-store.R` and
`data-raw/store_key_map.R`. Move 36's own logs were not sanitized after all (see Decided, last bullet).

**Touches:** `scripts/0150-store.R`, `data-raw/store_key_map.R`, `R/run_ledger.R`, `tests/testthat/test-run_ledger.R`;
the lines of `CLAUDE.md` and `scripts/README.md` on how a store's log is written change too, whichever pull request
merges second merging `main` in. Added by the plan review (`review-plan.md`): four of move 36's tracked logs
(sanitized in the same PR), and `NEWS.md` where it quotes a store's counts.

## Decided at the gate

No plan gate in this pane: a parked session drafted these phases and reviewed them (`review-plan.md`); the
coordinator's plan gate or the owner at the resume decides whether the build starts. The routes below are
mechanism, decided by the planner and named here, not asked:

- **#419's route is a shared filter in this repo, with no cred issue.** The logs carry two things: the home path
  (cred and ragnar print a store's origin as an absolute path) and duckdb's per-session notice, an eight-line block
  from `duckdb keeps downloaded extensions and secrets in a temporary directory:` to `ℹ See ?duckdb_storage for
  details and alternatives.`, which an update log repeats once per connection (seven copies in move 39's coho and
  habitat_modelling updates). Both come from packages the scripts call, and the issue says the notice is filtered
  here "either way", so the filter is needed regardless; a cred change would fix only the home path and only from a
  cred release. The pure filter `.knw_log_sanitize()` sits beside `.knw_path_rel()` in `R/run_ledger.R` (that
  helper maps one whole path, so the filter is new logic, not a reuse), tested first.
- **A log is written by the script, not piped by the operator, and by a relaunch.** The leak is a step the operator
  forgets, so each of the two scripts takes an optional `LOG=<path>`. A log must also hold output no R stream sees
  (the `uv` lines `Downloading cryptography`, `Installed 48 packages` in move 39's update logs come from a child
  process writing to the terminal's stderr). So with `LOG=` set the script runs itself once more as a child with
  `LOG` unset, its stdout and stderr merged into one raw file in the session scratch directory (never in the
  worktree), and then sanitizes that file, writes it beside `LOG` and renames it into place, echoes the sanitized
  text to the console as it goes (a rebuild takes hours), and exits with the child's status, so an error exit
  writes its log too. It refuses a `LOG` that already exists. Phase 1's probe may replace the relaunch with an
  in-process capture only if it shows no child-process line in a real update log; the rule is recorded in
  `findings.md`. The helper is in `R/run_ledger.R` and the scripts `source()` that one file (no
  `pkgload::load_all()`, which the two scripts do not use and which pulls in the spatial packages); Phase 1 checks
  the file sources on its own.
- **The filter refuses what it cannot clean, and loses nothing when it does.** It drops a notice block only when all
  eight lines match in order. After that and the home path rewrite it stops if any line still holds the home
  directory (matched at a path boundary: `/home/al` is not `/home/alice`; a home of `""` or `/` is refused;
  `normalizePath()` and `path.expand()` forms both count) or a per-user temp path (`/var/folders/`,
  `/private/var/`). On a refusal it writes no repo log, keeps the raw file in the scratch directory, and exits
  non-zero naming the line number, so a multi-hour rebuild's output is not lost and is not committed. A notice cut
  short is such a refusal.
- **The guard test starts green because this PR sanitizes the four logs that fail it.** Move 36 committed
  `scripts/logs/rag/20261215_0150_374_{build,update,push}_fraser.log` and `20261215_0154_374_corpus_tag.txt` with
  per-user temp paths (measured 2026-12-15: 3, 7, 2 and 1 lines), so they are run through the same filter in the same
  commit that lands the guard. History is not rewritten. The guard covers every log under `scripts/logs/rag/` dated
  from 20261016, whichever script wrote it.
- **#420 is a rebuild, and no cred issue is filed by this plan.** The rebuild is what makes the checks read `ok` now;
  a cred change (an update that records a kept document's current item version) would stop it recurring, and is a
  request to cred's owner, written in the PR body (owed at the end), not a step here.

## Open decisions

1. Does #420's rebuild run now, and on which stores? A rebuild re-reads every PDF (hours of embedding on a machine
   that holds the embedder and a Zotero synced after move 39's patches; `ACTION=build` with the store's whole build
   list and `OVERWRITE=TRUE`, then check and push), and its push replaces the store in the private bucket, so an
   answer of a or b also approves those pushes.
   a. All four cred-built stores the move names: `bull_trout_grayling`, `habitat_modelling`, `coho` and `peace`
      (recommended: the move's outcome is that every cred-built store's check reads `ok`; the counts at the 2026-12-15
      reading are `bull_trout_grayling` 111 of 209 rows `changed`, `habitat_modelling` 147 of 514, `coho` 13 of 55
      and `peace` the 4 items it patched; #420's body, measured 2026-12-07, said 109 of 208 and 140 of 511).
   b. Only the two #420 names, `bull_trout_grayling` and `habitat_modelling`; `coho` and `peace` wait for their next
      library change.
   c. No rebuild now: Part A (#419) alone; Part B is not built, the pull request closes #419 only, and #420 and #430
      stay open for a cred change that records current versions.

## Phase 1: Batch 69 (#419, #420)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 430 430-backlog-move-50-store-logs-written-sanit --batch 69`
  (`T` is soul's published tree: `source "$SOUL/skills/_shared/soul_shared.sh" && T=$(soul_published_tree "$SOUL" --offline-falls-back-to-head)`,
  `SOUL` being the soul checkout). On a non-zero exit or any line but `FREE`, build nothing of this batch: write the
  line under `## Open decisions` and stop.
- [ ] Read the owner's answers first: the issue body's last `### Answered at the plan gate` subsection (the
  coordinator writes it). Record them under "Decided at the gate", move them out of `## Open decisions` (the last
  one out takes the heading with it), and ask only what is left, before the phase that needs it.

### Part A: #419, logs written sanitized

- [ ] Probe first, before any test or helper: on a local store (`ACTION=query VERIFY=TRUE` pulls one), run
  `ACTION=check` and, on a throwaway copy, `ACTION=update`, with stdout and stderr to separate scratch files; record
  in `findings.md` which lines reach which stream, whether child-process lines appear, and that
  `R/run_ledger.R` sources on its own. The raw files stay in the scratch directory and no real home or temp path is
  pasted into `findings.md` (`planning/active/` is swept for local paths): write "a per-user temp path".
- [ ] Tests first, in `tests/testthat/test-run_ledger.R`. Fixtures build the home from `path.expand("~")` at run time
  or use a fake such as `/home/example`, never a literal home-directory path (the public sweep flags it outside
  `scripts/logs/` and `planning/archive/`). `.knw_log_sanitize(lines, home = path.expand("~"))`: (1) writes the
  home path as `~` wherever it occurs, only at a path boundary; (2) drops the whole eight-line notice block, every
  copy in a log, taking the block from the real shape in `scripts/logs/rag/20261215_0150_395_check_coho.log`; (3)
  leaves every other line byte-identical and is idempotent; (4) stops naming the line when a home path or a
  per-user temp path survives, and when a block is cut short (a missing last line must not swallow the rest of the
  file); (5) refuses a home of `""` or `/`. A whole-run test runs a stub script that prints a home path, a notice, a
  per-user temp path and a child-process line to stderr, through the relaunch, and asserts the written log is clean,
  the exit status is the child's, an existing `LOG` is refused, and a refusal writes no repo log and keeps the raw
  file.
- [ ] `R/run_ledger.R`: the filter and the relaunch helper; wire `scripts/0150-store.R` (every action) and
  `data-raw/store_key_map.R` to `LOG=` and update their header usage lines. Run each once with `LOG=` and compare the
  log with the same run's raw output (kept in the scratch directory): only the notice and the home path differ. A
  run of 0150 holds no home path unless one is injected, so also run a stub or a store given by an absolute path so
  the comparison can fail. `data-raw/store_key_map.R` refuses to run uncommitted and rewrites the tracked
  `data/zotero_key_map.csv` (whose `store_md5` `0154` checks): commit the script first and run it with
  `OUT=<scratch path>`.
- [ ] The guard test, where `scripts/logs/` exists (skipped otherwise, as `test-tuning-report.R` does): a function
  over a directory returns the offending files, tested on a temp directory holding one leaky and one clean file; the
  real check is that no log under `scripts/logs/rag/` dated from 20261016 holds a home path or a per-user temp
  path. Land it in the same commit as the four sanitized logs.
- [ ] Sanitize the four move-36 logs with the filter (the notice dropped, nothing else changed; `diff` them against
  `git show HEAD:<path>`).
- [ ] Docs: `scripts/README.md`'s `0150` section and the key map's entry, and the working note on a push log (#290)
  in `CLAUDE.md`, say a log is written by `LOG=<path>`, sanitized, and that a hand-piped log is not. Grep both
  files for every other sentence that says how a store's log is written.

### Part B: #420, the stores' checks read ok (only under open decision 1's a or b)

- [ ] Precondition: Zotero has synced move 39's patches (a build before the sync takes the old attachment and gives
  no sign). Pull each store to rebuild (`ACTION=query VERIFY=TRUE`) after comparing its local md5 with the bucket
  manifest (a copy goes stale after any push from another checkout).
- [ ] Rebuild each with its whole build list from `scripts/README.md` (`ACTION=build STORE=<store> COLLECTIONS=<list>
  OVERWRITE=TRUE LOG=scripts/logs/rag/<date>_0150_430_build_<store>.log`), the first logs written through Part A's
  fix and committed as written. Read each rebuild's dropped list and its document and chunk counts against the store
  it replaced; a rebuild re-reads every PDF, so a PDF the current reader finds no text in drops where an update kept
  it: name each in `findings.md`.
- [ ] `ACTION=check` on each rebuilt store (`LOG=` again). Acceptance: every row `ok` for `bull_trout_grayling` and
  `habitat_modelling` (#420's outcome), and for `coho` and `peace` under a. A row of any other status stops that
  store's push and goes to the owner under `## Open decisions`.
- [ ] `ACTION=push` per store (the dry run, then `CONFIRM=TRUE`), reading each push's result before any verified
  connect (a failed push leaves the next connect to replace the local store with the bucket copy); the manifest entry
  equals the local file afterwards. If the push is refused by auto mode, say so once and hand the owner the bare
  command.
- [ ] `data-raw/store_key_map.R` is rerun only if `fraser` changed (it is not rebuilt here): say so in the PR.
- [ ] Update the document and chunk counts that `scripts/README.md`, `CLAUDE.md` and `NEWS.md` quote for a rebuilt
  store (grep each store's name).

## Phase 2: Review, archive, pull request

- [ ] `/code-check branch` (three rounds, or until a round finds nothing inside the previous fix); the public sweep
  `python3 data-raw/public_sweep.py` over the branch, and every new log read for home paths, host names and
  addresses.
- [ ] `devtools::test()` with `NOT_CRAN=true` and `lintr::lint_package()`, as the repo does.
- [ ] `/planning-archive`, then `/gh-pr-push`: the body closes #419 (and #420 and #430 under a or b; under c only
  #419), the move's backlog row ticked in `planning/backlog.md` (row 50 only; stale `0156` text elsewhere in that
  file is not this PR's), the cred request named in words.

## Owed at the end (reported, done after merge)

- [ ] A request to cred's owner that an update record a kept document's current item version (so a library edit does
  not read as `changed` until the next rebuild): written in the PR body, filed by the owner's word.

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

**How each change is proved:** the filter by its tests and a whole-run test through the relaunch; the real runs by
comparing each log with its raw output, a home path injected so the comparison can fail; the guard by its own test on
a leaky and a clean directory (it fails before the four logs are sanitized, which is the check that it fires); each
rebuilt store by `ACTION=check` reading every row `ok` and the manifest entry equal to the local file after the push.
