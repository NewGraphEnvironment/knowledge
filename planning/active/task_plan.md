# Task: Backlog move 13: One research page per key, chinook rearing first (#232)

**If we do it:** chinook rearing has one research page generated from the tracked tables, in the template every key
will share, with a register of the stability checks and the direction each points. **If we never do:** the tuning
write-ups stay eight hand-written shapes whose numbers drift from the tables.

Batch 20 of `planning/backlog.md`: #211, carrying #90 and #64. Every phase below belongs to batch 20.

## Decided at the gate

Carried in from the issues (Al, 2026-11-12, at #173's gate; #211's body):

- One template. #64's order supplies the sections, with a plain-language walk first; #90's fixed fields go beneath as
  the specification. Every number comes from the tables.
- The generator writes any key and runs here for chinook rearing. The 15 unfitted keys get one row each in
  `research/tuning/README.md`'s table across keys, and no page.
- `research/chinook_rearing_tuned.md` gets #90's move: #54's record and its four embedded figures go to
  `planning/archive/`, a one-line pointer stays at the old path, and every reference is updated in one pass.
- Floodplain hectares are withheld until a promotion writes rows that name their run, and the page says why.

Decided by this plan (mechanism; drafted 2026-12-07 with no plan gate in this pane, and read against the Plan review
of the same day, `review-plan.md`; each stands unless the owner says otherwise at the plan gate):

- **The figures are their own issue.** This issue's body says a batch that is more than one PR's work carries the
  first piece and files the rest as its own issue naming move 13. The page's text, tables, register, assertions and
  the move of the old file are one PR. The figures (`research/tuning/fig/` drawn by the generator: detection curves,
  the profile figure extracted from the chinook article with a render before and after, one map panel, a test that a
  figure is not older than its tables) touch `vignettes/` and `R/`, need network tiles and a visual review, and are
  the second. Until they land, the chinook page links the chinook article's figures, which
  `tests/testthat/test-vignette-data.R` already holds to the same tables. The review found no remaining phase that
  reads a figure. The draft of the split issue is in `findings.md`; it stays out of `planning/backlog.md`. If the PR
  needs a further cut, Phase 1 (the register and its test) stands alone.
- **No new threshold.** Each check's direction in the register is one the code or the chinook article already draws,
  written as a comparison of tracked values with each other or with a key `inst/method/settings.csv` already holds
  (`se_region`, `se_strict`, `d_floor`, `min_wsg`, `power_wsg`, `seeds_more`, `n_boot`, `cmp_n_boot`, `tuned_as`).
  Anything else has direction `reported`: the page prints its value and draws no direction. So `settings.csv` gains
  no row, `inst/vignette-data/method.rds` is not staled, and `research/bayesian_alignment.md`'s settings table is not
  touched. `R/tune_run.R`, `R/tune_score.R` and `R/grade.R` are not edited: `data-raw/bayesian_alignment_check.R`
  anchors on their lines. If the build finds a direction that needs a new number, the number is the owner's: it goes
  under `## Open decisions` and the build carries on with `reported`.
- **The generator's logic is package-internal code, its driver a `data-raw/` script**, as the baselines register is
  (`R/baselines_register.R`, `.knw_baselines_check()` returning its problems as strings), so a test and a
  restore-the-bug run read the same verdict. Its logic is tested on fixtures in a temporary root, so it runs on CI,
  where `data/`, `research/` and `scripts/` are absent; only the tests of the real tables and pages skip there.
- **The template prints tracked tables; a block may declare more.** A block lists any further source it quotes (a
  tracked csv, with the rows it reads, or a named element of a tracked bundle such as
  `inst/vignette-data/chinook_rearing.rds`): each declared source joins the facts and the page's pins, so a sentence
  about it can carry an expectation. This is how a count only the chinook bundle holds is named (#211), how the
  window-flow result is quoted, and how a claim kept from the old file gets a table.
- **The season of flow.** `data/life_history_timing.csv` has no rearing row for any species (chinook: 14 rows in
  BULK, MORR, UFRA and COTR, for migration, spawning, incubation, emergence, fry migration and outmigration; none for
  GR or WCT). So "left open" prints from the timing table what it holds for the species, by group and stage with its
  source, or "no timing row", and the chinook block states the window-flow result over
  `data/tune/flow_window/ch_rear_verdict.csv`, a declared source, with the expectation that no reading beats MAD.
- **The whole old file moves, verbatim**, to `planning/archive/2026-10-issue-54-chinook-rearing-tuned/` with its four
  figures in `fig/` beside it (its image links keep resolving). Al's decision names the record from line 232 on;
  lines 1 to 231 describe #73's run (a 13 % pick), which the published tables replaced on 2026-11-13 (9 %), so they
  are history too. The move is its own commit and the pointer the next, so `git log --follow` keeps the file's
  history.
- **A page is held to a fresh regeneration**, not only to its pins: a test regenerates every page and the README
  into a temporary directory and compares them byte for byte with the committed files. A page carries its run and
  its sources' md5s, and no wall-clock date.
- **Research pages keep the tables' word, "rule"**; "fish habitat definition" is the articles' vocabulary (#156).
- The hand-written block per key is `research/tuning/blocks/<page>.yml` (`yaml` is in `Suggests`); the README's
  hand-written opening is `research/tuning/blocks/_opening.md`.
- The seven page stems, from the existing `_tuned.md` names: `BT_rear` `bull_trout_rearing`, `BT_spawn`
  `bull_trout_spawning`, `CH_rear` `chinook_rearing`, `CO_rear` `coho_rearing`, `GR_rear` `grayling_rearing`,
  `ST_rear` `steelhead_rearing`, `WCT_rear` `westslope_cutthroat_rearing`: one lookup in `R/tuning_report.R`
  (`knw_species()` returns codes only).

## Open decisions

The first two were left for the gate by the issue ("Decide at the gate"), and earlier records already lean one way,
so each is a confirmation. The third came from the Plan review. The phases below are written on the recommended
answers; the build replaces a name or a direction wherever the owner's answer differs.

1. **Page names.** (a) `research/tuning/<species>_<stage>.md`, so `chinook_rearing.md` (recommended: it is the layout
   #90 records as decided by Al on 2026-10-26; lower case like every `research/` file, findable by the species'
   name, the same stem as the article `tuning-chinook-rearing` and the bundle `chinook_rearing.rds`; the table in
   `research/tuning/README.md` gives each page's key beside its link). (b) `research/tuning/<key>.md`, so
   `CH_rear.md` (the tables' own name and `KEYS=`'s, no lookup; mixed case, and the reader must know the species
   code). (c) the key in lower case, `ch_rear.md`. The block and, later, the figures take the page's stem.
2. **Where the check register lives.** (a) `inst/method/checks.csv`, beside `settings.csv`, `pipeline.csv` and
   `baselines.csv` (recommended: #211's own finding says "under `inst/method/`"; it ships with the package, so its
   structure test runs on CI and #90's readiness test can read it from an installed package; `.gitattributes` already
   covers `inst/method/*.csv`, and nothing pins the directory's file list). (b) a tracked table at the top of
   `data/`, which does not ship.
3. **The direction each check points.** Which way a check points is a verdict the register will hold for every key
   and #90's readiness test will read. Recommended: the eleven rows as listed in Phase 1, where every direction is
   one the code's own gates or the chinook article's "Points to" column already draw, the exact-rule seed count and
   the bootstrap share are `reported` (no comparator exists in the tables: `seeds_same_rec` runs 2, 0, 4, 3, 0, 3, 4
   and `boot_rec_share` 0.045 to 0.36 across the seven keys), and "how firm" in the table across keys lists the
   checks that point away or were not run, with no score. A `reported` row leaves the readiness test nothing to
   read, so that test, when its issue is filed, sets its own bar.

## Phase 1: The split, and the check register

Changed by the review: the register's `table` became `tables`; a check a stage does not run evaluates to `NA`; the
structure comes from `tuned_structure`; the logic tests run on fixtures; the directions are listed for the gate.

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 232 232-backlog-move-13-one-research-page-per-ke --batch 20`
      On a non-zero exit or any line but `FREE`, build nothing: write the line under `## Open decisions` and stop.
- [ ] Record the owner's answers to the open decisions under "Decided at the gate" and take them out of
      `## Open decisions`; where an answer differs from the recommended one, change it in every phase below.
- [ ] File the split issue from the draft in `findings.md` ("The split issue"), naming move 13, #211, #90 item 5 and
      #64's "one map"; edit #211's body: its second task no longer lists `research/tuning/fig/`, its "Figures"
      finding points to the new issue, and its "Decided" line that says "fixed fields and figures" gets a dated note
      that the figures follow in that issue. Leave `planning/backlog.md` alone.
- [ ] Test first: `tests/testthat/test-checks-register.R`, failing. On the shipped register alone (runs on CI): its
      columns and order; no duplicate `check`; every key in `settings` is a key of `settings.csv`; every `value`,
      `limit` and `direction` parses, and `direction` is `reported` or an expression. On a fixture root made in the
      test (small hand-made tables for one rearing key and one spawning key): each direction evaluates to one `TRUE`,
      `FALSE` or `NA`; a name the tables lack is an error, never `NA`; one changed cell flips the direction that
      reads it (the restore-the-bug case, through the same function); the spawning key's catch-rate check is `NA`.
      On the real tables (skipped where the source tree's `data/` is absent): every file in `tables` exists for each
      of the seven keys that have tune tables, bar a check its stage does not run; every name in `columns` is a
      column there.
- [ ] `inst/method/checks.csv`: one row per check, in the order every page prints them. Columns: `check`, `order`,
      `tables` (tracked file patterns with `<key>`, `;`-separated), `columns`, `counts` (what the check counts: the
      exact rule, the choosing, link's `default`, the curve, the rule on link's segments), `question` (in plain
      words), `value`, `limit` and `direction` (R expressions over the tables' columns and the settings keys; once
      evaluated, the `<key>_smoke.csv` shape: check, value, limit, direction), `points` (what a true direction is
      for, in words), `settings`, `issue`, `note`. Each row is read against the code that writes its columns
      (`scripts/0320-tune-run.R` lines 500 to 575, `R/tune_score.R`, `R/compare_rules.R`) and against `CLAUDE.md`'s
      "Reading the tuning's stability checks" before its `counts` and `points` are written. The rows proposed:
      1. `default_region`: link's `default` against the one-SE region. Value `default_ddev / default_se`, limit
         `se_region`; direction `!default_in_region`; points to changing `default`. Counts link's `default` rule.
      2. `link_tuned_region`: the same for link's flow version (`link_tuned_*`).
      3. `nested`: `honest_dev_rec` against `honest_dev_default` (and `honest_dev_null`), with the folds won and the
         fold picks of `<key>_honest.csv`; direction `honest_dev_rec < honest_dev_default`; points to choosing from
         the records (the article's reading). Counts the choosing, not the rule.
      4. `seeds_region`: `seeds_rec_in_region` against `seeds_default_in_region` of `seeds_n`; direction the first
         above the second; points to the recommended rule (the article's reading).
      5. `seeds_exact`: `seeds_same_rec` of `seeds_n`. `reported`. Counts the exact rule.
      6. `boot_exact`: the pick's `boot_rec_share`, of `n_boot` resamples. `reported`. Counts the exact rule.
      7. `curve_gate`: `dev_curve` against `null_heldout_curve`; direction `!grade_withheld`; points to publishing
         the grade. The two deviances are over the same rows (the curve's own visits).
      8. `power`: `groups_both` against `power_wsg` (and `min_wsg`); direction `groups_both >= power_wsg`.
      9. `smoke`: the gates of `<key>_smoke.csv` passed, of those run (its rule rows have a blank `pass`).
      10. `fdis_inside`: the catch rate on the tuned rule's segments above `default`'s, and outside it below
          `default`'s (`data/compare/<key>_checks.csv`, `fdis_visits`); the article's reading. `NA`, printed "not
          run for this stage", where the table has no such rows (`R/compare_rules.R` writes them for rearing only).
      11. `bcfishobs_lift`: the `<tuned_structure>_minus_default` row's `lift_lo` above 0.
- [ ] `R/checks_register.R`: `.knw_checks_read()`, `.knw_checks_check()` (the problems as strings) and
      `.knw_checks_eval(key, root)`, one row per check for a key (check, value, limit, direction, points). Tables are
      read as character and the named columns converted (`read.csv` reads a sha such as `123e45` as a number); the
      summary is rounded to 4 decimals and the fold tables to 6, so a summary value is held to its components at a
      tolerance, never to equality. Make the test pass.
- [ ] `/code-check` on the phase, commit with these boxes ticked.

## Phase 2: The claim walk, the template and the generator

Changed by the review: the claim walk moved here, ahead of the template; the README's table, the pins and the
regenerate-and-compare test moved here from Phases 4 and 5; a fixture block lets the tests run before chinook's
block exists; `data/thresholds.csv` became a source; a second row-hashing function replaces the misuse of
`.knw_rows_md5()`; what a run mismatch can compare is stated; the predicates are strict.

- [ ] Walk lines 1 to 231 of `research/chinook_rearing_tuned.md` claim by claim into a table in `findings.md`: each
      claim is regenerated from the published tables, kept in chinook's block with an expectation (and a declared
      source where the facts hold no table for it), or history that stays in the archived copy. The sections with no
      template home are the #67 gradient ladder (lines 117 to 146, `data/tune/grad_ext/`), the intercept fit, the
      structure decision (211 to 221) and through-wetland lines (222 to 231): say of each which it is. The walk
      covers number words too ("three parts", "twice"), which the digit rule below cannot see. The template is fixed
      only after the walk.
- [ ] Test first: `tests/testthat/test-tuning-report.R`, failing. On a fixture root (the Phase 1 fixture tables, an
      inline block, a three-row literature table holding a pair of twin rows): a false expectation stops the
      generator and names it; an expectation that names a fact the facts lack is an error (`all(x$sumary$a == 2)` is
      `TRUE` in base R: the facts are an environment or a checked accessor where an unknown name stops); an
      expectation that returns anything but one `TRUE` stops it; block prose with a digit outside a placeholder stops
      it, bar an issue reference (`#211`) and a literal the block lists under `allow` with its reason; a cited
      literature row swapped for its twin stops it; a comparison table whose `tuned_rule` is not the summary's pick
      stops it. On the real tree (skipped where `research/` or `data/` is absent): every committed page and
      `research/tuning/README.md` equal a fresh regeneration into a temporary directory, byte for byte; every page's
      pins equal the tracked sources'; the README's table has one row per `data/tune/*_summary.csv` (a non-recursive
      listing) and its status counts are the summaries', read in the test, not typed.
- [ ] `R/tuning_report.R`, internal:
      - `.knw_report_facts(key, root)`: the summary row; the pick's, `default`'s and the best rule's rows of
        `<key>_tune.csv`; the best rule without each part, defined as the best rule with no near-a-river allowance
        (`exc_q` blank), the best on the other size variable, and the best at `default`'s gradient, each with its
        distance behind the best, its SE and whether it is in the region; the key's rows of `data/thresholds.csv`
        (the published region by component, `rule_196`, `rule_flow`, `readings_in`), refused when its `rule` is not
        the summary's pick, and printed as published, never re-derived (`R/thresholds_table.R` ranges the size over
        region rules of the pick's size variable only); the evaluated checks; the grade record; the comparison's
        totals, change by reason and range across groups; the key's rows of `inst/method/baselines.csv`; the
        species' rows of `data/life_history_timing.csv`; the block's cited literature and registry rows; the block's
        declared sources.
      - What it refuses, and what it cannot see: the summary against the grade record on `tune_run`, `run_uid`,
        `evidence_md5` and the rule; `<key>_compare.csv` and `<key>_change.csv` against the summary on `tuned_rule`;
        the comparison's `config_sha` against the record's `link_sha`. The comparison tables carry no `tune_run`, so
        a comparison of the same rule on the same link commit from another tuning run cannot be told apart: the page
        says so in its provenance.
      - `.knw_report_block(path, facts)`: reads a block with every prose field and predicate a YAML block scalar
        (`|`), and refuses one that is not a string: bare `n`, `no`, `y`, `on` read as logicals, `39` as an integer,
        `~` as `NULL`, `!facts$x` as an empty string, an unquoted `#211` starts a comment and truncates the line,
        and prose starting with `{` is a parser error. A cited literature row is given by data row with its expected
        `citation_key`, `page`, `variable`, `parameter`, `bound`, `value_min`, `value_max` and `unit`, compared as
        strings, and the md5 of its line: 25 of chinook rearing's 116 rows share the first five, and 4 still share
        all eight.
      - `.knw_lines_md5(path, rows)`: the md5 of a csv's header and the given data rows, with `.knw_rows_md5()`'s
        guard that each row sits on one line. `.knw_rows_md5()` is not edited (the chinook bundle pins its output):
        it hashes a species and stage's rows of a table with `species_code` and `stage` columns
        (`inst/method/baselines.csv`, `data/thresholds.csv`); the new function pins cited rows of
        `data/literature_evidence.csv`, `data/ip_model_registry.csv` and `data/life_history_timing.csv`, which carry
        `life_stage`.
      - `.knw_report_pins(facts)`: `tune_run`, the comparison's `config_sha`, each source's md5 (whole file, or its
        rows'), and the md5 of the block and of `inst/method/checks.csv`.
      - `.knw_report_render(facts, block)`: the page's lines. Deterministic: sort with `method = "radix"`, list
        files non-recursively and sorted, format every number through one function, write UTF-8 with `\n`.
      - `.knw_report_readme(root)`: the table across keys. Each summary is read on its own (the four `KO` and `RB`
        files carry 21 more columns than the other 18; the 15 unfitted keys have a blank `tune_run`), never by a
        strict row bind: key, status, the rule, kilometres changed (from `data/compare/compare.csv`), grade published
        or withheld, how firm (the checks that point away or were not run, by name; no score), and the page where
        there is one.
- [ ] The template, fixed in `.knw_report_render()`, the same headings in the same order for every key:
      1. the header line (`**Verified:**` naming the tuning run, `**Issues:**`, `**Produced by:**`) and a line saying
         the page is generated and the block is what to edit;
      2. the plain-language walk: what link does now, what was asked, how it was judged, what was chosen and why
         (the block's prose), and a before/after table (generated);
      3. #64's sections: life history and prior (the block's sentences citing literature rows by data row, then the
         baselines register's rows for the key: value, the link version that holds it or `proposed`, purpose,
         standing, sources; and one generated line saying which link version each of link's values on the page comes
         from, since chinook's baseline flow floor is 0.5 `proposed` while the run's `rule_link_tuned` is link
         0.78.1's 0.28); evidence (visits, detections, groups, groups with both outcomes, and what the pick and
         `default` admit, from the summary and tune table); what the data supports (the published region by part,
         the best rule, the best rule without each part); recommended, and why (the pick, the tie-break, the pick at
         `se_strict`); what it draws (kilometres under `default` and the tuned rule, the change by reason, the range
         across groups, graded kilometres; floodplain hectares withheld, with the reason; where the figures are);
         left open (power, the timing table's rows for the species or "no timing row", the next test: the block);
      4. the specification, #90's fixed fields: the checks in the register's order, each with what it counts, its
         value, its limit and the direction it points; the grade, or why there is none (the gate's two numbers); the
         comparison's checks; what it is not (the block); provenance (the pins, the evidence ledger, link's build
         tokens and the flow load from the grade record, and what the run check cannot see).
- [ ] `data-raw/tuning_reports.R`: `KEYS=` (default: every key with a block), writing
      `research/tuning/<page>.md` per key and `research/tuning/README.md` always (from
      `research/tuning/blocks/_opening.md`, which links the methodology article for the method and states the
      template and its order); it writes to a temporary file and moves it into place only when every expectation
      held, and names the failed expectation when one did not. Header in the house form (WHY, INPUT, OUTPUT, RUN).
      No database, no ignored file.
- [ ] `/code-check` on the phase, commit with these boxes ticked.

## Phase 3: Chinook rearing's block and page

Changed by the review: the mutations are named; the window-flow sentence has a declared source.

- [ ] `research/tuning/blocks/chinook_rearing.yml`, from the claim walk: the walk, the prior's sentences, "left open"
      and "what it is not", with placeholders for every number, and its expectations as predicates over the facts
      (link's `default` outside the region; every region rule a flow rule with the near-a-river allowance; the pick's
      three parts; which checks point which way; the grade published; no window reading beats MAD, over the declared
      `data/tune/flow_window/ch_rear_verdict.csv`). Each literature row it cites or names is read against its PDF's
      text first (the rows chinook's baselines cite were read for #331; any other row is read here).
- [ ] Run `KEYS=CH_rear Rscript data-raw/tuning_reports.R`; read the page top to bottom against the tables, number
      words included; run the research-file check on it and keep it inside its limits (about 150 lines was #90's
      target).
- [ ] Restore the bug, on copied tables, and record each run in `findings.md`: `default_in_region` `FALSE` to `TRUE`
      in the summary must trip the block's expectation that `default` is outside the region; one row's `tuned_rule`
      in `CH_rear_compare.csv` must trip the run-consistency refusal; a cited literature row's `page` must trip the
      row check. A changed `accessible_km` trips nothing in the generator by design: the regenerate-and-compare test
      is what catches it, so show that test failing on it.
- [ ] `/code-check` on the phase, commit with these boxes ticked.

## Phase 4: The move and the references

Changed by the review: the move and the pointer are two commits; `inst/NOTICE.md` and the thresholds file's own
cross-species table joined the list; the closing grep's expected hits are listed file by file.

- [ ] Commit 1, alone: `git mv research/chinook_rearing_tuned.md planning/archive/2026-10-issue-54-chinook-rearing-tuned/chinook_rearing_tuned.md`
      and its four figures (`research/fig/chinook_rearing_tuned_{curves,salr,twac,lfra}.png`) into that directory's
      `fig/`. `research/fig/setups_ch_rear_mork.png` stays. Commit 2 onward: the one-line pointer at
      `research/chinook_rearing_tuned.md` naming the new page and the archived record, and the references.
- [ ] Every reference, each re-read in its sentence and not only replaced: `research/README.md` (the file's row
      becomes the pointer's; a row for `tuning/README.md`; the template and the order the files are read in, #64's
      last task), `research/habitat_thresholds_tuned.md` (lines 6 and 19, and one sentence at its cross-species
      table, line 36, naming `research/tuning/README.md` as the table held to the tracked tables),
      `research/ip_models.md` (line 92), `research/chinook_stream_size.md` (line 159, which quotes a 7 % pick the
      published run does not make: point it at the page and drop the stale figure), `inst/NOTICE.md` (lines 14 and
      15 attribute the Freshwater Atlas in "the maps in `research/fig/`": three of them move, so name both places),
      `CLAUDE.md` (the `ch_rule_*.csv` entry names the archived record), the headers of the frozen
      `scripts/0297-ch-rule-tune.R` and `scripts/0298-ch-rule-compare.R` (a note that their figure paths are where
      the files were first written; the code is frozen and unchanged), and the open issue bodies that hold the old
      path (#211 and #90 today; list them again with `gh issue list --state open --json number,body`). `planning/`
      keeps its paths: it is a record.
- [ ] Enumerate: `grep -rn "chinook_rearing_tuned" .` outside `planning/archive/`, `planning/active/`,
      `planning/backlog.md` and `scripts/logs/`. Expected, file by file: the pointer file; `research/README.md`
      (the pointer's row); the generated page and `research/tuning/README.md` where they name the archived record;
      `CLAUDE.md` and `inst/NOTICE.md` (the archived path only); `NEWS.md`; the two frozen scripts. Every hit is the
      pointer or the archived path; any other is a miss.
- [ ] `/code-check` on the phase, commit with these boxes ticked.

## Phase 5: The promotion's notes, and the record

- [ ] `scripts/0335-promote.R`: "regenerate `research/tuning/`" joins the NOT DONE HERE list, with the command.
- [ ] `CLAUDE.md`: the promotion paragraph names the pages among what a promotion stales; a Layout entry for
      `research/tuning/` (the generator, the blocks, the template, what stops it, the regenerate-and-compare test,
      floodplain hectares withheld) and for `inst/method/checks.csv` beside the baselines register; the working note
      on reading the stability checks points to the register.
- [ ] `data-raw/README.md` gains the generator; `NEWS.md` a bullet under the development heading; `Bump: minor` in
      the PR body.
- [ ] Edit #90's and #64's bodies: what landed here, and their next step. The PR body carries `Closes #232` and
      `Closes #211` (its body edited in Phase 1, so every task left in it has landed); #90 and #64 stay open for the
      other keys.
- [ ] `/code-check branch`, then `/planning-archive`, then `/gh-pr-push`.

## Owed at the end (reported, done after merge)

- [ ] File the issue for the other six keys' pages (BT rearing and spawning, CO, GR, ST and WCT rearing), with
      pointer files at their old `_tuned.md` paths, once this PR has merged (#211's "Next").
- [ ] File the issue for #90 item 7 (one data bundle per key, the readiness test read from the check register, and
      example watershed groups ranked from the data) once this PR has merged.

## Validation

- [ ] Tests pass (`devtools::test()`, and the two new files alone with `NOT_CRAN=true`)
- [ ] `lintr::lint_package()` adds no lint on the branch's files; `devtools::document()` writes nothing unexpected
- [ ] `/code-check` clean (each phase, then once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved:

- **The register:** `test-checks-register.R`: structure on the shipped file, evaluation and the flipped direction on
  fixtures (both on CI), the columns on the real tables.
- **The generator refuses:** the fixture cases (a false expectation, a misspelt fact, a non-`TRUE` result, a typed
  digit, a twin literature row, a mismatched `tuned_rule`), and Phase 3's named mutations on the real tables.
- **No number typed by hand:** the digit rule, tested. Its limit is number words, which the claim walk and the
  Phase 3 read cover by eye.
- **The page is current, and nobody edited it:** every committed page and the README equal a fresh regeneration,
  byte for byte, shown to fail on a changed table cell, a changed block and a digit edited in the page.
- **Byte-stable:** the same test, on any machine with the source tree (it skips on CI, which has no `research/`);
  the determinism rules in `.knw_report_render()` are what make it hold across machines.
- **The move:** the Phase 4 grep's hits, each the pointer or the archived path; the archived file's four image links
  resolve; `git log --follow` on the archived file reaches #54's commits.
- **Nothing published moved:** `git diff origin/main...HEAD --stat` (three dots) shows no change under `data/`,
  `inst/vignette-data/`, `inst/method/settings.csv` or `vignettes/`; `test-vignette-data.R` and
  `test-settings-register.R` pass untouched.
- **Public text:** the #56 archive's `public_sweep.py` over the branch before the PR.
