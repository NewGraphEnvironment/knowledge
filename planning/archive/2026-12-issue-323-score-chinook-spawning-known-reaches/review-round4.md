# Code-check round 4 (#323, branch against origin/main 3f725956, HEAD c722929b)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check-r.md: 8 headings read (`vapply(..., USE.NAMES = FALSE)` strips ALL dimnames; Postgres row order is never
  fixed; `system2(stdout = TRUE)` warns on a non-zero exit; A `data-raw/` script must load the source tree;
  `on.exit()` at a script's top level never fires; `match()` treats NA as a matchable VALUE; `ifelse()` with an all-NA
  test; A range total taken as the difference of two large running totals); the rest not read.
- code-check-shell.md: none beyond the index (no shell changed since round 3; `system2` is covered above).
- code-check-spatial.md: none beyond the index (no spatial code changed since round 3).
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped); the other
  headings not read.

index, diff and changed files read from file

No repository file but this one was written. Nothing was run in the checkout: the tracked tables were read with R
from the scratchpad by absolute path, and bcfishpass's SQL at the pin was read through `gh api`. No database.

## Round 3's fixes

- **Frontier code.** `any(cl[-j] >= cl[j] & fl[-j] <= fl[j])` is the committed "the rules no other rule matches or
  beats on both", ties included. Recomputed from `ch_spawn_scores.csv` for all 16 cells (2 group sets x 2 branches x
  4 readings): the `frontier` column equals the definition in every cell (stream: common 65/37/69/3, own 84/23/84/2 on
  lines_all/points_fiss/lines_psf/points_psf; river polygons 0 in all 8). Counting the sets and `default` as "other
  rules" too gives the same counts in every cell, so the "other ladder rule" reading of "no other rule" changes
  nothing. No stream cell has a tie (168 distinct capture/footprint pairs, also at 9 decimals). The river ties are
  exact (12 distinct pairs).
- **Rerun.** c722929b changed only `frontier` in `ch_spawn_scores.csv`, on 826 rows, all river-polygon ladder rows
  (448 common, 378 own). Every other column is identical. `ch_spawn_run.csv`'s `knowledge_head` a50635a2 holds the
  fixed scorer, which is unchanged since then.
- **Published frontier counts.** The log prints 65, 37, 84 and 23 for the four stream cells it shows and "no rule" for
  the four river cells. Both match the column. The research file quotes only "65 rules on the lines" (common, stream,
  lines_all), which matches. Nothing published still quotes a river frontier.
- **Guarded blocks.** "### The spawning readings" (54 lines) and "### The spawning verdict rule" (28 lines) are
  byte-identical at 43cec8f2 and HEAD. 43cec8f2 is the only commit the pickaxe returns and is an ancestor of
  e2d9a80d.

## Enumeration: every claim in the candidate set, measured

All figures were read with R at HEAD c722929b. Common = the 116 common groups, own = `example_psf_fraser`'s 53. A
verdict covers every branch, reading, group set and rule family the sentence's words reach.

