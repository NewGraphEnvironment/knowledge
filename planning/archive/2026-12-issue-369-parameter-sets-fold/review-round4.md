## Checklist read

- `research/parameter_sets.md` (all 307 lines), the old file (`old_parameter_sets.md`, 452 lines), `research/README.md` row and the old row (`69c6ec71`), the `NEWS.md` bullet, `planning/active/task_plan.md` ("Decided at the gate", Phases 1-3), `review-round3.md`, and `git diff 837c62d0 3753765a` (the round-3 changes).
- Mechanisms and headings: `code-check.md` "A guard's scope, escape hatches, and remedies", "One fact derived twice", "A proxy is not the property"; `writing.md` "A number says what it is of, in the sentence that carries it", "Check that each guard covers the set its sentence names", "State each claim by the code's definition".
- Recomputed in R from `data/tune/parameter_sets/ch_rear_{scores,by_group,agree,cw_mad,run}.csv`, `ch_sets.csv`, `ch_set_methods.csv`, `ch_spawn_{scores,by_group,known,nested,presence,run}.csv`; the scripts' headers read for the Specification sentence.

## Enumeration (1)

Walked: about 70 prose sentences outside the three frozen blocks (header, Short answer, The sets, What is scored, What came back, Spawning preface, Spawning results, Caveats, Specification), 9 tables (about 60 rows, each cell against its CSV), the README row (7 clauses) and the NEWS bullet (3 clauses). Each was given its subject population, branch, source and comparison base.

