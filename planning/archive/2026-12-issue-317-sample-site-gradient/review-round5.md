# Code-check round 5: data-raw/sample_site_class_check.R, its log, research/field_gradient.md (#317)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped); "Documentation Staleness". The
  other 20-odd stand-alone, Security and Spreadsheet headings were not read (the diff uses none of their tools).
- code-check-r.md: "Inside a dplyr verb, a column named like a local variable wins", "`ifelse()` with an all-NA test
  returns a logical vector, whatever `yes` and `no` are", "`sort()` and `order()` collate by `LC_COLLATE`, so a
  canonical form is locale-dependent"; about 140 other headings not read.
- code-check-shell.md, code-check-spatial.md: no heading names a tool or shape this diff uses; 0 read.

## What was checked

- Reran the staged script from the repo root with only its output path pointed at the scratchpad: the log it writes
  matches the committed `scripts/logs/habitat/20261202_sample_site_class_check.txt` byte for byte except the clock
  minute. So the log is this script's output.
- link's `parameters_fresh.csv` and `parameters_habitat_thresholds.csv` at the published link commit 193cb8a have the
  md5s the log records (checked from a link checkout). The default limits and access gradients in the log match them.
- `access_<sp>` in the per-site table takes only 0, 1, 2 and NA, so `> 0` (accessible) and `== 0` (blocked) partition
  the non-NA sites. The filter columns `stream_branch`, `in_fdis` and `dated` are logical with no NA; main = 24,216,
  as in the gradient log's main block.
- The 100 m claim: link calls `fresh::frs_break_find()` from `.lnk_pipeline_prep_gradient()` with `classes` and no
  `distance`, and fresh documents `distance` (default 100) as "Upstream window in metres for gradient computation at
  each vertex", breaking at the entry of each section over a class. `research/access_gradients.md` says the same
  ("read over 100 m"). The claim holds.
- Every number in the new "What the disagreements do to the classes" bullet against the class log: rearing 12-25 %
  (BT 15.9, CH 12.0, CO 25.3, GR 22.8, ST 16.9), WCT 5.9, spawning 22.1-29.8 on default limits, BT spawn 2.5, km 54.3
  to 1,001.6, chinook 566/222, coho 736/531 and grayling 219/114 at 0.0549, access 8.1-16.5 % (918/5560 = 16.51 %),
  model-over-only above crew-over-only for all six species, crew-over-only let in 14.2-43.4 %. All hold except the two
  below.

## Findings

- **[severity: bug]** research/field_gradient.md:190 — "sorted by the model's own, the reverse (4 % and 84 %)": the
  log's "main, by the published gradient's step" block gives `model_higher_pct` 40.0 for the published reading's
  (0, 0.03] step (0.0 at (-Inf, 0], so 37.9 % over all sites at or under 3 %, recomputed from the per-site table). No
  row of that block reads 4 %; the nearest, 3.8, is the Atlas line's (-Inf, 0] row. The sentence should read 40 %
  (or 38 % if it means sites at 0 too). With 40 % the "reverse" still holds in direction (73 → 40, 18 → 84).
  Related, smaller: line 189's "73 % of sites up to 3 %" is the crew's (0, 0.03] step (72.9); the wording "up to
  3 %" takes in the 426 sites at 0, and with them it is 73.9 %. Whichever bin is meant, both sides of the sentence
  should use the same one.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/field_gradient.md:220 (new bullet) — "Where only the model reads over the access
  gradient it blocks the segment at 97 % or more": the log's `model_over_only_blocked_pct` is 98.7, 99.7, 99.6,
  100.0, 99.3 and **96.9** (westslope cutthroat, 508 of 524 = 96.95 %). The quantifier fails for WCT; "97 % or
  more" needs to be "about 97 % or more" or "at 96.9 % (westslope cutthroat) or more".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/field_gradient.md:219 (new bullet) — "(325 against 218 for grayling, the widest
  gap)": by count the widest gap between `model_over_only` and `crew_over_only` is bull trout's (933 against 781, a
  gap of 152; grayling's is 107, coho's 142, westslope cutthroat's 130). Grayling's is widest only as a ratio (1.49
  against bull trout's 1.19). "Gap" reads as a difference, so the sentence says something the log does not unless
  it says "the widest ratio" or names bull trout.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/field_gradient.md:45 and :69 (not in the diff, contradicted by it) — the corrected
  sample-site bullet now says a share sorted by one reading cannot show "which reading flattens the steep ground",
  but the PSCIS section of the same file still states "It pulls toward the middle" (line 69) from exactly that kind
  of share (sorted by the crew's slope: 96 % at 0, 72 % up to 3 %, 15 % above 30 %), and its summary (line 45) says
  "the model pulls toward the middle". `research/fdis_export.md:341` and `:375` restate it for #121's FDIS sites. The
  file now argues both ways about the same statistic.
  - **Rule:** code-check.md "Documentation Staleness"

No bug found in the script itself: it computes what its header and the Classes spec bullet say, and it reproduces
its committed log.

index, diff and changed files read from file
