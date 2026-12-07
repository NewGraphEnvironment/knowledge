# Findings — Backlog sweep 2026-12-06 (#392)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.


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
#369
#372
#373
#374
#375
#376
#380
#381
#382
#383
#384
#385
#386
#387
#391
#392

## The draft

The draft `planning/backlog.md` this report describes was written to the git dir (`backlog_draft.md`) with
stand-in umbrellas 90038 and 90039 for moves 38 and 39; the build rewrites it from the report, so it need not survive.

## Errors Encountered

| Error | Resolution |
|-------|------------|
