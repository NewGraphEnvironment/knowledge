# Plan review for #462

Blockers raised: 0
Owner forks: 0

Run 2026-12-19 by a read-only Plan agent at a09e5268, on the drafted plan. Each finding was probed before it was folded.

1. **Ordering, folded.** Committing the register and block before the page leaves a commit whose page tests fail, and the
   generator needs no commit: its only git check is that declared sources are tracked (`R/tuning_report.R:367-370`).
   Phase 1 is now one commit of three files.
2. **Gap, folded.** `research/grayling_habitat.md` gives 3.49 % and 4 m as link's at 17-18, 67, 119, 205 and 229. Confirmed
   by search; added to Phase 2.
3. **Gap, folded.** `research/habitat_literature.md` 48, 67, 120-121 and 132-133 are false of link now. Confirmed; added.
4. **Gap, folded.** `research/grayling_rearing_tuned.md` 15-16 and 26 say what link's `default` is "today". Confirmed; a
   one-clause edit added.
5. **Gap, filed as #464.** Every generated page says nothing on it is applied in link (`R/tuning_report.R:541`). Confirmed;
   left out of this work, since it changes `R/` and all three pages.
6. **Acceptance, folded.** A search for "propos" finds none of finding 2 or 4. A second search over the old values is in
   Validation.
7. **Acceptance, folded.** A scratch csv never reaches the tests. The in-memory check was run: exactly three problems at
   0.106.0 (0.0349, 4, 0.28), none at 0.107.0.
8. **Acceptance, folded.** No workflow names `LINK_REPO`, so CI skips the link checks. The command and a zero skip count are
   in Phase 3.
9. **Assumption, folded.** The new sentence's width claim is tied to the version the row names. `default`'s method file is
   by width for all 188 groups at v0.107.0 and v0.112.3.
10. **Gap, folded.** The placeholder and expectation text are given in Phase 1.
11. **Ordering, folded.** `NEWS.md` opens at the released 0.16.0 and #457 adds the development heading too; `NEWS.md` and
    `research/README.md` joined the overlap note.
12. **Scope, folded.** The three rows of `research/README.md` are named.
13. **Scope, declined with a line.** "Proposed start" in two scripts describes dated runs and stays.
14. **Acceptance, folded.** The expected diffs are in Phase 1; `,proposed,` occurs on exactly three lines.

## Files the plan names

inst/method/baselines.csv
research/tuning/blocks/chinook_rearing.yml
research/tuning/chinook_rearing.md
research/grayling_habitat.md
research/grayling_rearing_tuned.md
research/habitat_literature.md
research/baseline_anchoring.md
research/README.md
data-raw/tuning_reports.R
R/tuning_report.R
R/baselines_register.R
tests/testthat/test-baselines-register.R
tests/testthat/test-tuning-report.R
NEWS.md
