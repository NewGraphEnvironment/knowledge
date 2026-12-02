# Progress — 0325 names the minimal network and can publish the thresholds alone (#219)

## Session 2026-12-01

- Plan-mode exploration — phases approved by user (the row-naming fork answered: `link_tokens`, config kept)
- Created branch `219-0325-names-the-minimal-network-and-can-p` off origin/main
- Scaffolded PWF baseline from issue #219 with approved phases
- Next: start Phase 1

## Phase 1, 2026-12-01
- Completed: `.knw_link_tokens()`, `.knw_network_words()` (R/grade_record.R) and `link_tokens` in
  `knw_thresholds_table()`, tests first (41 and 62 passing in the two files)
- Commits: 350b8c07

## Phase 2, 2026-12-01
- Completed: `0325` reads the grade records first, writes `link_tokens` on every row of both sets, and generates its
  notes and descriptions from the tokens, link run and tuning run; `ONLY=thresholds` holds the rows to the records
  and stops after the thresholds set. Run with the database unreachable (`PGHOST=/nonexistent`): `data/thresholds.csv`
  identical to HEAD with its last column stripped, `link_tokens = cut-min acc-v5 grad-seg q-fwapg` on all 43 rows,
  `thresholds_groups.csv` unchanged. Mutation checks: a record's rule changed (mispick refuses), a record's acc token
  changed (different link builds refuses), GR's record removed (no grade record refuses), `ONLY=both` refuses
- Next: Phase 3, the two bundles on m4
