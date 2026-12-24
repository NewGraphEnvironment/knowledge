# Task: Article tables: short habitat definitions and set column widths, through chef (#500)

The table in `vignettes/tuning-outcomes.Rmd` puts each habitat definition in its table cell as a whole sentence, beside
six other columns, so a definition runs to many short lines. The table of definitions chosen at each width of close
call, in `vignettes/tuning-method.Rmd`, has the same shape. Give both a short form with a line saying how to read it,
build them with `chef::chf_kable()` and a minimum width on the definition columns, and build the methodology article's
settings table with `chef::chf_lt()` so a reader can filter it.

## Decided at the gate

No plan gate in this pane; these are mechanism, decided in the plan on 2026-12-23 with the reason for each.

- **`chef` is ready, so nothing waits on it.** A scratch pkgdown build of both articles with `chef` 0.4.3 drew all three
  tables (findings.md, "The probe"). The issue's prerequisite, the pull request for #480, merged 2026-12-22.
- **The short form lives once, in the package**, as the internal `.knw_rule_short()` in a new file `R/rule_short.R` with
  its own test, and both articles call it as `knowledge:::.knw_rule_short()`. Not in `R/tuning_report.R`: the generated
  pages of `research/tuning/` pin that file's md5, so an edit there stales all of them. The articles' own `rule_words()`
  leaves the outcomes article, where only the table used it, and stays in the methodology article, whose opening prose
  reads it.
- **The short form keeps the published rounding**, three significant figures (10.5 %, 5.49 %), as the table and the prose
  print today, and joins each number to its unit with a no-break space, since the probe split "5.49" from "%".
- **The line saying how to read the table is a paragraph under it, not a table footnote**, and the outcomes table's
  existing note moves there with it. pkgdown makes every table its own sideways-scrolling block, so on a phone a caption
  or footnote as wide as the table is cut off: the probe's note needed 776 px of a 366 px screen.
- **No scroll box** (`scroll = FALSE`): `chf_kable()`'s default on the web is a 500 px high box, which would hide rows of
  a seven-row table; pkgdown's own block already scrolls sideways.
- **13 px type**, through `options(chef.font_web = 13)` in each article's setup chunk (chef's web default is 11 px). The
  outcomes table has that size now; the picks and settings tables print at the page's own larger size, so for them it is
  a change (raised by the plan review).
- **Only the three tables the issue names change.** The other tables in the methodology article and the other articles'
  are left as they are.
- **The settings table's icons can show as grey squares in the installed copy of the vignette** (a self-contained page), a
  defect already filed in `chef`; the published site is not self-contained and shows them. No workaround here.
- **Part of the settings leaves the static page.** `chf_lt()` draws its rows in the browser, so the site search and a
  reader without JavaScript no longer see each setting's source, whether it was tested, or its issue. Its name, value and
  unit stay, in each step's "Code and settings" fold (corrected by the plan review). The issue asks for the filterable
  table; the paragraph above it links `inst/method/settings.csv`, which holds every row.
- **The settings table's issue column prints plain numbers ("#91"), not links, for now** (added after the plan review). The
  column has 10 distinct values, so its filter is a checklist, and with links in the cells the checklist lists the raw
  `<a href=...>` text, seen in the probe page. The gap is filed in `chef`, and the links return when it shows a cell's
  text there. Each step's fold keeps its own link to its open work.

## Phase 1: The short form, tested

- [x] Before any edit, build the two articles from `origin/main` into a scratch folder outside the repo, the "before" of
      Phase 4 (install the package into a scratch library first: pkgdown reads the installed bundle; about 11 s an article)
