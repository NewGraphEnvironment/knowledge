# Progress — Stream inventory sample-site and FISS workbook gradients against link's segment gradient (#317)

## Session 2026-12-01

- Plan-mode exploration from `/planning-init 70` — phases approved by user (source chosen over two rounds of options)
- Filed #317 as #70's member 2 and revised #70's Members table and step 1
- Created branch `317-stream-inventory-sample-site-and-fiss-wo` off origin/main
- Scaffolded PWF baseline with approved phases
- Next: start Phase 1

## Phase 1, 2026-12-02

- Completed: the catalogue record and the RISC 2008 Site Card Field Guide read into findings (site UTM at the
  downstream end, so the site's segment is the one its point starts in); NOTICE row; `.gitignore` line;
  `data-raw/sample_site_gradient_check.R` (read, funnel, placement, agreement, flips). The background plan review
  (`review-plan.md`, no blocker) was folded into the script before its first logged run. A trial run on the published
  builds completed in about six minutes and warmed the walk cache.
- Commits: 575f5620
- Filed #318 (the duplicate Site Card Field Guide items in the group library)
- Next: the logged run (in flight), then Phase 2 and 3 boxes against its log, then Phase 4's write-up

## Phases 2–4, 2026-12-02

- Completed: the logged run (`scripts/logs/habitat/20261202_sample_site_gradient_check.txt`); a second run gives the
  same log but for the commit, the read time, the saved read's md5 (it carries the read time) and the round trip; five
  sites checked by hand against the layer and the database. The runs found the layer holds the workbook surveys
  undated, and a missing report URL counted as one cluster; both fixed before the logged run. Write-up in
  `research/field_gradient.md` ("Stream inventory sample sites"), the README row, a line in `fdis_export.md`, #70's
  body (status, and row 2b: a province-wide harvest adds dates more than sites). Every number in the new section was
  checked against the log; one stale count (the name test) and two unlogged coordinate figures were fixed.
- Commits: 8eef3d82, 81558f11, 37f9fd39, d3fc7e8c, de4880b6, 49a56f6b, and this one
- Next: Validation (tests, `/code-check branch`, archive, PR)

## Validation, 2026-12-02

- `devtools::test()`: FAIL 1, PASS 2680, SKIP 3. The failure is `test-vignette-data.R:131`, this machine's ignored
  `data/fdis/derived/fdis_sites.csv` (written 2026-11-19) against the methodology bundle's pin: an older local copy, as
  CLAUDE.md says that test reports where the copies differ (`PULL=TRUE scripts/0336-archive.R` restores it). The
  branch neither reads nor writes `data/fdis/derived/`, and changes no package code or bundle.
- #317's body: the rules brought up to date with the review's changes, and the result added.
- `/code-check branch`: four rounds, ended by enumeration (round 3's 109 rows, round 4 on the rows the fixes touched).
  Round 1: the 100 m FDIS match leaks (now logged and a caveat: main ranks 0.672 without the 4,552 sites with a
  same-date FDIS visit within 1 km); round 2, inside round 1's fix: those are not all the same survey (agreement
  rates logged), and the repeat comparison mixed gaps; round 3: "one value" overstated, and the repeat comparison
  still set two populations side by side; round 4: the rewritten repeat caveat's population claims were unmeasured.
  The repeat comparison and its caveat are cut (open decisions). Commits 4ee027b, 2b9a6c5, 54a9fde, 536eea5,
  d683050, dffb0d5.

