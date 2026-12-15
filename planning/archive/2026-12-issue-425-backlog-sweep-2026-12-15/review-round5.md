# Code-check round 5 of #425: #432's edited body, and round 4's coverage

## Checklist read

- The checklist index (`index`): every heading of code-check-python.md, code-check-r.md, code-check-shell.md,
  code-check-spatial.md and code-check.md. This round reviews one issue body and a coverage count, with no code, so
  the rule that applies is code-check.md "A guard's scope, escape hatches, and remedies" (each claim checked against
  the artifact it names, not an intermediate account).
- Sources read for #432: `gh issue view 432` (updated 2026-12-15T14:33Z); `research/chinook_stream_size.md` header
  (lines 1-20) and body lines 28, 156-171; `scripts/0294-ch-mad-build.R` header at HEAD and at 7d24f7dc (before #57);
  `scripts/0295-ch-mad-use.R` header (lines 1-55); `git log` of `data/ch_mad_use.csv`,
  `research/chinook_stream_size.md`, `scripts/0294-ch-mad-build.R`, `scripts/0295-ch-mad-use.R` and the two ch_mad
  build ledgers; `git show --stat` of 891e7579, 4f7e4097, 9850d3dc; `scripts/0299-fdis-publish.R` (v2 tables);
  `planning/archive/2026-10-issue-35-fdis-repeated-surveys/{task_plan,progress}.md`; `research_check.sh` from the repo
  root (and its WORDS_MAX, AGE_MAX_DAYS); `data/thresholds.csv`; `research/tuning/chinook_rearing.md` header;
  `research/README.md` row 27; `gh issue view` 52, 54, 57, 42, 226, 420; `gh pr view 60`.
- Coverage: `git diff origin/main...HEAD -- planning/backlog.md` (after `git fetch`), `git diff 994f9088 HEAD --
  planning/backlog.md`, and `planning/active/review-round4.md` in full.

## Findings

Clean.

## #432's sentences

| # | sentence | source | verdict |
|---|---|---|---|
| 1 | If we do it: the file says what holds as of a current date | instruction | holds |
| 2 | If we never do: keeps a Verified date of 2026-10-15, flagged at every pass | header line 3; `research_check.sh`: `verified=2026-10-15 FLAG age`, AGE_MAX_DAYS=60 | holds |
| 3 | 1,877 prose words, under the length limit | check: `words=1877`; WORDS_MAX=3000 | holds |
| 4 | last verified 2026-10-15, figures rerun 2026-10-17 | header line 3 | holds |
| 5 | the research-file check flags it for age (2026-12-15) | check run today: `FLAG age` | holds |
| 6 | Its figures come from 0294 as it stood before #57, when it walked the network itself | figures last rerun in 4f7e4097 (2026-10-17 01:34 -0700, `ch_mad_use.csv` and the research file); #57 rewrote 0294 in a0c433db (2026-10-17 03:41 -0700), after it; 0294 at 7d24f7dc walks with `scripts/sql/ch_dist_large.sql` (research header line 6) and today's header lines 4-5 say "Until #57 this script ... walked the network itself". The table 0295 read was 0294's 2026-10-15 build less the #35 repeat copies (#35 progress:33; research header lines 7-9), also pre-#57 | holds |
| 7 | #57 rewrote it to select chinook's rows from the evidence build (scripts/0310) | 0294 header lines 3-6 at HEAD | holds |
| 8 | 0295 and the `data/ch_mad_use.csv` it wrote on 2026-10-17 are frozen on the published v2 visit table | 0294 header line 7 ("0295 is frozen on the published v2 table"); 0295 reads `ch_mad_visits.csv` (0295:52, 86); 0299 lists `ch_mad_visits` in v2; v2 published from 11ba3a1 (2026-10-17 02:18 -0700, #35 progress:58), after 0295's last run (01:34) and before #57's first evidence run (a730b4c, 04:38) rewrote that file; `ch_mad_use.csv` last changed 4f7e4097, 2026-10-17 | holds |
| 9 | Its header points to the chinook rearing rule tuned in #54 | header line 4 "tuned in #54"; #54's title | holds |
| 10 | which later retunings and the minimal network's promotion (2026-11-13) replaced as the published rule | `research/tuning/chinook_rearing.md` line 3: run `20261103_0838` on build `20261102_203300-60ab009d`, issues #57, #73, #120, #145 among them; `data/thresholds.csv` CH rows name that build; CLAUDE.md dates the promotion 2026-11-13 | holds |
| 11 | Re-read against those scripts and tables, the current tuned rule (`data/thresholds.csv`, `research/tuning/chinook_rearing.md`) and the window-flow work it points to (#42, #226) | both files exist; header line 3 names #42 and #226; #42 and #226 titles are window flow | holds |
| 12 | say which statements are of the frozen v2 build and which hold now; revise; current Verified date | instruction | holds |
| 13 | Its `research/README.md` row says what it covers today | instruction; row exists at `research/README.md:27` | holds |
| 14 | The next `/backlog-sweep` places it | instruction; `planning/backlog.md:176` leaves #432 for the next pass | holds |

Round 4's finding (0294 not frozen) is fixed: sentences 6-8 now say which of 0294 and 0295 is frozen, and the dates
put the figures before #57's rewrite.

## Round 4's coverage of the backlog diff

- `git diff 994f9088 HEAD -- planning/backlog.md` is empty: nothing in the file changed in round 4's commit.
- `git diff origin/main...HEAD -- planning/backlog.md`: 52 added lines (diffstat 52 insertions, 2 deletions), 5 of
  them blank, so 47 with text: the Verified block (16 lines), row 36's changed cell, row 50, Order row 69, batch 54's
  added sentence, batch 69 (heading, checkbox, 20 body lines, Touches on 2 lines) and the three closed-list lines.
- round 4's 46 backlog items are sentences and cells, not lines; every one of the 47 text lines falls inside one:
  Verified block items 1-25, row 36 item 26, row 50 items 27-29, Order 69 items 30-34 (its gate cell, item 31, is
  checked against batch 69's gate sentence, lines 86-90), batch 54 item 35, batch 69 heading and checkbox item 36,
  body items 37-45, Touches and closed list item 46. Batch 69's gate names "the two #420 names": #420's body names
  `bull_trout_grayling` and `habitat_modelling` and no other store, so that clause holds too. No line is left out.
