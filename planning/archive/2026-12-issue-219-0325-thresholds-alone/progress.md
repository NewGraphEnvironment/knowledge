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

## Phase 3, 2026-12-02
- Completed: the bundles rebuilt on m4 from fca3e3e5 in a worktree linking only the main checkout's ignored files
  (chinook first, then method, the order a promotion uses). chinook_rearing.rds differs only in its thresholds
  slot and meta. The first method rebuild read m4's main-checkout `fdis_sites.csv` (`2de46c60`, the archived
  one), not the `081ef5be` copy with the site span that #231's bundle pinned, and dropped two example columns; rebuilt
  on `knowledge-231`'s evidence copy (the other five evidence md5s equal), so method.rds differs only in meta and
  settings row 12's note. Full 0325 on m4 passed (5 keys graded, CO and WCT withheld, 13,841,252 rows) and wrote the
  same `data/thresholds*.csv`. devtools::test(): 0 fail, 2691 pass, 4 skip.
- Plan review folded in (review-219.md): a ledger cross-check (flow load, tokens) in both modes, the receipt yaml's
  comment.
- Commits: 65d75edc and this one
- Next: lintr against origin/main, the article render diff, Phase 4
- lintr on the five changed files, against an origin/main worktree: the brace, indentation and length lints the rewrite
  added are cleared (904a41e0); what remains is main's same lints on reworded lines. Both articles rendered with
  load_all on main and the branch: the text differs only in the methodology article's build line (the citation block
  rendered empty in the main worktree, a render artifact: DESCRIPTION and inst/CITATION are unchanged).

## Phase 4, 2026-12-02
- NEWS bullet under the development heading; `Bump: minor` goes in the PR body.

## Code check (branch), 2026-12-02
- Merged origin/main (#308) first: scripts/README.md auto-merged.
- Round 1: the ledger's tokens were cut from build_record's line by a pattern that failed when a set-aside note
  followed them (6 tracked ledgers) → `.knw_build_line_tokens()`, compared dot-joined (8fa4b8f3).
- Round 2: clean; named that nothing held a record's tune_run to its summary's → `run_off` (601017c6).
- Round 3: the grade set's note and provenance named runs over every record, withheld keys included → from the
  published tables' records (85e28af7); full 0325 on m4 at that commit passes and names one run in note, provenance
  and receipt.
- Round 4: clean, with the enumeration of the 33 values 0325 publishes, each held to its source or pre-existing.
