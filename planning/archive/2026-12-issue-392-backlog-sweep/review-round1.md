# Code check round 1: backlog sweep #392 (branch `392-backlog-sweep-2026-12-06`, base origin/main 69c6ec71)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of the `## Mechanisms` H3s, table rows skipped. Read in full: "A guard that fails toward
  pass", "A fixture that cannot reach the failure mode", "A proxy is not the property", "Verification that reads its own
  output", "A guard's scope, escape hatches, and remedies", "A fix lands in one of two callers that share a harness", and
  part of "Restore the bug and prove the guard fires". The other 7 Mechanisms H3s (shared working tree, wrapper's exit,
  zero-length/empty/unset, the probe is broken, written data outlives the fix, serialization, one fact derived twice)
  read from the index only. None of the "Rules that stand alone" sections read in full (0 of 13 apply to a planning-only diff).
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read in full. The diff holds no R, shell
  or spatial code: it changes only planning markdown, so no heading names a tool, shape or pattern the diff uses
  (all headings unread).

Checks run: `backlog_moves.sh list`, `next`, `lanes`, `unplaced`, `prwaits` on the file (read-only), and `unplaced` on a
scratch copy with moves 38 and 40 ticked. Every Touches path checked with `git cat-file -e origin/main:<path>` (all exist).
The code premises checked at origin/main: `R/fiss_nfc.R:67-68`, `R/fiss_visits.R:90-91`, `scripts/0156-rag-dedup.R:29` and 120,
`scripts/0250-fiss-evidence.R:300` and 373-374, `scripts/0310-evidence-build.R:423-428`,
`data-raw/workbook_bcfishobs_class.R:48-51`, `data-raw/grayling_workbook_use.R:100,172`, the `table` argument of
`R/bcfishobs_match.R`, and the effort columns in `data/nfc.gpkg`. Data checks: 120 fractional `n_caught` rows in
`data/fiss_site_species.csv`, all of report 17042, summing 23,801; 52 "Trout Perch"/"Peamouth" rows. Issues read: #318,
#373, #380, #381, #383 to #387, #391, #394, #395, and fresh's open bcfishobs issue. #394's and #395's bodies match
task_plan.md's two drafts apart from a trailing newline. The four new clashes `lanes` prints match the four new `waits on`
edges. Carry lines match the Order rows' tracking umbrellas, no stand-in number is left outside findings.md's
provenance sentence, and no private fact was found in the new text.

## Findings

- **[severity: bug]** planning/active/review-plan.md:12, planning/active/task_plan.md:54, and #391's body (its
  "Measured (2026-12-06, backlog sweep #392)" bullet). Each says `data/fiss_evidence.csv` holds no row of report
  17042 ("0 rows of report 17042"; "the file holds no row of report 17042"). On origin/main it holds three:
  `site_visit` 17042:72, 17042:77 and 17042:79, all GR, `n_caught` 1 each. The conclusion still holds: the table has no
  fractional `n_caught`, and all 120 fractional rows are ungrouped species. `planning/backlog.md`'s own wording (the
  `**Verified:**` paragraph and batch 56) is correct, because it claims only that the fractional totals are left out.
  Why it matters: #391's body is the spec move 38 plans from. Batch 56's gate asks about values "the form marks as an
  estimate" and about "whole-number estimates in grouped species". Report 17042's three GR rows are exactly the
  whole-number, grouped rows of the report known to carry estimates, and 17042:72 is #381's own example site. A planner
  told the report has no evidence rows would skip checking whether those rows are estimates, and whether that decision
  moves the evidence recipe that move 8's rebuild carries. Fix: in #391's body and the two plan files, write "no
  fractional `n_caught`; report 17042's three rows there (17042:72, :77, :79) are GR, whole-number counts".
  - **Rule:** none

- **[severity: fragile]** planning/backlog.md:888 (batch 46: "Move 38's batch 56 changes it again (#386's area)") and
  planning/backlog.md:1045 (batch 54: "Move 40 (#380) fixes `0153` and `0156` first"). `backlog_moves.sh unplaced`
  (header, lines 90-103) treats an issue number anywhere in an unticked batch's prose as placement. So #386 now reads as
  placed in batch 46 as well as 56, and #380 in batch 54 as well as 59, for as long as moves 8 and 36 stay open. That
  disables the mechanism the file's header relies on: a member a merged move leaves open (a split piece, or a member
  not closed) is read as unplaced, and the next sweep places it. Reproduced on a scratch copy with move 38 / batch 56
  and move 40 / batch 59 ticked: `printf '#386\n#380\n#381\n' | backlog_moves.sh unplaced` printed only `#381`. #386
  and #380 were masked by batch 46's and batch 54's prose. (Batch 46's existing #346 mention has the same shape and was
  harmless only because #346 closed.) Fix: drop the issue numbers from those two cross-references, e.g. "Move 38's
  batch 56 changes it again (its area fix)" and "Move 40 fixes `0153` and `0156` first". The issue numbers stay in
  batches 56 and 59 and in the `**Verified:**` paragraph, which is provenance.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

index, diff and changed files read from file
