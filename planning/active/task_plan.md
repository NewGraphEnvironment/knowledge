# Task: Planning-method article for reports to port as an appendix (#1)

The prose on how watershed-group planning is done (report harvest, priority farming, reconciliation to PSCIS,
provenance tiers) lives only in `scripts/README.md` and two archived narratives. Reports that consume the priority layer
have nowhere to pull a methods section from, so each would describe it by hand and the reports would diverge on what
"priority" means. Write it once, as a public article, `vignettes/planning-method.Rmd`, that a report ports with
`/vignette-to-appendix`.

## Decided at the gate

Nobody approved this draft in a pane: it is parked for the coordinator's plan gate. The phases start from the plan in
#1's body (drafted and reviewed at move 27). What this plan changes in it, each a mechanism decided here, 2026-12-20:

- **A section of one article breaks the navbar test.** `test-pkgdown-navbar.R`'s hub-and-spoke test builds
  `data.frame(hub = s$contents[1], spoke = s$contents[-1])`, which errors on a section with one article ("arguments
  imply differing number of rows: 1, 0", run 2026-12-20). The test learns that such a section has no spokes (Phase 3).
- **A standout is a table row, not a crossing.** 256 rows; the 191 on a surveyed crossing are 151 crossings, 40 of them
  flagged by two reports; the 30 on a stream sit on 10 points. The article gives rows and crossings apart, so the bundle
  carries both (Phases 1 and 2).
- **No pointer to pending work.** #1's outline has "what is planned (move 11, #180)". The public-writing rules bar an
  issue link or a plan in an article, because it goes false when the work lands. A limit may say what would resolve it.
- **The matching rule is worded from `choose()`, in every branch.** The report's own group is taken where it holds the
  reference; else the one other group that does; a reference several other groups hold is left unmatched. Wherever the
  chosen group holds it more than once, the first listed crossing is taken. A reference not matched exactly is then tried
  by its letters and last number. #1's body says only "left unmatched".
- **The group outlines drop a stray by its point only.** #1's body says strays "are dropped later by the group outlines".
  A stray report's row matched by number takes the crossing's position and stays: report 14725, called off-region in
  `0162`'s header, has 14 matched rows, 2 of them standouts.
- **Two limits #1's outline has wrong or lacks** (plan review, reproduced 2026-12-20): a match by reference is by number
  alone and some are the wrong crossing; and a printed position in most forms is not read at all, where #1 says only that
  its zone is taken as 10. Both go in the section on how far to trust a point (Phases 1 and 2).
- **The 2014 prioritizing protocol has no PDF in the group library** (`fishpassagetechnicalworkinggroup2014FishPassage`,
  item `RHKW5Y3X`). Phase 2 looks for the Province's free copy and attaches it; if none is found the article does not
  cite it.
- **Counts only, no crossing named.** The report text's redistribution terms are open (#361), so the bundle and the
  article carry no crossing id, stream name or coordinate, the worked case included. The report itself is cited.
- **No map or figure.** The nine groups are named and placed in a sentence. The pipeline is told in prose and two small
  tables (how each point was placed; what became of each row).
- **Which field layer the article describes** is the owner's: `## Open decisions`.

No comment on #1 asks for anything (its one comment is the claim).

## Open decisions

1. **Publish the article while the priority map holds some wrong locations, or correct the map first?** At least 6 of the
   256 priority sites sit on the wrong crossing, 75 to 248 km from where their report puts them, because a report's own
   crossing number was matched to another crossing with the same number. Another 26 could not be checked this way.
   - (a) Recommended: publish now, with the weakness stated and counted. Reports get their methods section soonest. The
     map is unchanged, so anyone using it in the field is still sent to the wrong place for those six until the
     report-priority work (#180) resumes. The article can be edited later; copies already in reports will not follow.
   - (b) publish now, and take the six sites off the map in the same pull request. The map then shows 250 sites. Git can
     restore them; copies of the map already on field devices do not change.
   - (c) correct the matching and the reading of positions first. This resumes part of #180, changes the stored priority
     table and the map (Git can restore both), and the article waits for it.
   If not answered: the article is published with the weakness stated and the map is left as it is, as (a).

## Phase 1: The bundle and its test

- [ ] `data-raw/vignette_planning.R` writes `inst/vignette-data/planning_method.rds` from `data/priority_farmed_all.csv`
      and `data/rag_priorities.gpkg` (both layers), with no database. Refuses to run while it or a source is
      uncommitted; `meta` holds each source's md5, the commit and the date.
- [ ] Contents, counts only:
      - reports (163) and readings (175: eight reports were read once per group they are filed under); rows
      - rows matched by method; tried and not matched, split into crossing tables and other tables
        (`is_crossing_domain()`: 293 and 841); never tried (habitat inventory)
      - matched rows that moved from the report's own group to another
      - printed positions, read and not read; rows with no point in the layer (4,656); high or moderate crossing rows
        that did not become standouts (11)
      - the match check: matched rows whose printed position is read, and how many lie more than 1 km from the matched
        crossing, by match method and for the standouts. A position printed northing first (its first number over
        1,000,000) is left out and counted
      - standouts by how placed, as rows, distinct crossings and distinct points (exact coordinates); crossings flagged
        by more than one report; placed sites by how placed
      - rows and standouts by group, where a row's group is its matched crossing's, else the one its report was filed
        under (nine groups; FRAN has no standout); EcoCat report 50797's priority rows by group
- [ ] The script takes `parse_utm()`, `rank_priority()` and `is_crossing_domain()` from `scripts/0162`'s own text, so its
      counts are that code's and not a copy's
- [ ] `tests/testthat/test-vignette-planning.R`, written first: the md5s match the tracked sources (skipped where
      `data/` is absent); methods add to rows, placements to standouts, groups to both, placed and unplaced to rows, read
      and unread to printed positions; no element holds a crossing id, stream name or coordinate
- [ ] `inst/NOTICE.md`: the file under "Terms not yet settled" (EcoCat report text, #361) and under PSCIS, as counts.
      `data-raw/README.md`: the script's paragraph

## Phase 2: The sources and the article

- [ ] First check that Zotero answers (`rbbt` from R); the bibliography script needs it
- [ ] Read each source's PDF before citing it: `moe2011Fieldassessment` (the key reports already cite, of three copies),
      `hooft2015Fishpassage` (report 50797), `provinceofbritishcolumbia2017PSCISUser`, one of the four reconnaissance
      inventory standards (2001; take the RISC edition with the fullest record), and the 2014 protocol if found. Any new
      PDF goes to the group library item through `/zotero-api`
- [ ] `vignettes/planning-method.Rmd`, headings as the reader's questions, in this order, opening with the answer:
      what a priority here is (a road crossing a past report rated for fish passage, recorded as
      high or moderate) and is
      not (a new assessment, a ranking by us, or a road, riparian or sediment priority); where the past reports come
      from; how a report's table becomes rows; how a row is matched to a surveyed crossing; how far to trust a point;
      what it misses
- [ ] One worked case before the counts: the report covering three watershed groups, its 15 priority crossings, five in
      each, and why matching per crossing rather than per report keeps the ten outside its filed group
- [ ] Each claim read against what it describes. How reports are found: `scripts/README.md`, "Report discovery — four
      axes" (the fish-record links and the PSCIS project numbers have no search code), `0100`, `0110`,
      `wf_report_harvest.js`, `wf_bowr_mcgr_harvest.js` and `wf_keyword_backfill.js`. `wf_peace_report_harvest.js` is the
      Peace groups' and screens nothing by title, so it is not this method; `0153` files reports and finds none. Then
      `wf_farm_priority.js`; `0161` (`choose()`, `recon_row()`); `0162` (`parse_utm()`, `rank_priority()`,
      `is_crossing_domain()`, the snap, the clip)
- [ ] Limits, one sentence each:
      - only reports chosen for their tables were read (no count: `corpus_tags.csv` is not a source), and one document of
        each
      - rows are transcribed by a language model and not checked row by row; some reports were read more than once, so the
        article says "rows", never "sites", for the 6,257
      - most rows tried and not matched come from tables that are not crossing lists
      - a match by the report's own number is by number alone, not checked against the stream or the printed position, so
        some points sit on the wrong crossing (with the count); matches by a printed PSCIS id show none
      - a position is read only in a few printed forms; any other, latitude and longitude included, is not read, and the
        site falls back to its named stream or gets no point; where a position is read and its zone is not, zone 10 is
        assumed
      - a stream-level point says which stream, not where; nine groups
- [ ] Every number inline from the bundle, with a `stopifnot()` for each sentence that states a pattern; "we" voice, no
      function, file or package name as an actor, no project or client
- [ ] `data-raw/vignette_bib.R` gains the article and writes `vignettes/planning-method.bib` (Zotero running; a `wet`
      checkout at `WET_REPO`). The run also rewrites the Bayesian-practice bibliography's `link` version (#454, another
      move's): restore that `.bib` after reading that the diff is only the version; if another `.bib`
      differs, or by anything else, stop and report it

## Phase 3: The menu, the build and the docs

- [ ] `_pkgdown.yml`: a section of its own after the two tuning sections, and its menu heading and entry. Watch
      `test-pkgdown-navbar.R` error on it, then change the test: a section with one article has no spokes and needs no hub
      link. Show the test still fails when a tuning spoke's back link is removed
- [ ] Text the new article makes stale: the "two hubs" comment in `_pkgdown.yml`, the hub-and-spoke comment in
      `test-pkgdown-navbar.R`, the "five articles" header and OUTPUT lines of `vignette_bib.R`, and `CLAUDE.md`'s "The
      articles are one series"
- [ ] Install the branch, then build the article with pkgdown (articles read the installed bundle; the installed copy
      on this machine is older than `main`). Read the built page: references listed, no unresolved citation, tables whole
- [ ] `/vignette-to-appendix`, report-only, against the template report repository (the sibling checkout whose
      name `data-raw/public_sweep.py`'s `template_name` pattern spells; do not write the name here); fix its warnings in the article
- [ ] A blind readability pass on the built page's text by a reader with no repo context; fix what it finds undefined
- [ ] `CLAUDE.md` (the layout list: the article, its bundle, script and test, and what stales it), `NEWS.md`, and the
      README's list of articles. `planning/backlog.md` is left to the merge

## Owed at the end (reported, done after merge)

- [ ] Confirm the published site serves the article and its menu entry

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the bundle by its md5 test and by a count recomputed from the sources outside the script; the
navbar change by restoring each fault and watching the test fail; the article by its build-time guards, a
claim-by-evidence list over every sentence about the method, and the built page; the whole by the full tests,
`pkgdown::check_pkgdown()`, R CMD check and `data-raw/public_sweep.py tree`. The full tests, R CMD check and the site
build are separate processes: run them together once the tree is committed, and change no file they read meanwhile.
