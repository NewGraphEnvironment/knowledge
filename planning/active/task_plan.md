# Task: Consolidate research/fdis_export.md under the length limit (#530)

`research/fdis_export.md` holds 3,472 prose words against a limit of 3,000 (the research-file length check,
2026-12-27). Fold it: revise each statement in place, delete what a later finding superseded, keep each
measurement's date and the issues it came from, and leave room for the two open issues that still add to it, the
sample-site gradient follow-ups (#322) and the retune (#491).

## Decided at the gate

No plan gate in this pane (parked for the coordinator's plan gate), so the planner decided these on 2026-12-27.
None of them changes stored data or scope.

- **Aim for at most 2,850 prose words, ceiling 2,950**, limit 3,000. #491 and #322 both add to the file, so the
  margin is for them. The review changed this from 2,750, which the named deletions could not reach.
- **Delete whole statements before compressing sentences.** The last fold (#431) cut by compressing and needed three
  review rounds to restore meaning. A statement leaves only if (a) a later finding superseded it, (b) a tracked
  code header, log, CSV or research file already states it about the same population, date and build, and this file
  points there, or (c) it follows from another figure kept beside it. Move mechanism, never a count: the headers of
  `scripts/0230` and `scripts/0240` say the measurements are in this file.
- **What gives when the named deletions are not enough: wording, never a finding.** Over 2,950 after Phase 2,
  tighten sentences one at a time and list each in `progress.md` for the review. If no honest wording gets to 3,000
  or under, that is a fork for the owner: write which findings could go under "## Open decisions" and stop.
- **Tables, headings and section order stay.** "Placement" and "The site span" are cited by name. No section moves
  to another file (backlog batch 96), and no prose moves into a table to get past the counter.
- **The owner's answer on #431 (2026-12-18) stands:** both superseded-probe and first-read tables are kept.
- **The sentence saying the published build and v3 predate the haul and code corrections stays** until #491
  publishes the corrected build (the issue body).
- **Nothing is re-measured.** A figure is copied unchanged from the file or from the log it names.

## Phase 1: Guard and baseline

- [x] Write a throwaway guard in the scratch folder (not committed). For the file at HEAD and as edited it prints:
  added and removed numeric tokens as multisets (digits with `,` `.` `%`, en-dash ranges, the minus sign, hex ids),
  `#N` references and tracked paths; the heading list; prose words per section and in total
- [x] Record the baseline: 3,472 words, by section: workbooks 532, measured against modelled 495, placement 435,
  hauls 403, counts by age 292, contents 252, site span 248, repeated surveys 211, where it lives 142, header 126
- [x] Grep the tracked tree outside `planning/archive/` and `scripts/logs/`, and the open issues #322, #491, #329,
  #51 and #33, for each figure and section name they take from this file, and run `git grep -n fdis_export` for the
  citers by file name. Known so far, all of which stay true: "Placement" (`CLAUDE.md`, `scripts/0230-fdis-load.R`,
  `research/habitat_thresholds_tuned.md`); "The site span" (`research/discharge_resolution.md`); the Known defects
  table (`scripts/0230-fdis-load.R`, `inst/method/settings.csv`); the width comparison
  (`data-raw/site_gradient_check.R`); "the overlap figures" (`CLAUDE.md`); 51,587 and 45,529
  (`research/habitat_thresholds_tuned.md`); 19,349, 1,799, 17,550 and the 100 m median
  (`research/discharge_resolution.md`); 94 of the 95 groups; 45 of 68; 1,431; 95 hauls on 82 visits; 0.678 with
  16,279 and 2.2 points; `data/fdis_README.md`'s link

## Phase 2: Fold, largest section first

Word figures are budgets (before -> after), not quotas. Before deleting a statement under rule (b), open the named
home and read that it says the same thing about the same population. Read every paragraph that lost a sentence for
a figure left beside the wrong subject, date or build, which the guard cannot see.

- [x] **Move the dates first**, so the section budgets include them: "2026-12-23" (v3 uploaded, #219) and A1's line
  in "Where it lives" ("Checked 2026-11-01; `v3` uploaded 2026-12-23"); medians 2026-12-22 to "Units and codes";
  pass range 2026-12-22 (#470) to "Contents and join structure" (the passes' 2026-11-20 is already there); workbook
  catch and effort 2026-12-07 (#394) and workbooks 2026-12-06 (#346, #333) to "The submission workbooks"; codes
  2026-12-24 (#277) stays on the header line with the hauls
- [x] "The submission workbooks" (532 -> 370). Pass and effort mechanism points to `R/fiss_visits.R`; keep the 203
  blank sites, report 17042's 34 sites, 144 totals and 24,109 fish, the unread labels, and that the published
  evidence predates #346. In the seen-fish paragraph delete only the list of the three ways (from "and reach the
  forms" to "beyond its row's total"), written instead as "three routes, `scripts/0250`'s header". **Keep:** the
  104 and 98 rows and how they were read, "a fish named with no number is uncounted", the four meanings of a blank
  `n_caught`, 743 / 82 / 2 / 69 / 333, that seen fish never reach the evidence, the 21 rows (all char and grayling,
  11 of them report 48876's bull trout), 58778:3's grayling, "no row that left was one the tuning scores", that a
  site whose only fish were seen is a no-fish site, the 18 sites and the log. In the fresh-load paragraph keep the
  same class for every unit, 1,799 new and 1,795 gone, that the unmatched share is not the snapshot's age, the
  957 / 658 / 299 split, the `data/fiss_bcfishobs_class_20261208.csv` path and "A fresh load cannot show records
  the Province's layer lacks"; only the load's record count and detail may go. Cite the `20261215_` class logs, not
  `20261214_` (the table is the read after #403)
- [x] "Measured against modelled width and gradient" (495 -> 405). Both tables stay. Add one lead sentence before
  the gradient bullets: the figures are the full network's (build `1bd35829`) and its limits, both published until
  2026-11-13, unless they say minimal. The limits have moved since (`data/thresholds.csv`); nothing is re-measured.
  Segment-length and stream-order detail points to the 2026-10-30 log, keeping that the segment gradient beats the
  whole line (p90 9.3 against 13.0). Replace "link cutting a segment at a catch would produce; this check cannot
  separate the two" and the `minimal_network_tuning.md` pointer with: on the minimal network, where a segment no
  longer starts at the catch, the gap stays (CH 4.1 against 5.9 %, CO 19.1 against 26.9 %, GR 2.2 against 14.7 %;
  `scripts/logs/habitat/20261103_site_gradient_check.txt`), so the cut at a catch does not produce it. The negative
  gradients: 55 on the full network, 24 on the minimal (same log), all off the stream branch; `knw_rule_in()` fails
  them (`data-raw/site_gradient_check.R`'s header) and the curve and grade clamp them to 0, which stays said. The
  specification paragraph becomes: #92's build; `data-raw/site_gradient_check.R`'s header and the log
- [x] "Placement" (435 -> 350). The two-snap description is in `scripts/0230`'s header: keep "within 500 m" and
  point there. Mechanism that header states (unmapped, placeholder, 6010, why 1425 stays a candidate) goes; the 13
  visits nearest 1425, all placed on it and 12 kept, stay with 1425 as their subject, and so does "whose snap also
  excluded 1425" in the probe table's lead-in. The workbook snap sentence at the end shortens to what `CLAUDE.md`
  and `scripts/0240`'s header both state: two placements in one `flag_far_snap` column. Both tables, the picking
  rules and the limits stay
- [x] "Hauls entered once per species" (403 -> 310). The group definition and the reading-by-shape rule are in
  `data-raw/fdis_split_hauls.R`'s header. Keep the counts, the support, what it changes, what it may get wrong and
  the predates sentence
- [x] "Counts by age code" (292 -> 250). The kinds of free-text code are listed in `data-raw/fdis_age_codes.R`
- [x] "Contents and join structure" (252 -> 220) and "The site span" (248 -> 220)
- [x] "Repeated surveys" (211 -> 190), citing `scripts/logs/fdis/20261017_05_fdis_load.log` in place of `_03`,
  which lacks the 5 pairs, the 78 rows and the 3 fish
- [x] "Where it lives" (142 -> 135): the frozen scripts that read `v2/` are named in `CLAUDE.md`
- [x] "Known defects": the effort sentinel reads 88 sites in every load log, not 91

## Phase 3: Header, index row and citers

- [x] Header (126 -> 105): "**Verified:** 2026-12-24 (hauls and codes, #499, #277); 2026-12-15 (seen fish, classes
  and no-fish sites, #403); 2026-12-13 (fresh bcfishobs load, #384); 2026-12-05 (code, tables and known defects,
  #266). Folded 2026-12-27 (#530); nothing re-measured." The newest read stays first, which the length check ages.
  Add #530 to the issues. The Status line drops "`v2` kept for the frozen scripts", which "Where it lives" says
- [x] `research/README.md` row: add the hauls entered once per species and the unidentified-fish codes, which it
  does not mention, and #530
- [x] Re-run Phase 1's grep: each sentence elsewhere that takes a figure or a section name from this file still
  matches it

## Validation

- [ ] The research-file length check (the script soul's planning convention names under "One topic file", run on
  `research/fdis_export.md`) reads OK with sections=0 and at most 2,950 words, aiming for 2,850; record the count
  and the headroom, and if the aim is missed say which findings held it up
  - Not met: OK and sections=0 at 2,988, over the 2,950 ceiling by 38, 12 words of headroom (`progress.md`,
    "Measurement")
- [x] Heading list unchanged; every added and removed token in the guard's output accounted for
- [x] `python3 -I data-raw/public_sweep.py tree` shows nothing new
- [x] `git diff --stat` touches only `research/fdis_export.md`, `research/README.md` and `planning/`; no test reads
  the file (`git grep fdis_export tests/` finds only a receipt input of that name)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

The proof: the length check, the guard's token and heading diff, and a review that reads every changed sentence
against the sentence it replaces and against the home a deleted statement was said to have, in both directions.