- [x] `tests/testthat/test-rule_short.R`, failing first: a width rule, a flow rule, a rule with a river allowance in m and
      one in km (`mad>=0.75|g<=0.09|Q3@D1000` reads "1 km", where `.knw_rule_words()` prints "1,000 m"), a 25 % and a
      5.49 % limit, `g<=0.1049` as 10.5 %, no-break spaces between number and unit, and a stop on anything that is not a
      rule of the tuning grid (the comparison's wetland rule among them)
- [x] `R/rule_short.R`: `.knw_rule_short(rule)`, one string in, one out, parsed with the same pattern as
      `.knw_rule_words()`. Bull trout spawning reads "≥ 2 m wide, ≤ 25 %; or ≤ 25 % above a ≥ 1 m³/s river within 500 m".
      Non-ASCII characters are written as `\u` escapes, as R CMD check asks of package code
- [x] `DESCRIPTION`: `chef (>= 0.4.3)` and `lt (>= 1.0)` in Suggests, `NewGraphEnvironment/chef` in Remotes

## Phase 2: The outcomes article

- [x] The table through `chef::chf_kable()`: short form in columns 2 and 3 with `col_width_min = 2:3`, `scroll = FALSE`,
      `width_min = "180px"` (200 px scrolled 33 px sideways, 180 px with no-break spaces none). Keep `align = "lllrrrll"`
      and pass `row.names = FALSE`: `vapply()` names its result, so without it chef prints a row-name column, counts it as
      column 1, and the widths land one column to the left (plan review)
- [x] Under it, a paragraph saying how to read a definition (the first size and slope are the stream's own; a size in m³/s
      is mean annual flow; after "or", a smaller stream counts if it is no steeper than the limit and a river of that
      flow lies within that distance downstream), then the existing notes on "beat", "grade" and chinook's km, unchanged
- [x] A `stopifnot()` for the reading line: at least one definition is sized by flow, one by width, and one carries an
      "or"; remove the orphaned `rule_words()`

## Phase 3: The methodology article

- [x] The table of picks through `chef::chf_kable()`: short form in columns 2, 4 and 6 with `col_width_min = c(2, 4, 6)`,
      `scroll = FALSE`, `row.names = FALSE`, 195 px (200 px was 1 px too wide, which drew a scrollbar on desktop); the same reading paragraph
      and guard under it
- [x] The settings table through `chef::chf_lt()`, inside the same fold and in the same row order: left aligned, first
      column frozen, a floor on the setting column's width for a phone (71 px in the probe) with `lt::lt_css()`, which chef
      documents piping onto its table. The setting column takes the article's `code_html()`, which escapes the text and
      turns backticks into code, and `lt::lt_html()`; the issue column is plain "#91" text. The article's `issue()` writes
      a markdown link, which lt would print as typed: leave it to the prose
- [x] File the checklist gap in `chef`: a column shown as HTML lists its raw HTML in the filter's checklist
- [x] The paragraph above the fold says the table can be filtered and links `inst/method/settings.csv`

## Phase 4: Look at the pages

- [x] Install the branch into a second scratch library, then build both articles with it as pkgdown builds them: with the
      "before" library, `knowledge:::.knw_rule_short()` is not found
- [x] Measure each changed table at 1,300 px and 390 px beside the "before". At 1,300 px, the body rows alone: outcomes
      520 px or less for its seven rows (821 px as published, 509 px in the probe; the issue's 431 px was not reached),
      picks 430 px or less (966 px, 414 px); the table's own `scrollWidth` over its `clientWidth` 0 px for outcomes and at
      most 1 px for picks
- [x] Set every short definition beside the sentence in the same cell of the "before" page, 14 cells of the outcomes table
      and 18 of the picks table: each says the same
- [x] Look at a picture of each changed table at both widths, and fix what reads badly
- [x] Use the settings table: open the fold, filter a column, change the page, download the CSV. Check that a filter's box
      is not cut off by the block pkgdown puts round every table (`main table` has `overflow: auto`), also when a filter
      leaves one or two rows, read the checklists' labels, and see what the CSV holds in the setting column. A defect in `chef` is filed there and reported, not patched here
- [x] Render both as installed vignettes (`rmarkdown::render()`): captions numbered, tables drawn
- [x] Compare each article's text and attributes before and after (`alt`, `title`, `aria-label`, `id`, `href`): only the
      three tables and the sentences named above differ

## Phase 5: Record it

- [x] `CLAUDE.md`'s notes on the two articles: the tables are chef's, the short form is `.knw_rule_short()`, a note goes in
      a paragraph under the table and not in its footnote, and why; that this overrides, for these tables, the shared rule
      below the marker that a table's note goes in a kableExtra footnote; and that a `chf_lt()` cell needs `<code>` where
      an HTML kable takes a backtick. Written above the marker; the shared rule itself is proposed for change at its source
- [x] `NEWS.md`: a development heading at the top, in the form the last one took (the file opens on a released version),
      and a bullet; `Bump: patch` for the pull request's body. An open pull request also edits `NEWS.md`: whichever merges
      second brings `main` in
- [x] `lintr` with a 120-character line limit (the repo has no `.lintr`) and against the branch's scratch install: no new
      lint on the new files or the two articles, `devtools::test()`, `R CMD check`, `pkgdown::check_pkgdown()`

The pull request's pkgdown run installs `chef`; it is read to its end before the report.

## Validation

- [x] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the short form by its tests; the tables by measurements and pictures at both widths against
the "before" build; the prose by the text and attribute comparison; the dependency by the pull request's own runs.
