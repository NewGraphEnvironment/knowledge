## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows and evidence blocks skipped) and
  "Documentation Staleness"; the other headings under "Rules that stand alone", Security and "Spreadsheets and PDFs"
  were not read beyond the index.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: no full section read, index entries only (the diff's
  code changes are a vocabulary entry, comment and log strings, one test and YAML expectations).
- index and changed-files list read from file; the diff was read from a copy made by `git diff c08a00cf..HEAD` with
  `planning/` left out, and the planning files were read directly.

## What was verified

- link: `default`'s BT rearing gradient is 0.1049 before and 0.1349 at v0.128.0; the percentile origin (3,988 and
  2,443 records, 0.131 and 0.125) in `research/habitat_thresholds.md`; the step-5 counts and verdicts in
  `research/habitat_scoring.md` and `verdict.csv`; `default` and `default_tuned` at v0.55.0 for the
  `habitat_weights.md` sentence.
- The repick table, distances, SEs and 1.96 SE picks against `20270101_baseline_repick-BT_rear.csv`.
- `test-baselines-register.R` (with `LINK_REPO`) and `test-tuning-report.R` on a scratch copy of HEAD: 0 failed, 0
  errors, 0 skips.
- Research-file length check: the three research files touched read OK (`habitat_literature.md` 2,973 prose words).
- `public_sweep.py tree` and `commits`: no hits in this repo's own text; no home paths or machine names in
  `planning/active/` or the branch's commit messages.

## Findings

- **[severity: fragile]** research/field_gradient.md:63-67 (a file this diff does not touch) — it still says "link's
  default limit ... rearing: 10.49 % for bull trout" and "for bull trout rearing also the 13.49 % of link's tuned
  variant". Since link 0.128.0 `default` holds 13.49 % and `default_tuned` 10.49 %, so read as current the two are
  swapped. The same sentence already dates grayling's figure ("its limit before link 0.107.0"). The diff gives the
  matching sentence in `research/habitat_weights.md` its build, but not this one. Fix: say both bull trout figures are
  those of the builds the script ran on (link 0.78.1).
  - **Rule:** code-check.md "Documentation Staleness" ; code-check.md "A fix lands in one of two callers that share a harness"

No other issues found in the diff.
