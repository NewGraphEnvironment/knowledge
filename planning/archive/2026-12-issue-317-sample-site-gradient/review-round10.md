# Review round 10 (staged diff10_all against HEAD c1d69eeb; round 9's fixes)

## Checklist read

I read the index (`code-check-python.md`, `-r`, `-shell`, `-spatial` and `code-check.md`) and the H3 prose of
`code-check.md`'s `## Mechanisms`. Four of those sections bear on round 9's findings, and I read them closely:
- "Zero-length, empty, and unset are three different things"
- "A fix lands in one of two callers that share a harness"
- "Written data outlives the fix"
- "One fact derived twice"

The index has no `writing.md`, so a prose finding would name a mechanism where one fits and `none` where none does.

What I ran and read, all read-only:
- The per-site table `data/sample_site_gradient/20261202_sample_site_gradient.csv`, filtered to the main population
  (`stream_branch`, `source == "layer"`, `!in_fdis`, `dated`, non-NA `parent` and `meas`): 24,216 rows.
- link 0.78.1's `default`, `default_tuned` and `default_minimal` configs (`config.yaml` and
  `parameters_habitat_thresholds.csv`).
- `R/tune_grid.R`:70-82.
- `data/tune/<key>_tune.csv` for the seven keys (`grad_max`).
- The staged gradient log and class log.
- Every line of `research/field_gradient.md` that is in neither HEAD nor diff9's added lines: exactly the round-9 fix
  lines (15-17, 65-66, 70-73, 252, 258).

## Clean

All seven of round 9's findings are resolved. No fix introduced a wrong number or a claim beyond its source, and none
contradicts another sentence in either research file or in the logs.

Two observations, neither a finding:
- At 3 of the 24,216 main sites the minimal parent is shorter than the full segment, by 1.0 m on 84.7 m and by under
  1 m on the other two. They read as the same segment, not a shorter one, so "the same segment or a longer one"
  (:16, :72) stands.
- The script still cuts `length_class` on the raw length while `coverage` drops lengths of 0 or below (round 9's
  finding 2). The prose now discloses this ("217 of them recorded as 0 m"), and every number matches the log. The one
  negative length sits in the `<NA>` length class: 2,393 there, against the "2392 with none" in the log. No sentence
  cites 2,393.

## Round 9's findings: resolved?

| # | finding | fix | resolved | new error in the fix |
|---|---|---|---|---|
| 1 | the minimal parent called "longer" | :15-16 "which at about half the sample sites is the same segment and at the rest a longer one"; :72 "the same segment or a longer one" | yes | none. T: equal within 0.1 % at 11,677 of 24,216 (48.2 %; exactly equal at 11,388, 47.0 %); longer at 12,536; shorter at 3, by at most 1.0 m |
| 2 | `length_class` keeps the raw length; 217 zeros in `[0,50)` | :258 "the 1,162 under 50 m, 217 of them recorded as 0 m, rank at 0.655" | yes, by disclosure | none. T: 1,162 in `[0,50)`, 217 at exactly 0, all in it; G `[0,50)` published 1,162, 0.655. :251 "218 a length of 0 or below" stays the coverage set (217 + 1 negative) |
| 3 | class log named a gone table md5 | class log rerun, header restamped | yes | none. Header md5 `9ff69418298664f7f0a6b4bd71edc6e1` = `md5` of the table on disk; knowledge `c1d69eeb` = HEAD; staged diff of the class log is the two header lines only |
| 4 | the step list omitted 13.49 % | :65-66 "and for bull trout rearing also the 13.49 % of link's tuned variant" | yes | none. `BT_rear_tune.csv` `grad_max` holds 0.1049 and 0.1349 among 13 limits; `default_tuned` BT `rear_gradient_max` 0.1349 with a MAD floor (`rear_mad_min` 0.043), which is what `tune_grid.R:80` needs; no other key's tune file holds a limit outside the grid + stated defaults (GR +0.0349, ST and WCT +0.0849, BT_spawn, CH and CO none) |
| 5 | full-segment cut list | :70-71 "falls, crossings, other barriers and gradient barriers, at each species' highest fish record on each line, and at the ends of hand-classified habitat" | yes | none. `default` `break_order`: observations, gradient_minimal, falls, barriers_definite, habitat_endpoints (DRM/URM from `user_habitat_classification`), crossings; `observation_breaks: top_per_species` ("each present species' farthest-upstream observation" per line). `default_minimal`: gradient_minimal, falls, barriers_definite, so :72-73 "cut only at barriers and access gradients" holds |
| 6 | README "every rule reads" | README:37 "how closely the gradient link's rules read follows slopes crews measured" | yes | none; no quantifier left |
| 7 | 198-1,833 m unlabelled | :252 "(198 to 1,833 m for the middle 80 %)" | yes | none. T and G p10 197.92, p90 1,832.95 |

