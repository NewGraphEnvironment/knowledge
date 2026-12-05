# Plan review of #365 (Plan agent, spawned 2026-12-05T20:03Z, returned after Phases 1-2 landed)

Findings as the reviewer gave them, each with my verdict after probing (below each).

1. Blocker: the plan names the full build's ledger (`20261103_evidence_build_ledger.csv`), the records name
   `-derived_minimal`; `0294`'s SCHEMA decision is in findings.md but no phase does it.
2. Blocker (assumption): `fresh_default_minimal` may no longer be on the database.
3. Gap: `0296` writes `barrier_schema = "fresh_default"` into `ch_rule_visits` and its ledger.
4. Scope: `0299`'s v3 text says "province-wide `fresh_default`" / "province-wide link default run"; the build is the
   minimal network.
5. Blocker for Phase 3: a restore resolves to the newest of four identical batches (`20261129T005822Z-df34a038`,
   evidence `cf4f0020…`), not the promoted batch (`3d907629…`); the evidence-only guard accepts any archived id.
6. Assumption: the tables live under one id only; a `BATCH=` restore of another id gets none.
7. Gap: a second evidence-only run can overwrite an extra object with other bytes.
8. Gap: Phase 3's proof cannot run on an empty `DEST` (0336 PULL lists keys from DEST's records).
9. Gap: a dry run cannot show which objects are new.
10. Ordering: upload before anything proves 0299 accepts the tables; `observation_key` has all-digit and `NNNeNNN`
    values arrow could misread.
11. Gap: another build's leftover copies in `data/fdis/derived` now block a normal archive (and 0335's promotion).
12. Assumption: the tables are tied to the build through record → ledger only; say so plainly.
13. Acceptance: #219's new recipe works on `main` only after this PR merges.
14. Tests to add for 5, 7, 11, the EVIDENCE_ONLY+PROMOTED refusal, and SCHEMA.

## Verdicts
- 1 **Accepted.** Already in findings.md; the plan text is corrected and a phase now does `SCHEMA` for `0294`.
- 2 **Disproved.** `knw_build_record()` on the database's host: `fresh_default_minimal` is run
  `20261102_203300-60ab009d`, 7,749,648 barrier rows (2026-12-05).
- 3 **Accepted.** `0296` takes the same `SCHEMA` for its `barrier_schema` column and ledger note.
- 4 **Accepted, fixed.** v3's descriptions and note say the minimal network and its run (#219 set the same for the
  thresholds set; v3 is one build, so naming it stays true).
- 5 **Confirmed** (`.knw_archive_batch_rows` for all 7 keys → batch `20261129T005822Z-df34a038`, evidence
  `cf4f0020…`). Fixed: `knw_archive_plan(evidence_only = TRUE)` resolves each key's record through the index as a
  restore does and refuses a build that is not the one a restore takes.
- 6 **Accepted as a doc note.** A restore with `BATCH=` naming another build gets no extra tables; a re-archive under a
  new id must run where they were restored. Said in CLAUDE.md and `research/run_archive.md`.
- 7 **Accepted.** `knw_archive_put()` refuses an extra table whose object the index holds with another `source_md5`.
- 8 **Accepted.** Phase 3's proof copies the records into `DEST/data/tune` first.
- 9 **Accepted.** `0336`'s listing marks each object the index already holds with the same bytes.
- 10 **Accepted.** The upload moves after the 0299 fallback and a local `0299` run with the two tables copied in.
- 11 **Accepted.** A restore of a build archived without the two tables refuses copies already in the target, as it does
  a stray receipt.
- 12 **Accepted.** The code comment already says what the check covers; NEWS and the PR say the same.
- 13 **Accepted.** Noted in #219's recipe: it needs `main` after this PR.
- 14 Tests for 5, 7, 11 and the script refusal land with the fixes.
