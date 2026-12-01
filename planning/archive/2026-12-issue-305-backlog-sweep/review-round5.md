# Code check, round 5: #305 backlog sweep, the closing enumeration (branch diff a7a0320c...ea93a0b6)

## Checklist read

- `code-check-python.md`: in full (9 headings).
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows skipped). No other heading applies: the
  diff is planning markdown only.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read (all unread); the diff holds no R,
  shell or spatial code. The parser run below is soul's, not this diff's.

index, diff and changed files read from file

## What was run

- `git show ea93a0b6`: the fix commit changes `planning/backlog.md` lines 80, 86-88, 140, 467-469 and 585, plus
  `progress.md` and the round-4 file; #310's body was edited outside git.
- `backlog_moves.sh list`, `next`, `free`, `lanes`, `prwaits` on `planning/backlog.md` at ea93a0b6: rc 0 each, no
  stderr. `next` is `/planning-init #272`; `free` is #272 (lane K) and #308 (lane O). `unplaced` over the 79 open
  issues returns #311 and #305 (both accepted).
- `tick` on a fresh copy for each of the 12 open moves (#177, #180, #232, #270, #272, #306, #307, #308, #309, #310,
  #312, #313): rc 0 and `TICKED` with the expected batches each time (`#272`: batches 29, its batches cell's new
  parenthetical read past the colon). One copy's diff checked by eye: the row and the batch section's box flip, nothing
  else.
