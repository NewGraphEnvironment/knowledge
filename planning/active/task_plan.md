# Task: Backlog sweep 2026-12-15 (#441)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work. This plan is the sweep's report (`/backlog-sweep` steps 0 to 4, run on
2026-12-15 against `origin/main` 4ab6a6c1). The owner's yes to it is the go; the build then writes
`planning/backlog.md`, files the two umbrella issues and opens one pull request that closes this issue.

Sweep: 3 moves, 4 batches, 0 closures, 82/82 placed (at the build: 4 moves, 5 batches, batch 36 re-placed)

## Decided at the gate

No plan gate in this pane: the coordinator dispatched this plan (2026-12-15) and parked it for its own plan gate, which
never passes a sweep plan, so the owner's yes to this report is the go. These choices were made in the plan, the
review's corrections included (`review-plan.md`):

- **Move 46 is ticked for PR #436**, not left open: #413's pull request merged 2026-12-15 without the tick, and #413
  now carries `track:tuning-pages`, its four other keys filed as #426 to #429. A track is named on the Tracks line,
  never folded into a move, so #413 and its members are placed there.
- **#413's in-flight claim is released** in the build: it names branch `413-generated-research-pages-for-the-six-oth`,
  whose pull request (PR #436) merged and whose branch is gone, so the claim is stranded, and a claim left on the
  track's umbrella reads the track as running.
- **#413's Members table is rewritten with the issue first**, row 1 naming PR #436 in place of #413 itself, so
  `umbrella.sh next 413` reads the track (today it prints `TOFILE 1`, since its parser takes the first cell, here the
  order number).
- **The nine new issues go into three new moves and one track**, not into open moves: moves 47 (#412) and 50 (#430),
  whose files are nearest, are both parked on their own branches with their plans written, so a batch added to them
  would not be in their plans.
- **The two re-verifies are a move of their own (51) and start now**; the fold of `research/fdis_export.md` (move 52)
  waits on move 43. They share no file, and research README row edits are unordered, so batching them would only hold
  the re-verifies behind move 43 (the review's scope point).
- **The lanes the pass makes** (`backlog_moves.sh lanes` over the draft): move 52 waits on move 43
  (`research/fdis_export.md`, which move 43's open PR #439 adds to); move 53 waits on move 50 (`scripts/0150-store.R`);
  move 28 waits on move 53 (both write `data/zotero_attachment_verdicts.csv`). Move 28 is the existing row that changes:
  it already waits on move 27, which is far off, so the new wait delays nothing, and move 53 is in the ranked top three.
- **Move 44 becomes `**waiting**` on the track's last page, #429**, the state cell saying the next pass opens it once
  #429 closes (`unwait` reads only a pull request): batch 63 was placed so its figures cover every key's page at once,
  each track member's body keeps figures with #398, and `lanes` cannot see a track. Its `waits on` (13, 27, 46) stays.
- **Orders `lanes` cannot see are written where a session reads them**: the gradient track's #322 and the single #277
  come after move 52's fold (the gradient track text and #277's single line), and #365 and move 50, which both edit
  `R/run_ledger.R` and its test, land one after the other (the habitat-map track text).
- **The issue bodies that hold the new waits are edited**, as the 2026-12-14 pass did: #398 gains a blocked-by line for
  #429, and #313 a sentence for move 53.

- **Resumed 2026-12-17: what moved under the plan.** Main ticked moves 25, 26, 43, 47 and 50 after the park, closing
  #227, #287, #309, #310, #402, #403, #405, #412, #419, #420 and #430 (written under `## Closed and transferred`). #442,
  #444, #447, #448 and #449 were filed since the report and are left for the next pass. Move 25's gate left batch 36
  (#289, #285) unplaced for this sweep, so it becomes **move 54** (umbrella #453, `opus`, lane P), the batch's own
  section and `## Order` row re-carried as batch 12's were by move 17. It shares `inst/NOTICE.md`, the instructions file
  and `scripts/README.md` with moves 26, 27 and 28, and **waits on 26, 27 and 28** (the owner's answer, 2026-12-17: no
  existing row changes). #289's and #285's bodies name move 54. The prose that named moves 43's and 50's pull requests as
  open now names them merged. Umbrellas filed: #451 (move 51), #452 (move 53), #453 (move 54).

## The report

### Proposed closures

None. No unplaced issue's asks are met on `origin/main` (each premise checked, `findings.md`).

### Moves and batches

**Move 51** (new umbrella; model `sonnet`, the rubric's "doc and convention edits"; waits on none; lane AC):

- **Batch 70, `research/chinook_stream_size.md` and `research/thermal_requirements.md` re-verified: #432, #433.**
  Gate: none. Why here: one read of each file's sources in one pull request; no open move edits either file. #365's
  open PR #366 edits `scripts/0294-ch-mad-build.R`, which #432 reads, so the re-read takes the script as `main` holds
  it then. Headless: likely.

**Move 52** (its own umbrella, #431; model `sonnet`; waits on move 43; lane Y):

- **Batch 71, `research/fdis_export.md` consolidated: #431.** Gate: none; the issue allows the cited headings
  ("Placement", "The site span") to stay or their citers to move, and this pass keeps them (a plan that moves one adds
  the citers to the batch). Why here: after move 43, whose open PR #439 adds the workbook's seen fish to the file; the
  gradient track's #322 and the single #277 add to the folded file after it. Headless: likely.

**Move 53** (new umbrella; model `sonnet`, the rubric's "small fixes, mechanical sweeps", as move 39's OCR was; waits
on move 50; lane W):

- **Batch 72, a build checks an upload's file is on disk: #440.** Gate: whether `0150 ACTION=build|update` lists the
  build-list attachments whose file is absent and stops, or only the instructions file's sentence changes (`0153`
  added, the file named), the listing left to cred's open issue on naming a skipped missing file (filed beside #440).
  Why here: one edit to `scripts/0150-store.R`, after move 50 edits it. Headless: —.
- **Batch 73, `fraser`'s 68 scans OCRed: #437.** Gate: none of the work's own; the live `0275` writes and the push want a
  person present, as batch 58's did. Why here: one sitting with Zotero and the Web API key; its update of `fraser` is
  the first that needs batch 72's check, and its logs go through move 50's filter. Headless: —.

**Track tuning-pages** (#413, `track:tuning-pages`): first piece merged in PR #436 (move 46, ticked); then #426 coho,
#427 grayling (carries `research/grayling_rearing_tuned.md`, flagged for length), #428 steelhead and #429 westslope
cutthroat rearing, one page each, in that order, one at a time.

### Ranked top three

1. **Move 50** (#430, parked): a recurrence. Moves 35 and 39 each sanitized their store logs by hand, and move 35's
   first pushes carried the home path to the public branch; every store sitting until it lands repeats that.
2. **Move 43** (#405): its PR #439 is open; its merge frees move 52's fold.
3. **Move 53** (new): #440 guards a silent drop seen once (#374's build left an uploaded PDF out with no line), and #437
   brings 62 reports back into `fraser`'s searches.

Free to start now beside them: move 51 (the two re-verifies). Next on the tuning-pages track: #426 (coho rearing).

### The lanes the pass makes

- `CLASH 43 52: research/fdis_export.md`: move 52 waits on move 43.
- `CLASH 50 53: scripts/0150-store.R`: move 53 waits on move 50.
- `CLASH 28 53: data/zotero_attachment_verdicts.csv`: move 28 waits on move 53 (an existing row's `waits on` changes:
  it gains 53).
- Move 44's state changes to `**waiting** on the tuning-pages track's last page, #429`. No older batch's Touches line
  narrowed.

### Research issues

None new. The research-file check flagged six files, all carried by open issues (`findings.md`).

### Umbrellas

Two filed (moves 51 and 53), titles and bodies in `findings.md`, "Umbrella drafts", filed by the build as shown. Move
52 is its own umbrella, #431.

### Placed count

82 open issues frozen (re-listed 2026-12-15, the same set step 1 read). `backlog_moves.sh unplaced` over the draft
reads only #441, this sweep's own issue, named on the `**Verified:**` line. The nine read this pass: five batched in the
three new moves, four on the tuning-pages track; no closure, no transfer. None was left open in a ticked batch.

Public repo: the file and the umbrella bodies will be scanned before writing.

## Phase 1: Write the pass

- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to `$GD/backlog_frozen.txt` every time, replacing whatever file is there, and refuse when that section is missing or empty
- [x] Apply `findings.md`'s "Draft" diff to `planning/backlog.md` (`patch -p1` from the repo root; where `main` moved under it, make the same edits by hand), `#9051` and `#9053` standing in for the two umbrellas
- [x] `/backlog-sweep` step 5's re-list against the frozen set, then each `GO-CLOSED`, `GO-NEW` and `GO-MERGED` applied as a fact to the patched file (a closed tuning-pages member is written "done in PR #N" on the Tracks line, not under "Closed and transferred"); the coverage check with `SWEEP_ISSUE=441`
- [x] `/backlog-sweep` step 6: draft the two umbrella bodies from `findings.md` to `$GD/umbrella_51.md` and `$GD/umbrella_53.md` after the go stamp, `UMBRELLAS=2`, then the public scan of `planning/backlog.md` and both drafts
- [x] Step 7: file the two umbrellas (titles and bodies as `findings.md` shows), replace `#9051` and `#9053` in the file with their numbers, run the tick check on a copy, the lanes, and the model read; post no closure comment (none agreed)
- [x] Release #413's stranded claim with `gh_claim_release` (`gh_rest.sh`; a 404 is done), once PR #436 still reads merged
- [x] Rewrite #413's `## Members` table with the issue first (`| issue | order | what | status |`), row 1 naming `#436` in place of `#413 (its pull request)`; then `umbrella.sh next 413` prints `NEXT #426` (or the first member still open)
- [x] #398's body gains `- [ ] Blocked by the tuning-pages track's last page, #429 (#413's members), whose page its figures also draw; added by the 2026-12-15 second pass (#441).`; #313's body gains a sentence that move 28 waits on move 53 (`data/zotero_attachment_verdicts.csv`), naming the new umbrella
- [x] Step 8 on this branch, never the default branch: `prwaits`/`unwait` for any row whose PR merged, then commit `planning/backlog.md` ("Backlog pass: 3 moves, 4 batches, 0 closures")
- [ ] `/code-check` after the last edit to `planning/backlog.md`
- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #441` outside any code span

## Validation

- [ ] Tests pass (no code changes; `planning/` only)
- [ ] `/code-check` clean (once over the branch)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: `backlog_moves.sh unplaced` over the written file against the frozen set reads only #441;
`lanes` prints no `CLASH` or `UNKNOWN` beyond the three named above and those the file already prints; the tick check
ticks every open move cleanly on a copy; the public scan of the file and both umbrella drafts reads clean;
`umbrella.sh next 413` names the track's next member; the gradient track text and #277's single line name move 52, and
the habitat-map track text names move 50; `backlog_moves.sh next` names the next move.
