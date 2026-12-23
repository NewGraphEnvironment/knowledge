# Code-check round 4, enumeration (#465)

## Checklist read

- `code-check-python.md`: in full (the diff has no Python).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows and evidence blocks skipped); no heading of
  the rules that stand alone read past the index (the diff touches no YAML, URL building, dispatch, spreadsheet or
  security surface).
- `code-check-r.md`: four headings read ("`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "`on.exit()` at a
  script's top level never fires", "Rscript reads a script as it runs, so never edit a script while a run of it is in
  flight", "`Rscript -e` supplies `--args` itself, so adding your own shifts every argument by one"); the rest not read
  (the diff's R is `Sys.getenv()` guards, `if` blocks around existing code, and `quit()`).
- `code-check-shell.md`, `code-check-spatial.md`: no heading read; the diff uses no shell or spatial tool.

Index, diff and changed files read from file.

## How the candidate set was built

Population: the 367 tracked text files (`.md`, `.R`, `.Rmd`, `.py`, `.yml`, `.txt`, `.js`, `.sh`) outside
`scripts/logs/` and `planning/archive/`, the round files excluded, plus the CSV rows citing the four keys and data rows
1027, 1036 and 1305. Searched with a wider set of spellings than the session's (author forms with and without "et al."
and commas, "Fraser, Perry", the keys, `1,036`, `1036`, `1305`, `fry_migration`), then a second pass for the subjects
rather than the names: every line naming degree-days, thermal units or accumulated temperature together with coho,
CO, emergence, Sandercock or rows 664/665; every "not held", "without a file" and "no file" line in the coho files;
every store-count and `coho`/`habitat_modelling` store description; and every line naming `ONLY=research`,
`research_only`, `_research` logs, "exits 1", "in seconds", "stub" or "header and first row" near `0280`. Each hit was
read in place; numbers that only matched by digits (tuning tables, a vignette coordinate, page 1305 of another paper)
were set aside.

Sources each place was held to: the OCR of the PDF of `fraser_etal1983BigQualicum` (printed pp. 1-3 title and citation,
p. 36 the chum method and its A.T.U. base, p. 65 the coho incubation passage, p. 66 Table 33, p. 67 fry migration and
rearing between emergence and migration); `R/timing.R` and `R/literature.R` (stages, kinds, metric windows); `0280`'s
THERMAL grid and `meets()`; `0280`'s code path in research mode (every `stop()`, `stopifnot()` and `quit()`, the
blocks gated on `research_only`, the research section's statuses); the four store-update logs and two push logs.

## The candidate set: 46 places, each with its verdict

Fact A, Fraser et al. 1983's window and row 1305 (23):

| place | verdict |
|---|---|
| data row 1305: `life_stage` `incubation` | holds: Fraser's heading is "Coho egg incubation"; the vocabulary's other candidates are `emergence` (the window is not emergence) and `fry_migration` (upstream fry, `R/timing.R`) |
| data row 1305: `metric` `unstated`, `bound` `range` 1036-1036, `unit` | holds; `meets()` counts a degree-day row only when its metric is the cell's window, so the CO `incubation`/`to_hatch` cell and the `emergence`/`to_emergence` cell are untouched (the 20261222 evidence log reads `unstated`, `verified_ocr`, PDF page 85) |
| data row 1305: `kind` `dist` | holds: the table codes field development times and field incubation temperatures `dist` (data rows 179, 576, 577); `lab` is laboratory or hatchery |
| data row 1305: quote, page, note (window, hub 290, base 0 °C from p. 36, 1036 ± 138 over the 1959-1972 broods, range, 1,118 and 1,004) | holds against pp. 36, 65, 66 |
| data/coho_additions.csv, Fraser row (title, authors, date, number, series, `why`) | holds against the title and citation pages |
| research/coho_incubation.md:21-22 (In brief) | holds ("incubation, counted to fry migration, ran from December to May"; p. 65) |
| research/coho_incubation.md:37-38 | holds |
| research/coho_incubation.md:40, 42 (Sandercock's relays) | verbatim, introduced as relays |
| research/coho_incubation.md:44-46 | holds ("for both figures": the 167 days and the A.T.U. are one calculation on p. 65) |
| research/coho_incubation.md:229-231 (gap) | holds |
| research/coho_incubation.md:235 (works held without a PDF) | holds: Konecki et al. 1995 bears on thermal limits, not incubation |
| research/thermal_requirements.md:5, 8-14 (header: 297 of 1,305 rows, row 1305 named, 20261222 logs) | holds: 297 rows of the four variables in the 20261222 evidence log, all passing |
| research/thermal_requirements.md:19-20 (Status) | holds |
| research/thermal_requirements.md:64-68 (what each `kind` is) | holds with row 1305 as `dist` (precedent above) |
| research/thermal_requirements.md:80 (table row) | holds |
| research/thermal_requirements.md:82-84 | holds: CO is out of the to-emergence list and its one total's window is said |
| research/README.md:24, 40 | hold |
| research/coho_spawning.md:35-38 | knowledge#493, not re-flagged |
| research/coho_spawning.md:87-89 | holds (session read it against p. 99) |
| research/coho_smolts.md:113 | holds against Table 33 |
| NEWS.md:3 (row 1305 sentence) | holds |
| planning/backlog.md:208-213, 1697-1707 | premises dated to a named commit of `main`, a plan's record; not live claims |
| planning/active/task_plan.md:110-115 | annotated with the stage change |

Fact B, the four works, the collection and the stores (12):

| place | verdict |
|---|---|
| NEWS.md:3 (three with PDFs join both stores, Konecki as its abstract) | holds: both 20261221 update logs add 3 to `coho` (55 to 58) and 4 to `habitat_modelling` (the fourth another session's PDF), Konecki "(no live PDF)" in all four update logs |
| data/coho_additions.csv, Brett, Konecki, Pess rows | hold (Konecki `pdf` `none`) |
| research/coho_rearing.md:244-246 | holds |
| research/coho_rearing.md:248-249 (Brett read, not quoted) | holds |
| research/coho_spawning.md:246-247 (Pess) | holds |
| research/coho_overwintering.md:240-242 | names none of the four; holds |
| scripts/README.md:728-732 (the `coho` store, `ZPUIT73I` in `habitat_modelling`) | holds |
| CLAUDE.md:216-219 (`coho_{members,additions}.csv`) | holds |
| the coho files' "Produced by: the `coho` store" headers | dated 2026-12-15; hold |
| evidence rows 595-648 relaying Brett and Konecki | knowledge#492, not re-flagged |
| planning/active/findings.md store and collection sections | match the logs |
| planning/active/findings.md filed-works table | matches the additions rows |

Fact C, `0280`'s `ONLY=research` (11):

| place | verdict |
|---|---|
| scripts/0280-literature-verify.R:10-18 (header) | holds: every skip is a `research_only` gate; the exits are `res_pass`'s complement and the shared reads' `stop()`s (tables, cred floor, snapshot, group lookup; an OCR failure stops inside a research quote's check) |
| scripts/0280-literature-verify.R:80-91 (refusals before `load_all()`) | holds: `Sys.getenv()` returns `""`, never `NA`, for unset `ONLY` and `LOG`, so `nzchar()` is safe here |
| scripts/0280-literature-verify.R:120-127, 531-576, 735-781, 788-803 (gated blocks) | hold: nothing the research section or the research exit reads is defined inside them |
| scripts/0280-literature-verify.R:810-813 (closing line and exit) | holds |
| CLAUDE.md:653-655 | holds |
| scripts/README.md:232 | holds |
| scripts/README.md:815-817 | holds |
| NEWS.md:3 (the mode) | holds |
| research files' "How the quotes are checked" sections | describe the gate's `QUOTED` check, no recipe; hold |
| planning/active/findings.md proof table | matches the code's messages |
| planning/active/task_plan.md:20-26, 74-84 | the plan, met |

Against the session's table: it misses research/coho_incubation.md:235, research/thermal_requirements.md:19-20 and
64-68, research/README.md:24 and 40, research/coho_overwintering.md:240-242, scripts/README.md:728-732, CLAUDE.md:216-219
and planning/backlog.md's two premise passages; each holds. No verdict in the table is wrong against its source.

Outside the three facts and the branch: `0280`'s header lines 66-67 (the full run's exit list) omit research quotes,
which exit 1 at line 836 since #198. Pre-existing and unchanged by this diff, so not counted as a finding.

A search of the branch's added lines for home paths, host names, credential files and private repository names
found nothing outside what the repository's instructions allow in `planning/`.

## Clean

No issues found. Candidate set: 46 places (23 for Fraser et al.'s window and row 1305, 12 for the filed works and
stores, 11 for `ONLY=research`), plus the CSV rows: the four additions rows, data rows 1027, 1036 and 1305, and the
ten relay rows of 595-648.

index, diff and changed files read from file
