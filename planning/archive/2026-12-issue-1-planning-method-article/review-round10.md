# Code-check round 10 (#1)

## Checklist read

- **code-check.md:** under `## Mechanisms`, the prose of "A guard that fails toward pass", "A proxy is not the
  property", "A guard's scope, escape hatches, and remedies" and "One fact derived twice", in full without evidence
  blocks. The other ten Mechanisms H3s not read this round (the round-9 diff adds a literal set and one `%in%` count;
  no wrapper, generator, write path or serialization change). Headings under "Rules that stand alone", "Security" and
  "Spreadsheets and PDFs" not read.
- **code-check-r.md, -shell.md, -spatial.md, -python.md:** no heading read in full; the diff uses `tolower()`,
  `trimws()`, `%in%` and `grepl()` with `\\b`, which I checked by running them on the table and on mutations.
- **writing.md (soul):** "Check that each guard covers the set its sentence names" and "State each claim by the
  code's definition", in full.
- index, diff and changed files read from file; `review-round9.md` read first.

## Method

- **Enumeration at HEAD (c1a80a06).** 0162's `rank_priority()` and `is_crossing_domain()` evaluated from its text over
  `data/priority_farmed_all.csv` read as the bundle script reads it (`read.csv`, `colClasses = "character"`, NA to
  ""), with the script's `pri_text` and `lead_level`; every distinct crossing-table priority wording, raw and
  normalised, cross-tabulated with rank and lead level (table below). No priority field holds a non-ASCII byte; the
  raw and normalised wordings are the same ten.
- **Hand reading (question 3).** For each of the seven listed wordings I read the rows' table source, recommendation
  and notes; for the 203 blank rows I searched recommendation and notes for "high", "moderate", "medium" and
  "priority" and read the 8 hits in context.
- **Mutations**, each in its own detached worktree at HEAD under the scratchpad, all removed afterwards. In each I
  disabled the commit-order stop in the scratch copy of `data-raw/vignette_planning.R` (`if (FALSE && system2(...
  merge-base ...`), rewrote one field of one CSV line with `perl -pi` (the line is an unmatched crossing-table row
  worded "low", no position, no stream, off both layers, unique in the file; the file has 6,258 lines for 6,257 rows,
  so no field spans lines), committed inside the worktree, ran the bundle script from the worktree root, then the
  article's chunks (`knitr::purl()`, `vd()` pointed at the worktree's `inst/`).

