## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows skipped) and "Documentation Staleness". 24 headings not read.
- `code-check-spatial.md`: "A name is not a key: `GNIS_NAME` matches features all over BC", "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow is not edge type 1000 alone", "FWA lookup area follows watershed codes, so side channels get the river's", "A relation between FWA watershed codes is not a place". 98 not read.
- `code-check-shell.md`: "`curl -o` without `-L` saves the redirect page as the download", "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's". 77 not read.
- `code-check-r.md`: no section read (the diff's only R is the two proof snippets in `findings.md`). 142 not read.
- index, diff and changed files read from file

## Mechanism

Each sentence was compressed from a source's headline figure or statement, and was then checked by finding that figure (one line reference per claim), not by reading the whole passage around it. What falls out is what kind of statistic it is (median, held out, partly in sample, annual), the exceptions attached to a rule (pooled zones, off-line segments) and the spread beside a middle value. A claim table of this shape cannot see it: the cited line holds the number and not the limit.

## How far I enumerated

158 sentences of `research/modelled_discharge.md` (counted by script: prose and bullets; headings, code and the gauge table excluded), plus the gauge table's rows and the `research/README.md` row. I took them in line order and asked of each: what statistic and population the source gives, what exceptions or limits the source attaches, and whether a universal or exclusive word holds.

Not checked against a source: the dated PCIC API reads, the Houston table's values, the February 2026 update quote, what the probe record says the commands returned, and the local fwapg line counts. Those the header dates as not re-run, or they need a database.

## Findings

- **[severity: bug]** research/modelled_discharge.md:68-69: "The balance is within 5 % by month except April (+8 %) and May (+6 %)."
  - These are **median** signed errors over the 283 shared gauges (`gauge_monthly_compare_20260717.txt`, "median error by month", row "balance, shared"). The sentence drops "median". The previous version had it.
  - It also drops the spread the source attaches. wet's `segment-discharge.Rmd` ("Spread, the balance") says the median is within ±10 % in every month, "but in no month are half of the gauges within ±20 %". The report's own row "within +-20 %, balance" reads 34 to 50 %.
  - A reader would take balance monthly flow at a creek to be good to about 5 %. At most gauges it is more than 20 % off in a given month.
  - Written by a review-round fix (d0c355d0, 27837431): no.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/modelled_discharge.md:37-38: the balance's annual flow is described as "with an adjustment by hydrologic zone, blended across zone lines".
  - Zones with fewer than 8 calibration gauges get **no** adjustment: zones 02, 04, 05, 06, 09, 11, 12, 16 and 17 (`water_balance_method.md`, "Pooled zones", and the section 0 line "Zones with fewer than 8 dominant gauges are pooled and get no adjustment").
  - Zone 17 is one of the dry-interior zones the same file names as where the balance is weak (line 64). A reader there would believe the value had been corrected against local gauges.
  - Written by a review-round fix: no.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/modelled_discharge.md:16-17: the opening answer, "At wet's 315 calibration gauges its annual flow is off by 23 % on average (14 % at the median)."
  - `pick` is mostly routed flow, and routed scores "may be partly in sample" while the balance's are held out (lines 60-62; `pcic_routed_compare_20260717.txt`, "Not like for like"). The opening gives the combined score with no limit, so a reader who stops there takes 23 % as the error to expect at an ungauged segment.
  - This is the earlier round's finding about the routed comparison, reaching the opening.
  - Written by a review-round fix: no. The sentence is from c8c28e5e; d0c355d0 only re-wrapped its line.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/modelled_discharge.md:209-210: "the CMIP6 runs' 1981–2010 flow is close to PNWNAmet's except in the Fraser."
  - The source compares **annual** flow only, as the median of 9 GCMs, summarised by its median over gauges (`pcic_channel_scale.md` line 17). "Annual" is gone, and the sentence sits in a section about a **monthly** gauge check. A reader could take CMIP6 monthly or low flows outside the Fraser to match PNWNAmet's.
  - The claim table's row for this sentence cites `pcic_channel_scale` 48-55, which holds change signals and water temperature, not this comparison.
  - Written by a review-round fix: no.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Private text

I searched the diff's added lines, the planning files and the branch's commit messages for home and temporary paths, shell rc and env files, database connection settings, local addresses and ports, machine labels, tunnel tools, credential words and private repository names. None found.
