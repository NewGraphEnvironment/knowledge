# Findings — Backlog move 61: the evidence gate reads ranges across a line, files still to download and the thermal file (#489)

## Issue context

**If we do it:** the evidence gate reads a number range broken across a line as the page prints it, refuses an
abstract-only row whose paper is still downloading, and checks `research/thermal_requirements.md`'s quotes on every
run. **If we never do:** a number joined by a line break can pass the gate, as the one behind #442 did, an abstract
row can pass on a machine still downloading its PDF, and the thermal file's quotes can drift unchecked.

Move 61 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 61, and places it nowhere in the backlog file.

## Batch 80: The evidence gate reads ranges across a line, files still to download and the thermal file

**Why here:** all three change `scripts/0280-literature-verify.R` and share one full `0280` run, its logs committed;
#475's count reads every `text` row once. Move 55 edits the same script and move 60 runs it; neither needs this move's
code, so this move starts now, and whichever merges second brings `main` in.

**Touches:** `scripts/0280-literature-verify.R`, a new `R/literature_verify.R`, a new
`tests/testthat/test-literature_verify.R`, `data/literature_evidence.csv`, and a test page that breaks a range across
a line.

**To decide at the plan gate:** nothing for the owner. A row #475's count finds wrong is corrected against its PDF;
data row 1027's note stays move 55's. Move 55's plan compares its full `0280` run with the 2026-12-15 logs, so
whichever of moves 55 and 61 lands second compares with the logs on `main` then.

| issue | title |
|---|---|
| #475 | 0280 reads a number range broken across a line as one number (3-6 % as 36 %) |
| #471 | 0280 reads a PDF still to download as a failed upload |
| #459 | Evidence gate: add research/thermal_requirements.md to QUOTED_DEFAULT |


## Members, as filed

- #475: `0280` reads `text` quotes from `pdftotext`'s default output, which drops a hyphen at a line's end. Count the
  rows first, then keep a line-end hyphen between two digits, with a test page.
- #471: `pdf_items` counts an item as holding a PDF only where an attachment has a `storageHash`. A row still to
  download has none (`syncState` 1), so an abstract row passes until the file arrives.
- #459: add `research/thermal_requirements.md` to `QUOTED_DEFAULT`, run the gate, commit its logs.

None has a comment. #489's only comment is the claim.

## Measured, 2026-12-21 (poppler 26.08.0, cred 0.17.0, link 0.78.1, a Zotero snapshot of that day)

**Baseline.** `0280` unmodified, in a scratch clone at 87d7d538: exit 0 in 80 s; 1,304 rows (783 `text`, 337 `table`,
117 `ocr`, 7 `abstract`, 60 `none`), 117 registry quotes, 695 research quotes in 19 files. Its evidence and registry
logs are byte-identical to 2026-12-15's; the research log differs because files moved lines and
`research/segment_low_flow.md` joined the list.

**What `pdftotext` does.** Default output removes a hyphen that ends a line and joins the next line: `3-` / `6%` becomes
`36%`, `1994-` / `1996` becomes `19941996`; with a space before it, `10 -` / `12.5` becomes `10 12.5`. `-raw`, `-layout`
and `-bbox-layout` keep it. A minus sign or a dash at a line's end is kept in every mode.

**Which output to restore from.** `-bbox-layout` writes flows, blocks, lines and words in the default output's order.
Read whole in place of the default, it breaks 16 quotes, 15 of them for other reasons (`oC` split at a superscript,
plotted columns, a soft hyphen). Used only to say where a hyphen belongs, by counting characters that are not spaces or
dashes, it aligned every page holding a split range: 1,143 hyphens put back in 130 of the 204 cited PDFs, 2 of them soft
hyphens, no page left over.

**Every quote both ways** (783 evidence, 117 registry and the research files' `text` quotes with the thermal file's,
1,572 in all): one changes, data row 937. "coefficients of variation (CV) of 36% are associated" is found before and not
after; "of 3-6% are associated" the reverse, on PDF page 7.

**Row 937** (Roberge et al. 2002, printed p. 61, PDF page 76, page image read): "between 10 -" and, on the next line,
"12.5 cm/s (Griffith 1972)". Table 52 on the same page prints "10-12.5 cm/s". Values right, quote wrong.
`research/westslope_cutthroat_rearing_tuned.md` cites the row as 10–12.5 cm/s, which stands.

