# Code-check round 1: branch 476-backlog-sweep-2026-12-21

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings), skipping table rows and evidence blocks; none of `## Rules that stand alone`, Security or Spreadsheets (no heading there names a tool or shape this diff uses).
- code-check-shell.md, code-check-r.md, code-check-spatial.md: no heading read in full. The diff is Markdown plus one Python script, and the index lines name no R, shell or spatial tool or shape it uses. The headings skipped are every heading in those three files.
- index, diff and changed files read from file.

## What was run (read-only)

- `backlog_moves.sh list | next | free | lanes | unplaced` on `planning/backlog.md`: every Moves row parses at seven cells (moves 61 to 64 open, 65 `waiting`, 49's waits gain 65); no `WARN` on stderr; `next` names a free move; `lanes` prints the six planned new clash pairs (44–65, 49–65 ordered, 59–65, 60–65, 55–61, 60–61) and no `UNKNOWN`; `unplaced` is empty.
- Order rows 46 and 80 to 83 have the same cell count as their neighbours. Umbrellas match across the Moves table, the Order table and the carry lines (61 #489, 62 #490, 63 #474, 64 #463, 65 #491). `gh issue view` 489, 490 and 491: open, titles and bodies agree with the file.
- Each backticked Touches path in batches 46, 80, 81, 82 and 83 exists, except the two marked "a new" under `R/` and `tests/testthat/`.
- Facts checked at HEAD: `QUOTED_DEFAULT` (line 76) lacks `research/thermal_requirements.md` and now includes `research/segment_low_flow.md`; `pdf_items` at line 180 counts by `storageHash` alone; `pdftotext` takes `-layout` only for table rows (line 246); `research/fdis_export.md` line 56 still reads 2–8; `research_check.sh` reads `flow_requirements.md` at 3,026 words (FLAG) and `fdis_export.md` at 2,980 (OK); `.lm.fit(tol = 1e-11)` at `R/tune_score.R` 373 and `zero` at 406; `R/tuning_report.R` 541; three `proposed` rows in `inst/method/baselines.csv`; PR #469 open, and among the generated pages it edits only `research/tuning/chinook_rearing.md`; `scripts/0335-promote.R` reruns `data-raw/vignette_chinook.R`; #4 (a #463 hit) is in batch 17, under open move 11; `default_minimal_mad` is on link's main.
- `python3 -I data-raw/public_sweep.py tree` on the branch and on a detached worktree of `origin/main`; `commits` on the branch.

## Findings

- **[severity: fragile]** planning/backlog.md:1852 — Batch 81's text, which the pass wrote, says "though move 58's plan reads the flow needs (#448)". Move 58 merged in PR #481, which the same build recorded under `## Closed and transferred`, so the clause describes a plan that no longer exists. It also leaves out the dependency that is live now: `research/segment_low_flow.md` (lines 135–136, added by PR #481) points at `research/flow_requirements.md`'s percent-of-MAD needs. Move 62's session, which consolidates `flow_requirements.md`, could go looking for a parked move-58 plan and could cut or reword those statements without updating the file that cites them. This is the stale-58 class the brief asked about. Suggested fix: point the clause at `research/segment_low_flow.md`'s reference instead of move 58's plan.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** planning/active/progress.md:13, :17 — The `### Resume` block names the checkout by a home-relative path. On this branch `data-raw/public_sweep.py tree` exits 1 with two `local_path` hits on these lines; on `origin/main` it exits 0. The sweep's own header says `planning/active/` is held to the local-path class. The hits go away when `/planning-archive` moves the file into `planning/archive/`, which the sweep exempts, and 55 archived files carry the same pattern. So nothing is published beyond what the archive already holds, but the repo's public check fails until the archive step runs. The remaining sweep hits (six `project_repo` hits in progress.md, plus merge commit 6676840f in `commits` mode) are the branch-name false positive #463 describes, not a leak.
  - **Rule:** none (the repo's CLAUDE.md, "One discipline: everything here is public")

No other issue found. The file parses, its waits and states read as intended, its umbrella numbers agree, its paths exist, and the measured claims hold at HEAD.

planning/active/review-round1.md
