# Findings — segment_low_flow_flag.R: use wet's exported catalogue functions in place of wet::: (#509)

## Issue context

**If done:** `data-raw/segment_low_flow_flag.R` reads and checks wet's published trees through exported functions, so a
rename inside wet cannot stop it. **If never:** it keeps working on `wet:::` for now, and a later change to those
internals breaks it, or changes the digest it records, with no deprecation.

Move 72 of `planning/backlog.md` (batch 91, which holds how the change is proved and what it touches). Start it with
`/planning-init <this issue>`.

Asked for from wet's side and released in wet 0.14.0 (2026-12-23), which the script then needs. What replaces each call:

| now | then |
|---|---|
| `wet::wet_catalog(getOption("wet.traits_catalog_url", wet:::wet_traits_catalog_url))` | `wet::wet_catalog(tree = "catchment")`, which reads that option first too |
| `wet:::wet_catalog_verify(parts)` | `wet::wet_catalog_verify(parts)` |
| `wet:::wet_catalog_digest(parts)` | `wet::wet_catalog_digest(parts)` |

The behaviour of the last two is unchanged, so digests already recorded still compare.

One result to know when the script next runs: five segments on this reach (17076630, 17077989, 17078112, 17077858,
17077857) read 1,103 km² of upstream area where the river has 1,056 km² at the first and 882 km² at the others. wet
decided to mend them in later builds (one for the area, one for the flow), so the reach's size classes and the balance's
flow there can move when those builds publish. The wrong size class moves 0 km of the figures published now, which the
sentence added to `research/segment_low_flow.md` should say.

The one comment on the issue is the dispatch claim.

## Read while planning (2026-12-24)

- **The calls.** The script holds the repo's only five `wet:::` calls. `data-raw/chinook_window_flow.R`,
  `data-raw/segment_window_flow.R` and `scripts/0310-evidence-build.R` call only exported `wet::wet_catalog()`.
- **wet, from the last run's commit (593877b, 0.13.7) to v0.14.1.** `wet_catalog_verify()` and `wet_catalog_digest()`
  gained an export and documentation; no line of either body changed. `wet_catalog(tree = "catchment")` reads option
  `wet.traits_catalog_url`, else the same published address, and refuses a manifest that is not the catchment tree's.
- **Releases.** v0.14.0 (2026-12-23) and v0.14.1 (2026-12-24, no function changed). Installed here: 0.13.7.
- **Published trees.** Monthly flows built 2026-12-05T01:46:19Z and catchment traits 2026-12-04T22:59:28Z, the builds
  `data/segment_low_flow_run.csv` records, so the rerun can be compared byte for byte.
- **What the rerun needs is present:** the HYDAT release 2026-10-19 (in the knowledge cache) and a database holding
  fwapg.
- **The five segments**, read from the published traits and monthly flows with 0.13.7: 1,103.4 km² each,
  `trait_status` own.
- **0 km, a first estimate** from the last log's size-class ratios (median year and dry year: 0.918 and 0.492 for
  100 to 1,000 km², 0.962 and 0.601 above): none of the five changes class under either flow, published or scaled.
  Phase 3 measures it from the run's own table.
- **The research file is in the quote gate's default list** (`QUOTED_DEFAULT` in `scripts/0280-literature-verify.R`).

## Probed after the Plan review (2026-12-24)

wet's rule, run over the reach's 295 segments: 24 are on their own line with a lookup polygon coded below them, 7.66 km.
Against the main-flow tree's area, five change size class: 17077989, 17078112, 17077858 and 17077857 (1,103 to 882 km²,
across 1,000) and 17094144 (107 to 99 km², across 100; 97 km above the Morice). 17076630 goes 1,103 to 1,056 and stays.
The other 18 move by under 3 %, three of them 886 to 882 and one 886 to 880. Reclassed with the last run's ratios, no km changes class in the
size readings, on either flow, published or scaled.

## Met during the run (2026-12-25 UTC)

- `lsof` cannot show which R sessions have wet loaded: wet has no compiled code, so a loaded session holds none of
  its files open. Before installing over it, the running batch jobs' scripts and trees were read for wet use instead.
- `fwapg.mainflow_tree_area` and `whse_basemapping.fwa_stream_networks_mainflow_tree` (the table wet's rule measures
  against) give the same `upstream_area_ha` on all 295 reach segments.