| where | claim | verdict |
|---|---|---|
| header | spawning readings and verdict rule committed at 43cec8f2 before any score | holds (see above) |
| header | producers, tables and logs named; a new minimal build stales the spawning tables | holds (files exist; run records `link_run`) |
| Status | `default` draws known spawning on stream lines far better than random | holds on both scored readings and both group sets (+0.752, +0.586 common; +0.810, +0.729 own) |
| Status | there fptwg and cwf score worse than it | holds on both scored readings (common only, the one set they are scored on). On the PSF-lines reading fptwg is "level with" (−0.0023 SE 0.0045); see finding 4 |
| Status | some grid rules score better | holds (17 lines, 99 FISS) |
| lead-in | ccira none; 3 % cwf, psf_fraser; 4 % fptwg, testing; 4.49 % newgraph, default | holds (`ch_sets.csv`) |
| lead-in | cw width over 4 m or river polygon; MAD over 0.46 or order ≥ 8 | holds (`spawn_rule_sql`, thresholds) |
| lead-in | link `default` read at 193cb8aa, the commit the published evidence was built on | holds (`link_sha` in every `*_grades_record.csv` is 193cb8aa) |
| lead-in | 1,893 spawning reaches in 125 groups; 22 not spawning | holds (`ch_spawn_presence.csv`) |
| Readings (guarded) | two thirds of the known length on river polygons | holds (4,401.2 of 6,508.4 km, 0.676) |
| Readings (guarded) | ≥ 84 reads cwf, fptwg, newgraph; psf_fraser ≥ 20 on own groups; testing 7 | holds (117, 117, 117; 54, and 53 with link presence; 7) |
| Readings (guarded) | common = spawning groups where every scored rule can draw | holds (recomputed set equals `groups_common_list`, 116) |
| Verdict rule (guarded) | frontier definition | the code now implements it exactly (above) |
| What came back, bold | `default` draws almost all the known spawning lines on stream lines | holds (0.935 common, 0.959 own) |
| What came back, bold | on under a fifth of the stream length | holds (0.184 common, 0.149 own) |
| What came back | "the 116 common groups, where cwf, fptwg, newgraph and `default` can all draw" | **wrong as worded**: they can all draw in 124 groups. The 116 are the ones of those holding known spawning (finding 1) |
| What came back | `default` = width ≥ 4 m, gradient ≤ 4.49 % | holds |
| What came back | 1,432 of 1,531 km (0.935) on 23,644 of 128,778 km (0.184), +0.752 SE 0.020 | holds (1,432.39/1,531.29; 23,644.4/128,777.6; 0.7518; 0.0199) |
| What came back | on stream lines fptwg and cwf worse; 17 better on the lines, 99 on the FISS points | holds on the two scored readings (common) |
| score meaning | random length scores about 0 | holds |
| score meaning | a rule drawing every known reach and nothing else scores close to 1 | holds on stream lines (0.988 common, 0.982 own). **On river polygons 0.808 common and 0.703 own** (finding 6) |
| score meaning | the response is almost never "not spawning" | holds (22 against 1,893) |
| stream table | all 6 rows x 9 values, cwf MAD in 55 groups, fptwg 4 % | holds to the printed decimals (e.g. cwf 0.824/0.112/+0.711/0.027/−0.041/0.017/0.634/−0.065/0.025; `mad>=0.46\|g<=0.3` FISS 0.909/+0.160/0.029; cwf MAD in 55 common groups; fptwg and newgraph cw in all 116) |
| The sets | newgraph = `default` but for 87 km of stream exactly 4 m wide; 0.27 km known spawning and no FISS point; better by a sliver | holds (87.0 km; 0.274 km; 204 = 204; +0.0005 SE 0.0002 "better"). River rows identical |
| The sets | fptwg worse; its stricter gradient gives up more known spawning than length | holds (fptwg against newgraph, the gradient alone: capture −0.0154 against footprint −0.0099; worse on both scored readings) |
| The sets | 1,270 km at 4 to 4.49 %, 1.56 times the background rate, SE 0.47 | holds (lines_all; FISS 3.83 SE 1.44, also "more") |
| The sets | cwf worse still; two differences not parted | holds (−0.041, −0.065) |
| ladder table | stream lines 17 (17, 0) / 62 / 89; stream FISS 99 (83, 16) / 21 / 48; river lines 28 (18, 10) / 14 / 126; river FISS 0 / 168 / 0 | holds, common, each row 168 |
| ladder | `mad>=0.46` at ≥ 20 % draws 0.909 of the FISS points against 0.770, on less length | holds (g 0.2, 0.25, 0.3 at 0.9094; footprints 0.163 < 0.184) |
| ladder | 4.49 → 30 % adds 0.032 of length and 0.045 of known spawning | holds (0.0316; 0.0455, lines_all) |
| ladder | frontier 65 rules on the lines; no single best | holds (common, stream, lines_all) |
| River | every rule 0.90 to 0.97 of the length, 0.98 to 0.999 of 4,352 km, +0.03 to +0.08 | holds on the cell it names (common, lines_all: 0.897–0.967, 0.980–0.9987, 4,351.8 km, +0.031–+0.083). The FISS scores are smaller still (+0.012–+0.018), so "hardly discriminate" holds on both |
| River | cwf "whose 3 % gradient leaves out more river length, is ahead of `default` there (+0.036, SE 0.009)" | **partly wrong**: level on the FISS points, and part of the lower footprint is its MAD test, not its gradient (finding 3) |
| River | 12 distinct ladder readings, by gradient alone | holds (12 pairs in each group set) |
| psf_fraser | 53 groups, MAD on fwapg, 3 %; 0.848 on 0.075, +0.773 SE 0.029; `default` 0.959 on 0.149, +0.810; worse by 0.037 SE 0.019 | numbers hold (stream, lines_all). **Branch dropped**: on river polygons psf_fraser is better than `default` (finding 2) |
| not spawning | 29.5 km stream lines, `default` 3.4, cwf 1.0; 21.3 km river polygons drawn by every rule | holds (common; 21.335 km min = max over every rule in both group sets) |
| Caveats | predicate is the whole spawning model in bcfishpass and link, but for link's second stage | **wrong about bcfishpass** (finding 5) |
| Caveats | 22 reaches; 4,401 of 6,508 km; median 278 m in the 125 groups | holds (`ch_spawn_known.csv`; run `stream_segment_median_m` 278.06) |
| Caveats | PSF lines' provenance; link's access gates every rule; fwapg width on order ≥ 2 | holds against the code (every rule `& acc`; `default` `in_default & acc`) |
| Specification | `known_spawning_read.R` reads at the pin, records link's copies identical or not, writes known and presence | holds |
| Specification | `parameter_sets_spawn_score.R` refusals and outputs | holds, except "`ch_spawn_run.csv` (... the counts the caveats quote)" (finding 7) |
| NEWS.md | "the 116 groups where cwf, fptwg, newgraph and `default` can all draw" | **wrong**: 124 (finding 1) |
| NEWS.md | 0.935 of the spawning lines on stream lines on 0.184; far better than random; fptwg and cwf worse; 17 better (99 on FISS) | holds (common, both scored readings) |
| NEWS.md | aggregates under NOTICE's unsettled terms, now #361 (#76 deleted) | holds (round 3 checked #361 open, #76 gone) |
| CLAUDE.md | sets, `default` by fresh, 168 exception-free rules; which script writes which table; aggregates only; on the database's host; promotion stales rearing, minimal build stales spawning | holds |
| CLAUDE.md | unsettled terms are #361; #76 deleted | holds |
| inst/NOTICE.md | #361 replaces #76 in both places; spawning aggregates are km and counts by group and source, never the reaches; most of the chinook length is PSF's lines | holds (round 3 measured PSF lines as 6,553.8 of 6,789.4 km) |
| log | every printed figure, the frontier lines, the "no rule" wording | holds against `ch_spawn_scores.csv` |

