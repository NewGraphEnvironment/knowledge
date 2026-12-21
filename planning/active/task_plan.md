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
  and access grids, and exits on the research quotes alone. Any other non-empty `ONLY` value refuses before any
  work (`ONLY=` set but empty reads as unset: `Sys.getenv()` cannot tell them apart). It refuses with no `LOG=`
  (an unset `LOG` would overwrite the day's committed `_research` log with a subset) and with an empty `QUOTED`
  (it would check nothing and exit 0). It writes only the research log. It replaces the stub-table recipe in the
  instructions file (the paragraph "A research file's quotes check in seconds with no evidence run").
  Plan review: `quote_row()` (0280:504, inside the registry block) moves above the evidence loop, since the
  research section calls it (691); `link::lnk_config()` (93), the `out`/`reg_out` log writes (748-750) and the
  grid summary (754-789) run only in the full mode.
- **Brett 1952 is filed, read, and placed in `coho_rearing.md`'s lists, or quoted where a passage settles a gap the
  file names; Konecki et al. 1995 and Pess et al. 2002, if filed abstract-only, are named in prose only**, since a
  research-file quote must be `text` or `OCR` against a PDF (0280's `RESEARCH_QUOTE`; an abstract-only key
  resolves to `no_pdf_in_group`). Scope as #444 states it: "candidates for `data/coho_additions.csv`". A coho value
  any of them prints that the evidence table lacks is not drafted here: it goes to a new issue naming move 55,
  placed nowhere in the backlog file, as the move's own split rule says.
- **Fraser et al. 1983's other relays are read, not rewritten, here** (plan review): `coho_spawning.md` (Sandercock
  pp. 402-403, at lines 35-38 and 87-89) and `coho_smolts.md` (line 113) cite Fraser through Sandercock. Once
  Fraser is held, the instructions file's "read the original wherever both are held" reaches them: each is read
  against Fraser; where Sandercock's relay says what Fraser says it stands, and where it does not, a new issue
  naming move 55 carries the correction (`coho_smolts.md` is outside the batch's Touches, and `coho_spawning.md`
  has 8 words to spare).
- **A `**Verified:**` date moves only for a file re-read whole.** `thermal_requirements.md` gains one table row and
  its header's counts, not a re-verification (move 51 re-verifies it), so its date stays.
- **`0270` writes only to Zotero** (0270:49): `data/coho_additions.csv` is the committed record of what is filed,
  and `data/coho_members.csv` is left as it is.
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
- [ ] Prove it, each run's exit status and the files it wrote recorded in `findings.md`:
  - `ONLY=research QUOTED=research/coho_incubation.md LOG=<scratch>` exits 0 in seconds (timed with `date -u`;
    a file quoting an uncached `, OCR` PDF is slower once) and writes only `<scratch>_research.csv`;
  - a scratch copy of the file with one quote's word changed exits 1 naming that line;
  - `ONLY=bogus`, `ONLY=research` with no `LOG`, and `ONLY=research QUOTED=` each exit non-zero and write no log;
  - the full mode is unchanged: the full run (below) diffed against the 20261215 logs differs only at row 1027's
    and the new row's lines, and at what the research-file edits changed.
