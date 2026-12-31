# Task: research/habitat_literature.md: consolidate under the length limit (#553)

`research/habitat_literature.md` holds 3,832 prose words against a limit of 3,000 (the research-file check,
2026-12-30). Consolidate it so a reader finds what the literature says about chinook and bull trout habitat limits
without reading two reviews in full: revise each statement in place, delete what a later finding superseded, keep
each measurement's date and the issues it came from, and keep it readable.

## Decided at the gate

No plan gate in this pane (parked for the coordinator's plan gate), so the planner decided these on 2026-12-30,
and revised them the same day after the Plan review (`review-plan.md`). None changes stored data or scope.

- **At most 2,850 prose words**, limit 3,000. Prose words are words on lines outside code fences that do not start
  with `|`. The section figures below are estimates that do not bind: a finding is never cut to reach one.
- **The room left will not hold another species' review** (the two baseline sections stay the bulk of the file). A
  later species' write-up gets its own research file, or this one is folded again. Say so in the archive README.
- **One file, no split.** Other files name three of its headings, so all three stay, and no section moves to a new
  research file. Headings and section order stay. No prose moves into a table to get past the counter.
- **A statement leaves only if** (a) a later finding superseded it, (b) an evidence row, a tracked table, a script
  header or comment, or another research file already states it about the same population, build and date, and this
  file points there, or (c) it follows from a figure kept beside it. One decided exception: the four page
  corrections (Phase 3). Delete whole statements before compressing sentences.
- **A qualifier stays with its claim**: "not a test", "not independent", "a weak one", "from the abstract", "for
  the two species together", "not a MAD", "not redds", and any like them.
- **What gives when the ceiling is not met is wording, never a finding.** If no honest wording gets there, stop, and
  write under `## Open decisions` each finding that could go, in plain words: what a reader would no longer learn
  and where it is still held.
- **The sentence "BT has no cited source anywhere in bcfishpass" stays verbatim** (`research/access_gradients.md`
  quotes it).
- **`research/baseline_anchoring.md` is not edited.** It holds both retunes' pick tables and their logs, and little
  of the prose around them, which stays here (Phase 2).
- **Nothing is re-measured.** A figure is copied unchanged from the file, its row, its table or its log. The header's
  `**Verified:**` date stays 2026-12-05 unless every retained statement is re-read; the consolidation is named beside
  it.
- **No NEWS entry, `Bump: none`**: `research/` is outside the package.

## Phase 1: Guard and ledger

- [x] Write a throwaway guard in the scratch folder (not committed). It compares the file as edited with the file
  at `1e257507`, never at `HEAD`, which holds the edits once a phase is committed. It prints numeric tokens added and
  removed as multisets (digits with `,` `.` `%`, en-dash ranges, hex ids), evidence data rows cited, `#N`
  references, tracked paths, quoted strings, the heading list, and prose words per section and in total
- [x] Record the baseline in `findings.md`: 3,832 words (header and scope 349, thresholds 91, values 140, chinook
  1,249, bull trout rearing 1,436, bull trout literature 299, corrections 86, timing 62, quote check 120)
- [x] `git grep -n habitat_literature` outside `planning/archive/` and `scripts/logs/`, and record what each citer
  takes: `inst/method/baselines.csv` (chinook's 4 m spawning width as a discharge surrogate),
  `research/access_gradients.md` (the quoted sentence), `research/baseline_anchoring.md` (both baseline headings),
  `research/bt_spawning.md` (Bustard and Schell 2002, 1 to 4 %), `research/bull_trout_redds.md` (the bull trout
  heading), `research/ip_models.md` (the status of the bcfishpass thresholds),
  `research/tuning/blocks/bull_trout_rearing.yml` (two Idaho papers and one curve, under the bull trout rearing
  heading), `research/bull_trout_forms.md`, `research/bull_trout_juveniles.md`, `research/bull_trout_migration.md`
  and `research/README.md`
- [x] Start a ledger in `findings.md`, filled as each section is folded: every sentence and table cell of the
  `1e257507` text that changes, marked reworded (with the new text) or removed (with its home under rule a, b or c,
  opened and read). A statement with no home is kept

## Phase 2: Fold the two baseline sections

Compress a paragraph or keep it; drop one only where this list says so or the rule above gives it a home.

- [x] Chinook (1,249; estimate 700 to 800). Keep "What link holds", "What we asked" with its two terms, "What we
  proposed" and its table, the rearing MAD paragraph (the only change, 0.28 to 0.5 m³/s, in link's `default` since
  0.107.0, stated once), how the retune judged, the spawning check against known reaches and "What this is not"
- [x] Chinook's "What it shows": replace the picks table with its verdict and a pointer to
  `research/baseline_anchoring.md`, and keep, since no other research file holds them: 102 rules in the region with
  MAD floors 0.1 to 1 m³/s (16 at 0.5) and gradients 7 to 30 %; all of them three parts from the width start, so the
  tie goes to the best score; the flow start on the floor before 0.107.0 199 behind (SE 85); the literature's floor
  is one the records admit and steers only the flow start; a `default` sized by MAD would let it choose among the
  region's rules; the pick from bcfishpass's values was the pick from link's `default` before 0.107.0
- [x] Bull trout rearing (1,436; estimate 1,000 to 1,150). Keep "What link holds", "What we asked" and "What we
  propose" with its table. In the gradient and size paragraphs, drop only what the table already says, and keep what
  each source can and cannot show: the cut is in a stream network and is the same evidence twice; the comparisons
  that disagree, with their rows; link's held-out test on two species together and the Babine groups; the map-read
  22.5 %; why 15 % and the owner's decision of 2026-12-28; wetted width against modelled width
- [x] Bull trout rearing's "What it shows": replace the picks table with its verdict and a pointer, and keep: 241
  rules in the region, all sized by MAD, gradients 10.49 to 30 %; the new pick admits every stream the published
  rule does, and more; neither start is among the accepted rules on the published network; the case for 15 % is the
  literature's, not the tuning's
- [x] "What this is not" (bull trout) stays, with why our own catch records are left out of the case for 15 % (the
  tuning scores the same visits)
- [x] Both "The rows checked" paragraphs: cut to what was read, when, and what was not had (Rodtka et al. 2015,
  Watson and Hillman 1997). A source correction stays only where no row's note or field carries it, moved beside the
  statement it qualifies. Ripley et al. 2005 was read from its abstract (rows 1345, 1346): say so beside the Kakwa
  claims before cutting it here
- [x] Check that the two Idaho papers and the Northwest Territories curve still sit under the bull trout rearing
  heading, as the tuning page's block says

## Phase 3: Fold the rest

- [x] Header and scope (349; estimate 270): drop the per-species row counts and the superseded gate runs, name the
  latest full gate run, `scripts/logs/habitat/20261229_literature_verify.csv` (1,346 rows: 814 text, 340 table, 123
  OCR, 9 abstract, 60 `none`), and keep the issues and the retune log prefixes. Add that #553 consolidated the file
  on the day it is done, with nothing re-measured
- [x] "Bull trout: what the literature does and does not give" (299; estimate 240). The "< 2 m wetted is the lower
  limit" bullet is superseded for any bull trout by the fish found from 1.0 m in Montana and at 1.5 m near the Boise
  basin (rows 1314, 1320): keep the spawners' floor (Hagen et al. 2015 and 2020, the same lead author, so one line,
  not two) and point to the rearing section for the rest. Keep Isaak's trim at about 1 m wetted for bull trout and
  cutthroat together. The rearing-gradient bullet goes only once its Morice minimum of 1 %, mean of 3.2 %, n = 33,
  Bitterroot lower end of 1 % and Porter 2008's catch rates each stand in the rearing section. Keep spawning
  gradient and stream order
