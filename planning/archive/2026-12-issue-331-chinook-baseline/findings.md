# Findings — Chinook: baseline gradient, width and discharge values from the literature, then retune from them (#331)

## Issue context

The issue body as filed (2026-12-05), with its references to link's issues named in words, since these notes carry no
other repo's issue number:

**If we do it:** chinook has spawning and rearing baselines for gradient, channel width and mean annual discharge (MAD)
that rest on the literature, so a group can classify chinook habitat on discharge with values we can defend. **If we
never do:** chinook keeps bcfishpass's MAD minima (0.46 m³/s spawning, which none of its cited sources gives; 0.28 m³/s
rearing, from Agrawal 2005 via Sheer 2009) or the tuning's 0.75 m³/s rearing floor, which no literature row backs.

### Problem

link now has discharge for every group (wet's flows), and the plan is to classify on it (link's open issue on MAD in
every group on wet's flows). Chinook's discharge values were never set from the literature: link's threshold study
covered gradient and channel width only, and its MAD study tuned bull trout, grayling, kokanee and rainbow, the species
with no bcfishpass range. #139 names chinook's rows as a later step: we hold 292 chinook rows in
`data/literature_evidence.csv`.

### Proposed Solution

- Check the chinook rows of `data/literature_evidence.csv` against the current values (gradient, channel width and MAD,
  spawning and rearing).
- Propose a baseline for each, with its source and standing (`grounded`, `borrowed` or `placeholder`), and write
  chinook's rows in `inst/method/baselines.csv`.
- Retune from those baselines and report the pick beside the picks from bcfishpass's values and from link's `default`
  (#141's anchoring check).
- Decide, for chinook, which method sets link's flow numbers (the open item in #139): this tuning's pick or link's
  size-matched use rate.

Relates to #139, #137, link's issue on MAD in every group, and link's closed backlog move that reads thresholds from
knowledge's published table.

The one comment is the dispatch claim (2026-12-05); it asks for nothing.

## What exploration found (2026-12-05)

- `data/literature_evidence.csv` holds 296 chinook rows now (the issue says 292), 60 of them on the six parameters.
- link's chinook `default` thresholds are the same at `193cb8aa`, v0.104.0, v0.105.0 and `main`: spawning 0.0449,
  4 m, 0.46 m³/s; rearing 0.0549, 1.5 m, 0.28 m³/s (max 100), near-river `model`, Q 3, width 15, 1000 m. link's
  `configs/bcfishpass` holds the same six values and no near-river exception. The tuning's grid counts no `default`
  exception (`R/tune_grid.R:90-92`), so a start from bcfishpass's values picks exactly what `default` picks (review).
- Published chinook rearing (`data/thresholds.csv`, `CH_rear_v1`): pick `mad>=0.75|g<=0.09|Q3@D1000`, flow pick
  `mad>=0.28|g<=0.09|Q3@D1000`, 1.96-SE pick `mad>=1|g<=0.0549|Q3@D1000`; 4,858 visits, 234 with chinook, 45 groups.
  On the minimal network the width start's pick is the best; the flow start's is one part (the size) from it, 25.7
  behind, SE 27.4 (`scripts/logs/habitat/20261104_tune_anchor_check-minimal-20261103_0838.csv`).
- `CH_spawn_v1` is `no_response`: no spawning retune is possible.
- #323's known-reach scores (`data/tune/parameter_sets/ch_spawn_scores.csv`, common groups, stream lines,
  `lines_all`): `link_default` scores 0.752 (capture 0.935, footprint 0.184); exception-free ladder rules with MAD 0.35
  to 0.5 and gradient 13 % to 30 % score best (to 0.775). `link_default` there is link's width-based predicate (its
  score equals `ladder:width>=4|g<=0.0449|none`), so it never reads the 0.46 m³/s MAD;
  `ladder:mad>=0.46|g<=0.0449|none` scores 0.761, level with it. The ladder has width rungs (1 to 4 m) and a 4.49 %
  rung: 14 sizes by 12 gradients, 168 rules (review).
