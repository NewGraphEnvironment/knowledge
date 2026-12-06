# Findings — research/parameter_sets.md: fold into one topic statement under the research-file check's limits (#369)

## Issue context

`research/parameter_sets.md` is 5,125 prose words against the research-file check's 3,000 (`research_check.sh`, 2026-12-05). #276's rearing scores left it at 2,750; #323's chinook spawning sections (PR #362) took it past the limit.

The fold keeps the path, and every heading another file cites (`CLAUDE.md`, `NEWS.md`, `research/README.md`, `scripts/README.md` and the three `data-raw/parameter_sets_*.R` scripts name it, and `research/habitat_literature.md` cites its "Spawning" heading). It leads with what is now known for rearing and spawning together, and drops the sections stacked by the issue that added them; `research/README.md`'s row says what the file now covers. The next `/backlog-sweep` places it.

## The budget (measured 2026-12-06 at c8fd3ec6)

The check counts words on lines outside code fences that do not open with `|`. Of the file's 5,125:

| part | prose words |
|---|---|
| `### The verdict rule` (rearing; lines 106 to 143) | 500 |
| `### The spawning readings` (lines 237 to 290) | 804 |
| `### The spawning verdict rule` (lines 291 to 317) | 424 |
| frozen by the scripts' guards | 1,728 |
| everything else | 3,397 |
| budget for everything else (3,000 less the frozen) | 1,272 |

So the rest must lose about 2,100 words (62 %). Tables are free, so figures go into tables.

## What guards the file

- `data-raw/parameter_sets_score.R` (lines 66 to 85): `rule_block()` takes `### The verdict rule` to the next `##` or `###` heading, trailing blank lines trimmed; the oldest commit that holds that heading (`git log --follow -S`) must give the same block as now.
- `data-raw/parameter_sets_spawn_score.R` (lines 88 to 96): the same for `### The spawning readings` and `### The spawning verdict rule`, each heading required exactly once as a whole line, oldest commit by `git log -S`.
- Both scripts need the evidence or the database host, so neither runs on a fold; Phase 3 replicates the comparison.

## Cited by

`CLAUDE.md` (the path, line 226), `NEWS.md` (0.10.0, 0.9.x bullets), `research/README.md` (row), `scripts/README.md` (the verdict rule `research/parameter_sets.md` set first), `research/habitat_literature.md` (the path; "Spawning"), `data-raw/parameter_sets_read.R:23` ("The spawning readings"), the two score scripts above.

## Errors Encountered

| Error | Resolution |
|-------|------------|

## Phase 1 record (2026-12-06, before the rewrite)

