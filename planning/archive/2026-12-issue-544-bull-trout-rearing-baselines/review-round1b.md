# Review round 1b (#544): prose, register, tests, additions file, planning

## Checklist read
- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under "Mechanisms" (table rows skipped), "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it"; the other headings not read.
- `code-check-r.md`: "testthat counts an uncaught error under `error`, not `failed`", "Read-back shape must match write-back shape", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "Tests that silently do not run"; the other headings not read.
- `code-check-shell.md`, `code-check-spatial.md`: no section read; the diff holds no shell script and no spatial code.
- index, diff and changed files read from file.

## Findings

- **[severity: bug]** research/habitat_weights.md:87-89 — "Two studies read later (#544) fit presence and absence on reach gradient: Rich et al. 2003 ... and D'Angelo and Muhlfeld 2011 ... Both find bull trout less often on steeper reaches." The count is wrong and the ones left out are the null results. Three more studies read in the same pass did the same fit and found no effect of gradient:
  - Rieman and McIntyre 1995: logistic regression at the reach scale on width and gradient; "Gradient was not significant in any of the analyses at the reach scale" (row 1318's note says the same).
  - Dunham and Rieman 1999: logistic regression over 72 reaches; "Occurrence of bull trout in stream reaches was not related to stream gradient" (row 1316's quote).
  - Mochnacz 2021: occupancy model with gradient as a candidate; "Contrary to my predictions, stream gradient and vegetation were not in the top model" (row 1327's note).

  So a reader of the "use curve in the literature?" answer is told the later evidence all points one way, where it splits two against three. `research/habitat_literature.md`'s own "Gradient" paragraph reports the Boise null, so the two files now disagree. The same wording is in the notes of evidence rows 486 ("two studies this search did not read fit presence and absence on reach gradient (data rows 1313 and 1325)") and 482 ("Fitted effects of reach gradient on BT occurrence are data rows 1313 ... and 1325"); fix all three together. An edit to rows 482 and 486 touches no pinned md5 (the page pins rows 95, 98, 105, 107, 124 and 190).
  - Evidence read: text of both PDFs, the Mochnacz thesis chapter 4, rows 1313, 1316, 1318, 1325, 1327.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: bug]** NEWS.md:3 — "its 1.5 m width and 0.021 m³/s mean annual discharge stay as placeholders, since no source gives a limit for either". For width that is false as written. The evidence table holds limits: rows 105, 1317 and 1319 (`bound` min, 2 m wetted), row 1322 ("generally limited to stream reaches of >2 m width") and row 107 (1 m wetted), and `research/habitat_literature.md` says "'< 2 m wetted' is the lower limit in two independent lines". The register row and the `link` draft both carry the qualifier that makes it true, "as link measures width" (its modelled channel, not the wetted stream); NEWS dropped it, and NEWS is the copy that ships.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/habitat_literature.md, "Bull trout rearing's baselines", **Size** paragraph — "The width sources measure the wetted stream in summer" and "The sightings at 1.5 m say bull trout use channels that narrow". Neither holds over its members. The table just above cites row 1311 (Morice), whose unit is a channel width, not a wetted one, and the paragraph itself goes on to two bankfull rows (108, 474). Of the two 1.5 m sightings, only row 1311 is a channel; row 1320 is coded `m wetted`, so by the paragraph's own reasoning that channel was wider than 1.5 m. Say "the sources of the 2 m figure measure the wetted stream", and rest the channel claim on the Morice row alone.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/habitat_literature.md, **What it shows** — "It chooses only among the rules the records cannot tell apart (241 of them, all sized by MAD, with gradients from 10.49 % to 30 %)" introduces a table of two readings, but 241 is the minimal network's region only. #92's full network, the table's second row, has 161 (`scripts/logs/habitat/20261228_baseline_repick-BT_rear.txt`: "8385 rules, 161 in the region"), with gradients from 11 % to 30 % (read from `5500b94a:data/tune/BT_rear_tune.csv`). The later "Neither start is among the rules the records accept (link's is 224.9 behind, SE 77.4; the proposed one 236.9, SE 81.9)" has the same gap: those are the minimal network's figures (227.3 and 233.3 on #92's). `research/baseline_anchoring.md` names the network for the second; this file names it for neither.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** research/baseline_anchoring.md, "Bull trout rearing: a steeper start" — "What 15 % buys is a reason: when the start chooses, it chooses from the literature." The same paragraph says the start chooses two parts, size and gradient. Only the gradient is from the literature: the register calls the start's width and MAD `placeholder` with source `start`, and says no source gives either as link measures it. The sentence holds for the gradient part only.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/habitat_literature.md, **The rows checked** — "The 19 rows the plan named were read against their PDFs. Every quote stands." The 19 are 95 to 99, 102, 105-108, 122, 124, 190, 474, 482, 487, 1156, 1160 and 1163. Row 124 is a `none` row: it has no PDF and no quote, as the page block's own header comment says ("row 124 records a search that found no value and has no PDF"). So 18 were read against a PDF.
  - **Rule:** none

- **[severity: fragile]** research/flow_requirements.md:3-7 — the count was changed to "1,329 data rows", but the header still dates it: "the row counts and the gate log 2026-12-23". The table held 1,310 rows on that date and first held 1,329 on 2026-12-28. The 429 is unchanged and right. Date the total, or give it the 2026-12-28 date.
  - **Rule:** code-check.md "Documentation Staleness"

## Checked and right
- **Retune numbers:** every pick, distance and SE in `habitat_literature.md`, `baseline_anchoring.md`, NEWS and the `link` draft against the 2026-12-28 repick, anchoring, DEV and table-compare logs and `data/tune/BT_rear_tune.csv` (65.3/73.7, 30.6/42.3, 0.7, 0.6/9.9, 39.8/43.2, 224.9/77.4, 236.9/81.9; the 1.96 SE picks; 241 rules, all MAD, 10.49 to 30 %). Both starts pick the same rule on both readings. The register's md5 in the logs is the committed file's.
- **"Admits every stream the published rule does, and more":** follows from the two rules (lower MAD floor, higher gradient, no exception in either).
- **Counts:** 1,329 rows, 19 new, 3 new papers and 6 held sources, 17 species codes, CH 297, BT 202, CO 174, WCT 66, thermal 300, flow 429.
- **Register:** link v0.117.1 is the newest tag and holds 0.1049, 1.5 and 0.021; link's file describes 0.021 as the median MAD of segments within 0.1 m of 1.5 m; every row number cited in the three notes says what the note says.
- **Tests:** `test-baselines-register.R` (12), `test-tuning-report.R` (29), `test-literature.R`, `test-literature_verify.R`, `test-vignette-data.R`, `test-settings-register.R` and `test-checks-register.R` pass with no failure or error. The three new tests can fail: a doubled value differs from link's, a spawning or access row differs in stage and parameter, and the row count is a literal set.
- **`data/habitat_modelling_additions.csv`:** the 15 older rows are unchanged in every column; `override` is blank but for one row (`title`), which `scripts/0270` splits on `;` and takes from the row's own filled title. The live log created 3 and found 15.
- **Gate and store logs:** 1,329 evidence rows, 117 registry quotes and 703 research quotes all verified or `none`; the store went 520 to 523, none dropped.
- **Stale copies:** no 1,310 total and no BT 183 left; "holds no row" remains only on bull trout spawning's page, where it is true; Dunham and Chandler's other mentions agree. CLAUDE.md's sentence matches the register. The `|` in table code spans is escaped. NEWS sits under the development heading.
- **Private text:** no home path, host, login or credential added by the branch (home and temp paths, ssh, localhost searched).
- **Issues:** #139's member row, #491's note and #547 are there, as the plan's ticks say.
- **Not confirmed:** the plan ticks "`devtools::check()` clean"; `findings.md` and `progress.md` record the suite and the lint but no check run, and no log shows one.
