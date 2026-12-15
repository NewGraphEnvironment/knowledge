# Task: Backlog sweep 2026-12-15 (#425)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work. This plan is the sweep's report (`/backlog-sweep` steps 0 to 4, run in this
repo); the owner's yes to it is the go, and the build below writes the file, files the umbrella and opens one pull
request that closes this issue.

Sweep: 1 moves, 1 batches, 0 closures, 80/80 placed

## Decided at the gate

No plan gate in this pane: the session was dispatched by the coordinator and parks for the coordinator's plan gate,
which never passes a sweep plan, so the owner's yes is the go.

- **#419 and #420 make a new move (50), not a fold into move 36** (mechanism, decided here). The sweep's rule puts an
  issue filed since the last pass into the open move whose batches touch its files, and move 36 (batch 54, `fraser`
  rebuilt through cred) touches the three scripts #419 edits. But move 36 carries the stores' lane's heaviest design
  gate (how a cred-built `fraser` carries each document's watershed group), and these two are small and need only move
  39 to merge; landing them first means `fraser`'s rebuild writes clean logs (that move 36 is its own umbrella, with no
  members table, is secondary). Move 45, which move 36 also waited on, merged during the capture (PR #423), after
  this report was drafted: move 50 is then move 36's one open wait. A move of their own lands the log fix before `fraser`'s
  rebuild, so move 36's logs are clean too, and move 36 waits on move 50 for the three scripts. Move 39 (#395) and move
  45 (#407) cannot take them: each has an open pull request (#424, #423), and the merge would tick a member undone.
- **The build stamps the `**Verified:**` date at the write** (UTC, the file's practice), not the report's date.
- **#420 is not folded into move 39's sitting**: move 39 is built (PR #424) and updated the stores rather than
  rebuilding them, so its check logs show #420's premise still holds, and wider.

## The report

### Proposed closures

None. Neither unplaced issue is done or disproved: #419's premise holds (the three scripts write no log of their own;
move 35 took the home path and duckdb's tempdir notice out by hand, and move 39 sanitized its logs by hand
(the home-directory prefix and the notice's temporary path) but kept the notice, so
each of its twelve committed store logs still carries the tempdir notice), and #420's holds after move 39's updates
(below).

### Moves and batches

One new move, one new batch; nothing else regrouped.

**Move 50**, umbrella to be filed (stand-in #9001 in the draft), lane W, waits on move 39, model `sonnet` (the rubric's
"well-specified work with tests in place: small fixes": a log filter and store rebuilds by a known recipe; the two route
questions are the gate's, not the build's).

**Batch 69. Store logs written sanitized, the cred-built stores' checks read ok** (#419, #420).

- Why here: one store sitting serves both. The rebuilds #420 asks for (each compared with the store it replaces by
  document counts and texts, as batches 53 and 54 do) are the first logs written through #419's fix and committed as
  written; a unit test holds the filter itself, which may reuse `.knw_path_rel()` (`R/run_ledger.R`). After move 39,
  which pushed the same four stores and edits `scripts/README.md`'s notes on them; before move 36, which
  edits the same three scripts and rebuilds `fraser` (batch 54 gains a sentence saying so).
- Gate: #419's route (a filter the three scripts share, home path to `~` and duckdb's tempdir lines dropped, or a cred issue
  asking that a store's origin print relative to the working directory, the duckdb notice filtered here either way);
  #420's route (a rebuild of each store now, or a cred issue asking that `crd_store_update()` record a kept document's
  current item version, which makes every later update read true); which stores are rebuilt (the two #420 names, or
  `coho` and `peace` beside them).
- Measured for the gate, from move 39's check logs (`scripts/logs/rag/20261215_0150_395_check_*.log` on PR #424's
  branch): `bull_trout_grayling` 111 of 209 `changed`, `habitat_modelling` 147 of 514, `coho` 13 of 55, `peace` 4 of
  115 (the four items move 39 patched). #420 measured 109 of 208 and 140 of 511 on 2026-12-07.
- Peer work: cred's open issues and pull requests on store origins and on an update's item record: none.
- Headless: `—` (the batch has a gate).

### Ranked top three

