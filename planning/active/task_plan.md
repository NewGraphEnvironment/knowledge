# Task: Backlog move 55: evidence rows, row 1027's note and the coho follow-ups (#465)

**If we do it:** data row 1027's note states what its page prints, and the coho files gain the works and the
degree-day row they list as missing, with `0280` able to check a research file alone. **If we never do:** a public
table keeps a wrong coefficient of variation, the coho files keep listing those works as not read, and each drafting
round checks its quotes through stub tables.

Move 55 of `planning/backlog.md`, one batch (74), one pull request. Members: #442 (row 1027's note reads a CV of
36 %, the page prints 3-6 %) and #444 (coho follow-ups: missing works, a degree-day row, row 1036, a research-only
mode for `0280`, drafting notes). Both issues carry a "Measured (2026-12-20, planning #465)" section written while
this plan was drafted; the build reads them first.

## Decided at the gate

Drafted with no plan gate in this pane (parked for the coordinator's plan gate); these are the drafter's
decisions, 2026-12-20, open to the owner at that gate.

- **One phase, as the move asks** ("one phase per batch, one pull request"): batch 74 is Phase 1, its work in the
  order below, each group its own commit.
- **The research-only mode is `ONLY=research`** on `0280` (mechanism): it reads the tables and resolves keys as
  now, skips the evidence-row and registry checks, the model links, timing sources and the coverage, thermal, flow
  and access grids, and exits on the research quotes alone. Any other `ONLY` value refuses. It replaces the
  stub-table recipe in the instructions file (the paragraph "A research file's quotes check in seconds with no
  evidence run"), whose `QUOTED=` and `LOG=` stay.
- **Brett 1952, Konecki et al. 1995 and Pess et al. 2002 are filed, read and placed in the coho files' gap and
  "read and not quoted" lists, or quoted where a passage settles a gap the file names** (scope as #444 states it:
  "candidates for `data/coho_additions.csv`"). A coho value any of them prints that the evidence table lacks is
  not drafted here: it goes to a new issue naming move 55, placed nowhere in the backlog file, as the move's own
  split rule says.
- **Fraser et al. 1983's row is coded by the table's rule for a window the vocabulary lacks**: `metric` `unstated`,
  the window (median spawning date to median fry migration past a counting site, hub 290) in the note, so it fills
  no to-emergence cell and data row 665's `none` row stays (#444's Measured section). The quote is `ocr`: the text
  layer is garbled, and `0280` already runs `ocrmypdf --force-ocr`.
- **The installed `link` stays at 0.78.1** (stale against 0.112.4): `0280` reads only its modelled and paused
  species for the access grid, a newer `link` could change that set mid-move, and other scripts on this Mac are
  pinned to 0.78.x. No other stale first-party package is read by this work (`0280` loads the source tree;
  `cred` is current).
- **Drafting notes go in the instructions file's "Drafting evidence or registry rows" section** as one bullet for
  quoted research files, the batch's "Touches" line naming that file's lines on drafting.
- **Pess et al. 2002's CrossRef abstract has lost a dash ("1.53.5 times")**: if filed abstract-only, no figure is
  quoted from it.

## Phase 1: Batch 74: Evidence table: row 1027's note, the coho follow-ups

- [ ] Before building: bash "$T/skills/_shared/members_check.sh" origin 465 465-backlog-move-55-evidence-rows-row-1027-s --batch 74
  (T from `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing of this batch: write
  the line under `## Open decisions` and stop.
- [ ] Read the owner's answers first: the issue body's last `### Answered at the plan gate` subsection, if any;
  record them under "Decided at the gate" and take them out of `## Open decisions`.

**`0280`'s research-only mode (#444)**

- [ ] `scripts/0280-literature-verify.R`: `ONLY=research` as decided above; header comment and its usage line say
  what it checks and skips; an unknown `ONLY` stops before any work.
- [ ] Prove it: `ONLY=research QUOTED=research/coho_incubation.md LOG=<scratch>` exits 0 in seconds (time it with
  `date -u`); a scratch copy of the file with one quote's word changed exits 1 naming that line; `ONLY` unset
  still runs every evidence row (row count in the summary equals the table's).
- [ ] The instructions file's stub-table paragraph and `scripts/README.md`'s `0280` bullet describe `ONLY=research`.

**Row 1027's note (#442)**

- [ ] Read Bradford & Heinonen 2008, printed p. 171 (PDF page 7), on the page image; correct the note's "a CV of
  about 36 %" to the range the page prints (3 to 6 %). No other field moves; `research/flow_requirements.md`
  needs no edit (it does not repeat the figure).

**The coho works (#444), as open decision 1 settles**

- [ ] Search once more for open copies of Konecki et al. 1995 (10.1139/z95-117) and Pess et al. 2002
  (10.1139/f02-035): "<title> pdf", author and institution pages, ResearchGate through the browser. A work with
  none is filed abstract-only (`pdf` `none`).
- [ ] `data/coho_additions.csv`: rows for Fraser, Perry and Lightly 1983 (report, Can. Tech. Rep. Fish. Aquat. Sci.
  1189, the open PDF in #444), Brett 1952 (DOI, the open PDF in #444), Konecki et al. 1995 and Pess et al. 2002
  (DOI). Check each DOI row's built title and creators against its PDF or the publisher's page before the live
  run, with `override` where CrossRef is wrong.
- [ ] `0270 --collection coho --parent 9U54XAND` live; wait until Zotero has synced the items and their files and
  Better BibTeX has keyed them; `data/coho_members.csv` and `data/coho_additions.csv` as the run writes them.

**Fraser et al. 1983's degree-day row (#444)**

- [ ] Read on the page images: printed p. 65 (PDF page 85), Table 33 (p. 66), and the methods' base temperature for
  accumulated temperature units.
- [ ] Append one `degree_days` / `CO` row (life stage coded as the sibling `unstated` degree-day rows are, read
  against the vocabulary): value 1036, `metric` `unstated`, `quote_source` `ocr`, page 65; the note gives the
  window, ± 138 as 1 S.D. and the range 834 to 1,402 (each with its page), the base temperature, and that
  Sandercock 1991 relays it as spawning to emergence. Append, never insert.

**The research files**

- [ ] `research/coho_incubation.md`: the Big Qualicum sentence says what Fraser et al. measured (to median fry
  migration past a counting site, not emergence), Sandercock's passage kept as his relay; the "not a row"
  paragraph and the degree-day gap bullet cite the new row and say why it fills no to-emergence cell.
- [ ] `research/thermal_requirements.md`: the degree-day table gains the CO `unstated` row; the header's row count
  follows the table; the "No source read gives degree-days to emergence for ... CO" sentence still holds, and says
  so only if it needs to.
- [ ] `research/coho_rearing.md`: data row 1036 (McMahon: higher rearing flows appear to give more suitable
  habitat) cited by row in one clause where flow is discussed; the "not held" clause for Brett 1952 and Konecki
  et al. 1995 rewritten for what was filed and read.
- [ ] `research/coho_spawning.md`: the "Works not held" bullet rewritten for Pess et al. 2002 (Snohomish spawner
  abundance and land use), which now bears on spawning.
- [ ] Every edited coho file stays at or under 3,000 prose words (soul's `research_check.sh`), cutting elsewhere
  in that file where a clause is added; each edited research file's `**Verified:**` date moves to the day it was
  re-read.
- [ ] Every new or changed sentence about a source is read against its page before it is written (meaning, not
  only words: the gate checks words).

**Drafting notes (#444)**

- [ ] The instructions file's drafting section: one bullet for quoted research files: gap and "read and not quoted"
  bullets say only what a document is and why it was not quoted; quote the original, not a document that repeats
  it unacknowledged (Decker and Irvine 2013 repeats COSEWIC 2002; Sandercock's 15 cm nest depth is Burner's); text
  layers that defeat the gate (Sandercock 1991 reads "smolts" as "smelts"; Swales and Levings 1989 garbled; Donas
  and Newman 2010's scan cuts the right edge).

**The gate, once every row has changed**

- [ ] One full `Rscript scripts/0280-literature-verify.R` run: exits 0; its dated logs in `scripts/logs/habitat/`
  committed; the new row `verified_ocr`, row 1027 still `verified_text`.
- [ ] File the new issues this phase found (a value Brett, Konecki or Pess prints; the coho store update, if open
  decision 1 leaves it for later), each naming move 55 and placed nowhere in `planning/backlog.md`.

## Validation

- [ ] Tests pass (`devtools::test()`: `test-tuning-report.R` and `test-baselines-register.R` read the evidence
  table, and neither cites row 1027, 1036 or a new row)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] The #56 public sweep (`data-raw/public_sweep.py`) clean on the branch
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the research-only mode by its three runs above (pass, a broken quote fails, the full
mode unchanged); row 1027 and the new row by their page images and the full `0280` run; the research files by
`ONLY=research` on each and `research_check.sh`. Move 60 also appends evidence rows and move 51 re-verifies
`research/thermal_requirements.md`: whichever merges second brings `main` in and renumbers its new rows and their
citations.

## Open decisions

1. **File the four coho works now, and update the `coho` search store now or at a later store sitting?** Filing
   (Fraser et al. 1983, Brett 1952, Konecki et al. 1995, Pess et al. 2002 into the group library's `species/coho`)
   is what lets the degree-day row and the coho files cite them.
   - (a) Recommended: file all four and write the degree-day row in this move; leave the `coho` store's update and
     push to a later store sitting, filed as its own issue. The group library gains four items (they can be
     trashed later, though a citation key once cited stays in use); searches of the `coho` store miss the four
     works until that sitting.
   - (b) file all four and also update and push the `coho` store in this move, with you present for the push. The
     store is current at merge; the push replaces the bucket's copy of the store, and the replaced copy is not
     kept.
   - (c) file nothing here: this move keeps row 1027, row 1036, the research-only mode and the drafting notes, and
     the works and the degree-day row go to a new issue. The coho files keep listing the works as not held until
     then; nothing in the library or the bucket changes.
   If not answered: the build files the four works and leaves the store, as (a).
