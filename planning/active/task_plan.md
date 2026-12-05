# Task: Score chinook spawning rules against bcfishpass's known spawning reaches (#323)

**If we do it:** the chinook spawning rules in bcfishpass's example parameter sets, link's `default` and any tuned
spawning rule are scored against where chinook are known to spawn, so a reader can see how each compares. **If we
never do:** chinook spawning stays the one stage whose habitat definitions nobody has scored, because the
electrofishing records the tuning reads carry no chinook spawner evidence.

#276 scored the example sets on chinook rearing; it could not score spawning (`CH_spawn` is `no_response`,
`data/tune/CH_spawn_summary.csv`). bcfishpass's known-habitat file, `data/user_habitat_classification.csv`, holds
1,949 chinook rows in 126 groups at bcfishpass `7bafb952`, spawning in 125 of them: a response that says where
chinook spawn and almost never where they do not.

## Decided at the gate

No plan gate in this pane: this park was dispatched by the coordinator, so these are the drafting session's
decisions (mechanism, promoted), for the coordinator's plan gate to read. A Plan review ran before the baseline
(`review-plan.md`); what it changed is folded in below and marked "(review)".

- **Network: link's minimal network** (`fresh_default_minimal`, run `20261102_203300-60ab009d`, on this Mac's
  database through `PGSERVICE=fresh_local`), the network the published tables are tuned on since 2026-11-13. The
  full network is not scored.
- **link's `default` is regenerated, never read from its stored flags.** link's second stage overlays this same
  known-habitat file (link's copy matches bcfishpass's at `7bafb952` row for row, the review measured), so stored
  `spawning` flags would score the response against itself. Its third stage touches only rearing (no spawning rule
  carries `requires_connected`, and `cluster_spawning` is FALSE for CH), so the predicate is the whole spawning rule.
