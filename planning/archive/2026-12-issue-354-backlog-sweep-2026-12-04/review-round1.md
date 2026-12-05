# Code check, round 1: branch 354-backlog-sweep-2026-12-04 against origin/main 3f725956

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms`, table rows skipped (all 14: A guard that fails toward
  pass; A fixture that cannot reach the failure mode; A proxy is not the property; Verification that reads its own
  output; A guard's scope, escape hatches, and remedies; A fix lands in one of two callers that share a harness;
  Restore the bug and prove the guard fires; A shared working tree, and what generators leave in it; A wrapper's exit
  is not the work; Zero-length, empty, and unset are three different things; The probe is broken before the world is;
  Written data outlives the fix; Serialization loses meaning silently; One fact derived twice). The other 25 H3s not
  read: the diff is Markdown planning text and touches none of their tools.
- code-check-shell.md: "Paths" read; 76 not read (the diff holds no shell code).
- code-check-r.md: none read; 136 not read (no R in the diff).
- code-check-spatial.md: none read; 101 not read (no spatial code in the diff).
- Index, diff and changed files read from file.

## What was run (read-only; mutations only on copies in the scratchpad)

- The parser's `list`, `next`, `free`, `lanes` and `prwaits` on `planning/backlog.md`: all parse, rc 0, no `REFUSE`,
  no `UNKNOWN`. `next` is move 23 (#307); `free` is moves 23 and 31.
- `tick` on copies for moves 8 (#177), 32 (#345), 33 (#357) and 34 (#358): each ticks its row and every batch section
  it names (8: 13, 23, 46; 34: 48, 49), no stderr.
- `unplaced` over all 92 open issues: only #354 (the pass's own issue), #355 and #359, all three accepted.
- Every `waits on` cell against the `lanes` CLASH lines: every CLASH pair has one side waiting on the other (8/13,
  8/27, 11/34, 23/34, 25/34, 28/33, 28/34 among the new ones), matching the plan's "The lanes this pass makes".
- `planning/backlog.md` against `planning/active/backlog_draft.md`: differs only in #9001/#9002 → #357/#358 (8 places).
- Every Touches path the pass added exists on `origin/main` (except the two marked "a new").
- The umbrella bodies on GitHub: #177 (batches 13, 23, 46; #348, #349), #345 (#346, #333), #357 (#353, #352, #318),
  #358 (#337, #334 / #338) match the file's batches, members, Touches, gates and waits; issue counts in the Moves
  cells (6, 2, 3, 3) agree.
- Every issue and PR number the pass added resolves to the issue its sentence describes.
- The code claims in the `**Verified:**` paragraph against `origin/main`: `R/fiss_visits.R:49` keeps only `EF` rows and
  `:63` sums seconds over every row; `scripts/0280-literature-verify.R:148` defines its own `snapshot()`;
  `scripts/0153-reports-to-zotero.py:189` reads `numChildren`; `data/zotero_key_map.csv` has 49 data rows;
  `data/archive_index.csv`'s 2026-11-29 batch holds `fdis_sites.csv` at `081ef5be…` and the seven earlier evidence
  batches at `2de46c60…`; `inst/vignette-data/method.rds`'s `meta$md5_local` pins `081ef5be…`; `0310` reads wet's
  flow and `q-fwapg` is link's build token in the grade records. All hold. link#343 and link#490 exist for the two
  pieces of link's open work named.

## Findings

- **[security]** `planning/active/progress.md:13` and `:17` — the parked resume block names the checkout by a
  home-directory path (two lines). The repo's `CLAUDE.md` says `planning/` carries no home paths from 2026-10-16, and
  its public sweep checks `planning/active/` for local paths, so this fails that check while the branch's PWF sits in
  `active/`, and travels into the archive on `/planning-archive`. The same block was accepted in the 2026-12-03 pass's
  reviews and sits in several 2026-12 archives on `main`, so this may be a known, accepted exception; it is not in this
  round's accepted list, so it is reported for the parent to rule on. Remedy if not accepted: write the path
  repo-relative ("the knowledge checkout") or drop the `cd` line.
  - **Rule:** none

- **[fragile]** Issue bodies the pass's own findings contradict, left unedited (only #177 and #345 were edited):
  - #348's body says `v0.7.0` was tuned on fwapg's `fwa_stream_networks_discharge` and its first task is "Rebuild the
    evidence's flows from wet's discharge". `planning/backlog.md:75` and `:818` record, and `origin/main` bears out
    (`scripts/0310-evidence-build.R` FLOW reads wet's pick; `q-fwapg` is link's build token), that the evidence's
    flows already come from wet's table. Move 8's planner reads #348's body as the spec and would plan a rebuild of
    flows that are already wet's.
  - #339's title and body say the archive does not hold the `081ef5be…` copy and ask to store it; `planning/backlog.md:140`
    rewords it as a restore check because the 2026-11-29 batch already holds it (verified above). The body still
    argues for a fix that is done.
  - #177's title still reads "Rides the next retune and promotion (waiting)" while its body and Moves row now read open.
  The file is right in each case; the GitHub text a session plans from is not. (Repo convention: an issue body is
  edited when a finding changes its premise.)
  - **Rule:** none

- **[fragile]** `planning/backlog.md:870` (new) — batch 48's justification says a backticked `CLAUDE.md` "would make move
  34 wait on every open move but 29 to 31". Per `lanes`, moves 8, 11 and 33 also edit no `CLAUDE.md` (8/13, 8/23,
  11/13, 11/23, 13/33, 23/33 clash on no `CLAUDE.md` or are FREE), so the quantifier overstates; the same stale
  quantifier sits at `planning/backlog.md:153` (pre-existing, now further from true with moves 33 and 34) and
  `planning/active/task_plan.md:50`. Nothing parses it, so no tool misreads it, but it is the stated reason for
  keeping a known `CLAUDE.md` edit off move 34's Touches line, which is what the parser's lanes would otherwise have
  seen.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

No parse, tick, `next`, `free`, `unplaced` or `prwaits` defect found; no wrong issue number; no private host,
machine, client or private-repo name in the added lines beyond the first finding.
