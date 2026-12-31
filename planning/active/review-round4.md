## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows skipped) and "Documentation Staleness". 24 headings not read.
- `code-check-spatial.md`: "A name is not a key: `GNIS_NAME` matches features all over BC", "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow is not edge type 1000 alone", "FWA lookup area follows watershed codes, so side channels get the river's", "A relation between FWA watershed codes is not a place". 98 not read.
- `code-check-shell.md`: "`curl -o` without `-L` saves the redirect page as the download", "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`", "`a && b || c` runs `c` when any step before the `||` fails". 75 not read.
- `code-check-r.md`: "A `data-raw/` script must load the source tree, not the installed package", "A URL handed to a reader goes through R's 60 s connection timeout", "A dot-prefixed column name can be swallowed by the verb's own formal" (the diff's only R is the two proof snippets in `findings.md`). 139 not read.
- index, diff and changed files read from file

## Findings

- **[severity: fragile]** research/modelled_discharge.md:207-209: "the climate models' 1981–2010 annual flow (median model and gauge) is within 3.3 % of observed flow of PNWNAmet's on the coast, Columbia and Peace, but 7 % below it in the Fraser."
  - 2.0, 3.3, 1.5 and 7.3 % are medians of the **signed** difference, so gauges above and below cancel. They are not how close a gauge is.
  - wet's report at `v0.17.3` (`data/checks/channel_scale_pilot_20260717.txt`, the rule 2 table) gives the median **absolute** difference, which is the statistic its rule was judged on: coast 2.6 %, Columbia 3.7 %, Peace 1.9 %, Fraser 8.2 %. So the median Columbia gauge is not within 3.3 %.
  - The spread is dropped too. The sentence in `pcic_channel_scale.md` that gives 7.3 % also says the Fraser's 90th percentile of the absolute difference is 36 % (coast 8 %, Columbia 12 %, Peace 9 % in the report).
  - A reader would treat CMIP6 annual flow at a Fraser stream as about 7 % low, and might correct for it, when 1 gauge in 10 differs from PNWNAmet's by more than 36 % of observed flow. Saying the median gauge differs by 2 to 4 % of observed flow on the coast, Columbia and Peace and 8 % in the Fraser (one in ten by over 36 %) holds.
  - Written or reworded by an earlier round's fix: **yes**, 74fca8e4 wrote the sentence in this form.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/modelled_discharge.md:88-89: "no single dry year can be read from it. fwapg builds routed days year by year for PCIC's sub-basins (fwapg#42), not per segment."
  - True of fwapg, but it stops short of what wet offers at `v0.17.3`, the release this reading is made against. `wet_routed_years()` is exported (`R/wet_routed_years.R`, `NAMESPACE`) and routes those published per-year sub-basin files to any segment, day by day, 1951–2012 by default, given fwapg's `pcic.segment_weights`. wet's `monthly_error.md` uses it for minimum flows.
  - A reader who wants a dry year's routed flow at an ungauged segment would conclude there is none per segment and either stop or write the routing again. Naming the function fixes it, with wet's limit beside it: its own tests found PCIC's per-year departures much weaker than gauge donors' (`NEWS.md`, #122: median held-out NSE 0.48 against 0.72).
  - Written or reworded by an earlier round's fix: **no** for this sentence (c8c28e5e; 7f01f666 added the issue number and 27837431 reworded the clause before it and re-wrapped it).
  - **Rule:** none

## Not checked

The dated PCIC API reads, the Houston table's model values, the February 2026 update quote, what the probe record says the commands returned, and the local fwapg line counts (compared only with the recount recorded in `findings.md`). No tests, research-file check or public sweep were run by this review.

## Private text

I searched the diff's added lines and the branch's commit messages for home and temporary paths, machine labels, local addresses and ports, database connection settings and local database names, credential words, private repository names and user names. None found.
