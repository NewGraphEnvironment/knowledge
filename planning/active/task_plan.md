# Task: Backlog move 27: articles as hubs and spokes, the planning-method article, the terms a readability pass finds (#312)

**If we do it:** a reader skims a hub per question and opens a spoke only for the whole story, the planning method is
an article reports can port, and the settings and step lists define every term they use. **If we never do:** the
articles multiply with no map between them, reports paraphrase the planning method, and a reader meets undefined codes
in the settings.

Members: #291 and #1 (batch 38), #315 (batch 41), #299 (batch 39). One PR; whether #1 is in it is the open decision
below.

The Plan review ran before this baseline (`review-plan.md`): 1 blocker and 12 other findings, folded below.

## Decided at the gate

No plan gate in this pane: the coordinator dispatched this park, and its plan gate (or the owner) approves at the
resume. Decided by the plan, as mechanism (2026-12-16):

- **#291, #315 and #299 in one PR.** They share the articles, one site build and the blind pass. #1 shares only
  `_pkgdown.yml`, the navbar test and `data-raw/vignette_bib.R`, so it is a phase of its own (Phase 4) that comes out
  whole.
- **Order: 38, then 41, then 39.** The terms pass runs last, so its "after" read covers the new articles and the new
  table. Batch 41 only needs batch 38 first.
- **Two hubs: the method (`tuning-method`) and the outcomes (a new `tuning-outcomes`).** Every existing URL, heading
  id and redirect stays. The spokes are `tuning-stream-splits` and `tuning-bayesian-practice` (method) and
  `tuning-chinook-rearing` (outcomes).
- **The method article stays whole.** Only the sections a spoke expands become a two- or three-sentence answer and a
  link (`#cuts`, and a new short section for the Bayesian check, which moves the link out of `#se`). Its steps,
  settings and limits have no spoke, so they stay.
