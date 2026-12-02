# Code-check round 2: #317 branch (sample-site gradient check)

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check.md`: the prose of `## Mechanisms` read for "A guard that fails toward pass", "A fixture that cannot
  reach the failure mode", "A proxy is not the property", "Verification that reads its own output", "A guard's
  scope, escape hatches, and remedies" (partly) and "Zero-length, empty, and unset are three different things";
  the other eight Mechanisms H3s not read in full.
- `code-check-r.md`: "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "Postgres row
  order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it";
  the remaining headings not read (index only).
- `code-check-spatial.md`: "The BC WFS caps an un-paged `GetFeature` at 10,000 features and still answers HTTP 200",
  "bcdata returns a column whose values are all missing as character, not numeric", "FWA `upstream_route_measure`
  misses the next segment's start"; the remaining headings not read (index only).
- `code-check-shell.md`: index only (no shell in the diff).

Provenance checked: the log's first line names `4ee027b` with no uncommitted changes; `2b9a6c5` touches only
`research/` and the log, so the committed script and `R/` are what wrote it. Every number in the new prose
(`field_gradient.md`, the README row, the `fdis_export.md` line) was checked against the log and matches it. A
read-only probe on the ignored local files (`data/sample_site_gradient/20261202_layer.rds`,
`data/fdis/build/sites.rds`, the per-site CSV) reproduced the log's 53,546 kept sites, 17,551 matched and 5,216
same-date-near counts, so the numbers below are on the same population. Planning files: no private text found.

## Findings

- **[severity: fragile]** `research/field_gradient.md` (Caveats, "The FDIS match is by place within 100 m, and it
  leaks"), the log line "Of the layer's dated sites not matched: 5216 ... (likely the same survey under coordinates
  further apart)" written by `data-raw/sample_site_gradient_check.R` (the `say()` after `near_m`), and the comment
  above `near_m <- 1000` ("is likely the same survey") — the round-1 fix calls every site with a same-date FDIS visit
  100 m to 1 km away "likely the same survey", but the measured gradient agreement says most of them are not. Of the
  5,216, 1,763 (34 %) carry the nearest such visit's gradient within 0.5 points (4,552 main: 1,463, 32 %). The two
  reference rates, measured on the same files: sites matched at 100 m (`in_fdis`) agree within 0.5 points at 75 %
  (16,823 pairs), and dated unmatched sites whose nearest same-date FDIS visit lies 1 to 3 km away (3,188, different
  surveys by the same crews on the same day) agree at 16 % (500). A 34 % rate between those mixes to roughly 30 %
  same survey, so most of the 4,552 look like the same crew's other sites that day, not one survey under two
  coordinates. The caveat's conclusion (main without them ranks at 0.672, so the answer does not rest on them) holds
  either way; the "likely the same survey" characterisation, applied to the whole count, is unsupported and
  overstates the leak. Say instead that up to that many may be, and that the gradient twins (1,763) are the likelier
  ones. (Also a narrower point: `fdis_near_twin` tests only the nearest same-date visit; testing any same-date visit
  within 1 km gives 1,949, not 1,763.)
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** `research/field_gradient.md` ("The answer", "Two crews' readings near one place on
  different dates agree with each other less well than the model agrees with the crews: 571 sites ... (a median one
  year apart) rank-correlate at 0.626"), and the script's comment above `nearest_other()` ("Two crews' readings at one
  place, years apart") and the log block title ("two crews' readings") — the pair set is not what the sentence says.
  Probe on the same 571 pairs: 126 (22 %) are 7 days apart or less, 88 of them within a day, which is the same
  inventory's crew on consecutive days rather than two crews; the median is 1.01 years only because the gaps are
  bimodal. And the comparison with the model rests on those short-gap pairs: on the 288 pairs more than a year apart
  the rank correlation is 0.667, level with the model's 0.668 on main (and the two are on different populations: the
  pairs are every kept layer site, not the stream branch). So "less well than the model agrees with the crews" is not
  supported for two crews' readings years apart; on that population they agree about as well as the model does.
  - **Rule:** code-check.md "A proxy is not the property"

index, diff and changed files read from file
