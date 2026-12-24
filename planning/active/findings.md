# Findings — Article tables: short habitat definitions and set column widths, through chef (#500)

## Issue context

**If we do it:** a reader can take in each habitat definition at a glance and compare species down the page. **If we never do it:** the main results table stays tall and hard to read, and the next article's tables come out the same way.

## Problem

The table in `vignettes/tuning-outcomes.Rmd` puts each habitat definition in its table cell as a whole sentence, beside six other columns. On the published page the table is 776 px wide, and the column holding `link`'s definition gets 105 px of it, so a definition runs to many short lines. The table of definitions chosen at each width of close call, in `vignettes/tuning-method.Rmd`, has the same shape: `link`'s definition gets 90 px, and 7 rows (header included) stand 1,167 px tall.

The tables are already `knitr::kable()` with `kableExtra`, so changing the table package does not fix this by itself.

Measured on the published outcomes page (2026-12-22, a 1,300 px window), the seven species rows:

| version | height |
|---|---|
| as published | 821 px |
| definition columns asked for 320 px each, same text | 587 px |
| short text, columns asked for 200 px each | 431 px |

The short text reads, for bull trout spawning: "≥ 2 m wide, ≤ 25 %; or ≤ 25 % above a ≥ 1 m³/s river within 500 m".

## Proposed Solution

- Give the tables a short form of each definition, with a line under the table saying how to read it. Keep the full sentence where the prose needs it.
- Build the article tables with [`chef`](https://github.com/NewGraphEnvironment/chef)'s `chf_kable()`, setting `col_width_min` on the columns that hold definitions.
- Use `chf_lt()` for the 71-row table of settings in `tuning-method.Rmd`, so a reader can filter it.
- Look at each rendered page at desktop and phone width before the pull request.

Check that `chef` behaves in a pkgdown article; its tables were built for bookdown reports. Anything it lacks is an issue there, not a workaround here.

Start after #480 merges, which edits the outcomes article.


## The probe: chef in a pkgdown article (2026-12-23)

Both articles were built with pkgdown 2.2.0 from a scratch copy of `main` (2c213089), once as they are and once with the
three tables through `chef` 0.4.3 (lt 1.0, kableExtra 1.4.1), then measured in headless Chrome. `chf_kable()` ran with 13 px type,
no scroll box and 200 px minimum columns. Heights include caption, header and note.

| table | window | as published | through chef |
|---|---|---|---|
| outcomes | 1,300 px | 1,055 px | 797 px |
| outcomes | 390 px | 3,492 px | 860 px |
| picks | 1,300 px | 1,167 px | 584 px |
| picks | 390 px | 3,879 px | 632 px |
| settings, fold open | 1,300 px | 5,351 px (70 rows) | 645 px (10 of 70 rows) |
| settings, fold open | 390 px | 10,631 px (70 rows) | 1,913 px (10 of 70 rows) |

- At 1,300 px the outcomes table is 809 px wide in a 776 px column with 200 px minimums, so it scrolls 33 px and cuts the
  "grade" column; the picks table is 777 px.
- pkgdown's stylesheet sets `main table { display: block; overflow: auto }`. The whole page never scrolls sideways, but a
  caption or footnote takes the table's full scrolling width, so on a phone it is cut off at the screen's edge.
- A number and its unit split across lines ("5.49" / "%") until joined with a no-break space.
- `chf_lt()` works inside the closed `<details>`: its script had set the table up before the fold was opened. Filter
  icons, the download button and the pager drew. Its first column shrinks to 71 px on a phone.
- The three `research/tuning/` pages pin `R/tuning_report.R`, where `.knw_rule_words()` lives.
- Rendered with `rmarkdown::render()`, both articles build. The settings page then carries lt's icons as unencoded SVG
  in a self-contained file, the case an open `chef` issue describes as grey squares.

Measured again after the plan review, the body rows alone at 1,300 px: outcomes 821 px as published and 509 px through
chef, picks 966 px and 414 px. With no-break spaces and 180 px minimums the outcomes rows stay at 509 px and the table no
longer scrolls (776 of 776 px); 185 px scrolls 3 px. The issue column's filter opened whole inside the table's block, and
its checklist listed `<a href=...>` tags as text.

Not probed: a filter's box when few rows are left, and what the CSV download writes for a column shown as HTML. Both are
Phase 4 checks.

## Errors Encountered

| Error | Resolution |
|-------|------------|
