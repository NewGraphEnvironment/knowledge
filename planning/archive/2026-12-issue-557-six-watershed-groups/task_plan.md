# Task: Say what six watershed groups do and do not show for westslope cutthroat rearing (#557)

Three passages in two articles turn "the exact slope limit is not pinned down" into "do not trust this". The records do
show something: westslope cutthroat were caught on 109 of the 317 visits the tuning scores on stream segments steeper than
`link`'s `default` limit of 8.49 %, in all six watershed groups it could score. They do not show where an upper limit belongs. This
rewords the three passages, prints the catch by slope from the run's own data, and calls the ten-group floor what it is,
a working cutoff. Wording and one bundled table only: no rule, setting or status changes.

## Decided at the gate

The plan gate passed on 2026-12-30.

- **Wording only** (the issue): `power_wsg`, the `underpowered` status, `inst/method/` and every table under `data/`
  stay as they are.
- **Mechanism, decided here:**
  - The numbers go in the methodology bundle (`inst/vignette-data/method.rds`), which the outcomes article already reads,
    written by `data-raw/vignette_method.R` through the tuning's own population code (`.tune_population()`), as `scope` is.
    A promotion reruns that script, so the table follows the run. No new bundle, no exported function.
  - A small table, not a figure: seven slope classes, visits, visits with cutthroat, share. The share is blank for the
    classes of three and two visits, as in the issue (review 10): "33 %" there would read as a rise.
  - Shares are raw, not corrected for how much stream was fished, and the caption says so. It also names the population
    (review 6): sites on stream lines with no natural barrier downstream, in the six groups where cutthroat were both
    caught and missed.
  - `link`'s 20 % barrier slope is read from `link`'s own parameter file at the commit the comparison used, not typed.
  - **#131 landed on 2026-12-29** (`research/access_gate.md`, knowledge 0.24.0), and the issue now asks for its result in the
    article. Its slope table does not replace this one (its top class is "over 20", and it counts another population), so the
    published run's table stays and the section gains a short paragraph: with visits above natural barriers counted where
    another survey found the species, usable catches go from 577 to 1,121 and groups with both outcomes from 6 to 13; the
    published definition is still a close call, `default` is not, and the slope limit is still not settled. It is named as a
    check on the published result, which itself rests on six groups. The numbers come from
    `data/tune/access_gate/wct_readings.csv` and `wct_rules.csv` through the bundle, and only while `wct_tune_run.csv` names
    this run and its evidence; a promotion then drops the paragraph rather than stopping the script.
- **The redone choosing check waits for the retune** (the owner, 2026-12-30, decision 1, option a): the cutthroat section
  keeps the published result and says the check had a fault, linking the methods article, which already tells readers so.
  The steps written for option (b) are out.
- **The four checks that point against the choice stay** (the issue), each stated plainly. The group count is the fifth
  entry in `checks_away` and is told apart as the working cutoff.
- `research/westslope_cutthroat_rearing_tuned.md` is not touched: it describes an earlier run (30 %, 1,157 visits) and
  the issue names the articles only. Said in the report, not fixed here.

## Phase 1: The catch by slope, from the run's data

- [x] Check what landed on `main` since the plan: #131's result (above); no promotion (`data/tune/WCT_rear_summary.csv`
      still names run `20261103_0838`).
- [x] Restore the ignored evidence into `data/fdis/` as real copies: `derived/{visits_link,visits_species,walks,fdis_sites}.csv`
      and `build/{reconcile.csv,fish.rds,sites.rds}` (review 1: the script stops without `sites.rds`). Each is held to
      `method.rds`'s `meta$md5_local` first, and `sites.rds` to the ledger's `md5_sites` (`39f751b1`). `fdis_sites.csv` must
      be `081ef5be`: the older `2de46c60` drops two columns from `examples` with no error. Take them
      from a local checkout whose md5s match (one held all seven on 2026-12-29), else `PULL=TRUE scripts/0336-archive.R`
      (review 2).
- [x] `data-raw/vignette_method.R` writes one new element, `wct_slope`, after `base_run` in the `scope` section, a list:
  - `by_group`: one row per watershed group with both outcomes and slope class: visits, visits with a catch. Classes on
    `segment_gradient`, closed above: 3, 5.49, 8.49, 15, 20 and 25 %, and over 25 %. The script stops unless `default`'s
    limit, the tuned limit and `link`'s access limit are each a class edge, so a changed pick cannot leave a class
    straddling a limit.
  - `limits`: from `data/tune/WCT_rear_tune.csv`, the rows with the pick's size floor and near-a-river part: slope limit,
    held-out score, gap behind the best and its SE, close call or not, visits let in. Beside them, the count of close
    calls at each slope limit over the whole grid (review 8).
  - `gate`: #131's readings for the species without and with the gate (visits, catches, groups with both, close calls and
    their slope limits, whether the published definition and `default` are close calls), or `NULL` where its run record
    names another tuning run or evidence.
  - `access`: `access_gradient_max` and `observation_threshold` for WCT from `inst/extdata/configs/default/parameters_fresh.csv` in `link` at the
    comparison's `config_sha`, through the script's `git_show()`.