- **`tuning-bayesian-practice` stays out of the menu and index.** The owner decided that on 2026-11-13 (#204); #291's
  "each spoke under its hub" is met by the hub's section linking it and the spoke linking back. #291's report says so.
- **The outcomes hub computes from `method.rds`**, through one new element, `outcomes`: one row per key with a summary.
  `data-raw/vignette_method.R` builds it with the code behind `research/tuning/README.md`'s table, so the article and
  the research pages cannot differ. No new bundle per key: that is #414's.
- **`link`'s side of every comparison is dated.** The tuning compared against `default` at link 0.78.1. From v0.107.0
  `default` holds a 5.49 % slope limit for grayling rearing (3.49 % before), which is the tuned value, and a 0.5 m³/s
  flow floor for chinook rearing (0.28 before). So the hub says "`link`'s definition when the tuning ran", with the
  version from the grade record, never "now" or "current", and one sentence says what has moved since.
- **The hub's research-page links are not in the bundle.** #426 to #429 each add a page, which would stale it unseen.
  The article holds a short list of links, and a source-tree test holds the list to `research/tuning/`.
- **Menu headings:** "How the tuning works" (method, stream splits), "What the tuning found" (outcomes, chinook
  rearing), and, only with #1, "Planning" (`planning-method`). "Case studies" and "Checks on the method" go.
- **If #1 is built, it describes the pipeline as it stands**, from the code and not from the July archives, whose counts are older than
  the tracked tables. Move 11 (#180) is named only as what would change. Its few numbers are aggregates in a small
  bundle; no row or text of a report ships, because the terms for that text are still open (#361).
- **The method bundle is rebuilt in this move**, not with move 8's promotion, which waits on this move: the owner chose
  the same for move 12. It takes about 10 s once the evidence is restored. It is written twice, in Phase 2 (`outcomes`)
  and Phase 6 (labels), each from a commit, because the script refuses uncommitted code.
- **A label change moves the recipe id of later builds**: `inst/receipt/{evidence,grade,habitat_grade,thresholds}.yaml`
  all hash `settings.csv`. No value changes, and the PR body says so.
- **Token links point at the tags of the builds compared:** `cut-full-top` at link `v0.78.2` and `cut-min` at `v0.78.1`
  (`inst/extdata/vocabulary.csv`), not at the later tokens, which name other cuts.
- **The parent-gradient sentence is written to stay true** while link's province-wide build is open: link has carried
  the setup as its config `default_parent` since 0.81.0, checked on four watershed groups, linked at tag `v0.81.0`.

## Open decisions

1. Does the planning-method article (#1) go in this move's pull request? It shares three files with the rest and brings its own script, bundle, article and sources; it was left out of move 17 as a writing piece of its own.
   a. No, split it (recommended): Phase 4 is not built, #1 stays open for the next `/backlog-sweep`, and the pull request is the two hubs, the cuts table and the terms.
   b. Yes, keep it: Phase 4 is built here, and the pull request carries two new articles.

## Phase 1: Before anything moves

- [ ] Read `writing.md`, `readme.md` and `pkgdown-publishing.md` in full, and `cartography.md` if a map is drawn
- [ ] Restore the published evidence: `PULL=TRUE Rscript scripts/0336-archive.R` in this worktree (no grade tables);
      `fdis_sites.csv` must be `081ef5be…`, not the main checkout's `2de46c60…`, which silently drops two columns
- [ ] Install the branch into a scratch library and build the four articles with pkgdown. An article reads the
      installed bundle, so reinstall after every later bundle rebuild and before every article build. Keep the HTML and stripped text in the scratchpad as the "before"
- [ ] Control: with `PGSERVICE=fresh_local`, rebuild `method.rds` from the unchanged commit and compare it with the tracked bundle slot by slot; only
      `meta`'s date and commit may differ. Restore the tracked file after
- [ ] Blind readability pass, before: an `Explore` agent given only the rendered text, with move 12's brief
      (`planning/archive/2026-11-issue-231-*/readability-before.md`); its reply saved as `readability-before.md`
- [ ] #291's measure, before: for six reader questions fixed here in `findings.md`, the words a reader passes from the
      top of the article they would open first to the answer, counted by script from the stripped text

## Phase 2: Batch 38, the outcomes element (#291)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" origin 312 312-backlog-move-27-articles-as-hubs-and-spo --batch 38`
      (T from `soul_published_tree`; add `--skip 1` on decision 1a); on a non-zero exit (a failed read, or no member
      under batch 38) or any line but `FREE`, build nothing of this batch: write the line under `## Open decisions`
      and stop
- [ ] On decision 1a: add the plan's Phase 4 and its findings to #1's body, with a line naming move 27 as where it was
      split from; say so in #312's body; and in `planning/backlog.md` say in move 27's `batches` cell that #1 was left
      unplaced, as move 25's row does
- [ ] Split the values out of `.knw_report_readme()` (`R/tuning_report.R`) into a helper that returns them typed
      (status, both rules, km under each, change, grade withheld, checks away and not run, groups, groups with both
      outcomes, and link's version from the grade record); the README table formats that helper's rows. link's rule comes
      from the tune table's `is_default` row, with the comparison's own `default_rule` beside it: for chinook rearing
      the two differ, by a near-a-river allowance on wetland lines, and `.knw_rule_words()` stops on the second. `research/tuning/` must come out the same but for the
      pinned md5 of `R/tuning_report.R`
- [ ] `data-raw/vignette_method.R` writes `outcomes` from the helper, without a `page` column, and adds the data tables
      it reads to `meta$md5` (every summary, and each tuned key's `_honest`, `_smoke`, `_checks` and
      `data/compare/compare.csv`), but not `inst/method/checks.csv`, so a note edited there does not stale the bundle
- [ ] Tests in `test-vignette-data.R`: `outcomes` covers every `data/tune/*_summary.csv`, its tuned keys are
      `data/thresholds.csv`'s, and a fresh run of the helper equals it (all three in a source tree only, behind
      `skip_if_not(has_src)`); and its chinook rearing row equals `chinook_rearing.rds`'s `ALL` row (everywhere)
- [ ] Commit, rebuild `method.rds` (`PGSERVICE=fresh_local`), compare slot by slot (only `outcomes` and `meta` move),
      rerun `data-raw/tuning_reports.R`, commit, reinstall the branch into the scratch library

## Phase 3: Batch 38, the two hubs (#291)

- [ ] `vignettes/tuning-outcomes.Rmd`, "What has the tuning changed so far?" (title settled here): the answer first;
      one table of the seven keys with a value (link's habitat definition when the tuning ran, the tuned one, habitat
      km under each, how sure); then a short section per species: what its biology expects, what changed, and what weakens it
- [ ] Say plainly where a grade is withheld (coho, westslope cutthroat), where the choosing lost to link's
      definition on held-out groups (grayling, steelhead, westslope cutthroat), and that westslope cutthroat rests on
      six groups. A last section says why the other keys have no tuned definition, from `status`
- [ ] Say where the tuned values are used, read at a named link tag: `default_tuned` carries the fitted rules but keeps
      bull trout spawning's slope limit at 5.49 %, not the tuned 25 %; `default` has held grayling rearing's 5.49 %
      since v0.107.0. The method article's picks table gets the same note on its "current" column
- [ ] The table notes that link's chinook rule in the km also has an allowance on wetland lines, with a guard that only
      chinook rearing's two rules differ
- [ ] The research-page links are a short list in the article, held to `research/tuning/*.md` by a source-tree test
- [ ] Each life-history sentence cites a `data/literature_evidence.csv` row read against its PDF first
- [ ] Chinook's section ends in a link to its article; a key with a generated research page links that page; a key with
      neither links nothing
- [ ] Guards: every quantifier in the prose has a `stopifnot()` over the set it names, so a promotion stops the build
- [ ] `tuning-method.Rmd`: near the top, a short list of the questions with an article of their own, each answered in a
      sentence; `#cuts` cut to two or three sentences and its link, guards kept; a new section answers "does it hold up
      against Bayesian practice?" the same way, from `x$scope` and the settings its spoke reads, with a `stopifnot()` on
      each claim
- [ ] Each spoke opens with one line linking the hub section it expands. Nothing it defines moves to the hub
- [ ] `_pkgdown.yml` sections and menu as decided; `test-pkgdown-navbar.R` also holds each hub first in its section, in
      the menu's order, and each hub and spoke linking each other (including the internal one)
- [ ] `data-raw/vignette_bib.R` writes `tuning-outcomes.bib` (Zotero running); its header names the new articles

## Phase 4: Batch 38, the planning-method article (#1), only on decision 1b

- [ ] `data-raw/vignette_planning.R` writes `inst/vignette-data/planning_method.rds` from `data/priority_farmed_all.csv`
      and `data/rag_priorities.gpkg`: counts only (points by how each was placed; rows matched, rows tried and not
      matched, and rows never tried because they are habitat inventory; one report's priority crossings by group), with
      each source's md5. Not `data/corpus_tags.csv`, which `0154` rewrites after every store update. A test holds the md5s
- [ ] `inst/NOTICE.md` lists the file under "Terms not yet settled" (EcoCat report text, #361) and under PSCIS, as counts
- [ ] `vignettes/planning-method.Rmd`, in the reader's order: what a priority here is and is not; where the past reports
      come from (four ways in; hits by stream name or keyword are screened to the group, and strays are dropped later by
      the group outlines); how a table becomes rows; how a row is matched to a surveyed crossing; how far to trust a
      point (surveyed crossing, the report's coordinates, the named stream, the parent stream); what it misses; what is
      planned (#180)
- [ ] One worked case before the counts: the report that covers three watershed groups, its 15 priority crossings five
      to each, and why a match per crossing rather than per report keeps them
- [ ] Limits, each read from the code: rows are transcribed by a language model and not checked row by row; one document
      of a report is read, though a report can hold many; a reference several groups hold is left unmatched (as
      `choose()` does in `0161`, not as its header says); a UTM zone printed in any form but the two it reads is taken
      as zone 10; a stream-level point says which stream, not where; the counts cover nine watershed groups
- [ ] Portable by `/vignette-to-appendix`: "we" voice, no function or file names as actors, no run-specific number typed
      in prose, no project or client named. Run the skill report-only against the template report repo and fix its
      warnings; `--apply` is not run
- [ ] References through `vignette_bib.R`: `moe2011Fieldassessment` (which reports already cite) for the assessment
      protocol, the 2014 prioritizing protocol, and the PSCIS and reconnaissance standards as used; each claim read
      against its PDF
- [ ] Its `_pkgdown.yml` section and menu entry, which the navbar test covers; reinstall the branch before building it

## Phase 5: Batch 41, where each network cuts (#315)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" origin 312 312-backlog-move-27-articles-as-hubs-and-spo --batch 41`
      (T from `soul_published_tree`); on a non-zero exit or any line but `FREE`, build nothing of this batch: write the
      line under `## Open decisions` and stop
- [ ] A table in "Why does a cut at a catch matter?": Atlas line ends; gradient barriers at 15, 20 and 25 % where a
      modelled species' access changes; falls; user-definite barriers; fish records; crossings; hand-mapped habitat
      ends; a yes or no for each network, and each network's token linked at its build's tag. Each cell read from that
      tag's `inst/extdata/vocabulary.csv`; the three limits from its
      `inst/extdata/configs/default/parameters_fresh.csv`; and the Atlas line ends, which the vocabulary does not name,
      from link's `research/minimal_network.md` at v0.81.0 ("neither network crosses an FWA segment boundary")
- [ ] One sentence under it: a fish record still moves the minimal network's gradient cuts, by lifting a barrier for a
      species
- [ ] One sentence naming the builds compared (link version, run, date), computed from `x$premise`, `x$setups` and
      `x$meta`
- [ ] The parent-gradient setup linked in both places the article says a definition tuned on the minimal network can run
      on the full one
- [ ] `cut_points.rds` and `cut_points_places.rds` unchanged (md5 before and after), and every heading id kept

## Phase 6: Batch 39, the terms (#299)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" origin 312 312-backlog-move-27-articles-as-hubs-and-spo --batch 39`
      (T from `soul_published_tree`); on a non-zero exit or any line but `FREE`, build nothing of this batch: write the
      line under `## Open decisions` and stop
- [ ] A checklist in `findings.md`: every item of #299 and every new one from the "before" pass, with the fix for each
      (defined where first used, replaced, or left with a reason) and the code each definition was read from
- [ ] `settings.csv` labels and `pipeline.csv` text: replace what a plain phrase can say (fold, prior, deviance, the
      connectivity bridge, the grade reference, the smooth's size); no `value`, `where` or `key` changes
- [ ] A "Terms" section in the methodology article, linked from each step's list and the settings table, for what must
      keep its name: edge types (from the Atlas's own code table), maturity codes, `fe`, `pick`, `mad_pick`, the 1:50k
      code, blue line and measure
- [ ] The 200 m rule said in prose where the choice is described, read from `knw_tune_repick()` first
- [ ] "Parent", "crosswalk" and "split" each keep one meaning per article; the stream-splits counts (about 400 and 225)
      say which sites each counts; the methodology's 45,529 is called what it is, the sites kept
- [ ] Chinook and stream splits: each term #299 lists defined in the article that uses it. The register's `code:` phrases
      in the chinook article stay whole on one line
- [ ] `research/bayesian_alignment.md`'s steps and settings tables take the new labels, every cell compared by script
      (its check reads only the first and last); then `data-raw/bayesian_alignment_check.R` for both files, its two logs
      committed
- [ ] Commit, rebuild `method.rds` with `PGSERVICE=fresh_local` (only the registers, the diagrams and `meta` move), rerun
      `data-raw/tuning_reports.R` (each page pins `settings.csv`'s md5), commit, reinstall the branch
- [ ] Blind pass, after, same brief, on every article; each item of #299 cleared or answered; saved as
      `readability-after.md`

## Phase 7: Close the loop

- [ ] #291's measure, after, on the same six questions; what the hub sections carry and what the layout made harder,
      written into #291's body
- [ ] `README.md` "Learn more" lists the hubs with their spokes; `CLAUDE.md`'s layout bullets describe the outcomes
      article, the `outcomes` element, the hub rule, and that a changed check verdict now stales `method.rds` (its
      check-register line says it does not); with #1, both name the planning article and its bundle; `NEWS.md` bullet with no
      version change; `data-raw/README.md` and `research/README.md` where they list articles or scripts
- [ ] The rendered articles offered to the owner in a form that opens on a phone, before the merge
- [ ] `git merge origin/main`, then, if a research page landed there, rerun `data-raw/tuning_reports.R` and add the page to
      the outcomes article's list

## Owed at the end (reported, done after merge)

- [ ] File the general hub-and-spoke writing rule where the writing conventions live, worded from #291's report
- [ ] Confirm the published site serves the new pages and the three old redirects

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved:

- **Numbers:** the stripped text of the four existing articles, before and after, moves only where a phase says so;
  then `alt`, `title`, `aria-label`, `id` and `href` are compared too. No id disappears.
- **Bundles:** slot-by-slot comparison at each rebuild, against the Phase 1 control.
- **Guards and tests:** each new one is shown to fail on a planted wrong value.
- **Site:** `pkgdown::check_pkgdown()`, the navbar test, and a full local build read at phone and desktop width.
- **Package:** `devtools::test()` with the restored evidence present, `R CMD check`, and lint compared with main.
- **Public text:** `data-raw/public_sweep.py` over the tree and the branch's commit messages.
