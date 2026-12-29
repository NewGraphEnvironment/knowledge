# Code-check round 2 (#549)

Reviewed: the whole branch at 128bf545, most effort on what round 1's fixes changed. 2026-12-28.

## Checklist read

- `code-check-python.md`: 0 of 11 read (no Python in the diff).
- `code-check-r.md`: 9 read ("Numeric routines that err at their edge, and `round()`", "A test from n random resamples cannot
  report a p below 1/n, so a 0 is not \"< 0.001\"", "Rscript reads a script as it runs, so never edit a script while a run of it is
  in flight", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "Probing a TMB objective can
  break `vcov()` on the fit", "A design matrix does not hold everything a formula says", "`[[` on a named ATOMIC vector with an
  absent key is an error, not `NULL`", "`c(name = x)` keeps `x`'s own name, so a value from a named vector becomes `name.X`",
  "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"), evidence blocks and long lines cut short; the
  other headings by index line only.
- `code-check-shell.md`: 0 read past the index (no shell in the diff).
- `code-check-spatial.md`: 2 read ("FWA main flow is not edge type 1000 alone", "A name is not a key: `GNIS_NAME` matches features
  all over BC"); the others by heading only.
- `code-check.md`: the prose under `## Mechanisms`, long lines cut short, with the ends of "A guard that fails toward pass", "A proxy
  is not the property" and "A guard's scope, escape hatches, and remedies" not reached; and "Documentation Staleness". The other rules
  by heading only.

index, diff and changed files read from file, in part: every heading of the index, with first sentences for most of Python's and R's;
the two scripts, both logs, `research/large_rivers.md`, `findings.md`, `progress.md`, `task_plan.md`, round 1's two files and the
diffs of the other text files in full from the checkout. Not read: `review-plan.md`.

## Findings

- **[severity: fragile]** research/large_rivers.md:12 — "their young were caught above the limit on rivers from the Fraser to the
  Taku" is said of chinook and coho together, and does not hold for coho. The log's by-group table has no unregulated coho visit on
  the Fraser River itself. The 15 rivers with a coho catch are the Bear, Cowichan, Harrison, Inklin, Iskut, Kiteen, Kitimat, Kitlope,
  Lillooet, Nakina, Taku, Tezwa, Unuk and Vedder rivers and Filer Creek. Coho's one catch on the Fraser is at a regulated visit,
  which the page sets apart. Chinook were caught on both the Fraser (7 visits) and the Taku (6). The Cowichan, with 14 of coho's 95
  catches, also lies outside the range named. The verdict does not turn on it. Fix: name the range per species, or say "on 9 and 15
  rivers across the province". This sentence stood before round 1; the round changed only its second half.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and holding

**The fit.** Probes ran on a quiet machine, on the published evidence. No accepted fit fell short of the maximum, and no limit was
wrongly given or missed.

- A full rerun gave `data/large_river_use.csv` byte for byte, and the log but for the commit it names.
- 2,397 fits on new resamples (another seed, 150 for each of the 16 contrasts, the chinook and coho `limit` ones without LISR and
  without KITL among them): the deviance recomputed from the coefficients alone matched `fit_fe()`'s every time, and a BFGS
  search started at each solution, with its own likelihood and gradient, gained at most 1e-8. That search started from zero reached
  the same deviance on the one resample tried. No fit failed.
- The script's own 3,200 resamples replayed, 6,400 class ratios: each estimated ratio was moved 20-fold both ways with everything
  else refitted. None that was flat (under 0.001 of deviance) either way was reported as finite, whatever its size, and none fell
  between 0.001 and 0.1, so neither the 5-fold gate nor the 0.001 cut-off decides a published number. 25 were counted at a limit by
  `flat()`; the largest finite ratio, 251, costs over 6 of deviance to move either way.
- Made-up designs: on 627 where `glm()` was well behaved the class coefficients agree within 1e-4. On about 2,900 harsher ones
  (collinear data sets, classes alone in a group, few rows) `fit_fe()` returned no fit on 3 and stopped with R's "missing value where
  TRUE/FALSE needed" on 41. The 3, and the two of the 41 I traced, are samples whose predictor ran off to the hundreds
  or beyond. Either way the script stops, as its header says, though the second message does not say why; neither happened on the
  real data. On 3 more, `glm()` had a deviance up to 0.02 lower: it had not converged and held coefficients near 1e14 on a redundant
  column, so that is rounding in `glm()`. 46 coefficients also differed there; I did not trace them one by one.
- The header and comments of `fit_fe()`, `flat()`, `fit_ratio()`, `boot()` and the self-check describe what the code does. The age
  line counts visits: no visit has two rows for one code (15 and 42 rows).

**The page, NEWS and the index.**

- Every number in the page's tables and prose, `NEWS.md` and `research/README.md` was set against the CSV and the two logs, the
  quoted interval ends against their unrounded values: all agree at the rounding shown. That covers 19 of 39 and 44 of 90 on 6 and 12
  rivers, the ages, 244 and 18 records, and the regulated and no-area counts.
- "No comparison shows clearly less use": the upper end is above 1 for every class and contrast above a limit.
- One visit on the Bulkley or Morice is above 40 m3/s, with no fished area. The workbook table holds five groups, neither river's
  among them. Rows 119, 333 and 341 say what the page says.
- The seven quotes, read in their passages: the Telkwa to Walcott stretch is the source's own footnote; the coho estimates are called
  rough, with two-thirds of rearing in tributaries; the Bulkley coho statement is an inference; the 1982 boat survey and the parr per
  km are given as written. The second report cites the first.
- "When the reading rules were set", the records paragraph, `CLAUDE.md`'s sentence on a promotion, `inst/NOTICE.md`'s quote list and
  `findings.md`'s "Results" are accurate. Its count of 480 resamples against `glm()` was not repeated.
- `data-raw/large_river_records.R` is unchanged since the commit its log names; read, not run.
- Private text: the added lines were searched for home paths, machine names, local ports and connection names, and none was found;
  the repository's sweep has no hits in its `tree` and `commits` modes.
