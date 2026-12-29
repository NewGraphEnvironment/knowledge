# Task: Tune on link's access with its overrides, leaving each visit out of its own, so resident populations above barriers count (#131)

`0310` flags each visit with `barrier_dnstr_<sp>`: a natural barrier to the species lies downstream, read before link's
lifts. `knw_tune_run()` drops every flagged visit. That keeps a visit's own catch from deciding whether it is in the
sample, but it also drops every resident population above a falls or a steep reach, and link then applies the rule to
those reaches through its lifts. This issue gates each species on link's access with the lifts included, and counts a
visit above a lifted barrier only when records other than its own lift that barrier.

This plan is the **first piece**: the gate as package code, switched off by default, its population counted for every
species, and westslope cutthroat rearing tuned with it beside the published run. Nothing published moves. The rest
(switching it on for every species, the retune and the promotion) is filed as its own issue in Phase 4.

## Decided at the gate

- **Westslope cutthroat first, and no tuned rule changes without the owner's yes** (owner, 2026-12-28, in the issue).
- **First piece only** (the issue: "cut so its plan carries the first piece and files the rest"). It ends at a
  measurement; no candidate run, no promotion, no change to `0310`, `0320`, `settings.csv` or the articles.
- **The override rule stays in link** (the issue's decision 2, recommended option). The lifts and the records behind
  them come from `link::lnk_barrier_overrides(evidence =)`, never from a rule rewritten here. A link build from 0.84.0 on carries
  them as `<schema>.barrier_override_evidence` (with the rule's name, `lift_rule`, from 0.93.0); the published build (link 0.78.1) predates that table, so Phase 2 makes
  it by calling that function on the published build's own barriers with that build's lift parameters.
- **Mechanism, decided here:**
  - The gate is an argument of `knw_tune_run()`, `NULL` by default, so every published path runs as it does now.
  - `in_range` and the `blocked` filter stay as they are; only the barrier drop is replaced. Whether `access > 0` can
    also replace `in_range` is left to the follow-up.
  - The scoring is a `data-raw/` script calling `knw_tune_run()`, as `data-raw/chinook_window_tune.R` does, not a new
    option of `0320`: a candidate directory could otherwise be promoted.
  - Tracked outputs go to `data/tune/access_gate/`, which `0325`, `0330` and `knw_thresholds_table()` never read (they
    list `data/tune/` at its top level).
  - The rows of `inst/method/settings.csv` (`barrier_natural`, and a leave-one-out row) move when the published method
    does, in the follow-up: `test-vignette-data.R` holds the register to the published bundle.
- **Comment on the issue of 2026-12-04 and of 2026-12-06** only report mistaken closures; neither asks for anything.
  They are the reason no commit here puts a closing word before `#131`.

## Open decisions

1. **Fish caught above a falls show that fish live up there. When we judge one site, may a site from the same survey outing be that proof?** It matters because a catch at the site itself must not be what lets the site in.
   - (a) Recommended: no, the proof must come from another survey. Neighbouring sites on one outing are close to one observation. For cutthroat, 2,978 sites count, 1,121 of them with fish.
   - (b) yes, if it was fished on another day of the same survey. For cutthroat this gives the same 2,978 sites; other species may gain a few.
   If not answered: another survey is required, as (a). Nothing published changes either way, and it can be switched later by a rerun.
2. **Measure cutthroat now on the published build, or wait for link's next province-wide builds?** Those builds have no date.
   - (a) Recommended: measure now on the published build. The before and after then differ by the population alone, and you see whether the cutthroat rule moves. No published number changes.
   - (b) wait. One set of numbers instead of two, but nothing is known about cutthroat until those builds run, and network, flows and population would all change at once.
   If not answered: the build measures now, as (a).

## Phase 1: The gate as package code, off by default

- [ ] `knw_link_lifts()` (`R/link_lifts.R`): for each visit point and species, the lifted natural barriers downstream, the
      evidence rows of each, and how many natural barriers downstream are not lifted (review 4). Reads
      `<schema>.barriers`, and `barrier_override_evidence` from a table named by an argument, so a build's own table and
      Phase 2's scratch table read alike. It joins a lift to a barrier as link's access view does, `abs(difference) < 1` m
      on one `blue_line_key`: the lift table rounds measures and `barriers` does not, and an exact join found 100 of
      5,316 cutthroat lifts. `USER_DEFINITE` barriers are never lifted.
- [ ] `knw_access_gate()` (`R/access_gate.R`), no database: one row per visit and species with `keep` and `why` (`open`,
      `lifted_independent`, `lifted_own_only`, `blocked`, `no_evidence`). A visit is kept when `access_<sp> > 0` and every
      lifted barrier downstream still meets one of its rules (`observation_threshold`, per `lift_rule`, distinct record
      keys) once the visit's own records are left out, or rests on a habitat row. `no_evidence`, not kept and counted:
      access says open, but a natural barrier downstream is unlifted or its lift has no evidence row (review 4).
- [ ] **A visit's own records are found without looking at what it caught** (review 3), so an empty visit and a catch are
      treated alike. `independent = "trip"`: every record carrying the visit's collection id. `"day"`: those of the same
      date only. Under both, also any record of the same date within 200 m on the same line, whatever its source. All
      species codes the lifts count are read. `knw_bcfishobs_match()` is not used: it pairs a record only with visits
      that caught the species.
- [ ] `knw_tune_run(gate = NULL)`, the new argument last: a table of `site_visit`, `species_code`, `keep` replaces the
      `barrier_dnstr_<sp>` drop in `.tune_population()`. A visit missing from the table is an error, not a drop.
- [ ] The score cache (review 7): the gate's id is a hash of its rows; `knw_tune_run()` writes it to `sc$spec$gate` after
      scoring, as it does `evidence`; a cache whose record lacks the field is filled in as ungated before the comparison;
      the branch that reads a cache with no record at all also requires `gate = NULL`.
- [ ] Tests on made-up tables: a lone catch above a falls is out and its empty twin is out; two surveys' catches keep each
      other and the empty visits; two catches of one survey on two days keep each other under `"day"` and not under
      `"trip"`; **flipping any one visit's catch never changes its own `keep`**; a threshold of 2 with one own record; two
      rules on one barrier where one survives; one record filed under two codes counted once; two stacked barriers with
      one lifted only by the visit; a habitat lift; an unlifted barrier and a lift with no evidence row, each
      `no_evidence`; `gate = NULL` gives the same population as before; a gated cache is not read back ungated, nor the
      reverse. Restore each defect once and watch its test fail.
- [ ] `_pkgdown.yml`, `man/`, `NAMESPACE`; `research/bayesian_alignment.md`'s three `R/tune_run.R` line numbers (`:294`,
      `:320`, `:323`; review 8), then `Rscript data-raw/bayesian_alignment_check.R` (needs `pdftotext` and the two books'
      PDFs in Zotero).

## Phase 2: The lifts on the published build, and every species' population

- [ ] First, before any table (review 13): commit `research/access_gate.md` with how the readings will be read, saying
      that the planning probe had already shown the cutthroat counts and slope rates. The gate is judged on its reasoning
      (decision 1, and link applying the rule there), never on which rule it picks. The two populations' deviances are
      not comparable, so each rule is read within its own population. A slope limit that moves only because of
      above-barrier visits steeper than 20 % is reported as unsupported.
- [ ] `data-raw/access_gate_build.R`: refuses any evidence but the published one (the md5s in `WCT_rear_summary.csv`) and
      any schema but its run (`knw_build_record()`). `EVIDENCE_DIR` and `BUILD_DIR` name them; the log writes no home path.
- [ ] The lift evidence, made by link's own function: one named link tag, 0.93.0 or later (`lift_rule` starts there;
      review 2), with the fresh it needs, both in a scratch library, never the shared one; the run record names both.
      Everything it writes goes to a scratch schema this script creates and drops; the published schema is only read.
      Its inputs are the build's (reviews 1 and 14), from link at 193cb8aa:
      - `barriers`: a scratch copy of the published natural barriers below any visit, measures rounded to the metre,
        distinct, no `USER_DEFINITE`.
      - `observations`: a scratch table made as `.lnk_pipeline_prep_obs_province()` made it, not
        `bcfishobs.observations`: only records whose group's presence row admits the species, less the exclusions (226
        of 6,777 cutthroat records are not admitted).
      - `params`, `control` and `habitat`: that commit's `parameters_fresh.csv` and override tables. The build held the
        control table one group at a time, which can differ for the species it applies to (not cutthroat or bull trout).
