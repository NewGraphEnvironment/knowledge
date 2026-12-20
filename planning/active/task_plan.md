# Task: Backlog move 60: the articles after move 27 (#466)

**If we do it:** the Bayesian-practice article's bibliography stops changing on every rerun of the bibliography
script, and the outcomes article can say which half of a check failed and give westslope cutthroat rearing a cited
sentence. **If we never do:** each bibliography rerun is reverted by hand, and the outcomes article keeps its coarser
wording.

Move 60 of `planning/backlog.md`, batch 75, members #454 and #455. Move 27 (#312, PR #457) has merged, so the move is
free to build.

## Decided at the gate

Drafted 2026-12-20 with no plan gate in this pane: parked for the coordinator's plan gate. Nothing below was decided
by the owner: these are the plan's own mechanism choices (mechanism is decided in the plan, not put to the owner),
revised after the Plan review (`review-plan.md`); the two content forks are under `## Open decisions`.

- **Check values travel on the report helper, not beside it.** `.knw_report_outcomes()` (`R/tuning_report.R`) already
  evaluates every check per key (`.knw_checks_eval()`) and keeps only the names pointing away. It gains one list
  column, `checks`: per tuned key the evaluated rows of every check that is not `reported` (`check`, `value`, `limit`,
  `direction`), `NULL` for a key with no tune table. Why: the outcomes article and the research pages keep reading one
  source, and `test-vignette-data.R`'s "the bundle's outcomes are the helper's" test covers the new column with no new
  test of its own. A separate `checks` element written by `data-raw/vignette_method.R` would leave `R/tuning_report.R`
  alone, but would be a second reader of the register for the same numbers. Cost: the helper's md5 moves, and every
  generated page under `research/tuning/` pins it, so the pages are regenerated (`data-raw/tuning_reports.R`), as the
  issue foresaw.
- **What the outcomes article says per key.** For `fdis_inside` (BT, GR and WCT rearing) the sentence names the half
  that failed, computed from `value` against `limit` (`inside`, `outside`), each wording guarded by a `stopifnot()` on
  the halves. Measured 2026-12-20 on the tracked tables: BT rearing is higher inside (0.214 against 0.169) and higher,
  not lower, outside (0.080 against 0.063); GR rearing (0.147 against 0.154; 0.038 against 0.047) and WCT rearing
  (0.308 against 0.315; 0.198 against 0.241) are lower inside and lower outside. The other checks pointing away keep
  their wording unless a value makes it plainer: `nested` carries two parts (score, folds won against folds; GR
  rearing won 1 of 5 folds, WCT rearing 0 of 5) and `power` a two-part limit (`power_wsg`, `min_wsg`), so a sentence
  may say "won 1 of the 5 folds"; `curve_gate` and `bcfishobs_lift` are single-valued. Values never reach the article
  as a restated table. (Review finding 2.)
- **One rerun of each generator, in dependency order:** evidence row and `0280`, then article prose, then the
  bibliography script (Zotero running), then the method bundle, then the tuning pages, so each runs once.
- **A source not yet in the group library is filed through `0270 --collection westslope_cutthroat --parent 9U54XAND`
  (the Web API, our own library); the `westslope_cutthroat` store is not updated or pushed in this move.** `0280`
  reads the PDF, not the store, so the row needs only the filed PDF; a store update is its own sitting and is named
  in the PR as owed.
