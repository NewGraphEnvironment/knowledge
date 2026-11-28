# Tuning on link's minimal network

**Verified:** 2026-11-28, against the logs below (runs of 2026-11-02 to 2026-11-13) · **Issues:** #120, #145, #149 (link's
side: link#415, link#441, link#444, link#458) · **Produced by:** `scripts/0300`, `0310`, `0320`, `0330` on the
provincial minimal build `fresh_default_minimal`, on link's full `default` build and on link's four-group proof
schemas, and `data-raw/minimal_network_check.R`, `segment_gradient_check.R`, `site_gradient_check.R`,
`tune_anchor_check.R`, `pick_network_compare.R`, `setup_compare.R`; logs `scripts/logs/habitat/2026110[2345]_*`,
`every_setup_120/`, `minimal_network_120/` and `default_build_145/` in the same folder · **Status:** done. The nine
species link models on the minimal build were tuned on it and the seven fitted keys graded and compared (run
`20261103_0838`, promoted 2026-11-13; rainbow trout and kokanee are paused there). The picks, grades and km are
`habitat_thresholds_tuned.md`'s first results section.

In this file, "published" names #92's run (link 0.66.0's full network), the published one until 2026-11-04, except in
"Chinook rearing on every setup", where it names the full-network run of that date; since 2026-11-13 the published
run is this file's minimal one.

## The answer

