## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (tables and evidence blocks skipped), plus "Documentation
  Staleness"; the other headings under "Rules that stand alone", Security and Spreadsheets were not read.
- code-check-r.md (by heading): "Tests that silently do not run", "testthat counts an uncaught error under `error`, not
  `failed`", "A `skip_if_not()` skips only its own `test_that()` block", "`strsplit()` drops a trailing empty field",
  "`tolerance` in testthat is RELATIVE", "`c(name = x)` keeps `x`'s own name"; the rest not read.
- code-check-shell.md: no heading read (the diff changes no shell code).
- code-check-spatial.md: no heading read (the diff changes no spatial code).
- index, diff and changed files read from file (the changed files were read where they bear on a claim, not every one
  end to end).

## What was verified

- `test-baselines-register.R` (with `LINK_REPO`) and `test-tuning-report.R`, run on a scratch copy of HEAD: 0 failed, 0
  errors, 0 skips.
- Repick figures (pick, distances, SEs, 1.96 SE picks, both readings, the old 15 % log) match the two CSV/TXT logs.
- The region on `data/tune/BT_rear_tune.csv` is 241 rules, all MAD-sized, gradients 10.49 to 30 %.
- link's step-5 ratios (0.60, 0.71, 8 of about 25), the no-Babine 0.49 and 0.40, and `default` 0.1349 at v0.128.0 match
  link's files at that tag.
- The literature rows the new register note cites were read in `data/literature_evidence.csv`.
- `public_sweep.py tree` and `commits`: no hits in this repo's own text.

## Findings

- **[severity: fragile]** inst/method/baselines.csv:14 and research/habitat_literature.md:137 — "no source gives the
  figure" / "no source gives it" is said of 13.49 %, but link's own record at the tag this row names does give it, from
  data. `research/habitat_thresholds.md` at v0.128.0 heads its paragraph "Rearing gradient — 0.1349, as the
  observations argued (#697, the owner)": 0.1349 is the 95th percentile (0.131, snapped to the `x.xx49` grid) of the
  segment gradients of 3,988 pooled bull trout and Dolly Varden observations. `research/habitat_scoring.md` adds that
  "BT rearing 0.1349 scores in-sample, because it is the P95 of the same BT+DV locations". A reader is told the figure
  has no origin but judgement, when it was first read off fish records.
  The independence caveat added beside it (baselines.csv:14, last sentence; habitat_literature.md "What this is not",
  line 198) is also short by the larger dependence. It names only link's held-out check as counting the tuning's visit
  catches, but the value itself is a percentile of records that come largely from those visits.
  The `judgement` label can stand (the owner chose it). The text should say that no literature source gives the figure,
  that link first read it as the 95th percentile of bull trout and Dolly Varden record gradients, and that those
  records include the tuning's visits. A changed note moves the register's md5 pin, so the page is then generated again.
  The issue's gate text also says no source gives 13.49 %, so the coordinator may want the owner to see this.
  - **Rule:** code-check.md "One fact derived twice" ; code-check.md "Verification that reads its own output"

No other issues found.