- **Move 55 (#465) also appends evidence rows.** Neither waits: before the PR, fetch; if move 55 has merged, merge
  `origin/main` and renumber this move's row and every citation of it.
- **Bibliography drift from Zotero:** a rerun's change to an entry other than the ones this move makes is kept when
  it is a Zotero correction (a fixed title, author or DOI), and named in the PR; anything else is reverted and read
  before the next rerun. (Review finding 6.)
- **Order of review and regeneration:** `/code-check` runs on the helper diff (part B) before part E; any later edit to
  `R/tuning_report.R` reruns part E, since every page pins its md5 and the bundle's `outcomes` must equal a fresh
  helper run. (Review finding 4.)
- **Release:** a NEWS bullet under a development heading and `Bump: patch` in the PR body; the merge releases.

## Open decisions

1. **Which `link` version does the Bayesian-practice article's reference list give: 0.78.1 or 0.78.2?** The article
   cites `link` once, as "the R package that maps habitat on BC's streams", beside the tuning it describes, which ran
   on 0.78.1; the article's text names no `link` version anywhere (its full-network section says "current build").
   The four sibling articles cite 0.78.1; 0.78.2 is the full build the stream-splits article compares.
   - (a) Recommended: 0.78.1, the version the tuning ran on. The bibliography script already writes it, so it needs
     no change; one rerun changes the committed file from 0.78.2 to 0.78.1, and every later rerun leaves it alone.
     The reader sees the same `link` version in every article's references.
   - (b) 0.78.2, the full build. The bibliography script keeps a separate version for this one article, and later
     reruns keep it. The reference list then names a `link` release other than the one the tuning ran on, and other
     than every sibling article's.
   Undoable either way: one line of a generated file, rewritten by the next rerun.
   If not answered: the build cites 0.78.1, as (a).
2. **If no source from westslope cutthroat's BC range states a rearing slope or stream size, what does that section
   say?** Searches run first over the `westslope_cutthroat` and `habitat_modelling` stores and the group library.
   - (a) Recommended: cite the best source from elsewhere in the species' range (Montana, Idaho, Alberta), naming
     where in the sentence, as the chinook section (Alaska) and steelhead section (the interior Columbia basin)
     already do. One new evidence row, read against its PDF, and where the source is not yet held, one new item in
     the shared group library. Not fully undoable: the evidence table only gains rows (a wrong row is superseded by a
     later one, never deleted), and an item filed to the group library stays unless trashed by hand.
   - (b) keep no life-history sentence; the section says that none of the sources read states one for the species'
     BC range. No evidence row is added. Undoable: a later move can add the row and sentence.
   If not answered: the build cites the best source from elsewhere in the range, as (a).

## Phase 1: Batch 75, the articles after move 27 (#454, #455)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" origin 466 466-backlog-move-60-the-articles-after-move --batch 75`
  (T from `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing of this batch: write the
  line under `## Open decisions` and stop.
- [ ] Read the owner's answers first, in the issue body's last `### Answered at the plan gate` subsection; record them
  under "Decided at the gate" and take them out of `## Open decisions`.

**A. The westslope cutthroat rearing evidence row (#455, second gap)**
- [ ] Search the `westslope_cutthroat` and `habitat_modelling` stores (`cred::crd_search()`, hybrid; a `bm25` row is a
  failed search) and the group library for a westslope cutthroat juvenile rearing statement on slope, channel width,
  discharge or stream order; read each candidate's passage in its PDF.
- [ ] Choose by open decision 2; where the chosen source is not in the group library, add its row to
  `data/westslope_cutthroat_additions.csv` (with the `members` row 0270 ensures), check CrossRef's title and creators
  against the PDF, file it with `0270 --collection westslope_cutthroat --parent 9U54XAND`, and wait for Zotero's sync
  of item and file.
- [ ] Append the row(s) to `data/literature_evidence.csv` by the drafting conventions (append only; species, stage
  `rearing`, the variable the source measured, `region` as written, verbatim `quote`, page); a statement bearing on
  two variables is two rows sharing one quote.
- [ ] Run `0280` (copy the main checkout's `data/rag/ocr/` first so it does not re-OCR); read its log for the new row
  and commit the dated logs it writes to `scripts/logs/habitat/` (tracked). Audit the row's meaning against the PDF,
  not only its quote.

**B. Check values on the helper (#455, first gap)**
- [ ] Test first in `tests/testthat/test-tuning-report.R`, on its fixture (which already writes `compare.csv`), with a
  second summary file that has no tune table: the helper's `checks` column holds, per tuned key, every non-reported
  check with its value, limit and direction, and agrees with `.knw_checks_eval()`; the untuned key holds `NULL`.
  Restore the bug (drop the column) and watch it fail.
- [ ] Add the `checks` list column to `.knw_report_outcomes()`, its roxygen-free header comment updated; `checks_away`
  and `checks_not_run` keep their meaning, so `research/tuning/README.md`'s table does not change.
- [ ] `lintr` on the touched files, per file against `origin/main`.
- [ ] `/code-check` on the helper diff now, before part E (review finding 4).

**C. The outcomes article (#455)**
- [ ] Rewrite the three `fdis_inside` sentences (bull trout, grayling, westslope cutthroat rearing) to name the half
  that failed, from `t7$checks`; guard each with a `stopifnot()` over both halves at the precision written.
- [ ] Give the westslope cutthroat rearing section its life-history sentence citing the new row's key and page (or,
  on decision 2 (b), the sentence that none was found). Its numbers are typed, as the sibling sections' are, since
  `data/` is not in the built package and the article cannot read the evidence table; audit each against the row and
  the PDF page.
- [ ] Check every other sentence the edit moves against `writing.md` (a number says what it is of; a sentence beside
  a value says the pattern).

**D. The bibliography (#454) and one rerun**
- [ ] Per open decision 1: (a) no script change; (b) the per-article version, read from the stream-splits bundle,
  with a stop where the bundle and the article disagree.
- [ ] Commit, then run `Rscript data-raw/vignette_bib.R` once, with Zotero running (outside the agent sandbox where
  its local port is blocked). Diff all five `.bib` files: only the Bayesian-practice `link` version (on (a)) and the
  outcomes article's new key may change; any other change is read before it is kept.
- [ ] Rerun the script a second time and `cmp` every `.bib` against the first run: no change (the issue's acceptance).

**E. One method-bundle rebuild and one page regeneration**
- [ ] Restore the ignored inputs in this worktree with `PULL=TRUE scripts/0336-archive.R` (the run the records name),
  and check `data/fdis/derived`'s md5s against `method.rds`'s `meta$md5_local` before the rebuild.
- [ ] Commit, then run `PGSERVICE=fresh_local Rscript data-raw/vignette_method.R` once; compare every
  slot of the new `method.rds` with the old: only `outcomes` (the new column) and `meta` move.
- [ ] Run `Rscript data-raw/tuning_reports.R` once; the pages change only in their pin of `R/tuning_report.R`, and the
  README not at all.
- [ ] Install the branch, then build the outcomes and Bayesian-practice articles with pkgdown and read the rendered
  sentences and reference lists (the `link` version, the new reference).

**F. Text that describes it**
- [ ] `CLAUDE.md`'s two lines on `method.rds`'s `outcomes` (the check register paragraph and the outcomes-article
  bullet), the helper's header comment (`R/tuning_report.R`) and `data-raw/vignette_method.R`'s OUTPUT header say it
  carries each check's values too.
- [ ] `planning/backlog.md`: tick nothing by hand beyond what the merge's bookkeeping ticks.
- [ ] NEWS bullet under a development heading.

## Validation

- [ ] Tests pass (`devtools::test()`, with `EVIDENCE_DIR` pointed at the restored evidence, not a symlink to another
  checkout)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the helper test fails with the column removed; `test-vignette-data.R` holds the bundle's
`outcomes` to a fresh helper run; `test-tuning-report.R` holds the pages to a fresh run; the article's `stopifnot()`s
fail when a half flips; two consecutive `vignette_bib.R` runs leave every `.bib` byte-identical; `0280` passes the new
row and its meaning is audited against the PDF.
