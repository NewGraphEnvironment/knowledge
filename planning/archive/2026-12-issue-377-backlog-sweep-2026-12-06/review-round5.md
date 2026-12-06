# Code-check round 5 of #377

## Checklist read

- code-check-python.md: in full (index text; no Python in the diff)
- code-check-r.md: by heading; none of its sections names a tool, shape or pattern this diff uses (no R code), all skipped
- code-check-shell.md: by heading; read "A failed `git fetch` leaves the comparison you make next reading stale refs" (applied: fetched before comparing with `origin/main`); the rest skipped, as the diff holds no shell
- code-check-spatial.md: by heading; none applies (no spatial code), all skipped
- code-check.md: the prose of the H3s under `## Mechanisms`, with "One fact derived twice" and "A guard's scope, escape hatches, and remedies" applied to the copies of each wait and to the merge resolution

Index, diff and changed files read from file.

## What was checked

- Merge resolution: `git diff origin/main HEAD -- planning/backlog.md` (after `git fetch`) holds only this pass's lines: the
  new `**Verified:**` block, move 11's and move 28's waits-on cells, Moves rows 35 to 37, Order rows 52 to 55, batch 47's
  "twelve", batch sections 52 to 55, and the three closed lines. Main's tick of move 34 (row 34 and batches 48 and 49's
  `- [x] Carried by move 34 ... (merged in .../pull/379)`) is kept; no line of `da530db1` is lost.
- Parser: `list`, `free` (#345, #357, #369), `next` (#345), `lanes` (the seven pairs, CLASH 11/36, 28/35, 28/36, 33/35,
  35/36, no UNKNOWN), `prwaits` (none) all read the file; `unplaced` against the frozen set prints only #377, and against
  the live open list only #377 and #380 to #387 (filed after the report); `tick` on a copy for #382, #374 and #369 flips
  each row and its batch sections (52, 53; 54; 55), and `next` on the ticked copy still reads.
- Batch 47's "twelve" matches `list`'s move 28 row (13, 20, 22, 23, 25, 26, 27, 32, 33, 34, 35, 36).
- Closed lines: #264, #292, #344 closed 17:49 UTC, PR #378 merged and closes all three; #334, #337, #338, #358 closed
  18:07 UTC, PR #379 merged and closes all four. #371 to #376, #369, #357 and #382 are open; #357 carries `in-flight`.
- Move 34's merge against this pass's sentences: `data-raw/store_key_map.R` and the key map's `twin_same` column are now
  on `main`; "which move 34 writes, so the move waits on it" still holds as a met wait. Batch 52's counts hold on main's
  map (283 `fraser` rows, 11 `twin_same` TRUE, so 272; `fraser` rows still `ambiguous`; `0153` still skips ambiguous ids
  and has `--from-store`; `0152` still dedups by harvest report id). Pine's FWCP entry joins `WVTFGPUT` while
  `data/grayling_members.csv` cites the other item's key, so the merge does change one of `pine`'s keys, as batches 52
  and 53 say. Batch Touches still cover the files #372 to #376 edit beside the instructions file and `scripts/README.md`,
  named in words by design.
- #382's live body matches `task_plan.md`'s copy word for word (quote markers aside) and states nothing move 34's merge
  falsified. #372 to #376 and #369's bodies name move 34 only as the source of their findings.
- `progress.md`'s entries match the git log (round 1 in `59df8a5a`, round 3 in `b2c77c95`, round 4 in `3bd4a2b7`, the
  move 34 merge in `80e670c1`; PR #378 at 17:49 UTC and PR #379 at 18:07 UTC).

## Clean

No issues found.
