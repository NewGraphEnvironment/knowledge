# Findings — Chinook: baseline gradient, width and discharge values from the literature, then retune from them (#331)

## Issue context

The issue body as filed (2026-12-05), with its references to link's issues named in words, since these notes carry no
other repo's issue number:

**If we do it:** chinook has spawning and rearing baselines for gradient, channel width and mean annual discharge (MAD)
that rest on the literature, so a group can classify chinook habitat on discharge with values we can defend. **If we
never do:** chinook keeps bcfishpass's MAD minima (0.46 m³/s spawning, which none of its cited sources gives; 0.28 m³/s
rearing, from Agrawal 2005 via Sheer 2009) or the tuning's 0.75 m³/s rearing floor, which no literature row backs.

### Problem

link now has discharge for every group (wet's flows), and the plan is to classify on it (link's open issue on MAD in
every group on wet's flows). Chinook's discharge values were never set from the literature: link's threshold study
covered gradient and channel width only, and its MAD study tuned bull trout, grayling, kokanee and rainbow, the species
with no bcfishpass range. #139 names chinook's rows as a later step: we hold 292 chinook rows in
`data/literature_evidence.csv`.

### Proposed Solution

- Check the chinook rows of `data/literature_evidence.csv` against the current values (gradient, channel width and MAD,
  spawning and rearing).
- Propose a baseline for each, with its source and standing (`grounded`, `borrowed` or `placeholder`), and write
  chinook's rows in `inst/method/baselines.csv`.
- Retune from those baselines and report the pick beside the picks from bcfishpass's values and from link's `default`
  (#141's anchoring check).
- Decide, for chinook, which method sets link's flow numbers (the open item in #139): this tuning's pick or link's
  size-matched use rate.

Relates to #139, #137, link's issue on MAD in every group, and link's closed backlog move that reads thresholds from
knowledge's published table.

The one comment is the dispatch claim (2026-12-05); it asks for nothing.

## What exploration found (2026-12-05)

- `data/literature_evidence.csv` holds 296 chinook rows now (the issue says 292), 60 of them on the six parameters.
- link's chinook `default` thresholds are the same at `193cb8aa`, v0.104.0, v0.105.0 and `main`: spawning 0.0449,
  4 m, 0.46 m³/s; rearing 0.0549, 1.5 m, 0.28 m³/s (max 100), near-river `model`, Q 3, width 15, 1000 m. link's
  `configs/bcfishpass` holds the same six values and no near-river exception. The tuning's grid counts no `default`
  exception (`R/tune_grid.R:90-92`), so a start from bcfishpass's values picks exactly what `default` picks (review).
- Published chinook rearing (`data/thresholds.csv`, `CH_rear_v1`): pick `mad>=0.75|g<=0.09|Q3@D1000`, flow pick
  `mad>=0.28|g<=0.09|Q3@D1000`, 1.96-SE pick `mad>=1|g<=0.0549|Q3@D1000`; 4,858 visits, 234 with chinook, 45 groups.
  On the minimal network the width start's pick is the best; the flow start's is one part (the size) from it, 25.7
  behind, SE 27.4 (`scripts/logs/habitat/20261104_tune_anchor_check-minimal-20261103_0838.csv`).
- `CH_spawn_v1` is `no_response`: no spawning retune is possible.
- #323's known-reach scores (`data/tune/parameter_sets/ch_spawn_scores.csv`, common groups, stream lines,
  `lines_all`): `link_default` scores 0.752 (capture 0.935, footprint 0.184); exception-free ladder rules with MAD 0.35
  to 0.5 and gradient 13 % to 30 % score best (to 0.775). `link_default` there is link's width-based predicate (its
  score equals `ladder:width>=4|g<=0.0449|none`), so it never reads the 0.46 m³/s MAD;
  `ladder:mad>=0.46|g<=0.0449|none` scores 0.761, level with it. The ladder has width rungs (1 to 4 m) and a 4.49 %
  rung: 14 sizes by 12 gradients, 168 rules (review).
- link's tags v0.104.0 to v0.106.0 and origin's `main` hold the same chinook values; the local link checkout's `main`
  is behind origin, so read link at origin or a tag.
- `data-raw/baseline_repick.R` and `scripts/0320` `START=register` take any key (`KEY`, `SPECIES`); the checker's
  source forms are `literature_evidence:<row>`, `gr_use:...`, `hagen_segments`, `start` and `borrowed:<source>`, and
  a cited literature row must match the register row's species, life stage (`rearing`/`spawning`) and parameter.
- #92's full-network chinook rearing table is in git at `5500b94a:data/tune/CH_rear_tune.csv`.

## Rows to check

60 chinook rows of `data/literature_evidence.csv` on the six parameters (data row numbers; data row N is file line
N + 1), from 16 sources:

- `rear_gradient_max` (19): 4, 12, 18, 37, 40, 42, 45, 46, 47, 50, 57, 64, 67, 221, 230, 244, 275, 401, 416
- `rear_channel_width_min` (9): 5, 17, 43, 52, 53, 69, 223, 225, 403
- `rear_mad_min` (6): 118, 120, 232, 276, 412, 417
- `spawn_gradient_max` (14): 1, 11, 13, 21, 23, 28, 29, 30, 31, 60, 61, 68, 215, 239
- `spawn_channel_width_min` (10): 3, 15, 16, 24, 25, 36, 58, 217, 219, 237
- `spawn_mad_min` (2): 117, 278

## Errors Encountered

| Error | Resolution |
|-------|------------|
