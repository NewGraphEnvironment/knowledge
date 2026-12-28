If we do this, `default`'s bull trout rearing gradient rests on a number a source gives, recorded with what it rests on (NewGraphEnvironment/knowledge#544), and steeper streams are drawn on the default maps. If we never do, rearing keeps a 10.49 % limit with no recorded source, and the next full retune starts from it.

## Problem

`default`'s BT row holds rearing to 10.49 % gradient, 1.5 m channel width and 0.021 m³/s MAD (v0.117.1). NewGraphEnvironment/knowledge#544 looked for a source for each and records the result in knowledge's baselines register, `inst/method/baselines.csv`.

## Proposed

One change to `configs/default/parameters_habitat_thresholds.csv`'s BT row; the other two rearing values stay, and spawning is not looked at here:

| parameter | now | proposed | purpose | standing |
|---|---|---|---|---|
| `rear_gradient_max` | 0.1049 | **0.15** | biological | grounded |
| `rear_channel_width_min` | 1.5 | 1.5 | screening | placeholder |
| `rear_mad_min` | 0.021 | 0.021 | screening | placeholder |

Please hold 0.15 exactly, not 0.1549. The register's test compares its value with `default`'s, and 0.15 is already a step on the tuning's gradient ladder, where 0.1549 would add one.

- **For 15 %.** Isaak et al. 2015 cut their stream network at 15 % because under 1 % of the species occurrences in their fish database were steeper. Bull trout were found to 14.5 % in the Morice, 15.6 % in Montana's Bitterroot streams (Rich et al. 2003) and about 16 % in Idaho's Boise basin (Dunham and Rieman 1999).
- **Against it, lower.** Two papers read Idaho's bull trout as rare or absent above 10 %, which `link`'s habit writes as 10.49 %: Hagen 2008 and Rich et al. 2003, both citing Rieman and McIntyre 1995 and Dunham and Rieman 1999. Neither original states that limit; the first plots no bull trout above 10 %, and the second, which includes the first's patches, plots them in six reaches from about 11 to 16 %. In one Northwest Territories watershed, fitted juvenile occupancy peaks near 5 % and nears zero at 10 %, where its author says the models did poorly (Mochnacz 2021). Isaak et al.'s cut keeps nearly every record; it does not test where young bull trout stop, and about 95 % of the juvenile sites in their data are at 12 % or less. Hagen 2008 also puts adfluvial production in the Arrow Lakes tributaries at 7 % or less. `link`'s own observations have a 95th percentile of 12.5 % for bull trout and 13.1 % pooled with Dolly Varden, all life stages.
- **`link`'s own held-out test reads both ways** (`research/habitat_scoring.md`, step 5). On eight groups not used to set the number, bull trout and Dolly Varden records, counted together, turned up in the streams added from 10.49 to 13.49 % at 0.60 to 0.71 of the core rate, so both steps were taken. The step from 13.49 to 14.49 % was not: 8 records where about 25 were expected. Without the two Babine groups, where the records are nearly all Dolly Varden, the first two steps read 0.49 and 0.40, under the bar of 0.5 (recomputed from the committed `bands.csv`). So it stops short of 15 %, and for bull trout alone it does not settle whether to go past 10.49 %.
- **Against it, higher.** Washington's 2019 fish passage manual gives 20 % as the upper limit of rearing, as expert judgement, and there are sightings to 30 %.
- **Width and MAD.** No source gives a limit for either as `link` measures them, so both stay as placeholders.

Evidence and rows: [`research/habitat_literature.md`](https://github.com/NewGraphEnvironment/knowledge/blob/9cff1448029f0419bd937ac266658513223b6b3b/research/habitat_literature.md) ("Bull trout rearing's baselines") and [`inst/method/baselines.csv`](https://github.com/NewGraphEnvironment/knowledge/blob/9cff1448029f0419bd937ac266658513223b6b3b/inst/method/baselines.csv), at knowledge's branch commit.

**The retune.** Started from 15 %, knowledge's tuning picks `mad>=0.15|g<=0.15|none` where it now picks `mad>=0.35|g<=0.1049|none`. On the minimal network that is nearer the best rule (30.6 behind, SE 42.3, against 65.3, SE 73.7); on an earlier full-network run it is further (39.8 behind, SE 43.2, against 0.6, SE 9.9). A start changes no score, only which of the rules the records cannot tell apart is picked, so the case for 15 % is the literature's and not the tuning's. As a rule on its own, `default`'s width with 15 % scores slightly worse than with 10.49 % (236.9 behind against 224.9), and both are outside the rules the records accept.

knowledge's published rule does not move now. It is picked again at the next full retune (NewGraphEnvironment/knowledge#491), which starts from 15 % only if the build it runs on holds it.

Relates to NewGraphEnvironment/knowledge#544, NewGraphEnvironment/knowledge#139.
