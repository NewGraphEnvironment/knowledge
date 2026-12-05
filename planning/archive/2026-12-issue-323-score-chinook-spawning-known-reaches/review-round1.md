# Code-check round 1 (#323, branch against origin/main 3f725956)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: 11 headings read (A `data-raw/` script must load the source tree; `system2(stdout = TRUE)` warns on a
  non-zero exit; Postgres row order is never fixed; `stats::aggregate()` has three separate silent behaviours; `ifelse()`
  with an all-NA test; `match()` treats NA as a matchable VALUE; A database driver's value is not a base R type; A range
  total taken as the difference of two large running totals; Numeric routines that err at their edge, and `round()`;
  A `pkg::` call in a test passes `devtools::test()`; `on.exit()` at a script's top level never fires); 125 not read.
- code-check-shell.md: 1 heading read (Git plumbing calls whose default answers a different question); 76 not read.
- code-check-spatial.md: 5 headings read (FWA `upstream_route_measure` misses the next segment's start; FWA main flow
  is not edge type 1000 alone; A Freshwater Atlas main stem's downstream end; FWA lookup area follows watershed codes;
  A relation between FWA watershed codes is not a place); 96 not read.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped); the 25 other headings not read.

## What each token covers

Probes: `.ks_default_spawn_sql()` compiled in a scratch worktree on link `193cb8aa`'s `configs/default` (installed fresh
0.57.1) gives md5 `30a95253…`, the pinned value; the text it compiles is shown below. The rule-block guard was run in
the scratch worktree as written (both headings: one pickaxe hit, `43cec8f2`, blocks identical) and against a one-word
edit to the verdict rule block (`seed 323` to `seed 324`), which it refused. The known-habitat file was read from
link's copy at `193cb8aa` (md5 `b58398a3…`, which the Phase 1 log records as identical to bcfishpass's).

### (1) `.ks_default_spawn_md5`

Computed from: md5 of `.ks_default_spawn_sql()$cw` written with a trailing newline, that is, fresh's compiled cw
spawning text from link's `parameters_habitat_thresholds.csv` and `rules.yaml` (taken from LINK_REPO by `git archive`
at the pinned `link_sha`) under the installed fresh.

| what the guarded code reads | covered by the md5? |
|---|---|
| the predicate text evaluated in the database, `((s.edge_type IN (…) AND s.waterbody_key IS NULL AND s.gradient BETWEEN 0 AND 0.0449 AND s.channel_width BETWEEN 4 AND 9999) OR (s.waterbody_key IN (SELECT waterbody_key FROM whse_basemapping.fwa_rivers_poly) AND …))` | yes, byte for byte |
| the columns it names on `<schema>.streams` | no; the run pin (`knw_build_record()`) covers the build |
| `whse_basemapping.fwa_rivers_poly` (Atlas base table) | **no**, and nothing else does: it is not part of the build record, and the ladder's `in_rivers` reads the same table, so the ladder-default identity check cannot see a reload either |
| link's `parameters_habitat_method.csv` (the cw-only claim) | no; held separately (cw in every spawning group link models) |
| link's CH thresholds row, read again for `knw_tune_grid()` | no; held indirectly by the ladder default being identical to `link_default` |
| `pred$mad` | **no** (not used in any score, only compiled) |
| the access gate `acc` | no; from `knw_link_segments()`, covered by the run pin |

The token is close to the property here: the text it hashes is the text the database runs. The ladder-default identity
check is the stronger guard of the two.

### (2) The rule-block pickaxe and the dirty-tree check

Computed from: `git log -S"<heading>" -- research/parameter_sets.md`, its oldest hit, and `identical()` of the block
from the heading to the next `##`/`###` heading at that commit and in the working file; and `git status --porcelain`
over `R`, `DESCRIPTION`, the research file, the script and `ch_sets.csv`, `ch_set_methods.csv`,
`ch_spawn_presence.csv`.