1. **Move 50** (#419, #420), once move 39's PR #424 merges. A recurrence: move 39's sitting read its logs by hand
   again (its plan carries it as a step) and still committed duckdb's tempdir notice in all twelve store logs, and its
   updates left four stores' checks reading edited items `changed`, `coho` newly (53 of 53 `ok` on 2026-12-04). It also clears move 36's way.
2. **Move 43** (#405), free now that move 38 merged (PR #421): site GeoPackages that reproduce, and fish seen and not
   caught, which move 38 left.
3. **Move 46** (#413): free; it removes one wait from each of moves 44 and 49 (44 still waits on 27, 49 on 8, 27 and
   44) and replaces two of the four research files the check flags.

### Lanes the pass makes

- `LANES-NEW: CLASH 36 50: scripts/0156-rag-dedup.R, scripts/0150-store.R, data-raw/store_key_map.R`. Move 36 waits
  on move 50 (its `waits on` becomes `35, 40, 42, 45, 50`): the ranked top three puts move 50 above it. That is the one existing row this pass changes.
- Move 50 waits on move 39 by an edge `lanes` cannot see: both write the same four stores in the bucket.
- No older batch's Touches line narrowed.

### Research files

The check flags four, all carried as before: `research/bull_trout_tuned.md` and `research/grayling_rearing_tuned.md`
by #413 (move 46), `research/flow_requirements.md` by #412 (move 47), `research/field_gradient.md` by #329 (single).
No research issue to file at the read. Run again at the go it flagged three more, `research/fdis_export.md` for length
and `research/chinook_stream_size.md` and `research/thermal_requirements.md` for age: code-check round 3 found it, and
the build filed #431, #432 and #433 for the next pass to place, as the 2026-12-12 pass did with #412.

### Umbrella to file

Title: `Backlog move 50: store logs written sanitized, the cred-built stores' checks read ok`

Body (as step 7 will file it; the members table is what `members_check.sh` reads):

```markdown
**If we do it:** a store sitting's logs are committed as they are written, and `0150 ACTION=check` on each cred-built
store reads `ok` until something really changes. **If we never do:** every store sitting reads and sanitizes its logs
by hand (move 35 did; move 39's logs still carry duckdb's tempdir notice), and the checks of four stores keep reading edited items as `changed`, so a new edit
does not stand out.

Move 50 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 50, and places it nowhere in the backlog file.

## Batch 69: Store logs written sanitized, the cred-built stores' checks read ok

**Why here:** one store sitting serves both: the rebuilds are the first logs written through the fix and committed as
written, which is its test. It runs after move 39, which pushed the same four stores, and before move 36, which edits
the same three scripts and rebuilds `fraser`, so `fraser`'s logs are clean too.

**Touches:** `scripts/0150-store.R`, `scripts/0156-rag-dedup.R`, `data-raw/store_key_map.R`, `R/run_ledger.R`,
`tests/testthat/test-run_ledger.R`; the lines of CLAUDE.md and scripts/README.md on how a store's log is written
change too, whichever pull request merges second merging `main` in.

**To decide at the plan gate:** #419's route, a filter the three scripts share (home path to `~`, duckdb's tempdir
lines dropped) or a cred issue asking that a store's origin print relative to the working directory, the duckdb notice
filtered here either way; #420's route, a rebuild of each store now or a cred issue asking that an update record a
kept document's current item version; which stores are rebuilt, the two #420 names or `coho` and `peace` beside them
(after move 39's updates: `bull_trout_grayling` 111 of 209 rows `changed`, `habitat_modelling` 147 of 514, `coho` 13 of
55, `peace` the 4 items it patched).

| issue | title |
|---|---|
| #419 | Store logs print the home path and duckdb's tempdir: write them sanitized |
| #420 | Rebuild bull_trout_grayling and habitat_modelling so their checks read ok |
```

### Placed count

The frozen set is 80 open issues (re-listed 2026-12-15, after move 38's merge closed six). 44 batched (15 of them move
umbrellas or one-issue moves), 13 single, 22 on a track, none closed, none transferred, and #425, this sweep, named on
the `**Verified:**` line. None was left open in a ticked batch. The draft's coverage check reads every one placed.

public repo: the file and the umbrella body will be scanned before writing.

### The changes to `planning/backlog.md`

The exact text is in `findings.md`, "Draft of the backlog changes": a `**Verified:**` block before "How to use this
file", move 36's `waits on` gaining `50` and batch 54 one sentence saying why, move 50's row after move 49's, batch 69's `## Order` row after batch 68's, and
batch 69's section before `## Singles`.

## Phase 1: Write the pass

- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to
      `$GD/backlog_frozen.txt` every time, replacing whatever file is there, and refuse when that section is missing or
      empty
- [x] `/backlog-sweep` step 5 (the re-list against the frozen set; each `GO-CLOSED`, `GO-NEW` and `GO-MERGED` applied as
      the step says; move 39's row is ticked by its own merge, not here), then the append from `findings.md`'s draft,
      the stand-in `#9001` kept until step 7, and the coverage check with `SWEEP_ISSUE=425`
- [x] Step 6: draft the umbrella body to `$GD/umbrella_50.md` after the go stamp, `UMBRELLAS=1`, and the public scan of
      `planning/backlog.md` and the draft; a body the scan makes us rewrite is shown to the owner again before filing

## Phase 2: File and record

- [x] Step 7: file the umbrella (title and body above, changed only where the go changed them); write its number in
      place of `#9001` in the Moves row, the `## Order` row and batch 69's carry line; the tick check on a copy; `lanes`
      on the file (the one `CLASH 36 50` the report named, move 36 waiting on move 50); the model check. No closures to
      comment
- [x] Step 8 on this branch, never the default branch: `prwaits`/`unwait` (none expected), commit
      `Backlog pass: 1 move, 1 batch, 0 closures`, push the branch

## Phase 3: Review and pull request

- [ ] `/code-check` after the last edit to `planning/backlog.md`
- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #425` outside any code span

## Validation

- [ ] Tests pass (no code changes; `test-data-dir.R` and the suite still pass on the branch)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: step 5's coverage check reads all 80 frozen issues placed; step 7's tick check ticks every
open move cleanly on a copy; `lanes` prints no clash the report did not name; step 6's scan reads the file and the
umbrella body clean.
