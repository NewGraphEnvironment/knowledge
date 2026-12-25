# Findings — Tune the habitat definitions and review them on a map (#301)

## Issue context

#301 is the habitat-map umbrella (`track:habitat-map`): publish the tuned definitions for review on a map for a few
target watershed groups, review, then release. Its full body is `gh issue view 301`; this file does not copy it,
because the body names other repositories' issues, which these notes leave out. Read at plan time (2026-12-24): the
Members table, "To file when reached", "Decided (2026-11-29)" and an answer of 2026-12-22 (link's PMTiles member closed
on what it delivered).

## Member states, 2026-12-24

- #219 closed 2026-12-24 by PR #514 (merged the same minute). The Members row still says "closes with PR #514".
- #302 open; waits on link's target-group tuned build.
- #303 open; waits on link's province-wide `default_parent` build.
- link's target-group tuned build issue: open, no PR; its body says it waits only on the target groups being chosen
  with knowledge. Its proposals: the bundle choice, the full and minimal builds for the target groups at one link
  commit with their downstream groups and `streams_parent`, and the habitat export.
- link's habitat GeoParquet issue: open, waits on #302. link's province-wide `default_parent` build: open.

## Candidate groups

Read from tracked tables at `e2bcf154`: `data/thresholds_groups.csv` (groups each tuned rule was scored on; 140
groups, at most four rules a group) and `data/compare/<key>_compare.csv`, structure `door` (the only structure in
the published tables), default and tuned km on link's minimal network. These km rank groups; they are not the
parent-gradient build the review will draw.

```r
x <- read.csv("data/thresholds_groups.csv")
f <- list.files("data/compare", "^[A-Z]+_(rear|spawn)_compare\\.csv$", full.names = TRUE)
cmp <- do.call(rbind, lapply(f, function(p) { d <- read.csv(p); d[d$structure == "door",
  c("watershed_group_code", "species_code", "stage", "default_km", "tuned_km")] }))
```

| group | rules scored there | km default → tuned (minimal network, `door`) |
|---|---|---|
| MORR | BT rear, BT spawn, CH rear, CO rear | BT rear 2170→1302; BT spawn 960→1751; CH rear 1621→1410; CO rear 1818→1726; ST rear 1898→1422 |
| BULK | BT rear, CO rear | BT rear 3160→1471; BT spawn 1850→3126; CH rear 2205→1547; CO rear 2472→2163; ST rear 2756→1712 |
| PINE | BT rear, GR rear | BT rear 2414→1091; BT spawn 1638→2657; GR rear 1006→1172 |
| SETN | BT rear, CH rear, CO rear, ST rear | BT rear 1721→1379; BT spawn 852→1694; CH rear 1018→1004; CO rear 1064→1076; ST rear 1309→1184 |
| MORK | BT rear, CH rear | BT rear 3079→1615; BT spawn 2142→3693; CH rear 2528→2233 |
| COTR | BT rear, BT spawn, CH rear | BT rear 2432→965; BT spawn 1479→2051; CH rear 1419→797; CO rear 1676→1254 |

Every comparison row each group has is listed.

- Grayling's rule was scored on 27 groups (ATLL to USIK), none of them MORR, BULK or link's four proof groups. PARS
  draws grayling in the comparison but was not scored for it.
- `data/thresholds.csv` marks six rules `fitted`: BT rear, BT spawn, CH rear, CO rear, GR rear and ST rear. Steelhead
  rearing was scored on 11 groups (BABR COWN JERV LFRA NIMP SALM SANJ SETN SQAM TSAY WORC); #301's body left it out at plan time, and
  counts it since the 2026-12-24 answer.
- The westslope cutthroat comparison covers 16 groups (BULL CLRH COLR DUNC ELKR KETL KHOR KOTL KOTR LARL REVL
  SHUL SLOC SMAR UARL USHU), none of the candidates. PINE has no chinook or coho comparison rows.
- link's trial maps of BULK and MORR, both closed: tiles of `default` (2026-12-06), then `default` against the tuned
  config with a diff layer (2026-12-14), on link's full network.
- The proof builds on BULK, SETN, MORK and COTR were at an older access version; link's province-wide build issue says
  the parent-gradient guard refuses every group today, and the target-group issue asks for new builds of whichever
  groups are chosen, so no option reuses them.
- No group was scored on all six tuned rules; MORR carries four (all but grayling and steelhead).
- link proved `default_parent` on BULK, SETN, MORK and COTR (its target-group build issue).

## Errors Encountered

| Error | Resolution |
|-------|------------|
| Filtering the comparison on `structure == "default"` gave no rows | The published tables carry only `door` (`STRUCTURES=all` adds the rest) |
