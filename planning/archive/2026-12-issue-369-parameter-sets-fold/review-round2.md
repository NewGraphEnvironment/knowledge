## Checklist read

- `research/parameter_sets.md` (new, all 301 lines) against `old_parameter_sets.md` (all 452 lines), `planning/active/task_plan.md` "Decided at the gate", `review-round1.md`.
- Mechanism headings read in `soul/conventions/code-check.md` ("A guard's scope, escape hatches, and remedies", "One fact derived twice", "A proxy is not the property") and the relevant rules in `writing.md` ("State each claim by the code's definition", "A number says what it is of", "Check that each guard covers the set its sentence names").
- Mechanism named: a limiting qualifier (a branch, a population, a source, a rule set beforehand, an inference marked as inference) was cut with the paragraph that carried it, or kept but moved to a sentence where it no longer attaches to the claim it limits.
- Tables read: `ch_rear_{scores,by_group,agree,cw_mad,run}.csv`, `ch_sets.csv`, `ch_spawn_{scores,nested,run}.csv`, `CH_rear_honest.csv`. Numbers recomputed with R.
- Enumeration (a): 46 prose sentences outside the three frozen blocks (header, Short answer, The sets, What is scored, What came back, Spawning preface and results, Caveats, Specification), 8 tables (about 60 rows), 5 README and NEWS sentences. Each was set against the old file's qualifier for the same claim.
- (b) every round-1 fix re-read against the tables. (c) frozen blocks re-extracted with the scripts' own `rule_block()` and `block()` logic, run in R. (d) every file naming `parameter_sets.md` or its headings.

Verified clean:

- (c) The three frozen blocks are byte-identical to their first commits (`identical()` TRUE: rearing 38 lines at `6464baa6`, readings 53 and verdict rule 27 at `43cec8f2`). The next heading after each is a `##` or `###` line. `git log -S` still returns those first commits.
- Frozen promises point at things that exist. Per-fold sums, the nested fold by fold, `example_psf_fraser` on its 29 groups and the cw/MAD table are in the file. Region on each seed, bootstrap share and agree cross-tabs are in `ch_rear_scores.csv` and `ch_rear_agree.csv`. Group-by-group is in `ch_rear_by_group.csv` and `ch_spawn_by_group.csv`. The looser-vs-stricter table is `ch_spawn_nested.csv`. The not-spawning km (`not_spawning_km_in`), the `frontier` column and the `lines_psf` / `points_psf` readings are columns of `ch_spawn_scores.csv`. The rendering counts are in `ch_spawn_run.csv`, with `render_negative_gradient` 0 and `render_no_waterbody_row` 0.
- (d) `CLAUDE.md:226`, `research/habitat_literature.md:118-131` ("Spawning" heading, the 116 groups), `scripts/README.md:596`, `data-raw/parameter_sets_{read,score,spawn_score}.R` headers and `inst/NOTICE.md` still resolve. No file cites a heading the fold removed.
- (b) All of these hold against the tables:
  - 210 to 262 units, 2.4 to 2.9 times the SE, and `seeds_in_region` 0 with `boot_region_share` 0 for every set row.
  - Only `example_cwf` and the all-MAD rule, both on wet's MAD, exceed one SE from `default` (z = 1.029 and 1.010). The other five set rows are within one SE.
  - Every MAD-reading set row is worse on fwapg's MAD than on wet's.
  - The 17, 99, 28 and 0 ladder counts; 0.935 and 0.184; +0.752 (SE 0.020).
  - "bcfishpass's SQL reads fwapg's MAD" (`ch_sets.csv` `discharge_source`); `groups_with_fwapg_mad` 29 and `psf_unlisted_groups` 16.
  - "the waterbody filter is not tested (2 visits, none with chinook)" (`visits_on_waterbody_line` 2, `detections_on_waterbody_segment` 0).
  - 1,082 first-order visits, 1,539 with no fwapg MAD, 48 % field widths, and median segment 278 m.
  - 1,270 km, ratio 1.56 (SE 0.47), the 29-group psf scores, and the fold ranges.
  - The 8.4 % and 12.9 % (39/464 and 84/651) and the 1.5 % (24/1,562).

## Findings

**[severity: wrong as written]** research/parameter_sets.md:293 — "Two thirds of its length (4,401 of 6,508 km) is on river polygons". The round-1 fix put "The PSF lines' own chinook record was not read." directly before it, so "its" now refers to the PSF record. The 4,401 of 6,508 km is the length of all known spawning after merging. The old file said "Two thirds of the known length". As written the sentence attributes the wrong length to the PSF lines. Restore "the known length".
**Rule:** `writing.md`, "State each claim by the code's definition" (a sentence naming a set by a proxy). The fix itself created this.