## Enumeration

Task 2: a grep of both files for longer, always, every/each rule, every fish, fish record, at every, every
habitat, every gradient and minimal parent.

| file:line | claim | source and value | verdict |
|---|---|---|---|
| field_gradient.md:14 | every gradient limit in link's habitat rules is a limit on an Atlas slope over a stretch | L thresholds: every non-NA `*_gradient_max` (round 9) | ok |
| :15-16 | the minimal parent is the same segment at about half the sample sites, a longer one at the rest | T 11,677 / 24,216 same; 12,536 longer; 3 within 1 m | ok |
| :36-37 | the minimal parent against the full segment makes little difference | G 0.668 / 0.672 | ok, and consistent with :16 |
| :63-66 | the tried limits | `data/tune/*_tune.csv` `grad_max`, every key | ok, complete |
| :70-71 | the full-segment cuts | L `default` `break_order`, `observation_breaks` | ok |
| :72-73 | minimal parent: same or longer; cut only at barriers and access gradients | T; L `default_minimal` | ok |
| :213-215 | the model averages over "a much longer one at most sites" | T coverage ≤ 0.5 at 79.2 % (round 9) | ok |
| :219 | published gradient = full segment read through its minimal parent | CLAUDE.md, spec :358 | ok |
| :240-241 | full segment ranks a little better than its minimal parent (0.672) | G | ok |
| :250-251 | median 100 m, 75 to 320 m middle 80 %, 2,392 none, 218 at 0 or below | G percentiles line; T 2,392 NA, 217 zero + 1 negative | ok |
| :251-252 | published median 696 m (198 to 1,833 m middle 80 %) | G 696, 197.92, 1,832.95 | ok |
| :255-256 | 250 m to 4 km 0.651 to 0.683; 113 longer at 0.511 | G parent-length block; T 113 over 4,000 m | ok |
| :257-258 | 50-100 m 0.535, 100-200 m 0.662, longer 0.671; 1,162 under 50 m (217 at 0) 0.655 | G length block; T | ok |
| :258-259 | past segment top 0.651, the rest 0.676 | G 7,938 / 16,278 | ok ("the rest" includes no-length sites, literally true) |
| :276 | only the gradient part of each rule is read | class species BT, CH, CO, GR, ST, WCT each have a gradient limit | ok |
| :310 | "not always exactly" | G layer vs FDIS 0.977 | ok |
| :335-337 | coverage leaves out no length and 0 or below | script, G | ok |
| :189, :358 | the published gradient is the minimal parent's (`knw_parent_read()`) | spec | ok |
| README:37 | the gradient link's rules read; 0.58 / 0.685; 0.668 on 24,216; a median fifth; coverage hardly changes agreement | P, G, T 0.192; G coverage strata 0.636-0.680 | ok |
| class log :1-2 | UTC stamp, knowledge c1d69eeb, table md5 9ff69418… | HEAD, `md5` on disk | ok |

Neither research file has any other sentence saying the minimal parent is always longer, that every rule reads
gradient, or that link cuts at every fish record.
