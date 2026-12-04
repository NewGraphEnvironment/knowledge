# Task: Grayling: propose link's default from the evidence, start the baselines register, and retune from it (#280)

**If done:** grayling's `default` in link is a baseline we stand behind, recorded in a register that says what each
value rests on, and the tuning's grayling rearing pick is read from it. **If never:** the evidence #140 gathers sits
beside a `default` set to get started, and the tuning keeps refining that start.

#140 gathered what the literature and grayling capture records say about where grayling rear and spawn
(`research/grayling_habitat.md`, `data/literature_evidence.csv`'s GR rows 1190-1304, `data/gr_use.csv`). This issue
turns it into a proposed baseline, creates the baselines register #139 specifies (`inst/method/baselines.csv`) with
grayling's rows as its first, retunes grayling rearing from the proposed start, and reports it. link's `default` for
grayling today (link at the published build's commit `193cb8aa` and at link's `main`, v0.104.0, alike):

| stage | gradient max | channel width min | MAD min |
|---|---|---|---|
| rearing | 3.49 % | 1.5 m | 0.021 m³/s |
| spawning | 2.49 % | 4 m | 0.2 m³/s |

## Decided at the gate

No plan gate in this pane: a `park review` dispatched under the coordinator (the coordinator's plan gate decides at the
resume). Mechanism decided while planning (mechanism is promoted, so it is not put to the owner); the Plan review's
corrections (`review-plan.md`) are folded in and marked "(review)":

- **How a run gets the proposed start: `0320` reads the register itself.** `START=register` makes `0320` substitute the
  register's `proposed` rows into link's `default` rows (for the species the register holds) before `knw_tune_grid()`
  builds the grids, and pass link's current `default` values as extra ladder steps (`grid_args`), so the grid and the
  scores stay the published run's whatever values the owner confirms (review: `knw_tune_grid()` adds the start's own
  gradient and MAD to the ladders and drops the old ones, `R/tune_grid.R:80-82`). Refused without `DEV=1`, and with
  `DEV_DIR` left at `data/tune/dev`, so a proposed-start run never overwrites the published-start pick report. One
  source of truth (the register), no hand-written override file, `knw_tune_grid()` unchanged. The log names the
  substituted values and the register's md5. No candidate (non-DEV) run from a proposed start: it would need
  `knw_tune_promote()` to refuse it.
- **The "after" is computed twice, and the two must agree** (review). Offline: neither the scores nor the region depend
  on the start, so recomputing `departures` and `departures_flow` from the proposed row on a saved `<key>_tune.csv`
  (from its `size_var`, `size_min`, `grad_max`, `exc_q`) and calling `knw_tune_repick()` (1 and 1.96 SE, both starts)
  and `knw_tune_anchor()` gives the after with no run. In `0320`: the DEV run from `START=register`. The offline pick
  equal to the DEV run's is the acceptance test for `START=register`. The offline method also gives #92's reading its
  after, from the table in git at `5500b94a:data/tune/GR_rear_tune.csv` (behind
  `scripts/logs/habitat/20261104_tune_anchor_check-published.txt`), so both rows of the issue's "before" table get an
  "after" and no reading is cut.
- **The DEV runs read the published run's evidence** (review, a blocker): `EVIDENCE_DIR=data/fdis/derived_minimal`,
  whose tagged ledger `scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv` names link run
  `20261102_203300-60ab009d` at `193cb8aa`. The default `data/fdis/derived`'s newest ledger is #145's full build (link
  `4dfbfa49`), so without it `0320` would read link's thresholds at the wrong commit and write the wrong run into the
  summaries. This worktree has no `data/fdis/`: stage `derived_minimal/` and `build/fish.rds` into it first (a
  symlink to a copy whose md5s are `c746c582;6a2e28f1;2e0f0f41` serves, as `.knw_path_key()` does not resolve links;
  `0320` reads `fish.rds` even for GR alone).
- **A control run before the proposed run.** `DEV=1 SPECIES=GR` with no `START` must give back the published
  `data/tune/GR_rear_tune.csv`'s `dev_heldout`, `ddev_best` and `in_region` for every rule (within 1e-6; both are
  rounded to 6 decimals, `0320:405`) and its `recommended` rule, so any change in the proposed run is the start's
  alone. Scorer commits since the published run (#226, #260, #276) are what could break it; a break is written to
  findings and stops Phase 2.
- **The register's test reads link from `LINK_REPO`** (default `../link`, resolved from the repo root, not
  `tests/testthat`), not an installed link (link is no dependency): a row with a link version is held to link's
  `default` thresholds at tag `v<version>` (all of link's tags have that form); the test skips naming the cause where no
  checkout is found (CI) or the tag is missing. Its checks live in an internal function taking a data frame, so the
  restore-the-bug runs feed it a modified copy. Checks reading `data/` skip with no source tree, since `.Rbuildignore`
  drops `^data$` (review).
- **A value link already holds carries that link version, not `proposed`** (review, from #139's "is (or is proposed to
  be) in"): an unchanged value gets `link_version` 0.104.0 (link's GR `default` row is the same at v0.78.1, `193cb8aa`
  and v0.104.0), so the test holds those rows to link in this PR; only a changed value is `proposed`.
