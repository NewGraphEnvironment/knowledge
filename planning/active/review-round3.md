## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), "Documentation Staleness" and "An
  assertion that matches an interpolated value cannot see the claim around it"; the other headings under "Rules that
  stand alone", Security and "Spreadsheets and PDFs" were not read beyond the index.
- code-check-r.md (by heading): "Tests that silently do not run", "`paste()` with a zero-length argument returns length
  ONE, not zero", "`$` on a list partial-matches", "Under `R CMD check`, tests run from a temp dir"; the rest not read.
- code-check-shell.md, code-check-spatial.md: no heading read (the diff changes no shell or spatial code).
- index, diff and changed files read from file (the changed files where they bear on a claim; not every one end to end).

## What was verified

- link: `default`'s BT rearing gradient is 0.1049 at v0.55.0 and v0.78.1 (`default_tuned` 0.1349 at both) and 0.1349 at
  v0.128.0 (`default_tuned` 0.1049). The 95th percentile (0.131 to 0.1349; 3,988 and 2,443 records), the eight held-out
  groups, 0.60, 0.71, 8 of about 25, 0.49, 0.40 and "no recorded source" for 0.1049 match link's three research files at
  v0.128.0.
- Repick figures (picks, distances, SEs, 1.96 SE picks, both readings, the 15 % history) match the 20270101 and
  20261228 CSVs.
- `test-baselines-register.R` (with `LINK_REPO`): 55 passed, 0 failed, 0 errors, 0 skips. `test-tuning-report.R`: 230
  passed, 0 failed, 0 errors, 0 skips.
- `public_sweep.py tree` and `commits`: no hits in this repo's own text.

## Mechanism behind rounds 1 and 2

The branch treated the change as "a proposal replaced by an adopted value", and checked against the proposal and the
issue's account of it. What changed is the referent "link's `default`": its value, where that value came from, and what
differs from it.

- Round 1: the account of the basis came from the issue body, and the text agreed with it. link's own record of the
  value, which is where its data origin is written, was not the thing it was checked against.
- Round 2: the sweep searched the proposal's tokens (`0.15`, `15 %`, the proposal's number, "propose"). A sentence
  carrying only the old default (10.49, "link's default") could not match.

The enumeration that closes it is every tracked statement of link's BT rearing gradient (10.49, 0.1049, 10.5 %, 13.49,
0.1349, "link's default / limit / tuned variant") and of where 13.49 came from. Searched outside `planning/`,
`scripts/logs/`, `data/`, past `NEWS.md` entries and the bibliographies.

## Reach

Origin and basis of 13.49 %:

| place | verdict |
|---|---|
| `inst/method/baselines.csv`, BT gradient note | right |
| `R/baselines_register.R` header; the standing definition in `research/habitat_literature.md`; `CLAUDE.md` register sentence | right |
| `research/habitat_literature.md`: table cell, percentile paragraph, "What it shows", "Proposed, and what was adopted", "What this is not" | right |
| `NEWS.md` development bullet; block `left_open` and the generated page | right |
| `research/baseline_anchoring.md`, "A start resting on professional judgement" | right (says "resting on", not "only on") |
| `research/README.md`, the two rows | right |

link's `default` value:

| place | verdict |
|---|---|
| `research/habitat_literature.md` "What link holds"; `research/baseline_anchoring.md` bull trout section | right. Its "link's 10.49 %" names the old start, in a section that dates the change |
| `research/field_gradient.md`, "Terms" | right |
| `research/field_gradient.md`, the "10.49 %" rows further down | right: the published tuned limit, still 10.49 % |
| `research/habitat_weights.md`, the sentence naming the 0.55.0 build; its later class tables | right (frozen build, named in the header) |
| `research/habitat_thresholds_tuned.md` and `research/minimal_network_tuning.md`, "keeps `default`'s limit" | right: run records that name link 0.78.1 |
| `research/tuning/` block `walk`, `prior`, `not`; the page and its "Where link's values appear" line; `tuning/README.md` | right |
| the page's fixed status line, "nothing on this page is applied in link" | unchanged generator text about the tuned rule; the register table already listed values link applies |
| `research/fdis_export.md` first-read table; `scripts/0240` thresholds table | right: dated "then", and labelled bcfishpass values |
| `scripts/0291` and `0292` header comments (`default`, gradient <= 0.1049) | undated, but they describe the frozen build those scripts read |
| `vignettes/tuning-outcomes.Rmd`, "the tuning keeps `link`'s slope limit" | true as dated: the table above it is at link 0.78.1. Its paragraph on later changes to `default` names only 0.107.0's, so it does not mention that 0.128.0 moved this limit. Nothing in it is false; whether to add that is a choice |
| `vignettes/tuning-method.Rmd`, the 0.107.0 sentence | right: about the one tuned value link adopted |
| test fixtures using 0.1049 and 0.1349 | made-up inputs, no claim |

## Clean

No issues found.
