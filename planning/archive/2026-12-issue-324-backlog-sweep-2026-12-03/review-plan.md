# Plan review — Backlog sweep 2026-12-03 (#324)

Blockers raised: 0
Owner forks: 0

A Plan agent, read-only, 2026-12-03 (spawned 00:53 UTC). It checked the plan against #324, the six placed issues and
their comments, the umbrellas they touch, `planning/backlog.md`, `umbrella.sh`'s grammar and the research files. Each
finding below was probed before it was folded or declined. Its one write was a `git fetch` of #276's branch (objects and
`FETCH_HEAD` only).

## Findings and verdicts

1. **Gap: #322 touches more than the plan said.** #322 also edits `CLAUDE.md` and `data-raw/site_gradient_check.R`, and
   `research/fdis_export.md` sits in batch 27's Touches (move 18) as well as move 20's. Probed: `planning/backlog.md:446`
   and #322's body (2 `CLAUDE.md` mentions). **Folded:** backlog edit 5, the gradient track lines and top-three item 3.
2. **Ordering: #320, not #322, can start now.** #322 waits on move 20, while #320's files are held by no open move.
   **Folded:** top three item 3 is #320, and the track line reads "#320 next … then #322".
3. **Gap: #70's members table is unreadable by `umbrella.sh`.** `members` prints `?` rows and `next` answers
   `TOFILE 1` (reproduced). The reviewer offered it as the owner's choice. **Decided in the plan as mechanism:** the table
   is rewritten member-first, waits put in the tool's grammar and each piece kept except where `findings.md`'s shape
   adds to it (corrected at code-check round 3: "every piece kept word for word" was not what the shape drafted), so a
   seventh body is drafted (`UMBRELLAS=7`). #132's same shape is noted and not touched.
4. **Assumption: the #276 premise was stale.** Its branch tip 0ddd7fb6 holds `research/parameter_sets.md`, the
   parameter-set tables and scripts, and its planning archive. Reproduced with `git log` and `git ls-tree` (11 paths).
   **Folded:** the premise is corrected, and "Also noticed" names #276 as finished, still `in-flight`, with no PR open (wrong: PR #325 had opened at 00:59 UTC; corrected at code-check round 2).
5. **Assumption: #323 after #281.** **Declined, kept after #281.** #139's table has no `waits on` column, so a #323 row
   ahead of #280 would be offered before #276 lands. **Folded:** the bcfishpass terms side note becomes a clause in
   #323's row and the baselines track line.
6. **Acceptance: top-three item 2 was inaccurate.** Move 18 frees with move 22, and `next` names move 18 first.
   **Folded:** item 2 reworded, and move 18's `fdis/v3` timing added to "Also noticed".
7. **Gap in the build phases.** **Folded:** Phase 2 drafts the umbrella bodies from the live bodies and diffs them, and
   a `LEAK` stops the build for the owner. Validation checks `umbrella.sh` on #139 and #70.
8. **Gap: body 4 should name the files that cite `field_gradient.md`.** **Folded:** `inst/NOTICE.md`,
   `research/README.md` and `research/fdis_export.md` are now in its second Do item.
9. **Scope: stale clause in the publish track line.** The clause says batch 18's pass tables join v3 at #219's upload.
   **Folded:** edit 4 drops it (batch 18 is done, and #219's body already counts the pass tables).

Checks that found nothing:

- #315's Touches (`vignettes/tuning-stream-splits.Rmd` alone is right: the bundle already carries the `link` version,
  run and token).
- #318 changes no tracked file.
- No issue is closable, #219 included.
- Every research-body claim holds.
- The placed count is 81 of 81.
- Each backlog edit's old text occurs once, and every row width is right.
- The public-repo text is clean.

## Files the plan names

```
planning/backlog.md
planning/active/findings.md
planning/active/task_plan.md
vignettes/tuning-stream-splits.Rmd
data-raw/vignette_cut_points.R
data-raw/sample_site_gradient_check.R
data-raw/site_gradient_check.R
research/field_gradient.md
research/fdis_export.md
research/habitat_literature.md
research/bt_spawning.md
research/habitat_weights.md
research/ip_models.md
data/literature_evidence.csv
data/ip_model_registry.csv
data/bt_spawn_evidence.csv
data/tune/CH_spawn_summary.csv
```
