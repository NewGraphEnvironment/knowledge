# Code-check round 3: backlog sweep 2026-12-04 (#332)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows and evidence blocks skipped), with "A guard's
  scope, escape hatches, and remedies" and "A proxy is not the property" (its COVERAGE paragraph) read closely; none of
  the other H3s (no heading names a tool or shape this diff uses: Markdown read by a shell parser, no code changed).
- `code-check-r.md`: 0 headings read (no R in the diff).
- `code-check-shell.md`: 0 headings read (no shell added; the parser was run on the file, not changed).
- `code-check-spatial.md`: 0 headings read (no spatial code).

## The mechanism behind rounds 1 and 2

`lanes` orders work by comparing the `**Touches:**` lines of moves, so every edge it prints rests on two lists agreeing:
what a piece of work declares it edits, and what it will edit. Rounds 1 and 2 found the edges that list cannot see
(track items, singles); the round-2 enumeration then rebuilt that population, but searched each issue's body for the
literal names of the files moves 29 to 32 edit, which is the same assumption one level down: that an issue's body names
every file its work will touch. Three places the assumption still fails, and one place where the order the pass wrote
cannot be read by the session that must honour it:

1. A file edited by implication: `research/README.md` has a row per research file (every recent track PR edited it), and
   `research/fdis_export.md` restates behaviour other issues change. A body naming neither is still an edit.
2. A move's own Touches, written from its issue rather than from what the sibling PR touched (round 1's batch 27
   correction was this, and move 32 is the other half of the same issue).
3. A move that is free on `main` while this branch holds it back: `main`'s table is what sessions start from.
4. An order written only in `planning/backlog.md` prose, while the session that must honour it starts from its own
   issue body or its track umbrella's members table.

## What was checked

