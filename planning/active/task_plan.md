# Task: Grayling: read the FISS workbook records into the evidence (0250 keeps no grayling) (#281)

**If done:** the grayling capture tables count the Upper Peace and Pine FISS workbook surveys FDIS lacks, so the
evidence for grayling's `default` (#140, #280) covers the core of their BC range. **If never:** those tables rest on
the FDIS export alone, and the Upper Peace, where grayling are best studied, is represented only by what FDIS holds.

`scripts/0250-fiss-evidence.R` keeps only species that carry a `species_group` in `data/fdis_species_codes.csv`, and
grayling has none, so `data/fiss_evidence.csv` (and the evidence build's `workbook_species.csv`) hold BT, CH and DV
only, while the raw workbook records hold grayling.

## Decided at the gate

No plan gate in this pane: a coordinator-dispatched `park review` (GATE=coordinator), parked for the coordinator's
plan gate. The decisions below are mechanism, decided in the plan; the two stored-data and scope forks were answered
by the owner in the issue body (`### Answered at the plan gate, 2026-12-04`) and are recorded at the end of this
section.

- **`data/fdis_species_codes.csv` stays as it is; 0250 names grayling itself.** The issue proposes giving GR a
  `species_group`. That file is a tracked source of the methodology bundle (`data-raw/vignette_method.R` line 566,
  `f_codes`), so any change to it stales `method.rds` and fails `test-vignette-data.R` until a promotion, and a GR
  group would also send GR fish through `knw_size_class()` in `0240` (not `knw_fdis_species()` in 0310, which classes only the groups the breaks tile: corrected by code-check round 4), which needs GR
  length breaks in `data/fdis_size_breaks.csv`, a class definition nobody has made. Instead 0250 gets a script-level
  `presence_species <- "GR"`: those codes are kept with `species_group = "GR"` in its output, are never size-classed,
  and so land as `size_class = "unmeasured"` rows carrying `n_caught` (0250's existing formula: measured fish with no
  class count under `n_nolength`). 0240, 0310 and the FDIS tables do not change.
- **The FDIS dedupe is unchanged.** It already runs over every species' electrofished lengths
  (`ef_lengths` is built from all of `fish`), so the sites judged the same survey as an FDIS visit do not move; GR's
  electrofished fish at those sites drop as BT's do. `is_ef()` counts "boat electrofishing" as electrofishing, as it
  already does for every species: say so in the count (Phase 2), do not change it.
- **No evidence rebuild.** Placing the workbook grayling sites on link's segments (gradient, width, MAD class) is done
  by a data-raw script against the published build's schema, not by rerunning `0310`: a new evidence build moves the
  recipe every grade names and is a retune decision taken on Al's word (`CLAUDE.md`, "A full retune and a promotion
  each start on Al's word").
- **Phase 3's population choices** (review G3): the edge type is the FWA line's at the site's blue line and measure
  (as `visits_link.edge_type` is the visit's own line's, set by 0230), not `knw_link_place()`'s `segment_edge_type`;
  GR's range is the groups the published `visits_species.csv` marks `in_range` for GR (joined to `visits_link` for the
  group), with no call to the installed link, whose version moves `in_range`; "not blocked" is an absence rule and never
  applies to a presence, so it is not looked for; the downstream barrier comes from `knw_link_barrier_dnstr()` on
  `knw_link_flow()`'s codes, as 0310 does; the fished-area range (10 to 10,000 m2) applies only to the "with
  electrofishing effort" column, the only sites with an area, and the all-sites column is not area-filtered. The script
  reads the database holding the published build, m4's (`PGSERVICE=fresh_local`, `PGCONNECT_TIMEOUT` set), and
  logs `knw_discharge_load(conn)` beside the published run's load, refusing a different one.
- **Class breaks are not copied.** The new capture script and `data-raw/grayling_use.R` share one definition of the
  gradient, width and MAD classes, moved into a sourced helper; `grayling_use.R`'s output must come out byte-identical
  after the move.
