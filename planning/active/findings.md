# Findings — Backlog sweep 2026-12-15 (#425)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## Read

- Step 1 (2026-12-15): 86 open; `backlog_moves.sh unplaced` named #419, #420 and #425 (this sweep). Neither new issue
  has a comment. #419 names #382; #420 names #357 and #382; all three closed, so no hub.
- During the read, move 38 merged (PR #421, closing #381, #384, #386, #387, #391 and #394) and `main` ticked it
  (87f38030). The re-list froze 80.
- Move 39 (#395) has PR #424 open and move 45 (#407) PR #423: neither can take a member. Move 39 updated
  `bull_trout_grayling`, `coho`, `habitat_modelling` and `peace` (not rebuilt); its check logs read 111/209, 13/55,
  147/514 and 4/115 rows `changed`. Its plan carried a hand read of the new logs for home paths (a recurrence of #419).
- `scripts/0150-store.R`, `scripts/0156-rag-dedup.R`, `data-raw/store_key_map.R` write no log themselves; the run's
  output is teed whole. Move 35's archived progress: "Logs this branch wrote were sanitized (home path as `~`, duckdb's
  tempdir notice dropped)". Move 39 sanitized its logs by hand too (it removed the home-directory prefix, and its code-check rewrote the notice's per-user
  temporary path; wording corrected in code-check round 2) but kept the notice: each of its
  twelve committed store logs (`20261215_0150_395_{check,push,update}_*.log`) carries duckdb's tempdir notice, an 8-line
  block once in each check log, twice in each push log and seven times in each update log (the Plan review found
  it; probed; the line counts corrected in code-check round 1, which found the first count took in the store file's
  own `.duckdb` lines).
- cred: one open issue (a vignette screenshot), nothing on store origins or an update's item record.
- Research check (at the read): four flagged, all carried (#413 for two, #412, #329); at the go seven, three filed as #431 to #433.
- Lanes on the draft: one new pair, `CLASH 36 50` on the three scripts; coverage: every frozen issue placed.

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
#219
#227
#228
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
#374
#385
#395
#397
#398
#402
#403
#405
#407
#411
#412
#413
#414
#417
#419
#420
#425

## Draft of the backlog changes

Applied by the build to `planning/backlog.md` as it stands on `main` (87f38030 at the read). `#9001` is the stand-in
for move 50's umbrella, replaced at step 7.

### `**Verified:**` block, inserted before "How to use this file"

```markdown
**Verified:** 2026-12-15 against 80 open issues · **Produced by:** a read of the two open issues the file did not place
(#419, #420) and their comments (none); each premise checked against `origin/main` 87f38030 and against move 39's open
pull request: `scripts/0150-store.R`, `scripts/0156-rag-dedup.R` and `data-raw/store_key_map.R` write no log of their
own, so each run's output is teed whole and move 35's logs were sanitized by hand (its archived progress says so); move
39's update of four stores (its pull request's `scripts/logs/rag/20261215_0150_395_check_*.log`) leaves 111 of 209
`bull_trout_grayling` rows, 147 of 514 `habitat_modelling` rows, 13 of 55 `coho` rows and 4 of 115 `peace` rows (the four
items it patched) reading `changed`; cred's open work on store origins and on an update's item record (none) · the
research-file check, which flagged four files, all carried as before [at the read; run again at the go it flagged seven,
and the backlog's block, corrected in code-check round 3, names the three new issues, #431 to #433]: `research/bull_trout_tuned.md` and
`research/grayling_rearing_tuned.md` by #413 (move 46), `research/flow_requirements.md` by #412 (move 47) and
`research/field_gradient.md` by #329; no new research issue · the pass's own issue, #425 · move 50; move 36 waits on
it; no closures · during the read, move 38 merged (PR #421), closing its five members and its umbrella
```

### Moves rows (move 36 replaced; move 50 added after move 49)

```markdown
| - [ ] 36 | #374 | 54: `fraser` rebuilt through cred (1 issue) | open | W | 35, 40, 42, 45, 50 | opus |
| - [ ] 50 | #9001 | 69: store logs written sanitized, the cred-built stores' checks read ok (2 issues) | open | W | 39 | sonnet |
```

### `## Order` row, after batch 68's

```markdown
| 69 | #9001 | store logs written sanitized, the cred-built stores' checks read ok: #419, #420 | 2 | #419's route, a filter the three scripts share or a cred issue for relative origins; #420's route, a rebuild now or a cred issue for an update that records current item versions; which stores are rebuilt | — | one store sitting: the rebuilds are the first logs written through the fix and committed as written; after move 39, which pushed the same stores, before move 36, which edits the same scripts |
```

### Batch section, before `## Singles`

```markdown
### 69. Store logs written sanitized, the cred-built stores' checks read ok

- [ ] Carried by move 50, #9001

#419 and #420, both filed 2026-12-14 from move 35's (#382) runs. #419: a `0150`, `0156` or `data-raw/store_key_map.R`
log carries the home path (cred and ragnar print a store's origin as an absolute path) and duckdb's per-session tempdir
notice, because the three scripts write no log of their own and each run's output is teed whole. Move 35 took both out
by hand, and its first pushes carried them to the public branch; move 39 sanitized its logs by hand too, removing the
home-directory prefix and rewriting the notice's per-user temporary path, and its twelve committed store logs each still
carry the notice. #420: `crd_store_update()` keeps a kept document's
recorded item version, so after an update `0150 ACTION=check` reads every edited item `changed` and says nothing about
a new edit; after move 39's updates that is 111 of 209 rows in `bull_trout_grayling`, 147 of 514 in
`habitat_modelling`, 13 of 55 in `coho` and the 4 items move 39 patched in `peace`. One sitting serves both: the
rebuilds (`ACTION=build` with each store's whole build list, `OVERWRITE=TRUE`, document counts and texts compared with
the store each replaces, then check and push, each push read before any verified connect) are the first logs written
through #419's fix and committed as written, and a unit test holds the filter itself. The repo already writes paths
relative in ledgers (`.knw_path_rel()`), which the filter may reuse. It runs after move 39, which pushed the same four
stores and edits `scripts/README.md`'s notes on them, and before move 36, which edits the same three scripts
and rebuilds `fraser`, so `fraser`'s logs are clean too. The lines of `CLAUDE.md` and `scripts/README.md` on how a
store's log is written change, named here in words: whichever merges second merges `main` in. Gate: #419's route, a
filter the three scripts share (home path to `~`, the tempdir lines dropped), or a cred issue asking that a store's
origin print relative to the working directory, the duckdb notice filtered here either way; #420's route, a rebuild of
each store now, or a cred issue asking that an update record a kept document's current item version, which would make
every later update read true; and which stores are rebuilt, the two #420 names or `coho` and `peace` beside them.

**Touches:** `scripts/0150-store.R`, `scripts/0156-rag-dedup.R`, `data-raw/store_key_map.R`, `R/run_ledger.R`,
`tests/testthat/test-run_ledger.R`
```

### Batch 54 (move 36): one sentence replaced

In batch 54's prose, the sentence

```markdown
Move 40 fixes `0153` and `0156` first, so it waits on move 40 too.
```

becomes

```markdown
Move 40 fixes `0153` and `0156` first, so it waits on move 40 too. Move 50 makes `0150`, `0156` and `data-raw/store_key_map.R` write their logs sanitized first, so it waits on move 50 too.
```

## Plan review

Ran before the baseline (`park review`); findings and verdicts in `review-plan.md`.

## Errors Encountered

| Error | Resolution |
|-------|------------|