| what the run reads | covered? |
|---|---|
| the two method blocks' text | yes; an edit inside either block is refused (probed) |
| the method text outside the two blocks (the `## Spawning` lead-in: the sets' spawning thresholds, the response counts) | no |
| the script's own method constants (`n_boot`, `seed_boot`, `floor_common`, `floor_own`, `edge_stream`, the set lists) against the text | no; only that the script is committed. They match the text today (2000, 323, 84, 20, the four stream edges) |
| `R/` and `DESCRIPTION` (via `load_all()`) | yes; untracked files under `R/` too, unless a user's git sets `status.showUntrackedFiles=no` (not set on this checkout) |
| `NAMESPACE` (read by `load_all()`) | no |
| the three input CSVs and the script | yes |
| LINK_REPO at `link_sha`, bcfishpass over HTTPS at `bfp_sha` | not by the tree check; both are content-addressed by their pins |
| installed fresh, RPostgres, the database | not by the tree check; fresh's output is the md5 above, its version recorded |

### (3) `.ks_uhc_read()`'s cross-tab

Computed from: the chinook rows' counts in six spawning-by-rearing cells (1892, 1, 19, 3, 23, 11), their sum equal to
the chinook row count, and 125 distinct groups with `spawning = 1`.

| what the score reads from the file | covered? |
|---|---|
| `species_code`, `spawning`, `rearing` | yes |
| `watershed_group_code` | only the count of spawning groups |
| `blue_line_key`, `downstream_route_measure`, `upstream_route_measure` (every reach's place and length: the score's numerator) | **no** |
| `source` (decides line or point, and FISS, PSF or other, so which reading a row feeds) | **no**; a source string outside `.ks_source_class()`'s lists silently becomes a line of class `other`. At the pin all 16 chinook sources are listed (checked on link's identical copy) |
| the file's bytes | no; Phase 1 logs the md5 (`b58398a3…`) and neither script asserts it |

## Findings

- **[severity: bug]** research/parameter_sets.md:19, :324-326 and NEWS.md:3 say that rules sizing streams by MAD
  score better than `default` ("rules that size streams by MAD score better than it"; "Rules that size streams by wet's
  MAD instead score better than `default` by the rule set beforehand, a little on the spawning lines and by more on the
  FISS spawning points"). By `ch_spawn_scores.csv` (common, stream), the 108 MAD ladder rules are better on the spawning
  lines in 17, level in 54 and **worse in 37**; on the FISS points they are better in 83, level in 11 and worse in 14. The
  research file's own detail (line 352) states the true direction: every rule that scores better is a MAD rule, at
  0.35 to 0.5 m³/s. The headline turns that around into a claim about MAD rules in general, and the table it gives does
  not hold for 37 of them. NEWS's "the sets trail it a little" also leaves out that `example_newgraph` is *better*
  than `default` by the verdict rule (+0.0005, SE 0.0002), which the research file does say.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/parameter_sets.md:358-359: "Every rule draws 0.90 to 0.95 of the reachable
  river-polygon length and 0.98 to 0.995 of the 4,352 km of known spawning there." Across every rule (common, river
  polygons, lines) footprint runs from 0.897 to **0.967** and capture from 0.980 to **0.999**: the ladder's `g<=0.3`
  rules draw 0.967 of the length and 0.9987 of the known spawning. The quoted ranges are those of the named rules
  (`example_cwf` 0.897/0.980 to `default` 0.949/0.995), not of every rule. The score range (+0.03 to +0.08) is right.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/parameter_sets.md:348-351: "The 1,357 km `default` draws beyond `example_fptwg`
  (gradients between 4 and 4.49 %) hold known spawning at 1.48 times the rate … (SE 0.44)". That pair's added length is
  1,270.1 km at gradients between 4 and 4.49 % *plus* the 87.0 km of segments exactly 4 m wide at any gradient (the
  `link_default` over `example_newgraph` pair in `ch_spawn_nested.csv`: 87.0 km, 0.27 km known, density 0.26).
  The gradient slice alone is `example_newgraph` over `example_fptwg`: 1,270 km, density 1.56, SE 0.47. Either the
  parenthesis or the numbers should change.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: bug]** research/parameter_sets.md:347-349 credits `example_cwf`'s deficit (−0.041) to "their stricter
  gradients". From `ch_spawn_by_group.csv` (common, stream), splitting at `example_cwf`'s method: `default` to the 3 %
  width rule (`width>=4|g<=0.03`) costs 0.062 of the known spawning and 0.036 of the length (−0.025), and `example_cwf`
  against that 3 % width rule, a difference only in its 55 MAD groups (fwapg's MAD), costs a further 0.050 and 0.035
  (−0.015). So about 0.015 of the 0.041 comes from reading fwapg's MAD in those 55 groups, not from the gradient. The
  sentence is right for `example_fptwg` and only partly right for `example_cwf`.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** data-raw/parameter_sets_spawn_score.R:55 opens the day's log with `file(log_path, "wt")`
  before the refusals at :68-83 (dirty tree, rule blocks) and the later ones (latency, build record, predicate md5,
  group split, one-to-one join, ladder identity, rendering check). Rerun on the same UTC day and refused, it truncates
  the tracked `scripts/logs/habitat/20261205_parameter_sets_spawn_score.txt`, the log the research file cites, and
  leaves a partial log under the normal name. CLAUDE.md requires a refused run to write under a `_refused` name, outside
  the patterns later steps read. data-raw/known_spawning_read.R:45 does the same before `.ks_uhc_read()`'s refusal and
  its other stops.
  - **Rule:** code-check.md "A guard that fails toward pass"

- **[severity: fragile]** data-raw/parameter_sets_spawn_score.R:252-255: the rendering check names a reason from a
  segment's attributes, never from which rule drew it. A disagreement on a segment exactly 4 m wide is called
  `width_exactly_4` even when `example_newgraph` draws it and `default` does not, the reverse of the difference by design
  (bcfishpass's strict `> 4` fails it, fresh's `>= 4` passes it). The same holds for `negative_gradient` and
  `no_atlas_waterbody_row`, whose designed direction is `example_newgraph` in and `default` out. On today's tables the
  direction holds where it is quoted (the nested table shows `default` contains `example_newgraph` on common stream
  lines, 87.0 km), but the guard would pass a disagreement in the wrong direction on river polygons or outside the
  common groups. Requiring each reason's direction (`a & !b` or `!a & b`) closes it.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** R/known_spawning.R:126-130 and :139-149: the comment says the cross-tab means "a moved file or
  a wrong read never reaches a score". It covers six counts and a group count, not what the score reads: the measures,
  `blue_line_key` and `source` (table (3) above). A read that shifts measures passes. A point whose measure parses to
  NA is dropped without a word: `.ks_point_seg()` returns NA and `point_n()` drops it, while `.ks_union()` refuses an NA
  line. A source string outside `.ks_source_class()`'s literal lists becomes a line of class `other`. The URL is pinned
  to a commit, so a moved file is not possible there. The file's md5 (logged by Phase 1) is the token that would cover
  the rest, and neither script asserts it.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: security]** planning/active/task_plan.md:20 and :110 name a machine-local libpq service entry, and
  line 110 also names the machine the run used (kind: local connection configuration). The repo is public. The repo's
  `CLAUDE.md` lets `planning/` name hosts, and `planning/archive/` already carries the same entry name in several
  issues, but the review brief's conventions and the global rule ("local env files … never to … `planning/`") do not
  allow it. The caller decides; the scripts and research text are clean.
  - **Rule:** none

