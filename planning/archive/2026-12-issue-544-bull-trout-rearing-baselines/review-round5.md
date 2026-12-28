# Review round 5 (#544): what `9cff1448` changed, and every copy of the facts on `link`'s held-out test

## Checklist read
- `code-check-python.md`: in full.
- `code-check.md`: the prose of the 14 H3s under "Mechanisms" (table rows skipped, lines cut at 900 characters) and "Documentation Staleness"; the other H3s not read.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no section read; this population holds no R, shell or spatial code.
- index, diff and changed files read from file.

## Findings

- **[severity: bug]** research/habitat_literature.md:227 — "link's test shares about four in ten of its bull trout records with those visits". "Those visits" are, one sentence earlier, the ones "the tuning scores". The share with visits the tuning scores is about one in ten (9 %), not four in ten. Four in ten is the share that match any FDIS visit, scored or not. Round 4 proposed this wording and its fix took it over, so this is a defect inside a fix.
  - Evidence, from the published evidence (`data/fdis/derived_minimal/`), bull trout records in the test's eight groups:

    | bull trout records of the eight groups | n | share |
    |---|---|---|
    | all (`bcfishobs_fdis_match.csv`) | 3,069 | |
    | matched to an FDIS visit (`match` `one` or `many`) | 1,251 | 41 % |
    | on a visit in the placed visit table (`visits_link.csv`) | 1,019 | 33 % |
    | on a bull trout accessible visit on a stream edge | 501 | 16 % |
    | on a visit the bull trout rearing tuning scored | 276 | 9 % |

  - "Scored" is the package's own population code, `.tune_base()` and `.tune_population()` with `knw_tune_run()`'s constants, then the 76 groups of `data/thresholds_groups.csv`. Control: before the group screen it returns 11,805 visits, 1,282 with bull trout, in 123 groups, which is `data/tune/BT_rear_summary.csv` exactly. Most of the drop is visits with no usable fished area, off a stream edge, or behind a barrier. CLRH is not among the scored groups.
  - By place instead of record: 1,955 locations, 817 on an FDIS visit, 209 (11 %) on a scored one.
  - Read as #28's use-curve visits instead (accessible, on a stream edge, with fished area), the share is about 15 %, so no reading of "those visits" gives four in ten.
  - Why it matters: it is a published number, wrong by a factor of four, and it is the reason given for keeping `link`'s test out of the baseline's sources. It makes the test look far less independent of the tuning than it is.
  - Fix: "About four in ten of the bull trout records in that test's groups come from the same FDIS export, and about one in ten from a visit the tuning scores, so it is reported here and is not a source of the baseline." No other tracked copy but planning/active/review-round4.md, which is a record. The link draft's two links name `9cff1448`, whose research file holds the sentence, so re-point them after the fix.
  - **Rule:** code-check.md "A proxy is not the property"

Nothing else found. The ratios, counts, bar and pooling are right in every copy, and no other sentence of "Bull trout rearing's baselines" contradicts another.

## Enumeration

Ratios recomputed from `link` v0.117.1 `data-raw/logs/habitat_score_284/bands.csv` (role `held_out`, `obs_stage` and `stage` `any`, direction `added`), as pooled locations per km over the core's:

| step | found, expected, ratio: eight groups | found, expected, ratio: without BABL and BABR |
|---|---|---|
| 10.49 to 12.49 % | 46, 76.2, 0.604 | 37, 75.6, 0.489 |
| 12.49 to 13.49 % | 21, 29.4, 0.713 | 12, 30.2, 0.397 |
| 13.49 to 14.49 % | 8, 24.8, 0.322 | 6, 26.9, 0.223 |

The eight-group row equals `verdict.csv`.

### inst/method/baselines.csv, row 14 (BT rear gradient)
1. The test is `link`'s, held out, in BC: ok, `habitat_scoring.md` step 5, eight groups outside the 55 of the calibration.
2. "on bull trout and Dolly Varden records together": ok, `stamp_score.txt` "pooled (BT<-DV)".
3. "took the steps from 10.49 to 13.49 % and not the one to 14.49 %": ok, `verdict.csv` take, take, keep (n < 10); refuse on the other floor.
4. Placed under "toward a lower limit": ok, for the step not taken; the steps taken are stated beside it.