**Notes.** Every row's note was searched for a joined or spaced-out pair from its PDF. Ten rows hold such a number; nine
are something else (a page number, a figure number, the row's own remark) and one is row 1027's 36 %.

**Attachments.** All 2,262 live stored PDFs of the group had a hash, `syncState` 2 and a file, so #471's case is not on
this machine today and the full run cannot show it. The scratch run in Phase 1 does.

## Prototype of the restore

```r
DASH <- "\u2010\u2011\u2012\u2013\u2014\u2015\u2212\u00ad"          # "-" is added last in each class, never first
skip <- paste0("[[:space:]\u00a0", DASH, "-]")
strip <- function(x) gsub(skip, "", x)
# per page p, d = default text, x = box text (one line per <line>, words joined by a space)
m   <- gregexpr(paste0("[0-9][ \t]*[", DASH, "-][", DASH, " \t-]*\n\\s*(?=[0-9])"), x[p], perl = TRUE)[[1]]
# strip(d[p]) must equal strip(x[p]), else the page cannot be aligned
at  <- vapply(m, function(i) nchar(strip(substr(x[p], 1, i))), 0L)   # the digit's place among kept characters
ch  <- strsplit(d[p], "")[[1]]; keep <- which(!grepl(skip, ch))
# add "-" after ch[keep[at]] unless a dash already lies between keep[at] and keep[at + 1]
```

The Plan review found one hole: the last line's "a dash already lies between" must not count a soft hyphen, which the
script's `clean()` deletes. Reproduced on a string (`3<soft hyphen>` / `6` is left as it was); no cited page holds one.

`strsplit()` drops trailing empty pages, so compare page counts by form feeds and `<page>` tags: they agree in all nine
PDFs where the prototype's counts did not.

## Both guards on the script, before and after (Phase 1, 2026-12-21)

Three stub evidence rows, a one-row registry and no research file; the row's `status` in the log. "Added row" is a
hashless attachment with no file, put on the abstract row's item in a scratch copy of the script.

| row | added row | 87d7d538 | this branch |
|---|---|---|---|
| Bradford and Heinonen 2008, "of 36% are associated" | none | `verified_text` | `quote_not_found` |
| the same, "of 3-6% are associated" | none | `quote_not_found` | `verified_text` |
| Holtby 1988, `abstract` | none | `verified_abstract` | `verified_abstract` |
| Holtby 1988, `abstract` | `syncState` 1, to download | `verified_abstract` | `abstract_but_pdf_held` |
| Holtby 1988, `abstract` | `syncState` 2, a stub | `verified_abstract` | `verified_abstract` |

`.knw_pdf_text()` equals the prototype on the 114 PDFs of the `text` and registry rows, spaces aside, and takes about
40 s more than the default output over them, one after another.

## The rule after code-check round 1 (2026-12-21)

The rule this plan drafted, a hyphen between two digits, left out a minus sign that ends a line and a range such as
"0-" / ".5 ft", which both still read as false numbers. It is now every hyphen that ends a line of text with a number
starting the next, which also covers the unit case ("49%-" / "58%") the plan had left out.

| quote, through `0280` | 87d7d538 | the drafted rule | now |
|---|---|---|---|
| "as low as 40°C" (house2021Interdisciplinaryapproaches) | `verified_text` | `verified_text` | `quote_not_found` |
| "as low as -40°C" | `quote_not_found` | `quote_not_found` | `verified_text` |
| "regression = 14.2%" (arbeider_etal2020InteriorFraser) | `verified_text` | `verified_text` | `quote_not_found` |
| "regression = -14.2%" | `quote_not_found` | `quote_not_found` | `verified_text` |

- A first form, any hyphen before a number, failed data rows 763 to 765: on two pages of Beecher and Caldwell 2022 an
  axis tick sits alone on its line above a label, and read as a minus sign. So a hyphen alone on its line is left out.
- 1,519 hyphens go back in 152 of the 204 PDFs the quotes cite (1,143 in 130 under the drafted rule); no page is emptied.
  Three full gate logs came out byte-identical to the first run's.
- `-bbox-layout` holds the default's characters in the same order, tables included; it differs in where words split.

**Hyphens dropped before a letter stay out of the text, and seven evidence quotes carry it so** (code-check round 3):
data rows 111 ("fourthorder"), 194, 195, 199 and 200 ("fielddetermined"), 888 and 1274 ("young-ofthe-year"). They pass
as they read in pdftotext's text, no number is touched, and this plan leaves them.

## Neighbours

- Move 55 (#465, parked, not started) adds a research-only mode to the same script and moves `quote_row()` above the
  evidence loop; it also fixes row 1027's note. Move 60 (#466, open pull request) appends an evidence row and runs the
  gate. Whichever merges second brings `main` in.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| A test page made with R's `pdf()` kept its line-end hyphens in every mode | The device writes a hyphen as a minus sign; write the page by hand with a standard Helvetica font |
| The first restore test put back 17 hyphens and called most pages different | `[...\u00a0-\u2010...]` read the leading `-` as a range; put `-` last in the class |
