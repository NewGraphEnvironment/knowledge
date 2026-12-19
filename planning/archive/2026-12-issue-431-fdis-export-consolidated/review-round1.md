## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), which includes "A guard's scope, escape hatches, and remedies" in full. The "Rules that stand alone", "Security" and "Spreadsheets and PDFs" headings were not read.
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`", "A failed `git fetch` leaves the comparison you make next reading stale refs" and "`gh` CLI" (commands quoted in progress.md). The rest not read; the diff holds no code.
- code-check-r.md: no headings read; the diff holds no R code.
- code-check-spatial.md: no headings read; the diff holds no spatial code.
- index, diff and changed files read from file.

## Findings

- **[severity: bug]** research/fdis_export.md:92-93 — Two qualifiers that define which set a number counts are gone. The original read "Count rows **within one class** agree" and "51 of 54 measured **with a single-year age** are age 0". The text now reads "Count rows agree" and "51 of 54 measured are age 0". The second now says 54 chinook were measured. In fact `scripts/logs/fdis/20261204_fdis_age_size_check.txt` shows 4,697 measured chinook, of which 54 have a single-year age. The first now covers all count rows, while 2,123 comes only from rows with both length bounds in one class (rows spanning classes, 1,682 for char, are excluded).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/fdis_export.md:307-308 — A caveat about reading the tracked table was deleted: "a blank `n_caught` is now either a presence with no count or a unit whose every fish was seen, told apart by `n_seen` (or, **for the one observation row with no total, by its method**)". The exception still holds: `data/fiss_site_species.csv` has one visual-observation unit (report 42639) with both `n_caught` and `n_seen` blank. The pointer now sends the reader to the `scripts/0250` header, which says `n_caught` is "blank where every fish was seen" and `n_seen` is the fish seen. Following it, that unit reads as a presence with no count, when it was only seen. Only an internal comment on `.knw_fiss_seen()` in `R/fiss_nfc.R` mentions that `n_seen` is NA for such a row, and it does not say how the unit reads in the table.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/fdis_export.md:297-298 — The pointer "(#386; `R/fiss_nfc.R`)" is attached to "summing seconds and area over passes and keeping the longest length". `R/fiss_nfc.R` mentions neither area summing nor #386; its doc covers seconds and length only, because the site tables carry no area column. Both are stated in `R/fiss_visits.R` (the `knw_fiss_visits()` doc and the `.knw_fiss_pass_effort()` comment). A reader following the pointer does not find the area rule.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/fdis_export.md:72-73 — The list of how codes read, "(years, ranges, sets, bounds, life stages, unknowns)", drops "an unreadable scale", which the original listed. It reads as the full set of readings, but `data/fdis_age_codes.csv` has `age_status = unreadable` on 7 of the 126 codes, a category separate from unknown.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/fdis_export.md:261-262 — "which this check cannot separate" lost its object; the original was "this check cannot separate **the two**". The sentence now reads as if the difference in flip rates is what link's cutting would produce, with nothing named that it cannot be separated from. The point that a real difference and the segment-cutting artifact cannot be told apart is no longer stated.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/fdis_export.md:227-228 — The 2026-09-26 table's unit was "**site visits** by measured site gradient". The words "site visits" were removed, so the column headed "sites" (1,359; 6,879; 340) and "3,637 `MODELLED` sites" now read as distinct sites. This file keeps "site" and "site visit" apart, and its own definition of a site visit is at line 42.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
