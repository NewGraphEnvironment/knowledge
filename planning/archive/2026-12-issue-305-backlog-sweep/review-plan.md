# Plan review of #305's backlog sweep (Plan agent, 2026-11-30)
Blockers raised: 2
Owner forks: 2

Each finding was probed before it was folded or declined.

## Blockers

- **B1. #290's premise is false: cred already prints only the pushed store's entry.** Confirmed: cred 0.9.0's NEWS
  says `crd_store_push(dry_run = TRUE)` prints only the selected store's entry by default; `0150` still checks for
  cred 0.5.0. Folded: batch 32 keeps #290 as the floor raise to 0.13.0, the quiet-option gate is gone, findings and the
  ranked reason and move 22's umbrella line are reworded. The review's alternative, closing #290 on the floor raise,
  is declined: the raise is still undone, and it lands with batch 32.
- **B2. The top-ranked move waited on move 20, whose last folds need it.** Confirmed: move 24 shared only
  `research/README.md` with move 20, through batch 35. Folded: batch 34 is move 24 on its own, waiting on nothing
  (`sonnet`, `headless likely`); batch 35 joins batch 36 as move 25.

## Gaps

- **G1. Batch 32 omits `data-raw/zotero_copy_check.R`, `data/zotero_key_map.csv`, and the `0280` overlap.**
  Confirmed (`0150`'s `snapshot()` comment names the check). Folded: both paths added; whether `0280` and `0270`
  follow cred's guarded copy is decided in batch 32 and filed as its own piece, so `0280` stays out of move 22.
- **G2. Batch 31 may need `scripts/0153-reports-to-zotero.py`.** Confirmed: `upload()` is defined there and shared.
  Folded as a conditional Touches path. Move 28 does not edit `0153`, so no lane edge.
- **G3. #282's note may go in `scripts/README.md`.** Folded: pinned to `research/zotero_database.md`.
- **G4. Batch 36's Touches covered only one gate outcome.** Folded: the v2 paths and a new decoder copy are named; the
  waits follow the lane check.
- **G5. #275's search across both stores.** Folded: `scripts/0150-store.R` added; the gate decides `/lit-search` or
  `0150 ACTION=query`.
- **G6. The new articles' `.bib` files.** Folded as new paths.

## Assumptions

- **A1. cred 0.13.0 does only part of #14.** Confirmed from cred's NEWS. Folded: batch 32 reads "item record", with
  the rebuild, `crd_store_check()`, the key-map extension and a gate on the harvest documents in `fraser`, `peace` and
  `pine`.
- **A2. Premise spot-checks.** Five held, #290's failed (B1).

## Ordering and placement

- **O1. #277 is not a free `sonnet` single.** Folded: model `opus`, its three questions named as the owner's, after
  #281 on the baselines track, its evidence-recipe and `fdis/v3` timing in its gate. Kept a single, not placed on the
  track: it carries no track label and the track's order is the owner's.
- **O2. Move 26 waits on five moves through index lines; #289's 2026 rerun has no clear end.** Folded: #289's rerun
  is marked to split when reached. Counting index files as clashes is the lane check's rule, kept.
- **O3. #1 describes the pipeline move 11 rewrites.** Folded as a gate line in batch 38.
- **O4. Batching otherwise sound.** No change.

## Scope

- **S1. #81's closure holds; no ask open.** Kept as Open decision 1 (Al's decisions). Wording nit folded: one
  example map.
- **S2. #14's key map could split.** Left to the move's plan by the backlog's split rule.

## Acceptance

- **C1. The draft wrote #81 as closed with no fallback.** Folded: the build applies the closure only on the go, and
  on a no places #81 in the singles; `Closes #81` only on the yes.
- **C2. #76 was placed twice.** Folded: dropped from the singles; it is on the publish track.
- **C3. Counts hold.** Recounted after the folds: 32 batched, 5 umbrellas, 11 singles, 21 on tracks, 1 closed, #305.

## Public-text hygiene

Clean: no other repository's issue number in this sweep's new text, no private repository, host or home path. The
scan of the three plan files ran clean before the folds and runs again before the push.

## Files the plan names

planning/backlog.md
planning/active/backlog_draft.md
scripts/0270-habitat-collection-build.py
scripts/0153-reports-to-zotero.py
scripts/0150-store.R
data-raw/zotero_copy_check.R
data/zotero_key_map.csv
scripts/README.md
CLAUDE.md
research/README.md
data/literature_evidence.csv
research/zotero_database.md
scripts/0280-literature-verify.R
inst/NOTICE.md
data/coho_additions.csv
data-raw/coho_upper_fraser_records.R
research/coho_upper_fraser.md
R/nuseds_records.R
scripts/0340-nuseds-build.R
data/nuseds_README.md
data/nuseds_release.csv
tests/testthat/test-nuseds.R
_pkgdown.yml
tests/testthat/test-pkgdown-navbar.R
vignettes/tuning-method.Rmd
vignettes/tuning-stream-splits.Rmd
vignettes/tuning-bayesian-practice.Rmd
vignettes/tuning-chinook-rearing.Rmd
data-raw/vignette_bib.R
inst/method/settings.csv
inst/method/pipeline.csv
data-raw/vignette_method.R
inst/vignette-data/method.rds
tests/testthat/test-vignette-data.R
data-raw/zotero_library_triage.py
data/zotero_library_triage.csv
scripts/0276-zotero-libraries-merge.py
data/zotero_library_merges.csv
data/zotero_attachment_verdicts.csv
research/zotero_libraries.md