Confirmed with no defect:
- Rearing short answer, rule table, set-row table, fold table, 29-group table, cw/MAD table, agreement table and its 1.5 / 8.4 / 12.9 %.
- "just over one SE" (z = -1.029 `example_cwf` wet, -1.010 all-MAD wet) and "the rest within one": the other five set rows read 0.15, 0.38, 0.66, 0.82, 0.82 SE, so both MAD sources hold. Only `link_tuned` (-1.34 SE) also passes one SE, and it is not a set row.
- 16 no-fwapg groups = `example_cwf` width groups = psf unlisted groups (set equality); +28.3 / +0.8; within 3 units of null in the 16 (max 2.75).
- Spawning: score table rows, FISS columns, ladder counts (17/99/28/0 with the MAD/width splits), 0.032 / 0.045, 12 distinct readings (ladder only), 87 km / 0.27 km, 1,270 km / 1.56 (0.47), psf own 53 groups +0.773 (0.029) / -0.037 (0.019), 55 MAD groups in the 116 common (cw 61), 1,893 / 125 / 22, 278 m.
- Labels: 4,352 km = river-polygon accessible known lines in the 116 common groups (4,351.81); 4,401 of 6,508 km = river-polygon known lines, accessible 4,395.4 + inaccessible 5.8, all groups (6,508.4 includes lakes, wetlands, connectors, no-segment). Each figure is a correct number; the labelling is Finding 3.
- Round-3 changes re-derived: header scored-set wording, "(`7bafb952`)", "which has no value in 16" (antecedent is fwapg's MAD), "in the 116 common groups" on the ladder, "reachable length", "accessible", "their not being drawn", "all 125 groups".

## Re-derivation and copies (2)

Every copy of a changed fact agrees: 29.1 / 25.1, 45 / 29 / 16, 17 / 99, 0.935 / 0.184 / +0.752, 210 to 262, 1,322.7, 116 / 125 / 53. No stale pre-fix wording remains.

## Frozen blocks and references (3)

- Using `rule_block()` (`data-raw/parameter_sets_score.R:66-73`) and `block()` (`data-raw/parameter_sets_spawn_score.R:80-86`) run in R: `identical()` TRUE for the rearing block (38 lines) against `6464baa6:research/bcfishpass_parameter_sets.md`, and for the spawning readings (53) and verdict rule (27) against `43cec8f2:research/parameter_sets.md`. Followed by `## What came back`, `### The spawning verdict rule`, `### Spawning results`. `^### The verdict rule` matches once.
- `research_check.sh` OK (2,995 words, verified 2026-12-02); `--added origin/main` prints nothing.
- Pointers resolve: `CLAUDE.md:226`, `scripts/README.md:596`, `research/habitat_literature.md:122,125`, `data-raw/parameter_sets_{read:23,score:4,spawn_score:5}.R`.

## Plan promises (4)

Rearing pin `7bafb952` stated in "The sets"; first `**Verified:**` date 2026-12-02 within 60 days; no heading names an issue; headings other files cite are unchanged.

## Findings

**[severity: fragile] research/README.md:30 (and research/parameter_sets.md:1).** The round-1/2 README row says the sets are "scored on chinook rearing and spawning by the tuning's own tests (#276, #323)". The old row limited "by the tuning's own tests" to rearing ("scored on chinook rearing by the tuning's own tests (#276) ... spawning listed unscored"). The file says the opposite for spawning: "The visits carry no chinook spawner evidence, so the tuning's tests cannot score spawning" (line 170), and spawning is scored against known reaches by capture minus footprint. The pronoun-like scope ("by the tuning's own tests") now covers a population it does not hold for. The H1 ("scored by the tuning's tests") carries the same over-reach and now sits beside "Chinook habitat:", which covers both stages.
- Fix: README "scored on chinook rearing by the tuning's own tests (#276) and on spawning against bcfishpass's known spawning reaches (#323)"; H1 "scored by the tuning's tests for rearing and against known spawning for spawning" (or drop the clause).
- **Rule:** `writing.md`, "Check that each guard covers the set its sentence names".

**[severity: fragile] research/parameter_sets.md:296-298 (Caveats, "Rearing inputs differ").** "Width is the modelled `cw_deploy`: fwapg's table holds field measurements at 48 % of visits, ... It has no value at the 1,082 first-order visits". The nearest subject before "It" is fwapg's table, which holds a field width at 256 of those 1,082 visits (`ch_rear_run.csv` `first_order_visits_field_width` 256); only `cw_deploy` has no value at any of them (`first_order_visits_no_width` 1,082). The old file named `cw_deploy` there and gave the 256. Same mechanism as round 2's pronoun finding.
- Fix: "`cw_deploy` has no value at the 1,082 first-order visits".
- **Rule:** `code-check.md`, "One fact derived twice" (referent of a restated fact); `writing.md`, "Check that each guard covers the set its sentence names".

**[severity: fragile] research/parameter_sets.md:287.** "every rule draws ... 0.98 to 0.999 of the 4,352 km of accessible known spawning" omits its population. 4,352 km is river-polygon known spawning in the 116 common groups only (4,351.81 km, `ch_spawn_scores.csv`); the same paragraph block's caveat (line 300) gives 4,401 km on river polygons "all 125 groups" (4,395.4 accessible plus 5.8 inaccessible), and the sentence two lines on is about the 53 own groups. Round 3 asked for "in the 116 groups" here; the fix added "accessible" and "reachable" but not the groups, so a reader cannot reconcile 4,352 with 4,401 (the gap is the 9 groups outside the common set, plus 5.8 km inaccessible).
- Fix: "of the 4,352 km of accessible known spawning in the 116 common groups" (about 5 words; the file is at 2,995 of 3,000, so cut elsewhere in the paragraph).
- **Rule:** `writing.md`, "A number says what it is of, in the sentence that carries it".

**[severity: minor] research/parameter_sets.md:305.** "Each script's header states what it refuses." `data-raw/parameter_sets_read.R`'s header (lines 1-35) states no refusal; its stops are in the body (lines 53-109, 164). The other three headers do (`parameter_sets_score.R:7,9,16`, `known_spawning_read.R:12`, `parameter_sets_spawn_score.R:8,10`). The old Specification said what the read script stops on ("stops unless the SQL still reads the predicates rendered here").
- Fix: "The scripts' headers (the read script's stops are in its body) state what they refuse" or "Each scoring script's header states what it refuses".
- **Rule:** `writing.md`, "Check that each guard covers the set its sentence names" ("each" over four scripts holds for three).

**[severity: minor] research/parameter_sets.md:287-289 with research/README.md:30 and line 16.** A lost direction. The old file stated that on river polygons `example_cwf` is ahead of `default` on the spawning lines (+0.036, SE 0.009) and `example_psf_fraser` on its own groups is ahead (+0.026, SE 0.012); `example_fptwg` is also ahead (+0.0046, SE 0.0008, `ch_spawn_scores.csv`). The fold kept only "each scores +0.03 to +0.08", so the file no longer says that the "score worse" verdicts hold on stream lines alone. The README clause "`example_fptwg`, `example_cwf` and, on its own groups, `example_psf_fraser` score worse" carries no branch of its own (it hangs off "reachable stream lines" through a comma), and the plan's rule was "a caveat that limits a claim is kept".
- Fix: one clause at line 287-289, "On river polygons the same three score better than `default` (by 0.036, 0.005 and, on its own groups, 0.026)", and "on stream lines" in the README clause; cut words elsewhere to stay under 3,000.
- **Rule:** `writing.md`, "Check that each guard covers the set its sentence names"; `code-check.md`, "A guard's scope, escape hatches, and remedies".

Not findings (so they are not re-raised): "all 125 groups" for the 6,508 km (lines exist in 118 of the 125 groups; 125 is the groups holding any known reach, the population the file names throughout); the blank FISS cells on the `mad>=0.46|g<=0.0449` ladder row; `ch_sets.csv` reading "draws in 54 of the 125" for psf (the file's 53 own groups matches `ch_spawn_run.csv`); `example_cwf` "MAD in 55 groups" at line 272 (the table heading above fixes the 116).