- `backlog_moves.sh` `list`, `next`, `free`, `lanes`, `prwaits` on the branch's `planning/backlog.md` (after
  `git fetch`): no `REFUSE`, no `UNKNOWN`; `next` and `free` name #342; 34 `CLASH` pairs, each ordered by a `waits on`
  edge; no cycle among the moves or the prose orders (#281 before 32; 29's gate for #322; 32 and #322 in sequence;
  #329 after #320, #322 and 29 to 31; #33 after 31; #228 after 32; #131 after 29).
- Every open issue (83) with labels; the in-flight claims and pushed branches; PRs #321, #325, #335, #336, #340, #341
  (closures and files); bodies and comments of the 36 enumerated issues and of #342 to #345.
- Claims of fact in the batch sections, the tracks paragraph and the singles, against `origin/main` 15a08d58:
  - `data-raw/bayesian_alignment_check.R` finds "The steps", "The settings" and "Choices with no settings key" by
    heading and holds "The settings" to every key of `inst/method/settings.csv` (lines 24-26, 262-265): true, so #131's
    new key and move 13's keys do edit `research/bayesian_alignment.md`.
  - `n_quotes` 23 at line 54: true.
  - `0280`'s `QUOTED_DEFAULT` holds both of batch 43's files (line 75): true.
  - `research/bull_trout_life_history.md` cites the habitat-literature heading (line 305), which exists (line 43): true.
  - `research/README.md` row 15 says "CH and BT": true.
  - `R/bcfishobs_match.R` matches by the FDIS collection id: true; `scripts/0310-evidence-build.R:453` calls it: true.
  - `0290` from the current evidence build, `0291` to `0293` on v2 (round 2's fix): true.
  - `research/fdis_export.md:421` cites `field_gradient.md`, as #329's line says: true.
  - #228 reads the Province's observations "through the `knw_bcfishobs_match()` path" (its body): true.
  - The closures on the `**Verified:**` line and under `## Closed and transferred` match PRs #335, #336, #340, #341.
  - Batch 27's Touches "from move 18's plan": true of the plan; PR #336 itself also edited `scripts/0299-fdis-publish.R`
    and `data-raw/fdis_age_size_check.R` and not `inst/NOTICE.md` (move 18 is ticked, so `lanes` ignores it; harmless).
- No host, home path, client or private repository name in any added line or in #342 to #345.

## Findings

- **[severity: bug]** `planning/backlog.md:106` (move 23's `waits on` `20, 22, 29, 30, 31`), `:735` and umbrella #342's
  body ("moves 13, 23, 25, 26, 29 and 30 … wait on it") — an order that can no longer be met. #307 (move 23) took the
  `in-flight` label at 14:42 UTC today, after round 2, with a comment naming branch
  `307-backlog-move-23-two-new-literature-store`; its parked plan in that worktree edits `research/README.md` (a row for
  `research/kokanee_sockeye.md`), `scripts/README.md` and `CLAUDE.md`. On `main` move 23 waits only on 20 and 22, both
  ticked, so it is the one move `main`'s table offers, which is how it was started; this branch's wait on 29 to 31
  exists nowhere a dispatcher reads until it merges. After the merge `list` reports move 23 `open` behind 29 to 31
  while it is being built, and move 31 (free now) and move 23 both edit `research/README.md` in parallel, the clash the
  owner's "new moves first" answer was given to prevent. The owner's decision stands; the fact under it moved. One of:
  hold move 23's claim until move 31 merges; or drop 29, 30 and 31 from move 23's row and say in batch 33, #342 and
  #343/#344 that move 23 went first and the second to merge takes `main`'s `research/README.md`. Until this branch
  merges, the same hole stays open for any move `main` still shows free.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `planning/active/findings.md:340-359` (the enumeration) and `planning/backlog.md:116-131`,
  `:764-790` — the enumeration's population was built by a word filter (does the body name a file of moves 29 to 32?),
  not by what each issue's change reaches, and two of its "no edge" rows are edges:
  - #277 (single, after #281, which is in flight): it adds `EB;MW` to `SP` and `AF`, `MW` to `WF`, `EB` to `TR` and
    `SLV` in `data/fdis_species_codes.csv`. `research/fdis_export.md:139` states exactly those blocks ("`SP`, `AF`
    block both absences, `SA`/`AO` block CH, `TR` … blocks char"), so by the repo's research-file rule #277 edits
    `research/fdis_export.md`, which move 29 folds, move 32 and #322 add to. Nothing orders #277 against them; it was
    counted among "the other 19: none".
  - `research/README.md`, which moves 29, 30 and 31 all edit and on which alone the owner ordered moves 13, 23, 25
    and 26 after them, is edited by every PR that adds or reshapes a research file: PR #321 (#317, the gradient track's
    last piece) edited `research/README.md`, `research/field_gradient.md` and `research/fdis_export.md`; PR #325
    (#276) and PR #341 (#280, the baselines track) each edited `research/README.md`. #320 is "next" on the gradient
    track, on `research/field_gradient.md` and not in flight, so it can start beside move 31 (free now) with the same
    clash; #322, #323, #331, #238, #241 and #242 (each named with a research file in its body) follow it. The pass
    names none of them against moves 29 to 31.
  Either order these (at least #320 and #277, the ones startable next) or write once, beside the `research/README.md`
  waits, that a track item or single sharing that file with moves 29 to 31 is not ordered and the second to merge takes
  `main`'s copy; as written, the file applies the rule to moves and not to the rest.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `planning/backlog.md:759-761` (batch 45's Touches) and umbrella #345 — move 32's Touches omit
  `CLAUDE.md` and `scripts/README.md`, which its sibling touched: PR #336, move 18, the other half of #245, edited
  `CLAUDE.md`, `scripts/README.md` and `NEWS.md` (the round-1 review corrected batch 27's Touches for the same gap).
  Move 32 changes `0250`'s behaviour (whose lines in `scripts/README.md` #281's plan also rewrites), may add a tracked
  table (one of its gate's options, which `CLAUDE.md`'s `data/` root list names) and changes what `CLAUDE.md`'s FISS
  paragraph says about the workbooks against FDIS. With them, move 32 clashes with moves 13, 23, 25, 26 and 28
  (`CLAUDE.md`) and 23, 25 and 28 (`scripts/README.md`); only move 27 waits on it, and move 32 waits on 29 alone, so
  `lanes` would print five unordered clashes it cannot see today. The tracks sentence at `:128` ("`CLAUDE.md` in every
  open move but 29 to 32") rests on the same list.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** umbrella #70's body (the gradient track's members table) and the bodies of #322, #277, #329,
  #33, #228 and #131 — the orders the pass wrote for track items and singles are in `planning/backlog.md` only, and the
  one place a gradient-track session reads its order contradicts them. #70's table says #322 "edits
  `research/fdis_export.md`, which move 20 folds" and waits on "#272 merged"; #272 merged, so by #70 #322 is free once
  #320 lands, and move 20 did not fold that file (move 29 does, by its gate's order). None of #322, #277, #329, #33,
  #228, #131, #70 or #132 names move 29, 31 or 32 (searched 2026-12-04), and #345 names #322 and #281 but not #228.
  The repo's `CLAUDE.md` ("A pointer to another issue goes in that issue's body, not a comment") puts a dependency in the
  target issue's body; a session started with `/planning-init 322` reads #322 and #70, not the backlog's prose. Write
  each order into the waiting issue's body (and #70's row for #322), or the edge holds only for whoever reads the
  backlog first.
  - **Rule:** none

No other parser defect, needless wait, wrong number, double or missing placement, or contradiction with the tree was
found; the claims of fact listed above hold on `origin/main` 15a08d58.

index, diff and changed files read from file
