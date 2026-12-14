# Plan review of #408's sweep report (2026-12-12)

Blockers raised: 1
Owner forks: 0

A `Plan` reviewer read the plan against #407, #399, PR #409, #348's comment, the draft and the skill. Each finding was
probed before it was folded in.

1. Blocker, folded. The research issue body misread `research/flow_requirements.md`: line 13's "GR and WCT have none
   in any source read" is about cited flow needs (`instream_flow`), and the GR row (line 94) already lists depth and
   velocity sources. Probed by reading lines 11 to 15 and 94. The body now says the grayling depth and velocity cells
   are stale (33 more rows), the FISH rows bear on the generic floor, and "no flow need" still holds.
2. Gap, folded. Batch 46 kept "wet's open work: an issue asking for mean annual discharge on link's minimal network",
   which closed on 2026-12-11 (probed with a search of wet's issues). The draft now says it closed, in words.
3. Gap, folded. Batch 64 edits `CLAUDE.md` and `scripts/README.md` and writes logs, which `lanes` cannot see in words.
   The section says they change, names the other moves editing those files, and leaves them in words, as batches 53,
   54, 59 and 60 do.
4. Ordering, folded. The order is sound. Batch 64 now says why move 35 is not waited on: its merges are live.
5. Gap, folded. Phase 1 merges `origin/main` first, so a tick on `main` is not overwritten. It also records #399
   closing on the `**Verified:**` line.
6. Gap, folded. The research issue body is scanned with `public_leak_scan` before it is filed.
7. Assumption, declined. `sonnet` for move 45 stays: the gate holds the live write, and the owner can override the cell.
8. Acceptance, declined in part. `planning/active/backlog_draft.md` is committed with the baseline so the build can read
   it on any machine, so Phase 1's removal in the step-8 commit stands.
9. Scope. No closures, and the public text is clean: the reviewer's leak scan over the draft and plan found 0 hits.

## Files the plan names

planning/backlog.md
planning/active/backlog_draft.md
planning/active/findings.md
scripts/0153-reports-to-zotero.py
data-raw/zotero_upload_check.py
research/flow_requirements.md
research/README.md
data/literature_evidence.csv
