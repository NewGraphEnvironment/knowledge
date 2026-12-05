# Findings — Score chinook spawning rules against bcfishpass's known spawning reaches (#323)

## Issue context

**If we do it:** the chinook spawning rules in bcfishpass's example parameter sets, link's `default` and any tuned spawning rule are scored against where chinook are known to spawn, so a reader can see how each compares. **If we never do:** chinook spawning stays the one stage whose habitat definitions nobody has scored, because the electrofishing records the tuning reads carry no chinook spawner evidence.

### Problem

#276 scores bcfishpass's example parameter sets on chinook rearing with the tuning's own tests. It cannot score spawning: the FDIS visits carry spawner evidence for char only, so `CH_spawn` is `no_response` in the published run (`data/tune/CH_spawn_summary.csv`). #276 lists the five spawning sets unscored beside link's `default` (`data/tune/parameter_sets/ch_sets.csv`): gradient at most 3, 4 or 4.49 %, and a channel width over 4 m (or a river polygon) in channel-width groups or a MAD over 0.46 m³/s (or stream order 8 or more) in MAD groups, in the groups bcfishpass's species-presence table marks as holding chinook (each set also lists groups where it does not, and draws no spawning there).

bcfishpass keeps a known-habitat file, `data/user_habitat_classification.csv`. At bcfishpass `7bafb952` it holds 1,949 chinook rows in 126 watershed groups: 1,893 reaches marked spawning (999 from FISS spawning points, 839 from the Pacific Salmon Foundation, the rest from WCRP planning teams and local knowledge), 22 marked not spawning and 24 marked rearing. As a response it is nearly presence-only: it says where chinook spawn, almost never where they do not, and nothing about where nobody looked.

### Proposed Solution

1. Define a test a presence-mostly response can support before scoring anything: for example, the share of known spawning length each rule draws against the length it draws in total in the same groups, or a comparison against spawning reaches from NuSEDS or the Province's fish observations if those give absences. Write it into a research file and commit it before any score, as #276 did.
2. Read the known reaches onto link's segments and score each spawning set, link's `default` and the published spawning ladder by that test, group by group.
3. Report it beside #276's rearing result in `research/parameter_sets.md`.

Relates to #276, #139, #301

## Drafting reads (2026-12-04)

- link's `configs/default/overrides/user_habitat_classification.csv` (link checkout at `e22a42ca`) holds 1,949 CH
  rows in 126 groups, the issue's count. By source and value: 999 FISS spawning points, 839 PSF, 30 PSF "expert",
  8 `spawning_lines_fraser(PSF)`, 5 Pacific Salmon Explorer Skeena lines, 5 fish observation points, the rest
  planning teams and reviews (the -1 rows are "not spawning" / "not rearing").
- **By length the spawning rows are the PSF lines**: about 6,444 km PSF, 100 km FISS points (about 100 m a stub),
  63 km PSE Skeena, 48 km `spawning_lines_fraser`; so a length reading is a PSF reading. Re-measure at bcfishpass
  `7bafb952` in Phase 1.
- link's default CH spawning rule (`rules.yaml`): stream lines not in a waterbody (edges 1000, 1100, 2000, 2300) and
  river-polygon segments, gradient at most 4.49 %, width at least 4 m (cw in every group); no `requires_connected`
  on spawning, so link's third stage does not change it. Its second stage overlays the known-habitat file, so
  stored flags are circular against this response.
- No `data/tune/CH_spawn_tune.csv`: the ladder is `knw_tune_grid()` on link's CH row (spawn: gradient 0.0449,
  width 4, MAD 0.46): 9 MAD floors and 5 widths × 12 gradients = 168 rules without an exception, times 43 with
  exceptions.
- `knw_compare_rules()` already lays user-habitat reaches on segments by `blue_line_key` and measure overlap
  (`R/compare_rules.R`, `in_uhc_seg`): reuse its join.
- #76 (the open-terms issue `inst/NOTICE.md` and `CLAUDE.md` cite) is deleted: GitHub answers 410
  (`planning/backlog.md` already records it).

## Plan review probes (2026-12-04)

- Installed: fresh 0.57.1, link 0.78.1. `R/compare_rules.R:164-168` passes `near_river_table` with no
  `near_river_lfid`, and fresh's `frs_habitat_predicates()` stops on that from 0.54.0: filed as #355.
- Spawning × rearing cross-tab (link's copy): 1,892 (1, NA), 1 (1, 1), 19 (-1, -1), 3 (-1, NA), 23 (NA, 1),
  11 (NA, -1); spawning in 125 groups.
- link's `wsg_species_presence.csv` marks CH absent in BIGC, KUSR, SAJR and UTRE, which hold known spawning.

## Errors Encountered

| Error | Resolution |
|-------|------------|
