# Code-check round 3 of #425

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped); the 25 other
  H3s not read (none names a tool or shape this diff uses: the diff is markdown in `planning/` only).
- code-check-r.md: 0 of 136 headings read (no R in the diff).
- code-check-shell.md: 0 of 77 headings read (no shell in the diff).
- code-check-spatial.md: 0 of 101 headings read (no spatial code in the diff).

## Mechanism

Rounds 1 and 2 and this round's findings share one assumption: a fact about another move's work, or about the tree, is
written from an intermediate account of it (the plan session's state before a merge, the Plan review's wording, the
previous round's finding) and labelled with the artifact the sentence names (`origin/main` 87f38030, move 39's pull
request, its archive), without being re-derived from that artifact. Round 1's tempdir line count came from a grep; round
2's "read for home paths only" from the plan; this round, the research-file result came from `main` before move 38
merged though the block names 87f38030, "`peace`'s build list" came from `review-plan.md` line 26 unexecuted, and round
2's fix took its account of move 39's hand sanitizing from round 2's finding rather than move 39's archive.

## Findings

- **[severity: bug]** planning/backlog.md:172-174 (`**Verified:**` block: "the research-file check, which flagged four
  files, all carried as before ... no new research issue") — false against 87f38030, the tree the block says its premises
  were checked against. Run there (and on HEAD; `research/` differs only in `grayling_movements.md`), `research_check.sh`
  flags five: `research/fdis_export.md` `words=3316` (WORDS_MAX 3000) besides the four named. On `main` before PR #421
  (move 38, merged during the read) the same file read 2994 words, OK: the check ran before the merge and was not re-run
  after it, though the issue list was re-frozen. No open issue proposes consolidating `research/fdis_export.md` (#266's
  fold is done, PR #364; #322 and #405, move 43, each add lines to it), so per `/backlog-sweep` step 1 ("a flagged file
  needs an issue like any other ... propose `consolidate research/<topic>.md`") the pass leaves a flagged file carried by
  nothing and the report should have proposed one. The same "four, all carried" is in task_plan.md ("Research files")
  and findings.md ("Research check"). Secondary: at the block's own date, 2026-12-15, the check also flags
  `research/chinook_stream_size.md` and `research/thermal_requirements.md` for `age` (verified 2026-10-15, 61 days);
  with `RESEARCH_NOW=2026-12-14`, the read's local date, they read OK, so those two are a timing edge the next pass
  meets, not a misreport.
  - **Rule:** code-check.md "The probe is broken before the world is"

- **[severity: fragile]** planning/backlog.md:1477 (batch 69: "It runs after move 39, which pushed the same four
  stores and edited `scripts/README.md` and `peace`'s build list") — PR #424 did not change `peace`'s build list: the
  build line in `scripts/README.md` (`ACTION=build STORE=peace COLLECTIONS=TU9SEDAI`) is unchanged and the PR added a
  three-line note under it; its other `peace` change is 17 rows' notes in `data/peace_members.csv`. The phrase is
  `review-plan.md` line 26's wording, adopted without reading the PR's diff (it is also in task_plan.md and findings.md's
  draft). The ordering it supports still holds on "pushed the same four stores".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/backlog.md:1468-1469 (batch 69: "move 39 sanitized its logs by hand too, rewriting
  the notice's per-user temporary path, and its twelve committed store logs each still carry the notice") — round 2's
  fix: the participle now gives the temp-path rewrite as what the hand sanitizing was, but move 39's archive
  (`planning/archive/2026-12-issue-395-habitat-modelling-peace-scans/findings.md`, Phase 5) says its check logs also had
  the home-directory prefix removed by hand before commit. So move 39 met both halves of #419, and the backlog (whose
  `**Verified:**` block cites only move 35 for the home path) records only the notice half. Not false word for word, but
  it understates #419's recurrence, the evidence the gate's choice between a filter here and a cred issue for relative
  origins weighs. The same narrowing is in findings.md's Read bullet ("its code-check rewrote the notice's per-user
  temporary path").
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Enumeration: sentences in the added backlog text and #430's body stating a fact about another move, issue, log or script

| # | sentence (place) | source checked | verdict |
|---|---|---|---|
| 1 | "against 80 open issues" (Verified) | findings.md `## Frozen set`: 80 lines | held |
| 2 | "#419, #420 ... their comments (none)" (Verified) | `gh issue view`: 0 comments each | held |
| 3 | "`origin/main` 87f38030" (Verified) | ancestor of origin/main; "Tick move #394" commit, after PR #421 | held |
| 4 | "#424, open at the read, merged at the go" (Verified) | PR #424 merged 13:42Z; #430 filed 14:11Z | held |
| 5 | the three scripts write no log of their own, output teed whole (Verified, batch 69) | no `sink`/`writeLines`/log write in `scripts/0150-store.R`, `scripts/0156-rag-dedup.R`, `data-raw/store_key_map.R` | held |
| 6 | "move 35's logs were sanitized by hand (its archived progress says so)" (Verified) | move 35 archive progress.md line 49 | held |
| 7 | 111/209, 147/514, 13/55, 4/115 `changed` (Verified, batch 69, Order gate, #430) | the four `20261215_0150_395_check_*.log` on origin/main | held |
| 8 | `peace`'s 4 are "the four items it patched" (Verified, batch 69, #430) | check log item keys DD8VHZGY, CQXEXDQ8, K9GF8QAW, YYXBQE24 = move 39 findings' four Peace items | held |
| 9 | cred's open work on store origins and an update's item record: none (Verified) | cred: one open issue (#78, vignette screenshots), no open PR | held |
| 10 | research check flagged four, all carried; no new research issue (Verified) | `research_check.sh` at 87f38030 | **false**: five, `fdis_export.md` uncarried (finding 1) |
| 11 | #413 carries `bull_trout_tuned.md`, `grayling_rearing_tuned.md` (move 46); #412 `flow_requirements.md` (move 47); #329 `field_gradient.md` (Verified) | #413 body names both; #412 title; #329 open, a single | held |
| 12 | "move 50; move 36 waits on it" (Verified) | Moves row 36 `35, 40, 42, 45, 50`; batch 54 sentence | held |
| 13 | move 38 merged during the read (PR #421), closing its five members and its umbrella (Verified) | PR #421 closes #381, #384, #386, #387, #391, #394 (umbrella), merged 02:37Z; baseline 02:47Z | held |
| 14 | at the go #318, #385, #395, #397, #417 closed by PR #424; #407 by PR #423 (Verified, Closed list) | closingIssuesReferences; #407 closed 02:48Z, after the baseline commit (02:47:57Z) and in the frozen set | held |
| 15 | #426 to #429 filed since the report (Verified) | created 13:54Z; #431 does not exist | held |
| 16 | #407 "move 45's umbrella and its one member" (Closed list) | Moves row 45 `#407 ... (1 issue)`; batch 64 carry line | held |
| 17 | Moves row 50: `#430`, lane W, waits on 39, `(2 issues)` | #430 open; `list`, `next`, `free`, `unplaced` (empty) parse it; `tick '#430'` on a /tmp copy ticks row and carry line | held |
| 18 | Order row: after move 39 (same stores), before move 36 (same scripts); "a filter the three scripts share" | batch 54 Touches lists all three; `lanes`: `CLASH 36 50` on them; matches batch 69 and #430 | held |
| 19 | "#419 and #420, both filed 2026-12-14 from move 35's (#382) runs" (batch 69) | created 2026-12-14T03:31Z; bodies name #382 | held |
| 20 | "cred and ragnar print a store's origin as an absolute path" (batch 69) | #419 body; move 39 archive: home prefix removed from its check logs by hand | held |
| 21 | "Move 35 took both out by hand, and its first pushes carried them to the public branch" (batch 69) | #419 body; move 35 progress line 49 | held |
| 22 | "move 39 sanitized its logs by hand too, rewriting the notice's per-user temporary path" (batch 69, round 2's fix) | move 39 review-round1/2 (temp path rewritten to the generic form) and findings Phase 5 (home prefix removed too) | held as far as it goes; omits the home-path half (finding 3) |
| 23 | "its twelve committed store logs each still carry the notice" (batch 69); "move 39's logs still carry duckdb's tempdir notice" (#430) | all 12 `20261215_0150_395_{check,push,update}_*.log` carry the block | held |
| 24 | `crd_store_update()` keeps a kept document's recorded item version (batch 69) | CLAUDE.md, cred 0.13.0 paragraph; #420 body | held |
| 25 | "The repo already writes paths relative in ledgers (`.knw_path_rel()`)" (batch 69) | `R/run_ledger.R:63`; CLAUDE.md "never a home path (`.knw_path_rel()`)" | held |
| 26 | "move 39, which pushed the same four stores" (batch 69, Order, #430) | move 39 archive, push logs | held |
| 27 | "and edited `scripts/README.md` and `peace`'s build list" (batch 69) | PR #424 diff | **false** in its second half (finding 2) |
| 28 | "move 36, which edits the same three scripts and rebuilds `fraser`" (batch 69, #430) | batch 54 Touches and prose | held |
| 29 | lines of CLAUDE.md and scripts/README.md on how a store's log is written (batch 69, #430) | CLAUDE.md lines on push logs and on logs never carrying a home path; scripts/README.md's push-log line | held (they exist; the move may add to them) |
| 30 | batch 54: "Move 50 makes `0150`, `0156` and `data-raw/store_key_map.R` write their logs sanitized first" | batch 69's gate: both routes filter in the scripts | held |
| 31 | #430: "every store sitting reads and sanitizes its logs by hand (move 35 did ...)" | move 35 and 39 archives | held |
| 32 | #430: "the checks of four stores keep reading edited items as `changed`" | row 7 | held |

Round 2's fixes (79dd9eb7): the Order row's "a filter the three scripts share" now agrees with batch 69 and #430 (held,
row 18); move 39's hand sanitizing is no longer "home paths only" and the notice is kept (held as far as it goes, row 22,
but it now omits the home-prefix removal: finding 3).

Public text: no home path, host, port, credential path or private repository in the lines this branch adds (grep of
the diff's added lines); `progress.md`'s `~`-relative resume block is the accepted form.

index, diff and changed files read from file