- [ ] The instructions file's stub-table paragraph and both of `scripts/README.md`'s `0280` entries (the run-order
  listing and the "0270 / 0280" section's gate bullet) describe `ONLY=research`.

**Row 1027's note (#442)**

- [ ] Read Bradford & Heinonen 2008, printed p. 171 (PDF page 7), on the page image; correct the note's "a CV of
  about 36 %" to the range the page prints (3 to 6 %, dropping "about", keeping "(Caissie et al. 2007)"). No other
  field moves; `research/flow_requirements.md`
  needs no edit (it does not repeat the figure).

**The coho works (#444), as open decision 1 settles**

- [ ] Search once more for open copies of Konecki et al. 1995 (10.1139/z95-117) and Pess et al. 2002
  (10.1139/f02-035): "<title> pdf", author and institution pages, ResearchGate through the browser. A work with
  none is filed abstract-only (`pdf` `none`).
- [ ] `data/coho_additions.csv`: rows for Fraser, Perry and Lightly 1983 (report, Can. Tech. Rep. Fish. Aquat. Sci.
  1189, the open PDF in #444), Brett 1952 (DOI, the open PDF in #444), Konecki et al. 1995 and Pess et al. 2002
  (DOI). Check each DOI row's built title and creators against its PDF or the publisher's page before the live
  run, with `override` where CrossRef is wrong.
- [ ] `0270 --collection coho --parent 9U54XAND --dry-run`, read, then live; wait until Zotero has synced the items
  and their files and Better BibTeX has keyed them (a `0280` or research-file citation before then reads the old
  state); record each new citation key in `findings.md`.

**Fraser et al. 1983's degree-day row (#444)**

- [ ] Read on the page images: printed p. 65 (PDF page 85), Table 33 (p. 66), the methods' base temperature for
  accumulated temperature units, and whether the eggs were in the natural river, a spawning channel or a hatchery.
- [ ] Append one `degree_days` / `CO` row (data row 1305 on today's table): `life_stage` `fry_migration` (the
  `unstated` siblings, rows 1117 and 1129, take the stage where their window ends, and Fraser's ends at fry
  migration); value 1036 coded as row 515's single value is (`bound` `range`, 1036 to 1036), `unit` `degC-day`,
  `metric` `unstated`, `kind` by what p. 65 says (`lab` only for a channel or hatchery, with the reason in the
  note), `region` "Big Qualicum River, BC", `cited_source` blank, `quote_source` `ocr`, page 65. The note gives
  the window, ± 138 as 1 S.D. and the range 834 to 1,402 (each with its page), the base temperature, and that
  Sandercock 1991 relays it as spawning to emergence. It fills no thermal cell (`meets()` takes only `to_hatch`,
  `to_emergence` and `growing_season`), so row 665 stays. Append, never insert.

**The research files**

- [ ] `research/coho_incubation.md`: the Big Qualicum sentence says what Fraser et al. measured (to median fry
  migration past a counting site, not emergence), Sandercock's passage kept as his relay; the "not a row"
  paragraph and the degree-day gap bullet cite the new row and say why it fills no to-emergence cell.
- [ ] `research/thermal_requirements.md`: the degree-day table gains the CO `unstated` row; the header (lines 8-12)
  extends its row list with the new row and its counts ("296 of its 1,304 rows", "passed all 296" and the log it
  names) to the full run's; the "No source read gives degree-days to emergence for ... CO" sentence still holds,
  and says so only if it needs to. Its `**Verified:**` date stays.
- [ ] `research/coho_rearing.md`: data row 1036 (McMahon: higher rearing flows appear to give more suitable
  habitat) cited by row in one clause where flow is discussed; the "not held" clause for Brett 1952 and Konecki
  et al. 1995 rewritten for what was filed and read.
- [ ] `research/coho_spawning.md`: line 236's "None of the works the coho files list as not held bears on spawning"
  rewritten for Pess et al. 2002 (Snohomish spawner abundance and land use), saying only what it is and why it is
  not quoted.
- [ ] Every edited coho file stays at or under 3,000 prose words (soul's `research_check.sh`; measured 2026-12-20:
  `coho_rearing` 2,987, `coho_spawning` 2,992, `coho_incubation` 2,883). A clause added is paid for by cutting whole
  sentences of the same file, each re-read for meaning; a quoted passage is never reworded, only removed whole.
  `coho_incubation.md` takes an OCR Fraser quote only if its budget holds.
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
- [ ] `ONLY=research LOG=<scratch>` on every edited research file passes.
- [ ] File the new issues this phase found (a value Brett, Konecki or Pess prints; a Fraser relay that Fraser does
  not bear out; the `coho` and `habitat_modelling` store updates, if open decision 1 leaves them for later), each
  naming move 55 and placed nowhere in `planning/backlog.md`.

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

1. **File the four coho works now, and update the search stores now or at a later store sitting?** Filing
   (Fraser et al. 1983, Brett 1952, Konecki et al. 1995, Pess et al. 2002 into the group library's `species/coho`)
   is what lets the degree-day row and the coho files cite them. `species/coho` feeds two search stores, `coho`
   and `habitat_modelling`.
   - (a) Recommended: file all four and write the degree-day row in this move; leave both stores' update and push
     to a later store sitting, filed as its own issue. The shared library gains four items; they can be trashed
     later, but once this move's files cite their keys those keys stay in use. Searches of both stores miss the
     four works until that sitting.
   - (b) file all four and also update and push both stores in this move, with you present for each push. Both
     stores are current at merge; each push replaces that store's copy in the bucket, and the replaced copy is
     not kept.
   - (c) file nothing here: this move keeps row 1027, row 1036, the research-only mode and the drafting notes, and
     the works and the degree-day row go to a new issue. The coho files keep listing the works as not held until
     then; nothing in the library or the bucket changes.
   If not answered: the build files the four works and leaves both stores, as (a).
