## Checklist read

- code-check-python.md: in full (the diff holds no Python).
- code-check-r.md: 28 headings, 114 not read: "Moving prose into a code chunk...", "A `data-raw/` script must load the source tree...", "Regenerated binaries churn git...", "Tests that silently do not run", "A `skip_if_not()` skips only its own...", "A duplicate knitr chunk label...", "`$` on a list partial-matches...", "`identical()` on two reader results...", "Under `R CMD check`, tests run from a temp dir...", "`expect_gt()` and friends take no `info` argument", "`paste()` with a zero-length argument...", "CSV whitespace...", "`sort()` and `order()` collate...", "A scalar helper called from `glue()` or `mutate()`...", "`vapply(..., USE.NAMES = FALSE)`...", "`kable()` with no `format`...", "`stats::aggregate()`...", "`match()` treats NA...", "`expect_false(identical(x, y))`...", "`tolerance` in testthat is RELATIVE...", "`[[` on a named ATOMIC vector...", "`data.frame()` recycles a scalar...", "`summarise()` and `mutate()` evaluate in order...", "Inside a dplyr verb, a column named like a local variable wins", "`system2(stdout = TRUE)` warns...", "`c(name = x)` keeps `x`'s own name...", "`ifelse()` with an all-NA test...", "knitr and pandoc rewrite a caption...".
- code-check-shell.md: index only, no heading names something this diff uses (79 sections not read).
- code-check-spatial.md: index only, no heading names something this diff uses (103 sections not read).
- code-check.md: the prose of the H3s under Mechanisms, table rows skipped; the other 25 headings not read.
- index, diff and changed files read from file

## The access-gate token, against what the guarded code reads

The guard (`data-raw/vignette_method.R`, repeated in `tests/testthat/test-vignette-data.R`) uses #131's readings while `wct_tune_run.csv`'s `evidence_md5`, `tune_run_published` and `gate_md5` equal today's.

| what the guarded code reads or rests on | covered by the token? |
|---|---|
| the visit, species and walk tables | yes, `evidence_md5` |
| the published run, its pick and `default` | yes, `tune_run_published`; the pick is also looked up in `wct_rules.csv`, and a miss stops the script |
| `wct_gate.csv`, read for the missed barriers and behind the gated reading | yes, `gate_md5` (added in round 1) |
| today's reading: visits and catches | yes, checked again against the summary |
| `wct_readings.csv`, `wct_rules.csv` themselves | no: the record holds no md5 of them. `access_gate_tune.R` writes them just before the record, and its control must give the published run back first, so only a run cut off between those writes could mislead. The bundle's `meta$md5` pins both once it is built. Not a finding |
| `link`'s thresholds (`link_sha`), for `default`'s place | not compared; fixed by the published run's ledger |
| the tuning code, seed, folds and prior of the gated reading | not compared; recorded only |

## Findings

- **[severity: bug]** vignettes/tuning-method.Rmd:190-193 — "each of the 6 species and life stages the tuning could score on at least 10 watershed groups, each with the fish found at some sites and not at others" is false for one of the six, bull trout spawning. Its population, rebuilt through `.tune_population()` on the published evidence, is 604 visits, and bull trout were caught on every one of them. What differs between sites is spawner evidence (111 with, 493 without), and that is what its 22 groups with both outcomes count. No group in it has the fish found at some sites and not at others. The same article defines spawner evidence separately, and `inst/method/checks.csv` words this check for both cases ("the species caught and missed for rearing; spawner evidence found and not found for spawning"). The guard compares `groups_both` with the ten, so it cannot see what the count is of. This is a sentence an earlier round already changed (item 5). Say "each with the fish, or for bull trout spawning evidence of spawners, found at some sites and not at others".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: bug]** vignettes/tuning-outcomes.Rmd:325 — "The table counts sites on stream lines, less those the tuning found above a natural barrier to the species" gives one exclusion where the tuning makes three. In the six groups, 1,414 stream-line visits in the evidence are not above a barrier the tuning found, and the table holds 1,238. The other 176, 52 of them with cutthroat, are out for another reason: no usable fished area (111 with none, 29 outside 10 to 10,000 m²), or an empty visit whose fish were recorded under a code that could be cutthroat (36). 37 of the 176, 3 with cutthroat, are above 8.49 %. So a reader takes the table for every such site, when about one in eight is missing. This is a sentence an earlier round already changed (item 1). Add "with a usable fished area" and the unsure absences, or say "the sites the tuning can score", linking the method.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: fragile]** vignettes/tuning-outcomes.Rmd:394 — the guard on "the only catch between 20 and 25 % among them" passes when that catch is not among them. `mb$caught[mb$class == unique(between$class)] == 1` is `logical(0)` when `missed_barrier` has no row for the class, and `stopifnot(logical(0))` passes. Confirmed: with the 20 to 25 % row removed from the bundle's `missed_barrier`, the guard's expressions run clean, and the sentence would still print. The case is reachable: `research/access_gate.md` plans to change how visits at a barrier's foot are judged, and a gate and readings rebuilt on the same run would satisfy the token. This is part of the element and guard an earlier round added (item 4). Use `sum(mb$caught[mb$class == unique(between$class)]) == 1`, or `identical()`.
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check.md "Zero-length, empty, and unset are three different things"

## Checked and not findings

- The outcomes article was rendered from the source tree into a scratch directory with every guard passing, and each sentence of the section read against the bundle, `WCT_rear_{tune,summary,groups}.csv`, `data/compare/WCT_rear_checks.csv` and `data/tune/access_gate/`: 109 of 317 in all six groups, one catch in the Kettle River; 48 % and 22 % for the Elk River; the two and four groups; the 104 close calls at 4, 13, 15, 20, 25 and 30 %; 1.1 on about 1,392; three visits, one catch; the four checks and their directions. All hold.
- The five missed-barrier visits reproduce: four blocked and one above a lifted barrier, two at 8.49 to 15 %, two at 20 to 25 % with the class's one catch, one over 25 %. The tuning's own barrier column is FALSE on all five, so "had missed" holds for the lifted one too.
- `link` at 193cb8aa: access limit 0.20, one record of WCT alone, confirmed habitat for the species also lifts, and the control table does not apply to it. The article's wording matches.
- NEWS.md says visits above natural barriers are "let in" with no condition; the gate lets in only those where another survey's records or confirmed habitat open the barrier. The article states the condition, so this is not raised.
- NEWS.md's other sentences and the CLAUDE.md clause match the code and tables.
- The bundle: every element but `wct_slope` is `identical()` to main's; `meta` differs in `written`, `commit` and the four added md5s. Nothing under `data-raw/`, `R/` or `inst/method/` changed after the commit the bundle names.
- `test-vignette-data.R`: no failure or error, two skips for opt-in or absent inputs. The methodology article was not rendered.
- Private text: the diff's added lines were searched for home paths, addresses, ports, database service entries and credentials; nothing found.
