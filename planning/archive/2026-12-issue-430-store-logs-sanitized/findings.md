# Findings — Backlog move 50: store logs written sanitized, the cred-built stores' checks read ok (#430)

## Issue context

**If we do it:** a store sitting's logs are committed as they are written, and `0150 ACTION=check` on each cred-built
store reads `ok` until something really changes. **If we never do:** every store sitting reads and sanitizes its logs
by hand (move 35 did; move 39's logs still carry duckdb's tempdir notice), and the checks of four stores keep reading edited items as `changed`, so a new edit
does not stand out.

Move 50 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 50, and places it nowhere in the backlog file.

## Batch 69: Store logs written sanitized, the cred-built stores' checks read ok

**Why here:** one store sitting serves both: the rebuilds are the first logs written through the fix and committed as
written, which is its test. It runs after move 39, which pushed the same four stores. It was placed before move 36 so that `fraser`'s
rebuild would write clean logs, but move 36 merged first (PR #438, 2026-12-15): `fraser` is rebuilt through cred and its
logs were sanitized by hand, and that PR retired `scripts/0156-rag-dedup.R`, so the fix now reaches two scripts.

**Touches:** `scripts/0150-store.R`, `data-raw/store_key_map.R` (`scripts/0156-rag-dedup.R` was retired by PR #438), `R/run_ledger.R`,
`tests/testthat/test-run_ledger.R`; the lines of CLAUDE.md and scripts/README.md on how a store's log is written
change too, whichever pull request merges second merging `main` in.

**To decide at the plan gate:** #419's route, a filter the two scripts share (home path to `~`, duckdb's tempdir
lines dropped) or a cred issue asking that a store's origin print relative to the working directory, the duckdb notice
filtered here either way; #420's route, a rebuild of each store now or a cred issue asking that an update record a
kept document's current item version; which stores are rebuilt, the two #420 names or `coho` and `peace` beside them
(after move 39's updates: `bull_trout_grayling` 111 of 209 rows `changed`, `habitat_modelling` 147 of 514, `coho` 13 of
55, `peace` the 4 items it patched).

| issue | title |
|---|---|
| #419 | Store logs print the home path and duckdb's tempdir: write them sanitized |
| #420 | Rebuild bull_trout_grayling and habitat_modelling so their checks read ok |

## Measured while planning (2026-12-15)

- The two scripts write no log of their own: `scripts/0150-store.R` and `data-raw/store_key_map.R` print to the
  console and the operator redirects (`scripts/README.md` names no log convention for `0150`; `0156` was retired by
  PR #438). So #419's fix is a log the script writes, not a filter on a redirect nobody has to use.
- The leak is two things. duckdb's notice is an eight-line block, `duckdb keeps downloaded extensions and secrets in a
  temporary directory:` to `See ?duckdb_storage for details and alternatives.`, naming the session's temp directory
  (generic `/tmp/Rtmp<id>/duckdb` in earlier logs; a per-user form under the system temp root was the first of its
  kind in move 39's logs, caught at its review round 1). An update log carries the block once per connection: 7
  copies in move 39's coho and habitat_modelling updates (`grep -c`, 2026-12-15). The home path comes from a store's
  origin printed by cred and ragnar; no committed log holds one.
- Move 36's logs were not sanitized: `20261215_0150_374_{build,update,push}_fraser.log` and
  `20261215_0154_374_corpus_tag.txt` hold 3, 7, 2 and 1 lines with a per-user temp path (plan review, re-measured
  2026-12-15). They are the only committed logs from 20261016 on that do.
- Update logs hold child-process output (`Downloading cryptography`, `Installed 48 packages`, from the Python
  helper cred calls) that `sink()` and a message handler do not see: the reason `LOG=` relaunches the script.
- `.knw_path_rel()` maps one whole path; the line filter is new logic.
- `data-raw/public_sweep.py` flags a home-directory path and the owner's login name in tracked files outside `scripts/logs/` and
  `planning/archive/`, so test fixtures must not spell either.
- `.knw_path_rel()` in `R/run_ledger.R` already writes a home path as `~`; its test is the pattern the new tests follow.
- Committed logs under `scripts/logs/rag/` dated from 20261016 holding a home path: none; holding a per-user temp
  path: the four above (the first reading of this said none, wrongly: its grep missed move 36's logs).
- The four stores' build lists are in `scripts/README.md` (`habitat_modelling` twelve collections,
  `bull_trout_grayling` two, `coho` one, `peace` one).

## Plan review (planning/active/review-plan.md)

Three blockers raised and folded: the guard's starting state, the capture of child-process output, the error exit.

## Phase 1 probe (2026-12-15, m4, cred 0.17.0, on the `coho` store pulled into this worktree)

- `ACTION=query`: the result table goes to stdout; the pull message and duckdb's notice (with a per-user temp path) to
  stderr. The table's `origin` column is a home path cut by pillar to `/User…`, which a whole-path match misses.
- `ACTION=check`: the status table and the not-ok rows go to stdout, with the home path on 13 lines; the notice and the
  counts to stderr. Move 39's committed check logs print `Zotero/storage/...` because the home prefix was removed by hand.
- `ACTION=update` on a throwaway copy with `pine`'s five documents added: all 69 lines on stderr, the notice 7 times,
  no home path. No child-process line this time (`uv`'s cache was warm); move 39's update logs have them, so the
  relaunch stands (the plan's rule).
- A piped `Rscript` child keeps stdout and stderr in order, and `close()` on the pipe returns the raw wait status (768
  for exit 3), so the helper decodes it.
- `R/run_ledger.R` sources on its own under `Rscript --vanilla`.

## Choices made while building

- The guard runs from a source tree only (`devtools::test()`): the installed package R CMD check tests has no
  `scripts/`. Filter and guard share one predicate (`.knw_log_leaks()`): this machine's home, any other home
  directory path, and a per-user temp path, so a log written under another account is caught too.
- Round 1 of the review widened the predicate to two more per-user forms (a session's scratch directory under `/tmp`,
  and a home written with dashes); they are refused like other temp paths.
- A home path cut by a table's `…` is rewritten (`~…`) rather than refused, so `query` can be logged.

## The PDF reader (found at the first rebuild, 2026-12-15)

- A rebuild re-reads every PDF with the newest `markitdown` (0.1.10), which `ragnar` takes unpinned. From 0.1.6 it runs
  the words of a two-column page together. One article: 0.1.3 to 0.1.5 read 10,790 tokens (mean length 5.7); 0.1.6 to
  0.1.10 read 4,863 (13.6).
- The first `coho` rebuild: 55 documents, none dropped, `check` all `ok`, 10,519 to 11,357 chunks, documents with over
  3 % of tokens longer than 25 characters 3 to 8. The plan's acceptance (every row `ok`, the dropped list) passed it.
  Not pushed.
- `reticulate::py_require()` in the calling script did not reach ragnar's `mirai` workers. `UV_CONSTRAINT` naming
  `markitdown==0.1.5` did: `coho` at 10,508 chunks, 656,779 words against 656,973, 3 flagged documents as before,
  `check` 55 of 55 `ok`. Held in `scripts/uv_constraints.txt`; no script sets it.
- The published stores already hold some such documents from earlier updates (by the same measure, `bull_trout_grayling`
  8 of 209 and `habitat_modelling` 36 of 514; the measure also flags a few that the old reader reads alike).
- Filed: NewGraphEnvironment/cred#82.

## The rebuild as pushed (2026-12-15)

Built with `UV_CONSTRAINT` holding `markitdown==0.1.5`; every `check` row `ok`, no document dropped or added, the
members left out as at move 39's updates, each manifest entry equal to the local file.

| store | documents | chunks before -> after | words read worse by > 3 % / better by > 3 % (documents over 2,000 letters) |
|---|---|---|---|
| `coho` | 55 | 10,519 -> 10,508 | 0 / 0 |
| `peace` | 115 | 18,181 -> 16,250 | 0 / 2 |
| `bull_trout_grayling` | 209 | 31,431 -> 31,383 | 0 / 0 |
| `habitat_modelling` | 514 | 91,381 -> 89,051 | 3 / 6 |

- The measure: letters held in words of 4 to 19 letters, per document, published copy against rebuilt. The three worse
  are older scans whose text layer 0.1.5 splits inside words (`mccart1970`, 10.6 %; a Francois Lake kokanee report,
  7.4 %; a paper on spawning sockeye behaviour, 4.3 %). Either reading can be had again by rebuilding.
- `peace`'s smaller chunk count is table padding: non-space characters 8,064,753 -> 8,067,238. Some table and plot text
  reads more run together there (tokens over 25 characters 3,355 -> 3,949, no document over 3 %).

## Errors Encountered

| Error | Resolution |
|-------|------------|
| the published soul tree has no `coordinator_gate.sh check-plan` | the open-decisions section was written to the shape by hand (numbered at the margin, lettered options indented) |
| The first rebuild of `coho` and `peace` passed the plan's checks with a degraded reader | compared per document with the published store; reader held; the runs' logs removed uncommitted |