link cuts its streams at the fish records of the species it models, so on its full network a site where fish were
caught usually starts a segment of its own, and the gradient a rule reads there is averaged over a stretch that begins
at the catch. A rule could then be credited for where fish were caught rather than for the stream's form. link's
minimal network (`fresh_default_minimal`, link#441, run `20261102_203300-60ab009d`) is cut only at barriers and access
gradients. On all 241 watershed groups it takes the catch out of the segment:

| network | stream-branch visits with fish starting their own segment | empty visits starting one | median segment length, fish / empty |
|---|---|---|---|
| published full network (link 0.66.0, every observation a break) | 86 % | 10 % | 113 m / 305 m |
| minimal network (link 0.78.1, `cut-min`) | 3.4 % | 3.0 % | 717 m / 699 m |
| new full network (link 0.78.2, `cut-full-top`, #145) | 44.2 % | 6.6 % | 305 m / 466 m |

link 0.78.2's full network still cuts at fish records, though only at each species' highest record per stream
(link#396), so it halves the published network's gap without closing it.

A rule's score is how well it predicts fish in groups held out of the fit. Many rules score within one standard error
of the best, and the data cannot rank those apart (the rule's "region"). From the region the tuning picks the rule that
changes the fewest parts of link's `default` (a size test, a gradient limit and a near-river exception), ties going to
the better score, so the pick is only as good a starting point as `default` itself (`baseline_anchoring.md`).

For all seven keys fitted on the minimal network, link's `default` is outside the region on both networks and the
published rule inside it. What moves is which of the near-equal rules is simplest:

- **The scores reshuffle among rules with the same departures.** Chinook rearing's region holds only three-departure
  rules on both networks; `g<=0.11` led `g<=0.09` by 1.5 (standard error 10.2) on the full network, and `g<=0.09` leads
  by 4.6 (8.0) on the minimal one. Steelhead rearing's MAD floors of 1 and 0.5 m³/s swap the same way.
- **A rule with fewer departures crosses into the region.** Bull trout rearing's `mad>=0.35|g<=0.1049|none` keeps
  `default`'s 10.5 % gradient and was just outside the region on the full network (87 behind the best, standard error
  69) and is just inside on the minimal one (65, 74). Grayling rearing's `width>=1.5|g<=0.0549|none` does the same
  against the published `width>=2`. Both picks sit at the edge of their region.

So the minimal network contradicts no published rule; two keys pick it again. Rainbow trout rearing is paused on this
build, so it was not tested.

| key | minimal network's pick | published pick | published rule behind the minimal network's best (deviance / its standard error) |
|---|---|---|---|
| bull trout rearing | `mad>=0.35\|g<=0.1049\|none` | `mad>=0.1\|g<=0.3\|none` | 2.71 / 11.17 |
| bull trout spawning | `width>=2\|g<=0.25\|Q1@D500` | `width>=2\|g<=0.13\|Q1@D500` | 1.41 / 4.04 |
| chinook rearing | `mad>=0.75\|g<=0.09\|Q3@D1000` | `mad>=0.75\|g<=0.11\|Q3@D1000` | 4.55 / 7.97 |
| coho rearing | the same | `mad>=0.1\|g<=0.0549\|Q3@D2000` | 11.68 / 30.48 |
| grayling rearing | `width>=1.5\|g<=0.0549\|none` | `width>=2\|g<=0.0549\|none` | 3.92 / 5.25 |
| steelhead rearing | `mad>=0.5\|g<=0.0849\|Q1@D250` | `mad>=1\|g<=0.0849\|Q1@D250` | 16.91 / 19.30 |
| westslope cutthroat rearing (underpowered) | the same | `mad>=0.03\|g<=0.25\|none` | 0 |

These picks differ from the published ones in three ways at once: the network, wet's flow load (2026-10-24 against
2026-10-19), and each species' range, which `0310` takes from the installed link's presence table (changed by link#402
after link 0.66.0: 12,083 visit × species rows moved, `in_range` only). The next section separates the network.

Chinook rearing's gradient limit reads 11 % on the published full network (164 rules in region), 9 % on the minimal
network (102) and 15 % on the whole Atlas line (117, on the published evidence). The flow floor (MAD ≥ 0.75 m³/s) and the near-river exception
(a stream below the floor still counts where a river of at least 3 m³/s lies within 1 km downstream) hold on all three.

## The full network on the same flows and range

**What changed.** link built a new full `default` network for all 241 groups (run `20261103_163715-269b585a`, link
0.78.2) beside the minimal one, in the same database, on the same flow load and the same species range (0.78.2 changed no code), so a tuning on
it differs from the minimal network's in one thing only, the network.

**Is the evidence the same?** Yes, apart from the segments. Both builds place the same 45,529 visits (45,463 at the
same blue line, measure and Atlas line), and the walks and each visit's species, outcome and range are byte-identical.
Each species' accessible km agree within 1.5 km over the province. Access codes differ at 4,156 visit × species pairs,
almost all 1 on the full network and 2 on the minimal (an observation upstream); code 2 is never a covariate, and only
58 pairs cross zero, which is the gate (`20261103_minimal_network_check.txt`).

**How a pick is judged here.** Two tunings can pick different rules that each sit in the other's region; then the data
cannot tell them apart and only the simplicity order chose. A real disagreement is a pick outside the other tuning's
region. These are `DEV=1` picks on the main fold seed. On three of seven keys the two networks pick the same rule
(coho, grayling and westslope cutthroat rearing). On four they do not:

| key | #92's pick (published until 2026-11-04) | minimal network | full network (this run) | parts the network moved |
|---|---|---|---|---|
| bull trout rearing | `mad>=0.1\|g<=0.3\|none` | `mad>=0.35\|g<=0.1049\|none` | `mad>=0.1\|g<=0.25\|none` | size, gradient |
| bull trout spawning | `width>=2\|g<=0.13\|Q1@D500` | `width>=2\|g<=0.25\|Q1@D500` | `width>=2\|g<=0.11\|none` | gradient, exception |
| chinook rearing | `mad>=0.75\|g<=0.11\|Q3@D1000` | `mad>=0.75\|g<=0.09\|Q3@D1000` | `mad>=0.75\|g<=0.13\|Q3@D1000` | gradient |
| steelhead rearing | `mad>=1\|g<=0.0849\|Q1@D250` | `mad>=0.5\|g<=0.0849\|Q1@D250` | `mad>=1\|g<=0.0849\|Q1@D250` | size |
| grayling rearing | `width>=2\|g<=0.0549\|none` | `width>=1.5\|g<=0.0549\|none` | the same | none |
| coho rearing | `mad>=0.1\|g<=0.0549\|Q3@D2000` | the same | the same | none |
| westslope cutthroat rearing (underpowered) | `mad>=0.03\|g<=0.25\|none` | the same | the same | none |

- **Steelhead rearing** is a reshuffle: each network's pick lies in the other's region.
- **Bull trout rearing**: the minimal network's pick lies outside the full network's region (80.8 behind its best,
  standard error 73.2), at the region's edge on both networks.
- **Bull trout spawning and chinook rearing** go the other way: the full network's picks lie outside the minimal
  network's region (bull trout spawning's `g<=0.11` 7.1 behind, standard error 5.1; chinook rearing's 13 % limit 10.4
  behind, 7.3), while the minimal network's 9 % is inside the full network's region (4.8, 10.8).

On the minimal network, which cuts at none of fish records, crossings or habitat end points, chinook rearing's data
argue against the steeper limits the full network allows: 9 % on the minimal network, 11 % on #92's published network,
13 % on the new full one.

**#92's rules stand.** Each of the seven picks #92 published that both tunings scored lies in both new tunings'
regions. Grayling rearing's move to `width>=1.5` comes from what changed between #92's build and the two new ones, not
from the network: both new builds pick it. Rainbow trout rearing is modelled by neither build, so the full-network
run's promotion retired it.

The table is `pick_network_compare.R`'s (`20261104_pick_network_compare.{csv,txt}`, from each tuning's
`tune_anchor_check.R` table and `<key>_tune.csv`). The tuning's log and pick report are in
`scripts/logs/habitat/default_build_145/`.

