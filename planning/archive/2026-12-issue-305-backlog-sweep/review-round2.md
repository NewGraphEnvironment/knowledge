# Code check, round 2: #305 backlog sweep (branch diff a7a0320c...1da753ed)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped). No other
  heading applies: the diff is planning markdown only.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read (all unread); the diff holds no
  R, shell or spatial code.

## What was run

- `backlog_moves.sh list`, `next`, `lanes` on `planning/backlog.md`: rc 0; `next` is `/planning-init #272`.
  `unplaced` over the live open list returns only #311 and #305 (both accepted).
- Every `CLASH` pair `lanes` prints is covered by a `waits on` edge in one direction (22/24 by move 22's new wait).
- Umbrellas #306 to #310, #312 and #313: titles, batch headings, member tables and Touches lines against the file;
  #306's body carries round 1's `research/zotero_database.md` fix and the wait on move 24. #272's body read for #292.
- Claims checked against the tree and GitHub: #223 closed 2026-11-21 (completed); 42 `quote_not_found` in the
  2026-11-27 log; `publicationTitle` at `0270`:402; GR has no `species_group`, and `0250` filters on it; cred
  v0.9.0 (2026-11-28), v0.12.0 and v0.13.0 (2026-11-29) release dates and NEWS; `crd_store_push()` at v0.13.0
  prints only the pushed store's entry in a dry run and only the store names after the upload; PR #283 merged
  closing #140; #301's member order and labels; wet's open monthly-shape and donor-departure issues; link's open
  kokanee issue. All hold, except the first finding below.
- Public-text scan of every added line and of the eight new issue bodies for host, home-path, private-repo,
  credential and client terms: nothing beyond the `~/`-relative resume block `/planning-init` writes, which the
  repo's archives carry since November.

## Findings

- **[severity: fragile]** `planning/backlog.md:37`, `:505` and `:142` (Order row 32), and #306's body (batch 32's
  "Why here"): round 1's fix restates #290's premise as "`0150`'s cred floor is still 0.5.0" / "`0150` still checks
  only for 0.5.0", and the code contradicts it one axis over. `scripts/0150-store.R` has no single floor: 0.5.0 is
  checked only inside `if (action %in% c("build", "update"))` (lines 193-202), update also checks 0.8.1 (225),
  query checks 0.4.0 (268), and the push branch (lines 283-290), the path #290 is about, checks no cred version at
  all. A plan that "raises the floor" where the text points (line 199) to 0.13.0 leaves a push on any older cred
  printing the whole merged manifest, so #290's ask ("a push log that commits as printed") is not met by the change
  the batch describes, and the batch's "which also settles #290" reads as done. Say that push has no floor and the
  raise must cover the push branch (or every action).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `planning/backlog.md:500-501` (batch 31's Touches) and #306's body: the conditional
  `scripts/0153-reports-to-zotero.py` entry exists because `upload()` may change to return the attachment key, and
  #306's body says "`0275` and `0276` call it too", but neither caller is on the Touches line as a path. Both test
  its return as a status string (`scripts/0276-zotero-libraries-merge.py:158-160`, `res not in ("uploaded",
  "exists")`; `scripts/0275-zotero-attachments-tidy.py:107-108`), so a changed return means editing both. Batch 40
  (move 28) edits `scripts/0276-zotero-libraries-merge.py`, and `lanes` reads moves 22 and 28 as `FREE`, so the two
  can run in parallel on that file. The same miss round 1 found for `research/zotero_database.md`: add both callers
  as conditional paths (and let `lanes` set the wait), or state that `upload()`'s return stays compatible.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** #272's body, batch 29's `**Touches:**` line: the file's batch 29 Touches now names
  `research/grayling_life_history.md` (`planning/backlog.md:471-472`, #292 joining), but #272's body, which
  `/planning-init #272` reads and which carries the move's plan, still lists the batch's Touches without it (body
  last edited 2026-11-28, before this pass). The umbrella and the file disagree on what move 20 edits; edit #272's
  Touches line to match.
  - **Rule:** none

index, diff and changed files read from file