- link's tags v0.104.0 to v0.106.0 and origin's `main` hold the same chinook values; the local link checkout's `main`
  is behind origin, so read link at origin or a tag.
- `data-raw/baseline_repick.R` and `scripts/0320` `START=register` take any key (`KEY`, `SPECIES`); the checker's
  source forms are `literature_evidence:<row>`, `gr_use:...`, `hagen_segments`, `start` and `borrowed:<source>`, and
  a cited literature row must match the register row's species, life stage (`rearing`/`spawning`) and parameter.
- #92's full-network chinook rearing table is in git at `5500b94a:data/tune/CH_rear_tune.csv`.

## Rows to check

60 chinook rows of `data/literature_evidence.csv` on the six parameters (data row numbers; data row N is file line
N + 1), from 16 sources:

- `rear_gradient_max` (19): 4, 12, 18, 37, 40, 42, 45, 46, 47, 50, 57, 64, 67, 221, 230, 244, 275, 401, 416
- `rear_channel_width_min` (9): 5, 17, 43, 52, 53, 69, 223, 225, 403
- `rear_mad_min` (6): 118, 120, 232, 276, 412, 417
- `spawn_gradient_max` (14): 1, 11, 13, 21, 23, 28, 29, 30, 31, 60, 61, 68, 215, 239
- `spawn_channel_width_min` (10): 3, 15, 16, 24, 25, 36, 58, 217, 219, 237
- `spawn_mad_min` (2): 117, 278

## Phase 1 (2026-12-05)

- Gate answers read from #331's body (author OWNER): 1(a), 2(a), 3(a), 4(a); recorded in task_plan.md.
- #139's `## Members`, `## To file when reached` and `## Decisions` agree with the plan; #331's one comment is the
  dispatch claim.
- link's chinook `default` (spawning 0.0449, 4, 0.46; rearing 0.0549, 1.5, 0.28) is the same at `193cb8aa`, v0.104.0,
  v0.105.0, v0.106.0 and origin's `main` (`a3b6bb62`, 3 commits past v0.106.0). The unchanged rows carry 0.106.0, the
  newest tag; the test ran against `LINK_REPO=../link` (a sibling link checkout, tags fetched from origin).
- The spawning width's purpose: the draft's "biological (or screening, by that reading)" is written `biological`, the
  note naming `habitat_literature.md`'s screening reading (mechanism; reported).
- The spawning MAD cites `borrowed:bcfishpass` and row 117 (Rebellato's Table 1, which prints 0.46 with none of its
  sources giving it), so the register names where the value is printed.
- **Restore-the-bug** (functions patched in memory from the source text, no file edited;
  `scratchpad/rtb.R`): the link comparison's tolerance raised to 1e9 fails "the link check refuses each chinook
  value..." (and #280's own link block); the cited row's stage taken from the register instead of the row fails "the
  source check refuses a chinook winter-rearing row..."; dropping chinook's `spawn_mad_min` row fails "chinook holds
  one row for each stage and part...". Restored: none fail. The `spawn_mad_min` block's pin to grayling is held by
  its own `expect_length(i, 1L)`, which two rows (GR and CH) would fail.

## Phase 2 control (2026-12-05)

