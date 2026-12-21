# Habitat thresholds tuned for every species and life stage in one run

**Verified:** 2026-12-05 (folded, #267; the published run's numbers re-read from `data/tune/` and `data/compare/`, as
promoted 2026-11-13); 2026-12-15 (the species files, #413) · **Issues:** #57 (this), #65, #73, #79, #91, #92, #112,
#145, #120, #267 (fold), #413; it supersedes the
one-species tunings #28 (`habitat_weights.md`), #33 (`bt_spawning.md`), #52 (`chinook_stream_size.md`) and #54
(its record archived with #54's planning, #232; the page is `tuning/chinook_rearing.md`); link reads the result through NewGraphEnvironment/link#346 · **Produced by:**

- the published run (`20261103_0838`, link's minimal network, promoted 2026-11-13): in `scripts/logs/habitat/`,
  `20261103_evidence_build_ledger-derived_minimal.csv`, `20261103_tune_run-20261103_0838-*.txt`, its sensitivity
  `20261113_tune_run-20261103_0838-*-grad_fwa.txt`, `20261103_compare-20261103_0838.txt` and `20261113_promote-20261103_0838.txt`; the key tables in
  `data/tune/` and `data/compare/` are its own (not `floodplain.csv` or the subdirectories, which hold other analyses);
- the earlier runs, whose tables are in git history and the bucket's archive: #145's (`20261104_*-20261104_0543*`),
  #92's (`20261027_tune_run*.txt`, `20261027_compare.txt`) and #73's, #65's and #57's (`2026101*` and `2026102[2-4]`);
- `scripts/0325`: `data/thresholds.csv` and `data/thresholds_groups.csv`, the machine copy of the picks; the Parquet
  sets `knowledge/thresholds/v1` and `knowledge/habitat_grade/v1` are still #73's (published 2026-10-25) until the
  promoted tables are published;
- #65's off-branch and connector measurements, `check_{off_branch,connector_share}.R` in its planning archive.

**Status:** measured; nothing applied in link. Chinook rearing's page and bull trout's two are generated from the
published tables (`tuning/`, #232, #413). The species files still hand-written (`coho_rearing_tuned.md`,
`grayling_rearing_tuned.md`, `steelhead_rearing_tuned.md`, `westslope_cutthroat_rearing_tuned.md`, and
`rainbow_rearing_tuned.md` for a key no longer modelled) hold each species' reading of #73's run; where a pick or grade
differs, this file is the current one. Its per-key tables give way to links to the pages once every fitted key has
one (#413's decision 3a, done in #429).

**In plain words.** link calls a stream segment rearing or spawning habitat with a yes-or-no test: big enough, and not
too steep. For each species and stage the electrofishing record can speak to, this run tried a ladder of size floors (by
flow or width), gradient limits and, for small streams, an allowance for a river close downstream, and scored each on
watershed groups held out of the fit. It keeps every version within one standard error of the best (a rule of thumb
fixed before the run) and recommends the one closest to link's current test, which is not among them for any species.
Rules are scored on link's minimal network, which does not cut streams where fish were caught. The picks draw less
rearing habitat than link's test for four of six rearing keys (3 % less for coho to 43 % less for bull trout), more for
grayling (11 %) and westslope cutthroat (18 %), and two thirds more bull trout spawning. A grade from 0 to 1 gives the
use to expect on each segment, published only where its curve predicts held-out groups better than no rule; coho and
westslope cutthroat carry a rule and no grade. The chinook article
(https://newgraphenvironment.github.io/knowledge/articles/tuning-chinook-rearing.html) walks one species through.

## The published rules, on link's minimal network

Every key was tuned, graded and compared on link's provincial minimal network (`fresh_default_minimal`, link#441, run
`20261102_203300-60ab009d`, link 0.78.1), which cuts streams at barriers and access gradients but not at fish records,
crossings or hand-mapped habitat, with wet's 2026-10-24 flows (run `20261103_0838`, evidence
`data/fdis/derived_minimal`), and promoted on Al's word on 2026-11-13. On the full network a site that caught fish
often starts a short segment of its own, so the slope a rule is scored on depends on the catch; here it does not (3.4 %
of stream-branch visits with fish start a segment against 3.0 % of empty ones; `minimal_network_tuning.md`).
The table across keys that the tracked tables generate, and a test holds to them, is `tuning/README.md` (#232); the
table below is this file's reading of the same run.

| species × stage | visits (detections), groups | recommended rule | region | `default` | in the region on other seeds | #145's pick | in #145's region |
|---|---|---|---|---|---|---|---|
| BT rearing | 9,344 (1,281), 76 | MAD ≥ 0.35, ≤ 10.49 %, none | 241: MAD 0.1–0.5, 10.49–30 % | out, +224.9 (SE 77.4) | 4 of 4 | MAD ≥ 0.1, ≤ 25 % | no, 80.8 behind (SE 73.2) |
| BT spawning | 513 (108), 22 | width ≥ 2, ≤ 25 %, a ≥ 1 m³/s river within 500 m | 97: MAD 1 or width 1.5–2, 11–30 % | out, +15.1 (SE 8.8) | 4 of 4 | width ≥ 2, ≤ 11 %, none | yes |
| CH rearing | 4,858 (234), 45 | MAD ≥ 0.75, ≤ 9 %, a ≥ 3 m³/s river within 1 km | 102: MAD 0.1–1, 7–30 % | out, +238.3 (SE 95.0) | 4 of 4 | ≤ 13 % | yes |
| CO rearing | 4,628 (1,211), 63 | MAD ≥ 0.1, ≤ 5.49 %, a ≥ 3 m³/s river within 2 km | 13: MAD 0.1–0.15, 3–7 % | out, +126.3 (SE 50.6) | 3 of 4 | the same | the same |
| GR rearing | 1,355 (229), 27 | width ≥ 1.5, ≤ 5.49 %, none | 843: width 1–4, 3–30 % | out, +14.4 (SE 11.8) | 2 of 4 | the same | the same |
| ST rearing | 1,530 (90), 11 | MAD ≥ 0.5, ≤ 8.49 %, a ≥ 1 m³/s river within 250 m | 89: MAD 0.15–1 or width 3–4, 5.49–11 % | out, +66.0 (SE 44.5) | 4 of 4 | MAD ≥ 1 | yes |
| WCT rearing | 1,238 (577), 6 | MAD ≥ 0.03, ≤ 25 %, none | 104: MAD 0.03–0.28, 4–30 % | out, +37.0 (SE 26.3) | 4 of 4 | the same (underpowered) | the same |
| RB rearing and spawning, KO spawning | — | — | — | — | — | — | not modelled on either build |
| CH, CM, CO, GR, PK, SK, ST, WCT spawning | — | — | — | — | — | — | no electrofishing response |
| CM, KO, PK, SK rearing | — | — | — | — | — | — | no stream rule in `default` |

- **`default` is outside every region**, grayling's by the narrowest margin (1.22 SEs). Each key scores the same
  visits as #145's run, so a moved pick is the network moving under them. Three moves (bull trout spawning, chinook,
  steelhead) are to rules #145's region also holds, so the two networks cannot tell them apart; bull trout rearing's
  is not. On the Atlas line's gradient (`data/tune/grad_fwa/`, never graded) all seven keys pick #145's sensitivity
  picks again.
- **Readings across the table.** Most keys size streams by flow (a MAD floor) rather than `default`'s 1.5 m width. Where a
  region holds rules with and without the near-river exception, the exception is a tie-break, not a finding; `exception_evidence.md` measures each key's evidence for it (#63). ST and BT spawning are thin rows, WCT (6 groups) is
  underpowered.
- **Nested selection** (pick on four folds, score the fifth; lower is better):

| species × stage | nested selection | `default` | no rule |
|---|---:|---:|---:|
| BT rearing | 6,174.9 | 6,296.6 | |
| BT spawning | 420.1 | 428.5 | 424.6 |
| CH rearing | 1,322.7 | 1,460.4 | |
| CO rearing | 4,218.7 | 4,318.6 | |
| GR rearing | 915.1 | 897.9 | |
| ST rearing | 447.8 | 397.5 | |
| WCT rearing | 1,452.0 | 1,428.8 | 1,431.3 |

For GR, ST and WCT the choosing on four folds does worse on the fifth than `default` does, as on #145's run;
their picks stand as the grid's reading, and each species file says what it can claim.

### At 1.96 SE

One standard error is a rule of thumb, not a test. Its sources are Breiman et al. 1984, who proposed it for pruning trees, as cited in Chen & Yang 2021, §1.3, since no copy is held; Hastie, Tibshirani & Friedman 2009, pp. 61 and 244, whose only rationale is that the curve "is estimated with error, and hence takes a conservative approach". Chen & Yang (2021, §6) find "no evidence
confirming that the 1se rule can consistently outperform the regular CV", with an SE that can be off by 100 % either
way; no unbiased estimator of K-fold cross-validation's variance exists (Bengio & Grandvalet 2004), and the usual
estimate is too small (Bates, Hastie & Tibshirani 2024). The threshold was fixed before the run (#79) and is kept. The
pick at 1.96 SE is read from the same tables (`knw_tune_repick()` on `data/tune/<key>_tune.csv`; each summary carries it
as `rule_recommended_196`, and from link's flow start, `default`'s width floor written as the MAD it stands for, as
`rule_recommended_flow_196`):

| species × stage | `default` behind the best, in SEs | pick at 1 SE | pick at 1.96 SE | from link's flow start, at 1.96 SE | rules within 1 SE → 1.96 SE, of |
|---|---|---|---|---|---|
| BT rearing | 2.91 | MAD ≥ 0.35, ≤ 10.49 % | MAD ≥ 0.1, ≤ 10.49 % | the same as from the width start | 241 → 1,698, of 8,385 |
| BT spawning | 1.73 | width ≥ 2, ≤ 25 %, Q1 within 500 m | `default` | MAD ≥ 0.041, ≤ 5.49 % | 97 → 6,759, of 7,095 |
| CH rearing | 2.51 | MAD ≥ 0.75, ≤ 9 %, Q3 within 1 km | MAD ≥ 1, ≤ 5.49 %, Q3 within 1 km | MAD ≥ 0.28, ≤ 5.49 %, the same exception | 102 → 2,011, of 6,149 |
| CO rearing | 2.50 | MAD ≥ 0.1, ≤ 5.49 %, Q3 within 2 km | width ≥ 1.5, ≤ 5.49 %, Q1 within 500 m | MAD ≥ 0.03, ≤ 5.49 %, Q1 within 1 km | 13 → 1,267, of 6,622 |
| GR rearing | 1.22 | width ≥ 1.5, ≤ 5.49 % | `default` (width ≥ 1.5, ≤ 3.49 %) | MAD ≥ 0.021, ≤ 3.49 % | 843 → 6,726, of 7,740 |
| ST rearing | 1.48 | MAD ≥ 0.5, ≤ 8.49 %, Q1 within 250 m | `default` | MAD ≥ 0.02, ≤ 8.49 % | 89 → 6,396, of 7,224 |
| WCT rearing | 1.41 | MAD ≥ 0.03, ≤ 25 % | `default` | MAD ≥ 0.03, ≤ 8.49 % | 104 → 7,215, of 7,224 |

Four of seven keep `default` at 1.96, each with a 1.96 region holding most of the grid, so the stricter bar cannot
separate the rules there; it does not say the records support `default`. Of the other three,
chinook moves to `default`'s 5.49 % limit with a 1 m³/s floor and the same exception, bull trout rearing keeps
`default`'s limit with a lower floor, and coho goes to `default`'s width and limit with a nearer exception. `data/thresholds.csv` carries each
rule's 1.96 pick as `rule_196` and per component whether it keeps the value as `holds_196`.

### Grades

The grade is published only where the curve behind it predicts held-out groups better than no rule on the curve's own
visits (the gate). In the grade logs (`scripts/logs/habitat/20261103_tune_run-20261103_0838-p20261103083846-*.txt`):

| species × stage | curve | no rule | grade |
|---|---:|---:|---|
| BT rearing | 6,031.8 | 6,414.8 | published |
| BT spawning | 400.4 | 403.9 | published (withheld on #145's run by 0.5) |
| CH rearing | 1,167.6 | 1,502.6 | published |
| CO rearing | 4,583.4 | 4,416.8 | withheld |
| GR rearing | 806.4 | 822.6 | published |
| ST rearing | 401.6 | 432.7 | published |
| WCT rearing | 1,546.1 | 1,430.4 | withheld |

### On link's minimal network

Both rules regenerated through link's steps on every group the species' habitat table covers (`data/compare/`, the
`door` structure, link's `stream`, which puts lines through wetlands through the same test as streams):

| species × stage | accessible km | `default` km | tuned km | change | lost | gained (by the exception) | graded km, `default` → tuned |
|---|---|---|---|---|---|---|---|
| BT rearing | 583,183 | 248,016 | 141,049 | −43.1 % | 108,307 | 1,340 (0) | 108,826 → 74,699 |
| BT spawning | 583,183 | 134,200 | 221,448 | +65.0 % | 0 | 87,248 (41,390) | 79,026 → 117,982 |
| CH rearing | 233,630 | 104,751 | 87,606 | −16.4 % | 31,788 | 14,643 (12,262) | 52,369 → 58,350 |
| CO rearing | 168,080 | 90,350 | 88,006 | −2.6 % | 10,929 | 8,586 (6,192) | no grade |
| GR rearing | 258,519 | 78,208 | 87,066 | +11.3 % | 312 | 9,170 (0) | 45,024 → 49,684 |
| ST rearing | 180,031 | 84,880 | 70,007 | −17.5 % | 22,192 | 7,320 (6,642) | 43,632 → 46,069 |
| WCT rearing | 35,245 | 20,613 | 24,416 | +18.4 % | 960 | 4,762 (0) | no grade |

The km are the minimal network's. Drawn on the full network with each segment reading its minimal parent's slope,
chinook rearing's rule loses 1,042 km through its near-river distance (`minimal_network_tuning.md`, link#462).

**Checks** (`data/compare/checks.csv`): FDIS detection on each rule's segments and on accessible segments outside them,
and the bcfishobs records FDIS does not hold (never scored) as records per km of the rule's habitat over its share of
accessible km. The visits overlap the ones scored, so the first is consistency, not a test; the ratio rewards a rule
for drawing less, so it is not a claim about extent.

| species × stage | FDIS detection, `default`: in / outside | tuned: in / outside | bcfishobs ratio, `default` → tuned |
|---|---|---|---|
| BT rearing | 16.9 % / 6.3 % | 21.4 % / 8.0 % | 2.47 → 5.28 |
| BT spawning | — | — | 3.02 → 2.40 |
| CH rearing | 14.2 % / 2.0 % | 17.6 % / 1.1 % | 2.46 → 3.19 |
| CO rearing | 29.1 % / 12.1 % | 32.9 % / 8.7 % | 1.84 → 1.93 |
| GR rearing | 15.4 % / 4.7 % | 14.7 % / 3.8 % | 3.55 → 3.25 |
| ST rearing | 4.5 % / 0.5 % | 5.6 % / 0.2 % | 2.26 → 2.82 |
| WCT rearing | 31.5 % / 24.1 % | 30.8 % / 19.8 % | 1.54 → 1.47 |

## The question

link's `default` draws habitat as on/off at a size floor and a gradient maximum per species and stage, set from
bcfishpass and the literature. #28 and #54 tuned two of those rules one species at a time on the 55 groups link had run.
A province-wide `default` run makes one build possible: which rule does the electrofishing evidence support for each
species and stage, how far can each value move before the data can tell, and what does a segment just inside or just
outside a cut deserve?

## Evidence

FDIS electrofishing site visits (`fdis_export.md`), placed on link's segments: 51,587 visits, 45,529 kept on a segment,
one row per visit and species. `fdis_export.md`, "Placement", gives each drop. bcfishobs plays no part in placement, but
link's full network breaks streams at bcfishobs observations, 29 % of them FDIS's own for the twelve species codes
link modelled on #92's build (64,735 of 225,153). The row carries catch, size classes, presence and whether an absence is blocked by a code that
could hide the species (`knw_fdis_species()`). Each visit carries link's access code and habitat flags per species
(re-gated on `streams_access`), wet's annual flow by source (`modelled_discharge.md`; the default, `pick`, is PCIC's
routed runoff on 86.7 % of kept visits and wet's water balance on 13.3 %), the width link reads on an unmeasured
stream, regulated reach, natural barriers downstream, and walks to the first river of 1–50 m³/s on each flow source,
each ending at a double-line river's bank. Presence-only bcfishobs records never score a rule; they give the outside
check. The Fish Data Submission workbooks add 871 placed sites, 92 with electrofishing effort.

### Which gradient is scored

Rules and curves read the gradient of the link segment a visit sits on (`segment_gradient`), the gradient link applies
a rule to; the whole Atlas line's (`fwa_gradient`) is a sensitivity. Al chose it on 2026-10-27 (#92), after two
measurements on link's full network of that date (`data-raw/segment_gradient_check.R`,
`scripts/logs/habitat/20261027_segment_gradient_check.txt`):

- **On the full network the segment at a visit depends on the catch.** A visit that caught a species link models is
  usually a bcfishobs observation, so its segment often starts there: on the stream branch (29,335 visits), 86.2 % of
  visits with fish against 10.2 % of empty ones, with median segments of 113 m and 305 m. The gradient's gap from the
  Atlas line's does not follow the catch (median 0.0083 either way), but by each species' own outcome it is smaller
  where the species was present for CO, GR, ST and WCT. That is why the published run is on the minimal network, where
  the shares are 3.4 % and 3.0 %.
- **link does not cut at `default`'s cut-offs.** Over 9,997,708 stream-branch segments, the count in the half-point band
  below each rearing or spawning maximum is 0.99–1.03 times the count above it.

## Method

The method is the methodology article, "Tuning fish habitat definitions with fish sampling records"
(<https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html>, `vignettes/tuning-method.Rmd`, #93):
every step, what it does and why, with each number that shapes a result in `inst/method/settings.csv`, where its value
lives and whether it has been tested. `scripts/0320`'s header keeps the analysis spec beside the code.

## How the picks moved across runs

Each run scored the same visits from #92 on; what moved between them is what the visits read.

| species × stage | #92's pick (2026-10-27) | km vs `default` | #145's pick (2026-11-04) | km | published (2026-11-13) | km |
|---|---|---|---|---|---|---|
| BT rearing | MAD ≥ 0.1, ≤ 30 % | −23.7 % | MAD ≥ 0.1, ≤ 25 % | −23.5 % | MAD ≥ 0.35, ≤ 10.49 % | −43.1 % |
| BT spawning | width ≥ 2, ≤ 13 %, Q1 within 500 m | +49.5 % | width ≥ 2, ≤ 11 % | +23.8 % | width ≥ 2, ≤ 25 %, Q1 within 500 m | +65.0 % |
| CH rearing | MAD ≥ 0.75, ≤ 11 %, Q3 within 1 km | −15.9 % | ≤ 13 % | −14.1 % | ≤ 9 % | −16.4 % |
| CO rearing | MAD ≥ 0.1, ≤ 5.49 %, Q3 within 2 km | −2.3 % | the same | −3.2 % | the same | −2.6 % |
| GR rearing | width ≥ 2, ≤ 5.49 % | +3.4 % | width ≥ 1.5, ≤ 5.49 % | +11.1 % | the same | +11.3 % |
| RB rearing | width ≥ 3, ≤ 30 % | −17.4 % | retired: not modelled | | not modelled | |
| ST rearing | MAD ≥ 1, ≤ 8.49 %, Q1 within 250 m | −27.0 % | the same | −24.6 % | MAD ≥ 0.5 | −17.5 % |
| WCT rearing | MAD ≥ 0.03, ≤ 25 % | +18.0 % | the same | +19.1 % | the same | +18.4 % |

- **#92's run** (link 0.66.0's full network, `fresh_default_20261017`, wet's 2026-10-19 flows; compared against link
  0.68.3's `default` config) first scored the segment
  gradient on #91's placement. Six keys passed the grade gate; coho and westslope cutthroat did not, as on every run
  since.
- **#145's run** (link 0.78.2's full network, wet's 2026-10-24 flows) moved three picks outside #92's region (bull
  trout spawning, chinook, grayling), withheld bull trout spawning's grade by 0.5, and retired rainbow trout, which the
  build does not model (its last rule, `width>=3|g<=0.3|none`, is in git history).
- **The published run** (the minimal network) is the section above. Its accessible km match #145's within 2 km per key:
  the two networks hold the same streams, cut in different places.

**Where the km move** (#92's run; its `change.csv`, in git history). The loss is the size floor: segments that pass `default`'s width test
and fail the tuned floor with no exception (BT rearing 61,172 of 69,699 km lost, CH 24,250 of 30,477, ST 21,562 of
24,556), then through-wetland lines. The gains are the exception (most on order-1 streams), the raised limits and the
flow floors; connectivity and the overlay move under 1,400 km for every key. The tuned chinook rule trades small
low-grade streams for the near-river exception: its graded km rose though its km fell. Since #112 `0330` compares
`default` and `door` alone unless `STRUCTURES=all`, so the `free` and `door_wetland` figures in the species files are
#92's.

**Floodplain** (#65's run of 2026-10-19, on that day's picks, of which BT rearing's and chinook's are the
published rules, read on an earlier build; `data/compare/floodplain.csv` keeps its rows
but RB's, which #145's promotion removed and git history keeps): hectares of 30 m
floodplain beside each rule's habitat, each cell owned by its nearest segment (`knw_floodplain_ha()`), on the groups the
floodplain catalog covers. The floodplain fell less than the km for BT rearing, CO, RB, ST and WCT, so the streams those
rules dropped carried less floodplain per km than the habitat `default` draws.

| species × stage | catalog groups | beside `default` habitat (ha) | beside tuned (ha) | change | change in km, same groups |
|---|---|---|---|---|---|
| RB rearing | 23 | 663,464 | 560,759 | −15 % | −20 % |
| BT rearing | 22 | 746,145 | 565,706 | −24 % | −37 % |
| BT spawning | 22 | 354,423 | 275,002 | −22 % | −19 % |
| CH rearing | 16 | 426,681 | 340,929 | −20 % | −19 % |
| CO rearing | 10 | 272,429 | 242,163 | −11 % | −14 % |
| GR rearing | 3 | 96,530 | 96,530 | 0 | |
| ST rearing | 4 | 108,807 | 74,948 | −31 % | −45 % |
| WCT rearing | 4 | 122,584 | 117,691 | −4 % | −24 % |

## Limits

- **Juveniles, electrofished, on the stream branch.** Spawning has a response for char only, and that one is thin.
  River polygons, wetlands and lakes keep `default`'s tests under every rule.
- **The score rewards separation, not extent** (as #54 said): the tuned rules are narrower than `default` where the
  floor moves up.
- **Thin rows, and the rows with no grade.** ST (90 detections, 11 groups) and WCT (6 groups) carry their labels. CO
  and WCT publish a rule and no grade: their curves predict held-out groups worse than one constant rate, so they could
  not rank segments. #73's measurement of steelhead's curve (one group holding a third of its detections) has not been
  repeated.
- **The grade off the stream branch is an extrapolation.** The curve was fitted on stream-branch visits; a
  river-polygon segment often reads it at 0 m from the river it is part of and at flows few visits had. On #73's
  grades, CH's river-polygon lines are 43,497 of its 224,459 graded km and 31,542 of them grade 0.8 or more, against
  9,684 of the stream branch's 147,668; off the stream branch is 24–36 % of each key's graded km (#65), so
  `habitat_grade/v1` carries `stream_branch`. The reference rate is taken over the stream branch, because over every
  segment river polygons would make up 66–89 % of the top 5 % for CH, CO, ST and WCT and raise it 1.4 to 4 times.
- **Distance is to the river's bank.** The walk (`inst/sql/ch_dist_profile.sql`) ends where a tributary meets a
  double-line river, by fresh 0.42.0's rule; checked against fresh's own walk on BULK (`data-raw/walk_bank_check.R`,
  2,460 starts), 0 differ by the bank rule. Against #65's centreline walk the correction is positive on 67 % of found
  starts, by a median 31.8 m (largest 599 m). A distance of 0 still occurs on river-polygon lines and at the bank,
  where the curve is read past its data (within 1 m of it on an earlier run's grades: BT rearing 53,897 km, CH 51,257).
- **Width rules leave unmeasured first-order streams ungraded**: fwapg models width only where `stream_order > 1`, so
  graded km under a width rule (GR, BT spawning) leave out every first-order stream with no measured width.
- **One link run, one flow load.** Every grade table records the link run and flow load it was read on, and `0325`
  refuses to publish when the live table's comment names another load.
- **The access gate.** Grades and the comparison are gated on `streams_access`, not the habitat tables' `accessible`
  (link#349), and the cross-tabulation is ledgered per run.
- **Regenerated, not stored.** The comparison's `default` is fresh's predicate rerun, which differs from the flags link
  stores (`compare.csv`, `stored_vs_default_differ_km`); the stored flags are never the reference (`CLAUDE.md`, "link's
  CH rearing").
