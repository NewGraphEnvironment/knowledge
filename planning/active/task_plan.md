# Task: Chinook: baseline gradient, width and discharge values from the literature, then retune from them (#331)

**If we do it:** chinook has spawning and rearing baselines for gradient, channel width and mean annual discharge
(MAD) that rest on the literature, so a group can classify chinook habitat on discharge with values we can defend.
**If we never do:** chinook keeps bcfishpass's MAD minima (0.46 m³/s spawning, which none of its cited sources gives;
0.28 m³/s rearing, from Agrawal 2005 via Sheer 2009) or the tuning's 0.75 m³/s rearing floor, which no literature row
backs.

link now has discharge for every group (wet's flows), and link plans to classify on it (link's open issue on MAD in
every group on wet's flows). Chinook's discharge values were never set from the literature: link's threshold study
covered gradient and channel width only, and its MAD study tuned bull trout, grayling, kokanee and rainbow. #139 names
chinook's rows as a later step.

link's `default` for chinook today (identical at the published build's commit `193cb8aa` and at tags v0.104.0 to
v0.106.0 and origin's `main`; link's `configs/bcfishpass` holds the same six values and no near-river exception):

| stage | gradient max | channel width min | MAD min |
|---|---|---|---|
| rearing | 5.49 % | 1.5 m | 0.28 m³/s |
| spawning | 4.49 % | 4 m | 0.46 m³/s |

The published chinook rearing rule (minimal network, run `20261103_0838`) is `mad>=0.75|g<=0.09|Q3@D1000`, the best
rule. The tuning counts departures from `default`'s width floor (`width>=1.5|g<=0.0549|none`; the grid reads no
`default` exception, `R/tune_grid.R:90-92`), and that start picks the best; the flow start
(`mad>=0.28|g<=0.0549|none`) picks `mad>=0.28|g<=0.09|Q3@D1000`, 25.7 behind, SE 27.4, one part (the size) from it
(`scripts/logs/habitat/20261104_tune_anchor_check-minimal-20261103_0838.csv`). The one-SE region holds 102 rules, all
MAD rules with an exception, with gradients 7 % to 30 %. Chinook spawning has no response in the tuning
(`CH_spawn_v1` is `no_response`), so spawning is read against #323's known spawning reaches instead
(`data/tune/parameter_sets/ch_spawn_scores.csv`).

## Decided at the gate

No plan gate in this pane: a `park review` dispatched under the coordinator (the coordinator's plan gate decides at the
resume). Mechanism decided while planning (mechanism is promoted, so it is not put to the owner); the Plan review's
corrections (`review-plan.md`) are folded in and marked "(review)":

- **Which method sets link's flow numbers is already decided** (the issue's fourth bullet): the owner decided it on
  #139 on 2026-12-03, recorded in #139's `## Decisions`: this tuning's pick sets them, the literature sets each
  species' baseline, and link's size-matched use rate is reported beside the pick as a check. This plan does not
  reopen it; Phase 4 edits #331's body to say so. That there is no chinook use rate to report is open decision 4
  (review).
- **"bcfishpass's values" are link's `default` values, so the pick from them is the pick from `default`** (review).
  The issue's own text names them (0.46 and 0.28 m³/s), link's `configs/bcfishpass` holds the same three parts for
  both stages, and the grid counts no `default` exception, so a bcfishpass start gives the same departures and picks
  on every reading. No third start is coded (as first drafted, it would also have broken grayling's repick, whose
  bcfishpass MAD columns are `NA`). The write-up says so, citing the two config rows, and points to #276's scores of
  bcfishpass's example parameter sets (`research/parameter_sets.md`), which are different rules and already scored.
- **The six values the issue names are the scope by default**: gradient max, channel width min and MAD min, for rearing
  and spawning, the three parts the register's checker admits (`R/baselines_register.R`, `.knw_baselines_parts`).
  Whether the near-river exception's discharge belongs too is open decision 3 (review).