- **Decision 1, answered (a) by the owner, 2026-12-04.** **Where the grayling workbook rows are stored.** (a, recommended) In `data/fiss_evidence.csv`, beside BT, CH and
  DV: one evidence table for every workbook species, and the next evidence build's `workbook_species.csv` carries
  grayling with no further change. Consequence: the file's sha256 moves now, so the next `0310` build's recipe moves
  with it (no published table changes until that build, which is already Al's call). (b) In a file of their own,
  `data/fiss_evidence_gr.csv`, written by 0250, with `data/fiss_evidence.csv` byte-identical; the evidence build never
  sees grayling until someone points `0310` at it. Under (a), `fiss_evidence.csv` carries `species_group = "GR"` while
  `fdis_species_codes.csv` gives GR none, which 0250's header says; link's consumer of the table (named in 0250's
  header) is mentioned in the PR. Both are covered by `inst/NOTICE.md`'s EcoCat row
  (`data/fiss_*.csv`). The phases below are written for (a); (b) changes Phase 1's output path and its byte check.
- **Decision 2, answered (a) by the owner, 2026-12-04.** **What "rerun #140's capture tables with the workbook visits as presence" means.** 0250's evidence holds a workbook
  site only where a kept species was caught, so the workbooks add grayling **presences without their absences**: a
  workbook site that caught other fish but no grayling is not in the table. Pooled into `gr_use.csv`'s cloglog model
  they would inflate the detection rate in whatever classes the Upper Peace surveys fall in. (a, recommended)
  `data/gr_use.csv` stays as published (`inst/method/baselines.csv`'s three GR rows cite its classes, and
  `test-baselines-register.R` holds those citations); a new `data/gr_use_workbook.csv` gives, per gradient, width and
  MAD class, the workbook grayling sites and fish beside `gr_use.csv`'s FDIS visits and detections, raw counts and no
  model. Workbook sites that are the FDIS survey sampled by another method sit at places `gr_use.csv` already counts,
  and are marked. `research/grayling_habitat.md` says whether they sit where FDIS's grayling sit. `inst/NOTICE.md`'s
  EcoCat row names it. (b) Widen the population so workbook absences exist too (every workbook site with fish, which
  0250 does not keep today) and refit `gr_use.csv` on both sources; larger, and it moves the evidence
  `baselines.csv` cites, so #280's proposal and the register are re-read against it. Phase 3 is written for (a).

## Phase 1: 0250 keeps grayling

- [x] Before building: read the owner's answers in the issue body's last `### Answered at the plan gate` subsection,
      record them under "Decided at the gate" and move them out of `## Open decisions`.
- [x] Inputs on this machine: `data/fdis/build/{sites,fish}.rds` must be the published build's (`md5_fish` in
      `knw_run_ledger("data/tune")`); restore with `PULL=TRUE scripts/0336-archive.R` where they differ. The database
      for 0250's `fwa_indexpoint()` placement: `PGSERVICE=fresh_local` on m4, `PGCONNECT_TIMEOUT` set.
- [x] Baseline run first, unchanged code (review A2): run `scripts/0250-fiss-evidence.R` on `main`'s code with
      `PGSERVICE=fresh_local` (the database #248 reproduced the tracked tables with on m4) and confirm it reproduces the
      tracked `data/fiss_evidence.csv`, `fiss_fdis_overlap.csv`, `fiss_stage_vs_class.csv` and
      `fiss_evidence_reconcile.csv` byte for byte. Keep that run's outputs aside (scratch) as the baseline every later
      comparison is made against. If it does not reproduce, stop: the difference is the machine's, and is written
      under `## Open decisions` before anything else is changed.
- [x] Edit `scripts/0250-fiss-evidence.R`: `presence_species <- "GR"`; `group_of()` gives a presence species its code
      as its group; size classes only for groups `data/fdis_size_breaks.csv` tiles (`focal` becomes "group in
      `breaks$species_group`"); the two evidence filters (lines 242, 253) keep presence species; the spawner rule
      stays char-only; **the stage comparison's `staged` (line 348) keeps only groups `breaks` tiles** (review B1:
      without it `row_cmp` sends 159 staged GR rows to `knw_size_class()`, which stops after `fiss_evidence.csv` is
      already written); `min_len_s3`/`max_len_s3` (lines 263-264) take lengths from fish with a length above 0, not
      from classed fish, so GR rows keep their Step 3 lengths (review G1; byte-neutral for CH and char, whose fish
      have a class exactly when their length is above 0); a reconcile row `presence_species_in_fdis` counts GR fish
      the dedupe dropped, by method (review G2); the reconcile's buckets gain `presence_only` (a presence species' fish, not FDIS, with a code)
      so every Step 3 fish still lands in one bucket; the closing message counts GR. Header comment and
      `scripts/README.md`'s 0250 lines say grayling is kept as presence with counts and no size class, and why
      (`fdis_species_codes.csv` is a bundle source).
