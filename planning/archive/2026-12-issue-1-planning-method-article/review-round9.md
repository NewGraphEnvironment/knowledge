# Code-check round 9 (#1)

## Checklist read

- **code-check-python.md:** in full, without the evidence blocks. The branch adds no Python.
- **code-check.md:** under `## Mechanisms`, the prose of "A guard that fails toward pass", "A fixture that cannot reach
  the failure mode", "A proxy is not the property", "Verification that reads its own output" and "A guard's scope,
  escape hatches, and remedies" up to its paragraph on escape hatches added with a guarantee. I did not read the other
  nine Mechanisms H3s this round (round 8 read them; the fixes add no shape they cover: no wrapper, generator, write
  path or serialization change), nor the headings under "Rules that stand alone", "Security" and "Spreadsheets and
  PDFs".
- **code-check-r.md, code-check-shell.md, code-check-spatial.md:** no heading read in full. The fixes add one
  `ifelse()` over a non-NA vector, two `grepl()` calls with `\\b`, `%in%` and an inequality in a `stopifnot()`; I
  checked those by running them (an `ifelse()` with an all-NA test cannot occur: `pri_text` has no NA after
  `d[is.na(d)] <- ""`).
- **writing.md:** "Check that each guard covers the set its sentence names" and "State each claim by the code's
  definition", in full.
- index, diff and changed files read from file; `diff_round8_fixes` and `review-round8.md` read first.

## Method

- **Baseline at HEAD (740c3aba).** `tests/testthat/test-vignette-planning.R` after `load_all()` with
  `NOT_CRAN=true`: 30 passed, 0 failed, 0 errors, 0 skipped. In the control worktree (below) the bundle script reran and
  its bundle is `identical()` to the committed one bar `meta$written`, `meta$commit` and the script's own md5 (the stop
  edited, below). The article's chunks pass there (`knitr::purl()`, `vd()` pointed at the worktree's `inst/`).
- **Probe at HEAD** (a copy of 0162's `rank_priority()` and `is_crossing_domain()` over the CSV, nothing written): the
  879 crossing-table rows cross-tabulate as rank 1 with wording leading "high" 188, rank 2 with "moderate" 79, and every
  rank 3, 4 and NA row (337, 69, 206) with no lead level. Rank 1-2 crossing wordings: "high" 176, "high-known-fish" 12,
  "moderate" 79. Rank-NA crossing wordings: blank 203, "none" 3. No priority field holds a non-ASCII byte, and `trimws()`
  and `str_trim()` agree on every field, so the two functions see the same text.
- **Mutations**, each in a fresh detached worktree at HEAD under the scratchpad, since removed. In each I disabled the
  commit-order stop in the scratch copy of `data-raw/vignette_planning.R` (`if (FALSE && system2(...merge-base...`),
  edited one line of the CSV with `perl -pi` (byte-preserving: one field of one line), committed both inside the
  worktree, ran the bundle script from the worktree root, then the article's chunks. The row edited is an unmatched
  crossing-table row worded "low", with no position and no stream, off both layers and unique in the file, so no other
  stop is reached.
  - **ctl** (the same rewrite with nothing changed): the CSV's bytes unchanged (`git diff --stat` shows the script
    only); `crossing_rank_not_recorded` 0; chunks pass.
  - **a** ("low" → "follow-up-priority-1": rank 1, no lead level): candidates 268, not placed 12,
    `crossing_rank_not_recorded` 1; the load chunk stops on `st$crossing_rank_not_recorded == 0`.
  - **c** ("low" → "high - culvert removed": lead level 1, rank 4 by the removed arm): `crossing_rank_not_recorded` 1;
    the load chunk stops.
  - **b** ("low" → "h": rank NA by the default arm, no lead level): every stop and every `stopifnot()` passes,
    `crossing_rank_not_recorded` 0, candidates 267; the article prints "Of the 267 rows recorded as high or moderate in a
    crossing table" while 268 crossing-table rows are recorded high (finding 1).

## Round 8's fixes verified

| Fix | Sentence and set | Guard | Verdict |
|---|---|---|---|
| `crossing_rank_not_recorded` (script 102-103, 279-280; Rmd 54) | Rmd 59, 77, 212: rows "recorded as high or moderate" in a crossing table; 78: the high/moderate split | crossing-table rows with rank 1-2 or a lead level, where the two differ | Covers every arm of `rank_priority()` that ranks a crossing-table row 1 or 2 without leading high/moderate/medium ("follow-up", "priority 1", "follow-up-priority-1", "high" anywhere, "^m\b"; mutation a), and every arm that takes a row leading with high/moderate/medium off 1-2 (no-fix/removed/not-assessed/no-impact, low/"(deactivation)", and a high-vs-moderate swap such as "moderate-high"; mutation c). It also holds the split at 78, since a layer row's rank is `rank_priority()`'s (script stop) and the row is a table row (sub-multiset stop). At HEAD it is 0 and refuses nothing: all 267 rank 1-2 crossing rows lead with their level and no other crossing row has a lead level. **Short in one direction:** a row recorded high or moderate in a wording neither regex reads reaches `rank_priority()`'s default NA arm with no lead level, and passes (mutation b; finding 1) |
| Opening, Rmd 61-63 | "placed a row on the crossing it matches …, or … at the position the report printed, or else on the stream it named; most rows have no point" | `x$unplaced > r$rows / 2` (Rmd 195); route order by the stops at script 164 and 183-189 | Holds: 4,656 of 6,257 have no point. Every matched row is on its crossing (crossing points equal matched rows in number, every one is a matched row, and the layer is a sub-multiset of the table); no stream point holds a position read; every printed-position point is a read, unmatched row. Now consistent with 190, the caption at 205 and the bullet at 275 |
| "the two agree for most rows", Rmd 64 | rows "where we can compare" = `compared` (472; the 15 northing-first rows are left out, as 235-236 says) | `k$near > k$compared / 2` (Rmd 225) | Holds: 445 of 472; "most" written as more than half, guarded as more than half, over the same set. "Agree" is `near` (within 1 km), held to within 100 m by `near_100m == near` |
| Francois Lake, Rmd 277 | "has N rows and none on the priority map" | `g["FRAN", "standouts"] == 0` (Rmd 266), the layer's rows by group | Holds, and the guard now counts the set the sentence names (FRAN: 0 on the layer; 0 candidates in the table besides) |

