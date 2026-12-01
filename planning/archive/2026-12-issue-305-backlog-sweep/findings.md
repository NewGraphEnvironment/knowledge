# Findings — Backlog sweep 2026-11-29 (#305)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## Step 0 and 1 (2026-11-30)

- Public repo (`VIS=public`), so the file, the umbrella bodies and these notes are scanned before anything is pushed.
- 71 open issues; 24 named nowhere outside provenance (`backlog_moves.sh unplaced`): #305 (this sweep) and the 23 the
  report places. Three of them sat open in a ticked batch: #81 (batch 6), #1 (batch 12), #227 (batch 21).
- The research-file check flagged nine files: eight for length, already covered (`bayesian_alignment`,
  `bull_trout_life_history`, `fdis_export`, `habitat_thresholds_tuned` and `grayling_life_history` by move 20's
  issues; `bull_trout_tuned`, `chinook_rearing_tuned`, `grayling_rearing_tuned` by #211, as the 2026-11-24 pass
  decided); `habitat_literature.md` for age alone (verified 2026-09-30, 756 words), with no issue (searched): one
  proposed. `fdis_export.md` is also flagged for age; #266's fold re-verifies it.

## Step 2 measurements (against `origin/main` a7a0320c)

- #282's premise holds: `scripts/logs/habitat/20261127_literature_verify.csv` has 42 `quote_not_found`.
- #290's premise is out of date (Plan review, confirmed): cred 0.9.0 (2026-11-28, hours after #290 was filed)
  prints only the pushed store's manifest entry and the store names; `0150` still checks only for cred 0.5.0
  (`scripts/0150-store.R:199`), so an older cred still prints every entry. What is left is the floor raise.
- #278's premise holds: `scripts/0270-habitat-collection-build.py:402` sets `publicationTitle` from `container-title`
  as deposited.
- #286's premise holds: `ensure()` (line 333) creates a new attachment when `has_pdf()` sees none with an `md5`; an
  empty attachment from a failed upload is never reused.
- #277's premise holds: `data/fdis_species_codes.csv` gives SP and AF the tuned species and `char` only, WF none, TR
  `RB;ST;WCT;char`, SLV none.
- #281's premise holds: `0250` keeps only species with a `species_group` (lines 242, 253); `data/upce/fiss_step2_fishcoll_upce.csv`
  has 804 lines with `GR`.
- #81: every task landed (PR #212, merged 2026-11-13): `GPKG` off by default, `STAGE=gpkg`, `STAGE=floodplain`,
  `STAGE=maps` refuses, `0330` never calls `knw_compare_map()`, `data-raw/readme_figure.R` draws the example map, the 5
  PNGs in `research/fig/` are each cited by one research or article file. Closure proposed on Al's word.
- #292 is already a member in #272's body (move 20's plan made it its last PR), so it joins batch 29 in the file.
- cred: the WAL-aware read #130 waited on shipped in cred 0.12.0, with an exported guarded copy, and the item record
  #14's blocker line asked for in 0.13.0, both released 2026-11-29 (cred's NEWS). 0.13.0 records each document's
  parent item, library, attachment and version and adds `crd_store_check()`; a document is still identified by its
  attachment path, and the key map to every document is #14's own work. cred 0.14.0 (2026-11-30) changes only the audit
  functions. So both leave the singles for batch 32.
- #223 is closed; the singles list still named it.
- Peers, in words: link's kokanee presence issue is open and held on #304; link's province-wide parent build (#303
  waits on it) and its target-group tuned build (#302 waits on it) are open; wet has open work on routed PCIC's monthly
  shape (low in spring, high in July and August) and on donor departures at ungauged sites, both bearing on #227;
  cred's work on the push's printing is closed and released (0.9.0).
- Tracks: `umbrella.sh next` gives #280 next on baselines (#139) and link's public-read issue running on publish
  (#301); #301 replaces #220 as the publish umbrella.

## Step 4

- Re-listed at the freeze: 71 open, the same set as step 1.
- The lane check on the draft (`BACKLOG_ROOT` set, draft in the git dir) printed no `UNKNOWN`; its `CLASH` pairs and
  waits are in `task_plan.md`. `unplaced` on the draft returned only #305; `next` returned move 20 (#272).
- Placed by category, from the frozen list: 32 batched, 5 move umbrellas, 12 singles, 20 on tracks, 1 closed, 1 the
  sweep.

## Errors Encountered

| Error | Resolution |
|-------|------------|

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
#81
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
#282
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
#305
