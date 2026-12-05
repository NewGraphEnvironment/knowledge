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
