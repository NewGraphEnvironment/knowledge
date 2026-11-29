# Code-check round 5 (#231): the terminating enumeration

## Checklist read

- code-check-python.md: in full (the diff has no Python).
- code-check-r.md: by heading, 3 read: "`expect_false(identical(x, y))` cannot fail when the two are different types"
  (the stream-splits guard compares with `identical()`); "`identical()` on two reader results tests the reader, not the
  file"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other". The rest not read (no other
  tool, shape or pattern of theirs in 6d6b2f58).
- code-check-shell.md: 0 read (no shell in the diff).
- code-check-spatial.md: 0 read (6d6b2f58 touches no spatial code; round 4 read the FWA measure rule for the span).
- code-check.md: the prose of every H3 under `## Mechanisms`, `|` rows and evidence blocks skipped, from "A guard that
  fails toward pass" to "One fact derived twice"; no standalone rule read.
- the shared writing.md: "State each claim by the code's definition" and "Check that each guard covers the set its sentence
  names", in full.

## Findings

- **[severity: fragile]** research/bayesian_alignment.md:282 — "it reads natural barriers as they stood before link's
  observation overrides (`R/tune_run.R:300`, ...)". Line 300 of `R/tune_run.R` at HEAD is a blank line between
  `.tune_base()`'s `base` and the comment above `.tune_population()`; the barrier filter it means is line 309
  (`if (bcol %in% names(d)) d <- d[d[[bcol]] %in% FALSE, , drop = FALSE]`). It is the fourth citation #271 shifted by
  nine lines: 6d6b2f58 moved the other three (273→282, 299→308, 302→311) and left this one, which sits in prose, not
  in the choices table that `data-raw/bayesian_alignment_check.R` checks, so the check passed with it stale. The same
  commit's header now reads "the code lines on 2026-11-28 (#231)", which states every code line in the file verified.
  Every other `R/...:N` citation in the file (26 distinct, enumerated below) lands on the code it names. Fix:
  `R/tune_run.R:309`.
  - **Rule:** code-check.md "One fact derived twice" (a line number is a derived fact: re-derive every one you cite
    against one commit); writing.md "Check that each guard covers the set its sentence names" (the check covers the
    choices table, the header names every code line)

## Table 1: round 4's 136 rows, re-walked against HEAD

Since round 4 (7e6ee575), `git diff 7e6ee575 HEAD` outside `planning/` and `scripts/logs/` touches six files: NEWS.md
(one sentence), inst/method/settings.csv (the `flow_parent_edges` note), research/bayesian_alignment.md,
research/fdis_export.md (the header), and one chunk each in the chinook (+2 lines after :80) and stream-splits (+6
lines after :102) articles. No code file a row was checked against moved, so a row whose text did not change keeps its
source and its verdict; its line number is round 4's plus that offset.

| Rows | Text at HEAD | Verdict at HEAD |
|---|---|---|
| 1 | CLAUDE.md:361-362 unchanged | holds |
| 2-6, 8-9 | NEWS sentence: these clauses unchanged | holds |
| 7 | NEWS: "the `flow_parent_edges` note gives the published evidence build's count, 26 visits (#115)" | holds: `20261103_evidence_build_ledger-derived_minimal.csv` (the published evidence build) `flow_from_parent` 26; 0310:326 counts visit rows `flow_from %in% "parent"` |
| 10-17 | data-raw comments, 0240, 0299, vignette_method.R: unchanged | holds |
| 18 | research/fdis_export.md:3 "#231 (span on `fdis_sites`)" | holds (0240:195 writes both columns to `fdis_sites.csv`) |
| 19-20 | research/fdis_export.md:263-265 unchanged | holds |
| 21-29 | pipeline.csv: unchanged | holds |
| 30, 32-61 | settings.csv: unchanged | holds (`test-settings-register.R` 274 pass, 0 fail, at HEAD in a scratch worktree) |
| 31 | `flow_parent_edges` note: "26 visits in the published evidence build: its ledger's flow_from_parent" | holds (as row 7) |
| 62-72, 74-84 | chinook article: text unchanged (line + 2 after :80) | holds |
| 73 | chinook :283 "Every close call changes all three parts on stream lines, so the choice is the best scorer of them all" | holds, guarded: :84 `rec$ddev_best == min(region$ddev_best)` beside :85-87 `all(region$departures == 3)` (Table 2 rows 9-10) |
| 85-114 | methodology article: unchanged | holds |
| 115-120, 122-135 | stream-splits article: text unchanged (round 4's line numbers there were approximate; HEAD's are cited in rows 121 and 136) | holds |
| 121 | stream-splits :167 "the slope limit is the best fit for the slopes it was tuned on, the minimal network's" | holds, guarded: :106-110 (Table 2 rows 11-12); the region's lowest score is 0, the whole grid's best, on every setup of this fixed bundle |
| 136 | stream-splits :533-535 "every close call changes all three parts, so the choice is the best scorer" | holds, guarded: :104 departures and :106-110 lowest score, all four setups; the guard also covers :581-582's pre-existing "each is the best fit for the slopes it was tuned on" at close-call precision |
| copies | round 4's "Restated copies" table | re-walked as Table 3 |

136 rows: 136 hold.

## Table 2: every sentence, cell, guard and comment 6d6b2f58 added or changed

