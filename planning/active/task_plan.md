# Task: Backlog move 12: Article wording and one method-bundle rebuild (#231)

**If we do it:** the three tuning articles define each term before using it, call one thing by one name, and say
"habitat definition" in the text they print from the methodology bundle too, in one rebuild of that bundle that also
carries the settings register's `structures` row. **If we never do:** readers meet "watershed group", "grade" and
"minimal network" before they are explained, link's current definition goes by four names, and the bundle's step names
and diagrams still say "rule".

Batch 19 of `planning/backlog.md`: #201 (bundle text says "habitat definition"; package names in code font), #202
(terms defined before use, one name per thing, one precision per number), #115 (the register's `structures` row, the
`tuned_as` note, the `flow_parent_edges` count). Carried from move 6 (#175, #23, decided 2026-11-20): `fdis_sites.csv`
gains each visit's site span at this rebuild, because `method.rds` pins that table's md5.

## Decided at the gate

No plan gate in this pane: the coordinator dispatched this park, and its plan gate (or the owner) approves at the
resume. Decided by the plan, as mechanism (2026-11-28):

- **Where the rebuild runs.** `data-raw/vignette_method.R` queries the database only for the FWA snap example
  (`vignette_method.R:369-394`); it needs no link schema. It does need the published run's evidence, `../link` and
  `../wet` at the run's commits, and an fwapg holding `whse_basemapping`. Run it in this worktree after a restore. The
  FWA lookups (the snap examples, `0240`'s basin) must give what the published build's host gives, so Phase 6's diff and
  Phase 4's byte check gate it; where they differ, run on the database's host instead.
- **One marker, three renderings.** The CSVs keep plain text with backticks around package and tool names. The step
  label feeds a markdown heading, an HTML list (`esc()` at `tuning-method.Rmd:83`, `:184-193`) and a Graphviz node
  (`node()`/`lab()` at `vignette_method.R:426-430`, `label="..."` with `\n`). So: markdown keeps the backticks; the
  `detail()` list turns them into `<code>` after `esc()`; the diagrams take `label=<...>` HTML-like labels with
  `<BR/>` breaks, `&amp;` escaping and `<FONT FACE="monospace">`, falling back to plain names if DiagrammeRsvg drops
  the face.
- **`pipeline.csv`'s `does` text** is printed by no article, but the file is pinned by md5, so it is reworded in the
  same edit at no extra cost.
- **The span columns** are `knw_fdis_span()`'s, `upstream_route_measure` and `flag_span_capped`, placed by name next
  to `downstream_route_measure` (not caught by `0240`'s `starts_with("flag_")` at `:189`).
- **`structures` row** `tested = no`: the setting chooses which structures the comparison runs, and no result was
  compared across its values; the door's choice is `tuned_as`'s row, which stays `yes`.
- **`flow_parent_edges` note** is dated ("11 visits on the full-network run of 2026-11-03"), not recounted: the note
  is not printed, a recount needs the minimal build's database, and `research/bayesian_alignment.md:335` already dates it.
- **The internal Bayesian-practice article** takes the renames where it prints bundle text or a term this pass
  renames; its own definitions pass is out of scope (#202 names three articles).
- **The blind readability pass** is an `Explore` agent given only the rendered articles' text, before and after.
- **The evidence archive is written last**, after `/code-check` has settled `0240`, so a review change to the span
  columns cannot leave an orphan evidence folder in the bucket.

The Plan review ran before this baseline (`review-plan.md`): 3 blockers and 10 other findings, all folded below.

## Open decisions

1. **Rebuild now, or with move 8's promotion?** The bundle can be rebuilt on its own now, or wait for move 8's
   promotion, which reruns `vignette_method.R` last. Recommended: now. Move 8 waits on the owner's word for a full
   retune, and the backlog lists move 8 as waiting on move 12. Phase 5 needs the answer.
2. **#115's `tuned_as` note.** Proposed: "the comparison reports the door as tuned and compares it with `default`
   alone; `STRUCTURES=all` also runs every other through-wetland structure (#73, #112)". Phase 2 needs the answer.
3. **A new evidence id in the private bucket.** The span column moves `fdis_sites.csv`, one of the seven files in the
   evidence MANIFEST (`R/archive.R`), so the published run's evidence is archived again under a new id (about 210 MB,
   and rows appended to `data/archive_index.csv`), as move 6 did for `fish.rds`. The restore takes the newest batch
   (`R/archive.R:365`). Recommended: yes, as move 6's decision of 2026-11-20 implies. If no, Phase 4 is split out to its
   own issue and the bundle rebuilds without the span. Phase 4 needs the answer.

## Phase 1: Batch 19, before building

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 231 231-backlog-move-12-article-wording-and-one --batch 19`
      (T from `soul_published_tree`); on a non-zero exit (a failed read, or no member under batch 19) or any line but
      `FREE`, build nothing of this batch: write the line under `## Open decisions` and stop
- [ ] Restore the published run with its grade tables: `PULL=TRUE GRADES=TRUE Rscript scripts/0336-archive.R` (about
      11 GB; the re-archive in Phase 5 needs every key's grade table, `R/archive.R:212-214`); then
      `PLACE=FALSE Rscript scripts/0230-fdis-load.R` (FDIS export synced from the bucket) for `catch.rds` and the
      passes, which a restore lacks and a full `0240` reads (`0240:83`)
- [ ] `test-vignette-data.R` passes on the restored build (its `md5_local` check)
- [ ] Render the four tuning articles from this commit (`pkgdown::build_articles()`); keep the HTML and stripped text
      as the "before" (scratchpad)
- [ ] Blind readability pass, before: an `Explore` agent given only the rendered text, asked where a term is used
      before it is explained, where one thing has several names, and where one number has two precisions

## Phase 2: Settle the words (#202), then the article prose

Settled first, because the register labels and step names in Phase 3 use them.

- [ ] Read `writing.md` in full
- [ ] Write the vocabulary into `findings.md`: one name for `link`'s current habitat definition (`default` only in
      code); "threshold" for one cut-off (limit, floor, cut-off, dial, setting and parameter only where they name a
      kind); and the defining sentence for each of "watershed group", "close call", "minimal network", "grade",
      `bcfishpass` and New Graph
- [ ] Define each in its own place before first use, in each article that uses it (method, chinook rearing, stream
      splits)
- [ ] One name per thing across the series; one precision per number (the slope printed 5.5 % and 5.49 %); the two
      stability counts (the exact habitat definition in 4 % of redraws, the slope limit in 40 %) said to count different
      things
- [ ] Stream splits: its question and its answer for a user first, the two paragraphs on `link` and `knowledge` after
- [ ] Chinook rearing: say what "Sites with chinook, on the habitat" is a share of; state the tie-break before "it is
      the best scorer"
- [ ] The method article's settings section: say how "tested" (compared with another value) differs from "tuned"
- [ ] The Bayesian-practice article: the renames only, where it uses a renamed term

## Phase 3: Register, pipeline and diagram text (#201, #115, #202's settings table)

- [ ] `pipeline.csv`: steps 6 and 10 labels and `does` text say "habitat definition"; package and tool names in
      backticks
- [ ] `settings.csv`: the five labels (`gradient_col`, `smoke_tol_null`, `flow_src`, `grade_size_mad`,
      `grade_size_width`) say "habitat definition"; the settings table's jargon (MAD, cloglog, smoke gate, door, hops,
      walk) in plain words in the labels, or defined where the table is introduced; package names in backticks
- [ ] `settings.csv`: add the full `structures` row (key, step 10, a label without "rule", value `reported`, unit,
      `where` `script:scripts/0330-compare.R:structures`, source `convention`, tested `no`, issue 112); the `tuned_as`
      note (open decision 2); date the `flow_parent_edges` note
- [ ] `vignette_method.R`: diagram text (`dot_flow`, `dot_lin`) says "habitat definition"; `node()`/`lab()` write
      HTML-like labels with package names in monospace
- [ ] `tuning-method.Rmd`: `detail()` turns backticks into `<code>` after `esc()`; the settings table renders them as
      code
- [ ] `test-settings-register.R` passes (it resolves `structures` from the one literal at `0330:91`)

## Phase 4: The site span on `fdis_sites.csv` (carried from move 6; open decision 3)

- [ ] `scripts/0240-fdis-evidence.R`: read each blue line's top measure from FWA and add `upstream_route_measure` and
      `flag_span_capped` (`knw_fdis_span()`) by name next to `downstream_route_measure`; its header and the line in
      `CLAUDE.md` on a full `0240` say the table carries the span
- [ ] Rerun `0240` in full on the restored build; `git diff --stat -- data/` is empty (the tracked tables it writes
      are unchanged) and `fdis_sites.csv` differs from the restored one only by the two columns (every other column
      equal)
- [ ] `data-raw/fdis_downstream_end_check.R` and `data-raw/segment_flow_resolution_check.R:175`: read the span from
      the table, or keep computing it and say why
- [ ] `research/fdis_export.md` ("The span is computed in the checks, not published") and `0299`'s v3 description of
      `fdis_sites` say the table now carries the span

## Phase 5: The one rebuild (open decision 1)

- [ ] Commit Phases 2 to 4 locally (the script refuses uncommitted `R/`, `inst/method/`, itself and the scripts its
      `where` paths name, `vignette_method.R:77-83`), then `Rscript data-raw/vignette_method.R`; push the CSV edits and
      the rebuilt `method.rds` together, since `test-vignette-data.R:113-123` fails in CI between them
- [ ] `test-vignette-data.R`, `test-settings-register.R`, the full suite, lintr on the changed R; the method and
      Bayesian-practice articles' cross-bundle guards hold

## Phase 6: Check the rendered articles

- [ ] Render after; strip to text and diff against "before": only the intended wording moves; the expected number
      moves are listed first (the settings count and the untested count each rise by one, `tuning-method.Rmd:477-480`;
      the slope's precision); compare `alt`, `title`, `id` and `href` too
- [ ] The rendered method article has no "rule" outside "rule of thumb" and code, and no plain package name printed
      from the bundle (#201 counted 37)
- [ ] Blind readability pass, after, same brief; each finding fixed or listed in the PR
- [ ] NEWS bullet

## Phase 7: Review, then archive

- [ ] `/code-check branch` clean
- [ ] Archive the evidence again (`scripts/0336-archive.R`): first recompress each grade table and compare it with the
      index's `object_md5`, so no grade table is sent again; then check `PULL=TRUE` in a fresh worktree restores the new
      `fdis_sites.csv` and `test-vignette-data.R` passes there; commit the appended `data/archive_index.csv` rows

## Owed at the end (reported, done after merge)

- [ ] Every machine holding the published evidence moves `data/fdis/derived/fdis_sites.csv` aside and runs
      `PULL=TRUE Rscript scripts/0336-archive.R`: a restore refuses a file present with other bytes
      (`R/archive.R:612`), and the old table fails `test-vignette-data.R`'s `md5_local` check

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: `test-settings-register.R` and `test-vignette-data.R` (the register and the bundle agree);
the before/after text and attribute diff (only intended wording and the listed numbers move); the blind readability
pass (#202's findings gone); the rendered-HTML counts of "rule" and plain package names (#201); `git diff --stat --
data/` and a column-by-column comparison of `fdis_sites.csv` (the span adds only its two columns); a restore in a fresh
worktree (the archive brings the new table).