- [ ] Hold the database's bcfishobs to the build's: compare it with the evidence's `bcfishobs_fdis_match.csv` by key, line
      and measure, use only the records both hold, and report the rest. 14 of the 3,329 cutthroat records above lifted
      barriers are already newer than the evidence. That file has no Dolly Varden, so say what bull trout rests on.
- [ ] Check the lifts against the build, both ways, per species: every barrier lifted is in the published
      `barrier_overrides`, and every published lift among the barriers tested is lifted. This sees only a record that
      flips a lift, which is why the two boxes above are held on their own. Then, per species, the share of placed visits
      where `access_<sp> > 0` disagrees with "no unlifted natural barrier downstream"; the visits with no barrier downstream
      but no access are a named class (11 for cutthroat, one with a catch). Stop above 1 % outside that class.
- [ ] `data/tune/access_gate/population.csv`: per species, stage, group and gate (today's drop, access alone, another day,
      another survey): visits, catches, groups with both outcomes, and visits let in and left out against today. Today's
      drop must equal the published summary for the seven fitted keys (BT, CH, CO, GR, ST and WCT rearing, BT spawning;
      review 10); the other keys have no published count, and KO and RB are not modelled on this build.
- [ ] `data/tune/access_gate/slope.csv`: catch by slope class, above and below a barrier apart, per species **and group**,
      with the number of distinct streams (review 6). A steep visit is let in mostly where fish are known above it, while
      a gentle visit below every barrier is always in, so steep ground could read high for that reason alone.
