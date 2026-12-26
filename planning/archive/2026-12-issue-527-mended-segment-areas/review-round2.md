## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (tables and evidence blocks skipped), and "Documentation Staleness"; 24 of its 39 H3s not read.
- code-check-r.md: "A `data-raw/` script must load the source tree, not the installed package", "`match()` treats NA as a matchable VALUE…", "Rscript reads a script as it runs…", "Read-back shape must match write-back shape", "`data.frame()` recycles a scalar against a zero-length column", "`$` on a list partial-matches…", "`nzchar(NA)` is TRUE…"; 131 of 138 not read.
- code-check-shell.md: "`gh api` prints an HTTP error's body on stdout…"; 76 of 77 not read.
- code-check-spatial.md: "FWA lookup area follows watershed codes…", "A relation between FWA watershed codes is not a place"; 101 of 103 not read.
- index, diff and changed files read from file (the changed research file and script were read from the checkout, same branch).

## Findings

- **[severity: bug]** research/segment_low_flow.md:128-131: "Routed flow does not use **this area**, though the runoff depth wet publishes beside it does". The words now point at the wrong area.
  - The sentence before it ends "so on them the area and the water balance's flow describe two places". There "the area" is the mended main-flow-tree area (`area_source` = `mainflow_tree`). The whole section is about that area, and "polygon" appears only as where the balance's flow sits.
  - A reader therefore takes it that the `runoff_mm` beside routed PCIC is computed on the mended tree area. The opposite is true: it still stands on the **polygon's** area.
    - wet NEWS 0.15.0: "The water balance's published flow on those segments, and the `runoff_mm` beside routed PCIC's, still stand on the polygon's area (#374)."
    - `data/checks/segment_lut_area.txt` at v0.15.0: "The balance's flow and routed PCIC's runoff_mm stand on the area at that polygon's outlet there".
    - wet#374 (open) is what would change it.
  - The old sentence followed one about "the flow at the polygon's outlet", so "this area" resolved correctly. The rewrite moved the antecedent. The plan's own wording was "still stands on the polygon's area".
  - Suggested fix: "Routed flow does not use the polygon's area, though the runoff depth wet publishes beside it still does".
  - **Rule:** none

Everything else checked against its source holds:

- **Counts and areas:** 24 segments and 7.66 km; five at 1,103 km² before, then one at 1,056 and four at 882; five size-class moves totalling 2.58 km; the 2026-12-25 log's 0.000 km lines; the new areas equal the old tree areas as printed.
- **Run facts:** both data tables are unchanged under git; the run record, commit and both build times match the header.
- **wet comparison:** its "before" md5 `e03da9dd` is the 2026-12-04 build the 2026-12-25 run read.
- **wet state:** wet#374 is open. wet 0.15.1 exists but changes no function, and the discharge manifest is still the 2026-12-05 build.
- **Unchanged text:** Buck Creek's mouth segment still reads 566.8 km² from `polygon`, so "567 km²" stands. Nothing else the new run or wet 0.15.0 makes stale turned up in `research/README.md`, `scripts/README.md`, the script header, `research/window_low_flow.md`, `research/flow_requirements.md` or `inst/NOTICE.md`.
- **Private text:** searched the branch's added lines for home paths, temp paths, host names and database ports; none found.