- Evidence staged as copies from the main checkout: `data/fdis/derived_minimal/` (md5s c746c582, 6a2e28f1, 2e0f0f41 =
  `CH_rear_summary.csv`'s `evidence_md5`) and `data/fdis/build/fish.rds`.
- Control (`EVIDENCE_DIR=data/fdis/derived_minimal DEV=1 SPECIES=CH
  DEV_DIR=data/tune/dev_ch_control LINK_REPO=../link`, 1.0 min on 14 workers): `tune_table_compare.R` against the
  published `data/tune/CH_rear_tune.csv`: 6,149 rules, `dev_heldout`, `ddev_best`, `se_diff` differ by 0,
  `in_region` and `converged` on none, `recommended` and `recommended_flow` the same
  (`scripts/logs/habitat/20261205_tune_table_compare-ch-control.txt`).

## Phase 3: spawning against the known spawning reaches (2026-12-05)

From `data/tune/parameter_sets/ch_spawn_scores.csv` (common groups, 116; stream lines; `lines_all`), no run. No
spawning value changes, so no off-ladder rule arises.

| rule | capture | footprint | score | against `default` |
|---|---|---|---|---|
| `link_default` (width-based) | 0.935 | 0.184 | 0.752 | — |
| `ladder:width>=4|g<=0.0449|none` | 0.935 | 0.184 | 0.752 | identical |
| `ladder:mad>=0.46|g<=0.0449|none` | 0.892 | 0.131 | 0.761 | level (+0.009, SE 0.012) |
| best, `ladder:mad>=0.46|g<=0.3|none` | 0.938 | 0.163 | 0.775 | better (+0.023, SE 0.018) |

- At 4.49 %, MAD floors from 0.2 to 0.75 m³/s score level with `default` (0.35 alone better); 0.1 and 0.15 and 1
  m³/s worse, and every width floor under 4 m worse.
- At 0.46 m³/s, gradients to 11 % are level and 13 % to 30 % better: the score rises with a gradient past any the
  literature gives (7 % at most), because some known-reach lines are steeper than that. The known reaches are
  mapped reaches, not redds, so this says where the mapping draws spawning, not that chinook spawn above 7 %.
- 17 of the 168 ladder rules score better than `default`; of the three example sets, `example_newgraph` better,
  `example_fptwg` and `example_cwf` worse.

## Phase 1: the rows checked against their PDFs (2026-12-05)

Every row cited in a register `source` or named in a register `note` (42 rows; 67 and 69 are search rows with no
quote) was read whole against its PDF by three reviewers (general-purpose, read-only on the repo), each claimed error
then probed here in the PDF text before it was fixed. Their reports: `audit331_A.md` (Rebellato, Cooney & Holzer,
rows 67 and 69), `audit331_B.md` (Woll 2015 and 2017, Porter, Partridge & Platts, Beamer, Gregersen),
`audit331_C.md` (Busch, Montgomery, Roberge, Sheer 2009, Sheer & Steel), beside this file.

Every quote is verbatim on its page. Verdicts, and the fixes made in place (no row inserted or moved):

| row | verdict | fix |
|---|---|---|
| 1, 4, 5, 11, 13, 15, 16, 17, 67, 69, 118, 401, 403 | correct | — |
| 12 | note: "a cited primary source" meant one Rebellato cites | note says so, and that Woll 2015 also gives 5 % (rows 40, 416) |
| 117 | note named "Raleigh et al. 1986" | "Raleigh and Miller 1986", as `cited_source` |
| 21, 24, 25, 29, 31, 61 | correct | — |
| 23 | Busch's 7 % sentence is about chinook generally, citing studies from western Washington to the Interior Columbia | `life_history_form` blank, region Pacific Northwest, note says so |
| 28 | note read as 100 % under 1 %; the 100 % is under 3 % | note: almost all under 1 %, 100 % under 3 % (Table 2) |
| 57 | region narrower than row 120's for the same model | region as row 120 |
| 58 | note gave Cooney & Holzer a 3.7 m bankfull lower limit (their 3.8 m bankfull is steelhead's) | note corrected |
| 120 | note's "SONCC ESU" is Sheer's wording; Agrawal's chinook ESU is California Coastal | note gives both |
| 237, 239 | note said reaches outside the three classes have no capacity; Sheer only gives equations for three classes | note corrected |
| 36, 37, 45, 50, 416, 417 | correct | — |
| 40, 412, 416, 417 (and 41, 413-415, 418, 419, 436, registry rows 55-57) | Woll 2015 says Mat-Su chinook are nearly all stream-type (p. 35), left blank | `stream_type` on every Woll 2015 chinook row and its three registry rows, which `0280` links on life history |
| 412 | note put the flow regression in Appendix A; it is Appendix B p. 8 (the main text mislabels it) | note corrected |
| 42, 43 | region "Thompson EDU": the CART rules were fitted on the Interior Freshwater Ecoregion's FDIS data (pp. 15-16) | region corrected on all 14 p. 67 rule rows (42-44, 468-478, every species: one dataset) |
| 42 | note's "higher capacity at >=3.25 %" is equal at 2.6-15 m bankfull | note corrected |
| 52, 53 | `bound = min` on an average and a share | bound blank, note says why |
| 46 | 3.5 % is the steepest reach sampled | note says so |
| 47 | `cited_source` Tabor et al. 2018 is Tabor and Moore 2018 (Lake Washington), and "tend to be" is no limit | cited_source, region, bound blank, note |

Left as found: rows 50, 52, 53 code `stream_type` though Partridge & Platts never say it (true of the South Fork
Salmon's summer chinook, not stated in the source); row 57 `scale = reach` against row 120's `segment`; rows 1, 4, 5
`region = BC` against 117, 118's `British Columbia`. None changes a value or what a row says; noted for a later audit.
No value the owner confirmed moved. The other rows of the 60 (18, 30, 60, 64, 68, 215, 219, 221, 225, 230, 232, 244,
275, 276, 278, 3) are cited by no register row; they carry the audits made when they were drafted and #311's re-read
(`research/habitat_literature.md`, "Where the modelled values come from").

## Phase 2: the retune from the proposed start (2026-12-05)

- **Offline** (`data-raw/baseline_repick.R`, `KEY=CH_rear`, knowledge 1ce28254, register md5 19337670; log
  `scripts/logs/habitat/20261205_baseline_repick-CH_rear.*`): each table's own start repicks its own picks first.
  From the register (`width>=1.5|g<=0.0549|none`, flow start `mad>=0.5|g<=0.0549|none`):
  - minimal network: pick `mad>=0.75|g<=0.09|Q3@D1000` (unchanged, the best); flow pick `mad>=0.5|g<=0.09|Q3@D1000`,
    7.6 behind (SE 17.7), where link's start gave `mad>=0.28|...`, 25.7 behind (SE 27.4); one part (the size) from the
    best either way. 1.96 SE: width start `mad>=1|g<=0.0549|Q3@D1000` (unchanged); flow start
    `mad>=0.5|g<=0.0549|Q10@D1000`, where it was `mad>=0.28|g<=0.0549|Q3@D1000` (the size and the exception's river
    size move).
  - #92's full network (`5500b94a`): pick `mad>=0.75|g<=0.11|Q3@D1000` (unchanged); flow pick
    `mad>=0.5|g<=0.11|Q3@D1000`, 6.5 behind (SE 17.5), where it was 0.28, 24.8 behind (SE 26.9). 1.96 SE: width start
    `mad>=0.75|g<=0.0549|Q3@D1000` (unchanged), flow start `mad>=0.5|g<=0.0549|Q3@D1000` (was 0.28).
  - The forecast in the plan held on every number it gave.
- **Proposed DEV run** (`START=register DEV_DIR=data/tune/dev_ch_baseline`, 1.0 min): the log names the register's
  md5 and the substituted start; the grid's 6,149 rules are the control's; scores equal the control's on every rule
  (`20261205_tune_table_compare-ch-proposed-vs-control.txt`); its picks at 1 and 1.96 SE from both starts equal the
  offline repick's. DEV logs `scripts/logs/habitat/20261205_tune_run-ch-dev-{control,proposed}.txt`.
- **Anchoring** (`20261205_tune_anchor_check-ch-{control,proposed}.*`): the control's row equals the 2026-11-04 minimal
  row; the proposed row differs only in the flow pick (0.5 for 0.28; 0.43 SE behind for 0.94). The width start's pick is
  the best on both, so the start chooses nothing there; the flow start's pick stays one part (the size) from the best.
- **Where the starts score** (minimal network): every start is far outside the region, link's width `default`
  238.3 behind (SE 95.0), link's flow start (0.28) 199.3 (SE 84.8), the proposed flow start (0.5) 213.4 (SE 84.2). The
  region (102 rules) holds MAD floors from 0.1 to 1 m³/s (16 at 0.5) and gradients 7 % to 30 %, every rule with a
  near-river exception. So a MAD floor of 0.5 is one the data admits, and no start without the exception is.
- **bcfishpass's values are `default`'s** (link's `configs/bcfishpass` CH row holds the same six values and no
  exception), so the pick from them is the pick from `default` on every reading; no third start was run.

## Review rounds (2026-12-05)

- Round 1 (6, all real): row 52's and 120's notes said more than their sources; the anchoring "because" named the
  exception alone; the prose said the link proposal was filed before it was; untouched research files and the other
  Woll 2015 and Porter 2008 rows (both data files) still said what the check corrected; a log named a commit the
  rewrite orphaned. After its fixes the branch changes 42 evidence rows and 12 registry rows (it was 38 and 3; 44 after round 4).
- Round 2 (5, all real; two inside round 1's fixes): NEWS kept the 38/3 counts; link#588 kept the exception-alone
  wording; both research files and link#588 said the tuning's starts lack an exception because link's `default` does,
  when `default` carries one (`rear_river_*`: 3 m³/s, 15 m, 1000 m) and the tuning's grid leaves it out
  (`R/tune_grid.R`); `ip_models.md` said the registry had not changed and called Porter's model the Thompson's alone;
  the resume prompt in progress.md held a home-relative path.
- **Mechanism** (from round 2 on): a corrected fact has copies elsewhere (other research files, the other rows of the
  same source, NEWS, the link issue), and each fix reached only the copy it was found in. Enumeration: every fact the
  branch changed, grepped across `research/`, `vignettes/`, `inst/method/`, `R/`, `data-raw/`, `README.md`, NEWS and
  link#588 (Gregersen, Partridge, Appendix A, Tabor, SONCC, Raleigh, adult capacity, 3.7 m bankfull, chinook zone, 7 %,
  Thompson, Mat-Su, the exception, the row counts); the hits left are other sources' (Hatfield's Appendix A, the Raleigh
  HSI reports) or restate the corrected fact truly.

- Round 3 (2, both real; one inside round 2's fix): "it is the best rule, so no start can move it" and round 2's "a
  baseline for size alone cannot steer the published rule" were false reasons: every one of the 102 region rules is
  three parts from the width start, so the tie goes to the best score, and a size change to the flow start did move its
  pick; the copies in NEWS and link#588 carried it. Round 2's findings file restated the path it flagged, and round 3's
  file ended with an absolute path (its delivery line). Fixed in all copies.

- Round 4 (the enumeration: about 90 sentences the branch wrote in public text, each with its evidence, in
  `review-round4.md`; 6 fail): rows 101 and 108, two more branches of Porter's p. 67 bull trout tree, kept the Thompson
  region (the p. 67 set is 16 rows, so 44 evidence rows changed); the spawning-gradient note called row 28's chinook zone
  "redds"; "no row gives a spawning MAD" (row 117 prints 0.46, row 301 gives an upper breakpoint) is "no source gives a
  spawning MAD minimum"; "six numbers" left out link's largest rearing MAD and the exception; the proposals table's
  "what it rests on" held the evidence against; link#588 credited `default_tuned`'s CH row to link#343. Each fixed.

- Round 5 (round 4's fixes and link#588's edits, enumerated; 3 fail, two inside round 4's rewrites): the spawning MAD
  cell said Rebellato prints 0.46 "uncited" (it cites five sources, none giving it); the rearing gradient cell put row
  401, Cooney & Holzer's own Table C-1, "elsewhere"; link#588 called `default_tuned`'s GR, RB and KO minima link#343's,
  whose premise link#346 retired. Each fixed with the reviewer's evidence re-read: row 117's `cited_source` lists five,
  row 401 is p. C-16's table where row 12 is p. C-8's text, and the clause is dropped from link#588. The loop ends here
  on the two enumerations (round 4: every sentence the branch wrote in public text; round 5: every line round 4's fixes
  changed), each failure fixed and re-read; the last fixes touch `research/` and link#588 only.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| A text replacement on `literature_evidence.csv` added commas to unquoted notes and split their fields | Restored; edits go through Python's csv parser, rewriting only the edited lines (QUOTE_MINIMAL reproduces every untouched line, checked first) |
