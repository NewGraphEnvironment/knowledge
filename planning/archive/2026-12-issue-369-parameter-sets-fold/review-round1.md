## Checklist read

- `research/parameter_sets.md` (new, all 304 lines) against `old_parameter_sets.md` (all 452 lines) and the diff.
- Frozen blocks: extracted with the two scripts' own block logic (`rule_block()` in `data-raw/parameter_sets_score.R:66-73`, `block()` in `data-raw/parameter_sets_spawn_score.R:80-86`), run on `git show 6464baa6:research/bcfishpass_parameter_sets.md` and `git show 43cec8f2:research/parameter_sets.md` and on the working file. `git log -S` and `git log --follow -S` checked for the first commits.
- Tables: `data/tune/parameter_sets/ch_rear_{scores,by_group,agree,cw_mad,run}.csv`, `ch_sets.csv`, `ch_set_methods.csv`, `ch_spawn_{scores,known,nested,run}.csv`. Every number in the tables and in the prose of Short answer, What came back, Spawning results and Caveats was recomputed from them.
- Other files: `CLAUDE.md` (line 226), `NEWS.md`, `research/README.md` (line 30), `research/habitat_literature.md` (118-131), `scripts/README.md` (596), `data-raw/parameter_sets_{read,score,spawn_score}.R` headers, `inst/NOTICE.md`.
- `research_check.sh research/parameter_sets.md` prints OK, words=2992.
- Mechanism headings in `soul/conventions/code-check.md` and `writing.md`: skimmed ("A guard's scope, escape hatches, and remedies", "One fact derived twice", "A proxy is not the property", "State each claim by the code's definition", "A number says what it is of").

Verified and clean:

- The three frozen blocks are byte-identical to their first commits: lines 72-109 (38 lines), 167-219 (53 lines) and 221-247 (27 lines).
- The next heading after each block is a `##` or `###` line: `## What came back`, `### The spawning verdict rule`, `### Spawning results`.
- Each heading occurs once. No other heading starts with `### The verdict rule`.
- `git log -S` still resolves to 6464baa6 and 43cec8f2.
- All other files that name the file or its headings still resolve: path, "The spawning readings", "The verdict rule", "The readings", and "Spawning". The 116 groups, 0.935, 0.184, 0.752, 0.761 and 0.775 all match the tables.
- Every number matches the CSVs: rearing scores, SEs, `against default`, folds, the 29-group psf scores, the cw/MAD table (+28.3 and +0.8 in the cwf MAD and width groups), the agree table with 1.5 %, 8.4 % and 12.9 %, spawning scores, ladder counts, frontier 65, 87 km, 1.56 (SE 0.47), the 12 distinct readings, 4,401 of 6,508 km, 278 m, 29.5 and 3.4 km, 1,082, 1,539 and 48 %.

## Findings

**[severity: fragile]** research/README.md:30 — The row says "two sets score worse" than `default` on spawning. `ch_spawn_scores.csv` has a third set worse than `default` past one SE: `example_psf_fraser` on its own 53 groups is worse by 0.037 (SE 0.019). The new `parameter_sets.md` text says this correctly at line 282. The old file's Status also named only two, but a README row's "two sets" is a count of the whole set of scored sets. Say "two sets on the common groups" or "sets score worse".
**Rule:** `writing.md`, "Check that each guard covers the set its sentence names" (the quantifier is checked against the whole set it names).

**[severity: fragile]** research/parameter_sets.md:13-15 and 43-45 — Qualifiers that bounded the spawning claim were cut. The old Status and "What came back for spawning" said `default` draws known spawning "on stream lines far better than random".
- The short answer now says "draws the known spawning far better than random" with no branch.
- Line 45 says "17 of the grid's 168 rules score better on the spawning lines and 99 on the FISS points". It does not say better than `default`, that "better" means past one SE, or that these counts are the stream-line branch only.
- On river polygons the same 168 rules give 28 and 0 (table, line 274-275), and `default` scores only +0.0286 (SE 0.006) on its 53 groups. "Far better" holds only for stream lines.
- A reader of the short answer alone gets the over-reach. Add "on stream lines" and "than `default`".
**Rule:** `writing.md`, "State each claim by the code's definition" and "A number says what it is of, in the sentence that carries it".

**[severity: fragile]** research/parameter_sets.md:285-297 (Caveats), against the frozen text at 216-219 — The old "Provenance by source" caveat ended "Neither was drawn on a habitat model, but the PSF lines' own record for chinook was not read." That limit was cut.
- The frozen paragraph justifies the headline reading (line reading on all sources) by saying neither source was drawn on a habitat model, citing PSF's technical report.
- Nothing in the new Caveats says the PSF lines' own chinook record was not checked, so the independence claim now stands without its stated limit.
- The headline reading is the one the whole spawning result rests on.
**Rule:** `code-check.md`, "A proxy is not the property" (a documented source description stands in for the property "not drawn on a habitat model").

**[severity: fragile]** research/parameter_sets.md:67-70 — Two rearing limits that were in the old Caveats and the old "What is scored" were cut.
- Line 67 says each rule is read "as bcfishpass's chinook SQL reads a segment". The old file said the set rows do not test the waterbody filter: 2 of 4,858 visits sit on an Atlas line inside another waterbody, none with chinook (`ch_rear_run.csv` `visits_on_waterbody_line` 2, `detections_on_waterbody_segment` 0). The first-order exception is caveated, the waterbody filter is not.
- The old text said each set row joins the grid "as a candidate the pick passes over while any published rule is in the region". The new text says only "as a candidate". That is why the pick row can be the best rule while the set rows can still be best under verdict 1.
- Neither changes a number. Both are limits on the sentence "as bcfishpass's SQL reads a segment" and on how the best rule is defined.
**Rule:** `code-check.md`, "A guard's scope, escape hatches, and remedies" (a limit that stated what is not tested was dropped).

**[severity: fragile]** research/parameter_sets.md:51-52 — "The sets were drawn on fwapg's MAD, which has no value in 16 of the 45 groups" now reads as established fact. The old file gave the basis and the gap: bcfishpass's chinook SQL reads fwapg's discharge, "no set's README names a discharge source" (`ch_sets.csv` `readme_discharge`, `discharge_source`), and "so the sets were drawn on fwapg's MAD". The claim is an inference from the SQL, not from the sets. It is also the basis for the Short answer's "source bcfishpass reads" at line 25-26. Restore "bcfishpass's SQL reads fwapg's discharge table, so" in one clause.
**Rule:** `agent-operations.md` §3, "Read the code behind a stated quantity or scope before repeating it" (an inference stated as fact), and `writing.md`, "State each claim by the code's definition".

No other defects found. Items 3 to 5 are lost qualifiers, not wrong numbers. Items 1 and 2 are the only ones where a sentence as now written overstates.
