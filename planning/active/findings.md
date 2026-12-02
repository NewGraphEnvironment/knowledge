# Findings — Score the example parameter sets in bcfishpass's parameters/ folder with our tests, on chinook spawning and rearing (#276)

## Issue context

**If we do it:** before the tuned chinook habitat is published, we know how it compares with the published parameter sets others run, scored by the same tests on the same fish records. **If we never do:** the tuned model is published beside alternatives nobody has scored, and a reader can't tell whether ours does better, worse or the same.

## Problem

bcfishpass ships example parameter sets in [`parameters/`](https://github.com/smnorris/bcfishpass/tree/main/parameters): per-species thresholds (`parameters_habitat_thresholds.csv`), and, per watershed group, whether habitat is modelled on channel width or mean annual discharge (`parameters_habitat_method.csv`).

Read on 2026-11-24, most sets share their CH thresholds:
- spawning: MAD ≥ 0.46 m³/s, channel width ≥ 4 m, gradient ≤ 3 to 4.5%
- rearing: MAD 0.28 to 100 m³/s, channel width ≥ 1.5 m, gradient ≤ 5 to 5.5%

They differ mainly in which groups use channel width and which use MAD. Our tuning scores rules against where sampling did and did not catch the species. These sets have not been scored that way.

## Proposed Solution

1. Read every example set, and reduce them to the distinct CH rule sets: thresholds, plus the method used in each group.
2. Score each with the tests the tuned rules face, on the same groups and the held-out groups, with MAD read from `wet`'s flows. Where a set says which discharge source it was designed against, record it, since the thresholds may not carry across sources.
3. Report the results beside the tuned pick: where they agree, where they differ, and channel width against MAD group by group.

Feeds the publication order in #301 (the publish umbrella, which folded in #220) and the baseline review in #139.

Relates to #139, #220, NewGraphEnvironment/link#389



## Exploration (2026-12-02)

- bcfishpass `parameters/` read at `main` 7bafb952c2602efc51bf86b5176ee063e3f14054; the newest commit touching it is
  1fae4eae67 (2026-07-07). Six example folders: ccira, cwf, fptwg, newgraph, psf_fraser, testing.
- CH rows: ccira blank. cwf and psf_fraser: spawn g 0.03, width min 4, MAD min 0.46; rear g 0.05, width min 1.5, MAD
  0.28 to 100. fptwg and testing: spawn g 0.04, rear g 0.05. newgraph: spawn g 0.0449, rear g 0.0549. Width maxima 9999.
- Coverage of the 45 groups CH rearing is scored on (`data/tune/CH_rear_groups.csv`): cwf 45 (cw 16, mad 29), fptwg 45
  (cw), newgraph 45 (cw), psf_fraser 29 (mad), testing 1 (mad), ccira 0.
- bcfishpass's `load_habitat_linear_ch.sql`: rearing predicate is gradient <= max and, in cw groups,
  `channel_width <= max AND (channel_width >= min OR (stream_order_parent >= 5 AND stream_order = 1))`; in mad groups
  `mad_m3s > min AND mad_m3s <= max`; widths from `fwa_stream_networks_channel_width`, MAD from
  `fwa_stream_networks_discharge` (fwapg). Spawning in mad groups also passes any stream of order 8 or more. Rearing is
  then limited to spawning streams and to clusters connected to spawning.
- `CH_spawn` is `no_response` in the published run: the evidence carries spawner evidence for char only.
- The published chinook rearing run (`20261103_0838`, evidence md5s c746c582…, 6a2e28f1…, 2e0f0f41…): 4,858 visits
  modelled in 45 groups, 234 detections. Published `dev_heldout`: pick and best `mad>=0.75|g<=0.09|Q3@D1000` 1222.1693;
  `default` `width>=1.5|g<=0.0549|none` 1460.4456 (se 94.96); link's flow default `mad>=0.28|g<=0.0549|none` 1421.4295.
- The main checkout's `data/fdis/derived` on the machine that holds the published evidence holds it (md5s match). It carries `mad_pick` (wet),
  `mad_m3s` (fwapg, the visit's own line), `cw_deploy`, `segment_gradient`, `stream_order`; no parent stream order.
  Over all 45,529 visits: 3,702 with wet MAD over 100, 87 with fwapg MAD over 100, 18,153 with no fwapg MAD (to be
  counted again inside the population).
- The gradient ladder has no 0.05 step, so the 0.05 sets are new rules; `default` is the newgraph rearing rule.
- `knw_tune_score()` takes any `rule_in` closure and grid, and keeps the per-group held-out deviance (`sw$Sw`) internal.
- bcfishpass's licence API answer is NOASSERTION; its `LICENSE` file has separate SOFTWARE and other sections, to read
  in Phase 1.

## Phase 1 (2026-12-02)

- `data-raw/parameter_sets_read.R` at bcfishpass 7bafb952: rearing rules R1 `cwf` (cw 16, MAD 29), R2 `fptwg` (cw 45),
  R3 `newgraph` = link's `default` at 193cb8aa (cw 45, 0.0549), R4 `psf_fraser` (MAD 29, 16 unlisted), R5 `testing`
  (1 of the 45, not scored); `ccira` no CH thresholds. Spawning ids follow the same split (S3 shared by `newgraph` and
  link's `default`).
- READMEs: `example_cwf`'s says "discharge used for linear habitat models where available"; `newgraph`'s and
  `ccira`'s name no source; `fptwg` and `psf_fraser` have no README. The CH SQL joins fwapg's
  `fwa_stream_networks_discharge` at lines 42, 80, 133 and 223.
- bcfishpass's `data/user_habitat_classification.csv` (for the spawning follow-up): 1,949 CH rows in 126 groups, 1,893
  spawning, 22 not spawning, 24 rearing.

## Errors Encountered

| Error | Resolution |
|-------|------------|
