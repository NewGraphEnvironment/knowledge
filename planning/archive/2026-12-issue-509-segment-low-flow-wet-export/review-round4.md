# Code check, round 4: #509 branch (research text, index row, NEWS, NOTICE, run record, log)

## Checklist read

- code-check-python.md: in full.
- code-check.md: 18 headings read (the prose of the 14 H3s under `## Mechanisms`, table rows skipped; Documentation
  Staleness; A link to a repo-hosted artifact; An assertion that matches an interpolated value; Secrets in Committed
  Files), 21 not.
- code-check-r.md: 6 headings read (Postgres row order; `package_version()`; `tempfile()`; A database driver's value;
  `match()` treats NA; A `data-raw/` script must load the source tree), 132 not.
- code-check-spatial.md: 4 headings read (A name is not a key; A coordinate stored as an attribute; FWA lookup area
  follows watershed codes; A relation between FWA watershed codes), 99 not.
- code-check-shell.md: 1 heading read (On a fork, `main`), 76 not.

index, diff and changed files read from file

## Findings

Both are small and both are wording. Every other number and sentence checked out (list below).

- **[severity: fragile]** NEWS.md:3 — "The published tables are unchanged, byte for byte." The branch changes one of the
  three tracked tables the script writes: `data/segment_low_flow_run.csv` differs in `knowledge_commit`,
  `wet_version` and `wet_commit` (`task_plan.md` itself speaks of "the three tracked tables"). The research file words
  it correctly ("both data tables"). Say the gauge and reach tables are unchanged, and that the run record names the new
  commit and wet.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** planning/active/findings.md:54 — "The other 18 move by under 3 %, four of them 886 to 882." The
  log's four segments published at 886.0 km² go to 881.7 (three: 17077792, 17077852, 17077840) and to 879.6
  (17077861). So it is three to 882 and one to 880.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## What was checked and holds

- **Header of the research file:** knowledge d157592, wet 0.14.1 at dbaddde (the commit of tag v0.14.1), catalogue
  2026-12-05, catchment tree 2026-12-04, HYDAT 2026-10-19, against the log and the run record. The gauge and reach
  tables do not differ from `origin/main`. The 20261221 log names wet 0.13.7. The two logs differ only in times,
  knowledge commit, wet line and the new block.
- **New section:** 24 of 295 and 7.66 km; the five at 1,103 km² (50.6 to 54.9 km above the Morice), tree 1,056 at one
  and 882 at four; the five that change size class are those four and 17094144 (97.3 km, 106.7 to 99.0 km²); 0.000 km in
  all four size-class readings. The km table above it is the gauge readings, which read no size class.
- **Balance and routed flow:** wet's roxygen for `wet_segment_monthly()` at v0.14.1, wet#374 and
  `segment_lut_area.txt` agree that the balance flow is the polygon outlet's and that routed flow does not use the area
  (its `runoff_mm` does, which the script does not read).
- **The mend:** wet#373 and wet#374 are both open, read 2026-12-25 00:1x UTC. A follow-up move for #373 is claimed and
  nothing is published.
- **Links:** tag v0.14.1 exists in the public wet repo and both linked files are there. `research/monthly_error.md`,
  which the research file also cites, is unchanged between 593877b and v0.14.1.
- **Other text:** the `research/README.md` row, the `scripts/README.md` bullet and the `inst/NOTICE.md` clause match the
  code and log. No sentence elsewhere in `research/segment_low_flow.md` or the repo's docs was found made false.
- **Private text:** `data-raw/public_sweep.py tree` finds no hits. A search of the added lines and the log for home and
  temporary paths, host names, ports and local env files found nothing; the private-repository reference check reports
  no added reference.