| # | Where | Claim | Checked against | Vacuous? | Verdict |
|---|---|---|---|---|---|
| 1 | NEWS.md:3 | the `flow_parent_edges` note gives the published evidence build's count, 26 visits | minimal-build ledger 26; every ledger from 2026-10-27 on 26 | n/a | holds |
| 2 | settings.csv:16 note | 26 visits in the published evidence build: its ledger's `flow_from_parent` | same; note is outside the columns `test-vignette-data.R` pins | n/a | holds |
| 3 | bayesian_alignment.md:3 header | settings table, step labels and parent-flow count verified 2026-11-28 | rows 5-8 below | n/a | holds |
| 4 | bayesian_alignment.md:3 header | "the code lines on 2026-11-28" | every `R/...:N` in the file (26 distinct) | n/a | **fails**: `R/tune_run.R:300` at :282 (finding) |
| 5 | bayesian_alignment.md:308, :311, :315 | step 3, 6, 10 labels | `inst/method/pipeline.csv` labels, character for character | n/a | holds |
| 6 | bayesian_alignment.md:335 | `flow_parent_edges`: 26 visits in the published evidence build | ledger | n/a | holds |
| 7 | bayesian_alignment.md:391 | `structures`, 10, reported: the reported structure beside `default`, or every one a species has | settings.csv:69; 0330 `structures`; `R/compare_rules.R:765-776` | n/a | holds; `bayesian_alignment_check.R` log 20261129: "The settings: 70 rows for 70", PASS |
| 8 | bayesian_alignment.md:208, :247, :272, :402, :403, :419 | `R/tune_run.R:282` gate, `:311` response, `:308` population gate | lines at HEAD: `cv$heldout >= rec$null_heldout_curve`, `d$U <- as.integer(d$present)`, `d$in_range %in% TRUE & d$status != "blocked"` | n/a | holds |
| 9 | chinook :83 comment | the recommended rule scores lowest among the close calls | `knw_tune_repick()`: region = converged within 1 SE, order by departures then score, `d_floor` skip | n/a | holds |
| 10 | chinook :84 guard `stopifnot(rec$ddev_best == min(region$ddev_best))` | covers "best scorer of them all" (the close calls) | fires on a d_floor skip (pick not the region's lowest) and on another close call scoring lower (mutated in memory: FALSE) | rec empty gives logical(0), but `words(rec)` at :173 then errors (`if (r$size_var == "mad")` of length 0); an NA in region gives NA, refused | holds |
| 11 | stream-splits :105 comment | each setup's choice is its best scorer among the close calls | as row 9 | n/a | holds |
| 12 | stream-splits :106-110 guard | `identical(pick's ddev_best, min over in_region)` per setup | all four setups in `names(x$tune)`; fires when the atlas pick is made worse and when another parent close call is made better (in memory: FALSE both) | a name with no setup gives `numeric(0)`, so `identical()` is FALSE; an empty `x$tune` would pass, but `in_reg()` at :91 already refuses a missing published or minimal table; both sides double, no type crossing | holds |
| 13 | research/fdis_export.md:3 | "#231 (span on `fdis_sites`)" | 0240:195 | n/a | holds |
| 14 | 6d6b2f58 message | three citations stale since #271, now at their anchors | `git log -- R/tune_run.R` (88174b88, #271) | n/a | holds as written, but there were four (finding) |

14 rows: 13 hold, 1 fails.

## Table 3: each fact the branch changed, every restatement outside planning/ and scripts/logs/

| Fact | Copies found (grep) | Agree? |
|---|---|---|
| Relabelled settings keys (28 labels, from the merge base 0513ef17) | every old label grepped across tracked files: 0 hits; new labels live only in settings.csv and `method.rds` (pinned by `test-vignette-data.R`, 260 pass, 0 fail, at HEAD) | yes |
| Step labels 3, 6, 10 | pipeline.csv; methodology headings and diagrams (from the CSV, via `method.rds`); research/bayesian_alignment.md "The steps"; old labels grepped: 0 hits (DESCRIPTION:18's "link's stream segments" is the package description's sentence, not the step label) | yes |
| `structures` row | settings.csv:69; research/bayesian_alignment.md:391; 0330 `structures`; `R/compare_rules.R:67-68`, :765-776; settings.csv `tuned_as` note; NEWS | yes |
| 26 visits (`flow_parent_edges`) | settings.csv:16; research/bayesian_alignment.md:335; NEWS:3; no "11 visits" left outside planning/ | yes |
| Slope-limit precision `signif(, 3)` | chinook `grad()` :71; methodology `rule_words()` :69 and `#cuts` :452-453; stream-splits `lim()` :52; Bayesian-practice `lim_pct()` :73; stream-splits `grad()` prints only segment slopes (:363, :378-379, :465) | yes |
| Span columns `upstream_route_measure`, `flag_span_capped` | `R/fdis_span.R`, `man/knw_fdis_span.Rd`; 0240:21-22, :113, :122-125, :193-195; 0299:22, :127-129; CLAUDE.md:361-362; NEWS:3; research/fdis_export.md:3, :263-265; data-raw/fdis_downstream_end_check.R:130-155; data-raw/segment_flow_resolution_check.R:175-176; tests/testthat/test-fdis_span.R | yes |
| `R/tune_run.R` line citations (shifted by #271) | research/bayesian_alignment.md :208, :247, :272, :282, :402, :403, :419; no other tracked file cites `R/tune_run.R:N` | **no**: :282 still `:300` (finding) |

7 rows: 6 agree, 1 fails.

All `R/...:N` citations in research/bayesian_alignment.md at HEAD (distinct): `R/grade.R:9`, `:64`;
`R/tune_curve.R:86`, `:104`, `:114`, `:139`; `R/tune_run.R:282`, `:300` (blank, fails), `:308`, `:311`;
`R/tune_score.R:167`, `:181`, `:201`, `:211`, `:217`, `:224`, `:234`, `:245`, `:256`, `:267`, `:308`, `:408`, `:410`,
`:423`, `:451`, `:458`. Each other line holds the code its sentence names.

index, diff and changed files read from file
