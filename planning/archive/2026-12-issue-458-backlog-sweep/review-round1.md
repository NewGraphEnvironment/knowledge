# Code-check round 1: branch diff (#458 backlog pass)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14), `|` rows skipped; no heading under "Rules that stand alone", Security or Spreadsheets and PDFs names a tool or shape this diff uses (none read beyond the index).
- code-check-r.md: no heading read; the diff adds no R code (0 of its headings apply).
- code-check-shell.md: no heading read; the diff adds no shell code (the resume block in `progress.md` is a pasted command list, judged against the repo's public discipline, not the shell rules).
- code-check-spatial.md: no heading read; nothing spatial in the diff.

Checks run (read-only; every `tick` on a copy under the scratchpad, `cmp` of the tracked file after: untouched):

- `backlog_moves.sh list`: 62 Moves rows, no WARN; every Moves row and every Order row 8 cells, as wide as its header.
- `tick` on a copy for each of the 15 open moves: each a clean `TICKED`, batch numbers matching their `### <n>.` sections (55→74, 56→76, 57→77, 58→78, 59→79, 60→75).
- `lanes`: no UNKNOWN, no REFUSE; every new path on the Touches lines exists on `origin/main` or is marked "a new", bar `vignettes/tuning-outcomes.Rmd` and `.bib`, which move 27's open PR #457 adds.
- `unplaced` over findings.md's `## Frozen set` (80): only #458 (exempt).
- Facts checked against `origin/main` and GitHub: data rows 1027, 664, 665, 1036 (file line N+1); the eight CO `degree_days` rows (4 `none`, 4 `qual`); 34 WCT rearing rows with no gradient, channel-width or discharge row; `0150` sets no `UV_CONSTRAINT`; `0220`'s stamp paths and the stamp commit (`c1701755`, the merge into #365's branch, whose diff against main touches no `knw_fiss_*` file); five committed `fiss_sites_*.gpkg`; PR #457's files and its "Relates to #1"; the Bayesian-practice bib's `link` 0.78.2; #448's percentages; #431 closed by PR #460; #465/#466/#467 bodies; #459, #462–#464 outside the frozen set; the 2026-12-19 answer in #458's body.
- `data-raw/public_sweep.py tree` and a grep of every added line for hosts, private repos, ports, credentials and home paths.

## Findings

- **[severity: bug]** planning/backlog.md:1654 (batch 74 prose), planning/backlog.md:425 (Order row 74, "why here") and the body of umbrella #465 ("No open move edits the evidence table, so this move waits on none") — the claim "no open move edits the evidence table" is false within this same pass: batch 75 (move 60), added here, lists `data/literature_evidence.csv` on its Touches line and appends a westslope cutthroat rearing row for #455, and `lanes` prints `CLASH 55 60: data/literature_evidence.csv · UNORDERED`. task_plan.md's "Lanes the pass makes" records that clash, but the file and the umbrella a move-55 session reads say the table is uncontested. It matters more than an ordinary shared file: both moves append rows, the research files and articles cite evidence by data row number, and whichever merges second must renumber its new row and every citation of it. The sentence should name move 60's appended row and say the second to merge renumbers, as batch 74 already does for move 51 on `research/thermal_requirements.md`.
  - **Rule:** none

- **[severity: bug]** planning/backlog.md:1643 (batch 74 prose) — "Brett 1952 and Konecki et al. 1995, which `research/coho_rearing.md` lists as held without a file" misstates the file: `research/coho_rearing.md` (origin/main, lines 246–249) lists Bisson et al. 1988, Beechie et al. 1994 and Bramblett et al. 2002 as "held without a file", and Brett 1952 and Konecki et al. 1995 as "not held"; #444 calls all three "Works not in the group library". A session reading the batch would look for existing Zotero items missing a PDF instead of works to add through `0270 --collection coho`.
  - **Rule:** none

- **[severity: fragile]** planning/backlog.md:1053–1058 (batch 46 Touches) with planning/backlog.md:224 (Verified: "batch 46's Touches names the files a promotion rewrites") — the narrowed line lists what `scripts/0335-promote.R` reruns itself but not `research/tuning/`, which a promotion also rewrites: `0335`'s header and the instructions file require `data-raw/tuning_reports.R` after a promotion because `test-tuning-report.R` fails until the committed pages equal a fresh run, and batch 46's own prose says the promotion "redraws the figures with the pages". Pre-existing (the old line lacked it too), but the pass now states the list as complete, and `lanes` reads `FREE 8 44` although move 44 (batch 63) edits across `research/tuning/`. The UNORDERED clashes with moves 49 and 60 are printed only through other files.
  - **Rule:** none

- **[severity: security]** planning/active/progress.md:15 and :19 (the parked resume block) — a local home-directory path (kind: `~`-anchored checkout path). The repo's instructions file holds `planning/` to no home paths from 2026-10-16, and `data-raw/public_sweep.py tree` reports both lines under its `local_path` class, which it applies to `planning/active/`. It is the `/planning-init park` template, and 55 archived progress files on main carry the same form (the archive is outside the sweep), so `/planning-archive` before the PR takes it out of the sweep's scope rather than out of the public tree; the branch is pushed with it now. The block's `project_repo` hits on the same file are the branch's own name, a false positive.
  - **Rule:** none

No parse break, no wrong umbrella or batch number, no issue left unplaced, and no private repo, host, port, credential or client identifier in the added text.

index, diff and changed files read from file
