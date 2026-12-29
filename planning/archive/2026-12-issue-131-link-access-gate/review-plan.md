# Plan review for #131 (2026-12-28), before the baseline

Blockers raised: 1
Owner forks: 0

One read-only reviewer, against the issue, the code and `link` at the published build's commit and its newest release. Each
finding was checked before it was folded; "checked" says how.

1. **Blocker, the records table the build counted was not among Phase 2's inputs, and the two-way check could not see it.**
   Folded. Checked: 226 of 6,777 cutthroat records are in groups the build did not admit, and 14 records are newer than
   the evidence. Phase 2 now makes that table and holds the records on their own.
2. **Gap, the lift table has no rule name before link 0.93.0.** Folded. Checked by tag: absent at 0.92.0, there at 0.93.0.
3. **Gap, the "another visit" rule depended on the visit's own catch.** Folded: own records are found by collection id and
   date. Recounted: 2,978 visits and 1,121 catches for cutthroat under both rules, so decision 1 was reworded.
4. **Gap, a barrier with no evidence row read as open.** Folded as `no_evidence`; instead of returning every barrier
   downstream, the reader returns a count of the unlifted ones, which carries the same information in fewer rows.
5. **Gap, the gate also leaves out visits that count today.** Folded. Checked: 11 for cutthroat, one with a catch.
6. **Gap, the slope table pooled groups.** Folded, with a fourth reading. Checked: 16 let-in visits above 20 %, 13 with
   fish, 10 in KOTL; 2 below barriers.
7. **Gap, the score cache.** Folded; read against the code.
8. **Gap, three line numbers move, not one.** Folded. Checked by grep: 299, 300 and 316.
9. **Gap, decision 1 was written for the builder.** Folded: reworded. Decision 2 lost one phrase.
10. **Acceptance, only seven keys have published counts.** Folded. Checked against every summary.
11. **Acceptance, the control can also be held to the rescored nested check.** Folded. Checked in the log.
12. **Acceptance, two tests missing.** Folded.
13. **Ordering, the reading rule came after the tables it governs.** Folded: it opens Phase 2.
14. **Assumption, rounding, control and exclusions.** Folded into Phase 2's inputs. The exclusions point is harmless there.
15. **Assumption, a habitat row counts as independent.** Kept, with a count reported.
16. **Scope, whether #131 closes.** Folded: it closes with this pull request once the follow-up issue exists.

Sound as written, by the reviewer's reading and not re-checked here: stacked barriers, thresholds above 1, `in_range` and
`blocked`, and no test or pin broken by Phase 1.

## Files the plan names

R/tune_run.R
R/tune_score.R
R/link_barrier_dnstr.R
R/bcfishobs_match.R
R/build_record.R
scripts/0310-evidence-build.R
scripts/0320-tune-run.R
data-raw/chinook_window_tune.R
data-raw/bayesian_alignment_check.R
research/bayesian_alignment.md
research/westslope_cutthroat_rearing_tuned.md
research/README.md
inst/method/settings.csv
data/tune/WCT_rear_tune.csv
data/tune/WCT_rear_summary.csv
scripts/logs/habitat/20261220_tune_score_nested_check-after.txt
_pkgdown.yml
NEWS.md
CLAUDE.md
tests/testthat/test-tune_run.R
