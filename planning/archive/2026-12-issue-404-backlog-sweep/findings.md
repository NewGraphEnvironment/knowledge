# Findings — Backlog sweep 2026-12-07 (#404)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## Measurements taken during the read (2026-12-07)

- Step 2 comments that mention fish not caught, across the five groups' `data/<wsg>/fiss_step2_fishcoll_<wsg>.csv`
  (pattern `not captured|not caught|observed <digit>|seen but`): 24 rows. 19 at 10 sites record fish observed and not
  caught: COTR 52804:166, 54161:14; PINE 52789:1, 58778:3 (two rows); UPCE 51767:8, 52772:38, 52772:39 (six rows),
  52772:40 (four rows), 52772:44, 52772:90. The other 5 are report 48977's "Only targeted BT, RB, GR; other species were not
  captured". Missed by the pattern: 58778:3's grayling row, "1 fish observed, 1 caught." under a total of 2, so 19 is a
  floor. Some 52772 rows note observed fish beside a total that may or may not hold them.
- `data/fiss_evidence.csv` at those sites: 4 rows (52772:39 BT 1, 52772:40 GR 1, 52772:44 GR 1, 58778:3 GR 2). Only
  58778:3's GR row counts an observed fish. 51767:8 is not in the table, though `data/fiss_site_species.csv` carries it
  twice (electrofishing and visual observation above water), each with `n_caught` 7.
- Move 35's `peace` rebuild log (its branch, `scripts/logs/rag/20261207_0150_382_peace_build.log`): 117 documents to
  98, "Skipped 17 PDF(s)"; its compare log: old store 19 without text, new store 0.
- `backlog_moves.sh lanes` on the draft: five new clashes (13–44, 27–44, 28–42, 36–42, 38–43), none `UNKNOWN`;
  `unplaced` on the draft against the frozen set: only #404.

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
#383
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
#404
