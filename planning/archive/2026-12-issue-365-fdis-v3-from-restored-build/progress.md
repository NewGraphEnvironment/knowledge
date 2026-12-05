# Progress — 0299 publishes knowledge/fdis/v3 from the restored published evidence build (#365)

## Session 2026-12-05

- Plan-mode exploration — phases approved by user
- Created branch `365-0299-publishes-knowledge-fdis-v3-from-th` off origin/main
- Scaffolded PWF baseline from issue #365 with approved phases
- Next: start Phase 1

## Phase 1, 2026-12-05
- Completed: `.knw_evidence_extras_check()` (`R/evidence_receipt.R`) and its three tests; two mutations (a one-way class compare, any run accepted) each turn the suite red; on the real tables it passes against the published (minimal) ledger in 0.3 s and refuses #145's full-build ledger on the link run.
- Found: the published ledger is `-derived_minimal`, not the one the issue names, and the bcfishobs counts equal every ledger since 2026-10-17 (findings.md); `0294` gains `SCHEMA` (Phase 5).
- Next: Phase 2

## Phase 2, 2026-12-05
- Completed: `knw_archive_plan()` stores `bcfishobs_fdis_match.csv` and `access_check.csv` in the evidence folder outside the MANIFEST (the id unchanged), held to every ledger the keys name; refused without them where the ledger names a receipt; `evidence_only = TRUE` lists the evidence alone; `knw_archive_put()` refuses an evidence-only plan for a build no archived run names, and a promotion of one. `0336 EVIDENCE_ONLY=TRUE`. Three new tests in `test-archive.R` (25 in the file, all green); three mutations (no index guard, no receipt-ledger refusal, extras unchecked) each turn it red.
- Next: Phase 3, the upload of the published build's two tables

## Plan review and Phase 2b, 2026-12-05
- The background Plan review returned 14 findings (`review-plan.md`, verdict per finding). Plan corrected: the published ledger is `-derived_minimal`; a restore takes evidence build `cf4f0020…` (the newest of four batches holding the records), not the promoted batch's; `0294`/`0296` take `SCHEMA`; v3's text names the minimal network; the upload moves after the 0299 fallback and a local 0299 run. Finding 2 (the schema gone) disproved on the database.
- Completed 2b: evidence-only plans resolve the records through the index as a restore does; an extra table archived once is never overwritten; a restore of a build without the two tables refuses copies in the target; `0336`'s listing marks what is already archived. 28 tests in `test-archive.R`; each new guard's mutation turns it red.
- Restored the published run into this worktree (`0336 PULL=TRUE`, 20:08Z): `visits_link` `c746c582…`, `fdis_sites` `081ef5be…`.
- Next: Phase 4

## Phases 3-6, 2026-12-05
- Phase 4 tail: the recipe on the restored worktree reached `0299`'s local write with 16 tables (findings.md).
- Phase 3: `EVIDENCE_ONLY=TRUE 0336` stored the two tables under `cf4f0020…` (2 new, 7 held); a restore into a scratch tree holding only the 7 records brought both back at their md5s. `0336`'s closing line now counts what was new and sent.
- Phase 5: with the two tables restored instead of copied, `0299` wrote 16 tables byte-identical to the copy-in run; the receipts differ only in the knowledge commit. #219's recipe rewritten (four numbered steps, `SCHEMA=fresh_default_minimal` for 0294 and 0296, needs `main` after this PR) and its stale archive note corrected; #365's body corrected (the ledger, the schema).
- Phase 6: NEWS, CLAUDE.md, `scripts/README.md`, `research/run_archive.md`; the memory note updated outside the repo.
- Next: Validation (tests, lintr, `/code-check branch`)

## Code-check round 1, 2026-12-05
- Three fragile findings, all fixed (review-round1.md): re-archiving records without the two tables is refused; 0294/0296 derive the barrier schema from the evidence build instead of `SCHEMA` (`.knw_evidence_schema()`), 0294 holding the database schema to the build's run with a flow-free lookup (`.knw_schema_run()`). #219's recipe and #365's body no longer pass `SCHEMA`.

## Code-check round 2, 2026-12-05
- Four fragile findings, three inside round 1's fixes; all fixed (review-round2.md). 0294, 0296 and 0299 rerun on the restored build: same tables, v3's text filled from the build.

## Code-check rounds 3-5, 2026-12-05
- Round 3 named the mechanism (a property of the evidence build read from something beside it) and enumerated 19 places; one not held (v3's text held only to the link run), fixed: 0299 holds the visit tables to the records' evidence_md5 on both paths. Round 4 re-walked 20 places, all held; its Rd finding fixed with a zero-records refusal. Round 5 (that commit) Clean. Verdict: ended on the enumeration, 5 rounds, defects inside fixes in rounds 2 and 3; reviewed sha 7bedcd45.
