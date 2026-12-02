## Checklist read

- `code-check-python.md`: in full (nothing in this diff is Python).
- `code-check-r.md`, by heading: "`on.exit()` at a script's top level never fires", "A `data-raw/` script must load the source tree, not the installed package", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising...", "Inside a dplyr verb, a column named like a local variable wins", "Postgres row order is never fixed unless the query fixes it...", "`match()` treats NA as a matchable VALUE...", plus the index lines for readr CSV whitespace, `nzchar(NA)` and `paste()` with a zero-length argument. The other headings in the index (about 100) were not read in full.
- `code-check-spatial.md`, by heading: "bcdata returns a column whose values are all missing as character, not numeric", "The BC WFS caps an un-paged `GetFeature` at 10,000 features and still answers HTTP 200", "bcdata: `filter()` translates the calls inside it...", "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow is not edge type 1000 alone", "A name is not a key: `GNIS_NAME` matches features all over BC", "bcdata: an empty result raises AttributeError...". The other headings (about 105) were not read in full.
- `code-check-shell.md`: no heading applies (the only shell use is `system2("git", ...)`, which the R rule covers). None read in full.
- `code-check.md`: the prose of the H3s under `## Mechanisms`, from "A guard that fails toward pass" through "A wrapper's exit is not the work", with the table rows skipped; the last five Mechanisms H3s were read from the index only. No "Rules that stand alone" sections read in full.

Index, diff and changed files read from file.

## Findings

- **[fragile]** `data-raw/sample_site_gradient_check.R:67,206-229` (the same-survey test), and the claims built on it in `research/field_gradient.md` (the "Stream inventory sample sites" opening: "at the sites #121 did not see", "two thirds of them are not FDIS electrofishing visits"; the table row "sample sites not in FDIS"; "What this is not"), `research/fdis_export.md` (the new "site cards FDIS does not hold") and the `research/README.md` row ("24,216 dated sites that are not FDIS visits"). "Same date and within 100 m" stands in for "the same survey", and nobody measured how many it misses. I checked with read-only R on the ignored saved read (`data/sample_site_gradient/20261202_layer.rds`), `data/fdis/build/sites.rds` and the ignored per-site CSV. No database, and the script was not run. The check reproduces the log's 17,551 at 100 m. Of the 24,216 main sites, 4,552 have an FDIS-export visit on the same date 100 to 1,000 m away, and every such site in the layer is an "FDIS Database" row. 1,463 of those 4,552 carry the export visit's gradient to within 0.5 points. At 1 to 5 km the rate is 14 % (546 of 3,841), which predicts about 650. That leaves several hundred main sites, plausibly 800 or more, that look like #121's own visits whose coordinates differ by more than 100 m. That fits the findings' GIS-to-field offsets (p90 174 m). Nearby sites on one stream can share a gradient by chance, so this is an estimate, not a count. The numbers in the log hold under the code's own definition. The prose overstates it, though: the main population is "not matched to an FDIS visit by date within 100 m", not "sites #121 did not see". Either restate it that way and add a caveat with the measured leak, or measure the leak (same date within 1 km plus the same gradient, say) and remove it before the claim is made.
  - **Rule:** code-check.md "A proxy is not the property"

- **[bug]** (a claim the log contradicts) `research/fdis_export.md`, new sentence "reads the site cards FDIS does not hold", and `research/field_gradient.md`, table row "sample sites not in FDIS, published gradient". The committed log's block "main, by source database" (log lines 410-416) puts 13,385 of the 24,216 main sites in the layer's own `FDIS Database` source. The main population is sites not matched to the FDIS electrofishing export. It is not sites outside FDIS. The opening paragraph says "not FDIS electrofishing visits", which is right. The table label and the fdis_export.md line drop the qualifier and say something the log contradicts.
  - **Rule:** none

No other issues. Points checked and found consistent:
- Every number in the new field_gradient.md section, the README row and the fdis_export.md line matches the committed log.
- The script has not changed since the commit the log names (`de4880b`).
- `knw_fdis_place()`, `knw_link_place()`, `knw_parent_read()`, `knw_link_walks()`, `knw_gradient_agree()` and `knw_gradient_flips()` are each called as their contracts say. That includes the flags partitioning the drops (278 + 789 + 1,036 = 2,068 layer + 35 workbook), keys joined by numeric `id_segment`, and walk results joined back on the exact start doubles.
- `sites.rds` holds no undated visit, so "within 100 m of an FDIS visit on another date" means what it says.
- No host, path, credential or client identifier appears in the script, log, research prose or planning files.

planning/active/review-round1.md
