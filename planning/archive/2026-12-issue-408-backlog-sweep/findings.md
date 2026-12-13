# Findings — Backlog sweep 2026-12-12 (#408)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## Measurements (2026-12-12, `origin/main` e7e26f67)

- Open issues: 87. The file left one unplaced, #407 (filed 2026-12-12 at move 42's gate), besides this sweep's own #408.
- #407's premise on `origin/main`: `DOC_RE` (`scripts/0153-reports-to-zotero.py`) still lists `xls` before `xlsx` with no
  terminator, and `sort_reports()` puts a report whose parent holds a stored file in `filed`, which the main loop never
  visits. Move 42's PR #409 (open) ends the match at the closing quote, adds `data-raw/ecocat_links_check.py` and case
  (ag) in `data-raw/zotero_upload_check.py`, and attaches nothing to a filed report; its body names the backfill and the
  `.xlsm` href of report 49120 as #407's.
- Other repos reading `0153`: an org code search finds only this repo's files, the report template's NEWS and our
  conventions repository's Zotero key helper; none has open work on it.
- Research-file check (`research_check.sh`): five files flagged. `bull_trout_tuned.md`, `chinook_rearing_tuned.md`,
  `grayling_rearing_tuned.md` (words; carried by #211, batch 20), `field_gradient.md` (words; #329) and
  `flow_requirements.md` (age: verified 2026-10-09, limit 60 days, first flagged on 2026-12-08). No open issue proposes
  re-verifying it (search for `flow_requirements`).
- `data/literature_evidence.csv` holds 1,304 data rows; 429 have `variable` `instream_flow`, `depth` or `velocity`, 38
  of them after data row 1070 (rows 1146 to 1304). That is 33 GR rows (depth and velocity, rows 1185 to 1304, from
  12 sources) and 5 FISH `instream_flow` rows (from `ministryofforests2022Environmentalflow` and
  `iacarella_etal2025Geospatialindicators`). `research/flow_requirements.md` says "GR and WCT have none in any source
  read", and its `research/README.md` row says "none for GR and WCT". Latest gate log:
  `scripts/logs/habitat/20261206_literature_verify.csv`.
- Comments since the 2026-12-07 pass: claim comments, and one substantive comment on #348 (2026-12-11). It says
  wet's annual pick joins link's minimal network by `linear_feature_id`; no link bundle yet reads wet's discharge with
  the main-stem fill on the minimal network; the retune would pick between `default`'s method table and
  `default_tuned`'s; and wet's blended build, merged and not uploaded, moves the annual pick at 10,656 segments. It is
  folded into batch 46 and move 8's state.
- Claims on 2026-12-12: moves 13 (#232), 35 (#382), 38 (#394) and 42 (#399) are in flight; #374, #313 and #177 are not.
- Lanes over the draft (`backlog_moves.sh lanes`, `BACKLOG_ROOT` set): rc 0; new clashes `28 45`, `36 45` (`0153`) and
  `42 45` (`0153`, the upload check); no `UNKNOWN`.
- Coverage of the draft (`backlog_moves.sh unplaced`): only #408, which is exempt.
- Placed count: 51 in open moves, 22 on tracks, 13 singles, 1 (this sweep).

## The draft

`planning/active/backlog_draft.md` is `planning/backlog.md` (blob `8da0e48c`) as this pass would leave it: the new
`**Verified:**` block, move 45's row, `45` in the `waits on` of moves 36 and 28, move 8's state cell, order row 64 and
batch 46's gate in the `## Order` table, batch 46's prose, and section 64. Phase 1 writes it.

## Frozen set

#1
#3
#4
#11
#15
#16
#33
#51
#63
#64
#70
#71
#72
#85
#90
#101
#131
#132
#139
#148
#162
#177
#180
#186
#199
#203
#209
#210
#211
#219
#227
#228
#232
#238
#239
#241
#242
#243
#246
#275
#277
#285
#287
#289
#291
#295
#299
#301
#302
#303
#309
#310
#312
#313
#315
#318
#320
#322
#329
#348
#349
#351
#355
#361
#365
#372
#373
#374
#375
#376
#381
#382
#384
#385
#386
#387
#391
#394
#395
#397
#398
#399
#402
#403
#405
#407
#408

## Errors Encountered

| Error | Resolution |
|-------|------------|
