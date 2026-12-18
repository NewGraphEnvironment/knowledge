## Checklist read

- `index`: in full (the headings and first sentences of all the checklist files).
- `code-check-python.md`: in full.
- `code-check.md`: the prose of the 14 H3 under `## Mechanisms` (table rows and evidence blocks dropped) and
  "Documentation Staleness".
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no full-text section read; their index lines name
  nothing a one-bullet prose change touches.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** `research/thermal_requirements.md:216-218` - the restored comparison lost two qualifiers of
  the old Weigert bullet (`786f5290`). (a) "onset": the old text ended "counting from **spawning onset** is the nearest
  field equivalent". The new sentence says "counted from spawning (5 °C daily mean and 7 °C daily maximum ...)". Those
  temperatures are where spawning activity **started** (Thorley et al. 2022 p. 30; data rows 524-525, both noted "Onset
  of spawning"). Without the word, they read as the temperatures of spawning, beside line 165's "WCT spawning,
  incubation 6-10 °C", and a reader is not told to start the count at onset. (b) The hedge: "is the **nearest field
  equivalent**" became "**are what compare** with the hatchery's 575-600", a flat equivalence that the next clause (the
  hatchery start is not stated) cannot support. Suggested: "Degree-days counted from spawning onset (5 °C daily mean and
  7 °C daily maximum, Cope et al. 2016 via Thorley et al. 2022 p. 30) are the nearest field equivalent to set beside the
  hatchery's 575–600 to emergence; the source does not say when the hatchery count starts."
  - **Rule:** none

## Enumeration: 15 statements (3 in the bullet, 12 elsewhere in the file)

Line numbers are of `research/thermal_requirements.md` at HEAD. "PDF" is Thorley et al. 2022, printed p. 30.

| # | line | statement | verdict | checked against |
|---|---|---|---|---|
| 1 | 216 | "WCT emergence in the field." | holds | label |
| 2 | 216-218 | degree-days from spawning (5 / 7 °C) are what compare with the hatchery's 575–600; hatchery start not stated | **fails** (finding) | the temperatures, 575–600 and the silence on the start all hold (rows 523-525, PDF); "onset" and "nearest" are lost |
| 3 | 218-219 | size form is the more direct test; 30–35 mm TL (28–33 mm FL) at onset of winter, a Colorado value applied to WCT | holds | rows 1103, 1109, 1110; PDF |
| 4 | 27-28 | the BC reports apply the 30–35 mm TL cutthroat threshold to WCT | holds | rows 1109, 1110 |
| 5 | 51-52 | 30–35 mm TL is 28–33 mm FL (Thorley & Branton 2022 p. 3) | holds | row 1109 |
| 6 | 71 | WCT to emergence 575–600, hatchery pers. comm., base and start not stated | holds | row 523; PDF |
| 7 | 80 | WCT is not in the list of species with no degree-days to emergence | holds | row 523 |
| 8 | 94-95 | Thorley et al. 2022 reads age-0 fish under 30 mm as poor overwinter survival, citing Coleman & Fausch | holds | row 1110; PDF (cites Sogard 1997 as well) |
| 9 | 113 | 28–33 mm FL, the report's conversion | holds | row 1109 |
| 10 | 114 | 30 mm, applied to WCT fry, with its quote | holds | row 1110; PDF |
| 11 | 165 | WCT spawning, incubation 6–10 °C, `unstated`, DFO 2019 Table 2 | holds | data rows 511-512 |
| 12 | 212 | "Weigert Creek (693.5 °C-days)." | holds | `0500-recomendations.Rmd`, `0400-results.Rmd` |
| 13 | 212-214 | the report gives the total for the logger's part of the growing season and says the season may have started earlier | holds | `0500-recomendations.Rmd` |
| 14 | 214 | beside 800, a lower bound on the season's total | holds | same (days can only add; the report's own extended figure is higher) |
| 15 | 214-215 | not a count from spawning, so no comparison with 575–600 | holds | same: the total is of logger data, not from a spawning date |

## Against the old Weigert bullet

Apart from the finding:

- "Compute GSDD on the Coleman & Fausch window before comparing it with 800" is replaced by the lower-bound reading
  (line 214); line 206 still names the window `gsdd::gsdd()` computes.
- "Cite Thorley et al. 2022 for WCT emergence, and Coleman & Fausch only for the cutthroat transfer" is no longer said as
  an instruction. The degree-day table carries it through its species and source columns (lines 71, 74).

## Public repository

The added lines carry no host, home path, client identifier or private-repository reference.

## Noted, outside this change

Line 48 defines `to_emergence` as counted "from fertilization", while line 71 says the WCT row's start is not stated.
Line 48 reads the same at `786f5290`.