First commits: rearing rule `6464baa6384c9042261b76094ff932a2d1fba76e` (file `research/bcfishpass_parameter_sets.md` there), spawning pair `43cec8f2feff15830f5e97ea7f6ff87a1d6f4a2a`. Blocks as at `c8fd3ec6`, and as spliced into the new file (the new file's lines are cut from `git show <first commit>:<path>`):

| block | lines | prose words | sha256 (block text, trailing newline) |
|---|---|---|---|
| `### The verdict rule` | 38 | 500 | `c07bd2217cf35ae92bd0f64ad016b11f557a31096a39eeff2df76a563961fab4` |
| `### The spawning readings` | 53 | 804 | `a7cb5c7f915cd77dbed2a9cabb4e4a9f5b193e2a55888538272ece9154b7f031` |
| `### The spawning verdict rule` | 27 | 424 | `a80123a155f284dba29347d306a74a86dd9a803caef0d7ee279303ec85c2d850` |

The check's count before: 5,125 words. After: 2,992 (`research_check.sh`, OK, no issue-headed section). A numeric-token diff of old and new file: no number in the new file is absent from the old file (36 old tokens dropped with the cut prose).

## Phase 3 record

- Blocks by the scripts' own functions (`rule_block()` from `data-raw/parameter_sets_score.R:66-73`, `block()` from `data-raw/parameter_sets_spawn_score.R:80-86`, taken out verbatim and run in `Rscript` on `git show <first commit>:<path>` and on the new file): identical for all three; one flipped byte in each block is detected; the heading after the rearing block is `## What came back`, after the first spawning block `### The spawning verdict rule`, after the second `### Spawning results`; one `### The verdict rule` prefix hit.
- Every number the prose and tables state was read again from `data/tune/parameter_sets/` and `data/tune/CH_rear_{summary,honest}.csv`; the tables are the old file's rows, kept verbatim.
- **A numeric-token diff cannot see a number in the wrong sentence.** The first rewrite said the agree table's 8.4 % and 12.9 % were shares "of its visits"; they are the chinook rate in the visits the pick puts in and the set leaves out (39/464, 84/651). Fixed and read against `ch_rear_agree.csv`.
- **A limiting caveat the cut had dropped, restored:** the river-polygon ladder rules make 12 distinct readings (`ch_spawn_scores.csv`, river-polygon `lines_all` scores rounded to 8 decimals), so "28 of 168 better" counts rules, not readings.

### Quantifiers and causal clauses kept, with the table that holds each

| claim | held by | verdict |
|---|---|---|
| each rearing set row is 210 to 262 behind (2.4 to 2.9 SE) | `ch_rear_scores.csv` `ddev_best`, `se_diff` (210.46 to 262.48; 2.44 to 2.92) | holds |
| outside the one-SE region on all five seeds; in none of 200 resamples | `in_region`, `seeds_in_region` (0 to 0), `boot_region_share` (0) for the seven set rows | holds |
| most within one SE of `default`; only `example_cwf` and all-MAD on wet's ahead by more than one SE | `diff_default`, `se_default` (five of seven within; two ahead) | holds |
| every MAD-reading set row worse on fwapg's MAD than wet's | `dev_heldout`, three pairs | holds |
| MAD beats width on wet's (29.1, SE 25.1); neither on fwapg's | `ch_rear_cw_mad.csv` | holds |
| every set row's total above the nested 1322.7, behind it on four of five folds | `dev_heldout` 1432.7 to 1484.6; folds against `CH_rear_honest.csv` | holds |
| `example_psf_fraser` within 3 units of no rule in each of 16 unlisted groups | `ch_rear_by_group.csv` (max 2.75 wet, 2.24 fwapg) | holds |
| 16 width groups level (+0.8); the 29 MAD groups carry +28.3 | `ch_rear_by_group.csv` `cw_minus_mad_wet` | holds |
| `default` 0.935 of known spawning on 0.184 of length, +0.752 (SE 0.020), 116 groups | `ch_spawn_scores.csv` | holds |
| 17 of 168 better on lines, 99 on FISS points; 83 and 16 MAD and width; frontier 65 | `ch_spawn_scores.csv` `vs_default`, `frontier` | holds |
| every river-polygon rule draws 0.90 to 0.97 of the length and 0.98 to 0.999 of 4,352 km; scores +0.03 to +0.08 | `ch_spawn_scores.csv` (0.897 to 0.9675; 0.9799 to 0.9987; 0.031 to 0.083) | holds |
| raising `mad>=0.46`'s limit to 30 % adds 0.032 of length and 0.045 of known spawning, so known spawning lies on segments steeper than 4.49 % | the two ladder rows' footprint and capture (0.1631 - 0.1314; 0.9378 - 0.8924) | holds (capture rises faster than length) |
| 1,270 km between 4 and 4.49 % at 1.56 times the background rate (SE 0.47) | `ch_spawn_nested.csv` | holds |
| two thirds of the known length on river polygons (4,401 of 6,508 km) | `ch_spawn_known.csv` | holds (67.6 %) |
| 1,893 chinook reaches marked spawning in 125 groups, 22 marked not | `ch_spawn_presence.csv` | holds |
| `example_cwf` reads MAD in 55 of the 116 groups | `ch_set_methods.csv` with `ch_spawn_run.csv`'s group list | holds |
