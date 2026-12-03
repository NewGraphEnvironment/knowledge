# Task: Backlog sweep 2026-12-03 (#324)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

Sweep: 0 moves, 1 batches, 0 closures, 81/81 placed

## Decided at the gate

No plan gate in this pane: a running coordinator dispatched this park on the owner's yes, so the coordinator puts this
report to the owner, and the owner's yes to it is the go. The coordinator's plan gate never passes a sweep plan.

Mechanism, decided in the plan (2026-12-03), each open to the owner's regrouping:

- **#315 joins move 27 as batch 41**, not a move of its own: it edits `vignettes/tuning-stream-splits.Rmd`, which move
  27's batch 38 reshapes as a spoke and batch 39 rewords, and the backlog adds a move only when no open one fits. The
  alternative, a one-issue move ahead of move 27 (move 27 then waits on it), would run sooner but adds a row to a
  chain every open move already waits in.
- **#318 is a single**, not a batch: it changes no tracked file, so a batch would have no Touches path and `lanes`
  would read its move `UNKNOWN`. It needs Zotero and the Web API key with a person present, as moves 22 and 28 do.
- **#311 is a single**: move 20, which folds research files, is in flight with its three PRs already decided. The
  three re-verify issues this pass files are placed by the next pass (`/backlog-sweep` step 7: the pass does not place
  what it files), which can batch them with #311.
- **#320 and #322 are named on the gradient track** (#70's members table lists both), and **#323 on the baselines
  track** (its `track:baselines` label). #139's members table does not list #323, so `umbrella.sh next` would never
  offer it: the build adds its row, after #281, noting it follows the publish track's #276.
