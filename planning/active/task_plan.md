# Task: research/fdis_export.md: consolidate under the length limit (#431)

`research/fdis_export.md` holds 3,713 prose words today (`research_check.sh`, 2026-12-18; the issue's 3,316 was
the count of 2026-12-15, before #405's seen-fish material landed), over the 3,000-word limit. Consolidate it:
revise each statement in place, delete what a later finding superseded, and keep each measurement's date and the
issues it came from on its header line. The sentences that `CLAUDE.md`, `scripts/0230-fdis-load.R` and other files
cite by section ("Placement", "The site span") keep their headings. Its `research/README.md` row says what it
covers today.

## Decided at the gate

No plan gate in this pane (parked for the coordinator's plan gate); the draft was reviewed by the Plan agent
(`review-plan.md`).

- Cut and tighten prose only. Every number, date and issue reference that survives is copied unchanged; no section
  is renamed; no new measurement is taken. Moving prose into tables to pass the counter is a non-goal (a table row
  is not counted, and consolidating means saying less, not hiding words).
- Target at most 2,900 prose words (a margin for the research-file additions already queued behind this file).
  The review's budget per section: workbooks 250-300 words, measured-vs-modelled 90-120, Placement 80-110, age
  codes 70-90, header 60-70, repeated surveys 50-60, contents and join 50-60, site span 40-50.
- The seen-fish mechanism (`n_seen`, `nfc_source`, `fish_seen`) is already stated in `CLAUDE.md` and
  `R/fiss_nfc.R`; this file keeps the measurements and the one sentence saying where the mechanism is written
  (about 130 words saved).
- Verified line: each measurement keeps its own date. Order the real reads newest first, so the age check reads the
  newest actual read (2026-12-15), and say once, with the fold date 2026-12-18, that the fold re-measured nothing.
  A fold date placed first would claim a re-read that did not happen.
- The header's "Produced by" keeps the script families only; each retained measurement keeps its producer in a
  clause of its own section where the script and log prefix are named today ("never a number without its
  producer").

- Answered at the plan gate, 2026-12-18 (issue body): decision 1, the superseded 2026-09-26 "first read" and
  `fwa_indexpoint()` probe prose is deleted and both tables are kept (option a).

## Phase 1: Guard and baseline
- [x] Write a throwaway guard script in the scratchpad: for the file at HEAD and the edited file print the
  multiset of numeric tokens (digits with `,` `.` `%`, ranges with an en dash, the true minus, hex ids such as
  `1bd35829`), `#N` and `owner/repo#N` references, and `scripts/`, `data/`, `data-raw/`, `research/` paths, as
  ADDED and REMOVED; it also prints the heading list diff and the prose-word count (`research_check.sh`)
- [x] Record the baseline: 3,713 words, the heading list, the token multiset
- [x] For each REMOVED token the guard prints, grep the repo outside `planning/archive/` for it, so no figure a
  citer quotes is orphaned (the citers named below are the known ones)

## Phase 2: Consolidate, largest section first
Each section is its own edit; run the guard after each, and the heading diff at the end.
- [x] "The submission workbooks" (769 words): seen-fish paragraph to about 170 words, the fresh-load paragraph to
  about 80, the first paragraph tightened; keep 45 of 68, the class table, 743 / 82 / 2 / 69 / 333, 104 / 98 /
  21 / 18 and the log path, each beside its date
- [x] "Measured against modelled width and gradient" (519): the 2026-09-26 first-read prose and the flip-rate and
  at-the-limits bullets; keep both tables, 0.678, 16,279 and 2.2 points
- [x] "Placement" (532): the probe paragraph and the weak-check sentences; keep both tables, 45,529 / 10,210 / 748
  and the limits' rule
- [x] "Counts by age code" (386): species shares, the chinook and char count sentences, the ages-9-to-25 sentence
- [x] "The site span", "Repeated surveys", "Contents and join structure" and the header's Produced-by list
- [x] Read each paragraph that lost a sentence for a figure left beside the wrong claim (a set diff cannot see
  that), and each kept figure for its date ("published build 2026-11-20", "2026-12-04", "read 2026-12-15")
- [x] Figures cited elsewhere stay: 19,349 and 1,799 (`research/discharge_resolution.md`), 94 of the 95 groups
  (`scripts/0230-fdis-load.R`), 45 of 68 (`scripts/README.md`, `CLAUDE.md`), 1,431 (`research/bt_spawning.md`),
  0.678, 16,279 and 2.2 points (`research/field_gradient.md`), the Known defects table (`scripts/0230`,
  `inst/method/settings.csv`), the Provenance dates (`data/fdis_README.md` links the file by URL)

## Phase 3: Wire-up
- [x] Rewrite the Verified line as decided above, with #431 (fold) on the issues list
- [x] Rewrite the `research/README.md` row in one line: what the file covers today, the workbooks, catch, effort and
  labels, the seen-fish and class tables included
- [x] Grep `CLAUDE.md`, `scripts/`, `data-raw/`, `research/`, `inst/` and `data/*_README.md` for a sentence that
  restates a figure or section name from the file, and confirm each still matches

## Phase 4: Validate
- [x] `bash <soul>/skills/_shared/research_check.sh research/fdis_export.md` reads OK, sections=0; note the final
  word count and the headroom: 2,980, 20 under the limit (the 2,900 target is missed by 80)
- [x] Heading diff empty; guard prints no ADDED token bar the header's date; every REMOVED token reviewed.
  ADDED also holds #431 and the pointer paths (`R/fiss_nfc.R`, `R/fiss_visits.R`, `scripts/0250`), no new figure
- [x] `python3 -I data-raw/public_sweep.py tree` (it takes a mode, not a file) shows nothing new
- [x] No test reads the file (confirmed: nothing pins its text or md5); `git diff --stat` touches only
  `research/fdis_export.md` and `research/README.md`
- [x] `/code-check` on the diff

## Validation

- [x] No test reads the file (grep of `tests/`); the suite was not run locally
- [x] `/code-check` clean (once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion
