# Review round 2 (#342): research diff against sources

## Checklist read
code-check.md "A guard's scope, escape hatches, and remedies" (quantifier and scope words), "One fact derived twice", "Written data outlives the fix"; agent-operations.md section 3 "Documents that share an ancestor corroborate nothing" (every/each/all/none words).

Diff reviewed: `git diff $(git merge-base origin/main HEAD)...HEAD -- research` (5 files).

## Findings

### 1. habitat_literature.md: the fixed access sentence still groups a design limit with observations
Sentence: "Sources on where bull trout are found in steep reaches (Cannings & Ptolemy 1998, up to 30 %; the provincial guidebook, fish seen well above its 20 % default; Washington's manual, use expected up to 20 %) ... are observations of where bull trout are, not tests of passage."
- Cannings & Ptolemy (row 1156, a personal communication) and the 1998 guidebook (row 1160, "have been observed to occur") are observations of where bull trout are.
- Washington's manual (row 1163) is not: its note calls the 20 % "the manual's own" limit, "considered the upper limit of spawning and rearing" for the manual's purposes, and the same passage says fish "may pass through gradients as high as 33%". It is a chosen threshold, partly about passage, so the closing clause "they are observations of where bull trout are, not tests of passage" is false for one of the three items.
- This is the round-1 defect again (a sentence lumping where fish are found with a threshold value), with the threshold moved from 25 % to 20 %.
- Fix: drop Washington from the parenthesis or say it is a manual's use limit (20 %, with passage to 33 % recognised), distinct from the two observations.
**Rule:** A guard's scope, escape hatches, and remedies (a sentence's quantified claim must hold for every member of the set it names).

### 2. bt_spawning.md header: "only notes, units, ... moved" understates rows 497 and 498
Rows 497 and 498 changed `value_min`/`value_max` as well as `unit` (0.14 to 14, 0.52 to 52, 0.65 to 65, m/s to cm/s), with citation keys. The sentence lists the changes as "only notes, units, the spelling of a citation key and two rows' region text". The values are the same quantities rescaled, and no statement of the file cites velocity, so the conclusion stands; but the stated change class omits that numeric values were rewritten. Suggest "units (rows 497-498 rescaled from m/s to cm/s with their values)".
**Rule:** none (precision of a change inventory; low severity).

### 3. ip_models.md: "nearly every segment" is 92.4 %
modelled_discharge.md gives routed 3,154,131, balance 1,378,712, neither 374,598 of 4,907,441 segments, so 7.6 % have no flow. The fix from round 1 ("every" to "nearly every") is true as stated only loosely; the "all but 374,598" in the body carries the exact figure, and README.md repeats "nearly every segment" without it. Not wrong, but a reader of the README line gets a quantifier the number does not quite support; consider "all but 7.6 % of segments" or leaving the number only in the body. Low severity.
**Rule:** A guard's scope, escape hatches, and remedies.

## Checked and correct
- bt_spawning.md moved-rows list: rows with any column changed since the 2026-10-02 state of `data/literature_evidence.csv` among 70-71, 73, 78-79, 86, 189, 482-510, 675-686 are exactly 78, 493, 497, 498, 499, 501, 502, 503, 505, matching the text; 501 and 502 are the two `region` moves; 482-489 and 675-686 unchanged. Rows 70 and 71 have empty `quote_source` (none rows).
- Counts: 1,304 evidence rows; 1,244 with a quote and 60 `none`; 17 species codes with CH 296, BT 183, CO 171, ST 163, GR 145, RB 88, WCT 64; 81 registry rows; 117 registry quotes (81 + 36), all `verified_text`; 324 tagged rows; 17 recoded tagged rows (14 temperature to `air_temperature` plus 3 `m` to `m bankfull`, with two of the temperature rows also noting); registry last changed 2026-10-01.
- Seven width models besides Rebellato: five modelled (cooney_holzer2006, busch2011, sloat2017, porter2008, woll2017) and two `unstated` (busch_nwfsc, bartz2006).
- Ledgers: 2026-10-02 ledger link 0.55.0, 55 and 8 group multi-match lines, 28 BT on code 0; 2026-10-17 and 2026-10-22 ledgers byte-identical, 25,447 of 40,552, 36 on code 0; md5 `1ba8a2b9` is in the 2026-10-17 spawn log.
- wet counts (374,598; 369,217) match modelled_discharge.md. Hagen 2020 p. 49 (row 496) and Isaak 2015 (row 107) statements match their rows. bull_trout_tuned.md: 13 % rule, nested selection 404.0 against 401.4 (so "behind no rule at all in nested selection" holds), rise between groups.
- `QUOTED_DEFAULT` omits habitat_literature.md, as the new sentence says.
- No private identifiers (hosts, home paths, private repos, clients) added in the diff. The "2026-12-05" verified dates are one day after the local date but equal the UTC date of the work; stored artifacts are UTC, so not flagged.

## Mechanism behind round 1
A sentence or list was written from the nearest-remembered set instead of the set the source defines: a row list taken from the prior header rather than from a diff of the table, a sentence mixing two sources' different kinds of claim (observation versus threshold), and "every" applied to a population with a measured remainder. The check for each is to enumerate the members against the source. Applying it across the diff, every count, list and quantifier was re-derived above; only items 1 to 3 failed or are loose. Item 1 is the same mechanism recurring inside the round-1 fix.