**[severity: over-reach]** research/parameter_sets.md:277-278 — "Raising `mad>=0.46`'s gradient limit from 4.49 to 30 % adds 0.032 of the reachable length and 0.045 of the known spawning, so known spawning lies on segments steeper than 4.49 %."
- This follows the ladder table, which has four branch and reading rows including river polygons. In the old file the sentence sat in the "stream lines" bullet. It holds for stream lines and the lines reading only.
- On river polygons the same two rules differ by 0.019 of length and 0.004 of known spawning (`ch_spawn_scores.csv`, common groups).
- Add "On stream lines".
**Rule:** `code-check.md`, "A guard's scope, escape hatches, and remedies" and `writing.md`, "A number says what it is of, in the sentence that carries it".

**[severity: over-reach]** research/parameter_sets.md:26 — "On wet's MAD, MAD beats channel width (29.1, SE 25.1); on fwapg's, neither does."
- The old short answer said "by the rule set beforehand" and "over the 45 groups", and "in the 29 groups where it has a value" for fwapg's. All three are gone.
- 29.1 is 1.16 SE, so "beats" is the verdict rule's one-SE reading, not a margin a reader would infer.
- The fwapg comparison is on 29 of the 45 groups; the sentence now reads as if it were the same population.
- Restore "over the 45 groups, by the verdict rule" and "in the 29 groups where fwapg has a value".
**Rule:** `writing.md`, "Check that each guard covers the set its sentence names".

**[severity: over-reach]** research/parameter_sets.md:163-164 — "#323 scores each set's spawning predicate (`ch_sets.csv`) and link's `default`". Two sets are not scored on the common groups: `example_testing` is listed, not scored (7 groups), and `example_ccira` has no chinook thresholds. `example_psf_fraser` is scored only on its own 53 groups. The old file said "scores them" after listing the sets with thresholds. Say "each chinook spawning set" and add "(`example_testing` listed, not scored)", or point to the groups paragraph. `ch_sets.csv` `spawn_scored`: ccira FALSE, testing FALSE.
**Rule:** `writing.md`, "Check that each guard covers the set its sentence names".

**[severity: fragile]** research/parameter_sets.md:49-50 — "bcfishpass's six example sets ... give per-species thresholds and, per group, whether habitat is drawn on channel width or MAD." `example_ccira` gives neither (old: "gives neither (it models access only)"). The table row says "no chinook thresholds", but the sentence's "six" over-reaches by one. Say "five of bcfishpass's six example sets".
**Rule:** `writing.md`, "Check that each guard covers the set its sentence names".

**[severity: fragile]** research/parameter_sets.md:67-68 — "as bcfishpass's chinook SQL reads a segment: link's segment gradient". The old Caveats said "Gradient is link's segment gradient, as the tuned rules read it; bcfishpass reads its own segments'." That caveat is not in the new file. The other three differences (first-order exception, waterbody filter, width) are kept in Caveats. This one limits the same sentence and is gone. Add a clause to the "Rearing inputs differ from bcfishpass's" bullet, line 289.
**Rule:** `code-check.md`, "A proxy is not the property".

**[severity: fragile]** research/parameter_sets.md:293 — the round-1 fix for the PSF caveat sits in the "A presence-mostly response" bullet. The claim it limits is at 216-219, in the frozen block: "neither ... drawn on a habitat model". Nothing in the bullet says what the unread record limits, so a reader of Caveats cannot tell it qualifies the headline reading. Give it its own clause, "so that PSF lines were drawn on no habitat model rests on the report's description".
**Rule:** `code-check.md`, "A proxy is not the property".

**[severity: fragile]** research/parameter_sets.md:158-159 — "the visits each leaves out and the pick puts in hold chinook at 8.4 % and 12.9 %". After the round-1 fix the sentence names only `example_fptwg`, so "each" has no clear antecedent and the two figures carry no labels. 8.4 % is `example_fptwg` and 12.9 % is `example_cwf` on wet's MAD (39/464 and 84/651). The first clause's 1.5 % is `example_fptwg` only. Say "8.4 % for `example_fptwg` and 12.9 % for `example_cwf` on wet's MAD".
**Rule:** `writing.md`, "A number says what it is of, in the sentence that carries it".

**[severity: fragile]** research/README.md:30 — "sets score worse and some rules of the spawning grid better". `example_newgraph` scores better than `default` by the rule (+0.0005, SE 0.0002, `vs_default` "better"), and `example_psf_fraser` is judged on its own 53 groups. The file says this correctly at 263 and 281-282. Say "`example_fptwg`, `example_cwf` and `example_psf_fraser` score worse".
**Rule:** `writing.md`, "Check that each guard covers the set its sentence names".

**[severity: minor]** research/parameter_sets.md:3-9 — the header names the rearing run `20261103_0838` but not that it is link's minimal network, or that the 4,858 visits are those in the 45 groups with both outcomes. The old "What is scored" said both. CLAUDE.md asks every count to name the build, network and population it holds for. Add "on link's minimal network" to the rearing clause.
**Rule:** `provenance.md` / CLAUDE.md "name the build, network and population" (no heading, repo rule).

No other defects found. Round 1's five fixes (the `default` qualifier, the stream-line branch, the waterbody filter, the MAD inference and the overlay sentence) are each correct against the tables and read in order. The first finding is the only wrong claim; it was introduced by the round-1 fix at 293.
