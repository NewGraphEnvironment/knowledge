## Checklist read

- `index`: in full (all four files' headings and first sentences).
- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under `## Mechanisms` (table rows skipped), "Documentation Staleness",
  "Extracted PDF text carries corrupted glyphs" and "An assertion that matches an interpolated value".
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no full-text section read; no index line names a
  pattern a prose-only diff uses.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** `research/thermal_requirements.md:216-218` - splitting the old Weigert bullet dropped a
  statement. The old text (`786f5290`) told the reader to compare degree-days counted from WCT spawning **with the
  575-600 to emergence**. The new "WCT emergence in the field" bullet says when the count would start, but names
  neither 575-600 nor the hatchery, and says nothing about comparing the two. Its "the source does not say when the
  hatchery count starts" therefore has no antecedent inside the bullet. The bullet above only says Weigert's 693.5
  does **not** compare with 575-600. The number is still in the degree-day table (line 71), so nothing is false.
  Suggested wording: "A field count from spawning (5 °C daily mean and 7 °C daily maximum, Cope et al. 2016 via
  Thorley et al. 2022 p. 30) is what compares with the hatchery's 575–600 to emergence; the source does not say when
  the hatchery count starts."
  - **Rule:** none

## Enumeration: 33 items (11 changed sentences, 22 copies)

Measured with: the three files of the public Elk report repository and its logger workbook;
`data/literature_evidence.csv`; Thorley et al. 2022 through `pdftotext`; a scratch copy of the Zotero database with
its write-ahead log; the store manifest; link at `v0.112.2`; `git show 786f5290`.

### Changed sentences (11)

| # | sentence | verdict | measured |
|---|---|---|---|
| S1 | thermal: "Sources: ... 55 documents, built 2026-12-04" | holds | 64 items, 55 with a local PDF (standalone attachments not counted); 48 rows and 48 keys in members; additions 15 = 8 `#47` + 7 `#48`; manifest 55 documents, 2026-12-04. "Collection build (`0270`) ensures" matches the script's role |
| W1 | "Weigert Creek (693.5 °C-days)." | holds | reproduced: daily means rounded to 0.1, 2022-06-27 to 10-17, sum 693.5 |
| W2 | report gives this total for the logger's part of the growing season; season may have started before | holds | `0500-recomendations.Rmd` and `0400-results.Rmd` say both; the logger ran 06-24 to 11-12 (768.2 over the deployment) |
| W3 | "Beside 800 it reads as a lower bound on the season's total." | holds | the season's missing days can only add; weekly means stay above 4 °C through 10-16 and fall below it the next week, so a Coleman & Fausch end date adds days rather than removing them |
| W4 | not a count from spawning, so no comparison with 575-600 | holds | the sum starts at a calendar date in the script, not at a spawning trigger |
| E1 | "WCT emergence in the field." | holds | label |
| E2 | count would start at spawning (5 / 7 °C, Cope via Thorley p. 30); hatchery start not stated | **fails** (finding 1) | both facts hold (p. 30 text; rows 523-525); the comparison value is missing |
| E3 | size form more direct; 30-35 mm TL (28-33 FL), Colorado value applied to WCT by the Elk reports | holds | rows 1103, 1109, 1110, 1114 |
| C1 | chinook: "measured on the frozen v2 build, not rerun on the published evidence" | holds | `data/ch_mad_use.csv` and `0295` last changed 2026-10-17 (#35) |
| C2 | link's bounds, in the named section, are as of link 0.112.2 (2026-12-17) | holds | tag commit dated 2026-12-17; `default` CH rear MAD 0.5-100; `default_tuned` 0.75, 0.09, 3 m³/s within 1,000 m; the section heading matches |
| C3 | tuned rule is in `default_tuned`, not `default` | holds | same two threshold tables |

### Copies (22)

| # | where | fact | verdict |
|---|---|---|---|
| K1 | `stream_temperature.md:153-154` | 693.5, "a logger total", compared in the thermal file | holds (loose: a total from logger data, not the deployment's whole total) |
| K2 | `stream_temperature.md:158` | WCT emergence 575-600 | holds |
| K3 | `stream_temperature.md:159-160` | 800-900 is a greenback and Colorado River cutthroat value | holds |
| K4 | `stream_temperature.md:162-164` | 64 items, 55 with a PDF | holds |
| K5 | `stream_temperature.md:164-165` | members lists 48 the build ensured; 15 added | holds |
| K6 | `stream_temperature.md:165-166` | store built 2026-12-04, 55 documents, 12,491 chunks | holds |
| K7 | thermal Status, line 28 | 30-35 mm TL applied to WCT by the BC reports | holds |
| K8 | thermal line 71 | WCT 575-600, hatchery-reared, start not stated | holds (row 523) |
| K9 | thermal line 48 | `to_emergence` is "from fertilization" | holds as the metric's definition; sits uneasily with "start not stated" for the WCT row, unchanged from `786f5290` |
| K10 | thermal lines 95-102 | any WCT GSDD threshold is a transfer from Colorado | holds |
| K11 | thermal first-winter table | CRCT TL, FL and WCT-applied rows | holds |
| K12 | thermal line 51 | 30-35 mm TL is 28-33 mm FL | holds (row 1109) |
| K13 | thermal GSDD bullet | 800 is the cutthroat value; BC precedent for WCT | holds (rows 557, 1109, 1114, 1116) |
| K14 | chinook "Produced by" | `0295` not run on the rewritten `0294`'s output | holds (consistent with C1) |
| K15 | chinook line 76 | `0294`'s walk of the v2 build | holds |
| K16 | chinook line 159 | bounds as of link 0.112.2 (2026-12-17) | holds |
| K17 | chinook `default` bullet | MAD 0.5 to 100 | holds |
| K18 | chinook `default_tuned` bullet | 0.75, 9 %, 3 m³/s within 1,000 m | holds |
| K19 | chinook line 167 | "Against the v2 measurement" | holds |
| K20 | chinook "#54 tuned a rule of this form" | published one is on the tuning page | holds (run id is on the page) |
| K21 | chinook line 181 | 2 CH of 150 mm or longer in the whole export | holds (says its own population, so C1 does not stretch to it; `fish.rds`: 2 of 5,519 CH with a length above 0) |
| K22 | `research/README.md` chinook row | frozen v2 build; link 0.112.2 | holds |

### Nothing else lost from the old text

The other removals from the old Weigert bullet are replaced or still carried: "compute GSDD on the window before
comparing with 800" by the lower-bound reading; the Thorley and Coleman & Fausch citation advice by the table's species
and source columns.

## Public-repository check

Nothing added by `fb75a2d1..HEAD` carries a host, home path, client identifier or private-repository reference
(pattern search over the added lines; `data-raw/public_sweep.py tree` reports no hits).

## Noted, outside this set

`research/stream_temperature.md:172-173` still calls link#21 open. It was true on that file's `Verified` date
(2026-12-07), and no sentence in this diff states it.
