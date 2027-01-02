# Plan review, #573, 2027-01-02

Blockers raised: 2
Owner forks: 0
Second review blockers: 2
Second review owner forks: 0

## First review: findings and verdicts

1. **Blocker: the planned cut removed the result that counts against clearing cutthroat's limit.** Confirmed against
   `research/large_rivers.md`, "What that says of the limit" (39 visits in 4 groups caught none). Folded: Phase 2 keeps it
   and why it is not read as speaking against.
2. **Blocker: some numbers are in no log or table, and the plan said to fix or drop them.** Confirmed: neither
   `20261230` log prints steelhead at 3 of 32 places (it is in
   `planning/archive/2026-12-issue-301-large-river-flow-limits/review-round5.md`), the 10 fish on the Duncan side channel
   or the split of the salvage records by pond. Folded: they stay, the trace says where each was read, the PR names them.
3. **Acceptance: a token check cannot see a swapped or moved number.** Folded: the trace is by claim, every removed claim
   is accounted for, fallen token counts are listed, and the code check reads the old file beside the new.
4. **Gap: cutthroat's cell, bullet and the limit column were left to the builder.** Folded under "Decided at the gate".
5. **Gap: `link` repeats more of the file than the Elk sentence.** Confirmed in `review_tiles_v1.yaml` and
   `research/habitat_baselines.md` at v0.130.0. Folded as a list of what must survive.
6. **Assumption: "pass `SCHEMA=`" is not true for every script.** Confirmed by `git grep`. Folded into Phase 3.
7. **Gap: the word budget did not fit.** Folded: configs stated once, duplicates in "Limits" named, aims yield to content.
8. **Acceptance: the quote gate passes when quotes are deleted.** Folded: 14 quotes, or each removal named.
9. **Ordering: the issue bodies were written before the wording was final.** Folded: they follow the code check.
10. **Scope: two statements on the other three limits were in neither list.** #301's "Until 2026-12-28" paragraph folded
    into its edit. `research/review_grades.md` declined: its sentence is a dated account of the review set, which the tuned
    build draws, and it is listed under "Left as they are".

## Second review: a fresh reader of the amended plan

1. **Blocker: the new cutthroat cell said the reverse under its header.** Confirmed against the table's header. Folded:
   the cell is given exactly, and "speaking against clearing it" is written out.
2. **Blocker: "Limits" could not reach its aim without losing caveats, and the trace saw only claims with numbers.**
   Confirmed by a count per paragraph (the items said nowhere else hold 393 words). Folded: every claim is traced, the aims
   are reset, and what may go if the file is still too long is ruled.
3. **Gap: #558's last paragraph is not the stale one.** Confirmed. Folded: each paragraph is named by its opening words and
   what it must say.
4. **Gap: the builds passage as planned was partly wrong and incomplete.** Confirmed (`minimal_network_check.R`, lines
   169-171; `0310`'s `PARENT_MINIMAL`). Folded.
5. **Acceptance: nothing proved that no line still states a limit as standing.** Folded: a grep and a read of each line.
6. **Acceptance: the trace could be filled in without opening a source.** Folded: each number carries the place and value
   read.
7. **Gap: the `**Issues:**` line would stay out of date.** Folded.

## Files the plan names

research/large_rivers.md
research/README.md
CLAUDE.md
data-raw/large_river_use.R
data-raw/large_river_records.R
data/large_river_use.csv
data/literature_evidence.csv
scripts/logs/habitat/20261230_large_river_use.txt
scripts/logs/habitat/20261230_large_river_records.txt
scripts/0280-literature-verify.R
scripts/0298-ch-rule-compare.R
scripts/0300-link-settle-wait.R
scripts/0310-evidence-build.R
scripts/0320-tune-run.R
scripts/0322-tune-grad-extend.R
scripts/0330-compare.R
R/parent_read.R
data-raw/minimal_network_check.R
data-raw/database_receipts.R
data-raw/README.md
research/chinook_stream_size.md
research/review_grades.md
NEWS.md
