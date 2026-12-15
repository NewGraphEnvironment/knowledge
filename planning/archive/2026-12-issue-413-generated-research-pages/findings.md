# Findings — Generated research pages for the six other fitted keys, with pointers at their old _tuned.md paths (#413)

## Issue context

**If done:** the six other keys `0320` fits (bull trout rearing and spawning, coho, grayling, steelhead and westslope cutthroat rearing) each have a research page generated from the tracked tables in #211's template, and the hand-written `research/*_tuned.md` files they replace become one-line pointers. **If never:** chinook rearing is the only key whose write-up cannot drift from the tables, and six hand-written files in six layouts keep quoting numbers a promotion can move.

Follows #211 (PR #410), which landed the template, the generator (`data-raw/tuning_reports.R`, `R/tuning_report.R`), the check register (`inst/method/checks.csv`) and chinook rearing's page. Part of #90.

## What each key needs

- A hand-written block, `research/tuning/blocks/<species>_<stage>.yml`: the prose, with no digit typed outside a placeholder, and an expectation for every claim it writes. Every `data/literature_evidence.csv` row a block cites is read against its PDF before it is cited, and the generator holds it to its fields and its line's md5.
- `KEYS=<key> Rscript data-raw/tuning_reports.R` for the page, and the README's row for the key gains its link.
- A one-line pointer at the old path, with every reference to it updated in one pass (CLAUDE.md, the research README, the vignettes, issue bodies), as #211 did for `chinook_rearing_tuned.md`. Anything in the old file that is a record of earlier work rather than the current result moves to `planning/archive/`.

| key | status in `research/tuning/README.md` | old file |
|---|---|---|
| BT_rear | fitted | `research/bull_trout_tuned.md` (shared with BT_spawn) |
| BT_spawn | fitted | `research/bull_trout_tuned.md` |
| CO_rear | fitted, grades withheld (`curve_gate`) | `research/coho_rearing_tuned.md` |
| GR_rear | fitted | `research/grayling_rearing_tuned.md` |
| ST_rear | fitted | `research/steelhead_rearing_tuned.md` |
| WCT_rear | underpowered, grades withheld | `research/westslope_cutthroat_rearing_tuned.md` |

## To settle at the plan

- **Bull trout's one file, two pages.** The pointer at `bull_trout_tuned.md` names both pages; decide where its spawning evidence (`research/bt_spawning.md`) is linked from.
- **Rainbow and the cross-key file.** `research/rainbow_rearing_tuned.md` describes a key link's `default` no longer models (RB rearing reads `not_modelled`), and `research/habitat_thresholds_tuned.md` spans keys. Say whether each stays as it is, moves to `planning/archive/` with a pointer, or is folded into `research/tuning/README.md`.
- **Size.** Six blocks, each with its literature rows read against PDFs, may be more than one plan-init: split by key if the plan measures it so, keeping this issue as the order.

Figures stay with #398. The data bundle per key and the readiness test are #414 (#90 item 7).

## Exploration, 2026-12-14 (on `origin/main` 160d6046)

- **The generator already builds facts and renders a page for all six keys.** `.knw_report_facts()` and
  `.knw_report_render()` with a stub block (one word per prose field, one `TRUE` expectation) render `BT_rear`,
  `BT_spawn`, `CO_rear`, `GR_rear`, `ST_rear` and `WCT_rear` with no refusal; `.knw_report_pages` already names all
  seven stems. So the work is the blocks, the pointers and the fixed sentences below, not new generator plumbing.
- **Fixed sentences that are chinook's, not every key's.** On `BT_spawn` the Evidence paragraph says "111 of them with
  bull trout" and "bull trout were caught on 21.1 %", and the grade sentence calls its curve a "detection curve"; the
  spawning response is spawner evidence (`R/spawner_evidence.R`, `R/tune_run.R` lines 10-18), so both misdescribe it.
  The other sentences read on the stub renders: the near-a-river clause of "The table counts each changed segment
  once" drops correctly for a pick without the allowance (`BT_rear`, `GR_rear`); "grades are withheld" prints for
  `CO_rear` and `WCT_rear`; the power sentence prints "underpowered." for `WCT_rear`. Phase 1 reads every sentence.
