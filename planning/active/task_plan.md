# Task: Backlog move 62: research/flow_requirements.md consolidated, research/fdis_export.md's pass range (#490)

**If we do it:** `research/flow_requirements.md` is back under the research-file length limit, and
`research/fdis_export.md` states the pass range the FDIS export holds. **If we never do:** the research-file check
flags the flow file at every pass, and a reader sizes a pass-level model for at most 8 passes when 53 visits have more.

One batch (81), two members (#467, #470), one pull request. Both files are research write-ups: no code, data table or
test changes, and no test reads either file.

## Decided at the gate

No plan gate in this pane (parked for the coordinator's plan gate). These are mechanism choices made while planning,
2026-12-21; nothing here is the owner's approval.

- One phase for the one batch; #470 first (small), then #467.
- #470 uses the issue's sentence. The issue's count of multi-method visits (2,539; measured 2,569 today) is in neither
  the sentence nor the file.
- The plan review (`review-plan.md`, 2026-12-21) changed: the guard's base, the modelled-flow statement in the flow
  file, the word budget's cuts, the wording of the read-for-meaning claim, the pre-build command and the checks below.
- #467 aims at 2,750 prose words or fewer, so the next finding added does not put the file straight back over. The
  requirement is only that the check reads OK (3,000 or fewer): a qualifier, population, date or caveat is never cut
  to reach the aim, and a missed aim is reported.
- #467 re-measures nothing. The evidence table was last changed 2026-12-05, the timing table 2026-11-24, and the two
  collection lists still hold 26 and 17 rows. So the flow header keeps 2026-12-15 first on its `Verified:` line, gains
  only a dated pointer there, and #467 and #448 join its `Issues:` line. #470 does re-read the export, so
  `fdis_export.md`'s header gains a date scoped to the pass range.
- Headings of `flow_requirements.md` may be merged or renamed: the live files that cite it (`CLAUDE.md`,
  `research/*.md`) name the file, not a section. `fdis_export.md`'s headings stay (other files cite them by name).

## Phase 1: Batch 81 (#470, #467)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" origin 490 490-backlog-move-62-research-flow-requiremen --batch 81`.
  Any line but `FREE`, or a non-zero exit: build nothing, write the line under `## Open decisions` and stop. Set `T`
  first, from the repo root: `SOUL=$(cd ../soul && pwd -P) && source "$SOUL/skills/_shared/soul_shared.sh" &&
  T=$(soul_published_tree "$SOUL" --offline-falls-back-to-head)`. The research check is
  `$T/skills/_shared/research_check.sh`.
- [ ] Guard script in the scratchpad (not committed). For each of the two files, the working copy against the branch
  point, `git show $(git merge-base origin/main HEAD):<path>` (never `HEAD`, which hides whatever is already committed),
  print ADDED and REMOVED multisets of: numeric tokens (with `,` `.` `%`, en-dash ranges, the true minus), row numbers,
  `#N` and `repo#N` references, paths, and backticked tokens; plus the heading-list diff. Record the baseline prose
  words from `research_check.sh`: 3,026 (flow) and 2,980 (export). The sentence enumeration below uses the same base.

### #470: `research/fdis_export.md`

- [ ] Re-read the pass counts from the export's `2020-11-16/visits.csv` (public under `s3://fresh-bc/fdis/`; the ignored
  `data/fdis/` of a main checkout holds a copy): group by the first three `_` parts of `KEY`. Expect 62,892 rows,
  53,018 visits, 47,270 with one row, 5,748 with more, 53 with more than 8, maximum 24. A different result is reported,
  not written over.
- [ ] In "Contents and join structure", change `2–8` to `2–24` and `up to 8×` to `up to 24×`, and add after the bullet's
  sentence: "A pass is a method × haul row, so a multi-method visit's sweeps count as passes."
- [ ] Header: put `<today> (pass range);` first on the `Verified:` line, and add #470 to `Issues:`.
- [ ] Pay for the added words (about 20) with cuts in the same file: it ends at 2,980 prose words or fewer. Remove
  "The 2026-12-18 consolidation (#431) re-measured nothing." (6 words). This one sentence is the only exception to the
  next rule: with no 2026-12-18 read on the `Verified:` line, nothing is claimed by dropping it, and #431 stays on the
  `Issues:` list. Take the rest from wording only, never a number, date, issue, path or caveat. If that cannot be done
  without changing a claim, stop at 3,000 or fewer and report the count.
- [ ] Enumerate every sentence changed in this file against the base, as under #467's last box: same claim, same
  population, same qualifier.

### The script header (Open decision 1)

- [ ] Unless the answer is (b): in the header comment of `scripts/0230-fdis-load.R`, lines 8–9, change `2-8` to `2-24`
  and `8x` to `24x`; nothing else in the script. On (b), file the issue instead and leave the script alone.

### #467: `research/flow_requirements.md`

Edit one section at a time and run the guard after each. Before removing any figure or account of how something was
checked, confirm it is held where the reader is sent (the #44 or #412 planning archive, or the data table), and grep
the repo outside `planning/archive/` for a file that quotes it. Moving prose into tables to pass the counter is not
consolidation.

- [ ] "How the rows were checked": keep what holds now (every quote verifies, with the log and its read date; #44's
  rows went through meaning audits; of the 38 rows after 1070, 13 were read against their pages, namely the five `FISH`
  rows, the seven grayling rows that fill a cell and row 1250, and 25 are gate-verified only). Never write that all 429
  were read for meaning, and widen no scope the file states today. Cut the round-by-round account and point at the #44
  and #412 planning archives, which hold it.
- [ ] "The six late sources (rows 1015–1070)": say what each source gives, not when it was read, and delete "with the
  same rules and two audit rounds" outright (there were three). Keep every row range
  and value, and the point that a secondary source's number is not the original's, with the five restated rows.
- [ ] "Left out, and why": merge the two `**Scans:**` bullets into one; keep every excluded class and row number.
- [ ] "How to read the rows", the generic floor, and the header's provenance: cut history a later state superseded (the
  `discharge` row that moved, the rescale `0280` "no longer" does) and state what holds. Keep the header's dates, issues,
  producers and row accounting.
- [ ] "Comparing a need with #42's monthly flows": retitle it "Comparing a need with modelled monthly flows". Its
  sentence "#42 found that the model overstates drought low flows, so a modelled month that clears a need in a dry year
  is weak evidence that the need was met" is superseded (`modelled_discharge.md`, "These are normal-year flows").
  Replace it with: "The published monthly flows are 30-year means (`modelled_discharge.md`), so no single dry year is in
  them: a month that clears a need clears it in a normal year only. How far a dry year falls comes from gauges
  (`window_low_flow.md`)."
- [ ] Same section, after "Compare them with the same month's modelled mean.": add that `segment_low_flow.md` (#448)
  sets the upper Bulkley's September need against the reach's segments and finds both modelled sources read high there
  against the gauge. Read it first; copy none of its numbers.
- [ ] Header: add `segment_low_flow.md` (#448) and #467 to the `Issues:` line, and date the new pointer on the
  `Verified:` line after the full date, as the `window_low_flow.md` pointer is.
- [ ] Keep the percent-of-MAD needs `segment_low_flow.md` cites (20 % of MAD and the 2022 policy's classes), so its
  citation needs no edit, and the comparison of each kind of row with monthly flows that `modelled_discharge.md` cites.
- [ ] `research/README.md`: the flow file's row says what the file covers after the edit, with #467.
- [ ] Enumerate every sentence, bullet and table cell the diff wrote or changed, each with the old text it replaces and a
  verdict: same claim, same population, same qualifier. A set diff of numbers passes while a qualifier moves, so read
  both directions (what the new text adds, what the old text said that is now nowhere).

## Validation

- [ ] `research_check.sh research/flow_requirements.md research/fdis_export.md` reads OK for both; record both word
  counts. `fdis_export.md` is 2,980 or fewer
- [ ] In `fdis_export.md`: `grep -c '2–8'` is 0, and "2–24", "up to 24×" and "sweeps count as passes" are each present
- [ ] Guard, against the branch point: the flow file gains no value it lacked there bar #467, #448, the pointer's date
  and what the replacement sentence holds; every extra occurrence of an existing token and every REMOVED token is
  explained. The export file adds only 2–24, 24×, the header date and #470
- [ ] `python3 -I data-raw/public_sweep.py tree`, run after `/planning-archive`, exits 0. Before the archive its only
  `local_path` hits are the parked resume block's checkout path in `planning/active/progress.md`
- [ ] `git diff --stat origin/main...HEAD` touches only the two research files, `research/README.md`, `planning/` and, unless Open decision 1 is answered (b), the two
  comment lines of `scripts/0230-fdis-load.R`
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

PR: `Bump: none`, and the body closes #467, #470 and #490. `planning/backlog.md` is left to the next sweep.

## Open decisions

1. **The FDIS load script's header has the same old pass range: fix it in this pull request too?** The comment at the
   top of `scripts/0230-fdis-load.R` says multi-pass visits have 2-8 passes and weigh up to 8x. Neither issue names it.
   - (a) Recommended: fix the two numbers here. Only a comment changes, nothing runs differently, and no open pull
     request edits the file; `git diff --stat` then lists it too.
   - (b) file it as its own issue. This pull request stays two research files and their index; the script's comment
     stays wrong until that issue is built.
   If not answered: the two numbers are fixed here, as (a).