- [ ] Count what the lifts rest on for the visits let in: a single record, stocked fish only (bcfishobs `source` starting
      "Releases"), a habitat row alone (some come from field reviews; review 15). In the planning probe 367 of 3,054 cutthroat lifts rest on stocked fish alone, and 14
      visits, all empty, sit above one.

## Phase 3: Westslope cutthroat rearing, tuned both ways

- [ ] `data-raw/access_gate_tune.R`: four readings with `knw_tune_run()`'s published settings and the published ledger's
      link thresholds. Smoke gates for all four first, then the scores (cutthroat's grid took 2.4 minutes on 12 workers).
      1. `drop`: today's population. It must give back `data/tune/WCT_rear_tune.csv` rule by rule, and the nested check
         as rescored after its method changed (1419.30, 1428.76 and 1431.25 in
         `scripts/logs/habitat/20261220_tune_score_nested_check-after.txt`; review 11).
      2. `gate`: the access gate with decision 1's rule.
      3. `gate_same_groups`: the gate in the 6 groups scored today, which separates more visits from more groups.
      4. `gate_not_steepest`: the gate without above-barrier visits steeper than 20 % (review 6). In the probe those are
         16 visits, 13 with fish, 10 of them in KOTL, against 2 below barriers, and today's pick already sits at 25 %.
- [ ] Tables under `data/tune/access_gate/`: one row per reading (visits, catches, groups, pick, region size, where
      `default` and the published pick sit, every stability check with its direction, whether the curve beats no rule),
      each reading's region, seeds, nested folds and groups, and the run record. Score caches stay ignored.
- [ ] If the pick's slope limit moves, say what it rests on, from `slope.csv` and reading 4: visits below barriers, above them, or both,
      and in how many groups.

## Phase 4: Write it up and file the rest

- [ ] `research/access_gate.md`: a plain-language walk first (what the tuning leaves out today, what the gate lets in, what
      it does to cutthroat), the before and after table, every check with its direction, then the specification and
      limits. It opens with what the literature rows expect of the species. Row in `research/README.md`.
- [ ] A dated pointer at the top of `research/westslope_cutthroat_rearing_tuned.md`; its published numbers stay.
- [ ] `CLAUDE.md`: `data/tune/access_gate/`, the two functions, and the rounded-measure join. The `access_bt = 2` note
      gains one line naming the gate and stays otherwise as it is until the published method changes.
- [ ] File the second piece as its own issue and attach it to the access track's umbrella (#132): the gate as the
      default for every species, `0310` writing it from the build's own lift table, `settings.csv`, the methodology
      article's population section and the `access_bt = 2` note, then the retune. It asks the owner whether it rides
      the waiting retune (#491) or follows it, with this piece's numbers.
- [ ] Edit #131's title and body to this piece, with what moved to the new issue, and its row in #132's table. #131 closes
      with this pull request once the new issue exists (review 16); the PR body says so, no commit does.
- [ ] `NEWS.md` bullet under the development heading; `Bump: minor` in the PR body.

## Validation

- [ ] The whole test suite and `lintr` on the changed files; `pkgdown::check_pkgdown()`
- [ ] No tracked file under `data/tune/` outside `access_gate/`, nor `data/thresholds.csv`, `data/compare/`,
      `inst/vignette-data/` or `inst/method/`, differs from `origin/main` (`git diff --stat`)
- [ ] The scratch schema is gone from the database, and the published schema's indexes and tables are as they were
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] The public sweep's `tree` and `commits` modes are clean
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion, with a `## Measurement` section

How each change is proved: the gate by its made-up cases, each seen to fail once; the lifts by reproducing the published
build's own lift table and access codes; the control reading by giving back the published cutthroat table and nested check; and nothing
published by the diff above.
