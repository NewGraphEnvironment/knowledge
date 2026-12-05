# Code-check round 2: #343 branch (three research folds, check count, logs)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms`, with tables and evidence blocks skipped. Under
  "Rules that stand alone", Security and "Spreadsheets and PDFs", the index lines only. None names a tool this prose
  diff uses; "Documentation Staleness" was judged from its index line.
- code-check-r.md: index lines only. The only R change is a count literal (`n_quotes`). "A `data-raw/` script must
  load the source tree" and "Moving prose into a code chunk hides it from tools that scan the document" were judged
  from their index lines, and neither applies. About 140 headings were not read, because they name tools this diff
  does not use.
- code-check-shell.md and code-check-spatial.md: index lines only. No heading names a tool or pattern in this diff
  (about 77 and 100 headings not read).

Index, diff and changed files read from file.

## Round 1's fixes

Seven of the nine hold against their sources:

- the evidence build `1bd35829` is #92's (`20261027_tune_run.txt`; the ledger names link 0.66.0);
- the bank correction is positive on 67 % of found starts with a median of 31.8 m (`20261022_walk_bank_check.txt`);
- "within 1 m" is restored;
- the width-rule sentence now matches CLAUDE.md;
- `floodplain.csv` holds the seven non-RB keys, with sums equal to the table's hectares, and #145's promotion removed
  RB's 69 rows (`91ae2f5d`);
- the five age species match the log;
- the `-grad_fwa` glob matches both 2026-11-13 logs;
- the twelve codes are dated to #92's build.

Two findings sit inside the fix's hunks (the last two below).

## Findings

- **[severity: bug]** research/habitat_thresholds_tuned.md:216: "#92's run (link 0.68.3's full network,
  `fresh_default_20261017`, …)". #92's network was built by link 0.66.0:
  - `scripts/logs/habitat/20261027_evidence_build_ledger.csv` has `run_link_version` and `link_version` 0.66.0;
  - CLAUDE.md says "#92's tune, are on link 0.66.0's build (`fresh_default_20261017`)";
  - `minimal_network_tuning.md:13,27` says the same.

  The pre-fold text named 0.68.3 only for the comparison's `configs/default` at `102762da`, read on that schema
  (`20261027_compare.txt` line 2: "the schema fresh_default_20261017's run is at a17e9177…"). The fold merged the
  config's version into the network's, so the build is misattributed. Inside round 1's fix: no.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression widening an attribution)

