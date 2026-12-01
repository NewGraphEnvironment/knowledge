# Code check, round 1: #305 backlog sweep (branch diff against origin/main a7a0320c)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped). No other
  heading applies: the diff is planning markdown only.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read; the diff holds no R, shell or
  spatial code (all headings unread: every one).

## What was run

- `backlog_moves.sh list`, `next`, `free`, `lanes` on `planning/backlog.md`: all rc 0. `next` is `/planning-init #272`;
  `free` is moves 20, 24, 28. `unplaced` over the live open list returns only #305 and #311 (both accepted).
- A tick of every open move (8, 11, 13, 18, 20, 22 to 28) on a scratch copy: every one `TICKED`, nothing on stderr.
- Every `CLASH` pair `lanes` prints is covered by a `waits on` edge in one direction.
- Umbrellas #306, #307, #308, #309, #310, #312, #313 read back: titles, batch headings and member tables match the
  Moves row and the batch sections (31 to 40). #311 is a research issue, unplaced as accepted.
- Every existing backticked path on the new batches' Touches lines exists; every missing one is after "a new".
- Factual spot checks against the tree and GitHub: 42 `quote_not_found` in the 2026-11-27 log; `0150`'s cred floor
  0.5.0 at `scripts/0150-store.R:199`; `publicationTitle` at `0270`:402; `0250`'s filters at 242 and 253;
  `research/grayling_life_history.md` added by #140 (PR #283, merged); PR #212 merged; 5 PNGs in `research/fig/`;
  #292 in #272's body; 11 singles. All hold, except the two below.
- Public-text scan of every added line for host, home-path, private-repo and credential terms: nothing.

## Findings

- **[severity: fragile]** `planning/backlog.md:41` and `:650`: "#223 closed since the last pass" is contradicted by
  GitHub. #223 closed (completed) on 2026-11-21, three days before the 2026-11-24 pass, whose `**Verified:**`
  paragraph is "the last pass"; that pass left it in the singles. The record says a closure happened in a window it
  did not, which a later sweep reading the `**Verified:**` trail would take as true. Write it as closed on 2026-11-21,
  missed by the 2026-11-24 pass.
  - **Rule:** none

- **[severity: fragile]** `planning/backlog.md:36-38`: the `**Verified:**` paragraph lists "`0150`'s push prints
  cred's whole merged manifest" among the premises checked and holding, while the same paragraph (and the Plan
  review's B1, and batch 32) says cred 0.9.0 already prints only the pushed store's entry. `0150` only calls
  `crd_store_push()` (`scripts/0150-store.R:280`, `:284`), so what it prints is cred's, and on any cred at or above
  0.9.0 the listed premise is false. It holds only for a cred below 0.9.0, which the 0.5.0 floor still admits; the
  sentence should say that, or the premise should come out of the "checked" list.
  - **Rule:** none

- **[severity: fragile]** `planning/backlog.md:498-511` (batch 32) and `:539` (batch 34): a lane clash `lanes` cannot
  see. Batch 32 drops `0150`'s copy of `snapshot()` and its check in `data-raw/zotero_copy_check.R`, and
  `research/zotero_database.md:27` states that the guard is in `0150`'s copy, with its measured pieces below; that
  sentence goes stale with batch 32 and is the move's to revise, but batch 32's Touches line omits the file. Batch 34
  (move 24) touches the same file, and moves 22 and 24 read `FREE` and can run in parallel (`free` lists 24 now; 22
  waits only on 20). Add `research/zotero_database.md` to batch 32's Touches and let `lanes` decide which waits.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

index, diff and changed files read from file
