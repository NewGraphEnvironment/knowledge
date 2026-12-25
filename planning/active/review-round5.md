# Code check, round 5: #509 branch (the round 4 fixes, the sentences added since, every changed prose sentence)

## Checklist read

- code-check-python.md: in full.
- code-check.md: 18 headings read (the prose of the 14 H3s under `## Mechanisms`, table rows and evidence blocks skipped;
  Documentation Staleness; A link to a repo-hosted artifact; An assertion that matches an interpolated value; A
  pluralisation marker), 21 not.
- code-check-r.md: 5 headings read (A `data-raw/` script must load the source tree; A database driver's value; Postgres
  row order; Numeric routines; knitr and pandoc rewrite a caption), 133 not.
- code-check-spatial.md: 5 headings read (A name is not a key; FWA `upstream_route_measure`; FWA main flow; FWA lookup
  area follows watershed codes; A relation between FWA watershed codes), 98 not.
- code-check-shell.md: 2 headings read (A verification command can be shadowed; A failed `git fetch`), 75 not.

index, diff and changed files read from file

## Clean

No issues found.

## The round 4 fixes and the added sentences, against their bytes

| sentence | checked against | verdict |
|---|---|---|
| `NEWS.md`: the gauge and reach tables are unchanged; the run record names the new commit and wet | `cmp` with `origin/main`; a field compare of the run record (only `knowledge_commit`, `wet_version`, `wet_commit` differ) | holds |
| `findings.md`: three of the 18 go 886 to 882 and one 886 to 880 | the log's block (881.7 three times, 879.6 once); the other 18 are all under 3 % | holds |
| `findings.md`: wet has no compiled code | the installed wet 0.14.1 (no `libs`, `NeedsCompilation` no) | holds |
| `findings.md`: both area tables give the same `upstream_area_ha` on all 295 reach segments | read-only query: 295 in each, 295 equal, none NA; the same query gives the case's 24 segments, 7.658 km | holds |
| `findings.md`: the Atlas-schema table is the one wet's rule measures against | wet's `scripts/segment_lut_area.R` at v0.14.1 takes `a_tree` from it | holds |
| `progress.md`: 673 tests, 0 failed, 0 errors, 4 skipped, on wet 0.14.1 | the run's saved output, written after e69065d9 | holds |
| `progress.md`: public sweep `tree` and `commits`, no hits | both rerun at HEAD | holds |
| `progress.md`: round 4 found two wording errors, fixed in dce09a2d | `review-round4.md`, `git log` | holds |

## Every prose sentence the branch wrote or changed (outside `planning/`)

`NEWS.md`, 4 sentences:

1. Reads and checks wet's trees through wet 0.14.0's exports, refuses an older wet: holds (script; wet's NEWS).
2. 24 of 295, 7.66 km, five in another size class, 0 km between classes: holds (log; query).
3. Gauge and reach tables unchanged, run record names the new commit and wet: holds.
4. The research file says the balance's flow is what is unmeasured: holds.

`research/segment_low_flow.md`, the header's two changed fields, one heading and 11 sentences:

- Header, verified date and issues: holds.
- Header, produced by (commit, wet and its sha, both manifests' builds, HYDAT, both data tables identical to the
  2026-12-21 run on wet 0.13.7): holds (run record, tag v0.14.1, live manifests, the two logs, `cmp`).
- Heading: holds.
1. wet takes each segment's upstream area from a watershed polygon: holds.
2. A polygon carries the lowest of its local codes, so a segment partway up reads from the outlet: holds (wet's
   research file at v0.14.1).
3. 24 of 295 segments, 7.66 km: holds.
4. Five, 50 to 55 km up, read 1,103 km² against 1,056 at one and 882 at four: holds (50.6 to 54.9 km).
5. Five of the 24 change size class, four across 1,000 km² and one at 97 km across 100: holds.
6. 0 km change outcome at the tree's areas; the gauge readings use no size class: holds (log, script).
7. That covers the area, not the flow: holds.
8. The balance's flow is the polygon outlet's, its effect on km not measured: holds (wet#374).
9. Routed flow does not use this area: holds (wet's `segment_lut_area.txt`).
10. wet has decided both mends (wet#373, wet#374): holds.
11. Neither built as of 2026-12-25: holds (both open, both manifests unchanged, no version tag after v0.14.1).

`research/README.md`, 1 changed row (one added clause): holds.

`inst/NOTICE.md`, 1 changed sentence (one added clause on the areas the log prints): holds.

`scripts/README.md`, 2 changed sentences in the script's bullet (wet 0.14.0 or later and the refusal; the log also
counts the reach's segments): both hold.