- **Spawning is not retuned.** Grayling spawning has no response in the tuning (`GR_spawn_v1` is `no_response`: summer
  electrofishing samples rearing, and only char carry spawner evidence), so its register rows rest on the literature
  and Hagen et al.'s segments alone, and the write-up says why there is no spawning retune.
- **Every number in a register row cites its evidence**: `literature_evidence:<row>` (the test checks the row's
  `species_code`, `life_stage` and `parameter` match the register row, review), `gr_use:<response>:<variable>:<class>`
  (checked against `data/gr_use.csv`), `hagen_segments` (naming `data-raw/grayling_segments.R` and its log), or says
  `start` or `borrowed:<source>`.

Not run now: the plan and its review only. The build starts on the coordinator's plan gate or the owner's word.

## Open decisions

1. **May a baseline rest on the tuning's own capture records?** `data/gr_use.csv` counts the same 1,580 visits the
   tuning scores. #139's register spec lists the capture tables as a source, but a start set from those visits is not
   independent of the region it is read against, so the anchoring "after" cannot show the start choosing less on its
   own. (a) Allow it, the row's source naming `gr_use` and the write-up stating the dependence (recommended, as #139
   lists the capture tables); (b) literature and Hagen et al.'s segments only, which leaves the rearing gradient with
   sites holding grayling on segments to 6.96 % (row 1263) and no limit; (c) allow it only beside a literature source,
   `placeholder` otherwise. Its answer sets the rearing gradient's standing in decision 2.
2. **The six values to propose** (rearing and spawning gradient, width, MAD). The draft below is read from
   `research/grayling_habitat.md`; the build writes whatever the owner confirms. Draft:

   | stage | part | now | draft | rests on | purpose | standing |
   |---|---|---|---|---|---|---|
   | rearing | gradient max | 3.49 % | 5.49 % | catch rate holds to 5.49 % and falls at 5.49–8 % (2 of 152 visits; `gr_use`), though with river-polygon visits kept the 2–5.49 % classes read somewhat lower (0.62–0.78); sites holding one grayling of any size on segments to 6.96 % (row 1263); against it, reviews call grayling rearing habitat low gradient (rows 1193-1197) | biological | grounded under decision 1 (a), placeholder under (b) |
   | rearing | width min | 1.5 m | 1.5 m | juveniles at sites from about 1 m wetted (row 1272; wetted, where link's floor is channel width) and selecting 1–8 m channels (row 1215); the catch rate's drop under 2 m goes with fewer visits catching any fish | screening | placeholder |
   | rearing | MAD min | 0.021 m³/s | 0.021 m³/s | no source gives a MAD; the catch rate's drop under 0.021 goes with fewer visits catching any fish | screening | placeholder |
   | spawning | gradient max | 2.49 % | 2.49 % | spawning streams of medium (row 1190) and low gradient (rows 1191, 1192); spawning where gradient and scour are less severe (row 1255); over 99 % of Hagen et al.'s spawning segments under 2.49 % | biological | grounded |
   | spawning | width min | 4 m | 3 m | one constructed channel averaging 3.0 m (width type not stated) drew spawners (row 1203); no source gives a minimum | biological | placeholder |
   | spawning | MAD min | 0.2 m³/s | 0.2 m³/s | peak-spawning flows of 0.21 and 0.25 m³/s in that 3 m channel (rows 1224, 1225); spawning flows from 0.096 m³/s (row 1223), none of them a MAD | biological | placeholder |

   Note for the owner: the drafted rearing rule (`width>=1.5|g<=0.0549|none`) is the published pick on the minimal
   network, so the retune from it picks it again by construction (0 departures). A different width or MAD would make
   the retune say more.
3. **The standing in the published thresholds table.** `data/thresholds.csv` (`knowledge/thresholds/v1`, not yet
   uploaded; link plans to read it) prints `default_value`, link's current `default`, while the register holds the
   proposed value, which link has not adopted. (a) Leave the table's columns as they are in #280 and move #280's
   "standing in the thresholds table" to #139's "To file when reached" (whose standing item already waits "once
   several species have rows"), editing #280's body to say so (recommended: no published-schema change for a value
   nobody uses yet); (b) add a `default_standing` column now through `ONLY=thresholds 0325` (local build only),
   reading `placeholder` for every current grayling value.

## Phase 1: The proposed default and the baselines register

- [ ] Read the owner's answers first: the last `### Answered at the plan gate` subsection of #280's body. Record each
  under "Decided at the gate" and take it out of `## Open decisions` (the last one out takes the heading with it); ask
  what the heading still lists before the phase that needs it
- [ ] Re-read #139's register specification (its `## Order` paragraph) and #280's body against this plan
- [ ] `inst/method/baselines.csv`: one row per species × stage × part, columns `species_code`, `stage`,
  `link_parameter` (link's column name, e.g. `rear_gradient_max`), `value`, `unit`, `link_version` (the version the
  value is in, or `proposed`), `source` (`;`-joined, the forms above), `purpose` (`biological` or `screening`),
  `standing` (`grounded`, `borrowed` or `placeholder`), `note`; grayling's six rows with the confirmed values
