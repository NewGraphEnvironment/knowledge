# Code-check round 1, the code (#549)

Reviewed: `data-raw/large_river_use.R`, `data-raw/large_river_records.R`, the change to `scripts/0280-literature-verify.R`,
and `data/large_river_use.csv`'s internal consistency. 2026-12-28.

## Checklist read

- `code-check-python.md`: 0 of 11 read (no Python in the diff).
- `code-check-r.md`: 9 read ("Numeric routines that err at their edge, and `round()`", "`paste()` with a zero-length argument
  returns length ONE, not zero", "A test from n random resamples cannot report a p below 1/n, so a 0 is not \"< 0.001\"",
  "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires",
  "A design matrix does not hold everything a formula says", "A database driver's value is not a base R type — and it fails
  twice", "`bind_rows()` of all-`NULL` is a 0 x 0 tibble, and a typed template must take its types from the rows' source",
  "Rscript reads a script as it runs, so never edit a script while a run of it is in flight", "`sort()` and `order()` collate by
  `LC_COLLATE`, so a canonical form is locale-dependent"), the longest of them in part; the other 130 by index line only.
- `code-check-shell.md`: 0 of 78 past the index (no shell in the diff).
- `code-check-spatial.md`: 3 read ("FWA main flow is not edge type 1000 alone", "FWA lookup area follows watershed codes, so side
  channels get the river's", "A name is not a key: `GNIS_NAME` matches features all over BC"); the other 100 by index line only.
- `code-check.md`: the prose under `## Mechanisms`, long lines cut short, from "A guard that fails toward pass" to the start of
  "A wrapper's exit is not the work", and the openings of "Zero-length, empty, and unset are three different things" and "One fact
  derived twice". The other mechanisms (the rest of "A wrapper's exit is not the work", "The probe is broken before the world
  is", "Written data outlives the fix", "Serialization loses meaning silently") and the rules after them by index line only.

index, diff and changed files read from file, in part: every heading of the index, with first sentences where a heading bore on this
code; the two scripts, the CSV and the `0280` change in full from the checkout, `research/large_rivers.md` and `findings.md` for what
they claim of the code, and the added lines of `CLAUDE.md`, `NEWS.md`, `inst/NOTICE.md` and the two READMEs. Not read: the other
planning files, `planning/backlog.md` and `research/chinook_stream_size.md`.

## Findings

- **[severity: bug]** data-raw/large_river_use.R:177-184, with the warm start at :168 and :222 — In the bootstrap, `fit_fe()` stops
  at points that are not the maximum, and either reports them as converged or gives up, so published chinook intervals are wrong.
  - **Mechanism.** `boot()` starts each resample at the full data's `eta`. A visit fitted near 1 that caught nothing has a tiny
    weight and a huge working residual (`eta` is allowed to 2.5, where the fitted chance is 0.999995), so the step overshoots. When
    none of the 21 halvings lowers the deviance, the loop runs off its end and the last, worse, step is kept anyway (line 177-181:
    nothing tests whether the `break` was reached). The fit then crawls in steps of 2^-8 to 2^-20 until the relative change is under
    1e-10, which line 182 reads as convergence, or until 100 steps, which returns `NA`.
  - **Measured** on the script's own resamples (seed 549, the draws replayed in order; the published `ratio_lo`, `ratio_hi` and
    `n_boot_ok` came back exactly), against the same fits started cold (no `eta0`):

    | chinook contrast | resamples lost (`NA`), warm / cold | finite in both but different by > 0.1 % | published interval | cold-start interval |
    |---|---:|---:|---|---|
    | class, 100-200, every visit | 18 / 3 | 31 | 0 to Inf | 0.17 to 42 |
    | class, > 200, every visit | 18 / 3 | 27 | 0.14 to Inf | 0.22 to Inf |
    | limit, every visit | 4 / 0 | 6 | 0.757 to 35.3 | 0.759 to 35.2 |
    | limit, river polygons | 7 / 1 | 3 | 0.747 to 11.1 | 0.748 to 12.6 |
    | limit, without LISR | 7 / 0 | 23 | 0.895 to 38.9 | 0.914 to 40.8 |
    | limit, without KITL | 15 / 0 | 11 | 0.724 to 34.6 | 0.726 to 36.3 |

    Example: `CH all class`, resample 23. The warm start "converged" at deviance 2398.5 with a ratio of 0 for 100-200 m3/s; the cold
    start and `glm()` both reach 2126.8 and a ratio of 6.95. In `CH all limit`, resamples 63, 83, 84 and 119 are `NA` warm, and
    1.52, 3.27, 3.24 and 1.07 both cold and by `glm()`. Coho showed no difference in the three contrasts tried (class and river-polygon
    limit on all 200 resamples, limit on every visit on the first 60).
  - **Why it matters.** `research/large_rivers.md` says chinook at 100-200 and over 200 m3/s have "no upper end to the interval and
    a lower end of 0 and 0.14, which says nearly nothing". For 100-200 both ends are artefacts of the solver. The table's "0.75 to 11"
    is about 0.75 to 13. The specification counts a separated class at its limit; these resamples did not separate, and were
    counted at 0 or dropped. The verdicts do not turn on it: every chinook `limit` interval still holds 1.
  - **Why nothing caught it.** The `glm()` check (line 250) covers only the full-data fit, which starts cold. The bootstrap uses the
    other start and is never checked, and two byte-identical runs repeat the same wrong fits. `n_boot_ok` in the CSV shows the lost
    resamples (182 of 200) but not the falsely converged ones, and neither the page nor findings.md mentions either.
  - **Fix, tried.** Start each resample cold (drop `eta0`) and stop at a relative change of 1e-8. At 1e-10 a few cold fits near
    separation alternate about the maximum until `maxit`, because line 180 lets a step raise the deviance by 1e-8. On two contrasts
    (`CH river polygon class`, `CH all limit` without KITL; 200 resamples each) this gave 0 fits not converged and no deviance worse
    than the warm start's, while 22 and 15 of the warm "converged" fits were worse by more than 1. Also treat 21 halvings with no
    improvement as a failure rather than taking the step, and have the script hold a sample of bootstrap fits to a cold fit by
    deviance. `glm()` alone is no oracle here: on several near-separated resamples it stopped at a far worse deviance (resample 173 of
    `CH river polygon class`: 667.5 against 542.1). Then rerun, and revise the chinook intervals, the class sentence and findings.md.
  - **Rule:** code-check.md "A guard that fails toward pass"

- **[severity: fragile]** data-raw/large_river_use.R:208-210, and the header at :17-19 — A class that separates upward inside the
  groups that inform it is not counted at its limit, though the header, the comment at :209 and findings.md say it is. The test is a
  ratio past 10,000. Downward the linear predictor runs off and passes 1/10,000. Upward the cloglog deviance flattens at an `eta` of
  about 3, so the fit stops at an ordinary-looking ratio. On four made-up cases where the class was caught on every informing visit,
  `fit_ratio(at_limit = TRUE)` returned 96, 143, 162 and 413, not `Inf`; the four mirrored cases returned 0 as intended.
  In this data it can arise in at least 3 resamples of `CH all class` and 2 of `CH river polygon class`, all for > 200 m3/s, whose upper
  end is already `Inf`, so I found no published number it changes. Test separation directly (no miss among the class's visits
  in groups that also hold another class), or say in the header that only a ratio past the cut-off is treated so.
  - **Rule:** code-check.md "A proxy is not the property"

## Checked and found sound

- Population, funnel and class edges: `.tune_base()` and `.tune_population()` with the polygon filter lifted match the header; classes
  are upper-inclusive and agree with `above`; coho's 30-40 class holds 87 visits, 40 with coho, so it is rightly kept.
- `fit_ratio()` with two classes that share groups only with each other returns one against the other instead of against the reference
  (reproduced on made-up data). No full-data fit has it, and none of the 16 contrasts does in any of its
  200 resamples.
- `bq()` keeps `Inf` out of the interpolation; streams are resampled whole; the power flag matches its floor on all 48 fitted rows.
- `data/large_river_use.csv`: 100 rows, no duplicate key, raw rates equal catches over visits, fitted counts never exceed the row's
  counts, each ratio lies inside its interval, and the classes above a limit add up to the `limit` rows (coho and steelhead on river
  polygons differ by one visit, in a group with no polygon visit below the limit, as the contrast's definition implies).
- `data-raw/large_river_records.R`: read, not run. The river check, the flow join by segment, the off-river exclusion, the refusal of
  an unknown life stage and the stage mapping do what the header says, and the committed log is consistent with them.
- `scripts/0280-literature-verify.R`: the page is added to the default list of quoted files, and nothing else changes.
- Private text: I saw no host, port, login, home path, credential or client name in the two scripts, by reading, not by a pattern
  search.
