# Task: Bull trout rearing: baseline gradient, width and discharge values from the literature, then retune from them (#544)

**If we do it:** bull trout rearing starts its tuning from gradient, channel width and discharge values we can defend
from the literature, and each is published with what it rests on. **If we never do:** the published rule keeps leaning
on starting values nobody has checked: on the network we publish from, two of its parts were chosen by the start and
not by the fish.

`link`'s `default` for bull trout rearing (the same at the published build's commit `193cb8aa` and at tag v0.117.1) is
gradient to 10.49 %, channel width from 1.5 m and mean annual discharge (MAD) from 0.021 m³/s. The tuning counts
departures from `width>=1.5|g<=0.1049|none`; its flow start is `mad>=0.021|g<=0.1049|none`. Both starts pick
`mad>=0.35|g<=0.1049|none`, 65.3 behind the best (SE 73.7); the best rule a pick may be is `mad>=0.1|g<=0.2|none`. The
one-SE region holds 241 rules, all on MAD, with gradients from 10.49 % to 30 %.

## Decided at the gate

No plan gate in this pane: a `park review` dispatched under the coordinator, whose plan gate decides at the resume.
Mechanism decided while planning (not put to the owner):

- **The pattern is #331's (chinook)**: check rows against their PDFs, write the register rows, repick offline, a DEV
  control and a DEV run from the register, the anchoring check, the write-up, a proposal issue in `link`.
