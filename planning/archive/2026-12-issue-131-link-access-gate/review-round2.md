# Review round 2: code (#131)

## Checklist read

- `code-check-python.md`: headings only; it does not apply (no Python in this diff).
- `code-check.md`: the prose of all 14 sections under `## Mechanisms`, table rows skipped. The other 24 sections: headings only.
- `code-check-r.md`: 40 of about 140 sections, in full. They are: driver values, `::text`, `match()` and NA, row order, CTEs, `sprintf("%g")`, `system2()`,
  `clusterApply()`, `ifelse()`, dplyr masking, `summarise()` order, `data.frame()` recycling, `paste()` at length zero, `information_schema`,
  `c(name = x)`, `$` partial matching, `[[` on atomic vectors, `sort()` collation, `identical()` on readers, `on.exit()`, `data-raw/` loading,
  tests that do not run, `skip_if_not()`, `tolerance`, tests under `R CMD check`, `tempfile()`, `Rscript` reading as it runs, `bind_rows()`,
  durable hashes, undeclared `pkg::` in a test, `as.POSIXct()` on a Date, `nzchar(NA)`, `function(...)` mocks, base name shadowing, two pins,
  numeric edges, CSV whitespace, `aggregate()`, regenerated binaries, resampling p values. The rest: headings only.
- `code-check-spatial.md`: 5 sections in full, the Freshwater Atlas ones (next segment's start, main flow, lookup area, code relations, main stem's end). About
  98 not read.
- `code-check-shell.md`: headings only (no shell script in the diff; its `git` and `system2()` calls are R).
- index, diff and changed files read from file (large CSVs and the planning files in part).

## What each token covers

