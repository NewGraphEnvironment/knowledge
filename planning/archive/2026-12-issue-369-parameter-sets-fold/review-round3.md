## Checklist read

- `research/parameter_sets.md` (new, all 307 lines), `research/README.md` row, `NEWS.md` bullet, `planning/active/task_plan.md` ("Decided at the gate"), `review-round1.md`, `review-round2.md`, the old file (452 lines), and `git diff 066b75dd 837c62d0 -- research/ NEWS.md` (the round-2 changes).
- Mechanisms re-read in `soul/conventions/code-check.md` ("A guard's scope, escape hatches, and remedies", "One fact derived twice", "A proxy is not the property") and `writing.md` ("A number says what it is of, in the sentence that carries it", "Check that each guard covers the set its sentence names", "State each claim by the code's definition").
- Tables recomputed (Python, from the tracked CSVs): `ch_rear_{scores,by_group,agree,cw_mad,run}.csv`, `ch_sets.csv`, `ch_set_methods.csv`, `ch_spawn_{scores,by_group,known,nested,presence,run}.csv`, `CH_rear_{summary,honest}.csv`.

## Enumeration (1)

Walked: 53 prose sentences outside the three frozen blocks (header, Short answer, The sets, What is scored, What came back, Spawning preface and results, Caveats, Specification), 9 tables (about 56 rows, each cell against its CSV), the README row (6 claims) and the NEWS bullet (3 claims). Each was given its population, branch, source and comparison base and checked.

Confirmed against the tables (no defect):

- Rearing: 210 to 262 behind and 2.4 to 2.9 SE (2.44 to 2.92); `seeds_in_region` 0, `boot_region_share` 0, `n_boot` 200; the 11-row rule table; the set-row table (visits, chinook, behind, SE, against `default`); the fold table (every min and max of the set rows); "behind it on four of five folds" for every set row individually.
- Only `cwf_wet` (1.029 SE) and `allmad_wet` (1.010 SE) exceed one SE from `default`.
- 16 no-fwapg groups = `example_cwf`'s width groups = `example_psf_fraser`'s unlisted groups (set equality on `ch_rear_by_group.csv`).
- Round-2 29-group table, from `ch_rear_run.csv`: 1050.0/229.5/78.4 (`psf_own_dev_wet`, `_wet_diff`, `_wet_se`), 1090.8/270.4/82.2 (`psf_own_fwapg_diff` 270.36794, `psf_own_fwapg_se` 82.160606), pick 820.4, `default` 1081.1, null 1112.3. Each also equals the by-group sums over the 29 listed groups.
- 16 unlisted groups within 3 units of null (max 2.75 wet, 2.24 fwapg); +28.3 in the 29 MAD groups and +0.8 in the 16 width groups; the cw/MAD table (26/19, 15/14, 29.1/25.1, −12.4/29.1).
- Agreement table cells against `ch_rear_agree.csv`; 1.5 %, 8.4 %, 12.9 % (24/1,562; 39/464; 84/651) and their order against the labels.
- The sets: five rule ids (R1..R5), all at width at least 1.5 m or MAD above 0.28 and at most 100; gradients 5/5/5.49/5/5; MAD/width counts; 1,539, 1,082, 48 % (2,318/4,858), 2 waterbody-line visits.
- Spawning: the 6-row score table; ladder rows 0.892/0.131/+0.761 and 0.938/0.163/+0.775 and FISS 0.909/+0.160/0.029; ladder counts 17/99/28/0 with MAD and width splits; 0.032 and 0.045 (0.0316, 0.0454); river polygons 0.897 to 0.967, 0.980 to 0.9987 of 4,351.8 km, +0.031 to +0.083, 12 distinct readings; psf on 53 own groups +0.773 (0.029), worse than `default` by 0.037 (0.019); 87 km and 0.27 km (`ch_spawn_nested.csv`); 1,270 km, 1.56 (SE 0.47); `example_cwf` on MAD in 55 of the 116 common groups; 1,893 / 125 / 22; 4,401 of 6,508 km (6,508.4 total; 4,395.4 + 5.8 river polygon).
- README "score worse": `example_fptwg` (−0.0051/0.0046), `example_cwf`, `example_psf_fraser` on 53 own groups each pass one SE.

## Re-derivation of the round-2 changes (2)

All twelve changed sentences re-derived. Header "on link's minimal network" holds. "29 groups with a value" and "over the 45 groups" in the short answer match the cw/MAD table. "Five of bcfishpass's six" matches `ch_thresholds` (ccira FALSE). "(bcfishpass reads its own segments')" holds. "(set against pick)" holds: `against == "pick"`, `rule_only` is the pick. "8.4 % and 12.9 %" labelling and order are now right. "example_testing and example_ccira are not scored" holds. "so on stream lines known spawning lies on segments steeper" holds (stream, lines_all); on river polygons the same pair adds only 0.019 length and 0.004 known spawning, so the qualifier is needed. "the known length (4,401 of 6,508 km)" is correct. The removed `.set_rule_in()` line is cited by no file (grep over `R/`, `tests/`, `data-raw/`, `inst/`, `CLAUDE.md`, `scripts/README.md`).

## Copies of a changed fact (3)

The copies agree: 29.1/25.1 (short answer and cw/MAD table); 45 and 29 groups; 17/99; 0.935/0.184/+0.752; 210 to 262; "five rules, four scorable" (file, README row); 1,322.7/1322.677; the region counts. No copy is left with the pre-fix wording.

