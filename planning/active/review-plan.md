# Plan review for #431 (Plan agent, 2026-12-18)

Blockers raised: 0
Owner forks: 1

The reviewer raised 0 Blockers and 3 forks; two forks were mechanism and were decided in the plan, one is under
`## Open decisions`.

## Findings and verdicts

- **Cut budget (Gap, probed).** The reviewer's own count agrees with `research_check.sh`: 3,713 words; the issue's
  3,316 predates #405's seen-fish material. Per-section budgets are in the plan. Tightening alone reaches 3,000;
  2,850 would delete findings, so the target is 2,900. Folded.
- **Verified line and the age check (Gap, probed).** The check reads the first ISO date after `**Verified:**`
  (2026-12-05 today). Putting the fold date first would claim a re-read that did not happen. Decided: order real
  reads newest first, state the fold re-measured nothing. Folded.
- **Produced-by shortening (Gap).** "A number never without its producer": keep each producer in the section that
  holds the number, header carries the families. Folded.
- **`public_sweep.py` takes a mode, not a file (Gap, probed: `sys.argv[1]`).** Phase 4 runs `tree`. Folded.
- **Consolidation drops the qualifier a heading carried (Gap).** Added the per-figure date read. Folded.
- **Citers (probed by grep).** By heading: `CLAUDE.md` ("Placement"), `scripts/0230-fdis-load.R` ("Placement"),
  `research/habitat_thresholds_tuned.md` ("Placement"), `research/discharge_resolution.md` ("The site span"). By
  figure: 19,349 and 1,799; 94 of the 95 groups; 45 of 68; 0.678, 16,279, 2.2 points; 1,431; the Known defects
  table; `data/fdis_README.md`'s URL. All named in Phase 2 and Phase 3. Folded.
- **Pins (probed).** Nothing pins the text or md5 of the file: the receipts' `fdis_export` entry is the sha256 of
  `MANIFEST.md5`, and `test-tuning-report.R` reads only `research/tuning/`. Phase 4's assumption holds.
- **Guard soundness (Gap).** A set diff misses a number kept beside the wrong claim, numbers written as words, and
  duplicates; needs multiset counts, en-dash and minus tokenising, hex ids, and a repo grep for each removed
  token. Folded into Phase 1, with a manual read of each cut paragraph in Phase 2.
- **Moving prose into tables (Scope).** Made a stated non-goal. Folded.
- **README row (Scope).** One line, stale today. Folded.
- **Fork 1, where the seen-fish mechanism lives.** Mechanism; decided (keep measurements, point to `CLAUDE.md` and
  `R/fiss_nfc.R`, where `n_seen` is stated, probed).
- **Fork 2, the Verified line.** Mechanism; decided as above.
- **Fork 3, superseded blocks.** Deleting measured figures leaves the file: put under `## Open decisions`.

## Files the plan names

research/fdis_export.md
research/README.md
CLAUDE.md
scripts/0230-fdis-load.R
scripts/README.md
research/discharge_resolution.md
research/habitat_thresholds_tuned.md
research/field_gradient.md
research/bt_spawning.md
data/fdis_README.md
inst/method/settings.csv