- [x] Run it. Verify against the baseline run's outputs: the reconcile passes; `fiss_evidence.csv` minus its GR rows
      is byte-identical; `fiss_fdis_overlap.csv` and `fiss_stage_vs_class.csv` byte-identical; GR rows are
      `size_class` `unmeasured` only, with `species_group` `GR`; GR conserved (`presence_only` + GR in FDIS + GR with
      no Step 1 site equals the owner-group GR Step 3 count, taken independently from `step3_all`); GR rows' `n` sums
      to their `n_caught`. In `fiss_evidence_reconcile.csv` these rows are expected to move and the commit message
      lists their before and after (review A1): `buckets` (`not_focal` shrinks, `presence_only` appears),
      `evidence_sites_unplaced`, `evidence_sites_not_placeable` and `site_gradient_vs_fwa_median_ratio` (all over every
      evidence site, now with GR's); every other row byte-identical.
- [x] `test-vignette-data.R` and `test-settings-register.R` still pass (no bundle source moved).

## Phase 2: count what the workbooks add for grayling

- [x] From the new rows and `knw_fiss_visits()` (with the groups' Step 2 forms): workbook grayling sites, fish,
      reports and watershed groups; by method; how many are electrofishing with effort (`scores`); how many fish
      the FDIS dedupe dropped as already in FDIS (the reconcile's `presence_species_in_fdis`); "boat electrofishing"
      counted separately from backpack, saying that it never `scores` (`knw_fiss_visits()` takes effort from
      `sampling_method == "EF"` only and scores `method == "electrofishing"` exactly). Reconcile the issue's 804 UPCE
      rows with findings' 1,080 (804 are `GR`-coded; 276 written-out names).
- [x] The same groups' FDIS grayling visits beside them (`visits_species.csv`, `species_code == "GR"`, joined to
      `visits_link.csv` for the group, which `visits_species.csv` lacks), so
      the count says how much the workbooks add over FDIS in UPCE and PINE.
- [x] Log to `scripts/logs/habitat/<yyyymmdd>_grayling_workbook.txt` (UTC date), from a committed script.

## Phase 3: grayling capture classes with the workbook sites (decision 2 (a))

- [x] Move the gradient, width and MAD class breaks and labels out of `data-raw/grayling_use.R` into a sourced helper
      (`data-raw/grayling_classes.R`), and rerun `grayling_use.R`: `data/gr_use.csv` must come out byte-identical (it
      is seeded; it checks the published evidence's md5s itself). Add the helper to its dirty check (line 82), so the
      log's commit stamp names a changed helper; the rerun's log is not committed (the published log stays the one
      `research/grayling_habitat.md` cites).
- [x] New `data-raw/grayling_workbook_use.R`: the grayling workbook sites, placed on the published build's segments
      (the schema and run `data/thresholds.csv` names) with `knw_link_place()`, `knw_link_flow()` and
      `knw_link_width()`, filtered as "Decided at the gate" says (FWA line edge type on the stream branch, not in a
      river polygon, wetland or lake, in GR's range from `visits_species.csv`, no natural barrier to GR downstream by
      `knw_link_barrier_dnstr()`), with the funnel logged, ending at the written totals, and the sites with no link
      segment counted (a `fwa_indexpoint()` placement can sit on a line link's segments lack); classed by the shared helper on `segment_gradient`,
      `cw_deploy` and `mad_pick`. Refuses a schema whose build is not the published run (`knw_build_record()`).
- [x] Writes `data/gr_use_workbook.csv`: variable x class, workbook grayling sites and fish (and those with
      electrofishing effort), beside `gr_use.csv`'s `n_visits` and `n_detect` for `gr_caught`; and its log.
- [x] `inst/NOTICE.md`: the EcoCat row names `data/gr_use_workbook.csv`.
- [x] `research/grayling_habitat.md`: what the workbooks add (Phase 2's counts), whether their sites sit in the classes
      FDIS's grayling sit in, and whether anything in #280's proposed `default` reads differently; plain-language
      walk first, specification below (`CLAUDE.md`, "Report a result as a plain-language walk").

## Phase 4: close

- [x] `NEWS.md` bullet (data and evidence change; `Bump: patch` in the PR body).
- [ ] `/code-check branch` (three-round floor), fixes as follow-up commits.
- [ ] `/planning-archive`, then `/gh-pr-push` (`Closes #281`).

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: 0250's baseline run reproduces the tracked outputs before any edit; after the edit, the
old rows are byte-identical and only GR rows are added, with the reconcile passing; `gr_use.csv` byte-identical after
the class helper moves; the methodology bundle's tests unchanged; the workbook capture script logs its funnel and
refuses a build other than the published one.