- [x] The script stops unless the classes sum to the tune table's `n_visits` and `n_detect` for the default rule (1,238
      and 577) and the groups equal the summary's `groups_both`.
- [x] Commit the script, then rebuild. Every other element of `method.rds` is `identical()` to the old bundle's, and `meta`
      differs only in `written` and `commit`.
- [x] `tests/testthat/test-vignette-data.R`: `wct_slope` sums to the tracked tune table's counts, its groups are
      `data/tune/WCT_rear_groups.csv`'s, its limits are the tune table's rows.
      Break each once (a dropped row, a moved count) and watch its test fail.

## Phase 2: The three passages

- [x] `vignettes/tuning-outcomes.Rmd`, "The answer": six groups show the fish on streams steeper than `link`'s limit
      allows, and do not show where a limit belongs. No "too few to trust".
- [x] `vignettes/tuning-outcomes.Rmd`, "Westslope cutthroat trout rearing", in this order:
  1. The life-history paragraph, as it is.
  2. What the tuning changes, as it is (flow for width, 8.49 to 25 %, km).
  3. What six groups show: cutthroat caught on segments `link` maps as steeper than its limit (review 9: the slope is
     `link`'s, not one measured at the site), in all six groups, one of them on a single catch. Then the table. Then how
     the groups differ: above the limit the share was much lower in two and about the same or higher in four. Part of the
     table's fall is which rivers were sampled (review 10): one group where catches are common, the Elk River, holds
     about half of the gentler visits and a fifth of the steeper ones. Look the group's name up before writing it.
  4. What they do not show: where the limit belongs. Lead with the spread (review 8): the 104 definitions the records
     cannot rank carry slope limits from 4 to 30 %. Then the pick: at the same flow floor, 25 % scores 1.1 better than
     20 % of about 1,392, on three visits, one with a catch. Then `link`: it reads a stretch steeper than 20 % as a barrier
     to the species unless fish are recorded above it (review 7). Then the gap (review 6): sites above natural barriers
     are left out of the tuning, so few steep visits is not the same as few fish on steep streams.
     Then #131's check (above), as a check on the published result.
  5. The four checks against it, each its own bullet. The choosing check says the published run's result and that the
     check did not fully hold its test data out, linking `tuning-method.html#bayes`.
  6. The ten: a working cutoff we set, with no calculation behind it, under which the tuning labels a choice
     underpowered. `default_tuned` keeps `default`'s definition for this species (already said above the section; link it).
- [x] The section's guard chunk covers each new sentence over the set it names: catches above the limit in every group; the
      two and four groups by a stated margin; the one group with a single catch; the Elk River's shares of visits; the close
      calls' 4 to 30 %; the three visits and one catch between 20 and 25 %; the 20 % barrier and that a record lifts it;
      `checks_away` still those five. `r power_wsg` stays inline.
- [x] `vignettes/tuning-method.Rmd`, the "chosen but not trusted" sentence: six groups with both outcomes, under the ten
      the tuning uses as a working cutoff, with a link to the outcomes section for what they show. "Stages with enough
      records" is reworded to match. Its guard and the count of seven stay.
- [x] Read both articles once more for any other sentence that calls this choice untrusted.

## Phase 3: Check, render and close

- [x] Install the branch into a scratch library (never the shared one) with `chef` at its current release, and build both
      articles there with pkgdown. The installed `link` stays at 0.78.1.
- [x] Compare each article's text and its `alt`, `title`, `id` and `href` attributes with a build from `origin/main`: only
      the passages meant to change differ. Look at the new table at desktop and phone width.
- [x] The whole test suite, split over processes; `lintr` per file against `origin/main`; `pkgdown::check_pkgdown()`.
- [x] `CLAUDE.md`: one clause on the bundle's new element where it describes the outcomes article. `NEWS.md`: a bullet
      under a development heading, no version change. `Bump: patch` in the PR body.
- [x] The issue body: the nested-check line says what the published and the redone check each found, and its tasks ticked.
- [x] The public sweep's `tree` and `commits` modes are clean.

## Validation

- [x] Tests pass
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

How each change is proved: the counts by the script's stops against the tracked tune table; the bundle by element-wise
`identical()` with the old one; the prose by its guards, each seen to fail once on a changed value; the rest of both
articles by the before and after comparison. `git diff --stat origin/main` shows nothing under `data/`, `R/` or
`inst/method/`.
