## Outcome

Member 2 of the gradient track (#70). `data-raw/sample_site_gradient_check.R` reads the Province's Stream Inventory
Sample Sites layer, places each site on the stream network as FDIS's visits are (#91), and sets the crews' gradients
against link's published gradient, the full segment and the Atlas line, with the FISS workbook sites beside them.
On the 24,216 dated sites not matched to an FDIS visit, the published gradient ranks crews' readings at 0.668, the
level of the FDIS and PSCIS checks. The write-up is `research/field_gradient.md`, "Stream inventory sample sites".
Learned on the way: the layer holds most workbook surveys as undated rows carrying the workbook's gradient, so a
province-wide workbook harvest adds dates more than sites (#70's row 2b). The 100 m same-date match with FDIS misses
some surveys whose coordinates lie further apart, though main reads the same without them (0.672). The comparison of
resurveys with the model failed review twice and was cut; it is #320.

## Measurement

- Layer: 53,550 rows with a gradient; 53,546 kept; 17,551 the same survey as an FDIS visit (same date, within 100 m;
  rank 0.977 against FDIS, median difference 0); 5,632 undated; 51,478 placed (96.1 %, 35,141 confirmed by their
  1:50k code); 44,592 on the stream branch.
- Main (24,216 sites, 648 projects): rank 0.668 against the published gradient (0.687 above 0), 0.672 full segment,
  0.645 Atlas line; median absolute difference 2.5 points, p90 12.0. Confirmed placements 0.695 against 0.598;
  agreement falls from 0.697 within 25 m of the stream to 0.475 at 200 to 500 m.
- Workbook slice: 298 sites from 23 reports, rank 0.719; the layer holds 289 of the 353 undated.
- Flips at each published limit: 2.7 % (WCT rearing) to 24.9 % (CO rearing); 28 to 41 % within one ladder step of the
  limit; the Atlas line flips more for every key.
- Same-date FDIS visits 100 m to 1 km away share the gradient (within 0.5 points) at 36 %, against 75 % for the 100 m
  matches and 17 % at 1 to 3 km: some are the same survey (review round 2 corrected round 1's fix, which called them
  all likely the same survey).
- Classes (`data-raw/sample_site_class_check.R`): on segments the model calls accessible, the crew's slope moves 12
  to 25 % of sites into or out of rearing habitat (6.6 % WCT) and 22 to 30 % for spawning on link's defaults (2.9 %
  BT); access disagrees at 8.5 to 16.8 % of sites, in no consistent direction; where only the crew is at or over the
  access gradient, the model lets fish in at 16 to 44 %.
- Coverage: crews surveyed a median 100 m against a published segment of median 696 m; each site's share has a
  median of 19 %; agreement is 0.636 to 0.680 across coverage classes (median difference 2.9 to 2.4 points), so
  coverage barely matters and placement matters most.
- Wrong turns kept: binned by the crew's slope, the model looked flatter on steep ground (higher at 18 % above 30 %);
  binned by the model's own it looked steeper (84 %), so the first write-up's "the model flattens steep ground" was
  regression to the mean and was withdrawn (rounds 5 and 6). The class check first compared access with `>` where
  link uses `>=` (round 6), and summed km on segment id alone, which is unique only within a group (round 7).
- Wrong turns kept: the first runs read the workbook sites' undated layer copies as resurveys (rank 0.995, "14 years
  apart"), and a missing report URL counted as one cluster; both fixed before the logged run.

## Evidence

`scripts/logs/habitat/20261202_sample_site_gradient_check*`; the layer as read and the per-site table stay in the
ignored `data/sample_site_gradient/`.

Closed by: the pull request for branch 317-stream-inventory-sample-site-and-fiss-wo