## Findings

- **[severity: fragile]** NEWS.md:3 and research/parameter_sets.md:322-323. Round 3's fix reads "In the 116 groups
  where `example_cwf`, `example_fptwg`, `example_newgraph` and `default` can all draw" (the research file says "the
  116 common groups, where ..."). By the code's own test (listed by each set's method file, chinook in bcfishpass's
  presence table and in link's), the four can all draw in **124** groups. The 116 are the ones of those that hold
  known spawning. The 8 others hold none: BBAR, JENR, KTSU, MFRA, TESR, TWAC, UJER, USKE (`ch_spawn_presence.csv`,
  `ch_set_methods.csv`). NEWS has no "common" to point the reader at the definition, so its count is wrong as it
  stands. Fix: "the 116 spawning groups where ...".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** research/parameter_sets.md:373-376. The `example_psf_fraser` bullet gives its stream-line
  figures (0.848 on 0.075 against 0.959 on 0.149) and then says "worse than `default` by 0.037 (SE 0.019)" without
  naming the branch. The bullet before it is "River polygons". On river polygons (own groups, spawning lines)
  psf_fraser is **better** than `default`: +0.026, SE 0.012 (`ch_spawn_scores.csv`; also in the log). Read alone, the
  bullet states one branch's verdict as the set's. Fix: "on stream lines".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** research/parameter_sets.md:371-372: "`example_cwf`, whose 3 % gradient leaves out more river
  length, is ahead of `default` there (+0.036, SE 0.009)". Two problems.
  - The verdict holds on the spawning lines only. On the FISS points cwf is "level with" `default` on river polygons
    (−0.0004, SE 0.011).
  - The cause is only part of the story. The ladder's `g<=0.03` rules, the 3 % gradient alone, draw 0.917 of the
    common river-polygon length. cwf draws 0.897. The other 0.020 (460 km) is cwf's MAD test in its 55 MAD groups:
    there a river polygon needs a MAD over 0.46 or order 8 or more. On score, the gradient alone is +0.021 ahead of
    `default` (0.0678 against 0.0465), so about 0.015 of cwf's +0.036 lead is not its gradient.

  The stream bullet says cwf's two differences are not parted. The river sentence parts them, the wrong way. Fix:
  "on the spawning lines", and drop the cause or name both.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"; code-check.md "A proxy is not the
    property" (a sentence describing a result is a claim about the criterion: compute it)