- [x] "Corrections to earlier readings": keep the Roberge et al. 2002 transcription error. Delete the four page
  corrections once rows 11, 86, 91 and 98 are read to carry C-8, p. 23, p. 31 and p. 10: they correct a closed review
  whose pages nothing here takes (decided exception)
- [x] "Timing": keep the finding about the six unsourced windows as of #19, 2026-09-29, not searched again, after
  checking which six against `data/life_history_timing.csv`; delete the truncated key, which that table records
- [x] "How a quote is verified": a short pointer to the header of `scripts/0280-literature-verify.R` and the comments
  above its token and unit-rescaling code, keeping that a table row's tokens must be adjacent (the header says only
  "close together") and the #19 archive
- [x] Update the file's row in `research/README.md` to what it now covers

## Phase 4: Check

- [ ] The prose count is at or under 2,850 (the research-file check, which `/planning-archive` also runs, counts the
  same way and reads `OK`)
- [ ] Run the guard against `1e257507`. The only new numbers and references are the gate log's name and its status
  counts, the consolidation date and #553; every removed number and row citation is in the ledger
- [ ] A fresh reader who did not do the fold reads each changed section, old against new with the ledger, and says
  which population, date, direction, qualifier, attribution or row citation changed, moved or vanished (put this in
  the `/code-check` brief). Fix what it finds
- [ ] Read every reworded sentence against its evidence row, table or log (the evidence gate does not read this
  file's text), and every quoted string against its row
- [ ] The three named headings and the quoted sentence are present; every citer from Phase 1 still reads true
- [ ] `python3 data-raw/public_sweep.py tree` and `commits` pass

## Validation

- [ ] `git diff --stat origin/main...HEAD` shows only `research/` and `planning/`
- [ ] Prose words at or under 2,850, the research-file check `OK`
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

No test reads `research/habitat_literature.md`, and no evidence row or generated page changes, so the proof is the
ledger, the guard, the fresh read and the research-file check.
