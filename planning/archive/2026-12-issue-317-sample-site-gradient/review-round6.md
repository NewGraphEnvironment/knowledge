# Code check, round 6 (#317): `data-raw/sample_site_class_check.R`, its log, `research/field_gradient.md`, `research/fdis_export.md`

## Checklist read

- code-check-python.md: read in full (no Python in the diff).
- code-check.md: read the prose of all 14 H3s under `## Mechanisms`, table rows skipped; 25 "Rules that stand alone" / Security / Spreadsheets H3s not read (none names a tool or shape this diff uses).
- code-check-r.md: read by heading, 6 of 136: "Inside a dplyr verb, a column named like a local variable wins", "Numeric routines that err at their edge, and `round()`", "`sort()` and `order()` collate by `LC_COLLATE`…", "`ifelse()` with an all-NA test returns a logical vector…", "Rscript reads a script as it runs…", "CSV whitespace…"; 130 not read.
- code-check-shell.md: 0 of 76 read (the diff's only shell call is `system("git rev-parse --short HEAD")`; no index line names it).
- code-check-spatial.md: 0 of 100 read (the script reads a flat CSV; no index line applies).
- index, diff and changed files read from file.

## How the earlier numbers were misread

The logs print each wide data frame as two stacked tables (R wraps the columns at `width`), and the ladder blocks
interleave one row per reading (`published` / `atlas_line`, `parent_up` / `parent_dn` / `atlas_line`) inside each
class. A number read from the second table has to be matched to its row by counting, and the neighbouring reading's
row sits one line away (the round-5 "4 %" was `atlas_line`'s 3.8 at `(-Inf,0]`). The other two were a range's end
taken by eye instead of the column's min or max (97 against 96.9), and a superlative stated without naming its
measure. Nothing in the prose is computed by the script that prints it, so each number is a hand transcription.

## Every number and quantifier in the changed prose, against its log

Sample-site gradient log (`20261202_sample_site_gradient_check.txt`, main block and the two ladder blocks):
58 % (57.6, published) ✓; 0.88 (ratio_p50, published; ratio is crew / model, confirmed by the ladder's signs and by
recomputing `median(meas / parent)` = 0.8776 on the per-site table) ✓; crew-sorted 73 % ((0,0.03] published 72.9) ✓,
18 % ((0.3,Inf] published 18.3) ✓; model-sorted 40 % ((0,0.03] published row 40.0, not atlas 41.8) ✓, 84 %
((0.3,Inf] published 84.0, not atlas 80.1) ✓.

PSCIS log (`20261129_pscis_gradient_check.txt`): crew-sorted, all `parent_up` rows: 96 % (95.5), 72 % (71.7), 15 %
(15.3) ✓; sorted by `parent_up_class`, `parent_up` rows: 40 % (40.2), 88 % (88.1) ✓. Both orderings read the same
reading, so "the model" means one thing in the sentence.

Class log (`20261202_sample_site_class_check.txt`, reproduced byte for byte below line 2 by a copy of the staged
script writing to a scratch path): rearing 12 % (CH 12.0) to 25 % (CO 25.3), every other non-WCT rearing key inside ✓;
WCT 6 % (5.9) ✓; spawning 22 % (WCT 22.1) to 30 % (GR 29.8) on default limits ✓; BT spawn 2.5 % ✓; 54 to 1,002 km
(54.3 WCT rear, 1001.6 BT rear, every key inside) ✓; CH rear 566 / 222 ✓ (566 = 375 + 191 over the limit or over
access, 222 = 219 + 3); CO 736 / 531, GR rear 219 / 114, both at 0.0549 ✓; access change 8 % (8.1) to 17 % (16.5) ✓;
"for every species only the model reads over more often": 933/781, 984/913, 792/650, 325/218, 432/343, 524/394 ✓ on
the script's convention (see the finding); blocked 96.9 to 100.0 ✓; let in 14 % (14.2) to 43 % (43.4) ✓.

FDIS sentence (fdis_export.md ~341): its numbers are unchanged; the new clause claims only that the site-sorted
pattern cannot say which reading flattens, which holds whatever the FDIS data, since crew error alone produces it.
No remaining "pulls toward the middle" in `research/`, the vignettes or the README.

## Findings

- **[severity: bug]** data-raw/sample_site_class_check.R:76 and :124-125, research/field_gradient.md:236-238 — the
  script puts a gradient exactly at the access gradient on the accessible side (`g <= access_max + 1e-9`;
  over access is `> access_max + 1e-9`), but link's class is "at or above": `lnk_barriers_unify.R` blocks a species
  where `class_value >= access_gradient_max`, and fresh's `.frs_break_find_multiclass()` puts a gradient in class 15
  when `gradient >= 0.15`. The script header (line 16) and the prose ("or over the access gradient", with link's
  `access_gradient_max` named as the source) present the boundary as link's. The tie is not rare: 61 % of the main
  sites' crew readings are whole percents, so 155 (BT), 168 (CH), 137 (CO), 52 (GR), 55 (ST) and 99 (WCT) crew
  readings in each species' groups sit exactly on 25, 15 or 20 % (the published reading ties at 0 to 7). Recomputed
  with link's `>=` on the same per-site table, the access sentence's quantifier fails: only the model reads over at
  895 against 898 for bull trout and 927 against 1,017 for chinook (crew more often), 743 against 731 for coho, so
  "for every species only the model reads over somewhat more often than only the crew (933 against 781 for bull
  trout…)" is an artifact of where the crews' rounded readings fall on the boundary. The other access figures move
  little (change 8.5 to 16.8 %, blocked 96.9 to 100 %, let in 15.7 to 44.4 %), and in the class table, where
  "habitat" also ends at the access gradient (the cap and BT spawning's 25 % limit), BT spawning goes 2.5 → 2.9 % and
  WCT rearing 5.9 → 6.6 % (the prose's "6 %" becomes 7 %); every other key is unchanged. Either use link's boundary
  (`>=` for over access, habitat `<= limit` and `< access_max`), rerun and re-read the sentence, or keep the
  convention and say in the script and prose that a reading at the access gradient counts as under it, unlike link,
  and drop the "every species" claim, which does not survive the change of convention.
  - **Rule:** writing.md "State each claim by the code's definition"
