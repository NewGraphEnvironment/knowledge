# Findings — Backlog sweep 2026-12-03 (#324)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## Read (2026-12-03)

- 81 open issues; 6 the file did not name: #311, #315, #318, #320, #322, #323 (and #324, this sweep). Every body and
  its comments read in full; none of the six has a comment.
- Research-file check (soul's published `research_check.sh`): 13 files flagged. Words: `bayesian_alignment` (#263),
  `bull_trout_life_history` (#264), `bull_trout_tuned`, `chinook_rearing_tuned` and `grayling_rearing_tuned` (#211's
  pages), `fdis_export` (#266; also sections and age), `field_gradient` (new issue), `grayling_life_history` (#292),
  `habitat_thresholds_tuned` (#267; also sections). Age only: `bt_spawning`, `habitat_weights`, `ip_models` (new
  issues), `habitat_literature` (#311). Duplicate search over all states for each new file's name: no issue re-verifies or folds one (#33, #64, #70, #320 and
  #322 name them for other work).
- Claims: move 20's umbrella #272 is claimed (branch not on origin); no other open move umbrella is. #219 and #276 carry
  `in-flight`; #219's branch merged in PR #319.
- `umbrella.sh`: #139 lists #141, #140, #280, #281 (next #280); #70 and #132 read as `?` rows (order column first);
  #301 waits on #219 and `link`'s work; #243 next #241.

## Premises (against `origin/main` 490c089a)

- #323: `data/tune/CH_spawn_summary.csv` reads `CH,spawn,S,no_response`; no `data/tune/parameter_sets/` or
  `research/parameter_sets.md` on `main`. #276's branch (tip 0ddd7fb6, "Archive planning files for issue #276") holds
  both, with `data-raw/parameter_sets_{read,score}.R`, and #276's body carries its result; PR #325 is open, and #276 still
  carries `in-flight`. Holds; follows #276 (corrected by the plan review).
- #322: `data-raw/sample_site_gradient_check.R` lines 465 and 467 class `length_class` and `past_segment_top` on the raw
  `surveyed_length_m`, while `coverage` (line 471) treats 0 or below as none. Holds.
- #320: `scripts/logs/habitat/20261202_sample_site_gradient_check.txt` and `research/field_gradient.md` on `main`. Holds.
- #318: `git grep Reconnaissance1a` on `main` finds nothing: no tracked file cites `…1a`. The kept key
  `ministryofenvironment2008Reconnaissance1` is cited in `data-raw/sample_site_gradient_check.R`,
  `research/field_gradient.md` and #317's archive.
- #315: the article's line 368 says "at natural barriers and at the steep sections"; no `cut-min` token in its prose;
  line 99 pins `token_cut == "cut-full-top"` for setup `published`. `data-raw/vignette_cut_points.R` line 118 carries
  `link_run` and `token_cut` per setup, so the build sentence prints from the bundle.
- #311: `research/habitat_literature.md` `**Verified:** 2026-09-30`; #282, the gate it waited on, closed in PR #316.

## Peer repos

- `link`, open issues on `cut-min` / "minimal network": its provincial run speed-up, the province-wide parent-gradient
  build, and drawing our tuned thresholds on the parent gradient for the review map. The last two bear on batch 41's
  parent-gradient sentence; named in its gate in words. On known spawning habitat (#323): link#132 (open) threads bcfishpass's user habitat classification, the known spawning
  reaches #323 scores against, into link's classification once a fresh change ships; #323 reads that file onto link's
  segments itself (its step 2).

## Placed count

32 batched (move 8: #63, #148, #72, #203; move 11: #4, #15, #3; move 13: #211, #90, #64; move 18: #245; move 20: #263,
#264, #266, #267, #292; move 22: #286, #278, #130, #290, #14; move 23: #304, #275; move 25: #287, #289, #285; move 26:
#227; move 27: #291, #1, #299, #315; move 28: #295) · 11 move umbrellas (#177, #180, #232, #270, #272, #306, #307, #309,
#310, #312, #313) · 13 singles (#51, #33, #11, #228, #186, #199, #209, #210, #239, #16, #277, #311, #318) · 24 on tracks
(umbrellas #139, #70, #132, #301, #243; members #280, #281, #323, #85, #101, #162, #246, #219, #276, #302, #303, #76,
#238, #131, #71, #320, #322, #241, #242) · #324. 32 + 11 + 13 + 24 + 1 = 81.

## Backlog edits

Each an exact replacement in `planning/backlog.md` (each old text occurs once), as the plan's draft
(`$GD/backlog_draft.md`) applied them; `lanes` on the draft printed the same lines as on the file, and
`backlog_moves.sh unplaced` over the frozen set printed only #324.

1. After the paragraph ending `…#76 named on the publish track, not the singles`, a new paragraph:

```
**Verified:** 2026-12-03 against 81 open issues · **Produced by:** a read of the 6 open issues the file did not name
(#311, #315, #318, #320, #322, #323) and their comments; each premise checked against `origin/main` 490c089a (`CH_spawn`
is `no_response` in `data/tune/CH_spawn_summary.csv`, and #276's parameter-set tables are not yet on `main`;
`data-raw/sample_site_gradient_check.R` still classes a surveyed length of 0 m under 50 m; no tracked file cites the
duplicate Site Card key; the stream-splits article's prose names neither network's cut tokens); link's open work on its
minimal network and its province-wide parent-gradient build, which batch 41's sentence names; soul's research-file
check, which flagged thirteen files: four new issues (three for age, one for length), five files carried by batch 29,
three by #211 and the pages it files when it lands, one by #311 · the pass's own issue, #324 · batch 41 joins move 27;
#311 and #318 are singles; #320 and #322 are named on the gradient track and #323 on the baselines track; no closures
```

2. Move 27's row: `38, 39: articles as hubs and spokes, the planning-method article, the terms a readability pass finds (3 issues)`
   becomes `38, 39, 41: articles as hubs and spokes, the planning-method article, the terms a readability pass finds, where each network cuts (4 issues)`.
3. Tracks paragraph, baselines: `#280 next, then #281; #140 done in PR #283` becomes
   `#280 next, then #281, then #323, chinook spawning scored against bcfishpass's known spawning reaches, once the publish track's #276 lands the parameter-set tables it extends (bcfishpass-derived, so under #76's open terms); #140 done in PR #283`.
4. Tracks paragraph, publish: `#219 first, then #276, #302, #303 and #76, in #301's order; #219's upload of`, the line
   break, and `` `knowledge/fdis/v3` is the moment batch 18's per-pass tables can join v3 without a new version)`` become
   `#219's code merged in PR #319 and its two uploads wait on Al's word; then #276 (in flight), #302, #303 and #76, in #301's order)`
   (batch 18 is done, and #219's body already counts the pass tables in v3).
5. Tracks paragraph, gradient: `#235 first, in move 15; #71 a member;` becomes
   `#235 done in move 15 and #317 in PR #321; #320 next, on `data-raw/sample_site_gradient_check.R` and `research/field_gradient.md`, which no open move holds; then #322, which also edits `data-raw/site_gradient_check.R`, `CLAUDE.md` and `research/fdis_export.md` (`research/fdis_export.md` is in moves 18 and 20, `CLAUDE.md` in every open move but 18), so it follows move 20 and runs beside no open move; #71 a member;`.
6. Order table, after row 40:

```
| 41 | #312 | where each network cuts, in the stream-splits article: #315 | 1 | which `link` release the token links point at; how the parent-gradient sentence reads while `link`'s province-wide parent-gradient build is open | — | the same article and site build as batch 38, after it settles the article's sections |
```

7. After batch 40's section, a new section:

```
### 41. Where each network cuts, in the stream-splits article

- [ ] Carried by move 27, #312

#315: the stream-splits article says in prose where `link`'s two networks cut a stream. A short table in "Why does a cut
at a catch matter?" sets each kind of cut (Atlas line ends, the 15, 20 and 25 % gradient barriers, falls, user-definite
barriers, fish records, crossings, hand-mapped habitat ends) against the two networks, with `link`'s token for each; one
sentence names the builds compared, printed from the bundle's metadata; and the parent-gradient setup is linked where
the article says a definition tuned on the minimal network can run on the full one. Text and a table only: no rerun, and
`cut_points.rds` is not rebuilt. After batch 38, which settles the article's sections. Gate: which `link` release the
token links point at; how the parent-gradient sentence reads while `link`'s province-wide parent-gradient build is open.

**Touches:** `vignettes/tuning-stream-splits.Rmd`
```

8. Singles, after #277's entry:

```
- #311: re-verify `research/habitat_literature.md` against `data/literature_evidence.csv`, now that the evidence gate
  passes again (move 24); the three re-verify issues this pass files join it at the next pass (model: sonnet)
- #318: merge the duplicate Site Card Field Guide item through the Web API, a person present, and read the six repeated
  catalogue captures before merging any; no tracked file changes, so it rides any Zotero sitting, move 22's or move 28's
  (model: sonnet)
```

## Umbrella edits

**#312:** the line `Backlog move 27 in `planning/backlog.md` (batches 38 and 39).` reads `(batches 38, 39 and 41)`,
and after batch 39's members table:

```
## 41. Where each network cuts, in the stream-splits article

**Why here:** the same article and site build as batch 38, after it settles where the article's sections sit; text and a table only, no rerun and no rebuild of `cut_points.rds`.

**Touches:** `vignettes/tuning-stream-splits.Rmd`

**Gate:** which `link` release the token links point at; how the parent-gradient sentence reads while `link`'s province-wide parent-gradient build is open.

| issue | title |
|---|---|
| #315 | Stream-splits article: state exactly where each network cuts, and name the builds compared |
```

**#139:** its members table gains, after #281's row:

```
| #323 | Chinook spawning: score bcfishpass's example spawning sets, `link`'s `default` and the published spawning ladder against bcfishpass's known spawning reaches, after the publish track's #276; its bcfishpass-derived tables fall under #76's open terms |
```

**#70:** its `## Members` table is rewritten with the member in the first cell, as `umbrella.sh` reads it (today
`members` prints every row but a hand-added #322 row at its foot as `?`, and `next` answers `TOFILE 1`), each row's
piece kept from the live body except where the shape below adds to it, and each `waits on` cell in `umbrella.sh`'s grammar (`<member> merged`, or `-`):

```
| issue | order | piece | waits on |
|---|---|---|---|
| #235 | 1 | <row 1's piece> | - |
| #317 | 2 | <row 2's piece> | - |
| #320 | 2a | <row 2a's piece> | - |
| #322 | 2b | Sample-site gradient follow-ups: the layer's card statistic, FDIS sorted both ways, two link facts; its FDIS block edits `research/fdis_export.md`, which move 20 folds | #272 merged |
| to file when reached | 2c | <row 2b's piece> | - |
| to file when reached | 3 | <row 3's piece> | <the fresh issue row 3 names, as `<owner/repo#N> merged`> |
| to file when reached | 4 | <row 4's piece>; waits on <row 4's wait, in words> | <the same fresh issue, as `<owner/repo#N> merged`> |
| to file when reached | 5 | <row 5's piece>, after 1 to 4 | - |
| #71 | — | <the #71 row's piece> | - |
```

The build checks `umbrella.sh members` lists #235, #317, #320, #322 and #71 and `next` answers `NEXT … #320`.

## Research issue bodies

### 1. `research/bt_spawning.md: re-verify against what it describes`

```
**If we do it:** `research/bt_spawning.md` says what its evidence holds today, with a current `**Verified:**` date. **If we never do:** the research-file check keeps flagging it, and a reader takes a 2026-10-02 reading of bull trout spawner evidence by gradient and channel size for the current one.

Flagged by the backlog pass of 2026-12-03 (`research_check.sh`: verified more than the check's age limit ago; 1,145 words, under the length limit).

Re-read it against what it names: `scripts/0293-bt-spawn-evidence.R` and `data/bt_spawn_evidence.csv` (frozen on the published v2 visit tables, as `0291` to `0298` are), the literature and groundwater rows it cites in `data/literature_evidence.csv` and their `0280` logs. Say where it describes the frozen v2 build, revise what has moved, and set its `**Verified:**` date. The rest of #33 (the Williston redd layer on the network) is not this issue's.

## Do

- [ ] Check each figure and row it cites against its source today, citing rows by data row (file line minus one)
- [ ] Revise what has moved, and say which build its fish-record figures are on
- [ ] Set `**Verified:**`, and rerun the research-file check on it
```

### 2. `research/habitat_weights.md: re-verify against what it describes`

```
**If we do it:** `research/habitat_weights.md` says what its bull trout rearing use curve and candidate weights rest on today, with a current `**Verified:**` date. **If we never do:** the research-file check keeps flagging it, and a reader takes a 2026-10-02 reading for the current one.

Flagged by the backlog pass of 2026-12-03 (`research_check.sh`: verified more than the check's age limit ago; 1,674 words, under the length limit).

Re-read it against what it names: `scripts/0290-bt-use-build.R` to `0292` and their logs, `data/bt_rear_use_curve.csv` and `data/habitat_weight_bt_rear.csv`, which are frozen on the published v2 visit tables. Say how it stands beside the tuned bull trout rearing rule since, revise what has moved, and set its `**Verified:**` date. `access_bt = 2` stays out of any evidence claim (`CLAUDE.md`).

## Do

- [ ] Check each figure against the table and log it cites
- [ ] Revise what has moved, and say which build its figures are on
- [ ] Set `**Verified:**`, and rerun the research-file check on it
```

### 3. `research/ip_models.md: re-verify against what it describes`

```
**If we do it:** `research/ip_models.md` says what the intrinsic-potential registry holds today, with a current `**Verified:**` date. **If we never do:** the research-file check keeps flagging it, and a reader takes a 2026-10-01 summary of how the IP models threshold and size streams for the current one.

Flagged by the backlog pass of 2026-12-03 (`research_check.sh`: verified more than the check's age limit ago; 1,025 words, under the length limit).

Re-read it against `data/ip_model_registry.csv`, the `model_id`-tagged rows of `data/literature_evidence.csv` and the latest `0280` log, now that the gate passes again (#282, PR #316). Revise what has moved and set its `**Verified:**` date.

## Do

- [ ] Check each model's row and quote against the registry and the latest `0280` log
- [ ] Revise what has moved
- [ ] Set `**Verified:**`, and rerun the research-file check on it
```

### 4. `research/field_gradient.md: fold into one topic statement under the research-file check's limits`

```
**If we do this:** `research/field_gradient.md` reads as one statement of what the field gradient checks show, under the research-file check's limits. **If we never do:** the file stays about 4,900 words, which the research-file check flags as a log, and each later check on the gradient track adds to it.

Flagged by the backlog pass of 2026-12-03 (`research_check.sh`: more than 3,000 prose words; verified 2026-12-02).

Fold it after #320 and #322, which both add to it, so the fold is done once.

## Do

- [ ] Fold the file into one topic statement: the answer first, then what it rests on, then its limits; delete what a later finding superseded (git keeps it)
- [ ] Keep every path and section name that other files cite (`inst/NOTICE.md`, `research/README.md`, `research/fdis_export.md`), or update each citation in the same PR, and keep every number the logs it names carry
- [ ] Rerun the research-file check on it
```

## Build (2026-12-03)

- Step 5's re-list at the go: 81 open against 81 frozen; no `GO-CLOSED`, `GO-NEW` or `GO-MERGED`. The draft's diff from
  the file was exactly the eight backlog edits above; coverage placed all 81, and `lanes` printed the same lines as on
  `main`.
- Step 6: seven bodies drafted (#312, #139 and #70 from their live bodies, each diff only the planned edit; #70's live
  table already held a hand-added #322 row at its foot, which the member-first rewrite folds into its 2b row); scan clean.
- Step 7: #312, #139 and #70 edited (each live body read back equal to its draft); filed #326 (`bt_spawning`), #327
  (`habitat_weights`), #328 (`ip_models`) and #329 (`field_gradient` fold), left for the next pass to place. Tick check
  clean on a copy; `lanes` unchanged; every model cell in the rubric; `members_check.sh --list` reads #315 under batch
  41; `umbrella.sh` on #139 lists #323 and answers `NEXT #280`, on #70 lists #235, #317, #320, #322 and #71 and answers
  `NEXT #320`.

## Frozen set

#1
#3
#4
#11
#14
#15
#16
#33
#51
#63
#64
#70
#71
#72
#76
#85
#90
#101
#130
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
#245
#246
#263
#264
#266
#267
#270
#272
#275
#276
#277
#278
#280
#281
#285
#286
#287
#289
#290
#291
#292
#295
#299
#301
#302
#303
#304
#306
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
#324

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `umbrella.sh next 70` printed usage | Takes the repo-qualified number `umbrella.sh list` prints, not a bare one |
| `diff -q` printed git-diff usage | `diff` in this shell is a git-diff wrapper; compare bodies with `cmp` or Python |
