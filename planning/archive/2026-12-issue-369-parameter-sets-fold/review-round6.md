## Checklist read

- `research/parameter_sets.md` (all 317 lines, top to bottom as a stranger: title, header, short answer, sets, readings, what came back, spawning, caveats, specification), the round-5 delta (`diff6`), and `review-round1.md` to `review-round5.md`.
- Tables: `data/tune/parameter_sets/ch_spawn_scores.csv`, `ch_rear_agree.csv`, `ch_spawn_run.csv`, `ch_sets.csv`, `ch_rear_cw_mad.csv`; `data-raw/parameter_sets_score.R` (`row_def`, `set_thr`/`set_meth` for `allmad`, lines 142-154) and `rule_block()` (66-73); `data-raw/parameter_sets_spawn_score.R` `block()` (80-86).
- Frozen blocks: re-run both scripts' block logic (emulated in Python, same regexes) on `git show 6464baa6:research/bcfishpass_parameter_sets.md` and `git show 43cec8f2:research/parameter_sets.md` against the working file; `git log -S` / `--follow -S` first commits.
- `research_check.sh research/parameter_sets.md`: OK, words=2992.
- Conventions skimmed: `code-check.md` "A guard's scope, escape hatches, and remedies" and "One fact derived twice"; `writing.md` "State each claim by the code's definition" and "A number says what it is of".

Verified, no change needed:

- All-MAD row: `allmad` takes `example_cwf`'s thresholds (`set_thr$allmad`, guarded equal to psf's), `rear_gradient_max` 0.05 for `example_cwf`, `example_fptwg` and `example_psf_fraser` in `ch_sets.csv`, and `set_meth$allmad` is `"mad"` in all 45 groups. "gradient 5 %, MAD in all 45 groups" and "both at 5 %" are right.
- Agree table, from `ch_rear_agree.csv` (`against == pick`, group `all`): `example_fptwg` 936/158 (16.9 %), 1,562/24 (1.5 %), 464/39 (8.4 %), 1,896/13 (0.7 %); `example_cwf`, wet 749/113 (15.1 %), 576/14 (2.4 %), 651/84 (12.9 %), 2,882/23 (0.8 %). Set-only (1.5 %, 2.4 %) is below pick-only (8.4 %, 12.9 %) for both rows, so the new sentence holds for both. The column labels match the cells (`rule_only` is the pick).
- River-polygon / stream table: `example_cwf`, 116 common, river polygons: +0.083, SE 0.011, difference +0.036, SE 0.009, "better". `example_psf_fraser`, own 53, river polygons: +0.055/0.014, +0.026/0.012, "better". `example_psf_fraser`, own 53, stream lines: +0.773/0.029, -0.037/0.019, "worse". "Every set is level with it on river-polygon FISS points" holds for every set row there (`example_cwf`, `example_fptwg`, `example_newgraph`, `example_psf_fraser`: all "level with").
- "278 m in the 125 groups read": `ch_spawn_run.csv` `stream_segment_median_m` 278.06 over the 125 spawning groups. "0.184 in the 116 common groups": 0.1836, `group_set` common.
- Ladder counts (17/99/28/0 better; 89/48/126/0 worse; 62/21/14/168 level) re-counted from `ch_spawn_scores.csv`.
- Frozen blocks: all three byte-identical to their first commits (38, 53 and 27 lines), each followed by a blank line and a `##`/`###` heading (`## What came back`, `### The spawning verdict rule`, `### Spawning results`); first commits still 6464baa6 (following the rename) and 43cec8f2 for both spawning headings.

## Findings

**[severity: minor, an omission under a lead-in that reads as complete]** `research/parameter_sets.md:287-294`, rule: `writing.md` "State each claim by the code's definition" (the lead-in names a set; the table does not hold the set).

The sentence reads "Beyond the table above, against `default` on the spawning lines (on river polygons' FISS points every set is level with it):", and the table lists three rows. `ch_spawn_scores.csv` has one more difference from `default` that passes one SE under the file's own verdict rule 2 and is in neither the stream-line scores table (lines 260-267, stream lines only) nor the prose: `example_fptwg`, 116 common groups, river polygons, spawning lines, score +0.051, SE 0.008, against `default` +0.0046, SE 0.0008, `vs_default` = "better". A reader checking "beyond the table above" for the sets (`example_cwf`, `example_fptwg`, `example_psf_fraser`) finds `example_fptwg` missing on river polygons while the other two sets have rows. This omission predates round 5 (the earlier sentence also named only `example_cwf` and `example_psf_fraser`), but the new table and its lead-in make it read as complete. Fix: add a row `example_fptwg`, 116 common | river polygons | +0.051 | 0.008 | +0.005 | 0.001 | better, or word the lead-in as "the larger differences" and name the size cut. `example_newgraph` (0 by construction, "level with") needs no row.

Nothing else wrong in the round-5 delta or in the top-to-bottom read: no subject, branch, population or source that the five rounds of edits left ambiguous, and the title, short answer, body and caveats agree.
