# Plan review of #453, 2026-12-22

Blockers raised: 0
Owner forks: 1

One independent reader, read-only, on the draft plan, its issues and the code it names. Each finding with its verdict.

1. Assumption, the pinned code is not the code that made the dataset. **Held, folded.** The Skeena corrections are absent from the
   2026-03-03 commit and present in the one planning read; all three series are in the dataset. Pin moved.
2. Gap, site ids disagree with our published report. **Held, folded.** Probed by lab id: four differ, not the two the review
   listed, besides the relabelled pair. The lab id now identifies a row.
3. Assumption, "not public" was too strong. **Held, folded.** The published copy has the same 50 coho wells.
4. Gap, the lab's detection rule was misstated. **Folded.** The rule is read from the lab's PDF by the reviewer; the build reads it again.
5. Gap, no value for a rainbow test that was not run. **Held, folded.** 15 of 21 were run.
6. Gap, the public sweep skips the run logs. **Held, folded** as a search of its own and a printed base name only.
7. Gap, "changed" was undefined and DFO's edits would be laid on the Foundation. **Held, folded.** 1,442 created and 118 updated later.
8. Gap, the code's named corrections were not listed as a step. **Held, folded.** 17 places in the collation script.
9. Gap, 980 records of other species. **Held, folded** as a class.
10. Gap, pink populations carry two units. **Held, folded.** We count 844 of 1,214 with two; the review's 1,177 of 1,831 counts
    differently, so the build measures it.
11. Gap, the workbooks' facts belong under NOTICE's unsettled terms. **Held, folded.**
12. Ordering, the script's default evidence path does not exist in this checkout. **Held, folded.**
13. Scope, the split issue bundled two pieces. **Accepted.** Two issues now.
14. Acceptance, three checks tightened. **Folded**: the 12 columns, the test file, the distances.
15. Open decisions, the options left out what can be undone, and decision 3 left out the rainbow result. **Folded**: wording on all
    three, and the rainbow reading as a third option for the owner.

Declined: naming in the plan whether the lab has been asked for its controls. #289 says it has; the review read otherwise in a note
we could not find, so it goes in the report to the owner.

## Files the plan names

data-raw/coho_upper_fraser_records.R
data-raw/nuseds_dates_read.R
data-raw/nuseds_psf_compare.R
data-raw/public_sweep.py
data-raw/README.md
data/cu_du_decoder.csv
data/nuseds_psf_changes.csv
data/nuseds_README.md
data/nuseds_release.csv
R/nuseds_records.R
scripts/0280-literature-verify.R
scripts/0340-nuseds-build.R
scripts/README.md
scripts/logs/coho
scripts/logs/nuseds
research/coho_upper_fraser.md
research/nuseds_psf.md
research/README.md
inst/NOTICE.md
tests/testthat/test-nuseds.R
tests/testthat/test-nuseds-psf.R
CLAUDE.md
NEWS.md
