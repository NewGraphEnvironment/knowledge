# Progress — Backlog move 25: coho life history, upper Fraser coho records (#309)

## Session 2026-12-15

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `309-backlog-move-25-coho-life-history-upper` off origin/main
- Scaffolded PWF baseline from issue #309 with the drafted phases
- Next: parked 2026-12-15 with a resume block, consumed at the resume below

## Phase 1, 2026-12-15

- Resumed from the park; merged origin/main (v0.14.0: #374, #413, #411, #425). The files that moved since the park
  (`CLAUDE.md`, `planning/backlog.md`, `research/README.md`, `research/bull_trout_redds.md`, `scripts/0150-store.R`,
  `scripts/README.md`) change no phase: 0150 is not run under decision 3 (a), move 25's backlog row is unchanged, and
  the bull trout files now point to `tuning/bull_trout_*.md` for the tuned rules, which the coho files mirror.
- Owner's answers read from #309's body (OWNER, 2026-12-15): 1 a, 2 a, 3 a, 4 to 6 a. Recorded; the open decisions
  heading is gone.
- `members_check.sh --batch 35`: `FREE #287`.
- `coho` pulled verified: md5 03b9f042, 55 documents, 10,519 chunks, as the manifest. Its documents with their keys
  are in findings.
- Next: Phase 2, the store queries with expectations first.

## Phases 2 to 4 (drafting and wiring), 2026-12-15

- Fifteen store queries, expectations written first: 10 hits, 4 partial, 1 miss
  (`scripts/logs/rag/20261215_query_coho_287.log`).
- Three drafter agents, two topics each, from the PDFs' per-page text (my first extraction wrote empty files; see
  Errors). Six files, 269 quotes, every one `verified_text` on a research-only gate run; 3 match on more than one PDF
  page. Words 2,668 to 2,971, each `OK` on `research_check.sh`. Commits a87cb9e2, 9b675746, 48685975.
- `QUOTED_DEFAULT`, NOTICE's quotes row and six `research/README.md` rows. Next: the meaning audit (Phase 5), then
  the full `0280`.

## Phase 5 (meaning audit) and the full gate, 2026-12-15

- Five audit rounds, their findings and what was done with each in `audit-round-*.md` (round 1 read all 315 statements; each later round read the
  lines the round before changed). Rounds 2 to 5 each found defects inside the previous round's fixes, most often a
  dropped hedge, a relayed study's place, or a summary in a read-and-not-quoted bullet. The drafters folded round 1 and, for spawning, incubation, rearing and overwintering, round 2; I folded round 2 for smolts and interior Fraser, and rounds 3 to 5, each finding checked on its page.
- `audit-enumeration.md`: 245 quotes, all `verified_text`; 43 documents at one page offset each, two quotes matching two PDF pages each, their own page among them.
- Full `0280` (d14d6637): exits 0; evidence and registry logs byte-identical to 2026-12-14's; research log 446 + 245.
- Tests pass (fc8c4083). `public_sweep.py`: tree and commits clean on this branch (the plan's own path pattern
  reworded); the GitHub hits are older issues', none on the four bodies this branch edited.
- Agents so far: 3 drafters (who also folded rounds of their files), 10 auditors (3, 3, 2, 1, 1 by round)
  and the code-check reviewers.


## /code-check branch, 2026-12-15 (in progress)

- Round 1 (review-round1.md): 5 findings, all fixed (6292724a). Round 2 (review-round2.md): 5 findings, all in text round 1's fixes wrote, all fixed (3f19c8ce); so the loop ends only on an enumeration. Round 3 asks for the mechanism (facts
  typed by hand and restated across the plan, progress, the enumeration, NEWS, README rows and issue bodies) and the
  enumeration of every count, quantifier, list and attribution the branch wrote outside the quoted statements.
- `CLAUDE.md` gains one line: the research-only `0280` run with stub tables (3 s), which the next round reviews.
- Next: fold round 3; run 4b's verdict block; `/planning-archive`; `/gh-pr-push` (PR closes #287 and #309).
