# Plan review of #323's parked plan (2026-12-04)

Blockers raised: 4
Owner forks: 3

A Plan agent reviewed `task_plan.md` against the issue, #139 and the code it names, read-only. Each finding below
was probed before it was folded or declined; the verdict says which.

## Blockers

- **B1. The rendering check cannot be exact.** bcfishpass's spawning width is strict (`> spawn_channel_width_min`,
  `load_habitat_linear_ch.sql` line 26 at `7bafb952`) where fresh's is inclusive (`BETWEEN 4`); fresh adds a
  gradient floor of 0; the stream-line test is `waterbody_type IS NULL` against `waterbody_key IS NULL`; bcfishpass
  gates on species presence and inner-joins the method table, where `knw_compare_rules()` falls back to `cw`.
  **Folded:** the check classifies every disagreeing segment by these reasons, counts each in the run record, and
  stops only on an unexplained difference; `example_newgraph` is reported as its own row.
- **B2. `knw_compare_rules()` stops for CH on fresh 0.57.1.** Probed: `R/compare_rules.R:164-168` passes
  `near_river_table` with no `near_river_lfid`, and `fresh/R/frs_habitat_predicates.R:174-181` stops on that; the
  installed fresh is 0.57.1. **Folded:** Phase 3 compiles `fresh::frs_habitat_predicates()` directly (spawning needs
  no near-river table) and pins the compiled text's md5 in a test and the run record. The defect is filed as #355.
- **B3. The verdict-rule guard would anchor to #276's rule.** `rule_block()` takes the first `### The verdict rule`
  and the pickaxe finds `6464baa6`. **Folded:** the spawning block's headings are unique (`### The spawning
  readings`, `### The spawning verdict rule`) and the new script keys both the extraction and the pickaxe on them.
- **B4. The recommended selection ratio ranks footprint, not rules.** The sets nest (3 % ⊂ 4 % ⊂ 4.49 % on the same
  size tests in cw groups), so "dominates" rarely applies and a ratio rewards the stricter rule. **Folded into open
  decision 1:** the recommended headline is capture share minus footprint share (presence-background TSS) with paired
  differences and a group bootstrap SE; nested pairs read the marginal density of the km the looser rule adds; the
  ratio is reported beside it. The choice stays the owner's.

## Gaps

- **G1. Groups and denominators undefined.** Probed: link's presence table marks CH absent in BIGC, KUSR, SAJR and
  UTRE, which hold known spawning (the reviewer counts 8 absent in bcfishpass's table); sets list 7 to 124 of the
  125 spawning groups. **Folded:** Phase 1 lays the reaches alone on the network (by branch, access, presence, no
  segment); the verdict rule fixes a common-group reading and each set's own groups, a coverage floor, branch-matched
  denominators (stream lines in no waterbody on edges 1000/1100/2000/2300, river-polygon segments without connectors
  1400/1410/1450, read apart), and overlap km with reaches merged across sources and a stub counted at its midpoint.
- **G2. `.set_rule_in()` lacks the spawning inputs** (river-polygon and no-waterbody flags, stream order, access, a
  named width). **Folded** into Phase 3, with tests for polygon segments of any edge and a NULL width failing.
- **G3. Presence written into the wrong table; `ch_sets.csv`'s `spawn_*` columns go stale.** **Folded:** a separate
  presence table; spawning rule ids recomputed on the spawning groups; `spawn_scored` and `spawn_why_not_scored`
  updated; the rerun's rewrite of #276's tables checked byte for byte where nothing changes.
- **G4. The ladder on segments unspecified.** **Folded:** the ladder replaces the stream branch; the river-polygon
  branch is fresh's R rule with the ladder gradient and the width bypass; non-stream segments out; MAD is
  `mad_pick` with the parent fallback; `extra = default_tuned` adds no CH spawn rule (noted).
- **G5. Walk-cache coverage should not set scope.** **Open decision 2** (the owner's); the plan recommends the 168
  rules without an exception.
- **G6. The ladder's best is flattered.** **Folded:** the ladder is reported as a capture-footprint frontier with no
  "best".
- **G7. Licence and the deleted #76.** The plan's "nothing points at it" was wrong: `inst/NOTICE.md:94-99`,
  `CLAUDE.md` and #139 cite #76. **Open decision 3** (the owner's): whether per-group km by source may be tracked,
  and what replaces #76; a gate after Phase 1 writes no tracked table until it is answered.
- **G8. Run record fields.** **Folded:** fresh version, predicate md5, presence source per group and the two tables'
  disagreements, difference counts by reason; reaches re-read over HTTPS, never tracked.
- **G9. Provenance unknown.** **Folded into open decision 1:** the headline when provenance is unknown.
- **G10.** Gate is `accessible AND access_ch > 0`; check `fwa_stream_networks_discharge` at connect; no settings
  row. **Folded.**

## Ordering

- **O1.** The reaches-alone overlay moves into Phase 1, before the verdict rule. **Folded.**
- **O2.** Ladder scope fixed up front (open decision 2). **Folded.**
- **O3.** The terms gate sits between Phases 1 and 2. **Folded.**

## Scope

- **S1.** "The published spawning ladder" read as the grid the tuning would score. **Folded** as stated in the plan.
- **S2.** For spawning the segment predicate is the whole model in both bcfishpass and link (stage 2 aside), so the
  rearing caveat is reworded. **Folded.**
- **S3.** Caveats on survey effort, link's access gating every set, and long minimal-network segments. **Folded.**

## Acceptance

- **A1.** Probed: the cross-tab is 1,892 spawning only, 1 spawning and rearing, 19 -1/-1, 3 -1/NA, 23 NA/1,
  11 NA/-1, and spawning sits in 125 groups. **Folded** as the Phase 1 check.
- **A2-A5.** Closed done-states for the rendering check, provenance (model, not a model, unknown), walk cache (no
  longer needed) and NOTICE (after open decision 3). **Folded.**

## Files the plan names

planning/active/task_plan.md
planning/active/findings.md
planning/active/progress.md
data/tune/CH_spawn_summary.csv
data-raw/known_spawning_read.R
data-raw/parameter_sets_read.R
data-raw/parameter_sets_score.R
data-raw/parameter_sets_spawn_score.R
data/tune/parameter_sets/ch_sets.csv
data/tune/parameter_sets/ch_set_methods.csv
data/tune/parameter_sets/ch_spawn_known.csv
data/tune/parameter_sets/ch_spawn_presence.csv
data/tune/parameter_sets/ch_spawn_scores.csv
data/tune/parameter_sets/ch_spawn_by_group.csv
data/tune/parameter_sets/ch_spawn_run.csv
research/parameter_sets.md
R/set_rule_in.R
tests/testthat/test-set_rule_in.R
R/compare_rules.R
R/link_segments.R
R/tune_grid.R
R/build_record.R
R/db_latency.R
inst/NOTICE.md
CLAUDE.md
NEWS.md