- [ ] An internal checker (`R/`, taking the register as a data frame) and `tests/testthat/test-baselines-register.R`:
  columns and vocabularies; unique species × stage × part; `link_parameter` one of link's six threshold columns;
  `value` numeric and in link's units (fractions for gradient); every cited source resolves as above (skipped with no
  source tree); a row with a link version equals link's `default` at `v<version>` from `LINK_REPO` (skipped, naming
  why, with no checkout or no tag)
- [ ] Restore-the-bug through the checker on modified copies: a wrong value against link at a version, a bad standing,
  a cited row of another species, stage or parameter, and a `gr_use` class that does not exist each fail; record in
  findings
- [ ] `devtools::test()`, `lintr::lint_package()` and `devtools::check()` (no source tree) clean

## Phase 2: Retune grayling rearing from the proposed start

- [ ] Stage the published run's evidence in the worktree: `data/fdis/derived_minimal/` and `data/fdis/build/fish.rds`
  from a copy whose md5s are the summary's `evidence_md5` (else `PULL=TRUE scripts/0336-archive.R` for run
  `20261103_0838`); `LINK_REPO` holds `193cb8aa`
- [ ] `scripts/0320-tune-run.R`: `START=register` (above), DEV only, a named `DEV_DIR` only; header INPUT/RUN lines say
  so; the log names each substituted value and the register's md5
- [ ] Offline after (above): a short `data-raw/` script reading the register and a tune table, writing the repicks and
  anchoring for the published minimal-network table and #92's (`5500b94a`), its log committed under
  `scripts/logs/habitat/`
- [ ] Control: `EVIDENCE_DIR=data/fdis/derived_minimal DEV=1 SPECIES=GR DEV_DIR=data/tune/dev_gr_control` reproduces
  the published scores and pick (see Decided at the gate), checked by a named comparison whose log line says which
  columns it compared; stop and write it under findings if it does not
- [ ] Proposed: the same with `START=register DEV_DIR=data/tune/dev_gr_baseline`; its `dev_heldout`, `ddev_best` and
  `in_region` equal the control's for every rule (the same named comparison), and its pick equals the offline pick
- [ ] `TUNE_DIR=data/tune/dev_gr_control LABEL=gr-control` and `TUNE_DIR=data/tune/dev_gr_baseline LABEL=gr-proposed`
  through `data-raw/tune_anchor_check.R`; commit both anchor logs and both `0320` DEV logs (which name the substituted
  values and the register's md5) under `scripts/logs/habitat/`, so the after is tied to the register
- [ ] Read, beside the "before" (the minimal-network row of
  `scripts/logs/habitat/20261104_tune_anchor_check-minimal-20261103_0838.csv`, and #92's of `-published`): whether
  the pick moves; that the published rule stays in the region (the region does not depend on the start, so by
  construction: say so); the three picks (from the proposed `default`, from its flow version, the best); and the other
  columns a new start moves (review): `departures_flow` counts from the start's gradient, so the flow start becomes
  `mad>=0.021|g<=0.0549|none` with the MAD unchanged; `recommended_flow`, `rule_recommended_196`,
  `rule_recommended_flow_196`, `default_in_region`, `default_ddev` and `dev_default`

## Phase 3: Report and file

- [ ] `research/grayling_habitat.md`: a section with the proposal (each value, what it rests on, its purpose and
  standing), the retune's before and after on both readings, and what the retune cannot show (spawning; the dependence decision 1's
  answer leaves); header `**Verified:**` and Status revised. Plain-language walk first, specification below (CLAUDE.md)
- [ ] `research/baseline_anchoring.md`'s grayling "before" section gains the "after"; `research/README.md`'s rows for
  both files and a row note for the register
- [ ] The standing in the thresholds table, as Open decision 3 settles it
- [ ] CLAUDE.md's Layout gains one sentence on `inst/method/baselines.csv` and its test, beside `settings.csv`
- [ ] File the proposal in link as an issue beside link's open issue on re-tuning `default_tuned`'s GR, RB and KO MAD minima on wet (link is our repo): the six values,
  the register rows, the evidence (`research/grayling_habitat.md` at the branch's commit), and the retune; name it in
  #280's and #139's bodies
- [ ] NEWS bullet under the development heading; `Bump: minor` in the PR body (a new tracked register and a `0320`
  option)

## Owed at the end (reported, done after merge)

- [ ] link's decision on the proposed values (the link issue filed in Phase 3); once link adopts them, the rows' `link_version` moves from `proposed` to that version and the test holds them to it
- [ ] Mark #280's place in #139's member table done by hand once the PR merges

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the register by its test and the restored-bug runs; `START=register` by the control
reproducing the published scores and pick, and the proposed run's grid and scores equalling the control's; the
anchoring numbers by `data-raw/tune_anchor_check.R`'s committed logs; each research sentence by the log or evidence row
it cites.
