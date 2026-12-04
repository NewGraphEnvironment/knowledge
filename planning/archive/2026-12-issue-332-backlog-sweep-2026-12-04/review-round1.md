# Code-check round 1: backlog sweep 2026-12-04 (#332)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped); none of
  the 25 other H3s (no heading names a tool or shape this diff uses: it is Markdown read by a shell parser, with no
  code changed).
- `code-check-r.md`: 0 of 136 headings (no R in the diff).
- `code-check-shell.md`: 0 of 77 headings (the diff adds no shell; the parser was run, not changed).
- `code-check-spatial.md`: 0 of 101 headings (no spatial code).

## What was checked

- `backlog_moves.sh` `list`, `next`, `free`, `lanes`, `prwaits` on the branch's `planning/backlog.md`: no `REFUSE`, no
  `UNKNOWN`; `next` and `free` name #342 (move 31). Every one of the 34 `CLASH` pairs is ordered by a direct `waits on`
  edge (8/27, 13 against 23, 25-31, 23 against 25-31, 25 against 26-31, 26 against 27-31, 27 against 28, 29 and 32,
  29/30, 29/31, 29/32, 30/31); no cycle; every new wait (13, 23, 25, 26 on 29-31; 27 on 29, 32; 29 on 31; 30 on 29, 31;
  32 on 29) has a clash behind it.
- `tick` on a scratch copy for #342, #343, #344, #345: each finds its row and batch section.
- `unplaced` against the 83 open issues on GitHub: #332, #334, #337, #338, #339 only (the sweep's own issue and the four
  accepted as left for the next pass). The frozen set (84) minus today's open set is exactly the nine issues the file
  records as closed since the report; today's open set minus the frozen set is the four new issues and the four
  umbrellas.
- GitHub: #342 to #345 are open with the titles and move numbers the file gives, and their bodies agree with the
  batches, waits and gates in the file. PR #335 closes #278, #286; #336 closes #245, #270; #340 closes #14, #130, #290,
  #306; #341 closes #280: as `## Closed and transferred` records. #76 does not resolve. #301 carries
  `track:habitat-map`; #139's members order #280, #281, #323, #331; #301's order #276, #302, #303; #322 edits
  `research/fdis_export.md`, `research/field_gradient.md` and `CLAUDE.md`.
- `origin/main`: `inst/method/baselines.csv` exists (PR #341); PR #336 edited `research/fdis_export.md`, `_pkgdown.yml`
  and `NAMESPACE`; the pinned headings batch 42 names ("Placement (#91)", "The site span, …", "Limits", "The steps",
  "The settings", "Choices with no settings key") exist; `data-raw/bayesian_alignment_check.R:54` holds the `n_quotes`
  pin of 23; `tests/testthat/test-tune_repick.R:71` names the thresholds file's 1.96-SE table;
  `research/minimal_network_tuning.md:11` cites its first results section; `research/bull_trout_life_history.md:305`
  cites the habitat-literature heading; `research/README.md:15` still says CH and BT; `scripts/0310-evidence-build.R:453`
  calls `knw_bcfishobs_match()`; `data-raw/README.md` exists and `tests/testthat/test-bcfishobs_match.R` does not.

## Findings

- **[severity: fragile]** `planning/backlog.md:124-127` — the gradient-track sentence lists #322's clashes (its
  `research/fdis_export.md` with moves 29 and 32, its `CLAUDE.md` with every other open move) but then orders it only
  against move 29 ("move 29's gate settles whether #322 or #266's fold … goes first"). The text it replaces ended
  "so it follows move 20 and runs beside no open move"; that clause is gone, and nothing now orders #322 against move 32
  (batch 45, line 738 onward, and its umbrella #345 do not name #322) or against moves 13, 23 and 25 to 28. If move 29's
  gate puts #322 after the fold, #322 and move 32 both become startable when move 29 merges and both edit
  `research/fdis_export.md` (one adds a section, the other its workbook classes), which `lanes` cannot see because a
  track item is not a move. Either keep the old conclusion ("runs beside no open move") or say where #322 sits against
  move 32.
  - **Rule:** none

- **[severity: security]** `planning/active/progress.md:15` and `:19` — the resume block carries a home-directory path
  of the local checkout (kind: local path). The repo's `CLAUDE.md` ("One discipline") says `planning/` carries no home
  paths from 2026-10-16, and the #56 archive's `public_sweep.py` checks `planning/active/` for local paths with a
  pattern this line matches, so the sweep fails while the file sits in `planning/active/`. Every recent archive's
  `progress.md` carries the same line from the resume template, so the fix belongs in the template; for this PR, write
  the path relative to the repository (or by its name) before archiving.
  - **Rule:** none

- **[severity: security]** `planning/backlog.md:56` and `planning/active/findings.md:18`, `:149` — each names a private
  repository by name as the owner of the research-file check (kind: private repo name). `CLAUDE.md` forbids links to
  private repositories and the same file elsewhere writes "the skills repository" for it (line 119); `origin/main`'s
  `planning/backlog.md` already names it the same way twice (lines 29, 49), so this repeats a precedent rather than
  introducing the class. Write "the skills repository's research-file check" in the added lines if the precedent is not
  meant to stand.
  - **Rule:** none

No parser defect, missing or needless wait, wrong number, misplaced or double-placed issue, or umbrella-body
disagreement was found.

index, diff and changed files read from file
