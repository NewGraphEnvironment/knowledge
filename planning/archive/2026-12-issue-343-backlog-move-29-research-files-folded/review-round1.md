# Code-check round 1: #343 branch (three research folds, check count, logs)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (tables and evidence blocks skipped). Under "Rules that
  stand alone", none had to be read in full for a prose diff; their index lines were read. Security and Spreadsheets
  were index only.
- code-check-r.md: index lines only. "Moving prose into a code chunk hides it from tools that scan the document" and
  "A `data-raw/` script must load the source tree" were judged against the diff from their index lines, and neither
  applies: the only R change is a count literal. The other headings name tools the diff does not use (about 115).
- code-check-shell.md and code-check-spatial.md: index only. No heading names a tool or pattern in this diff (about 75
  and 100 headings).

Index, diff and changed files read from file.

## Findings

- **[severity: bug]** research/fdis_export.md:284-285: the Specification says the check ran "on evidence `1bd35829
  009698d7 99f499bb` (the build `data/thresholds.csv` names)". That is false today. `data/thresholds.csv`
  `evidence_md5` is `c746c582…;6a2e28f1…;2e0f0f41…`, the minimal network's evidence, and it already was at 054036c4.
  `1bd35829` is #92's build: `data/archive_index.csv:34` ties it to run `20261017_004619-3f4c713b`, and the 2026-10-30
  log's first line names it. The fold rewrote this parenthetical, dropping `knowledge/fdis/v3`, and kept the stale
  clause. The file's header says the tracked tables were re-read on 2026-12-05, so a reader takes the clause as
  current. The fix is to name the build by what it was (#92's published evidence on 2026-10-30), not by what
  `thresholds.csv` names now.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: bug]** research/habitat_thresholds_tuned.md:63-65: "Where a region runs to the ladder's top (30 %), the
  data say a limit near `default`'s costs and not where the limit is." Before the fold this was said of #92's three
  keys (BT rearing, RB, WCT, with regions from 11 or 13 % to 30 %). Moved into the published run's readings, it
  becomes a claim over every region that reaches 30 %. On the published run five regions do (`data/thresholds.csv`
  `range_lo` to `range_hi` against `default_value`). Three of them contain `default`'s own limit:
  - BT rearing: 10.49 to 30 %, with `default` at 10.49 %. The pick is exactly `default`'s limit.
  - GR rearing: 3 to 30 %, with `default` at 3.49 %.
  - WCT rearing: 4 to 30 %, with `default` at 8.49 %.

  For those three the data do not say a limit near `default`'s costs. Only BT spawning and CH fit the sentence.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/habitat_thresholds_tuned.md:267-268: "Against #65's centreline walk the correction is a
  median 31.8 m (largest 599 m)." The pre-fold text said "positive on 67 % of found starts, median 31.8 m". The log
  (`scripts/logs/habitat/20261022_walk_bank_check.txt:16`) and its CSV show what that means:
  - 31.8 m is the median over the 1,656 of 2,460 found starts with `bank_m > 0`.
  - Over all 2,460 found starts the median is 16.9 m (`20261022_walk_bank_check.csv`, `status == "found"`).

  With the condition dropped, the sentence overstates the typical correction by about 2×.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/habitat_thresholds_tuned.md:268-269: "A distance of 0 still occurs on river-polygon lines
  and at the bank (BT rearing 53,897 km, CH 51,257 on #73's grades)". The pre-fold text gave these as the km
  *within 1 m* of the bank, and the km "at exactly 0" as 31,109 (BT rearing) and 30,027 (CH). The fold dropped "within
  1 m", so the larger figures now read as the km at distance 0.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/habitat_thresholds_tuned.md:270-271: "so graded km under a width rule (GR, BT spawning)
  sum measured first-order streams only." Shortening reversed the meaning. fwapg models width wherever
  `stream_order > 1`, so a width rule grades every higher-order stream plus the measured first-order ones. The
  sentence now says only measured first-order streams are summed. The pre-fold wording was "sums measured streams
  only", that is, it leaves out unmeasured first-order streams.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/habitat_thresholds_tuned.md:225 and 233-247: two of the earlier runs' numbers cite
  tracked files that no longer hold them.
  - "**Where the km move** (#92's run; `change.csv`)" gives 61,172 of 69,699 km and similar figures. Today
    `data/compare/change.csv` holds the published run's rows (`tuned_rule` `mad>=0.35|g<=0.1049|none` for BT rearing).
  - The floodplain table cites `data/compare/floodplain.csv` for an RB rearing row, but that file has no RB rows: the
    #145 promotion removed them.

  The pre-fold file warned that these paths "held those runs' tables when they were written and hold this run's
  now". The fold dropped the warning, and line 10-11 now says the tables in `data/tune/` and `data/compare/` are the
  published run's own. A reader following either citation finds other numbers, or none. Cite git history (the #92
  commit) or say the files have since been overwritten.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/fdis_export.md:86-87: "and under 2 % of the common non-salmonids". The source is
  `scripts/logs/fdis/20261204_fdis_age_size_check.txt`, section "the eight species counted most". It measures five
  species under 2 %: mountain whitefish (0.6 %), threespine stickleback, sculpins (CC), longnose dace and redside
  shiner. The pre-fold text named those five.
  - Mountain whitefish is a salmonid, so the new phrase drops it.
  - The phrase now speaks for every common non-salmonid. The log measures no others (suckers, for example, which
    line 81 says carry most of the ages 9 to 25).

  Name the five, or say "the other common species counted".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/habitat_thresholds_tuned.md:9: the published run's sources are given as
  "`20261103_tune_run-20261103_0838-*.txt` and its `-grad_fwa` sensitivity". The sensitivity logs are
  `20261113_tune_run-20261103_0838-p20261113165056-…-grad_fwa.txt` and `…p20261113165117-…-grad_fwa.txt`, dated
  2026-11-13, so the glob does not match them and no path in the line resolves to them. The pre-fold line named
  `20261113_tune_run-20261103_0838-*-grad_fwa.txt` explicitly.
  - **Rule:** none

- **[severity: fragile]** research/habitat_thresholds_tuned.md:169-170: "29 % of them FDIS's own for the species link
  models (64,735 of 225,153)". The count was measured over "the twelve species codes link models" on #92's build. In
  present tense it now reads as link's current set: `default` models nine species and pauses KO and RB (CLAUDE.md).
  So the figure's population changed when it was shortened. Keep "the twelve species codes link modelled then", or
  date it to #92's build.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

### Checked and found to hold

- Every published-run figure in habitat_thresholds_tuned.md's first section matches the tracked tables:
  - the picks, regions, `default` behind in SEs, the 1.96 picks and the seeds (`data/tune/*_summary.csv`,
    `data/thresholds.csv`);
  - nested selection and the grade gate (`honest_dev_*`, `dev_curve`, `null_heldout_curve`);
  - the km, which match the pre-fold minimal-network table;
  - the checks table (`data/compare/checks.csv`).
- The "How the picks moved" table matches the pre-fold #92 and #145 tables.
- bayesian_alignment.md:
  - The verdict columns are unchanged from 054036c4.
  - The 19 anchors pass the check. Its committed logs read PASS: 17 quotes in the file, 5 in the article.
  - The figures hold: 66 of 111, 45 of 111, the gate margins 3.4 and 16.2, and the #145 margins.
- fdis_export.md: the rewritten counts (passes, ages, repeat surveys, placement, site span, gradient) match the
  pre-fold text.
- External citers of headings still resolve: CLAUDE.md and `scripts/0230` cite "Placement",
  `discharge_resolution.md` cites "The site span", and `chinook_rearing_tuned.md` cites "At 1.96 SE" and "Limits".
- No host, home path or client identifier was added. The fold removed one consultancy name.