- `free` simulated on a copy across the tick order 24, 20, 22, 23, then 13, 25, 26, 27: it offers 26 alone after 25,
  27 alone after 26, 28 alone after 27 (#270 throughout, lane I, no clash with any of them).
- `gh pr view 293`; `gh issue view` for #261, #263 to #269, #292, #272 (body and comments), #305, and the bodies of
  #306 to #310, #312, #313.
- A script parsing every backticked span of each umbrella's batch section and its members table against the file's
  batch section and Order row; every tracked file at the root of `data/` grepped in `CLAUDE.md`.

## Step 1: each line ea93a0b6 changed, true and parsed

| line | statement | verdict |
|---|---|---|
| 80 | move 20: 9 issues; PR #293 closed four | held: PR #293 merged 2026-11-28T21:58Z, `closingIssuesReferences` #261, #265, #268, #269, each closed 21:58Z; `list` and `tick` read the row |
| 86 | move 26 waits on 13, 20, 22, 23, 25 | parses; 22 added directly (it was reached through 23 before): ordered as before |
| 87 | move 27 waits on 13, 20, 22, 23, 25, 26 | parses; orders the new 26-27 clash |
| 88 | move 28 waits on 13, 20, 22, 23, 25, 26, 27 | parses; orders the new 26-28 clash |
| 140 | Order row 29's gate: decided 2026-11-28 in #272's plan; anchor moved, not retired; three PRs, first merged (PR #293: four), then #263, #266, #267, then #264, #292 | held: #272's `## Plan` ("Decided in the plan (2026-11-28)", first PR #261, #265, #268, #269 with the anchor moved; next #263, #266, #267; last #264 and the issue for `grayling_life_history.md`, which is #292) |
| 467-469 | batch 29's section: the same decisions; PR #293 merged 2026-11-28 and closed the four | held, as line 140 |
| 585 | batch 37's Touches gains `CLAUDE.md` | parses (`CLAUDE.md` exists at the root; `lanes` prints no UNKNOWN) |
| #310 body | Touches gains `CLAUDE.md` "(its `data/` list names each tracked table at the root of `data/`)" | **false** (finding 2) |

## Step 2: every `CLASH` pair `lanes` prints, and cycles

31 pairs (28 before; 22-26, 26-27 and 26-28 are new); every one ordered by a direct `waits on`:

| pair | ordered by |
|---|---|
| 8 27 | 8 waits on 27 |
| 13 20, 13 22, 13 23 | 13 waits on each |
| 13 25, 13 26, 13 27, 13 28 | each waits on 13 |
| 18 20 | 18 waits on 20 |
| 20 22, 20 23, 20 25, 20 26, 20 27, 20 28 | each waits on 20 |
| 22 23, 22 25, 22 26, 22 27, 22 28 | each waits on 22 |
| 22 24 | 22 waits on 24 |
| 23 25, 23 26, 23 27, 23 28 | each waits on 23 |
| 25 26, 25 27, 25 28 | each waits on 25 |
| 26 27, 26 28 | each waits on 26 |
| 27 28 | 28 waits on 27 |

Cycles: none (no move reaches itself through `waits on`); every move a cell names is a row. The accepted ordering rule
holds on every pair among 22 to 28: the later-numbered move waits, except 22 on 24 and 23 on 22 (the ranked order).

## Step 3: umbrella bodies against the file

| umbrella | batch | Touches paths | members | verdict |
|---|---|---|---|---|
| #306 | 31 | same five paths (the body's extra spans are prose after the list) | #278, #286 | match |
| #306 | 32 | same six paths | #14, #130, #290 | match |
| #307 | 33 | match | #275, #304 | match |
| #308 | 34 | match | #282 | match |
| #309 | 35 | match | #287 | match |
| #309 | 36 | match | #285, #289 | match |
| #310 | 37 | same six paths, `CLAUDE.md` now on both | #227 | match (its parenthetical: finding 2) |
| #312 | 38 | match | #1, #291 | match |
| #312 | 39 | match | #299 | match |
| #313 | 40 | same ten paths | #295 | paths and members match; its wait list is stale (finding 1) |
| #272 | 29 | match | nine, as Order row 29 | match |

Moves rows' issue counts (9, 5, 2, 1, 3, 1, 3, 1) equal their batches' member counts in the Order table.

## Step 4: round 4's rows the fixes could change

| round-4 row | verdict now |
|---|---|
| step 1, batch 29 (`bayesian_alignment_check.R`, `test-tune_repick.R`: on move 8, which waits on 27, which waits on 20) | holds |
| step 1, batch 29 (`settings.csv` on 13 and 27, `0230` on 18, all waiting on 20) | holds |
| step 1, batch 29, "four members already closed by PR #293" | resolved: lines 80, 140, 467-469 now say so |
| step 1, batch 32, `research/README.md` (26 ordered with 22 through 23) | holds, now directly: 26 waits on 22 |
| step 1, batch 33, conditional files (24, 25, 26, 28 each ordered with 23) | holds |
| step 1, batch 35, verdicts and `0275` (28 waits on 25 and 22) | holds |
| step 1, batch 37, `CLAUDE.md` | resolved: on the line; its clashes with 13, 20, 22, 23, 25, 27, 28 all ordered |
| step 1, batch 38, `0335` on move 13 (27 waits on 13) | holds |
| step 1, batch 40, members CSVs and `0270` (28 waits on 23 and 22) | holds |
| step 2, batch 29's members and gates | held (step 1 above) |
| every other row of round 4's steps 1 and 2 | taken as standing |

## Step 5: statements the fixes left contradicted

- File prose: the only wait statements after line 455 are batch 31's "move 28 ... waits on this move" (line 497, true),
  batch 32's "move 22 waits on move 24" (true), batch 34's "waits on nothing" (true: move 24's cell is `—`), and Order
  row 34's "so it waits on nothing" (true). No `why here` cell names a wait the fix changed. No count changed.
- `progress.md`'s round-4 entry: true. The round-3 entry ("waits on 13, 20, 22, 23, 25 and 27") is a dated record.
- #313's body: contradicted (finding 1).

## Findings

- **[severity: fragile]** #313's body, batch 40's Touches parenthetical: it says "through these files this move waits on
  moves 13, 20, 22, 23, 25 and 27", written in round 3. Since ea93a0b6, move 28 also waits on 26 (file line 88),
  through the same `CLAUDE.md` the parenthetical names, now on batch 37's line. Step 4 of round 4 verified this body as
  matching; the fix changed the waits it restates and left it. `free` reads the file, so the order holds, but the
  umbrella a session plans move 28 from now states a wait list the file contradicts. Add 26 to the list (or drop the
  list and point at the file's `waits on` cell).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a restatement of a member list that must
    track the source it compresses)

- **[severity: fragile]** #310's body, batch 37's Touches: the new parenthetical says `CLAUDE.md`'s `data/` list
  "names each tracked table at the root of `data/`". It does not: seven tracked CSVs at the root of `data/` appear
  nowhere in `CLAUDE.md` (`fdis_maturity_check.csv`, `fdis_size_breaks.csv`, `fdis_species_codes.csv`,
  `fdis_summary_ch_bt.csv`, `fiss_evidence_reconcile.csv`, `fiss_fdis_overlap.csv`, `fiss_stage_vs_class.csv`), nor
  does `context_bowron_mcgregor.md`. The conclusion (`CLAUDE.md` on the line) still holds on round 4's evidence that
  every PR adding an analysis table there since #229 edited the list, so the order is unaffected; only the quantifier
  is false. Reword to what was measured, for example "its `data/` list names the analysis tables added there, each
  with its script and research file".
  - **Rule:** none (agent-operations §3, "Treat `every`, `each`, `all N` ... as words to check")