- **[severity: bug]** research/fdis_export.md:99: "Count rows within one class agree (1,977 of 2,123 fry-class char
  are age 0)." The pre-fold text said "char counted in the fry class *with a single-year age*". In
  `20261204_fdis_age_size_check.txt` §2b:
  - 2,123 is 1,977 + 135 + 11 + 0, the fry-class char with a single-year age;
  - all fry-class char counted on those rows total 5,112, with 2,875 of them carrying no code.

  Shortened, the sentence says 93 % of fry-class char are age 0, where the measured share of all of them is 39 %.
  Inside round 1's fix: no.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/fdis_export.md:161-162: "of the 10,889 codes the crosswalk knows, 4,045 name one 20k
  key and the rest two or more (388 name more than twenty)". The source is `scripts/logs/fdis/20261027_snap_candidate_check.txt:37-46`:
  - it counts the codes *on these visits* ("keys per code (codes on these visits)"), one per visit with a code;
  - 10,889 is the visits whose code `fwa_streams_20k_50k` knows.

  The pre-fold text scoped it ("most codes on these visits name several: in the probe's count … of the 10,889 the
  crosswalk knows"). Without that scope the figure reads as the size of the crosswalk's whole code set. Inside round
  1's fix: no.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/fdis_export.md:20-21 (In brief): "a crew's measured gradient agrees with link's
  segment gradient at rank 0.69". In present tense this reads as the published network. 0.69 was measured on #92's
  full network (2026-10-30, the log's evidence `1bd35829`). On link's minimal network, the published one since
  2026-11-13, the same check gives 0.678:
  - `minimal_network_tuning.md:197-198`;
  - `field_gradient.md:24`, which cites this file for the FDIS row at 0.678.

  The In brief is new text with no date. Name the build (#92's full network), or give 0.678 for the published
  network. Inside round 1's fix: no.
  - **Rule:** code-check.md "One fact derived twice" (one quantity carrying different populations across files)

- **[severity: bug]** research/bayesian_alignment.md:68-69: "the book warns such SEs understate uncertainty in small
  samples (p. 227)". "Such SEs" now points to the SE of a difference in the sentence before. The pre-fold text read
  "(p. 227, said of each score's SE)": the meaning audit had attached Rethinking's small-sample warning to each
  model's score, not to the difference. The fold dropped that qualifier, so the file now misreports what the book
  says. `se_formula`'s row (line 305) cites p. 227 for the difference, which makes the misreading likelier. Inside
  round 1's fix: no.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression dropping the condition)

- **[severity: fragile]** research/fdis_export.md:233-234: "of those on the visit's blue line, 81 % lie within 5 m of
  its point, 9 % below it, 6 % inside its span and 4 % above it." The pre-fold text split the last share:
  - "2 % above it";
  - "2 % above a point whose visit records no fished length".

  Half of the 4 % have no span to be above. Merged, they read as records beyond the fished span. Inside round 1's
  fix: no.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/habitat_thresholds_tuned.md:105: "The three that move off it move toward it: …
  bull trout rearing to `default`'s limit with a lower floor". BT rearing's 1-SE pick already holds `default`'s
  10.49 % limit (table line 95: `MAD ≥ 0.35, ≤ 10.49 %` → `MAD ≥ 0.1, ≤ 10.49 %`). Only the floor moves. The
  pre-fold text said BT rearing "keeps `default`'s limit with a lower floor". Inside round 1's fix: no.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/habitat_thresholds_tuned.md:63-65 (inside round 1's fix): "Where a region runs
  from well above `default`'s limit to the ladder's top (BT spawning 11–30 %, CH 7–30 %), the data say a limit near
  `default`'s costs". The keys named are now the right ones. But the file's own 1.96 SE table (lines 96-97, 103-106)
  undercuts the sentence for both:
  - BT spawning's 1.96 pick is `default` itself;
  - CH's 1.96 pick is `default`'s 5.49 % limit;
  - lines 103-104 say the stricter bar "cannot separate the rules there".

  So "the data say … costs" holds only at the one-SE convention, which line 85 calls "a rule of thumb, not a test".
  Qualify it as a one-SE reading.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/habitat_thresholds_tuned.md:10-11 (inside round 1's fix hunk): "the tables in
  `data/tune/` and `data/compare/` are its own". Line 233, as round 1 fixed it, now says `data/compare/floodplain.csv`
  holds #65's rows. Beside it, `data/tune/grad_ext/` and `data/compare/grad_ext/` are #67's (CLAUDE.md), and
  `data/tune/flow_window/` and `data/tune/parameter_sets/` are other analyses'. So the file contradicts itself about
  `floodplain.csv`. Narrow it to the run's own tables (summaries, tune, grades records, `compare`/`change`/`checks`).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

### Checked and found to hold

- bayesian_alignment.md:
  - The step, settings and unkeyed-choice tables match 054036c4 row for row once the `file:line` anchors are
    stripped.
  - Each of the 19 anchors now points at the code the row names: tune_run 316/319/290, tune_score
    262/230/207/217/429/416/273/240/457/464/187/173, tune_curve 139/104/114, grade 64.
  - The check's committed log (17 quotes, PASS) matches the file's line numbers.
  - 66 of 111, the gate margins 3.4 and 16.2, and 0.56 and 14.4 on #145's run hold.
- fdis_export.md: these match the pre-fold text and logs:
  - repeated surveys: 1,308 groups, 1,431 dropped (623/623/185), 94 of 95, 65 and 13, 5 pairs, 78/3/1;
  - placement: the class table, the limit table, 56 moved picks, the before/after table, 10,210 and 748, 13 and 12 at
    1425;
  - age figures: 25.1/7.0/74.9, 11.2→4.3, the single-age char table, 51 of 54, 646 and 4,667;
  - passes: 61,388, 73,567, 35,642, 25,279, 467, 885 and 161.
- habitat_thresholds_tuned.md:
  - the rearing km shares in "In plain words": four of six less, CO 2.6 % ≈ 3 %, BT spawning +65 %;
  - the five regions reaching 30 % against `default_value` in `data/thresholds.csv`;
  - #145's three picks outside #92's region, and "CO and WCT withheld on every run since".
- The `research_check.sh` word counts are 2,980, 2,495 and 2,886, each with 0 issue-headed sections, so all three are
  OK. `fdis_export.md` has only 20 words of room, so any fix there must stay word-neutral.
- Live citers of the folded files' headings resolve: "Placement", "The site span", "Limits", "At 1.96 SE", "The
  steps", "The settings" and the first results section.
- No host, home path, port or client identifier was added in research/, data-raw/ or the committed logs.

## Verdict

Five bugs and four fragile claims. Two of the fragile claims are inside round 1's fix.
