# Plan review for #530 (Plan agent, 2026-12-27)

Blockers raised: 2
Owner forks: 0

## Findings and verdicts

- **B1, the seen-fish instruction would cut sentences with no other home (Blocker). Folded.** Probed:
  `scripts/0250-fiss-evidence.R`'s header gives only "blank where every fish was seen" for `n_caught`, not the four
  meanings. Only the list of the three ways is now deleted; the sentences that stay are named.
- **B2, the caught-against-not-caught instruction was vague and the statement is stale (Blocker). Folded.**
  Probed in `scripts/logs/habitat/20261103_site_gradient_check.txt`: its evidence md5s are the ones
  `data/thresholds.csv` names now, and on the minimal network the gap stays (CH 4.1 against 5.9 %, CO 19.1 against
  26.9 %, GR 2.2 against 14.7 %). The plan now gives the revised sentence.
- **G1, the negative-gradient pointer loses the clamp (Gap). Folded.** `R/tune_curve.R` clamps with `pmax(.., 0)`
  and the script header does not say so. 55 is the full network's count; the 2026-11-03 log gives 24.
- **G2, "what the log's first line does not say" is the wrong test (Gap). Folded** as the text to keep.
- **G3, every figure after the table is the full network's too (Gap). Folded** as one lead sentence.
- **Found while probing G3, not raised by the review: the at-limit limits are superseded.** The section's CH 11 %,
  BT rearing 30 % and BT spawning 13 % are the run published until 2026-11-13; `data/thresholds.csv` now holds CH
  9 %, BT rearing 10.49 % and BT spawning 25 %. Nothing is re-measured: the lead sentence says which limits.
- **G4, the fresh-load shortening drops two statements (Gap). Folded:** both stay.
- **G5, 1425 is the subject of the 13 and 12 visits and a condition of the probe table (Gap). Folded.**
- **G6, citers by file name missed (Gap). Folded** into Phase 1.
- **O1, move the dates before the fold, and say which (Ordering). Folded** as Phase 2's first step.
- **A1, "Checked 2026-11-01" sits over a 2026-12-23 upload (Assumption). Folded.**
- **A2, the repeated-surveys section cites a log without three of its figures (Assumption). Folded.** Probed:
  `scripts/logs/fdis/20261017_03_fdis_load.log` reads 3 habitat values carried; `_05` reads 5, 3 and 78.
- **A3, the effort-sentinel count (Assumption). Folded.** Probed: the load logs read
  `sites_effort_sentinel 88`; the file says 91 sites.
- **A4, the class logs cited are the pre-#403 read (Assumption). Folded:** the 2026-12-15 logs.
- **C1, the 2,750 target is not reachable with the named deletions (Acceptance). Folded in part.** The aim is now
  at most 2,850 with a ceiling of 2,950, more cuts are named, and the plan says what gives: wording, never a
  finding.
- **C2, name the length check by its command (Acceptance). Declined:** this note is published, and the check is a
  script outside this repo. The plan says where to find it in words.
- **Scope:** no findings.

## Files the plan names

research/fdis_export.md
research/README.md
CLAUDE.md
data/thresholds.csv
data/fdis_README.md
inst/method/settings.csv
scripts/0230-fdis-load.R
scripts/0240-fdis-evidence.R
scripts/0250-fiss-evidence.R
scripts/README.md
data-raw/site_gradient_check.R
data-raw/fdis_split_hauls.R
data-raw/fdis_age_codes.R
R/fiss_visits.R
R/fiss_nfc.R
R/tune_curve.R
R/grade.R
research/habitat_thresholds_tuned.md
research/discharge_resolution.md
research/field_gradient.md
research/minimal_network_tuning.md
research/chinook_stream_size.md
research/bt_spawning.md
scripts/logs/habitat/20261030_site_gradient_check.txt
scripts/logs/habitat/20261103_site_gradient_check.txt
scripts/logs/fdis/20261017_05_fdis_load.log
scripts/logs/fdis/20261215_workbook_bcfishobs_class-2.txt
scripts/logs/fdis/20261215_workbook_bcfishobs_class-bcfishobs_20261208-2.txt
