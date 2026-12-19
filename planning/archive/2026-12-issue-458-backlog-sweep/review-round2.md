# Code-check round 2: branch diff (#458 backlog pass)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14), `|` rows skipped. No heading under "Rules that stand alone", Security or "Spreadsheets and PDFs" names a tool or shape this diff uses, so none was read beyond the index.
- code-check-r.md: no heading read (0 apply); the diff adds no R code.
- code-check-shell.md: no heading read (0 apply); the diff adds no shell code. The resume block in `progress.md` is a pasted command list and was judged against the repo's public discipline.
- code-check-spatial.md: no heading read (0 apply); nothing spatial in the diff.

Checks run, read-only (every `tick` on a copy in the scratchpad; the tracked file's md5 was the same before and after):

- `backlog_moves.sh list`: no WARN. Every table row in the file has the same field count as its header (143 rows, 7 cells each). Lanes are consistent: AD is new and used only by move 55; moves 59 and 60 share R with 27; 57 shares W with 53; 56 shares Y; 58 shares Q.
- `tick` on a copy for each of the 15 open moves: each prints a clean `TICKED`. Batch numbers match their `### <n>.` sections and Order rows: 55→74, 56→76, 57→77, 58→78, 59→79, 60→75. The umbrellas are #465 and #466 in the Moves rows, Order rows 74 and 75, and the carry lines.
- `lanes`: no UNKNOWN. The new pairs are the 13 the report named plus `CLASH 8 44: research/tuning · UNORDERED`, which round 1 added. `research/tuning` was also added to the existing ordered pair 8/49. `next` names #312. `prwaits` prints nothing.
- `unplaced` over findings.md's `## Frozen set` (80): only #458, which is exempt. Of the 86 open issues today, the 7 outside the frozen set are #459 and #462–#464 (left for the next pass) and #465–#467 (filed by this pass).
- Every path on the new and changed Touches lines exists on `origin/main` or is marked "a new". The exception is `vignettes/tuning-outcomes.Rmd` and `.bib`, which are on PR #457's head (accepted). PR #457's head still merges into this branch cleanly (`git merge-tree`).
- Facts checked against `origin/main` and GitHub, all held:
  - data rows 1027 and 1036 (as read by `read.csv`, so file line N+1);
  - the eight CO `degree_days` rows (664–667 `none`, 1122/1127/1128/1134 `qual`);
  - 34 WCT rearing rows (25 temperature, 5 velocity, 3 degree_days, 1 instream_flow);
  - `research/coho_incubation.md` line 229, `research/thermal_requirements.md` line 70 and `research/coho_rearing.md` line 248, including "not held";
  - no research file names Pess et al. 2002;
  - `0335` lines 164–165 and what each rerun script writes;
  - `vignette_bib.R` writes four bibliographies on main and five on PR #457;
  - the bibliographies' `link` versions (0.78.2 against 0.78.1);
  - `.knw_report_outcomes()` at line 795 and `checks_away` at line 840 on PR #457;
  - `stamp_paths` holds `"R"`, and `git log -1 origin/main -- R/` is c1701755;
  - #448's percentages and its wet issue (open);
  - cred's open reader issue;
  - #431 closed, done by PR #460;
  - #465, #466 and #467 bodies against the plan's drafts;
  - #459, #461 (move 51's PR), #462, #463 and #464.
- `uv run --script data-raw/public_sweep.py tree`: only `project_repo` hits on `progress.md`, all the branch's own name or its `../knowledge-458` worktree name, which are false positives. A grep of every added line for hosts, home paths, ports, credentials and private repos finds nothing.

## Findings

- **[severity: fragile]** planning/active/findings.md:176–259 (the "Draft" section), with findings.md:70–86 (the "Lanes" block). The Draft says it is "the additions the build writes into `planning/backlog.md`, verbatim", but round 1's fixes changed the file and left the Draft as it was. Three passages still differ:
  - Batch 74's prose (findings.md:245, :257) and Order row 74 (findings.md:215) still carry the two claims round 1 found false: Brett 1952 and Konecki et al. 1995 "held without a file", and "No open move edits the evidence table".
  - Batch 75's prose lacks the renumbering sentence.
  - Batch 46's Touches (findings.md:229–233) lacks `research/tuning/`. The Lanes block lacks the 8/44 clash and the `research/tuning` on 8/49.

  findings.md:41–42 now says the opposite of findings.md:245 on the same works, so the file contradicts itself. A session that reads the archived findings for move 55 (its premises, the coho works, the evidence-table clash) gets the pre-fix wording. This is a leftover of round 1's fixes, which corrected the premise line and task_plan.md but not the Draft. One line under `## Draft` naming the four places round 1 changed the file, or the Draft brought to the file, closes it.
  - **Rule:** none

- **[severity: fragile]** planning/backlog.md:1058 (batch 46's Touches, `research/tuning/` added by round 1). This makes a new pair, `CLASH 8 44: research/tuning · UNORDERED`, that the owner-approved report did not name. `/backlog-sweep` step 7 says such a clash means "the file differs from the draft it read, so make the file match the draft, or show the owner the new pair before writing it". The pair is recorded only in task_plan.md's Lanes list ("new with code-check round 1"). progress.md's Phase 3 line ("lanes unchanged from the report") was true when written and no longer describes the file. No `waits on` changes, and move 44 is waiting anyway, so no ordering is wrong. The open step is that the new pair goes before the owner, for example as a line in the PR body beside the 13 the report named. This is a consequence of round 1's batch 46 fix.
  - **Rule:** none

No parse break, no wrong umbrella, batch or row number, no issue left unplaced, and no private repo, host, port, credential, home path or client identifier in the added text.

index, diff and changed files read from file