### research/habitat_literature.md
5. Table, gradient cell, the two species together, step 13.49 to 14.49 % not taken: ok, as 2 and 3.
6. "eight groups held out from its calibration": ok, ELKR, BULL, UARL, REVL, CLRH, LILL, BABL, BABR.
7. "counts bull trout and Dolly Varden records together, at any life stage": ok, "All stages count".
8. "0.60 to 0.71 of their rate in link's rearing habitat": ok, 0.604 and 0.713 over the core, which is `default`'s rearing.
9. "above the test's bar of 0.5": ok, rule `density_ratio >= 0.5`.
10. "8 records where about 25 were expected": ok, 8 and 24.8.
11. "Two of the groups are on the Babine": ok, BABL and BABR.
12. "the records are nearly all Dolly Varden": ok. The published evidence holds 1 and 31 bull trout records there, against 105 and 263 core locations in the test; `link`'s `species_pooling.md` puts every Skeena group at 72 to 100 % Dolly Varden from 1995 on.
13. "without them the first two steps read 0.49 and 0.40, under the bar": ok, 0.489 and 0.397.
14. "recomputed here from link's `bands.csv`": ok, reproduced.
15. "for the two species together it supports going past 10.49 % and stops short of 15 %": ok; the highest step tried was 14.49 %.
16. "for bull trout alone it does not settle either": ok; the six other groups are pooled too, and the text does not call them bull trout alone.
17. "shares about four in ten of its bull trout records with those visits": **finding**.
18. "it is reported here and is not a source of the baseline": ok, the register's `source` cell names rows 95, 190 and 1312 only.

### The whole section, read top to bottom for contradiction
19. Lines 160 to 174, what link holds and the table: consistent with lines 176 to 205.
20. Lines 176 to 181, 10 % reading, Isaak's cut, "about 2 %" above it: consistent with "about 95 % at 12 % or less" in the table.
21. Lines 183 to 187, papers that disagree, the Northwest Territories curve: consistent with the table cell.
22. Lines 197 to 199, why 15 %, what the owner weighed, and that the curve and `link`'s test were read after: consistent with task_plan.md's "Open decisions".
23. Lines 201 to 221, size and the retune: consistent with the table and the draft's retune paragraph.
24. Lines 223 to 228, "Where our own records caught bull trout is left out of the case": consistent now that `link`'s test is named beside it, but for 17.
25. Lines 230 to 234, rows 1311 to 1332 new: 22 rows, as NEWS.md says.

### research/tuning/bull_trout_rearing.md
26. The register's md5 pin: ok, `test-tuning-report.R` 228 expectations, 0 failed; `test-baselines-register.R` 50, 0 failed. The page makes no statement on `link`'s test.

### planning/active/link_proposal_draft.md
27. "eight groups not used to set the number": ok, as 6.
28. Records "counted together, turned up ... at 0.60 to 0.71 of the core rate, so both steps were taken": ok.
29. "The step from 13.49 to 14.49 % was not: 8 records where about 25": ok.
30. Without the Babine groups, 0.49 and 0.40 under 0.5, from the committed `bands.csv`: ok; the file is in the tag.
31. "stops short of 15 %, and for bull trout alone it does not settle whether to go past 10.49 %": ok.
32. The two links at `9cff1448`: ok, on the remote branch and equal to HEAD's files; stale with the fix to 17.

### planning/active/findings.md
33. Round 3's bullet, "8 records", "Corrected in round 4: it counts bull trout and Dolly Varden together": ok.
34. "An enumeration of 114 statements ... two findings, both in round 3's text on `link`'s test": ok, review-round4.md.
35. The Babine groups named, "nearly all Dolly Varden": ok, as 12.
36. 0.49 and 0.40 against 0.5, all eight 0.60 and 0.71, and the filter named (held out, any stage, added): ok, reproduced with it.
37. "For bull trout alone it settles neither 10.49 nor 13.49 %": ok.

### planning/active/task_plan.md
38. The test "on bull trout and Dolly Varden together takes 13.49 % and not 14.49 %": ok.
39. "both are in the register, the write-up and the final report": ok for the register and the write-up; the final report is not in the repo and was not checked.

### Other copies
40. NEWS.md, CLAUDE.md, research/baseline_anchoring.md, research/tuning/blocks/bull_trout_rearing.yml: searched for the test, its steps, its ratios and its two species; none states it.
41. research/habitat_weights.md lines 26 to 29: names `link`#284 step 5 and that sightings taper rather than stop; ok, the test's own core taper and bands, no species claim changed by this branch.
42. research/field_gradient.md line 67: names 13.49 % as `link`'s tuned variant only; ok.

Total: 42 statements, 1 finding (17), with 32 to re-point after its fix.
