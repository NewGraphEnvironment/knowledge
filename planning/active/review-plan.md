# Plan review: backlog sweep 2027-01-02 (#580)

Blockers raised: 0
Owner forks: 0

One round, 2027-01-02, by a fresh reviewer over the plan, the draft, the issues and the code. Each finding was probed before it was
folded. The reviewer did not open a database, so the absent `discharge.wet_load` rests on the planner's own read.

| finding | verdict |
|---|---|
| **Gap 1.** Scripts that read the parent table refuse the published pair under either name | confirmed (`R/parent_read.R:60`); said in batch 46 |
| **Gap 2.** The full build's plain name is fixed in code too, and the `SCHEMA=` defaults are plain names | confirmed; said in batch 46, with a search that finds both |
| **Gap 3.** The instructions file gives the published builds by their old names | confirmed (`CLAUDE.md:878`); move 84 corrects it |
| **Assumption 4.** "Only after the promotion" decides how long the dated builds are kept | reworded: the owner has already decided the condition, the plan says when it can first be met and asks `link` for nothing |
| **Assumption 5.** The next builds are held, and the two made have faults | half confirmed: the faults are real and now named; the hold was lifted later the same day, by `link`'s own decisions |
| **Gap 6.** `default`'s other three limits act in the bundles that size by flow | confirmed from both bundles' configs; folded into batch 103 |
| **Gap 7.** More places call 40 m³/s the limit | confirmed: one more passage, one printed label and a second script; folded, and the script joins Touches |
| **Gap 8.** #574's body names a machine | confirmed; the body edit takes it out |
| **Assumption 9.** 10.0.7 is the version of the first measurement only | confirmed; reworded, and the move records the version |
| **Scope 10.** What happens if the stored-file rule has changed | confirmed: three scripts act on it; a change is filed as its own issue |
| **Gap 11.** The receipt declarations and the archived search store are missing from batch 104 | confirmed; both added |
| **Ordering 12.** The body block runs again after review fixes | confirmed; added to Phase 2 |
| **Plain language 13.** Four unclear phrases | all four reworded |

## Files the plan names

planning/backlog.md
research/large_rivers.md
research/run_archive.md
research/zotero_database.md
research/README.md
CLAUDE.md
data-raw/large_river_use.R
data-raw/large_river_records.R
data-raw/zotero_copy_check.R
data-raw/minimal_network_check.R
data-raw/chinook_window_tune.R
data/archive_index.csv
R/archive.R
R/grade_receipt.R
R/evidence_receipt.R
R/parent_read.R
R/zot_check_files.R
R/literature_verify.R
scripts/0150-store.R
scripts/0270-habitat-collection-build.py
scripts/0280-literature-verify.R
scripts/0298-ch-rule-compare.R
scripts/0336-archive.R
