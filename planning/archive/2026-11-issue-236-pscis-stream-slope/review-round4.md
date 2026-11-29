# Code-check round 4 (#235)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: by heading. Read: "`on.exit()` at a script's top level never fires", "A `data-raw/` script must load
  the source tree, not the installed package", "Inside a dplyr verb, a column named like a local variable wins",
  "`summarise()` and `mutate()` evaluate in order, so a later argument sees the summarised column", "`system2(stdout =
  TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires", "Postgres row
  order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it",
  "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent", "`match()` treats NA as a
  matchable VALUE, so two unknowns join to each other", "A database driver's value is not a base R type — and it
  fails twice". About 125 headings not read.
- code-check-shell.md: by heading; none applies to this diff (no shell code changed). About 75 headings not read.
- code-check-spatial.md: by heading. Read: "FWA `upstream_route_measure` misses the next segment's start", "FWA main
  flow is not edge type 1000 alone". About 95 headings not read.
- code-check.md: the prose of every H3 under `## Mechanisms` (tables skipped); of the rest, "Documentation
  Staleness".

The round-3 script blocks compute what their titles say: `nz <- filter(sb, meas > 0)` (no NA `meas`, since `pl_slope`
passed `slope_keep()`); each "slope above 0: ..." block groups `nz` by the column its title names; `group_by(stratum =
k)` inside the `lapply` takes the function's argument, as no column of `sb` is named `k` (checked against the
per-crossing table's 73 columns); `flip_tbl(nz)` reruns the flips over the same keys, groups and access gate on the
non-zero subset; the FDIS `n2` block filters the same `nn` on `meas > 0`. The script at the logged commit 84a19d8
equals HEAD's. Every number in the rewritten answer, table, "What it shows", NEWS bullet, README row and fdis_export
pointer matches the log, with the exceptions below about what the numbers are labelled as.

## Findings

- **[severity: fragile]** research/field_gradient.md:35, :66-71 (also NEWS.md's bullet and research/README.md:37,
  "the zeros gather at bridges") — "bridges" labels PSCIS's crossing type `OBS`, an open-bottom structure, which
  covers open-bottom culverts and arches as well as bridges; "culverts" is `CBS`. The round-3 rewrite dropped the
  previous text's "Open-bottom structures", so every figure now filed under "bridges" (366 of 747 zeros, 49.0 %, rank
  r 0.07 and 0.68, "Why so many bridges carry a 0") names the set by its best-known member rather than by what was
  compared (log lines 357-367, 460, 610-620, 657-659: `crossing_type_code` OBS). Say "open-bottom structures (bridges
  and open-bottom culverts)" at first use, or name the code.
  - **Rule:** none (writing.md "State each claim by the code's definition" is the rule this breaks)

- **[severity: fragile]** research/field_gradient.md:66-71 — the heading "Zeros, not structures or stream size, move
  most strata" and its "agreement looks lower ... on larger streams (0.58 on orders 1 and 2, 0.31 on order 5)" and
  "order 5 lower (0.49 on 141)" read a within-stratum rank correlation as the stratum's agreement. Rank r inside a
  stratum falls with the spread of values in it, and the larger streams have a narrow modelled range: from the
  per-crossing table, the parent gradient's IQR on slopes above 0 is 0.023 on order 5 against 0.118 on order 1. By
  the absolute difference the order strata run the other way: median 1.2 points on order 5 against 3.9 on order 1
  over all crossings (log 267-281), 1.0 against 3.7 above 0 (log 554-568). So "lower agreement on larger streams",
  and the order-5 gap left after the zeros, hold for the rank statistic only, and the heading's "not ... stream size"
  is a verdict on that statistic. The other strata the bullet names (snap band, near a river) move the same way on
  both statistics, so only the order clause needs the label. This is round 3's mechanism one step on: the label
  "agreement" does not fix what was compared.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** research/field_gradient.md:34 — "That figure is set mostly by the 772 crossings recorded at
  0". What the log shows is that the 9,811 non-zero crossings rank at 0.685 and the 772 zeros pull the whole set down to
  0.581 (log 65, 466): the zeros lower the figure by about 0.10, they do not set most of it. Enumeration row A2 marks
  it "holds" on that same 0.581 → 0.685, which supports "lowered mostly by", not "set mostly by".
  - **Rule:** none

- **[severity: fragile]** planning/active/claims-enumeration.md, second enumeration — row A4's verdict leans on a source
  it misreads: "the table gives the direct minimal placement too (0.683)". The write-up's table (field_gradient.md:43-49)
  has five rows and no direct-minimal row; 0.683 is only in the log (line 470). The enumeration also leaves out three
  rewritten claims in "What it shows": the heading "Zeros, not structures or stream size, move most strata" as a claim
  of its own (A12-A14 check its numbers, not the verdict; see the second finding), "on its own" in "Snap distance
  matters on its own" (it holds: the per-crossing table gives 0.724 to 0.558 across the bands on confirmed crossings
  alone, with confirmed share and stream order nearly flat across the bands), and bullet 1's "the minimal network is
  cut only at barriers and access gradients", a claim about link that no log line carries. So "Nothing in the second
  set sits above its source" was not reached by enumerating the whole set.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

index, diff and changed files read from file
