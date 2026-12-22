# Code-check round 3 (#465)

## Checklist read

- `code-check-python.md`: in full (the diff has no Python).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows and evidence blocks skipped); no other heading
  read in full (the diff touches no YAML, URL building, dispatch, spreadsheet or security surface).
- `code-check-r.md`: three headings read ("`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "`on.exit()` at a
  script's top level never fires", "Rscript reads a script as it runs, so never edit a script while a run of it is in
  flight"); the rest not read (the diff's R is `Sys.getenv()` guards, `if` blocks and `quit()`).
- `code-check-shell.md`, `code-check-spatial.md`: no heading read; the diff uses no shell or spatial tool.

Index, diff and changed files read from file.

## The mechanism behind rounds 1-2

Each earlier finding is one fact stated in several places, where the places were written from a description of the
thing rather than from the thing: Fraser et al.'s window from Sandercock's relay ("in gravel", "spawning to emergence")
rather than Fraser's p. 65; the store additions from the list of filed works rather than the rule that a store ingests
PDFs; the mode's exit from the author's model of it rather than `res_pass`'s complement. Each fix revised the copy a
reviewer named, so the other copies written from the same description stayed. Every copy this diff reaches:

Fraser et al.'s window (spawning to median fry migration past hub 290, a downstream counting fence; PDF of
fraser_etal1983BigQualicum, pp. 65-67):
- NEWS.md bullet: holds.
- data/coho_additions.csv, Fraser row's `why`: holds (it names Sandercock's relay, as Fraser's own heading "Coho egg
  incubation" does).
- data row 1305's note, quote, value, bound (a single value coded `range` min = max, as BT row 534 is): hold.
- data row 1305's `life_stage`: fails (finding 1).
- research/coho_incubation.md body (lines 37-46) and gap bullet (line 229): hold.
- research/coho_incubation.md "In brief" (lines 21-22): fails (finding 3).
- research/thermal_requirements.md header and new table row: hold. The "No source read" sentence below the row: fails
  (finding 2).
- coho_spawning.md line 87 and coho_smolts.md line 113 (Fraser on adult and smolt timing, pre-existing): not about the
  window; hold.

The mode's failure set (`res_pass` is `verified_text` or `verified_ocr`; every other research status fails; and the
table reads, key resolution and cred checks run before it):
- CLAUDE.md line 654: fails (finding 4).
- 0280 header line 14: fails (finding 5).
- scripts/README.md, NEWS.md: state no exit rule; hold.

Filed works against store inputs:
- NEWS.md: the three PDFs join the stores, Konecki as its abstract: holds.
- coho_rearing.md gap bullet, coho_spawning.md and coho_rearing.md "Read and not quoted": each new work described;
  hold. No coho file still lists Brett 1952, Konecki et al. 1995, Pess et al. 2002 or Fraser et al. 1983 as not held
  (searched every `research/coho_*.md`).

## Findings

- **[bug]** data/literature_evidence.csv data row 1305 (file line 1306) — `life_stage` is `fry_migration`. The
  vocabulary `knw_literature_read()` validates against is `knw_timing_stages()` plus `access` (R/literature.R lines 4
  and 81), and R/timing.R line 4 defines `fry_migration` as "upstream movement of fry". Fraser et al.'s fry migration
  is the downstream run past the counting fence (PDF of fraser_etal1983BigQualicum, p. 67: "Mid-timing of fry and smolt
  dowstrean runs"; the fry are counted "migrating past the main fence"), and the quantity is the egg
  incubation total (the section is "Coho egg incubation", p. 65). A reader or a filter on stage reads the row as
  degree-days for upstream fry movement. The code was chosen by the word at the window's end, not by the vocabulary's
  definition: the same mechanism as round 1's "time in the gravel". `incubation` with `metric` `unstated` keeps it out
  of every to-hatch and to-emergence cell (`meets()` requires `metric %in% cell$window`) and says what was measured; the
  note already gives the window.
  - **Rule:** none

- **[fragile]** research/thermal_requirements.md:82 — "**No source read** gives degree-days to emergence for BT, CH, CO
  or ST" now sits directly under the row this diff adds, which says "Sandercock 1991 relays it as spawning to
  emergence", and coho_incubation.md quotes Sandercock giving exactly that CO figure. Round 2 reworded the same claim in
  coho_incubation.md's gap bullet (item 5) from "gives" to "measures" for this reason; this copy kept "gives". The
  sentence predates the branch, but the branch's own row now contradicts it.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[fragile]** research/coho_incubation.md:21-22 — the "In brief" bullet states as a finding that in the Big Qualicum
  "eggs and alevins stayed in the gravel from December to May". That is Sandercock's reading ("in the gravel ... from
  December until May"); this diff's body (lines 37-46, item 2 and item 3) now says Fraser et al.'s period ends at the
  median date of fry migration past a counting site and "is not emergence", and Fraser p. 67 says some rearing took
  place between emergence and migration. It is the copy of round 1's "measured the time in the gravel" that the fix
  did not reach; the bullet needs the period's end or Sandercock's attribution.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[fragile]** CLAUDE.md:654 — "fails only on the research files (a quote or a file's form), never on coverage"
  (item 6). `ONLY=research` still runs `knw_literature_read()` and `knw_ip_read()` on the tables (0280 lines 163-164),
  whose row rules `stop()` (R/literature.R lines 196-291), and the cred floor and snapshot checks (lines 174 and 182),
  so a malformed row in the evidence or registry table (an `EVIDENCE=` draft, the case the paragraph is for) exits 1
  with no research file at fault. "never on coverage" holds; "only on the research files" does not.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[fragile]** scripts/0280-literature-verify.R:14 — the header lists a file's form failures after a colon, "a stray
  quotation mark, no quotes, a missing file", which reads as the set. `research_parse()` also fails `file_not_utf8`,
  `html_quote`, `text_outside_a_block` and `blockquote_text_outside_quote` (lines 637-682), and `res_pass` passes only
  `verified_text` and `verified_ocr`. Item 6's revision; the list and the code are two lists that agree on three
  members.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and sound

- 0280's `ONLY=research` code: nothing in the research block reads an object only the skipped blocks define
  (`group_items`, `check_row`, `quote_row`, `PASS` stay outside them); the `LOG` and empty-`QUOTED` refusals run before
  `load_all()`; `Sys.getenv("QUOTED", unset = NA)` separates unset from empty.
- Row 1305's quote, window, 32-day offset, base 0 °C (p. 36, the chum method p. 65 points to), 1,118 and 1,004, and
  1036 ± 138 (Table 33): each read on the OCR's pages.
- Konecki et al. 1995 as "critical thermal maxima of wild coho fry": its CrossRef abstract (field-captured juveniles).
- Data row 1036 against coho_rearing.md's McMahon sentence: the row says what the sentence says.
- The coho additions rows parse to 23 columns with the header's names.
