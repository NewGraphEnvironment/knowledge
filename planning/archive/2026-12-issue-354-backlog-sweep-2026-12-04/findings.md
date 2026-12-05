# Findings — Backlog sweep 2026-12-04 (#354)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.


## How the read was taken (2026-12-04, `origin/main` 09fd5291)

- `research_check.sh`: fourteen files flagged; `research/grayling_habitat.md` (3,985 words, grown by #281's commits
  `4d2e6484` to `ad7ca619`) is the only one no issue covers.
- `backlog_moves.sh unplaced` over the open list: #334, #337, #338, #339, #346, #348, #349, #351, #352, #353 (and #354,
  the pass's own).
- Peer searches (open issues and PRs): link has its own retune of the GR, RB and KO MAD minima on wet's discharge, its
  move that reads this repo's thresholds (where the owner asked for #348 and #349), and its province-wide
  parent-gradient build; cred has nothing open on a snapshot or a store's item record; wet has an open issue on mean annual discharge on link's
  minimal network (it takes this repo's tuning to read fwapg's discharge) and its balance republish in flight, both on
  batch 46's subject (found by code-check round 3; the report first said none).
- Moves 23 (#307) and 31 (#342) were in flight (branches on origin); no PR was open.
- The draft's `lanes`, its seven new `CLASH` lines (six new pairs: 8 and 27 already clashed on
  `main`) and how each is settled are in `task_plan.md`; `backlog_moves.sh
  list` and `next` parse the draft; `unplaced` over it names only #354.
- `origin/main` moved to 3f725956 during the read (the baselines track's `#281 done` edit, which this pass also made);
  the branch was fast-forwarded and the draft rebuilt on that file before the baseline.
- The synchronous Plan review's findings and their verdicts are `review-plan.md`.
- Placement counted by a script over the draft: 43 named in open batches less #85, #162 and #322, which are track
  members named in batch prose, gives 40 batched; 12 umbrellas; 12 singles; 23 on tracks; #354.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `diff` and `ls` in this shell are wrappers that printed nothing useful | `command diff`, `command ls` |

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
#263
#264
#266
#267
#275
#277
#285
#287
#289
#291
#292
#295
#299
#301
#302
#303
#304
#307
#309
#310
#311
#312
#313
#315
#318
#320
#322
#323
#326
#327
#328
#329
#331
#333
#334
#337
#338
#339
#342
#343
#344
#345
#346
#348
#349
#351
#352
#353
#354