- **The old files describe #73's run, not the published one.** Each `*_tuned.md` is verified 2026-10-24 or 2026-10-25
  on run `20261024`; the published tables are run `20261103_0838` on link's minimal network. `bull_trout_tuned.md`
  says BT rearing MAD ≥ 0.35 m³/s, ≤ 25 %; the published pick is MAD ≥ 0.35 m³/s, ≤ 10.49 %. So none of their numbers
  is the current result, and each moves whole to #73's archive.
- **Picks on the published tables** (stub renders): BT_rear MAD ≥ 0.35 m³/s, ≤ 10.49 %, no allowance (default
  width ≥ 1.5 m, ≤ 10.49 %); BT_spawn width ≥ 2 m, ≤ 25 %, a ≥ 1 m³/s river within 500 m (default width ≥ 2 m,
  ≤ 5.49 %); CO_rear MAD ≥ 0.1 m³/s, ≤ 5.49 %, a ≥ 3 m³/s river within 2,000 m, grades withheld; GR_rear width
  ≥ 1.5 m, ≤ 5.49 % (default ≤ 3.49 %), three baselines rows, no timing rows; ST_rear MAD ≥ 0.5 m³/s, ≤ 8.49 %, a
  ≥ 1 m³/s river within 250 m, 11 groups with both outcomes; WCT_rear MAD ≥ 0.03 m³/s, ≤ 25 %, 6 groups,
  underpowered, grades withheld, no timing rows.
- **Who names each old file** (`git grep`, outside `planning/archive/` and `scripts/logs/`):
  `bull_trout_tuned.md` by `research/README.md`, `bt_spawning.md`, `bull_trout_forms.md`, `bull_trout_juveniles.md`,
  `bull_trout_migration.md`, `bull_trout_redds.md`, `habitat_thresholds_tuned.md`, `habitat_weights.md` and
  `planning/backlog.md`; each of coho, grayling, steelhead, westslope cutthroat and rainbow by `research/README.md`,
  `habitat_thresholds_tuned.md` and the backlog (steelhead also by `rainbow_rearing_tuned.md`);
  `habitat_thresholds_tuned.md` by `CLAUDE.md`, `NEWS.md`, `data-raw/vignette_chinook.R`,
  `tests/testthat/test-tune_repick.R`, the research README, six research files and the backlog. No vignette names
  any of them. Issue bodies not yet searched (Phase 8).
- **Literature rows on the rule parts** (gradient, discharge, channel width) in `data/literature_evidence.csv`:
  BT 59, CO 49, GR 70, ST 56, WCT 1 (RB 6, CH 121). Chinook's block cites nine; a block per key reads its rows
  against PDFs, which is the bulk of each key's work and why decision 1 is put to the owner.
- **`test-tuning-report.R`'s byte-for-byte test covers every committed page**, so new pages need no new test of their
  own; its fixture is chinook's alone, so Phase 1's spawning test adds a fixture key.

## Phase 1: every fixed sentence, read against each key (2026-12-15, stub renders of the published tables)

Stub blocks (one word a field) rendered all six keys after the fixes; each sentence the generator writes was read on
every key. `grep '\bNA\b'` over the six renders finds none outside the pins table.