- **No issue for three of the thirteen flagged files:** `chinook_rearing_tuned.md` (#211 moves its old record) and
  `bull_trout_tuned.md` and `grayling_rearing_tuned.md` (pages #211 files when it lands, with pointer files at the old
  paths), as the 2026-11-24 pass decided. Five more are carried by batch 29 (#263, #264, #266, #267, #292) and one by
  #311.
- **No closures.** PR #319 left #219 open on purpose: its body still owes two uploads on Al's word.
- **#70's members table is rewritten member-first** (plan review, finding 3): `umbrella.sh` reads the member from the
  first cell, so today it reads every row of #70 but a hand-added #322 row at its foot as `?`, and `next` stops at
  `TOFILE 1`, never offering #320 or #322. The columns swap and the waits move into the tool's grammar (`#272 merged`
  for #322; the fresh waits as `<owner/repo#N> merged`); a wait the grammar cannot read moves into its row's piece,
  #322's row takes the place of order 2b with a clause on its `fdis_export.md` fold, and the FISS-harvest row becomes 2c
  (the shape in `findings.md`). #132's table has the same shape and is left for its own track (noted below).
- **#323 stays after #281 on #139**, not first: #139's table has no `waits on` column, so a #323 row ahead of #280 would
  be offered before #276 lands. Its row says it follows #276 and that its bcfishpass-derived tables fall under #76's
  open terms.

## The report

### Proposed closures

None. Each unplaced issue's premise holds on `origin/main` 490c089a (`findings.md`, "Premises").

### Moves and batches

No new move. One new batch:

- **Batch 41, where each network cuts, in the stream-splits article: #315**, joins **move 27** (#312), which becomes
  "38, 39, 41: … (4 issues)".
  - **Gate:** which `link` release the token links point at; how the parent-gradient sentence reads while `link`'s
    province-wide parent-gradient build is still open (`link` has open issues on that build and on drawing our tuned
    thresholds on the parent gradient for the review map).
  - **Why here:** the same article and site build as batch 38, after it settles the article's sections. Text and a
    table only: no rerun, and `cut_points.rds` is not rebuilt (the bundle already carries each setup's `link_run` and
    `token_cut`, which the build sentence prints).
  - **Touches:** `vignettes/tuning-stream-splits.Rmd`.
  - **Model:** move 27 keeps `fable then opus` (its hardest batch, 38, is the article redesign; batch 41 is routine
    text). Order table `headless`: `—` (the batch has a gate).

### Singles added

- #311: re-verify `research/habitat_literature.md` against `data/literature_evidence.csv`, now that the evidence gate
  passes again (move 24, PR #316) (model: sonnet).
- #318: merge the duplicate Site Card Field Guide item through the Web API, a person present, and read the six
  repeated catalogue captures before merging any; no tracked file changes (model: sonnet).

### Tracks

- **Gradient** (#70): #235 done in move 15, #317 in PR #321; #320 next, on `data-raw/sample_site_gradient_check.R`
  and `research/field_gradient.md`, which no open move holds; then #322, which also edits
  `data-raw/site_gradient_check.R`, `CLAUDE.md` and `research/fdis_export.md` (`research/fdis_export.md` is in moves 18
  and 20, `CLAUDE.md` in every open move but 18), so it follows move 20 and runs beside no open move.
- **Baselines** (#139): #280 next, then #281, then #323, once the publish track's #276 (in flight) lands the
  parameter-set tables and `research/parameter_sets.md` that #323 extends (bcfishpass-derived, so under #76's
  open terms).
- **Publish** (#301): #219's code merged in PR #319; its two uploads (`knowledge/fdis/v3`, `knowledge/thresholds/v1`)
  wait on Al's word; then #276, #302, #303 and #76. The edit drops the file's stale clause on batch 18's pass tables
  joining v3 (batch 18 is done, and #219's body already counts them).

### Ranked top three

1. **Move 20** (#272, in flight): every other open move waits on it (its `waits on` cell names move 20), and #322
   waits on its `fdis_export.md` fold. Finish it first.
2. **Move 22** (#306), once move 20 merges: its `0270` and `0150` fixes are what moves 23 and 25 build their stores on.
   Move 18 frees at the same moment and `backlog_moves.sh next` names it first (its row comes first), but its gate
   turns on whether the age tables join `knowledge/fdis/v3` before #219's upload, which waits on Al's word; take move
   22 unless that word comes first.
3. **#320 on the gradient track**, now: it edits only the two files #317 just wrote, which no open move holds, and is
   cheapest while #317's measurements are fresh. #322 follows move 20.

No recurrence found: no unplaced issue names a failure that has happened again since it was filed.

### Lanes

The draft's `lanes` output is identical to the current file's: batch 41's only path is already in move 27's Touches,
and no `waits on` cell changes. Move 20 comes first: every other open move waits on it (moves 8 and 11 wait on Al's word).
Once it merges, moves 18 and 22 can run at once, since they clash on nothing (`free`, with move 20 ticked on a copy,
names both).

### Research issues to file (not placed this pass)

Duplicate search: no issue, open or closed, re-verifies or folds any of the four files (#33, #64, #70, #320 and #322 name
them in their bodies for other work). Bodies in `findings.md`, "Research issue
bodies".

1. `research/bt_spawning.md: re-verify against what it describes` (age: verified 2026-10-02, 1,145 words)
2. `research/habitat_weights.md: re-verify against what it describes` (age: verified 2026-10-02, 1,674 words)
3. `research/ip_models.md: re-verify against what it describes` (age: verified 2026-10-01, 1,025 words)
4. `research/field_gradient.md: fold into one topic statement under the research-file check's limits` (length: 4,903
   words, verified 2026-12-02; after #320 and #322, which add to it)

### Umbrella bodies to edit (no new umbrella)

- **#312** (move 27): its pointer line reads "(batches 38, 39 and 41)", and it gains a `## 41.` section (text in
  `findings.md`, "Umbrella edits").
- **#139** (baselines track): its members table gains a #323 row after #281 (text in `findings.md`).
- **#70** (gradient track): its members table rewritten member-first, waits in `umbrella.sh`'s grammar (shape in
  `findings.md`).

### Placed count

Frozen set: 81 open issues (`findings.md`, "Frozen set"). Placed: 32 in batches of open or waiting moves (batch 41's
#315 among them), 11 move umbrellas, 13 singles (#311 and #318 new), 24 on tracks (5 umbrellas, 19 members; #320,
#322 and #323 new), and this sweep's own #324, named only on the `**Verified:**` line. None closed or transferred. None
was left open in a ticked batch.

### Also noticed, no build step

- #219 still carries the `in-flight` label for its merged branch (PR #319 said "Relates to", so no merge released it).
  Its uploads wait on Al's word either way; releasing the label is his call or the next session's on #219.
- #132's members table puts the order column before the issue column, as #70's did, so `umbrella.sh` reads every row
  as `?`; the build rewrites #70's only.
- #276 is finished on its branch (tip 0ddd7fb6, its planning archived, its result in its body), in PR #325 (opened
  2026-12-03 during this plan), and still carries `in-flight`. #323 waits on its merge.
- Move 18's gate (age tables in `knowledge/fdis/v3` before its first upload) is timed by #219's upload, which now waits
  only on Al's word.

public repo: the file and the umbrella bodies will be scanned before writing.

## Phase 1: Set up the build

- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s frozen set to
  `$GD/backlog_frozen.txt` when that file is absent

## Phase 2: Write the pass

- [x] `/backlog-sweep` step 5 (re-list against the frozen set, apply each `GO-CLOSED`, leave each `GO-NEW`; write the
  backlog edits in `findings.md`, "Backlog edits", into `planning/backlog.md`; coverage check with `SWEEP_ISSUE=324`)
- [x] `/backlog-sweep` step 6: draft #312's, #139's and #70's edited bodies from their live bodies (`gh api`), applying
  only the edits in `findings.md` and confirming each draft's diff from the live body shows nothing else, and the four
  research bodies, all under the git dir as `umbrella_*.md` (the step 6 blocks read only that glob), `UMBRELLAS=7`;
  then the scan. On a `LEAK`: rewrite the body, then stop and put the changed body to the owner under `## Open
  decisions`; file nothing

## Phase 3: File and edit

- [x] Step 7: edit #312's, #139's and #70's bodies, file the four research issues; no closure comments (none agreed); tick
  check on a copy, `lanes` (expect no new `CLASH`), the model read

## Phase 4: Commit and push

- [x] Step 8 on this branch, never `main`: `prwaits`/`unwait`, then commit `planning/backlog.md` ("Backlog pass: 0
  moves, 1 batches, 0 closures") and push the branch

## Phase 5: Review

- [ ] `/code-check` after the last edit to `planning/backlog.md`

## Phase 6: Close out

- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #324` outside any code span (no agreed
  closures)

## Validation

- [ ] Tests pass (no code changes: the coverage, tick, lanes and model checks of steps 5 and 7 stand in)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: step 5's coverage check places all 81 frozen issues; step 6's scan reads the file and every
body before anything is filed; step 7's tick check ticks every open move cleanly on a copy, and `lanes` shows no
`CLASH` the report did not name; `members_check.sh --list` on #312's new body lists #315 under batch 41; `umbrella.sh members` on #139 lists #323 and
`next` still answers #280; on #70 `members` lists #235, #317, #320, #322 and #71 and `next` answers #320.
