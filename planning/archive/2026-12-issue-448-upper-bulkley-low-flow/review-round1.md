# Code check, branch, round 1 (#448)

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check-r.md`, by heading, 11 read: "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a
  `tryCatch(error =)` around it never fires"; "A database driver's value is not a base R type — and it fails twice";
  "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each
  depend on it"; "A `data-raw/` script must load the source tree, not the installed package"; "CSV whitespace:
  `trim_ws` and `strip.white` do not do what the name suggests"; "Numeric routines that err at their edge, and
  `round()`"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "A value compared as
  `::text` in SQL has PostgreSQL's spelling, not R's"; "Read-back shape must match write-back shape"; "Rscript reads a
  script as it runs, so never edit a script while a run of it is in flight"; "A library call that dispatches on a
  global option is not a pure function". 125 not read.
- `code-check-shell.md`, by heading, 1 read: "Git plumbing calls whose default answers a different question". 76 not
  read.
- `code-check-spatial.md`, by heading, 5 read: "FWA `upstream_route_measure` misses the next segment's start"; "FWA
  main flow is not edge type 1000 alone"; "A Freshwater Atlas main stem's downstream end lies on the receiving river's
  centreline, not at the confluence"; "FWA lookup area follows watershed codes, so side channels get the river's"; "A
  relation between FWA watershed codes is not a place". 96 not read.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, table rows skipped; the 25 headings outside it not
  read.

## What each token stands for, against what the guarded code reads

Token 1: `git status --porcelain` clean over `data-raw/segment_low_flow_flag.R`, `R/`,
`data/window_low_flow_gauges.csv`, `data/window_low_flow_run.csv`, with `knowledge_commit` = `HEAD`
(`data-raw/segment_low_flow_flag.R:66-72`).
Token 2: HYDAT's `VERSION.Date` (as a UTC date) equal to `data/window_low_flow_run.csv`'s `hydat_release`
(lines 83-89), computed the same way as `data-raw/window_low_flow.R:69`.

| input the run reads | where | covered by |
|---|---|---|
| the script itself | — | token 1 |
| `R/run_ledger.R` (sourced), `R/` (`load_all`) | 50-52 | token 1 |
| `DESCRIPTION`, `NAMESPACE` (`load_all`) | 52 | not covered; immaterial (the script calls no package function) |
| `data/window_low_flow_gauges.csv`, `data/window_low_flow_run.csv` | 76, 146, 299 | token 1 |
| HYDAT daily flows, through `wet::wet_station_daily(hydat = hydat)` | 190 | token 2 (same file as `hy_version()`); its content beyond the release date only by the known answer, which compares BULK's 31 gauges over 1 August to 15 September: the 16 to 30 September days the September summary also reads are not in any compared window |
| installed `wet` (window statistics, snap, readers) | throughout | recorded (`wet_version`, `wet_commit`), not guarded; the known answer and the snap check cover window statistics and snap; `wet_commit` falls back to `""` with no `RemoteSha` (finding 2) |
| wet's monthly catalogue (HTTPS) | 93, 331 | recorded as `wet_catalog_built` |
| wet's traits catalogue (HTTPS, a second catalogue) | 170 | **not covered and not recorded** (finding 1) |
| the fwapg database: the reach (segment ids, edge types, lengths) and the gauge snap | 100-155 | not covered by either token; bounded by the reach's stops (mouth within 1 m, contiguity, 105 to 130 km), the run record's `reach_segments` and `reach_km`, and the snap-equals-tracked check |
| wet's `research/monthly_error.md` figures printed in the log | 357-359 | **not read at all**: hardcoded text labelled with the installed wet commit (finding 2) |
| research/window_low_flow.md's six chinook medians | 307 | hardcoded in the script itself (token 1); a deliberate contract |

## Findings

- **[severity: fragile]** `data-raw/segment_low_flow_flag.R:170` — `wet::wet_segment_traits(reach$linear_feature_id,
  groups = "BULK")` is called with no `catalog =`, and wet then fetches its own catalogue from a separate URL
  (`getOption("wet.traits_catalog_url", wet_traits_catalog_url)`, checked by `attr(catalog, "id") == wet_traits_id`;
  read from the installed wet 0.13.7). That catalogue's identity or build is written neither to the log nor to
  `data/segment_low_flow_run.csv`, whose only wet data stamp, `wet_catalog_built`, is the *monthly* catalogue's
  (line 94). The traits give `area_km2`, which sets the size class of every segment, so the `size_published` and
  `size_scaled` rows of `data/segment_low_flow_reach.csv` (and the area stop at 179) rest on an input the run record
  cannot name: a traits rebuild moves those rows with the record unchanged, and a later rerun cannot tell why. Fetch
  the traits catalogue once and record its build (as `wet_catalog_built` is), or pass it in.
  - **Rule:** code-check.md "Verification that reads its own output" ; code-check.md "A guard's scope, escape
    hatches, and remedies"

- **[severity: fragile]** `data-raw/segment_low_flow_flag.R:357-359` (with 91-92) — the log line "beside wet's
  research/monthly_error.md at <wet_commit> ...: routed PCIC +17 % in July-August, ... +11 to +33 %, ... 21 % ...;
  the balance +14 to +33 % ...; it gives no September mean error" is a hardcoded string attributed to whatever wet
  commit is installed at run time. The figures hold at the commit this run recorded (checked against
  `research/monthly_error.md` at 593877b via the GitHub API: lines 9, 32, 36, 96-101), but the attribution is not
  derived from that file: a run on a newer wet stamps these figures with a commit that may no longer print them, and a
  wet installed without `RemoteSha` (a local `R CMD INSTALL`) records `wet_commit = ""` (line 92), so the log names
  no commit at all and the run record identifies wet by version only. Either name the commit the figures were read at
  as a literal beside them, or stop when `wet_commit` is empty.
  - **Rule:** code-check.md "One fact derived twice" ; code-check.md "A proxy is not the property"

- **[severity: fragile]** `NEWS.md:3`, `scripts/README.md:644-645` — both say the script stops unless it reproduces
  "the published chinook spawning rows of `data/window_low_flow_gauges.csv`" / "the tracked chinook spawning rows".
  The check (lines 222-236) compares only BULK's 31 rows (`g227` is cut to BULK at line 148), and six of their
  columns; MORR's, UFRA's and COTR's chinook spawning rows are not recomputed. `research/segment_low_flow.md:115`
  states it correctly ("at all 31 gauges"). Prose only.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `research/segment_low_flow.md:81-82` — "The 15 km of lake and wetland lines are under it
  in a normal September in every reading, bar 0.5 km of lake on the balance as published." `data/segment_low_flow_reach.csv`'s
  lake rows carry `km_not_classed` 0.332 in every reading (the lake segment with no flow), so 14.7 km, not 15, are
  under the need in the readings other than the balance as published; the 0.332 km is neither under nor in the "bar".
  The same quantifier slips at line 56-57 ("wet carries two modelled flows on every segment": 293 of 295 reach
  segments have flow in each source, log "September on the reach") and in `NEWS.md:3` ("classes every segment": two
  are not classed, `segments_not_classed` = 2). Each is contradicted a few lines away by the text's own "Two segments
  (0.4 km, one of them lake) have no flow".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `research/segment_low_flow.md:102-103` — "the balance as published, the one reading that
  leaves 43 km clear". Among the four gauge-ratio rows the section's table shows, it is the only one with any km
  clear; but the size-class readings the script also writes leave km clear on published flow too (balance 66.078 km,
  routed 10.632 km; `data/segment_low_flow_reach.csv`, `size_published`). Read as "the only reading that leaves any
  km clear", the sentence is false; scope it to the gauge-ratio readings.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

### Prose checked and supported

Every other number and quantifier the diff wrote in `research/segment_low_flow.md`, `research/window_low_flow.md`,
`NEWS.md`, `CLAUDE.md`, `scripts/README.md`, `research/README.md` and `inst/NOTICE.md` recomputes from the log and
tables: 20 of 45 and 7 of 13 Septembers; 1.65 m³/s normal, 68 % and 25.5 % (27.0 %); 1.12 and 0.42 m³/s
(1.64659 × 0.6832, × 0.2547); 63 % of days and 90th percentile 1.00; 117 km, 295 segments, 102/9/6 km by kind;
73.5/32.0/10.6, 105.6/0/10.6, 22.6/0/50.9/42.7, 84.9/20.7/10.6 km; 58.8/32.0/10.6 km on river lines; 0.5 km of lake
dry-only (0.488); about 43 km (40-50 km bin: 7.3 + 2.7); 25 to 77 % (median 60) and 27 to 85 % (median 71), 08EE003
lowest in both (25.47, 27.46); 0.99 m³/s (1.64659 × 0.6008) and 1.48 against 0.58 m³/s (2.09854 × 0.7071, × 0.2746);
42.7/0/23.4/19.0 km between readings; 1.60 and 5.11; 106 km in a typical September (73.54 + 32.018); the size table's
six ranges in `window_low_flow.md` (0.5–64, 32–87, 27–85, 0.6–66, 27–74, 26–74) and 08EE003's 27 % against the small
streams' 26 %; Buck Creek at 10.63 km from the parquet (the class steps from dry-only to typical at km 10.632) and
`planning/active/findings.md`; wet's monthly-error figures against its file at 593877b. The tracked reach table holds
no flow per segment, and the parquet is ignored (`.gitignore:37`). The logs carry no home path or host.

### Code checked and found sound

The reach SQL orders on a unique key and the mouth, contiguity (`downstream_route_measure + length_metre`, as the
spatial rule allows) and length stops each discriminate; the mouth check compares start points, so the segment below
the junction cannot pass it. The summary reproduces `data-raw/window_low_flow.R`'s method (same `q10`, `med`, normal
gate, and the 1981–2010 percentile matches the published `p10n`). `flow_class()` is right on its frame and on NA
inputs; the scaling factor is indexed by source name; km sums are checked. wet's `frac_below` counts strictly under
the threshold (`mean(p < thr)`), as the prose's "under" says.

index, diff and changed files read from file (the diff's file list checked against `git diff` of the merge base;
the changed files' contents read from the worktree at HEAD, which they match)