- **Three rows, rearing only.** Spawning waits on redd evidence (#33) and the near-river exception is out, as the issue
  says.
- **Where bull trout were caught is named in the notes and the write-up, never cited as a source** (the answer #331's
  gate gave for chinook): #28's use curve (`data/bt_rear_use_curve.csv`, frozen on an older build) falls to 0.66 at
  10.49 to 12.49 %, and those visits are largely the ones the tuning scores, so a start set from them would pick itself.
- **15 % is written 0.15, not 0.1549.** The source's cut is at 15 %, 0.15 is a step of the tuning's gradient ladder,
  and `START=register` refuses a value that changes the grid (0.1549 would).
- **0.021 m³/s is `link`'s width floor restated as flow**: `link`'s research takes the median MAD of modelled segments
  about 1.5 m wide. So the discharge row says it stands or falls with the width row, source `start`.
- **A `none` row (124) is named, not cited**: it records a search, not a value.
- **Mochnacz 2021's 15 % is no second source**: its patches (under 15 %, orders 1 to 3, over 70 ha; PDF pp. 38 and 146)
  are defined from other papers, Isaak et al. among them. It may be named as use of the same cut.
- **New rows are appended, never inserted** (research files and the register cite rows by number).
- **The research page for bull trout rearing is regenerated**, because it prints and pins the register's rows for its key.

## Open decisions

1. **Which three starting values should bull trout rearing have?** Only the gradient changes what the tuning picks. No source gives a limit for channel width as `link` measures it (one BC model rates streams under about 3 m as low, not absent), and none gives one for mean annual discharge.
   - (a) Recommended: gradient 15 %, with width 1.5 m and discharge 0.021 m³/s kept as placeholders. Isaak et al. (2015) cut their stream network at 15 % because under 1 % of bull trout and cutthroat records were steeper, and bull trout reared to 14.5 % in the Morice; against it, about 95 % of the juvenile sites in their data are at 12 % or less. The pick would go from 0.35 m³/s and 10.49 % to 0.15 m³/s and 15 %: closer to the best rule on the network we publish from, further from it on the older full network. We would also ask `link` to take 15 % as its own limit, which would draw steeper streams on its default maps if accepted. Nothing published changes here, and the row can be edited back.
   - (b) keep all three of today's values and only record what they rest on. The register would say the gradient has no source, the pick stays at 0.35 m³/s and 10.49 %, and nothing is asked of `link`. Nothing published changes, and the row can be edited later.
   - (c) gradient 20 %, the other two kept. Washington's fish passage manual (2019) calls 20 % the upper limit of rearing for resident trout and bull trout, as expert judgement with no study cited; bull trout are recorded steeper in Oregon, a three-state US survey and BC. The pick would be the best rule allowed on the network we publish from (0.1 m³/s and 20 %). We would ask `link` for 20 %, which draws more steep stream than (a) if accepted. Nothing published changes here, and the row can be edited back.
   If not answered: the build writes (a).
2. **If the gradient changes, should the published bull trout rearing rule move now, or at the next full retune?** The published rule is what `link` reads for its tuned streams. Under 1(b) nothing moves and this falls away.
   - (a) Recommended: leave it for the next full retune (#491), and note there that `link` should hold the new starting value first. This work reports what the pick would become. The published table and maps stay as they are; nothing to undo.
   - (b) move it now, as a separate piece of work after this one: a full scoring, grading and comparison run, then a promotion. The published thresholds and grades for bull trout rearing change, and the new rule admits every stream the current one does and more. The replaced files are archived, so it can be undone by promoting them back. It would be redone at #491.
   If not answered: the published rule is left as it is, as (a).

## Phase 1: Check the rows, look for sources, write the register rows

- [ ] Read the owner's answers first: the last `### Answered at the plan gate` subsection of #544's body. Record each
  under "Decided at the gate" and take it out of `## Open decisions` (the last one out takes the heading with it)
- [ ] Re-read #139's `## Order` and `## Decisions` and #544's body and comments against this plan
- [ ] Read each row the register will cite or name against its PDF, whole row, not only the quote: gradient 95, 96, 97,
  98, 99, 102, 190, 482, 487, and the access rows that also speak of rearing or use, 1156, 1160, 1163 (review); width 105, 106, 107, 108, 474; discharge 122, 124. Record a verdict for each in
  findings.md. Fix a wrong field in place, and every copy of the corrected fact (`research/`, the page's block). An edit
  to row 95, 98, 105, 107, 124 or 190 also updates its `md5` in `research/tuning/blocks/bull_trout_rearing.yml` and that
  file's "read against its PDF" date, or the page generator stops (review)
- [ ] Read `research/bull_trout_juveniles.md` and `research/bull_trout_forms.md` against the three values, as the issue
  asks, and record what they say (they call themselves no source for thresholds) (review)
- [ ] Read the sources we already hold that no bull trout rearing row uses for these values, and append a row for each
  statement that bears on one: D'Angelo and Muhlfeld 2011 (occurrence falls with gradient and rises with stream width,
  79 reaches, Glacier National Park; PDF pp. 4, 28 and 59), Mochnacz 2021 (juvenile occupancy highest at 2 to 6 %, 100 to
  3000 ha, Prairie Creek, NWT; PDF p. 157), Cope 2007 (juveniles prefer 0.5 to 2 %, upper Kootenay; PDF p. 3). Append row 1163's passage (Washington's
  2019 manual, p. 10-7: 20 % as the upper limit of rearing) as a `rearing` / `rear_gradient_max` row too: the checker
  refuses an access row on a rearing baseline (review)
- [ ] Look for a source for width and discharge, one bounded pass: the bull trout and habitat stores with expectations
  written first, then the originals our rows relay and studies likely to give a stream-size limit (names to look for,
  unchecked: Dunham and Rieman 1999, behind row 105; Watson and Hillman 1997, behind row 99; Ziller 1992, behind row
  98; Parkinson and Haas 1996, BC; Rich et al. 2003; Ripley et al. 2005; Al-Chokhachy et al. 2010; Rodtka et al. 2015).
  File at most three through `scripts/0270`, each only if it states a value or limit for rearing gradient, width or
  flow; list the rest in a new issue (review). Log what was searched and not found, and revise row 124's note
- [ ] Where a source found, or a row corrected, would move a value the owner answered: write it under
  `## Open decisions` and stop before that row
- [ ] `inst/method/baselines.csv`: bull trout's three rearing rows. Under 1(a): gradient 0.15, `proposed`, source row
  95 and row 190, biological, grounded, the note giving what is against it (about 95 % of juvenile sites at or under 12 %
  in row 487; mean 3.2 % in row 190; the fall in catch above 10.49 %; the 20 % limit in the new row from 1163 and steeper
  sightings in rows 98, 99 and 1156; row 95 pools cutthroat; Isaak's slopes are from another stream network); width 1.5,
  the newest `link` tag holding it, `start` with rows 107 and 105, screening, placeholder (1 and 2 m are wetted widths,
  narrower than a channel's; rows 108 and 474, named and not citable, rate under 3.05 m bankfull low, not absent); MAD 0.021, the same tag, `start`, screening, placeholder, the note giving `link`'s
  conversion, Isaak's summer flow (row 122) and the search (row 124). Under 1(b) the gradient row is 0.1049 at the newest
  tag, `start`, placeholder. Under 1(c) it is 0.2, `proposed`, the new row from 1163 with rows 98 and 99, biological,
  grounded, the note saying it is expert judgement (review). In the same commit run
  `KEYS=BT_rear Rscript data-raw/tuning_reports.R`, since the page prints these rows and its test compares it byte for
  byte (review)
- [ ] `tests/testthat/test-baselines-register.R`: bull trout holds exactly the three rearing rows; each value with a
  `link` version is refused when it differs from `link`'s `default`; a bull trout spawning row cited on a rearing row is
  refused. Restore the bug for each and record it in findings.md
- [ ] `scripts/0280` passes on the changed table (Zotero synced; the OCR cache copied in first), log committed. If a
  paper was filed: its members and additions files are committed and the stores that take it are updated and pushed

## Phase 2: Retune from the proposed baselines

Forecast, from the saved tables (offline, 2026-12-28; deviance behind the best, SE):

| start gradient | published network, both starts | #92's full network, both starts |
|---|---|---|
| 10.49 % (today) | `mad>=0.35\|g<=0.1049\|none` (65.3, 73.7) | `mad>=0.1\|g<=0.3\|none` (0.6, 9.9) |
| 15 % | `mad>=0.15\|g<=0.15\|none` (30.6, 42.3) | `mad>=0.15\|g<=0.15\|none` (39.8, 43.2) |
| 20 % | `mad>=0.1\|g<=0.2\|none` (0.7, 9.9) | `mad>=0.15\|g<=0.2\|none` (32.9, 45.1) |

A width start of 1, 1.5 or 2 m, or a flow start of 0.021 m³/s, gives the same one-SE pick at each gradient above.

- [ ] Stage the published run's evidence in the worktree as `data/fdis/derived_minimal/` and `data/fdis/build/fish.rds`,
  copies whose md5s are the summary's `evidence_md5` (`c746c582…;6a2e28f1…;2e0f0f41…`) and the ledger's; a `link`
  checkout holding `193cb8aa` and the register's tags for `LINK_REPO`
- [ ] `KEY=BT_rear Rscript data-raw/baseline_repick.R`: both readings, both starts, 1 and 1.96 SE; compare with the
  forecast; log committed
- [ ] Control: `EVIDENCE_DIR=data/fdis/derived_minimal DEV=1 SPECIES=BT DEV_DIR=data/tune/dev_bt_control Rscript
  scripts/0320-tune-run.R` (without `EVIDENCE_DIR` it reads a directory this worktree lacks; review) reproduces the
  published `data/tune/BT_rear_tune.csv` and `BT_spawn_tune.csv` through `data-raw/tune_table_compare.R` with
  `PICKS=recommended,recommended_flow`; a break goes to findings.md and stops the phase
- [ ] Proposed (where a value is `proposed`): the same command with `START=register
  DEV_DIR=data/tune/dev_bt_baseline`. Against the control: rearing with `PICKS=` (blank, since both picks are expected to
  move and the script stops on a pick that differs; review), spawning with `PICKS=recommended,recommended_flow`. Compare
  rearing's picks with the offline repick's separately
- [ ] `data-raw/tune_anchor_check.R` on both directories (`LABEL=bt-control`, `bt-proposed`); commit both logs and both
  `0320` DEV logs under `scripts/logs/habitat/`
- [ ] Read against the "before": the pick from `default`, from the flow start and from the proposed baselines, beside
  the best a pick may be; the parts between them; and say plainly if the start still chooses (the forecast says under
  15 % it still chooses two parts on the published network, and two where it chose none on #92's)

## Phase 3: Report and file

- [ ] `research/habitat_literature.md`: "Bull trout rearing's baselines", in plain language first (what `link` holds, what
  the literature says of each value, what we propose, what the retune shows, what it is not), then the rows checked; the
  file's "Bull trout" section, header and row counts brought level; `research/README.md`'s
  rows for this file and for `baseline_anchoring.md`; the evidence table's row count in `research/flow_requirements.md`
  and `research/thermal_requirements.md` (1,310 before new rows; review)
- [ ] `research/baseline_anchoring.md`: bull trout rearing's before and after
- [ ] `research/tuning/blocks/bull_trout_rearing.yml`: its prior and "left open" re-read against the new rows and any
  corrected one; `KEYS=BT_rear Rscript data-raw/tuning_reports.R`; `test-tuning-report.R` passes
- [ ] If the gradient is `proposed`: file the proposal in `link` (the value, the register rows, the evidence and the
  retune, with `link`'s own observed 12.5 to 13.1 % beside it), asking for the exact value, since `link`'s habit
  of writing 15 % as 15.49 % would fail the register's test and add a step to the grid (review); name it in #544's and
  #139's bodies
- [ ] On 2(a) with a changed gradient: add to #491's body that the bull trout pick starts from the new value only if
  `link`'s build holds it first (review)
- [ ] #139's member row for #544; on 2(b), file the promotion as its own issue on the baselines track
- [ ] `CLAUDE.md`'s sentence on `inst/method/baselines.csv` names bull trout rearing's three rows
- [ ] NEWS bullet under the development heading; `Bump: patch` in the PR body

## Owed at the end (reported, done after merge)

- [ ] `link`'s decision on the proposed gradient; once `link` takes it, the row's `link_version` moves from `proposed`
  to that version
- [ ] Mark #544's place in #139's member table done by hand once the PR merges

## Validation

- [ ] Tests pass (the suite split into parallel processes), `lintr::lint_package()` adds none, `devtools::check()` clean
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: each cited or named row by its PDF passage, with `0280` passing; the register by its test and
the restored-bug runs; the retune by the control reproducing the published scores and picks, and the proposed run
equalling the control's scores and the offline repick's picks; each research sentence by the row or log it cites.