| Run | Wording written | candidates / not placed | `crossing_rank_not_recorded` | `crossing_wording_unread` | Article |
|---|---|---|---|---|---|
| ctl | unchanged (`low` → `low`) | 267 / 11 | 0 | 0 | passes |
| m1 | `high-habitat-low-priority` (rank 1, lead high) | 268 / 12 | 0 | 0 | **passes**, prints 268 rows "recorded as high or moderate" (finding 1) |
| m2 | NBSP + `low` (0162's `str_trim()` reads `low`, rank 3) | 267 / 11 | 0 | 1 | stops (finding 2) |
| m3 | ` LOW ` (case and spaces) | 267 / 11 | 0 | 0 | passes |

## Enumeration

Every distinct crossing-table priority wording at HEAD (879 rows), after `tolower(trimws())`:

| Wording | Rows | Rank (`rank_priority`) | Lead level | How the pair treats it |
|---|---|---|---|---|
| (blank) | 203 | NA | none | listed, not counted; rank not 1-2 |
| `high` | 176 | 1 | high | agrees; candidate; not read against a list (regex lead) |
| `high-known-fish` | 12 | 1 | high | agrees; candidate; regex lead. Read: the report's "high, known fish" table, so a high record |
| `low` | 337 | 3 | none | listed |
| `moderate` | 79 | 2 | moderate | agrees; candidate; regex lead |
| `no-fix` | 24 | 4 | none | listed |
| `none` | 3 | NA | none | listed |
| `not-assessed` | 31 | 4 | none | listed |
| `removed from priority restoration analysis` | 4 | 4 | none | listed |
| `removed-from-analysis` | 10 | 4 | none | listed |

Partition the pair enforces: a crossing row with no lead level must be one of the seven listed wordings and must not
rank 1-2; a crossing row with a lead level must rank at that level. So the no-lead half is a construction (every
member read by hand), and the lead half is still a regex proxy: any wording that starts with `high`, `moderate` or
`medium` at a word boundary and that `rank_priority()` ranks the same way is counted as "recorded as high or
moderate" without being read (finding 1).

Hand reading of the seven (question 3): none records high or moderate. `none` is a form's "Priority Ranking None";
`not-assessed` is a "sites not assessed" form; `no-fix` is a no-fix appendix or a "no maintenance required" row; the
two "removed" wordings are a table of crossings removed from the priority analysis, with their reasons (passable,
non-functional, minimal habitat gain); `low` is the low tables. Of the 203 blank rows, the 8 whose recommendation or
notes use one of the four words use them of something else (habitat value, flood risk, flow, a falls' height, a note
that the report has no priority table); none states a priority level.

Question 2: at HEAD both counts are 0 and nothing is refused. Case and ordinary surrounding spaces, tabs and newlines
are normalised by `tolower(trimws())` (m3 passes). A non-breaking space is not (finding 2).

## Findings

- **[severity: fragile]** data-raw/vignette_planning.R:103, 283-286 (with vignettes/planning-method.Rmd:60, 78, 213) —
  The sentence's set, rows "recorded as high or moderate", is held to a word only on the side that leads with neither
  level. On the other side a crossing-table wording counts as recorded high or moderate whenever it starts with
  `high`, `moderate` or `medium` and `rank_priority()` agrees, unread. A 0161 rerun writing a free-form suffix of the
  kind already present (`high-known-fish`) can lead with the word and record something else: m1
  (`high-habitat-low-priority`) leaves both counts at 0, the article builds, and it prints 268 rows "recorded as high or
  moderate in a crossing table" while one of them was recorded low. Remedy, the same construction round 9 used for the
  other half: replace `lead_level`'s regexes with read lists, e.g. `high_wording <- c("high", "high-known-fish")`,
  `moderate_wording <- "moderate"`, beside `not_priority_wording`; set the read level from them; count in
  `crossing_wording_unread` every crossing row whose wording is on none of the three lists; and keep
  `crossing_rank_not_recorded` comparing the rank with the read level. Then every crossing-table wording is either one
  read by hand or stops the article, and m1 would read `crossing_wording_unread` 1.
  - **Rule:** code-check.md, "A proxy is not the property" and "A guard's scope, escape hatches, and remedies" (a
    pattern standing in for a judgement; enumerate the inputs and diff against the declared set); writing.md, "Check
    that each guard covers the set its sentence names".
- **[severity: fragile]** data-raw/vignette_planning.R:102 — `pri_text` normalises with `tolower(trimws())`, while the
  rank it is compared with comes from `rank_priority()`'s `str_trim(str_to_lower())` (0162 reads the CSV with
  `read_csv()`, the script with `read.csv()`). `trimws()` does not strip a non-breaking space; `str_trim()` does. A
  wording that honestly records low with a surrounding non-breaking space (m2) ranks 3 in 0162 and stops the article
  (`crossing_wording_unread` 1); the same wording as `high` would rank 1 with no lead level and stop it through
  `crossing_rank_not_recorded`. It fails toward a stop, never toward a false sentence, and no field holds a non-ASCII
  byte today, so it is a refusal of an honest row, not a hole. Remedy: `pri_text <- str_trim(str_to_lower(d$priority))`
  (stringr is already attached), so the guard reads the wording as 0162 does.
  - **Rule:** code-check.md, "One fact derived twice" (the wording normalised by two producers that differ).

The round-9 diff's other lines hold: the comment's examples are true (`h` and `mod` have no lead level and are not on
the list, so each counts 1); the article's new `stopifnot()` line tests the count the script writes; the seven
listed wordings are exactly the no-lead wordings at HEAD, none extra.
