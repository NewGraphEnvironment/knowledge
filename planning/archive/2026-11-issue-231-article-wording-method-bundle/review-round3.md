# Code-check round 3 (#231)

## Checklist read

- code-check-python.md: in full (nothing in the diff is Python).
- code-check-r.md: by heading, 7 read: "knitr and pandoc rewrite a caption: `fig.cap` is evaluated late, and `alt` copies it"; "`kable()` with no `format` writes a pipe table, and `kable_styling()` rebuilds it without `table.attr`"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it"; "`paste()` with a zero-length argument returns length ONE, not zero"; "`\<` and `\>` are word boundaries in R's default regex, not escaped `<` and `>`"; "A `data-raw/` script must load the source tree, not the installed package". 127 not read.
- code-check-shell.md: 0 read (the diff has no shell); 75 not read.
- code-check-spatial.md: 1 read, "FWA `upstream_route_measure` misses the next segment's start" (0240 cuts the span at max(upstream_route_measure)); 98 not read.
- code-check.md: the prose of all 14 H3s under `## Mechanisms`, tables and evidence blocks skipped; no standalone rule read.
- the shared writing.md: "State each claim by the code's definition" and "Check that each guard covers the set its sentence names", in full.

## Mechanism

Rounds 1 and 2 found the same thing twice. A property was measured on one member of a set, or held on the data at hand,
and the sentence then stated it for the whole set. Round 1: chinook rearing's pick is the best scorer, written as "each
slope limit". Round 2: slope limits print at one precision, written as "a slope". This round I checked every set claim
the branch added against each member of its set: the seven tuned keys (`data/tune/*_tune.csv`), `data/thresholds.csv`,
the code each register row names, and the rebuilt `method.rds` (its SVG text, labels and fonts). Two sentences still
hold for less than the set they name. Both are below.

## Findings

- **[severity: fragile]** NEWS.md:22 — "A slope limit prints at one precision in all of them." The rendered text holds
  today, but only because of the data. `vignettes/tuning-chinook-rearing.Rmd:71` formats limits with
  `signif(100 * g, 4)`. The methodology article's `rule_words()` (`tuning-method.Rmd:69`), its `#cuts` sentence (:452)
  and stream-splits' `lim()` (:52) use `signif(..., 3)`. All 11 slope values in `CH_rear_tune.csv` have three
  significant digits or fewer, so the two precisions print the same thing. A four-digit limit would print as 10.49 % in
  the chinook article and 10.5 % in the methodology picks table. Link's own BT rearing default, 0.1049, is one such
  value. No `stopifnot()` holds the sentence. This is the same mechanism as round 2: the sentence describes the output,
  and the code only makes it true for this data. A fix is to give the chinook `grad()` the same `signif(, 3)`, or to
  scope the NEWS line.
  - **Rule:** code-check.md "One fact derived twice"
- **[severity: bug]** inst/method/settings.csv:2 (`sentinel_min`), printed in the methodology article's step 1 settings
  as "No-value code in the electrofishing records: 9999". The code does not treat 9999 as one code. It treats every
  value of 9999 or more as no value: `is_sentinel <- function(x) !is.na(x) & x >= sentinel_min`, with `nodata(...,
  hi = sentinel_min - 1e-9)` (`scripts/0230-fdis-load.R:91,101,162-169`). Its own comment lists 9999, 9999.9 and
  99999, and `knw_fdis_span()` documents "a sentinel (9999 or more)". So the label names one member of the set the
  code defines (writing.md, "State each claim by the code's definition"). The note column says "codes", plural, but the
  article does not print it. A fix is a label such as "Least value read as a no-value code".
  - **Rule:** none

## Set claims checked (every changed sentence that quantifies)

