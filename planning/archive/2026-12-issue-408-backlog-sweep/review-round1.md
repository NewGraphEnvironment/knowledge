# Code-check round 1 of #408's backlog pass (2026-12-12)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms` (table rows skipped). Of `## Rules that stand alone`, `## Security` and `## Spreadsheets and PDFs`, none read: no heading there names a tool, shape or pattern this text-only diff uses (19 headings not read).
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read. The diff holds no R, shell or spatial code; every index heading in them names a tool or pattern the diff does not use.

## Clean

No issues found.

What was checked, each against its source:

- #407's premise. At e7e26f67, `DOC_RE` (`scripts/0153-reports-to-zotero.py:78`) lists `xls` before `xlsx` with a lazy `[^"']+?` and no terminator, so a `.xlsx` href matches as `.xls`. `sort_reports()` puts a report with one parent that holds a stored file in `filed`, and the main loop (lines 546 to 575) walks only `new` and `refile`. Now line 79 ends the match at `(?=\s*["'])`. The `**Verified:**` paragraph, batch 64's prose, task_plan.md and findings.md all say this correctly.
- PR #409 merged on 2026-12-12 at 15:37:18Z and closes only #399, which closed one second later. Its body says it attaches nothing to a filed report and names the backfill and the `.xlsm` of report 49120 as #407's. `data-raw/ecocat_links_check.py` is on `main`.
- #348's comment of 2026-12-11: batch 46's prose, its Order-row gate and move 8's state cell restate it faithfully. That covers the join by `linear_feature_id`, no link bundle yet reading wet's discharge with the main-stem fill on the minimal network, `default`'s table (`cw`) against `default_tuned`'s (`mad`), and the blended build merged but not uploaded, moving the pick at 10,656 segments. wet's minimal-network issue did close on 2026-12-11. wet's blended-build issue and link's bundle issue are open.
- #412's body, checked against `data/literature_evidence.csv` (parsed with `csv`, data row N = index N): 1,304 data rows, 429 with `variable` `instream_flow`, `depth` or `velocity`, and 38 of them after data row 1070, in rows 1146 to 1304. Of those 38, 33 are GR (17 depth, 16 velocity, rows 1185 to 1304, from 12 `citation_key`s) and 5 are FISH `instream_flow` (rows 1146 to 1150, from `ministryofforests2022Environmentalflow` and `iacarella_etal2025Geospatialindicators`).
- More of #412's body. GR's only `instream_flow` rows (996 to 1000) sit inside the file's `none` rows 992 to 1006. The header names rows 687 to 1070, seven earlier rows and the 2026-10-11 gate log. It gives the collection 40 items, and `data/flow_members.csv` holds 26 data rows. `research_check.sh` reports `flow_requirements.md` at 2,226 words, `FLAG age`, verified 2026-10-09. The other four flagged files match the carry text.
- Parser, run on a copy with `BACKLOG_ROOT` set. `list` reads move 45 as `open`, waiting on `42`, with model `sonnet`. Moves 36 and 28 read `35, 40, 42, 45` and `…, 40, 42, 45`. Every Moves row has 7 cells and every Order row 7. `lanes`, compared with the file at 362d9062, adds exactly `CLASH 28 45` and `CLASH 36 45` (`0153`) and no `UNKNOWN`. `unplaced` over findings.md's frozen set of 87 prints only #408.
- The draft against what landed: the draft's changes to e7e26f67's file, diffed with the landed changes to 362d9062's file, differ only in the planned ways. Those are #412 named, #399's closing clause, and "(on move 42's branch until it merges)" dropped. `backlog_draft.md` was removed in d6edf68f, and the branch is pushed.
- The waits in task_plan.md: move 28's fifteen, and the waits named in "Ranked top three" (moves 25 to 28, 44 and 8 on 13; 43 and 8 on 38) match the table.

## Notes (not findings)

- **Main moved after the pass commit.** PR #410 (move 13, #232) merged at 2026-12-13 02:22:56Z, about two minutes after d6edf68f. It closed #232 and #211, and `origin/main` has not yet ticked move 13 in `planning/backlog.md`. The pass was measured before then, so its text is right as written, and like #411 these closings fall to the next pass. Merge `origin/main` before `/gh-pr-push` (feature-workflow, "Re-read origin before you open the PR"). The tick `/gh-pr-merge` makes for #410 touches row 13 and batch 20's checkbox, which do not overlap this branch's hunks.
- **A private repository is named.** `planning/active/findings.md` (the line on other repos reading `0153`) names a private repository by its bare name. This matches existing tracked precedent: two `data-raw/` scripts and `CLAUDE.md` name it the same way. `public_sweep.py` flags only `owner/name` or `name#N` forms, so it is not flagged here.

index, diff and changed files read from file
