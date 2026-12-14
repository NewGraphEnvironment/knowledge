# Code-check round 2 of #408's backlog pass (2026-12-12)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms` (table rows and evidence blocks skipped). Of
  `## Rules that stand alone`, `## Security` and `## Spreadsheets and PDFs`, none read: no heading there names a tool,
  shape or pattern this text-only diff uses (19 headings not read).
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read. The diff holds no R, shell or
  spatial code, and every index heading in them names a tool or pattern the diff does not use.

## Clean

No issues found.

What was checked, each against its source, on the branch at 44ea7a6e (origin/main merged at 5d9d1a74, move 13 ticked):

- **The new text against the merged file.** Move 13's row reads `done: …/pull/410` and batch 20's carry line is
  ticked; nothing in the branch's new text tells a reader to wait on or do anything move 13 has done. Batch 64's list of
  moves that also edit `CLAUDE.md` and `scripts/README.md` still names move 13. That is stale now, but it only tells a
  later move to merge `main` in, so it misleads no one about what to do next. The 2026-12-12 `**Verified:**` paragraph's
  "#211 (batch 20)" carry and "move 42's open pull request" are dated provenance (the round-1 accepted tradeoffs). Move
  8's state cell, Order row 46's gate and batch 46's prose name the same wait and the same method-table question, so
  they agree with each other. Move 45's row, Order row 64 and batch 64's gate agree too.
- **Parser on a copy** (`BACKLOG_ROOT` set, the published `backlog_moves.sh`). `list` reads move 45 as `open`, waiting
  on `42`, model `sonnet`. Moves 36 and 28 end in `42, 45`. `free` prints #382, #394 and #407; `next` prints #382;
  `prwaits` is empty. Every Order row has 7 cells. `lanes`, diffed against the file at 5d9d1a74, adds only lines naming
  move 45: `CLASH 28 45` and `CLASH 36 45` (`scripts/0153-reports-to-zotero.py`) and `FREE` with every other open
  move, and no `UNKNOWN`. Each of the 13 open moves was ticked on its own copy, and each printed `TICKED` with its
  batches. #407's tick flips row 45 to `done:` and ticks batch 64's carry line, and after it moves 36 and 28 keep `45`
  in `waits on` as satisfied.
- **Move 45 runs free beside move 35.** That pairing was checked against move 35's branch. It touches none of `0153`,
  `data-raw/zotero_upload_check.py` or `data-raw/ecocat_links_check.py`. It edits `CLAUDE.md` and `scripts/README.md`,
  which batch 64 names in words, but no line there on `0153`. Its progress records the merges as live, so batch 64's
  "already live" holds. cred 0.17.0's `crd_store_build()` ingests PDFs only, so batch 64's "no store ingests" the
  spreadsheets and documents holds.
- **#407's premise on the merged tree.** `DOC_RE` (`scripts/0153-reports-to-zotero.py:79`) now ends at the closing
  quote and does not list `xlsm`. `sort_reports()` still sets filed reports aside. Both data-raw checks are present.
  Batch 64 and #407's body agree on the count, the attach pass and the `.xlsm` decision.
- **#412's body against its sources.** These were re-derived with `csv`, data row N being file line N+1:
  - The evidence table has 1,304 data rows. 429 have `variable` `instream_flow`, `depth` or `velocity`. 38 of those
    fall after row 1070, in rows 1146 to 1304.
  - Those 38 are 17 GR depth rows and 16 GR velocity rows (from row 1185, from 12 `citation_key`s), and 5 FISH
    `instream_flow` rows (rows 1146 to 1150, from the two keys findings.md names).
  - GR's only `instream_flow` rows (996 to 1000) are `kind = none`.
  - The research file's header names rows 687–1070, seven earlier rows and the 2026-10-11 gate log. It gives the
    collection 40 items, and `data/flow_members.csv` holds 26 data rows.
  - Its `research/README.md` row says "none for GR and WCT" and names Ptolemy's standards as the generic floor.
- **Issue states.** #407, #408, #411 and #412 are open. #399 closed 2026-12-12, and #211 and #232 closed 2026-12-13.
  The file names #411 and #412 only in provenance, as intended.
- **PWF against the log.** Phase 1's six ticked boxes match d6edf68f (pass commit, draft removed), 2146c31a and
  7eca1d51, and the branch at d6edf68f is on origin. The `/code-check` and `/planning-archive` boxes are open, as
  expected. progress.md's resume entry matches what landed: the merge of PR #409, `GO-CLOSED: #399`, `GO-NEW: #411`,
  #412 filed, and the two clashes. The local branch is two commits ahead of origin (round 1's commit and the
  origin/main merge), which `/gh-pr-push` sends.
- **Public text.** The branch's diff names no private repository (0 hits for the conventions repository's name after
  7eca1d51) and no host, and has no absolute home path. The `~/Projects/repo/knowledge` in the resume block matches 31
  archived resume blocks.

index, diff and changed files read from file