| sentence | verdict |
|---|---|
| Header, "generated" paragraph | true on all six (the run, build and link version are each key's record's) |
| Before/after table | true; the pick's parts and km are the summary's and the `ALL` row's |
| Baselines paragraph | GR_rear prints its three rows; the other five say the register holds no row, which is so |
| Evidence, rearing (`U`) | true for BT_rear, CO_rear, GR_rear, ST_rear, WCT_rear (counts are the summary's and the pick's tune row) |
| Evidence, spawning (`S`) | was false ("111 of them with bull trout", "were caught on"); now names visits that caught bull trout and maturity-coded one of its fish, and spawner evidence found, from `R/tune_run.R`'s `.tune_population()` and `knw_spawner_evidence()` |
| Region and best | true; every pick is `in_region` (BT_rear's sits 65.3 behind the best with an SE of 73.7) |
| Thresholds table | was `NA` in `picked` for the two near-a-river parts of a pick without the allowance (BT_rear, GR_rear, WCT_rear); now `none` |
| Without-each-part table | true on all six |
| Recommended | "1 departures" (BT_rear, GR_rear) now singular; the flow and 1.96 picks read true |
| What it draws, allowance clause | "0 of them through the near-a-river allowance" dropped for a pick without one (BT_rear, GR_rear, WCT_rear); the generator stops on a gain through an allowance the pick lacks |
| What it draws, graded km | was "NA km … become NA" for CO_rear and WCT_rear (withheld); now "Grades are withheld … so no km are weighted by grade"; a withheld grade with graded km, or a published one without, stops |
| What it draws, range | was "to NA % (TURN), median NA %" for GR_rear: ELKR and TURN have 0 accessible km, so no change to measure; now left out of the range, median and gaining count and named, and a blank `change_pct` where `default` draws km stops |
| Change-table note | true; its near-a-river clause shows only with the allowance |
| Floodplain, figures | true on all six (no floodplain row names the run; only chinook has an article) |
| Power sentence | true; now names the two outcomes per response (WCT_rear: "underpowered.") |
| Timing table | CO_rear's BULK migration row has a blank `end`, which printed `NA`; now blank |
| Checks table | `curve_gate` and `power` questions said "detection curve" and "caught and not caught"; both now name both responses |
| The grade | "The detection curve" now "The spawner-evidence curve" for BT_spawn; withheld/published true on all six |
| Provenance | true |

Restore-the-bug runs: each of nine fixes reverted alone (and the register's old questions) fails its own test, and the
two pin tests, which fail on any change to the generator.

## Phase 2: bull trout literature rows read against their PDFs (2026-12-15)

PDF text from the #29 archive's `scratch_keytext.py`, copied to the session scratchpad (group 4733734, `pdftotext`);
each quote found on its page and read with the passage around it. A row is cited only where its species, stage and
parameter match a part of the rule (#331's rule).

| row | key, page | part | verdict |
|---|---|---|---|
| 95 | isaak_etal2015, 2542 | rear gradient max 15 % | verbatim; a network trim for bull trout and cutthroat natal habitat ("<1% of species occurrences"); `bound` max, percent; cited |
| 107 | isaak_etal2015, 2542 | rear width min 1 m wetted | verbatim; the summer-flow trim the authors equate to a wetted width of 1 m or less; unit wetted, not link's modelled width (said in the prose); cited |
| 98 | trotter2000, 10 | rear gradient max 22.5 % | verbatim; Trotter's own reading of Ziller's profiles for four last-fish reaches; `resident` holds (same page: stream-resident is the form most likely in the uppermost reaches); cited |
| 190 | bustard_schell2002, 106 | rear gradient 1-14.5 % | verbatim; 33 Morice locations; a range observed, not a limit (prose says "rearing at"); cited |
| 105 | dunham_chandler2001, 26 | rear width min 2 m wetted | verbatim; a review of Dunham and Rieman (1999), which the group library does not hold, so cited as the summary it is ("summarising an earlier Boise basin study"); cited |
| 124 | (none) | rear MAD min | a search record, no PDF: no bull trout MAD floor; Isaak's flow is summer flow; cited for that |
| 86 | hagen_etal2015, 23 | spawn width min 2 m wetted | verbatim; migratory spawners, the authors' experience and a survey design; cited. Row 496 (hagen_etal2020) is the same lead author's statement, not independent: not cited |
| 188, 189 | bustard_schell2002, 101 | spawn gradient 1-4 %, width > 7 m | verbatim, one sentence; restating Bustard 1997a and 1999a, which the library does not hold (prose says "citing Bustard's earlier surveys"); width is "channel width"; cited |
| 85 | cope_morris2001, 21-22 | spawn gradient 0.6, 1.0 % | verbatim, two Wigwam sites with redds (14 and 21); observed, not a limit; cited |
| 80 | obrien1999, 36 | spawn gradient 1.3 % | verbatim; Houston Creek section II, redds identified; a section average; cited |
| 82 | obrien1999, 52 | spawn gradient 4 % | verbatim; next page confirms two spawning groups and redds directly below the Poplar Creek falls, habitat the author would have rated poor; cited |
| 70 | (none) | spawn gradient max | a search record, no PDF: no reach-scale spawning gradient limit in any source searched; cited for that |

Not cited: row 84 (redds not confirmed), 83 (residency, redds not confirmed), 74 (Gill's number is not in the original
it cites), 72 (Ford's review of a redd-site value), 99 (Trotter restating Watson and Hillman), 106 (a stated belief),
96 (habitat averages, not a limit). No row needed a fix; nothing in `data/literature_evidence.csv` changed. No bull
trout row sets a value for the near-a-river allowance, which the spawning prior says.

## Disposition of `research/bull_trout_tuned.md` (before its move, 2026-12-15)

Every number in it is #73's run (`20261024`, verified 2026-10-25), not the published run (`20261103_0838`), so the
file moves whole to `planning/archive/2026-10-issue-73-rebuild-evidence-retune-bank/` as that run's record.

| section | where it now lives |
|---|---|
| Header (verified, issues, produced by, status) | history; each page's header is generated from its run's record |
| In plain words (both stages, the before/after tables) | regenerated: each page's walk (block) and before/after table (generator), on the published run |
| What to expect of bull trout: rearing | the rearing block's `prior`, from rows re-chosen and read against their PDFs (95, 98, 105, 107, 124, 190); rows 96, 97, 99 to 104, 106, 108 to 112 and 474 are not cited (findings, Phase 2) |
| What to expect of bull trout: spawning | the spawning block's `prior` (rows 70, 80, 82, 85, 86, 188, 189); rows 71 to 79, 81, 83, 84, 89 to 94 and 496 not cited |
| Rearing: evidence (detection by flow and gradient class) | the population counts are regenerated (Evidence); the class-by-class rates are history, and figures are #398 |
| Rearing: recommended rule, region, the 1.96 reading | regenerated (Recommended, and why; What the data supports; thresholds table) |
| Rearing: what the checks say (nested, seeds, bootstrap, profiles, curve) | regenerated where the register holds the check (The checks; Nested selection by fold; The grade); the profile and bootstrap value lists are history |
| Rearing: what it is not | the rearing block's `not`, rewritten for the published pick (which keeps 10.49 %) |
| Rearing: grade | regenerated (The grade); its km by grade class are history |
| Spawning: evidence | regenerated (Evidence, now naming spawner evidence); class rates history |
| Spawning: recommended rule, "read as weak", checks | regenerated, and the block's walk and `left_open` say why to read it as weak on the published run |
| Spawning: what it is not | the spawning block's `not` |
| Spawning: no grade (the gate, 2026-10-25) | history: on the published run the curve beats no rule on its own visits, so the grade is published |
| What each rule changes (`0330`) | regenerated (What it draws, the change table, the checks on link's segments); #73's structures and km are history |
| What this replaces (#28, #57) | history; #28's file keeps its own sections |

## Errors Encountered

| Error | Resolution |
|-------|------------|
| (none yet) | |

## Plan review, 2026-12-14

The Plan review and each finding's verdict are `review-plan.md`. Probes confirmed `NA` on three keys' pages
(withheld graded km on `CO_rear` and `WCT_rear`; TURN's blank `change_pct` on `GR_rear`; `picked NA` for the
near-a-river parts of a pick without the allowance), "1 departures" on `BT_rear`, that nothing reads the old files by
path (`data-raw/vignette_chinook.R` names `habitat_thresholds_tuned.md` in a comment, `test-tune_repick.R` in a test
title), and that `research/README.md` already treats `rainbow_rearing_tuned.md` as #269's retired record.
