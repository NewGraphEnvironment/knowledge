# Code-check round 3 (#312)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows and evidence blocks skipped); no heading
  under "Rules that stand alone" read in full (their index lines rule them out for this diff).
- code-check-r.md, by heading, 5 read: "`kable()` with no `format` writes a pipe table, and `kable_styling()` rebuilds
  it without `table.attr`"; "knitr and pandoc rewrite a caption: `fig.cap` is evaluated late, and `alt` copies it";
  "A duplicate knitr chunk label fails the build, and reading the diff will not find it"; "Moving prose into a code
  chunk hides it from tools that scan the document"; "`$` on a list partial-matches, so a longer sibling key answers
  for a missing one". The other headings not read (no tool, shape or pattern of theirs in this diff).
- code-check-shell.md: 0 headings read (no shell in the diff).
- code-check-spatial.md: 0 headings read (no spatial code in the diff).

Probes, read-only or in the scratch directory: `.tune_base()` and `.tune_population()` run under `load_all()` on the
worktree's `data/fdis/derived/` tables with `data/fdis/build/fish.rds` and `data/fdis_species_codes.csv`;
`knw_fdis_species()`, `knw_spawner_evidence()`, `knw_link_flow()`'s parent SQL, `knw_link_regulated()`, `0230`'s
sentinel and 1:50k-code lines read; `link` v0.78.1's `vocabulary.csv`, `parameters_fresh.csv` and
`lnk_barrier_overrides()` read; `fresh` 0.57.1's `frs_cluster()` help read; the cited `literature_evidence.csv` rows
read; the bayesian-practice article's answer and #se section read; the bcfishpass chinook SQL at the pinned commit read.
Chunk labels unique in every article (the convention's grep, empty).

## Mechanism

Confirmed, with one sharpening. Every finding so far, and every one below, is a sentence that restates a rule from a
**summary of it** (a function's one-line description, a vocabulary token's gloss, the spoke's answer paragraph, a
column's name) rather than from the predicate itself, so it keeps the rule's headline and drops a condition the
predicate carries: an `!present` on the blocking test, an edge-type half, a threshold and pooled species on an
observation lift, a single book where the hub says two. The second strand is "A guard's scope, escape hatches, and
remedies"' compression rule: R2's stream-line fix repaired the full definition in Terms and patched the two short
restatements with a phrase, not with the condition, so the short forms still name a set the code does not score. None
of these sentences has a guard that reads the predicate; the guards beside them read the bundle's outputs, which agree
with the prose by construction.

## Findings

- **[severity: bug]** vignettes/tuning-method.Rmd:462–463, vignettes/tuning-chinook-rearing.Rmd:427 (Records row) and
  :434 (Left out row) — "with no fish recorded under a broader code that could include it (such as salmon in general)"
  and, in the Left out row, sites "with fish recorded under a broader code that could include chinook" are left out.
  The code drops only an **absence** a broader code could hide: `knw_fdis_species()` sets
  `blocked[k] <- !present[k] && any(...)`, and `.tune_population()` drops `status == "blocked"`, so a visit that caught
  the species keeps its place whatever else it caught. Measured on the worktree's evidence (lower bound: only fish
  with a length in `fish.rds` are visible): 3 visits in chinook rearing's scored population caught chinook beside an
  `SA` (salmon, general) or `SP` (unidentified) fish, all 3 in groups with both outcomes; likewise 6 for coho, 4 for
  bull trout, 3 for grayling, 1 for westslope cutthroat. So the sentences describe a population the tuning does not
  use, and the Left out row names sites as left out that were scored. The old wording ("no code that could hide it")
  was nearer; the rewrite dropped the condition. No guard reads `status`.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** vignettes/tuning-method.Rmd:460 (#lost: "on a stream line (a single-line stream or canal not
  in a river polygon, a wetland of 1 ha or more or a lake of 100 ha or more)"), vignettes/tuning-chinook-rearing.Rmd:56
  (`line_words`, printed in the Records row at :427), and inst/method/settings.csv:18–19 (`wetland_ha_min`,
  `lake_ha_min`: "Wetland size at which a line through it is a wetland line, not a stream line") — R2's finding,
  fixed in Terms (:183, which lists `edge_stream`) but not in these short forms. `.tune_base()` keeps only
  `edge_stream` (1000, 1100, 2000, 2300); the article's own Terms call 1050 "a single-line stream, main flow through a
  wetland" and 1150 its secondary-flow twin, so by the short forms a 1050 line through a wetland under 1 ha is a
  stream line, and by the settings labels a line through a wetland under 1 ha is a stream line, but the code never
  scores it. Measured: 114 visits with an area in range on 1050 lines in no river polygon, wetland of 1 ha or more or
  lake of 100 ha or more; 40 of them are in chinook's range, unblocked and with no barrier downstream, so the Records
  row's population description includes 40 sites its count (`summ$visits_in`) excludes. The 1050/1150 exclusion is
  the half the short forms still drop.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness" ; code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** vignettes/tuning-stream-splits.Rmd:416–417 — "where a species has been recorded above a
  gradient barrier, `link` lifts that barrier for the species". In `link` v0.78.1 (the minimal build compared),
  `lnk_barrier_overrides()` lifts a barrier only when the count of upstream observations reaches the species'
  `observation_threshold`, counting the species listed in `observation_species`, on or after `observation_date_min`,
  and (where `observation_control_apply` is TRUE) not for a barrier the control table holds. For chinook, this
  article's subject, `parameters_fresh.csv` sets 5 observations of any of CH, CM, CO, PK and SK since 1990-01-01, with
  the control table applied: one chinook record above a barrier lifts nothing, and five coho records lift it for
  chinook. The sentence is a restatement of `cut-min`'s gloss ("Fish records still move gradient cuts through
  observation lifts") with the lift's conditions dropped.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** vignettes/tuning-method.Rmd:430–433 (#bayes) — "Two textbooks ... *Statistical Rethinking* and
  *Bayesian Data Analysis*. Read against them, the tuning judges habitat definitions as they teach: on watershed groups
  left out of the fit, telling two apart by the uncertainty of their difference, and reporting the close calls beside
  the one it chooses." The spoke it summarises attributes all three to one book: its answer says "the way *Statistical
  Rethinking* teaches", its #se section cites only McElreath for the SE of the difference (pp. 227–228) and for
  reporting near-ties, hedged as "closer to what the book asks than a single winner" (p. 225); *Bayesian Data
  Analysis* is cited there only for the selection-bias warning the tuning does not fully meet (p. 182) and for
  averaging over the posterior, which the tuning does not do. The hub widens an attribution from one source to two
  and drops the hedge.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** inst/method/settings.csv:38 (`prior_sd`, printed in the settings table and step 7's list) —
  "How far the penalty lets the data-set and period terms stray from zero: 2.5 cloglog" states a limit. The setting is
  the standard deviation of a normal prior (`knw_tune_score(prior_sd =)`; the article's own Terms entry: "a normal
  prior of spread 2.5"), which caps nothing: a term can and does sit beyond 2.5, which is why the trial run checks a
  separate largest coefficient, `smoke_coef_max`, at 5. The old label ("Prior spread on ...") was right; the rewrite
  turned a scale into a bound.
  - **Rule:** none

- **[severity: bug]** inst/method/settings.csv:2 (`sentinel_min`, printed in step 1's list) — "Smallest number the
  electrofishing records use to mean no value: 9999". `0230` applies it to counts, fishing time and fished length and
  width only (its note says so, and the article does not print the note); `research/fdis_export.md`'s table records
  the export's channel and wetted widths using 0 as a no-value too. As printed, the label is false of the records.
  - **Rule:** none

## Candidate set walked

Each sentence or label the branch wrote or changed that restates code behaviour or a cited source, with its verdict.
"R1/R2" marks those fixed in earlier rounds, re-read here.

**inst/method/settings.csv labels**
- sentinel_min: finding 6.
- snap_search ("Distance searched for streams around a site's point"): holds (`frs_point_snap` tolerance, both snaps).
- snap_limit, snap_limit_code: hold (R2 checked; `knw_fdis_place` limits).
- snap_edges_excluded ("Edge type a site is never moved onto"): holds.
- ws50_code_length: holds. ws50_code_zeros ("mark a code naming no tributary, which is not checked"): holds (an
  all-zero code below the basin is the basin's mainstem, `research/fdis_export.md`; `0230` skips it).
- flow_far_low ("... share of the water balance's"): wording only; unchanged meaning.
- cw_agree_min, flow_parent_edges, regulated_edges ("Edge types a dam is never placed on"): hold
  (`knw_link_regulated()` snaps a dam only to `blue_line_key = watershed_key` segments outside those edge types).
- wetland_ha_min, lake_ha_min: finding 2.
- seed, folds, seeds_more, n_boot, seed_boot: hold. fit ("base rate"): holds.
- prior_sd: finding 5.
- smoke_tol_null (R1): holds against `knw_tune_smoke()`'s `null_ratio`.
- spawn_codes: holds (`S` is NA unless a fish is coded).
- curve_k, grade_ref, grade_classes, dist_offset: hold.
- bridge_distance ("Farthest downstream ..."): holds (`frs_cluster()`: downstream search distance). bridge_gradient
  (R2): holds.

**inst/method/pipeline.csv**
- Step 2 "matched", step 4 "water balance's", step 8 (folds dealt other ways, four folds then the fifth, redraws):
  hold.

**vignettes/tuning-method.Rmd**
- Hub list, four items: outcomes count (guarded), chinook flow and near-river (guarded), cuts "It can" (guarded in
  #cuts), Bayesian "in how it scores and compares it does, with two things to change": holds against the spoke.
- Full network "ends of stretches whose habitat has been mapped by hand": holds (R2 cuts table).
- Stream line in Terms (R2): holds with the edge list. Short forms: finding 2.
- "Westslope cutthroat trout rearing, with too few, has a definition chosen but not trusted, which makes 7": holds
  (guarded; `underpowered` is too few groups with both outcomes).
- Step 1 "51,587 site visits, a survey loaded twice counted once": holds (`fdis_sites_in`, after `0230`'s repeat drop).
- Step 5 "45,529 of the 51,587 sites remain": holds.
- Step 8 rewording: holds (R2 guarded).
- 200 m sentence (R1): holds against `knw_tune_repick()`.
- Picks table header and the 0.107.0 note: holds (does not claim only one change; CH's flow floor is not on the table).
- #bayes paragraph: finding 4 for the attribution; "penalty that finds one best value", "leaves out the groups where a
  species was caught at every site or at none" (guarded by `scope`), and the two things to change: hold.
- #lost: stream line (finding 2), area (holds), "watershed groups `link` models the species in" (holds, `in_range` by
  group), broader code (finding 1), "no natural barrier to it downstream" (holds).
- #cuts rewrite: holds; the removed link#463 sentence leaves nothing false.
- Limits, 45,529 after step 5 (R2): holds, guarded.
- Terms: edge words (R2), blue line and measure, 1:50k code, `pick`/`mad_pick` (the parent is the nearest
  non-secondary-flow segment with codes and a picked flow on its own or its main line: holds as worded), `fe`, folds
  and redraws, deviance, penalty, cloglog, walk and hop, trial run ("a handful of habitat definitions": holds,
  `knw_tune_run()` doc), maturity codes and BT spawner evidence (holds against `knw_spawner_evidence()`; large fish
  are not evidence), connectivity step (holds against `frs_cluster()`), through-wetland structure: hold.

**vignettes/tuning-outcomes.Rmd**
- Opening and answer paragraph: hold (guarded sets).
- Table intro, caption and footnote ("beat", "grade", chinook's wetland-line allowance within 1 km of a large river):
  hold against `outcomes` and `rule_default_compare`.
- 0.107.0 three changes (R1), `default_tuned` paragraph (R2): hold.
- Bull trout: Bustard and Schell rearing (row 190): holds; McPhail and Baxter spawning (R2 fix, row 75): holds;
  rearing and spawning changes (guarded); spawner evidence wording: holds; weaknesses: hold (`checks_away`);
  "much steeper than the low slopes": holds (25 % against "relatively low gradients").
- Chinook: Kirsch (row 48) holds; "No check points against it" guarded.
- Coho: Porter (rows 471–472) holds; curve_gate weakness holds.
- Grayling: Stamford (row 1196, R2 fix) holds; weaknesses hold.
- Steelhead: Cooney and Holzer Table C-2 (rows 389, 391) holds within the 3.8–25 m width it names; "11 of the 78 it
  was sampled in" holds (`groups` is the population's groups).
- Westslope cutthroat: "Four more checks" holds (five `checks_away`, `power` the first).
- #none: spawning bullet (R1, guarded) holds; "no stream test" holds for CM, KO, PK and SK rearing; "did not model"
  holds for KO spawning and RB (KO rearing sits under "no stream test" because `knw_tune_run()` tests that first; not
  false).

**vignettes/tuning-chinook-rearing.Rmd**
- `line_words`: finding 2. `link_steps`: holds (the three stages). Footnote's run-through and area: hold.
- bcfishpass "a first-order stream that flows into one of order 5 or more": holds (`stream_order_parent >= 5`).
- Records row: broader code (finding 1), stream lines (finding 2), area, natural barrier, groups modelled: hold.
- Placement row "1:50k tributary code the Atlas can relate to its own streams": holds.
- Run by row, Left out row: Run by holds; Left out, finding 1.

**vignettes/tuning-stream-splits.Rmd**
- Intro "ends of stretches whose habitat has been mapped by hand", `default_parent` since 0.81.0 on four groups (R2):
  hold.
- "chain of lines": holds. Cuts table (R2): holds. Lift sentence: finding 3. Build dates sentence: guarded.
- Limits bullet on the scored visits and the same 4 that caught chinook: guarded.
- Premise caption and the "before it keeps only the watershed groups ..." clause: hold.

**vignettes/tuning-bayesian-practice.Rmd**
- The spoke line: link only.

index, diff and changed files read from file
