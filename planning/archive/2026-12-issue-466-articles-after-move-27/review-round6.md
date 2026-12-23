# Review round 6: the merge of origin/main (v0.19.0) into the branch

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (all fourteen, table rows and evidence blocks skipped). Under `## Rules that stand alone`, `## Security` and `## Spreadsheets and PDFs` I read none: the diff is one hand-resolved NEWS.md conflict, and no heading there names a tool, shape or pattern it uses.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: none of their headings name a tool, shape or pattern this diff uses (no R, shell or spatial code changed in the resolution), so I read no section of them. `code-check-shell.md`'s `git diff a..b` (two-dot against three-dot) applies to how the comparisons below were made, and I used each form for the question it answers.

Index, diff and changed files read from file.

## What was checked

All checks ran against a fresh `git fetch`, with `origin/main` = `41428abe`, the merge's second parent, and merge base `62142dcb` (the same base from `dd6f9493`).

1. **NEWS.md.** From `# knowledge 0.19.0` to the end of the file, HEAD's NEWS.md is byte-identical to origin/main's (`command cmp` of the two tails). origin/main's file opens directly with `# knowledge 0.19.0`. HEAD adds exactly five lines above it: `# knowledge (development version)`, a blank line, the #455 bullet, the #454 bullet and a blank line. `git diff origin/main HEAD -- NEWS.md` matches the branch's own delta `git diff <base> dd6f9493 -- NEWS.md` line for line. The file has one development heading, it sits above 0.19.0, and neither branch bullet sits under a released version. There are no conflict markers left, and the file ends in a newline.
2. **DESCRIPTION and CITATION.cff.** Both equal origin/main (`git diff --quiet`), so the branch changes no version and the auto-update of CITATION.cff survived the merge.
3. **Every other file.** The set of files that differ between origin/main and HEAD is the same 34-file set as the branch's own delta from the merge base (`command cmp` of the two name lists). For each of those files except NEWS.md, the patch `origin/main..HEAD` equals the patch `<base>..dd6f9493` once the `index` and `@@` lines are dropped, CLAUDE.md included. Each file outside that set equals origin/main, so none of main's 28 changed files (#448's script, data, research, NOTICE, scripts/README, 0280, the backlog tick and its archive) was lost or altered.
4. **Interop, following "A fix lands in one of two callers that share a harness" (the merge paragraph).** I grepped main's added lines for the invariants the branch changes: `.knw_report_outcomes()`, `method.rds`'s `outcomes`, `checks.csv`, `research/tuning/`, the outcomes article, `vignette_bib`, and evidence rows 1305 and 1306. No added line uses one. Main does not touch `data/literature_evidence.csv`, so rows 1305 and 1306 keep their numbers. None of main's 28 changed paths is named in `research/tuning/*.md`, `vignettes/*.Rmd`, `tests/testthat/*.R`, `data-raw/vignette_method.R` or `R/tuning_report.R`, so no pin the branch's pages or bundles carry moves with main's change. Main's `scripts/0280-literature-verify.R` change adds `research/segment_low_flow.md` to `QUOTED_DEFAULT`. That is disjoint from the branch, whose committed `20261220_literature_verify*` logs predate it, and logs are records, not pins.
5. **CLAUDE.md.** The branch's two edits (the `checks.csv` paragraph and the outcomes article's bullet) and main's two #448 edits (the `segment_low_flow_*` tables and `data/flow_window/`) are in different paragraphs, and the merged file holds all four.

## Clean

No issues found.