| token | computed from | what the guarded code reads that it does not cover |
|---|---|---|
| `ran_on` in `<reading>/WCT_rear_smoke.csv` (round 1) | md5 of `wct_gate.csv`, the evidence's three md5s, md5 of `R/tune_run.R` | `R/tune_score.R`, `R/tune_smoke.R`, `R/tune_grid.R`, `R/rule_in.R`, `R/tune_curve.R`; the readings as `access_gate_tune.R` defines them (`steep`, the group filter, the arguments); `WCT_rear_groups.csv`; the summary's `rule_recommended`; mgcv. See finding 2. |
| score cache `spec` | fit, prior, seed, folds, floor, extras, evidence, columns, `src`, nested method, the gate's `keep` rows; beside it the grid and the number of visits | the scorer's code (finding 3); which visits, beyond their number; `n_boot` and `seeds_more`. All but the gate were so before this branch. |
| `wct_gate_md5` in `build_run.csv` | the file after it is written (`w(wct, ...)` runs before the record's `md5sum()`) | nothing: order is right, and it equals the committed file. `totals.csv`, which the tuning script compares its counts with, is not covered; that can only stop a run or miss a mismatch, not change a table. |
| `evidence_md5` in `build_run.csv` | `visits_link`, `visits_species`, `walks` | the match table (its own `match_md5` now), `fish.rds` (held to the ledger), `fdis_repeat_surveys.csv` (its own md5, taken at the end). `fdis_species_codes.csv` and the database's record table are not recorded; the second is held in part through the match table, Dolly Varden not at all, as the header says. |
| `match_md5` | the file, against a literal | nothing |

## Findings

- **[severity: bug]** `R/link_lifts.R:82` and `data-raw/access_gate_build.R:232` — both barrier lookups miss a barrier that has no watershed codes, so a visit above one reads as `open`.
  They join on `b.wscode_ltree @> t.wscode` before `fwa_downstream()`. For a barrier with a NULL `wscode_ltree` that is NULL and the row is dropped,
  though `fwa_downstream()`'s first test, same line and lower down, is TRUE. link's walk keeps that test, and so blocks the segments above it.
  The published schema has 3,671 such `GRADIENT` barriers.
  - **What it does today.** 57 visits have one below them on their own line. None is lifted for any species, and access is 0 (or NA, not modelled) at all of them, so
    no `keep` changes. But these are the whole of `shut_no_barrier` in `checks.csv`: recounting the shut visits whose only barrier for the species is one
    of these gives 6, 8, 4, 7, 0, 7, 6, 3 and 0 (BT, CH, CM, CO, GR, PK, SK, ST, WCT), the published column exactly. So that column, and nearly all of
    `disagree_share`, counts what the lookup missed, not a disagreement between link's access and the barriers left.
  - **What it can do.** It breaks the central invariant. If a visit's own record lifts such a barrier, access opens, no barrier is found, `n_lifted` is 0 and the
    leave-one-out never runs. Reproduced through `knw_link_lifts()` and `knw_access_gate()` on temporary tables, one barrier lifted only by the visit's record:
    with codes, `lifted_own_only`, FALSE; without, `open`, TRUE; the empty twin is `blocked`, FALSE, either way. link's lift is a plain `fwa_upstream()`
    join, so a record above it on the same line can lift one.
  - **Why no guard sees it.** The barrier is not in the scratch `barriers`, so it is not in the `tested` set the comparison with the published lifts reads, and the 1 % limit passes.
  - **Fix.** Look barriers up by the same line or the codes (`b.blue_line_key = t.blue_line_key OR b.wscode_ltree @> ...`, as a `UNION` so each side keeps its
    index), in both places. `knw_link_barrier_dnstr()` (`R/link_barrier_dnstr.R:45`, not in this diff) has the same join, so today's `drop`
    population also keeps the visits it misses; that is the published evidence's, and an issue of its own.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things"
- **[severity: fragile]** `data-raw/access_gate_tune.R:79-80` (changed in round 1) — the smoke pass's `ran_on` does not cover the scorer it says it stands for.
  Its comment and the stop message say "scorer", but it hashes `R/tune_run.R` alone. The smoke gates are `knw_tune_smoke()` in `R/tune_smoke.R` and the fits are in
  `R/tune_score.R`; walking the calls from `knw_tune_run()` reaches seven files. A change to the fit, the smoke limits, the grid or the rule test, or to `steep` or the readings
  in this script, leaves the committed smoke files reading as passed, and scoring starts with no smoke run: the hole round 1's fix was meant to close. No effect on
  the committed tables: only `R/access_gate.R` and comments in `R/tune_run.R` changed under `R/` since the readings were scored. Fix: hash every file under `R/` and
  this script.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** `data-raw/access_gate_tune.R:263` — `head` in `wct_tune_run.csv` is not the commit the scores were made at, and nothing records that one.
  The caches were written between 09:48 and 09:56 local time on 2026-12-29; the record names `d1441a8f`, committed at 10:40. `STAGE=tables` reads any cache whose `spec`
  matches, and `spec` holds no code, so after a scorer change a fresh smoke run plus `STAGE=tables` would publish scores by the old code under the new commit.
  Harmless today, since no scoring code changed between. Fix: write the code's md5 (the one above) beside each cache when it is scored, refuse another in `tables`,
  and record the scoring commit. The same line, and `access_gate_build.R:477`, read `HEAD` when the record is written, not at the start where the clean-tree check runs, so a commit made during
  a run would be named too; the build's log line, taken at the start, agrees with its record this time.
  - **Rule:** code-check.md "Written data outlives the fix"

## Checked and sound

- **The `+ 1 m` move (round 1).** 1,710 visits move (900 lie below their segment's start, by at most 5 m; the rest within 1 m above it). None passes its segment's top on this build, and the point is
  only a measure and codes, never a geometry, so it cannot leave its line. It cannot add a barrier access does not count: link counts a barrier up to 1 m above a segment's start, and
  the moved point one up to 0.999 m above. No barrier lies between the two; on own-line barriers near the shut visits the two tests differ
  once, at a visit that was not moved. On a segment shorter than 1 m the same holds, since link's metre would reach the next barrier too.
- **The segment's codes for a moved visit.** They differ from the visit's own at 269 moved visits, and at none that did not move. Every visit matches one segment by group and id, with the same line and start.
- **The near-visit rule** still uses the visit's own measure (`v$m`), and the survey rule no measure at all.
- **The half-metre pairing** follows the two roundings of a half; the loss of the plain 1 m match closes round 1's gap.
- **`checks.csv`'s classes** now take in every shut visit, and `disagree_share` is their sum over `visits` (but see finding 1 for what one class counts).
- **`gate = NULL`**, by reading: the population filter is unchanged, an old cache with settings is given `gate = NA` before the comparison, and one with none follows the old branch.
- **The scratch schema and the published one**: the script writes only to the first.
- `test-access_gate.R` (583 expectations) and `test-link_lifts.R` (14, with the database) pass. `test-tune_run.R` was stopped at 58 s, so it was not checked here.
- An id of 100,000 would reach the segment query as `1e+05` and stop it (`access_gate_build.R:116`). The largest id in the schema is 72,354, so it cannot happen on this build.
- Private text in the diff's added lines: searched for home paths, local addresses and ports, password-manager references and cloud keys; none found.
