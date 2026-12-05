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

## Phase 1: the known reaches (2026-12-05)

`data-raw/known_spawning_read.R`, log `scripts/logs/habitat/20261205_known_spawning_read.txt`, on the database holding the published minimal build
(`fresh_default_minimal` run `20261102_203300-60ab009d`, link `193cb8aa`, round trip 1 ms).

- The cross-tab is as planned (1,949 rows, 126 groups, spawning in 125). link's copy of the file at the build's
  commit is byte-identical to bcfishpass's at `7bafb952` (md5 `b58398a3`).
- **Where the spawning lines fall** (merged across sources, 6,508 km after merging against 6,570 km as filed):
  river polygons 4,401 km (4,395 accessible), stream lines in no waterbody 1,565 km (1,545 accessible), wetlands
  335 km, lakes 175 km, connectors 13 km, other 4 km, on no segment 15 km. **Two thirds of the known spawning length
  is on river polygons**, so the stream-line and river-polygon readings must be read apart, as the plan says.
- **FISS points** (999): river polygons 608, stream lines 293, lakes 50, connectors 31, wetlands 16, other 1;
  inaccessible 26 in all.
- PSF lines 852 rows (6,554 km as filed); PSF points 32 (the 30 "expert" points and 2 PSE points); other lines 5
  (16.7 km), other points 5. Not spawning: 22 reaches (60.8 km), all "other" sources, 29.5 km on stream lines and
  21.3 km on river polygons.
- **Presence.** bcfishpass marks chinook in 126 groups, link in 136; they disagree in 14. Spawning groups bcfishpass
  marks absent: BIGC, CHIR, HOLB, KUMR, KUSR, SAJR, TAHR, UNUR (8, as the review counted); link: BIGC, KUSR, SAJR,
  UTRE.

### Provenance, by source

- **FISS spawning points: not drawn on a habitat model.** bcfishpass#380 (closed 2023-08-23): "load FISS spawning
  points directly from bcfishobs" and "translate points into 100m segments (along a single blkey)"; bcfishpass#567
  notes they are observations "with salmon spawning activity", some of poor quality.