## Frozen blocks and references (4)

Using the scripts' own logic (`rule_block()` at `data-raw/parameter_sets_score.R:66-73`, `block()` at `data-raw/parameter_sets_spawn_score.R:80-86`), run in R:

- `identical()` is TRUE for the rearing block against `6464baa6:research/bcfishpass_parameter_sets.md` (38 lines), and for the spawning readings (53 lines) and verdict rule (27 lines) against `43cec8f2:research/parameter_sets.md`.
- Each block is followed by a `##` or `###` heading: `## What came back`, `### The spawning verdict rule`, `### Spawning results`.
- `^### The verdict rule` matches exactly once. Each spawning heading occurs once as a whole line.
- `git log --follow -S` and `git log -S` still return `6464baa6` and `43cec8f2`.
- `research_check.sh` prints OK (2,986 words). `--added origin/main` prints nothing.
- Pointers resolve: `CLAUDE.md:226`, `scripts/README.md:596`, `research/habitat_literature.md:122,125` ("Spawning", the 116 groups, 0.761 and 0.775 rows), `data-raw/parameter_sets_{read,score,spawn_score}.R` header and `rule_file` citations.

## Findings

**[severity: fragile] research/parameter_sets.md:275 and 287-289 (also 300).** Populations dropped by the fold, and two km figures for river-polygon known spawning that a reader cannot reconcile.
- Line 275, "The ladder against `default` (each row counts the 168 rules):", lost the old "(common groups; ...)". Its counts (17/99/28/0) hold for the 116 common groups only. The same file holds a second ladder on the 53 own groups, with different counts and 170 rules. Line 258's "116 common groups" governs the first table, not this one.
- Line 287 says "every rule draws 0.90 to 0.97 of the length and 0.98 to 0.999 of the 4,352 km of known spawning". The old text said "of the reachable river-polygon length", and the population is the 116 groups (4,351.8 km, accessible).
- Line 300 gives "4,401 of 6,508 km" for river polygons, which is all 125 groups, accessible or not.
- The file never says why two figures describe "known spawning on river polygons". The 4,352 is accessible, in 116 groups. The 4,401 is accessible plus 5.8 km inaccessible, in 125 groups.
- Fix: "(116 common groups; ...)" on line 275, "of the 4,352 km of accessible known spawning in the 116 groups" on line 287, and "(all 125 groups, accessible or not)" on line 300.
- **Rule:** `writing.md`, "A number says what it is of, in the sentence that carries it"; `code-check.md`, "One fact derived twice".

**[severity: fragile] research/parameter_sets.md:13 and 25.** The headline and the "within one SE of `default`" sentence lost the direction and size of the two exceptions, and name a population wider than the scored one.
- The old text said "`example_cwf` and an all-MAD rule, both on wet's MAD, are ahead of it by just over one SE", and a later sentence added "by little more".
- By this file's own rule (verdict rule 2 for spawning, and the "Against link's `default`" paragraph for rearing, which says a set is better or worse than `default` "only where the difference is larger than one SE"), two of seven set rows score better than `default`. Line 25 says only that "all but" them "are within one SE", so a reader cannot tell the two are better, nor that the margin is 1.03 and 1.01 SE.
- Line 13's "bcfishpass's example rules" is also wider than the population scored. Two of the six sets are unscored: ccira has no chinook thresholds, and testing lists 1 of the 45 groups. The old headline said "example chinook rearing rules", and the old text gave "four of their rules cover enough of the 45 groups to score".
- Fix: add "(better than it by just over one SE)" at line 25, and "four of bcfishpass's example sets' rearing rules" or equivalent at line 13.
- **Rule:** `writing.md`, "Check that each guard covers the set its sentence names"; `code-check.md`, "A guard's scope, escape hatches, and remedies".

**[severity: minor] research/README.md:30.** The round-1 edit turned the base row's semicolons into commas ("every rearing set row behind the tuned pick by 210 to 262 (...), worse on fwapg's MAD than wet's, channel width against MAD by group (...)"). "Worse on fwapg's MAD than wet's" now reads as a property of every set row, but `example_fptwg` reads no MAD and `example_newgraph` is `default`. The file's sentence (line 25) correctly says "every set row reading MAD". Restore the semicolons, or write "every rearing set row that reads MAD".
- **Rule:** `writing.md`, "Check that each guard covers the set its sentence names".

**[severity: minor] research/parameter_sets.md:300.** The round-2 clause "so "not drawn on a habitat model" rests on PSF's report" puts quotation marks around a phrase that is not in the file. The frozen block says "neither the FISS points nor the PSF lines were drawn on a habitat model's output" (line 223-224). The unread record limits the PSF half only, since the FISS points are bcfishobs observations. The clause does not say which half. Write: "so that the PSF lines were not drawn on a habitat model rests on PSF's report".
- **Rule:** `code-check.md`, "A proxy is not the property".

Not findings (noted so they are not re-raised): "level (+0.8)" at line 157 gives no SE, but it is a sum over a subset and not a per-group verdict, and the old file said the same. `ch_sets.csv` `spawn_why_not_scored` for `example_psf_fraser` reads "draws in 54 of the 125", against the file's 53 own groups (`ch_spawn_run.csv` `groups_psf_own` 53). That is a tracked table outside this branch and the file does not quote the 54.