- **(review) The predicate is compiled directly** with `fresh::frs_habitat_predicates()` on link's `configs/default`
  at `193cb8aa`, no near-river table, gated by `accessible AND access_ch > 0` as `knw_link_segments()` gates.
  `knw_compare_rules()` is not used: it stops for CH on fresh 0.57.1 because it passes no `near_river_lfid` (filed
  as #355). The fresh version and the compiled text's md5 go in the run record and a test.
- **bcfishpass's sets are rendered from their SQL** (`load_habitat_linear_ch.sql` at `7bafb952`), as #276 rendered
  rearing. **(review) The rendering check is by reason, not equality:** `example_newgraph` and link's `default`
  differ by design on a width of exactly 4 m (bcfishpass `>`, fresh `>=`), negative gradients (fresh's floor of 0),
  the stream-line test (`waterbody_type IS NULL` against `waterbody_key IS NULL`), species presence (bcfishpass's
  table against link's) and groups bcfishpass's method file does not list (KUSR); every disagreeing segment is
  classed by these reasons and counted, and only an unexplained one stops the script. `example_newgraph` is its own
  row.
- **The spawning ladder is `knw_tune_grid(<link default CH row>, "spawn")`**: no `CH_spawn_tune.csv` exists, so the
  issue's "published spawning ladder" is read as the grid the tuning would score. **(review) On segments** a ladder
  rule replaces the stream-line branch; the river-polygon branch is fresh's R rule with the ladder's gradient and
  the width bypass kept (under MAD rules too); other segments are out; MAD is `mad_pick` with the parent fallback;
  width is link's segment `channel_width` for every rule. `0320`'s `extra = default_tuned` adds no CH spawning rule.
  **(review) The ladder is reported as a capture-footprint frontier with no "best"**, since the best of many rules
  on the same groups flatters itself.
- **Only aggregates are tracked**, by rule, group and source, never the reaches, which every run re-reads over
  HTTPS at the pin; whether even aggregates may be tracked is open decision 3.
- **Nothing is graded, compared or published**: every output is under `data/tune/parameter_sets/`, which `0325`,
  `0330` and `knw_thresholds_table()` never read, so no settings-register row is needed (#276 added none).
- **Not a member re-check**: #323 is an umbrella member (#139, `track:baselines`), not a move with batches.

## Open decisions

1. **The test a presence-mostly response can support** (the issue's step 1; written into the research file and
   committed before any score). Measured while drafting: by length the spawning reaches are about 6,444 km of
   Pacific Salmon Foundation (PSF) lines against 100 km of FISS spawning points (999 short stubs), so a length
   reading is a reading of the PSF lines. The example sets nest inside each other (3 % inside 4 % inside 4.49 % on the
   same size tests), so a test must not simply reward the stricter rule.
   - **(a) Recommended (revised by the review): capture minus footprint.** For each rule, group by group and summed:
     the share of known spawning it draws (km of lines and count of points, by source) minus the share of the
     accessible stream km it draws in the same groups. 0 is no better than drawing the same km at random; higher is
     better. Two rules are compared by their paired difference, said to differ only where it passes one SE from a
     bootstrap over groups. For a looser rule against a stricter one inside it, the known km per km in the km the
     looser rule adds, against the background rate, says whether the extra km is better than random. The ratio of
     the two shares is reported beside it, not used to rank. The 22 reaches marked not spawning are reported, not
     scored. The headline is on all sources unless Phase 1 finds the PSF lines drawn on a habitat model's output or
     cannot tell, in which case the FISS points alone are the headline and the PSF lines the second reading.
   - **(b) Capture alone, at a fixed footprint:** each rule's share of known spawning drawn, compared only among
     rules drawing within a band of km around `default`'s. Simpler, but it drops most of the ladder.
   - **(c) Find absences first:** read NuSEDS streams with zero counts and the Province's fish observations for
     spawner absences, and score as the tuning scores (held-out deviance), in a separate issue; #323 would report
     only Phase 1's readings.
2. **The ladder's exception rules** (review): (a) recommended, score the 168 rules without an exception and say why
   the near-river exception, designed for rearing, is left out; (b) score all 7,224, where the walk cache holds the
   segments' walks on the current walk md5 and flow load, and walk the rest.
3. **What may be tracked, and what replaces #76** (review): #76, which held the terms of bcfishpass-derived and
   other unsettled sources, is deleted (GitHub answers 410), while `inst/NOTICE.md`, `CLAUDE.md` and #139's member
   row still cite it, and the known-habitat file is bcfishpass database content (ODbL) carrying PSF's own terms.
   (a) Recommended: track per-group aggregates by source under NOTICE's "Terms not yet settled", open a new issue
   for those terms and point NOTICE, `CLAUDE.md` and #139 at it; (b) track only totals over all groups; (c) track
   nothing derived from the file and report the numbers in the research file alone. Phase 2 writes no tracked
   table until this is answered.

## Phase 1: The known reaches, where they come from, and where they fall

- [ ] `data-raw/known_spawning_read.R`: read bcfishpass's `data/user_habitat_classification.csv` and
  `data/wsg_species_presence.csv` over HTTPS at `7bafb952` (as `data-raw/parameter_sets_read.R` reads
  `parameters/`), keep chinook, and stop unless the spawning × rearing cross-tab is 1,892 (1, NA), 1 (1, 1),
  19 (-1, -1), 3 (-1, NA), 23 (NA, 1), 11 (NA, -1), with spawning in 125 groups; record link's copy as identical or
  not
- [ ] Read each source's provenance from bcfishpass's docs and history and PSF's Pacific Salmon Explorer metadata:
  how FISS points became reaches, how PSF drew its lines; record one of three outcomes per source (drawn on a
  habitat model, not drawn on one, unknown) in `findings.md`, and PSE's data terms from its own catalogue record
- [ ] (review) Lay the reaches alone on the minimal network (no rule): merge overlapping reaches within and across
  sources, take overlap km per segment, count a FISS stub at its midpoint, and count known km and points by branch
  (stream line in no waterbody, river polygon, connector 1400/1410/1450, lake, wetland, other), by access, on no
  segment, and in groups each presence table marks absent; record the two presence tables' disagreements
- [ ] Hold the counts in `findings.md` until open decision 3 says what may be tracked

## Phase 2: The test, committed before any score

- [ ] Write the tracked aggregates open decision 3 allows (`ch_spawn_known.csv`, `ch_spawn_presence.csv`), or none
- [ ] (review) `research/parameter_sets.md`'s "## Spawning" becomes `### The spawning readings` and
  `### The spawning verdict rule` (headings no other block carries), per the owner's answer to open decision 1:
  the common-group reading and each set's own groups, a coverage floor (as #276's 29 of 45) and whether
  `example_testing` is scored, branch-matched denominators (stream lines and river polygons read apart, connectors
  out, known km on inaccessible segments, lakes, wetlands or no segment out and reported), and the headline when
  provenance is unknown. Commit it alone, before any score

## Phase 3: The rules on link's segments

- [ ] `.set_rule_in()` gains `stage = "spawn"`, read clause by clause against the SQL at `7bafb952` first: gradient
  at most `spawn_gradient_max`; in a `cw` group a width over `spawn_channel_width_min` (strict) and at most the max,
  or a river polygon; in a `mad` group a MAD over `spawn_mad_min` or stream order 8 or more; stream lines in no
  waterbody and river polygons; only in groups bcfishpass's presence marks chinook and its method file lists; the
  columns it needs (river-polygon and no-waterbody flags, stream order, access) named in `cols`
- [ ] Tests in `tests/testthat/test-set_rule_in.R`: each clause, river-polygon segments of any edge passing, a NULL
  width failing even on a polygon, a width of exactly 4 failing, an unlisted group drawing nothing; each restored
  bug turns a test red
- [ ] The compiled `default` predicate (fresh, no near-river table) with its md5 pinned in a test that compiles it
  under the installed fresh
- [ ] `data-raw/parameter_sets_read.R` recomputes `spawn_rule_id` on the spawning groups and rewrites `ch_sets.csv`'s
  `spawn_scored` and `spawn_why_not_scored`; its rerun leaves every other byte of #276's tables unchanged (checked)

## Phase 4: Score

- [ ] `data-raw/parameter_sets_spawn_score.R` (database on this Mac, `PGSERVICE=fresh_local`): refuses a dirty tree,
  a spawning verdict rule not committed (pickaxe on its own heading), a schema built by another run
  (`knw_build_record()`), a remote database (`knw_db_latency_check()`) and a database without
  `fwa_stream_networks_discharge`; re-reads the reaches over HTTPS; reads the segments of the scored groups
  (`knw_link_segments(gradient = "segment")`, fwapg's MAD on `linear_feature_id`); renders each set (each MAD
  source), link's regenerated `default` and the ladder (per open decision 2); and computes the verdict rule's
  readings by group and summed, with the bootstrap over groups
- [ ] The rendering check classes every segment where `example_newgraph` and `default` disagree by B1's reasons and
  stops only on an unexplained one
- [ ] Outputs: `data/tune/parameter_sets/ch_spawn_{scores,by_group,run}.csv`, log
  `scripts/logs/habitat/<yyyymmdd>_parameter_sets_spawn_score.txt`; the run record carries the bcfishpass, link,
  fresh and knowledge versions or commits, the predicate md5, the schema's run, the flow load, the presence source
  per group, the rendering differences by reason, and every count the caveats quote

## Phase 5: Report

- [ ] `research/parameter_sets.md`: a plain-language walk (what the rules do, what was asked, how it was judged,
  what came back), the table and the ladder's frontier, the caveats (for spawning the segment predicate is the
  whole model in both bcfishpass and link, stage 2 aside; a presence-mostly response; provenance by source; survey
  effort clusters where people looked; link's access gates every set; long minimal-network segments); header and
  status updated
- [ ] `inst/NOTICE.md`, `CLAUDE.md`'s `data/tune/parameter_sets/` bullet and #139's member row per open decision 3
- [ ] `NEWS.md` bullet under the development heading

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: `test-set_rule_in.R` pins the spawning predicate clause by clause and the compiled
`default` by md5; the scripts stop unless the known-reach cross-tab matches bcfishpass's file, the verdict rule was
committed first, the schema's run is the published one and every `example_newgraph`/`default` difference has a
listed reason; every number in the research file is read from the tracked tables, the run record or `findings.md`;
`lintr` per file against `origin/main`.