Checked and clean, so not reported: every other number in "What came back for spawning" against the tracked tables (the
116 and 53 groups, the headline 1,432 of 1,531 km and 23,644 of 128,778 km, the six-row table to its printed
decimals, 17/62/89, the 65-rule frontier (no ties among the ladder's stream-line readings, so the rule text's "matches
or beats on both" and the code's strict dominance agree), `mad>=0.46`'s +0.032 and +0.045, 0.909 against 0.770, 12
river readings, `example_cwf`'s +0.036 (SE 0.009) there, `example_psf_fraser`'s 0.848/0.075/+0.773 (SE 0.029) against
0.959/0.149/+0.810 and −0.037 (SE 0.019), the not-spawning 29.5, 3.4, 1.0 and 21.3 km, 4,401 of 6,508 km, the 278 m
median, 87 km and 0.27 km, 1,893/125/22, `example_testing`'s 7 groups, `example_cwf`'s 55 MAD groups); `.set_rule_in(stage
= "spawn")` against bcfishpass's `load_habitat_linear_ch.sql` at `7bafb952` (strict width floor, river exception with
the width cap, MAD over the floor or order 8 or more with no MAD cap, the waterbody filter, the presence and method
inner joins; its river test reads `fwa_waterbodies` type R where the SQL reads `fwa_rivers_poly`, and the rendering
check's zero unexplained disagreements shows the two agree on the scored segments); the scorer's readings, branches,
group sets, bootstrap and verdicts against the two committed blocks.

index, diff and changed files read from file