- **A register row cites literature rows, `borrowed:` or `start`**, unless open decision 2 admits capture records. The
  tuning's own pick is never a source (a start equal to the pick would pick itself by construction). #323's known
  spawning reaches are read beside the spawning rows as a check, not cited: they are bcfishpass's data under #361's
  open terms and are not literature.
- **A literature row cited must match the register row's species, life stage and parameter** (the checker's rule), so
  a row of another parameter (row 42, a gradient row) or stage (416, 417, `overwintering`) is named in a note, not
  cited (review).
- **A value link already holds carries the newest link tag that holds it** (as #280's rows: the test holds it to link
  in this PR); only a changed value is `proposed`. The build reads the tag list then and checks the value equal at
  `193cb8aa`, and records which tag and `LINK_REPO` the test ran against (review).
- **The rows checked against their PDFs are those the register rests on** (review): every row cited in a `source` or
  named in a `note` of the confirmed rows, each read whole against its PDF (CLAUDE.md, "Drafting evidence or registry
  rows"), not a sample of them. The other rows of the 60 were audited when drafted (#29's three rounds) and re-read
  by #311 (`research/habitat_literature.md`, "Where the modelled values come from", 2026-12-05); findings.md records
  that for each. A row in error is fixed in place (never inserted or reordered: the register cites rows by number) and
  `scripts/0280` is rerun (Zotero synced).
- **How the retune gets the proposed start: as #280 built it.** `scripts/0320` `START=register` (DEV only, a named
  `DEV_DIR`) substitutes the species' register rows for link's `default` and keeps the grid the published run's;
  `data-raw/baseline_repick.R` (`KEY=CH_rear`) repicks offline from the saved tables on both readings (the published
  minimal-network table and #92's at `5500b94a`), and the DEV run's picks must equal the offline repick's. Both take
  any key, and a rearing MAD of 0.5 passes the grid guard (0.5 and 0.28 are both ladder rungs; review). A start value
  off the ladder (7.49 %) would change the grid and fail the guard, so a gradient option is offered at 7 % (review).
- **Spawning is not retuned** (no response in the tuning). `link_default` in `ch_spawn_scores.csv` is link's
  width-based predicate (`width>=4|g<=0.0449`, score identical to that ladder rule), so it never reads the 0.46 m³/s
  MAD; the MAD version is `ladder:mad>=0.46|g<=0.0449|none` (review). The check reads both, the best rule, and any
  changed value's ladder rule from the published table, with no rerun; a value off the ladder would need #323's tables
  rescored, which is put to the owner when it arises.
- **The write-up is a section of `research/habitat_literature.md`**, beside its "Where the modelled values come from",
  which already traces each chinook value through Rebellato's Table 1, not a new file (review).

### Answered at the plan gate, 2026-12-05 (from #331's body, author OWNER)

- **1. The six values: (a), the draft as written.** Rearing gradient 5.49 %, width 1.5 m, MAD **0.5 m³/s**
  (proposed); spawning gradient 4.49 %, width 4 m, MAD 0.46 m³/s (`borrowed:bcfishpass`).
- **2. Chinook capture records: (a)**, named in the notes and the write-up (`data/ch_mad_use.csv`,
  `research/chinook_stream_size.md`), not cited; no new source form.
- **3. The near-river exception's discharge: (a), out**; a later member takes it.
- **4. No chinook size-matched use rate: (a)**, said so in the write-up and #331's body; nothing filed.

The options as they were put, kept for the record:

1. **The six values to propose.** The draft below, from the rows' notes (which #29's audits checked; Phase 1 rechecks
   the rows it rests on against the PDFs). Options: **(a)** the draft as written; **(b)** the draft with rearing
   gradient 7 % (rows 37, 401; on the ladder) in place of 5.49 %; **(c)** keep all six of link's values and record only
   their sources and standing. Any value the Phase 1 check moves comes back to the owner before its row is written.

   | stage | part | now | draft | for | against | purpose | standing |
   |---|---|---|---|---|---|---|---|
   | rearing | gradient max | 5.49 % | 5.49 % | 5 % rearing limits in Cooney & Holzer 2006 (row 12, Interior Columbia) and Woll 2015 (row 40, Mat-Su, Alaska; its winter row 416 the same) | 7 % in Woll et al. 2017 (row 37) and Cooney & Holzer's Table C-1 (row 401); 8 % in Agrawal 2005's fall-run model (row 57); juveniles seen to 6.5 % (row 45) and 10 % (row 50); 3.5 % and 2 % in non-natal tributaries (rows 46, 47); no upper limit in the Thompson (row 42); Rebellato's 5 % cites sources that do not say it (rows 4, 67); the one-SE region admits nothing under 7 % | biological | grounded |
   | rearing | width min | 1.5 m | 1.5 m | none: no source gives 1.5 m (rows 5, 69); the Thompson's smallest streams rate highest (row 43, and row 42's note) | 2 m in Busch's model via Sheer et al. 2009 (row 223); 3.6 m wetted in Cooney & Holzer applied to rearing (row 17), bankfull under 3.7 m rated none (row 403); 5.5 and 9.1 m in Idaho (rows 52, 53) | screening | placeholder |
   | rearing | MAD min | 0.28 m³/s | **0.5 m³/s** | Woll 2015's juvenile chinook model rates mean annual flow under 0.5 m³/s no potential (row 412; winter row 417 the same) | 0.28 is Agrawal 2005's fall-run (ocean-type) model in Northern California (rows 118, 120); Woll's flow is modelled by a regression (Parks & Madison 1985), not wet's, so moving an absolute floor across flow models is #137's question; whether Woll's chinook are stream-type is checked in the PDF (row 412 records no life history) | biological | grounded |
   | spawning | gradient max | 4.49 % | 4.49 % | the steepest gradient with adult capacity in Bartz et al. 2006 via Sheer et al. 2009 (row 239); 5 % in Cooney & Holzer (row 11) | 3 % in Rebellato (row 1, its sources do not say it) and Montgomery et al. 1999's bed-scour prediction (row 29); 1 % in rows 28, 31; 7 % in rows 13, 21, 23, 61 | biological | grounded |
   | spawning | width min | 4 m | 4 m | 4 m bankfull in Busch et al. 2011 (row 24) and 4 m in Woll et al. 2017 (row 36, likely bcfishpass's origin); 3.6 m wetted and 3.7 m bankfull in Cooney & Holzer (rows 15, 16) | 3 to 5 m (row 25), 5 m (row 237), 5.7 m (row 58), 2 m (row 217); our own `habitat_literature.md` calls Rebellato's 4 m "a screening device, not a habitat limit", where width stands in for discharge | biological (or screening, by that reading) | grounded |
   | spawning | MAD min | 0.46 m³/s | 0.46 m³/s | bcfishpass's value | none of its five cited sources states it (row 117), and no row gives a spawning MAD | biological | borrowed (`borrowed:bcfishpass`) |

   What each option does to the retune, forecast offline by the review from the committed tables (unverified; Phase 2
   confirms it). Under (a) the width start's pick is unchanged (the best); the flow start's becomes
   `mad>=0.5|g<=0.09|Q3@D1000` on the minimal network (7.6 behind, SE 17.7, still one part from the best) and
   `mad>=0.5|g<=0.11|Q3@D1000` on #92's (6.5 behind). Under (b) the width start's pick also moves, from the best to
   `mad>=0.75|g<=0.07|Q3@D1000` (23.5 behind), one more part of anchoring. Under (c) nothing moves. While link's
   `default` keeps a width floor, a MAD baseline cannot move the published pick (0.75 stays as published); what (a)
   adds is the register rows and a flow start the literature supports. Spawning changes nothing under any option.
2. **May chinook's capture records ground or be named in a register row?** #280's owner answer 1(a) let grayling's
   capture table ground a value. For chinook, `research/chinook_stream_size.md` (`data/ch_mad_use.csv`, #52) measured
   detection under 0.5 m³/s at a relative rate of 0.14 to 0.61, and small streams near rivers of 10 m³/s or more at
   26.7 times the rate, which bears on a 0.5 m³/s floor. Options: **(a)** named in the notes and the write-up, not
   cited (no new source form); **(b)** cited, with a `ch_mad_use:<analysis>:<response>:<class>` form added to the
   checker and its test, as `gr_use` was; **(c)** left out. Recommended (a): the issue asks for values from the
   literature, and #52's tables are frozen on the v2 evidence.
3. **Is the near-river exception's discharge in scope?** link's chinook `default` also holds a discharge value there
   (`rear_river_discharge_min` 3 m³/s, distance 1000 m, width 15 m), and every rule in the region carries an
   exception. Options: **(a)** out, as the issue names gradient, width and MAD and the checker admits only those; a
   later member takes it; **(b)** in, with the checker extended to the exception's columns. Recommended (a).
4. **There is no chinook size-matched use rate to report beside the pick.** #139's decision asks for link's use rate as
   a check; link's MAD study measured bull trout, grayling, kokanee and rainbow only. Options: **(a)** say so in the
   write-up and #331's body and file nothing; **(b)** file a link issue for a chinook use rate. Recommended (a): the
   decision makes the use rate a check, not a setter.

## Phase 1: Check the rows and write the register rows

- [x] Read the owner's answers first: the last `### Answered at the plan gate` subsection of #331's body. Record each
  under "Decided at the gate" and take it out of `## Open decisions` (the last one out takes the heading with it); ask
  what the heading still lists before the phase that needs it
- [x] Re-read #139's `## Order` and `## Decisions` and #331's body and comments against this plan
- [x] Check every row the confirmed values cite or name (above) against its PDF: the quote verbatim and on its page,
  and the row's species, stage, life history, bound, value, unit, metric, kind and region saying what the source says
  (row 412's life history included). Record each row's verdict in findings.md, and for the other rows of the 60 the
  earlier audit that covers them; fix a wrong field in place and rerun `scripts/0280` until it passes
- [x] Where the check moves a value the owner confirmed, write it under `## Open decisions` and stop before that row
  (none moved)
- [x] `inst/method/baselines.csv`: chinook's six rows with the confirmed values, sources, purpose, standing and a note
  naming the rows for and against; an unchanged value carries the newest link tag holding it (checked equal at
  `193cb8aa`), a changed one `proposed`
- [x] `tests/testthat/test-baselines-register.R`: pin the existing `spawn_mad_min` block to grayling's row
  (`r$species_code == "GR" &`), since chinook's row would otherwise satisfy it; add permanent blocks that fail on a
  chinook value differing from link at its version and on an `overwintering` row (417) cited on a rearing row (review)
- [x] Restore-the-bug: each new block fails against the code or data it guards; record in findings
- [x] `devtools::test()` (with `LINK_REPO` pointing at a link checkout holding the tags; record which tag and path),
  `lintr::lint_package()` and `devtools::check()` clean

## Phase 2: Retune chinook rearing from the proposed start

Expected before the runs (the review's offline forecast, under the option chosen): see open decision 1.

- [x] Stage the published run's evidence in the worktree as #280 did: `data/fdis/derived_minimal/` and
  `data/fdis/build/fish.rds` from a copy whose md5s are the summary's `evidence_md5`
  (`c746c582;6a2e28f1;2e0f0f41`; else `PULL=TRUE scripts/0336-archive.R` for run `20261103_0838`); `LINK_REPO`
  holds `193cb8aa`
- [x] `KEY=CH_rear Rscript data-raw/baseline_repick.R`: the offline after on both readings, both starts, 1 and 1.96 SE
  (its own check that the table's start reproduces the table's picks runs first); log committed under
  `scripts/logs/habitat/`; compare with the forecast
- [x] Control: `EVIDENCE_DIR=data/fdis/derived_minimal DEV=1 SPECIES=CH DEV_DIR=data/tune/dev_ch_control`
  reproduces the published `data/tune/CH_rear_tune.csv`'s `dev_heldout`, `ddev_best` and `in_region` for every rule
  (within 1e-6) and its picks, through `data-raw/tune_table_compare.R` with `PICKS=recommended,recommended_flow`; a
  break goes to findings and stops the phase
- [x] Proposed (only where a rearing value is `proposed`): the same with `START=register
  DEV_DIR=data/tune/dev_ch_baseline`; scores equal the control's for every rule (`tune_table_compare.R`,
  `PICKS=recommended`, since the flow pick is expected to move), and its flow and 1.96-SE picks equal the offline
  repick's
- [x] `data-raw/tune_anchor_check.R` with `TUNE_DIR=data/tune/dev_ch_control LABEL=ch-control` and
  `TUNE_DIR=data/tune/dev_ch_baseline LABEL=ch-proposed`; commit both anchor logs and both `0320` DEV logs (which name
  the substituted values and the register's md5) under `scripts/logs/habitat/`
- [x] Read, beside the "before" (the minimal-network and #92 rows of the 20261104 anchor logs): whether each start's
  pick moves; that the published rule stays in the region (by construction, said so); the picks from link's `default`
  (= bcfishpass's values) and from the proposed start, and the best; `default_in_region`, `default_ddev` and the 1.96
  picks

## Phase 3: Read the spawning rows against the known spawning reaches

- [x] From `data/tune/parameter_sets/ch_spawn_scores.csv` (group set `common`, branch `stream`, reading `lines_all`):
  `link_default` (width-based), `ladder:width>=4|g<=0.0449|none`, `ladder:mad>=0.46|g<=0.0449|none`, the best rule,
  and the ladder rule of any changed spawning value; no run. A changed value off the ladder goes under
  `## Open decisions` (scoring it rewrites #323's tables)

## Phase 4: Report and file

- [x] `research/habitat_literature.md`: a section on chinook's baselines, plain-language walk first (what link holds,
  what the literature says for each value, what we propose and why, what the retune and the known-reach check show,
  that bcfishpass's values in link are `default`'s and the tuning's `default` carries no exception, what the proposal
  is not), then the rows checked and their verdicts; header `**Verified:**` revised; `research/README.md` row
- [x] `research/baseline_anchoring.md`: chinook rearing's after
- [x] #331's body: the fourth bullet marked decided on #139 (2026-12-03), with open decision 4's answer; #139's member
  row for #331 and its "To file when reached" chinook line updated
- [x] If any value is `proposed`: file the proposal in link as an issue beside link's grayling adoption issue (link is
  our repo): the values, the register rows, the evidence (the research section at the branch's commit) and the
  retune; name it in #331's and #139's bodies (filed: NewGraphEnvironment/link#588, links at f58e8d3c)
- [x] CLAUDE.md's Layout sentence on `inst/method/baselines.csv` names chinook's rows
- [x] NEWS bullet under the development heading; `Bump: patch` in the PR body (register rows, tests and logs; no new
  option)

## Owed at the end (reported, done after merge)

- [ ] link's decision on any proposed value (the link issue filed in Phase 4); once link adopts one, its row's
  `link_version` moves from `proposed` to that version and the test holds it there
- [ ] Mark #331's place in #139's member table done by hand once the PR merges

## Validation

- [x] Tests pass
- [x] `/code-check` clean (once over the branch: 5 rounds, ended on enumeration; `review-verdict.md`)
- [x] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: each cited or named literature row by its PDF passage, with `0280` passing; the register by
its test and the restored-bug runs; `START=register` for chinook by the control reproducing the published scores and
picks and the proposed run equalling the control's scores and the offline repick's picks; the anchoring numbers by
`data-raw/tune_anchor_check.R`'s committed logs; each research sentence by the log or evidence row it cites.