| Sentence (file) | Set | Verdict | Build guard |
|---|---|---|---|
| "the choice is the close call that changes the fewest parts of `link`’s current habitat definition" (method step 7; pipeline.csv step 7 `does`) | every published key | holds: on all 7 keys, at 1 and 1.96 SE, the pick's departures are the region's minimum. `d_floor` never moved a pick. The code also passes over an allowance under 200 m, which the step's printed settings list as `d_floor` | none (by construction of `knw_tune_repick()`) |
| "From the close calls we take the one that changes the fewest parts …, and among those the best scorer" (method #se) | every key | holds, as above. `knw_tune_repick()` orders by departures, then `dev_heldout`. `d_floor` is the omitted step, which fired on no key | none |
| "Every close call changes all three parts on stream lines, so the choice is the best scorer of them all" (chinook) | CH rearing close calls (102) | holds: all have `departures == 3`, and the pick's `ddev_best` is 0 | `all(region$departures == 3)` |
| "for chinook rearing every close call changes all three parts" (stream-splits) | CH close calls on all 4 setups | holds | line 104 `stopifnot` over every setup |
| "the slope limit is the best fit for the slopes it was tuned on" (stream-splits) | CH rearing, minimal network | holds (round 1's fix) | follows from line 104 together with repick |
| "the exact habitat definition, all three parts at once, came back on …" (method step 8); "the recommended habitat definition, all three parts at once, in …" (chinook) | exact-rule counts | holds: `seeds_same_rec` and `boot_rec_share` (0320:487,491) count the exact rule | n/a |
| "A slope limit prints at one precision in all of them" (NEWS) | 3 articles' limit prints | **fragile**: holds on output only (see Findings) | none |
| "\"watershed group\", \"close call\", \"minimal network\" and \"grade\" are each defined in every article that uses them" (NEWS) | 3 articles × 4 terms | holds: each first use is defined in place. Method: watershed group :160, minimal :162, close call :275, grade :298. Chinook: watershed group and minimal network in the map caption, close call :275, grade :197/:388. Stream-splits: watershed group :164, minimal :158, close call :524, grade not used | none |
| "The three tuning articles" (NEWS) | the `tuning-` series | holds for the three in the index and navbar. The fourth, `tuning-bayesian-practice`, is the internal article and was not in #202's scope. Not flagged | n/a |
| "which no longer say \"rule\"" (NEWS: step names, settings labels, diagrams) | pipeline labels, settings labels, both SVGs in `method.rds` | holds: no "rule" in any label or SVG text | test-vignette-data md5 |
| "package names in code font there too, monospace in the diagrams" (NEWS) | registers' labels/inputs/outputs/scripts; SVG text | holds: no bare package name in those columns. Every SVG text node naming a package has `font-family="monospace"` (flow 8, lineage 11), and no sans node names one | none |
| "A fish habitat definition is the thresholds … in up to three parts" (method) | grid parts | holds: `departures` counts size, slope and allowance (`R/tune_grid.R:92`) | n/a |
| "Its minimal network cuts streams at barriers and at slopes a species cannot pass" (method); "at slopes chinook cannot pass" (chinook) | minimal network's cuts | holds: link `default_minimal` cuts at each modelled species' gradient barriers, falls and user-definite barriers. The lowest `access_gradient_max` is 0.15, which is chinook's, so every gradient cut is one chinook cannot pass | n/a |
| "its full network also cuts at road and rail crossings, at the ends of hand-mapped habitat and where fish have been observed, among other places" (method) | full network's cuts | holds (`observation_breaks: top_per_species`, crossings, user habitat) | n/a |
| "the habitat definitions here are tuned on it" (method) | published keys | holds: every `thresholds.csv` row has `link_run_uid` 20261102_203300 (minimal) | n/a |
| "a hop is one step of it, from a stream into the one it flows into" (method) | walk hops | holds: `hops` increments per jump from a line to its parent line (`ch_dist_profile.sql:172`) | n/a |
| "the door … gives it a stream line's test: not too steep, and either big enough or near a large river" (method) | door | holds: `door_ex = grad_ok AND (size_ok OR ex)` (`R/compare_rules.R:188`) | n/a |
| "a step of 1 multiplies the rate of catching by about 2.7" (method) | cloglog | holds (hazard × e) | n/a |
| "Trial run: largest coefficient other than a watershed group's" (settings) | smoke check 4 | holds: "no training fit's non-group coefficient (the nuisance terms and the rule)" | register test |
| `tuned_as` note: "compares it with `default` alone; `STRUCTURES=all` also runs every other through-wetland structure"; `structures` row (settings) | structures run | holds: `Sys.getenv("STRUCTURES", "reported")`, and `.knw_compare_structures()` maps "reported" to `tuned_as` and NULL to every structure the species has | register test |
| "No-value code in the electrofishing records: 9999" (settings) | sentinel values | **fails** (see Findings) | register test checks the value only |
| other relabelled settings rows (grid_*, gradient_col, fit, prior_sd, se_*, d_floor, era_breaks, dist_cap, q_default, curve_k, grad_clamp, grade_*, bridge_gradient, cmp_check_edges, link_default_flow, walk_q) | the code each names | hold | register test |
| "**grade** …, from 0 to 1, where 1 is as high as the top twentieth of reachable stream segments" (chinook) | grade | holds: `pmin(rate / q95, 1)` over accessible stream-branch segments (`R/grade.R`) | n/a |
| "Sites on the habitat that caught chinook" / "off the habitat" (chinook table) | rate rows | holds: `n_detect / n` of sites on rearing and on accessible non-rearing segments | `r_rec_in > r_dflt_in` |
| "At 1.96 … Of the close calls it takes the one that changes the fewest parts …: it keeps `link`’s slope limit … same near-a-river allowance" (chinook) | CH 1.96 pick | holds | 1.96 `stopifnot` block |
| "In one watershed group … the two habitat definitions differ in short pieces of small streams" (stream-splits) | map's two definitions | holds | `km_cls`/`small` guards |
| "Yet the two habitat definitions draw much the same habitat" (stream-splits) | setups' km | holds | `hab_spread < 0.03` |
| profile caption "the best habitat definition using each threshold value" (chinook) | panels' values | includes the allowance's "none" rows, which are not threshold values. Wording, not flagged | n/a |
| "its few thresholds on stream size and slope for chinook rearing" (chinook) | link's CH rearing | holds on stream lines. Link's near-river pair is on wetland-flow lines only, which the article states later. Not flagged | wetland-pair guard |
| 0240 header "a missing, zero or sentinel fished length gives none"; 0299 v3 description; research/fdis_export.md; CLAUDE.md span sentence | `knw_fdis_span()` | hold (it also gives none for a point with no measure or one beyond its top, which none of them denies) | n/a |
| data-raw comments "by the same function on the same line tops" | both checks | hold: both run the same `max(upstream_route_measure)` per blue line query | n/a |
| 0299 description assignment | `tables_v3$table == "fdis_sites"` | matches a row (0299:82), so the paste is not a silent no-op | n/a |

index, diff and changed files read from file