## Chinook rearing on every setup (2026-11-05)

**What was asked.** link applies a rule on its full network, whose segments are cut at catches. A rule tuned on the
minimal network transfers only if each full segment reads its minimal parent's gradient, which link#444's
`streams_parent` provides. So chinook rearing was scored on four setups that share one flow load, one species range
and one set of visits and walks, the network and the gradient a rule reads being the only differences:

| setup | segments | gradient a rule reads | run |
|---|---|---|---|
| published | full (`cut-full-top`) | the segment's own (`grad-seg`) | `20261104_0543`, promoted (#145) |
| minimal | minimal (`cut-min`) | the segment's own | `20261103_0838`, promoted 2026-11-13 |
| parent | full | the minimal parent's (`grad-parent`) | `20261105_0436`, candidate |
| Atlas line | full | the Atlas line the segment lies on (`grad-fwa`, link#460) | `20261105_0437`, candidate |

Each setup is tuned, graded and drawn on its own gradient (`0320 SETUP=1`, and `0330` draws `default` and the pick with
it); neither candidate setup run can be promoted. A setup's region holds the rules within one standard error of its
best, and its pick is the region's rule nearest `default`.

**What came back.**

| setup | pick | rules in region | `default` km | pick's km | change | graded km, `default` → pick |
|---|---|---|---|---|---|---|
| published | `mad>=0.75\|g<=0.13\|Q3@D1000` | 169 | 102,951 | 88,458 | −14.1 % | 52,727 → 58,905 |
| minimal | `mad>=0.75\|g<=0.09\|Q3@D1000` | 102 | 104,751 | 87,606 | −16.4 % | 52,369 → 58,350 |
| parent | `mad>=0.75\|g<=0.09\|Q3@D1000` | 102 | 104,852 | 86,608 | −17.4 % | 52,873 → 58,000 |
| Atlas line | `mad>=0.75\|g<=0.15\|Q3@D1000` | 117 | 103,246 | 85,962 | −16.7 % | 53,417 → 58,583 |

- **The parent setup picks the minimal network's rule exactly.** They read the same gradient at all but 79 of the
  45,529 visits, and both regions hold the same 102 rules.
- **The minimal network's 9 % lies in the published region** (4.8 behind its best, standard error 10.8). **The
  published 13 % lies outside the minimal and parent regions** (10.4, standard error 7.3). So the cuts at catches,
  crossings and habitat end points are what let the full network's tuning reach 13 %; without them the data argue for
  9 %.
- **The Atlas line picks 15 %,** outside the minimal and parent regions (11.2 behind, 7.4) and, narrowly, outside the
  published one (1.4 behind, standard error 0.5); the published 13 % lies in the Atlas line's region. These runs
  do not say why the Atlas line's gradient allows the steeper limit.
- The flow floor (MAD ≥ 0.75 m³/s) and the near-river exception (a 3 m³/s river within 1 km) hold on every setup.

**The transfer.** Carried onto the full network's 3,016,042 chinook segments through `streams_parent`, the minimal
network's verdicts draw 87,606 km; the parent setup draws 86,608 km. 1,042 km is drawn by the minimal network alone,
and 44 km by the parent setup alone. All but 0.4 km (the connectivity stage) of the 1,042 km fails the flow floor and passes on the minimal network only
by the near-river exception: its distance is walked from a segment's downstream end, so a long minimal segment that
starts within 1 km of the river (3,311 of 3,312 such full segments; median 507 m) credits its whole length, while
its full-network pieces start farther up (median 1,326 m, none within 1 km). The parent table carries gradient alone,
so under `grad-parent` the exception's distance does not transfer (link#462). That is the transfer cost: 1.2 % of
the rule's habitat, all of it in small streams near large rivers.

**Where the setups disagree.** On the full network's segments 83,726 km is drawn by every setup. The largest
disagreements are 2,438 km drawn by all but the Atlas line, 1,581 km by the published and Atlas setups alone (what the
steeper limits add), and the 1,042 km above. MORK holds the most km of disagreement (236 km of 2,468 km `default`),
chosen by that rule before drawing:

![Chinook rearing drawn by each setup in MORK](fig/setups_ch_rear_mork.png)

Every setup's verdict on every full-network segment is in ignored `data/compare/setups/CH_rear_setups.gpkg`
(`data-raw/setup_compare.R`). The public account is the article
[Splitting streams at fish records shifts the steepest slope mapped as habitat](https://newgraphenvironment.github.io/knowledge/articles/tuning-stream-splits.html)
(`vignettes/tuning-stream-splits.Rmd`).

**What it is not.** Neither setup run is promoted, and neither changes a published rule. The Atlas line is a
sensitivity link does not build (link#460). "Minimal, other access classes" (#132) and "fixed window" (#70) wait on
their issues.

**The checks behind it.** link's parent table, read through `knw_parent_read()`, joins every one of the 45,529 visits.
The parent is the minimal segment the visit sits on for 45,450; the other 79, all with fish, sit within 5 m of the
start of both their full and their minimal segment (placement takes the short piece cut at the catch on the full
network, whose parent lies below the break). The Atlas setup reads `segment_fwa_gradient`, the Atlas line of the
segment a visit sits on, not `fwa_gradient`, the visit's own line: 732 visits sit on a segment of another line, 136 of
them across a 13 % limit.

## The province run

On 2026-11-03, on the database the minimal build lives in (round trip 0.8 to 1.1 ms), with link 0.78.1, fresh 0.53.0
installed and wet's flow load of 2026-10-24 (loaded for this run; the published build's database keeps the 2026-10-19
load its grades name, and wet keeps no older manifest):

- **Settle and evidence.** `0300` released 241 of 241 groups; `0310` took 23 min and placed the published build's
  45,529 visits, each at the same blue line, measure and Atlas line (172 sit on a minimal segment that keeps another
  line's id; the visit's own line is read for its flow, width and walks).
- **Premise.** The table above; by each species' own outcome the share is 0 to 5.6 % either way.
- **Measured gradient** (#121's check). On 16,279 stream-branch visits with a gradient measured on site, the minimal
  segment's gradient ranks them with a correlation of 0.678 (published full network 0.690; the Atlas line 0.653).
  Chinook rearing's 11 % limit puts 5.9 % of its 2,453 visits on the other side of their measured gradient (published
  6.4 %, Atlas line 11.6 %).
- **Tuning, grading, comparison.** `DEV=1 0320` took 5.4 min on 14 workers; grading (run `20261103_0838`) 70.9 min,
  with grades withheld for coho and westslope cutthroat rearing as on the published run; `0330` 43.5 min on 6
  connections. The minimal network has 52 to 67 % fewer segments per key (chinook 2.65 million against 5.76 million),
  and `default` regenerated through all three stages reproduces link's stored km to within 0.02 % per key.

Habitat drawn on the minimal network, `default` against its tuned rule, both regenerated on the same build (the
run's own `compare.csv`, all groups). The published comparison is beside it only as a bracket: another network, link
build, flow load and range, so its column is not a difference due to the network.

| key | `default` km | tuned km | change | published run's change |
|---|---|---|---|---|
| bull trout rearing | 248,016 | 141,049 | −43.1 % | −23.7 % |
| bull trout spawning | 134,200 | 221,448 | +65.0 % | +49.5 % |
| chinook rearing | 104,751 | 87,606 | −16.4 % | −15.9 % |
| coho rearing | 90,350 | 88,006 | −2.6 % | −2.3 % |
| steelhead rearing | 84,880 | 70,007 | −17.5 % | −27.0 % |
| grayling rearing | 78,208 | 87,066 | +11.3 % | +3.4 % |
| westslope cutthroat rearing | 20,613 | 24,416 | +18.4 % | +18.0 % |

The residue between regenerated `default` and link's stored flags is 0 km for bull trout spawning and 0.05 to 9.3 km
for the other keys (chinook 9.3 km of 104,751, 8.5 km of it in TESR): segments link stores as rearing and the last
stage (rearing with no spawning within 10 km) drops on regeneration. The cause is not established, and it does not
touch the comparison above, which regenerates both rules the same way.

Steps 3 and 5 of `minimal_network_check.R` (access per group, stored habitat) ran against the new full `default` build
("The full network on the same flows and range", above).

## What each break source does, as far as these runs show

- **Fish records.** On the full network they put a catch at the start of its segment (86 % against 10 %); the
  minimal network takes that away (3.4 % against 3.0 %), so a segment's length, and so its gradient, no longer
  depends on the outcome. Taking out every break but barriers and access gradients (on another link version) barely moves the segment gradient's
  agreement with gradients measured on site (0.678 against 0.690); these runs cannot say how much of that any one break source carries.
- **Crossings and habitat end points.** The minimal network drops these with the fish records, so these runs cannot
  tell their effect apart.
- **Access gradients.** The minimal network still cuts at them, for each species link models, at every class (0.15,
  0.20, 0.25, 0.30) at or above the steepest gradient that species passes (`.lnk_pipeline_prep_minimal()`).
- **Transfer.** A full segment given its minimal parent's gradient reads the minimal network's gradient at all but 79
  of 45,529 visits, and chinook rearing picks the same rule there; the habitat it draws loses 1,042 km of the minimal
  network's 87,606 km, almost all through the near-river exception's distance (link#462).

## The four-group test (2026-11-02)

Before the province, the mechanics ran on link's four proof groups (BULK, SETN, MORK and COTR), each network built
from one link commit, so the network was the only difference. There too the minimal network removes the catch from the
segment:

| network | stream-branch visits with fish starting their own segment | empty visits starting one | median segment length, fish / empty |
|---|---|---|---|
| full (`zz415_default`, `cut-full-top`) | 52.0 % | 5.8 % | 298 m / 458 m |
| minimal (`zz415_minimal`, `cut-min`) | 2.8 % | 1.5 % | 742 m / 742 m |

A full segment given its minimal parent's gradient reads exactly the gradient the minimal network reads at all 2,082
visits, so a rule tuned on the minimal network transfers to the full one through the parent: on bull trout rearing,
the one key four groups can fit, the two setups give byte-identical scores and curves.

These are four groups and a test of the mechanics. No threshold rests on them, and the 52 % is not compared with the
province's 86 %, since link's cuts changed between the two (link#396).

### The setups

| setup | segments | gradient a rule reads | on the four groups |
|---|---|---|---|
| full | full | its own segment's | scored, graded and compared (bull trout rearing) |
| minimal | minimal | its own segment's | scored, graded and compared (bull trout rearing) |
| full, parent gradient | full | its minimal parent's | scored; a grade and a comparison need the parent on link's full network (link#444) |
| Atlas line | full | the whole Atlas line's | scored |
| minimal, other access classes | minimal, cut at another set of access gradients | its own segment's | needs a link build cut that way |
| fixed window | full | a fixed window's | needs fresh to provide one (#70) |

### What the four-group checks found

All on 2026-11-02, with link's build at 0.78.0 and wet's flow load of 2026-10-15, so nothing here is compared with a
published number. The 2,082 visits were placed on each network at one blue line, measure and Atlas line; the walks and
outcomes are byte-identical; accessible km are equal in every species × group cell; and access codes differ at 141
visit × species pairs, none crossing zero. Bull trout rearing is the one key fitted (`DEV=1 0320`, `MIN_WSG=4
FOLDS=4`): minimal and full-parent give byte-identical tables and curves, full picks the same rule from a narrower
region (87 rules against 117), and the Atlas line picks a 20 % gradient limit against 25 %. Its grades are withheld,
the curve being no better than no rule on held-out groups; chinook rearing was refused by the smoke gate at three
folds (separation). `default` regenerated through all three stages equals link's stored km in every group on both
networks. link stores more rearing on the minimal network (chinook 104, 97, 59 and 6 km more in BULK, COTR, MORK and
SETN). The segment gradient's rank correlation with 1,178 measured gradients is 0.696 on both.

### What four groups cannot show

- **A threshold.** Only bull trout rearing has four groups holding both outcomes, and its curve is no better than no
  rule; chinook rearing has three, and the smoke gate refuses its fit.
- **Access at a dam in a neighbouring group.** link built each proof group without its downstream neighbours, so
  access through another group's dams may be incomplete.
- **The transfer cost in km.** That needs a grade and a comparison on the full network with the parent's gradient
  (link#444).
- **The floors.** The tuning fits a key with at least five groups holding both outcomes, on five folds; these runs used
  four and four (three and three for chinook), which `knw_tune_promote()` refuses.

## How the runs are set up

link's tokens are on `<schema>.log`, one row per pipeline call and group; `knw_build_record()` reads them over the rows
of the runs `log_recompute` names (a provincial run leaves the previous run's rows in `log`, link#458) and refuses a
schema whose rows mix a token with none. A build's evidence directory is `0310`'s `EVIDENCE_DIR`, its ledger tagged
with the directory's base name; `0330` reads the directory and ledger the run's summaries name. `0310` joins
link's parent table with `PARENT_DIR` (`knw_parent_join()`), and `0320 GRADIENT=parent_gradient` scores it into
`grad_parent/`, never promoted. `0320` takes `MIN_WSG` and `FOLDS` (default 5 and 5). 
