## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows skipped), plus "Documentation Staleness", "A link to a repo-hosted artifact must be tracked, not merely present", "Extracted PDF text carries corrupted glyphs". The other H3s under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" were not read.
- `code-check-spatial.md`: "A name is not a key: `GNIS_NAME` matches features all over BC", "A Freshwater Atlas main stem's downstream end lies on the receiving river's centreline"; the other 99 headings not read (the diff is prose only).
- `code-check-r.md`: no section read (136 headings; the diff has no R code, shell or SQL).
- `code-check-shell.md`: no section read (77 headings; same reason).

index, diff and changed files read from file

Not run: `0280` (manual `pdftotext` check instead: the passages quoted in `thermal_requirements.md` that the diff added are verbatim in their PDFs).

## Findings

- **[severity: bug]** `research/thermal_requirements.md:23` — "Two papers in the collection are not read into the table: McMahon et al. 2007 ... and Mayer et al. 2024" is false.
  - A copy of `zotero.sqlite` against `data/literature_evidence.csv` shows many more items in `Fisheries/temperature` that hold a PDF and have no row under their citation key: `brett1971EnergeticResponses`, `chezik_etal2014Fishgrowth` (a degree-day paper), `cope2020UpperFording`, `gilbert_etal2022Subhourlywater`, `iacarella_weller2024Predictingfavourable`, `weller_etal2024Streamthermalscape`, `isaak_etal2017NorWeSTSummer`, `hill_etal2024Spatialstream`, `hill_etal2025Spatialstream` (quoted in this very file), `manhard_etal2018Estimatingfreshwater` and `hartman_etal1987SayingThat` (both added by #48; its findings say "No rows"). `martins_etal2022SpatialEcology` has only channel-width rows.
  - Some were screened and yielded nothing (the #38 `draft-ps-notes.md`, #48 `findings.md`). That is not what the sentence says. It tells a reader that every other paper in the collection contributed to the table, which overstates how complete the "no source found" verdict is. If the meaning is "not yet read", say that, and say the others were read or searched and gave no row.
  - The same paragraph, line 21, still says "McMahon et al. 2007 has none" (no PDF, present tense), which the new sentence contradicts ("whose PDF was attached after #38").
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a universal or count claim not enumerated)

- **[severity: security]** `planning/active/progress.md:13` and `:17` (the Resume block) — home-relative local paths in a tracked file of a public repo.
  - `CLAUDE.md` says `planning/` carries no home paths from 2026-10-16. `data-raw/public_sweep.py` scans `planning/active/` with its `local_path` pattern, which matches these lines, and archiving moves them into `planning/archive/`, which the sweep no longer reads.
  - **Rule:** none

- **[severity: security]** `planning/active/progress.md:89`, `task_plan.md:28` and `:53`, `findings.md:19` — references to a private repository by name, one with a commit SHA (`gh repo view` reads it PRIVATE).
  - The public-repo rule asks for the dependency to be described in words.
  - **Rule:** none

- **[severity: bug]** `research/chinook_stream_size.md:198-199` — "the sourced breaks: link's 0.28 and 100, Woll's 0.5" is now stale and contradicts the section the diff rewrote.
  - The same file (lines 159-164) says link's `default` floor is 0.5 since link 0.107.0, taken from Woll in place of Rebellato's 0.28. link v0.112.2's thresholds CSV confirms CH `rear_mad_min` 0.5.
  - 0.28 was link's floor when #52 ran; it is now Rebellato et al.'s value (data row 118), not link's.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** `research/thermal_requirements.md:219` — "For BT rearing the upper limits are 11 °C MWAT (BC) and 11 °C August mean (Isaak)" lost its qualifier.
  - The old text said these two "are the BC and regional criteria".
  - As written they are the only upper limits, yet the file's own "Temperature limits" table gives BT rearing 20.9 °C (Selong UILT), and data rows 547 and 674 are BT rearing maxima of 15 and 14 °C.
  - **Rule:** none

- **[severity: fragile]** `research/thermal_requirements.md:110` — "proposed; a possible index for fisheries managers if the threshold 'can be validated and generalized among streams'" misstates what the index is.
  - Coleman & Fausch p. 1241: "If the 30- to 35-mm TL minimum size threshold we propose can be validated and generalized among streams, the abundance of age-0 fish reaching this threshold by the end of the growing season might be a useful index of recruitment".
  - The index is the abundance of fish reaching the size, not the threshold. The row reads as the latter.
  - **Rule:** none

- **[severity: fragile]** `research/thermal_requirements.md:13-14` — "67 items, 55 with a PDF" mixes two bases.
  - The 67 include three standalone attachments (no parent item), two of them PDFs. The 55 counts only parent items with a PDF child.
  - So it is 55 of 64 items, or 57 of 67 entries holding or being a PDF.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** `research/chinook_stream_size.md:30-31` — "Here it ran in 106 WSGs".
  - 106 is the range 0294 kept (the ledger's `population_wsgs`). The published v2 table (21,325 visits) holds visits in 103 watershed groups, and 102 are analysed.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** `research/chinook_stream_size.md:31` — "A seasonal version needs life-stage timing (#42)".
  - `research/chinook_window_flow.md` (#226, cited in this file's Limits) ran a seasonal-flow version of the chinook rearing question on a fixed province-wide 08-01 to 09-30 window, with no timing table.
  - The sentence about which groups hold chinook windows is correct; "needs" is not.
  - **Rule:** none

- **[severity: fragile]** `research/thermal_requirements.md:5-6` — "NewGraphEnvironment/link#21 (... its degree-day work moved to #51, open)".
  - A bare `#51` right after `link#21` reads as link#51, which exists and is closed with another subject. link#21's closing comment names `knowledge#51`.
  - **Rule:** none

Checked and matching: 296 of 1,304 rows and the stated row ranges, against `fda8d704d`; the 20261215 log (296 thermal rows pass); 48 members, 15 additions, store of 55 documents; data rows 118, 119, 412; link v0.112.2 `default` and `default_tuned` CH values; v2 counts (19,085/978/102, 428/136, 702, 142/82, 32 = 11+8+13, Bridge 36 of 71 below Terzaghi); 2 of 5,525 measured CH; wet v0.13.3 `wet_temp_gsdd()`.
