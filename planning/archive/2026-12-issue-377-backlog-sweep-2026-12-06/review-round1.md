# Code-check round 1 of #377 (backlog sweep 2026-12-06)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (tables and evidence blocks skipped); none of the 27 other headings read.
- `code-check-shell.md`: "`grep -c` prints the count AND exits 1 when it is zero", "A list read page by page repeats an item when the list grows between pages" (from the index; their trap does not reach this diff); the rest not read.
- `code-check-r.md`: no heading read (the diff holds no R); all others not read.
- `code-check-spatial.md`: no heading read (no spatial code); all others not read.

Index, diff and changed files read from file.

## What was checked

- Parser (`backlog_moves.sh` in the skills repository's published tree): `list`, `lanes`, `free` and `next` exit 0 on
  `planning/backlog.md`. `list` reads moves 35 (#382: 33, 34), 36 (#374: 35) and 37 (#369: none), and the new
  waits-on cells of moves 11 (`10, 34, 36`) and 28 (`..., 33, 34, 35, 36`). `lanes` prints exactly the seven new CLASH
  pairs the report names (11-36, 28-35, 28-36, 33-35, 34-35, 34-36, 35-36). Move 37 is FREE against every move, and no
  pair involving a new move is UNKNOWN. `free` gives #344, #357, #358, #369. `unplaced` against the 87-issue frozen set
  prints only #377. Against the live open set it prints #377, #380, #381, #383 and #384, all filed after the report
  (#383 is the research issue, left for the next pass by design, and #384 was filed at 17:46Z). `tick` on copies
  for #382, #374 and #369 each flips its row and ticks batches 52+53, 54 and 55, carry line and all.
- Claims against the live issues and `origin/main`: #372's 29/20/8 counts, the FWCP pair (the cited key is the
  `grayling_members.csv`/`literature_evidence.csv` key, and `pine`'s copy joins the other item, as the move-34 branch's
  map script shows), #373's 283 to 272, #374's nine extent collections and its three scripts, the `0152` and `0153 --from-store`
  harvest-name reads, #375's five keys and `0150 ACTION=build`, #376's 5 unjoined documents and 117 renamed, the
  Stuart & Chislett `replace` row, #369's citers (three `data-raw/parameter_sets_*.R` scripts, `research/habitat_literature.md`'s
  "Spawning" cite) and the three guarded blocks: `parameter_sets_score.R`'s `rule_block()` and
  `parameter_sets_spawn_score.R`'s `block()` each read to the next level-2/3 heading, so "each ending where it ends now"
  is the right condition. All hold.
- #371's line: #301's #219 cell now reads `#365 merged` (`umbrella.sh next` rc 0, ends RUNNING #365). #177, #180 and #232
  carry no labels. `members_check.sh --list` reads every member of all three, #232's `## Batch 20:` form included.
- #382's body against the report: the only difference is the dropped repeated sentence. #383's body matches the
  report word for word. #382's members (`--list`) are #372, #373 (52) and #375, #376 (53).
- Touches: every member issue's named files are on its batch's line, or named in words under the line-edit rule
  batch 48 extended (CLAUDE.md, `scripts/README.md`, `research/README.md`). Every tracked file naming one of #372's
  parent item keys (besides historical logs) is on batch 52's line.
- Public text: no host, machine name, port, credential path, client or project identifier, or private-repo link in
  the diff. The Resume block's `~` path is the form CLAUDE.md allows (`.knw_path_rel()`: "under `~`, never a home
  path"), as in every parked progress.md since 2026-12.

## Note (not a defect of this diff)

`main` moved during this review: PR #378 (move 30, #344) merged at 17:49Z and v0.10.3 was released at 17:51Z. `main`'s
`planning/backlog.md` had not yet had move 30's tick (read 17:52Z), so `next` on either file offers the now-closed
#344. The branch does not touch move 30's row or batch 43, so a `git merge origin/main` before the PR is clean either
way. Re-read origin before the PR (feature-workflow, "Re-read origin before you open the PR") and confirm move 30's
tick has landed on `main`.

## Clean

No issues found.