- **PSF lines (Pacific Salmon Foundation, PSE Skeena lines, `spawning_lines_fraser`): not drawn on a habitat model,
  by PSF's stated method.** Added by bcfishpass `9890f49` (2023-08-11, "add CH/CO/ST spawning data from PSF"); the
  commit says nothing of method. PSF's technical report, section 4.2.3 "Mapping salmon spawning locations"
  (<https://bookdown.org/salmonwatersheds/tech-report/analytical-approach.html>), names its sources: "The Fisheries
  Information Summary System (FISS) database, technical reports, maps, additional databases when available, and
  local knowledge derived through expert elicitation", reviewed in day-long regional workshops and digitized from
  paper maps. It names no habitat model; it has no chinook-specific sentence on the lines. So by D1 the headline is
  on all sources, with the FISS points alone as a second reading.
- **PSF expert points** (30): bcfishpass#380, "match additional (expert) points based on distance from stream and QA
  manually", made 100 m stubs.
- **Other** (CWF, WCRP planning teams, local knowledge, a workshop; 16.7 km and 5 points): planning teams' knowledge;
  method not recorded.
- **PSE's data terms:** not found. The data library (`data.salmonwatersheds.ca`) returned an empty page to a fetch,
  and the technical report states no licence for the spawning data. Goes under NOTICE's "Terms not yet settled" and
  the new terms issue (D3).

## Phase 4: the scores (2026-12-05)

`data-raw/parameter_sets_spawn_score.R` at `bb3e5691` (rerun at `5863b923` after the lint pass: every table identical but the run record's head, round trip and time), log `scripts/logs/habitat/20261205_parameter_sets_spawn_score.txt`,
2.2 min. 2,441,211 segments in the 125 spawning groups, 680,327 accessible. Common groups 116; `example_psf_fraser`'s
own 53. Rendering check: 3,999 segments where `example_newgraph` and `default` disagree, 3,840 in groups bcfishpass's
presence or method leaves out and link includes, 159 at a width of exactly 4 m; none for a negative gradient or a
missing waterbody row (the plan's other two reasons occur on no disagreeing segment).

- Corrections to the plan made while building: the sets read fwapg's MAD only (the committed verdict rule; the plan's
  "each MAD source" was #276's rearing practice); link's method file omits KUSR, which neither presence table marks,
  so the cw check covers the groups link models; fresh compiles rearing with spawning and rearing carries a near-river
  pair, so a placeholder table is named and the spawning text is refused if it reads it.
- **Stream lines, all line sources, common groups:** `default` captures 0.935 of the known spawning on 0.184 of the
  accessible stream km (score +0.752, SE 0.020); `example_fptwg` +0.747 (worse than `default` by 0.005, SE 0.005);
  `example_cwf` +0.711 (worse by 0.041, SE 0.017); `example_newgraph` is `default` but for the 159 width-4 segments.
- The ladder's frontier on stream lines runs from +0.473 to +0.775; its top score, `mad>=0.46|g<=0.3`, is 0.023 ahead
  of `default` (SE 0.018): better by the rule. 17 ladder rules score better than `default`, 62 level, 89 worse; the
  better ones are all MAD floors of 0.35 to 0.5 m³/s. On FISS points the MAD rules pull further ahead (up to 0.160,
  SE 0.029).
- **River polygons:** every rule draws 0.90 to 0.95 of the accessible river-polygon km and 0.98 to 0.995 of the
  known spawning there; scores +0.03 to +0.08. The ladder has 12 distinct river readings (one per gradient).
- FISS points on stream lines: `default` +0.586 (capture 0.770); `example_cwf` worse (by 0.065, SE 0.025).
- Nested, stream lines: the km `default` adds over `example_fptwg` (1,357 km between 4 % and 4.49 %) hold known
  spawning at 1.48 times the background rate (SE 0.44). The 87 km of width-4 segments hold 0.27 km of it; with no
  FISS point in them the bootstrap has no spread.

## Branch review (2026-12-05)

Five `/code-check branch` rounds (`review-round1.md` to `review-round5.md`). Rounds 2 to 5 each found a claim inside
the previous round's fix: a sentence stating one cell of the results (branch × reading × group set × rule family)
with a qualifier dropped, each fix narrowing only to the cell it was checked against. Rounds 3 to 5 enumerated every
claim of the spawning results, header, specification, NEWS, CLAUDE.md and NOTICE against the tracked tables; round 5's
table holds 54 claims, 50 holding and 4 wrong. Those four were cut back rather than reworded and re-measured here:

- the score paragraph now says only "0 is random; higher is better" (definitional, the verdict rule's own);
- NEWS's 0.935 and 0.184 name the reachable stream lines: 1,432.4 of 1,531.3 km of accessible known spawning lines
  and 23,644 of 128,778 accessible stream km in the common groups (`ch_spawn_scores.csv`);
- `example_cwf`'s sentence no longer counts its differences; its 55 MAD groups among the 116 hold (`ch_set_methods.csv`);
- NOTICE names bcfishpass's `wsg_species_presence.csv`, which `known_spawning_read.R` reads at the pin.

Code findings fixed along the way: the day's log emptied by a refused rerun, rendering reasons applied in either
direction, the known-habitat file unpinned, `NAMESPACE` outside the dirty check, frontier ties against the committed
definition, verdicts on the reported-only PSF readings. Each scorer change was rerun; every table moved only where the
fix said.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| A blobless clone's `git log -S` fetched blob by blob and passed 2 min | Commit messages and bcfishpass issues instead |
| link's method file omits KUSR, which no presence table marks | The cw check reads only groups link models |
| `stats::aggregate()` drops groups whose key is NA (points on no segment) | Access as a character column, `none` off the network |
