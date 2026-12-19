## Checklist read

- code-check.md: "A guard's scope, escape hatches, and remedies" under `## Mechanisms`, in full (no table rows).
- index, diff and changed files read from file

## Clean

No finding in N105, N106, N107 or N109. Each says what the original said, each figure checked matches its source, and the sentences before and after still read correctly.

## Enumeration

- N105: holds. "of the comments" names what was searched again, and "their words" follows from it. A re-read of `scripts/logs/fdis/20261215_fiss_seen_candidates.csv` gives 104 distinct matched rows (108 form rows, identical ones counted once, as in the original), 6 by an observation method and 98 not. All 98 keys match the 98 lines of `data/fiss_seen_rows.csv` one for one. The date matches the log's.
- N106: holds, and the file is now named. `data/fiss_site_species.csv` has 233 blank `n_caught`: 144 with `n_estimated`, 88 with `n_seen`, and 1 visual-observation row (42639:283) with all three blank, so "(one row)" is true. "no count" is kept from the original. The code allows it (`scripts/0250`, the `n_caught` line), though no unit other than that one row and the estimates is in that state today. Not a finding.
- N107: holds. The `scripts/0250` header states how `n_seen` reads, and the roxygen in `R/fiss_nfc.R` states `fish_seen` and `nfc_source`, including that a reader taking `nfc` as absence drops the `fish_seen` sites. "then" still follows the blank-`n_caught` sentence.
- N109: holds. The cause is restored. `data/nfc.gpkg` went from 660 sites (at `0adb0f64`) to 678, none removed. The 18 new sites all have `fish_seen` TRUE and `any_caught` FALSE (12 `nfc_source` "seen", 6 "submitted"), which agrees with `scripts/logs/fdis/20261215_fiss_seen.txt`. It follows the "Seen fish never reach the evidence" sentence cleanly.