## Enumeration closed (each member, verdict)

Members of round 8's two lists that the fixes touched, or that sit in a sentence the fixes reworded:

| List, member | Now | Verdict |
|---|---|---|
| M1 #14, Rmd 61-63 opening | reworded, see above | holds; T: commit-order stop; L0: md5 test forces a rerun; Lh: accepted (round 8's named limits) |
| M1 #5, Rmd 205 caption and 275 bullet ("N rows have no point") | unchanged; the opening now agrees with them | holds as round 8 measured |
| M1 #15, Rmd 277 Francois Lake | reworded to the layer's set | holds; guard covers the sentence's set |
| M2 58-59 "recorded as high or moderate priority for work at a road crossing" | guard replaced | holds today; guard short for an unread wording (finding 1). "For work at a road crossing" is `is_crossing_domain()`, which the prose at 174-177 states; round 8's note on 7 rows from a table labelled as having no crossing-priority table stands (rank NA today) |
| M2 61-62 | reworded | holds (above) |
| M2 63 "agree for most rows" | guarded | holds (above) |
| M2 76-77 "A priority here is one row … recorded as high or moderate" | guarded by the new count | as 58-59 |
| M2 77-78 183 high, 73 moderate | now held to the wording by the new count | holds |
| M2 79-80 "Some reports also rate rows of their other tables high or moderate" | unchanged; same paragraph | holds: 250 of the 295 other-table rows ranked 1-2 lead with their own level; the guard `other_table_ranked > 0` counts the rank set, a superset, so it is short only if all 250 went; not raised |
| M2 211-212 "Of the N rows recorded as high or moderate in a crossing table" | guarded by the new count | as 58-59 (mutation b prints this sentence false) |
| M2 268-277 the misses | 277 reworded | holds |

Sentences the article's diff since d86fcaa8 wrote or changed that neither list held: the clause at 64-66, "for 27 of
the 472 we can compare, the report's crossing number led to another crossing of the same number, more than 20 km away",
re-wrapped with its words unchanged: held by `far_20km == far` and `far_by_method` being `external-ref` only (Rmd
223-224); measured 27 and 27, all external-ref; holds. The `stopifnot()` re-wrap at 53-54 changes no condition but the
replaced count. No other prose line changed.

Short member: one, M2 58-59 / 76-77 / 211-212 through the new guard (finding 1). Every other member holds with its
guard covering the set its sentence names.

## Findings

- **[severity: fragile]** data-raw/vignette_planning.R:103 and 279-280 (guarding vignettes/planning-method.Rmd:59, 77,
  212) — inside round 8's fix. `crossing_rank_not_recorded` compares `rank_priority()` with a second regex
  (`lead_level`: leads with high; with moderate or medium). Where a crossing-table row records high or moderate in a
  wording neither reads, both return NA, the row is excluded by `(rank %in% 1:2 | !is.na(lead_level))`, and the
  sentences' set ("rows recorded as high or moderate") gains a member the count of 267 lacks. Two lists agreeing is the
  guard; what neither list knows passes. Measured by mutation b: one off-layer crossing-table row reworded "low" → "h",
  every stop and `stopifnot()` passes, the count is 0, and line 212 prints "Of the 267 rows recorded as high or moderate
  in a crossing table". "mod", "med", "hi" or "h - removed" take the same road. None occurs today (77 distinct priority
  wordings across all tables; the 47 that rank NA are blanks, numbers, "none", "fish-bearing" and kin, "very-low",
  "undetermined", step-3 notes), and the language model is told to write common words (Rmd 108-109), so the shape needs
  a rerun of 0161 that writes an abbreviation into a crossing table. Remedy, measured (0 at HEAD, 1 on mutation b):
  enumerate the complement, so a crossing-table wording that is neither led by a level nor a known non-priority word
  stops the build: `sum(d$crossing_table & is.na(lead_level) & !pri_text %in% c("", "none", "low", "no-fix",
  "not-assessed", "removed-from-analysis", "removed from priority restoration analysis"))`, guarded `== 0` beside the
  existing count. (The narrower `sum(d$crossing_table & is.na(d$rank) & !pri_text %in% c("", "none"))` is also 0 at
  HEAD and 1 on b, but misses an unread wording that a no-fix or low arm ranks 3 or 4, such as "h - removed".)
  - **Rule:** code-check.md "A guard that fails toward pass" (enumerate the complement: every outcome a deliberate
    resting place; "A denylist standing for 'proven one of ours'") ; code-check.md "A guard's scope, escape hatches, and
    remedies" (a literal set covers what the data holds today) ; writing.md "Check that each guard covers the set its
    sentence names"

Not raised: line 79-80's existential guard over the rank set (250 members of the sentence's set today); the 7
crossing-table rows from a table whose label says it has no crossing-priority table (round 8's note; rank NA).
