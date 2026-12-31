## Checklist read

- `code-check-python.md`: in full (11 headings).
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows skipped), "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it". 23 headings not read.
- `code-check-spatial.md`: "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow is not edge type 1000 alone", "FWA lookup area follows watershed codes, so side channels get the river's", "A relation between FWA watershed codes is not a place", "A name is not a key: `GNIS_NAME` matches features all over BC". 98 not read.
- `code-check-shell.md`: "`curl -o` without `-L` saves the redirect page as the download", "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's". 77 not read.
- `code-check-r.md`: no section read (the diff holds no R). 142 not read.
- index, diff and changed files read from file

## Findings

- **[severity: bug]** research/modelled_discharge.md:14-15 — "from PCIC's routed flow where it has one and from wet's water balance elsewhere" is false. `pick` takes the balance on 157,112 segments where routed has a value (those under the 0.2 cut), as lines 41-44 of the same file say (`segment_output_20260717.txt`). This is the "Use this" answer, so a reader who stops there believes `pick` equals routed wherever routed exists. It needs the exception: routed where it has one and is not under 0.2 of the balance's at the watershed outlet. The claim table row for 14-15 marks it "h".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/modelled_discharge.md:188-189 — "The model ran 2–3× high in the driest years: 1991 gauge 0.37 vs model 1.31; 1992 gauge 0.46 vs model 4.32." The sentence's own numbers give 3.5× (1.31 / 0.37) and 9.4× (4.32 / 0.46), so it understates the drought overestimate, which is what this section now stands for (lines 198-201). The wording is carried over from the previous version; the claim table files lines 167-192 as "d" (not re-run), but this needs only division.
  - **Rule:** none

- **[severity: fragile]** research/modelled_discharge.md:71-72 — "`wet_flow_window()` gives a window's mean from the monthly values, each day taking its month's mean." At `v0.17.3` it takes monthly means or daily means, and returns `basis` "monthly" or "daily" (`R/wet_flow_window.R`). The previous version qualified the sentence with `basis = "monthly"`, which the revision dropped, and this repo's `data-raw/segment_window_flow.R` calls it on daily values too. A reader would think it cannot read the published days.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/modelled_discharge.md:53-58 — routed is set beside the held-out balance (23.1 % against 27.6 %; 39.2 % against 40.4 %) without the source's own caveat under "Not like for like": PCIC calibrated at gauges it does not publish, so routed errors may be partly in sample, while the balance's are out of sample (`pcic_routed_compare_20260717.txt` lines 74-76). "The balance scored held out" does not tell a reader that the routed scores may not be, and this file is used to choose between the two.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/modelled_discharge.md:224-225 — "`services.pacificclimate.org` disallows `/data/` and `/hydromosaic`" lists less than the source: wet's `pcic_hydrology.md`, "Access and robots.txt", also names `/bbox-server` "and other map, tile and API paths". The probe record below opens with two `/bbox-server` requests and the portal is on `services.`, so a reader could take `/bbox-server` there as allowed. The following sentence (read wet's section first) limits the harm.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Not checked: the local database count of MAD lines (lines 135-137), and the dated PCIC API reads, Houston table values and February 2026 update quote, which the header marks as not re-run. Searched the added lines for home paths, host names and private repository names: none found.