- **[severity: fragile]** data-raw/parameter_sets_spawn_score.R:337-343 and 368-372 against research/parameter_sets.md
  "### The spawning verdict rule" and the readings' last paragraph (both guarded). The committed rule scores two
  readings: the line reading on all sources (the headline) and the FISS points. It says the PSF points are
  "reported, not scored", and it defines no PSF-lines reading at all. The scorer still writes verdicts on
  `points_psf` and `lines_psf` rows in the tracked tables: `vs_random`, `vs_default` and `ch_spawn_nested.csv`'s
  `reading_of_added`.
  - Common, stream, `points_psf` (5 points): every set is "better" than `default`, and 41 ladder rules are "better".
  - Common, stream, `lines_psf`: fptwg is "level with" `default`, where both scored readings say "worse".
  - Nested `points_psf` rows read "less known spawning than random km" on 0 points with SE 0.

  The verdict column thus contradicts the committed "not scored", and it gives a reader of the CSV a verdict the
  method never licensed, including one that disagrees with the Status line's "worse". Fix: blank the verdict columns
  on the two PSF readings, or say in the results that they carry none.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (keyed to the outcome: what the rule
    licenses)
- **[severity: fragile]** research/parameter_sets.md:381-383: "The segment predicate is the whole spawning model in
  both bcfishpass and link, but for link's second stage, which overlays this same known-habitat file". At the pinned
  bcfishpass commit, `model/02_habitat_linear/sql/load_habitat_linear.sql` (lines 42-49) also overlays
  `user_habitat_classification` on its modelled `spawning_ch`: code 3 is known and not modelled, 2 is both, and −1,
  −4 and −5 are the known-not and absent codes. bcfishpass's spawning output, like link's, is therefore not the
  predicate alone. Leaving the overlay out is right for both, but the sentence says only link has one. Fix: "in both,
  but for the overlay of this same known-habitat file each applies afterwards".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a claim about another system is settled
    by reading that system's own account)
- **[severity: fragile]** research/parameter_sets.md:331: "a rule that drew every known reach and nothing else would
  score close to 1". Its ceiling is 1 minus the known share of the branch's length. That is 0.988 (common) and 0.982
  (own) on stream lines, but **0.808** (1 − 4,352/22,619, common) and **0.703** (own) on river polygons, where the
  known reaches cover a fifth to a third of the length. The paragraph is the general reading guide for both branches.
  Fix: "close to 1 on stream lines (about 0.8 on river polygons, where known spawning covers a fifth of the length)",
  or scope it to stream lines.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** research/parameter_sets.md:451 (Specification): "`ch_spawn_run.csv` (... and the counts the
  caveats quote)". Of the spawning caveats' figures only the 278 m median is in the run table. The 22 reaches come
  from `ch_spawn_presence.csv` and 4,401 of 6,508 km from `ch_spawn_known.csv`. The run's own known-line columns are
  other populations: river polygons accessible 4,395.4 km, and an on-segment total of 6,491.6 km. A reader checking a
  caveat against the run will not find it. Fix: name the tables each caveat figure comes from.
  - **Rule:** code-check.md "One fact derived twice" (one column name, different populations across files)

Code changed since round 3 otherwise clean: the empty-frontier branch of the log, the frontier vapply (no NA capture
in any cell, since every reading has a non-zero total in each group set) and the rerun's single-column diff. The
changed files carry no host, home path, port, service or client reference.
