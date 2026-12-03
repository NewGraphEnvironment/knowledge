# Code-check round 3 (#276)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), all fourteen.
- code-check-r.md, by heading (12 read): "A `data-raw/` script must load the source tree, not the installed package";
  "`$` on a list partial-matches…"; "`identical()` on two reader results tests the reader, not the file"; "CSV
  whitespace…"; "`sort()` and `order()` collate by `LC_COLLATE`…"; "`stats::aggregate()` has three separate silent
  behaviours…"; "`match()` treats NA as a matchable VALUE…"; "`tolerance` in testthat is RELATIVE…"; "`[[` on a named
  ATOMIC vector…"; "`system2(stdout = TRUE)` warns on a non-zero exit…"; "`c(name = x)` keeps `x`'s own name…";
  "`ifelse()` with an all-NA test…". The rest not read (about 150), none naming a tool or shape this diff uses.
- code-check-shell.md, by heading (1 read): "Git plumbing calls whose default answers a different question". The rest
  not read.
- code-check-spatial.md: no heading read; the diff uses no spatial tool.

## The mechanism

Every earlier finding is one shape: a claim or a guard checked against one member of a population and then written
as holding for the whole (a guard list written from some inputs, "four rules" from the scorable ones, "12 units"
from wet's MAD, "126 groups" from all chinook rows, "best" decided by `ddev_best == 0` on one seed and `which.min()` on
the others). I enumerated where it reaches in this diff: every number and quantifier in research/parameter_sets.md,
NEWS.md, research/README.md, CLAUDE.md, scripts/README.md and inst/NOTICE.md against ch_rear_{scores,by_group,agree,
cw_mad,run}.csv, ch_sets.csv, ch_set_methods.csv, the log, bcfishpass's SQL, user_habitat_classification.csv and
LICENSE at `7bafb952`, and its `parameters/` history; each guard's token against what the guarded code reads; and
each pair of places that decide one thing. Three places still carry it, below. Everything else held: every figure
in the Short answer, both set tables, the fold table, the `example_psf_fraser` paragraph, the channel width against
MAD tables and their split by `example_cwf`'s method, the 22.7 and under-12 group maxima, the agreement table and its
three percentages, the 1,893/125/22 spawning counts, the caveats' counts, `parameters/` last changed at `1fae4eae67`
on 2026-07-07, and the NOTICE licence sentence.

Guard coverage, tabulated:

| guard | covers | the guarded code also reads | verdict |
|---|---|---|---|
| clean tree | research file, the script, R/, DESCRIPTION, ch_sets.csv, ch_set_methods.csv, CH_rear_{summary,tune,groups,honest}.csv | NAMESPACE, the installed package the PSOCK workers resolve namespace calls in, `.Rprofile` | accepted (installed packages, NAMESPACE) or irrelevant (`.Rprofile` sets no option the scoring reads); no tracked input left out |
| verdict rule block | the `### The verdict rule` block | the code applying it | accepted |
| evidence md5 | visits_link, visits_species, walks | nothing else from `EVIDENCE_DIR` | complete |
| control | every published rule's deviance, pick, recommended, region, n_in, n_detect_in, convergence, folds, nested total, seeds, bootstrap share | `.set_rule_in()` and the set thresholds and methods (not the control's job: the rendering checks and the clean tree hold them); `group_dev` and `group_null` (their totals are `dev_heldout` and `dev_null` by construction) | complete for what it claims |
| SQL predicates (parameter_sets_read.R) | 8 phrases | see finding 3 | gap |

Two places deciding one thing were also checked: the seed runs' folds against the control's internal seeds (one
`.tune_score_wsg()` per seed in both, so the same folds); `has_fwapg` against `example_psf_fraser`'s method file (the
log prints no note, and the table agrees group by group); `in_region` on the main seed and on the seeds (both
`region & conv`).

## Findings

- **[severity: bug]** research/parameter_sets.md:182-184 and :243-244 — "a rule that is the same for every visit of a
  group scores what no rule scores there, so the 45-group score charges it nothing for them" and the caveat "A rule
  constant within a group scores what no rule does there, so a set that leaves a group out is neither charged nor
  credited for it" do not hold in ch_rear_by_group.csv. In the 16 groups `example_psf_fraser` does not list,
  `dev_set_psf_fraser_wet` differs from `dev_null` by −2.75 to +0.90 per group and sums to 391.14 against 396.99, a
  credit of 5.85; on fwapg's MAD (and for `set_allmad_fwapg`, out in the same 16) it sums to 393.83, a credit of 3.16.
  The equality is true only where a rule is constant in every group, which is what
  `tests/testthat/test-tune_score.R`'s "a rule constant within every group scores the no-rule deviance in each" pins
  (that rule is collinear with the intercept); a set constant in some groups keeps a fitted rule coefficient, which
  moves the nuisance fit the held-out group is scored with. The verdict rule's own wording (line 121, "scores about
  what no rule scores there") is the accurate one. Write the measured credit instead (e.g. "scores within 3 units of
  no rule in each, and 5.8 less in all on wet's MAD, 3.2 on fwapg's").
  - **Rule:** code-check.md "A fixture that cannot reach the failure mode"

- **[severity: bug]** research/parameter_sets.md:232-235 — "Width is `cw_deploy` … This is the one place the
  rendering departs from bcfishpass's" is contradicted four lines later by the file's own caveat ("Gradient is link's
  segment gradient …; bcfishpass reads its own segments'", line 239), and by the wet rows, which read wet's MAD
  (`mad_pick`) where bcfishpass's SQL reads `fwa_stream_networks_discharge`. The rendering (`set_in()` in
  data-raw/parameter_sets_score.R:173-177) reads link's `segment_gradient` for every row and `mad_pick` for four of
  the seven. Drop "the one place", or name the three departures.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** data-raw/parameter_sets_read.R:81-88, and research/parameter_sets.md:251 ("stops unless the
  SQL still reads the predicates rendered here") — the `needs` list stands for "the predicates `.set_rule_in()`
  renders", but it holds five of the rearing predicate's seven terms: the gradient bound
  (`s.gradient <= t.rear_gradient_max`) and the width cap (`cw.channel_width <= t.rear_channel_width_max`), both
  rendered at R/set_rule_in.R:32 and :39, are not in it. Each phrase is also matched anywhere in the file, which holds
  the rearing predicate three times and the spawning one once, so a phrase changed in one block passes on another.
  At the pinned sha every term holds (checked against the SQL), so nothing is wrong today; the guard and the sentence
  claim more than they check the day the pin moves. Add the two phrases, or narrow the sentence to the terms listed.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

index, diff and changed files read from file
