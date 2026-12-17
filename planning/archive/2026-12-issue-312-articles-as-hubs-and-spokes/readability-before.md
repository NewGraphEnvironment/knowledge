# Blind readability pass, before (#312)

An `Explore` agent given only the rendered text of the four tuning articles (method, chinook rearing, stream splits,
Bayesian practice) at the baseline (2026-12-17), with move 12's brief (`planning/archive/2026-11-issue-231-*/readability-before.md`)
widened to the fourth article. Its reply, verbatim:

I read only the four files, from start to finish. In the citations below, "file:line" uses these short names:
- **M** = <scratch>/before/tuning-method.txt
- **C** = <scratch>/before/tuning-chinook-rearing.txt
- **S** = <scratch>/before/tuning-stream-splits.txt
- **B** = <scratch>/before/tuning-bayesian-practice.txt

---

## 1. Terms used before they are explained (or never explained)

### M (tuning-method)

**Used before they are explained (explained later in M):**
- "FDIS" M:99 (pipeline box). Expanded at M:200.
- "PCIC" M:105. Expanded at M:286.
- "bcfishobs" M:114. Named at M:259 but not said what it is; "observations" M:268 and the lineage box "bcfishobsfishobservations" M:633 only hint at it.
- "fwapg" M:120. Explained at M:222 ("held in a database by fwapg").
- "wet" M:127. Explained at M:283 ("the R package wet").
- "flow" / "carries at least 0.75 m³/s" M:79. Stream size by flow first appears here; flow is only explained in step 4 (M:281).
- "Snap" in "Snap search radius" M:239 and "Edge type never snapped to" M:245. The prose says "moved onto" (M:220); "snapped to" is a table column at M:716.
- "6010 edge type" M:245. Explained only at M:694 ("lines that carry a stream across a watershed group's boundary (edge type 6010)").
- "stream-line site" M:261 and M:266. "stream line" is only defined at M:1010 ("not in a river polygon, a wetland of 1 ha or more or a lake of 100 ha or more").
- "walk" M:336, M:353, M:356. Explained at M:1198.
- "hops" M:356. Explained at M:1199.
- "standard error" M:391. Explained at M:871–875.
- "SE" M:421, M:423. Expanded at M:872.
- "cloglog" M:419, M:430. Explained at M:1202.
- "coefficient" M:430. Explained at M:1201 (the scale only).
- "Trial run" M:428. Introduced at M:397 and defined again at M:1200.
- "door" M:548. Explained at M:1204–1207.
- "Through-wetland structure" M:548. Explained at M:1203.
- "Source"/"inherited"/"convention"/"measured" M:1187–1191. Defined just before the table, but "inherited" is already implied at M:37.
- "the Bulkley" M:522. Used with no word saying it is a watershed group; the table caption at M:703 uses "BULK".

**Never explained in M:**
- "BC Freshwater Atlas" M:25–26 (only cited, M:221)
- "parameter sets" M:36–37
- "config" M:44
- "life stage" M:56
- "access" M:308
- "6 species and life stages with enough records" M:82–83: "enough" is never defined
- Pipeline diagram node labels M:91–195: "pipeline", "cluster_src", "cluster_leg", "x_fdis", "x_fwa", "x_pcic", "l_link", "x_obs", "l_knowledge", "l_fwapg", "l_wet", "l_fresh", "s1"…"s11", "s1->s2"… The run-together labels "Putting sites on thestream map" M:134, "How much water eachstream carries" M:148 and "Checking the choiceis not luck" M:174 are also never explained
- Lineage diagram labels M:572–688: "lineage", "cluster_leg", "l_source", "source", "fdis", "sites", "fwa", "atlas", "pcic", "cross", "obs", "segs", "flow", "evid", "cmp", "tune", "pub", "fdis->sites", etc.
- "knw_fdis_quality()" M:207 and every other function name (M:233–234, M:274–275, M:318–322, M:367–368, M:402–403, M:485–486, M:528–530, M:564–565)
- "no-value code" / "9999" M:212
- "A survey loaded twice" M:202–203: "survey" is never set against "site visit"
- "in a form the Atlas can check" M:223–224
- "fwa_streams_20k_50k" M:236
- "blue line and measure" M:237
- "unconfirmed pick", "code-confirmed pick" M:241, M:243
- "1:50k code" M:247
- "basin" and "1:50k code digits below the basin that, all zero, mark a code not checked" M:249–250
- "the check" M:247
- "fresh_default_minimal.streams; streams_access; streams_habitat_<species>" M:278–279
- "New Graph's fork of fwapg" M:287–288: neither "New Graph" nor "fork" is explained
- "water balance" M:291
- "on a stream's own line" M:290
- "Water Survey of Canada gauges" M:292
- "VIC-GL" M:301
- "Raven" M:301
- "discharge.fwa_v1_segment_monthly" M:302
- "Routed flow" M:304
- "ratio" M:304
- "SCHEMA" M:324
- "visits_link.csv; visits_species.csv; walks.csv" M:326
- "Width model control: least share within 5 %" M:328: "width model" is never explained
- "parent" / "Edge types a parent's flow is never taken from" M:330
- Edge-type codes "1100, 1150, 1300, 1350, 2300" M:330–331 and M:333–334
- "1400, 1450" M:353–354
- "1000, 1100, 2000, 2300" M:407
- "1000, 1050, 1100, 1150, 2000, 2100, 2300, 1250, 1350" M:546
- "FWA edge type" M:331: "FWA" is never expanded
- "a dam's regulated reach" M:333
- "Degree of regulation" M:348
- "wetland branch", "lake branch" M:342, M:344
- "Natural barrier classes downstream: GRADIENT, FALLS, SUBSURFACE_FLOW, USER_DEFINITE" M:350–351, especially "USER_DEFINITE"
- "parameters_habitat_thresholds.csv" M:370
- "which data set the record comes from" M:394–395: what the "data sets" are is never said
- "the evidence" M:405, M:467, M:488
- "the grid" M:405, M:467
- "<key>" M:405, M:467–468, M:489
- "Fold seed" M:413, "Group folds" M:415: "fold" is never explained in M
- "fe" M:417
- "Prior spread" M:419: "prior" is never explained in M
- "deviance" M:428
- "Least groups with both outcomes to fit" M:433
- "underpowered" M:434
- "Maturity codes that count as spawner evidence: IM, M, MT, SP, ST" M:436: none of the five codes, and not "spawner evidence"
- "Length counted as a large spawner" M:438
- "pick" M:440
- "Walk targets on a lake or regulated river excluded: FALSE" M:442
- "Open work: #70" M:446–447 and every issue reference: "#91" M:1148, "#120" M:1154, "#92" M:1158, "#70" M:1159, "#121" M:1176, "#226" M:1181, "link#463" M:1138, "link#441" M:1163, plus the issue column M:1242ff
- "split 4 other ways" / "4 other splits" M:452–453, M:457
- "redraws" M:455
- "came back" M:456
- "1,323 against 1,460" M:461: the unit is not given
- "<key>_seeds.csv; <key>_honest.csv; <key>_summary.csv" M:467–468: "honest" is never explained
- "Extra fold seeds" M:470
- "Group bootstrap resamples" / "Bootstrap seed" M:472, M:474: "bootstrap" is never explained
- "Smooth basis sizes" M:496
- "Grade reference quantile: 0.95 quantile" M:498
- "Grade class breaks" M:500
- "Offset before the log of distance" M:504
- "gradient" M:506
- "segment_gradient" M:411
- "mad_pick" M:509
- "channel_width" M:512
- "dropping rearing that has no spawning nearby" M:521–522 (what "nearby" means)
- "Connectivity bridge distance" / "Connectivity bridge slope" M:539, M:541
- "Comparison check" M:535
- "reported" M:550
- "discharge_source" / "unset" M:554–555
- "habitat_grade/v1" M:568
- "data/thresholds_groups.csv" M:568
- "BULK" M:703
- Site-visit IDs such as "117123_15_1" M:718 (the format)
- Atlas stream IDs such as "360818287" M:722
- "Pine Creek" M:818: why this named stream matters is not said
- "the Atlas" vs "tributary" code M:1146
- "river polygon" M:1010
- "of a usual fished area" M:1011
- "with no code that could hide it" M:1012
- Table column headers "kept", "stream line", "fished area", "where expected", "not hidden", "no barrier", "scored", "groups scored" M:1020–1034
- "where link expects the species" M:1012
- "access gradients" M:1155
- "rank correlation" M:1170
- "one step of its own limit" M:1175
- "commit 4590e2f" M:1142 and "commit fca3e3e5" M:2083
- "inst/method/settings.csv" M:1214
- "PostgreSQL" M:2076
- "(why)" M:71, M:265 and "(how a site is placed)" M:227: link stubs with no text behind them
- "Bayesian practice" M:899
- "the chinook rearing article" M:83–84

### C (tuning-chinook-rearing)

**Used before they are explained:**
- "recommended habitat definition" C:35–36. Not said until the C:176 table that it is the one "Chosen at 1 SE".
- "grade" C:49. Glossed at C:49–50 and again differently at C:251–252.
- "close call" C:140. Glossed in place.
- "SE" C:176. Expanded only in the footnote at C:204.
- "sets" C:218. Explained at C:339 ("split into 5 sets").
- "standard error" C:140, C:151, C:155. Only expanded as "SE: standard error" C:204; the idea itself is never explained.
- "score" / "Scores carry error" C:138. Explained only at C:340–341.
- "fresh" C:345. Never said what it is in C; it appears only as "Run by: fresh".

**Never explained in C:**
- "default config" C:19–20
- "average flow" C:29 (how it is measured comes only in the Flow row, C:311–319, which uses its own unexplained terms)
- "the map" C:41 (no map in the text)
- "orange", "green" C:42, C:44
- "link's step that keeps rearing only where it connects to spawning" C:46–47
- "the switch at the top right" C:48–49
- "none on stream lines" C:79, C:198: "stream lines" is never explained
- "the comparison" C:102, C:247
- "all of link's steps" C:104, C:347
- "a usual fished area" C:107
- "reachable stream, river and wetland lines" C:107
- "stream order", "first-order stream", "parent is order 5 or more" C:115–116: "parent" is never explained
- "if its width is mapped" C:117–118
- "A model fitted after the choice" C:120 (left unnamed)
- "one standard visit" C:123
- "The fit is shown at six distances" C:127
- "another draw of watershed groups" C:138
- "2.5 standard errors behind it" C:151
- Figure colours "Dark blue", "light blue", "white", "orange ring" C:154–158
- "width floor" C:161
- "A stricter bar" C:163: "bar" is never explained
- "95 % interval" C:164
- "Bold: differs from link's" C:204 (bold is not visible)
- "thresholds table (data/thresholds.csv, column rule_196)" C:207
- "4 other random splits into sets" C:218
- "200 redraws of the groups" C:232
- "a steady shape; an unsettled slope limit" C:238
- "River polygons" C:244
- "near-a-river pair" C:248
- "top twentieth of reachable stream segments" C:252
- "Lakes keep their own condition" C:253–254
- "stream-order exception" C:268
- "a river's bank" C:275
- "(More)" C:298, C:307, C:325, C:341, C:357
- "ordinary stream lines" C:294
- "no code in the catch that could hide chinook" C:294–295
- "groups where link expected chinook when the tuning ran" C:295–296
- "1:50k tributary code" C:304
- "the Atlas's crosswalk" C:304–305
- "wet" C:311
- "PCIC" C:313 (never expanded)
- "VIC-GL" C:313
- "Raven" C:314
- "a crosswalk in New Graph's fork of fwapg" C:315–316
- "fork" C:316
- "water balance" C:317
- "on a stream's own line" C:318
- "link's minimal network" C:37–38. Glossed in place, but "barriers" and "hand-mapped habitat" are not.
- "Kirsch et al. … (2014, 42)" C:8–10: the page-number form

### S (tuning-stream-splits)

**Used before they are explained:**
- "full network" S:20. Its extra cuts are spelled out at S:92–97.
- "crossings" S:22. "road and rail crossings" at S:60.
- "fish records" S:22 (title S:1). Means bcfishobs records, explained at S:94–97.
- "hand-mapped habitat" S:22. "stretches whose habitat has been mapped by hand" at S:93–94.
- "minimal segment it lies in" S:28–29. "minimal parent" is defined at S:190–191.
- "the tunings compared in this article" S:49–50. The four tunings are only laid out at S:187–192.

**Never explained in S:**
- "stream order" S:40, S:48
- "Esri World Topographic Map and World Shaded Relief" S:42
- "thresholds table" S:57–58
- "research notes" S:85, S:302
- "Atlas line" S:90–91, S:116, S:230
- "the build used here" S:95
- "bcfishpass" S:99 (what it is)
- "a tuned limit" S:125, S:137
- "Electrofishing visits … on three of link's networks" S:151–152
- "link 0.66.0's, link 0.78.2's and link 0.78.1's" S:158: which version is minimal and which is full is not said
- "dark", "light" S:152–153
- "in chinook's range" S:160–161, "species range" S:188
- "score" / "lower is better" S:172 (what the score measures)
- "standard error" S:174
- "verdict" S:241
- "close call on the full network's records" S:200 (the phrase "on X's records")
- "the 6 other species and stages both networks could fit" S:279–280
- "a separate check, on the Atlas line each visit lies on" S:281–282
- "Builds" S:288
- "logs" S:305
- "wet" S:308
- "PCIC" S:310
- "New Graph's fork of fwapg" S:310–311
- "full segment" S:271
- "Line width follows stream order" S:40

### B (tuning-bayesian-practice)

**Used before they are explained:**
- "prior" B:28 and "posterior" B:29–30. Glossed in place.
- "publishing test" B:33. Explained at B:71–73.
- "link's minimal network" B:36–37. Explained at B:419–423 and in Terms B:520.
- "link" B:36. Explained at B:43–44.
- "glossary" B:38. Headed "Terms" at B:481.
- "standard error" B:64, B:99. Defined only in Terms, B:557.
- "the curve" B:68. Glossed in place.
- "grade" B:71. Defined at B:397 and B:514.
- "regularising prior" B:128. Explained at B:268.
- "Cauchy" B:131. Explained at B:282–284.
- "complementary log-log" B:131. Explained at B:274–277.
- "reference level" B:172. "the prior's centre" at B:380.
- "pooled" B:149. Explained at B:312–315.
- "separation" B:272. Explained there and in Terms B:553.
- "effort" B:50. Glossed as "area fished" in place.

**Never explained in B:**
- "the methodology article" B:17
- "grid" B:42
- "regression" B:48
- "the data set the record comes from and its period" B:50–51: what the data sets and periods are is never said
- "near-river exception reaches less than 200 m" B:67
- "logit" B:132
- "Fixed in the scorer" B:151
- "point comparison" B:164
- "most common one" B:173
- "the strict form" B:217
- "clusters" B:209
- "the published table" B:247
- "constant" B:281
- "logistic regression coefficients" B:280
- "fallback … for a fold whose usual fit would lose a term" B:305–306: "lose a term" is never explained
- "no simulation of what the prior implies for the catch" B:303
- "Spawning counts spawner evidence rather than a catch" B:339–340
- "westslope cutthroat trout" B:334, B:368, B:453: never introduced as a tuned species
- "a spread of base rates" B:345
- "offset" / "log of exposure" B:388, B:390
- "repeat visits" B:399
- "stream branch" B:425
- "earlier and current builds" B:415–418, B:427
- "slope class" B:512
- "slopes only where a species' access changes" B:511
- "smooths" B:454
- "penalised splines" B:474
- "the smoothing library's penalty scale" B:475
- "nested" B:449
- "#203" B:445, "#186" B:452, "#70" B:462, "#120" B:438, "link#463" B:434
- "commit fca3e3e5" B:478

---

## 2. One thing, several names

### M
- **The habitat definition** is called "habitat definition" (M:10), "thresholds" (M:11, M:14), "spawning and rearing limits" (M:35), "parameter sets" (M:36–37), "a value in a config" (M:44), "link's default configuration" (M:277–278), "link's parameters_habitat_thresholds.csv" (M:370) and "rules" (knw_compare_rules M:528, knw_rule_in M:368).
- **The near-river allowance** is called "any allowance its biology adds" (M:57–58), "chinook rearing's allowance for small streams within a set distance of a large river" (M:58–59), "an allowance for small streams close to a big river" (M:362–363), "Near-a-river allowance" (M:380) and "near-a-river" (M:425). Rivers are "large river" (M:59), "big river" (M:363) and "rivers of each size" (M:309).
- **Stream size** is called "smallest stream" (M:57), "minimum stream sizes" (M:361–362), "Average-flow floors" / "Channel-width floors" (M:373, M:375), "how much water each stream carries" (M:281), "wide" (M:77) and "carries" (M:79).
- **Flow** is called "flow" (M:283), "streamflow" (M:108, M:286), "discharge" (M:302, M:554), "Routed flow" (M:304), "PCIC's flow" (M:289), "PCIC VIC-GL runoff routed by Raven" (M:301), "mad_pick" (M:509) and "pick" (M:440).
- **wet's water balance** is called "wet's estimate" (M:290), "wet's own water balance" (M:291) and "the balance's" (M:304, M:1389).
- **The sampling unit** is called "site visits" (M:202), "A survey" (M:203), "visits" (M:228), "placed visits" (M:237), "sites" (M:314), "kept sites" (M:293), "placed sites" (M:1168), "electrofishing visits" (M:545) and "records" (M:14, M:1001).
- **"fish records" means two things.** It means FDIS electrofishing in the title (M:1) and at M:14 and M:197. In the article title cited at M:1139, "Splitting streams at fish records", it means the bcfishobs observations ("where … have been observed", M:258–259; "observations", M:268).
- **"the Atlas"** is also "BC Freshwater Atlas" (M:25), "Freshwater Atlas" (M:220–221), "FWA" (M:331) and "Atlas stream" (M:710).
- **"line"** means an Atlas feature ("whole Atlas line the segment was cut from", M:310), a stream line as opposed to a polygon or wetland (M:1010), "a stream's own line" (M:290) and "blue line" (M:237). Related words are "segment", "stretch" (M:42, M:1153) and "reach" (M:333).
- **"part"** means one of the three components of a habitat definition ("changes the fewest parts", M:393, M:876; "all three parts at once", M:456). It also means a subset of watershed groups ("leaving out one part of the groups … each part in turn", M:453–454; "on the parts left out", M:461). It also means a region: "parts of the province" (M:17–18).
- **"step"** means a pipeline step (M:88, M:1007), one of link's own processing steps (M:518), a hop as "one step of it" (M:1199), a grid increment ("one step of its own limit", M:1175) and a cloglog unit ("a step of 1", M:1202).
- **"source"** is a table column (M:1187, M:1224), a value in that column ("source", M:1367, M:1382, M:1680), "Flow source" (M:440), "its package or source" (M:89), the lineage node "source" (M:578), "a published source" (M:1188) and "discharge_source" (M:554).
- **"test"/"tested"** means checking thresholds against records ("tests those thresholds", M:14), a habitat definition's threshold check ("the habitat definition's test", M:520; "slope test", M:80), and a setting run again on another value ("Tested says whether…", M:1190–1194). M:1190–1194 explicitly separates "tested" from "tuned".
- **"model"** means link ("The model we tune is link", M:22), "a habitat model" (M:12), the scoring regression ("The model also accounts for…", M:393–394), what bcfishpass "models" (M:31) and the curve (M:478–481).
- **"split"** means re-running with "groups split 4 other ways" (M:452), which is the same thing as "Extra fold seeds" (M:470). Elsewhere it is the stream-cutting sense in the cited title "Splitting streams" (M:1139).
- **The group-resampling check** is called "200 random redraws of the groups" (M:455), "Group bootstrap resamples" (M:472) and "Bootstrap seed" (M:474).
- **The leave-one-part-out check** is called "leaving out one part of the groups, choosing on the rest and scoring the choice on the part left out" (M:453–454) and "<key>_honest.csv" (M:468).
- **The candidate set** is called "candidate habitat definitions" (M:81–82, M:358), "thousands of habitat definitions" (M:360) and "the grid" (M:405).
- **The joined site data** is called "the evidence" (M:405), "0310-evidence-build.R" (M:318), "each site with its segment" (M:655–657) and "Joining each site to its segment" (M:306).
- **Close-call width** is called "one standard error" (M:391), "1 SE" (M:421), "Close-call width" (M:421), "rule of thumb" (M:880) and "a convention" (M:885). The stricter version is "Stricter close-call width" (M:423) and "the stricter reading" (M:895).
- **The trial run** is also "knw_tune_smoke()" (M:402).
- **The grade's slope** is called "gradient" (M:506), "segment_gradient" (M:411) and "slope". "GRADIENT" (M:350) and "access gradients" (M:1155) are separate meanings of "gradient".
- **Edge-type units** are written "edge type" (M:245, M:1963) and "FWA edge type" (M:331 and others).
- **Hand-mapped habitat** is "hand-mapped habitat" (M:73, M:265) and "the habitat mapped by hand in link" (M:520–521).
- **The Bulkley group** is "the Bulkley" (M:522) and "BULK" (M:703).
- **The wetland treatment** is "Through-wetland structure" (M:548, M:1203–1204) and "door" (M:548, M:1205), and in the comparison "reported" (M:550).
- **Where link expects a species** is "where link expects the species" (M:1012) and "where expected" (M:1026).
- **Wetland and lake lines** are "a wetland branch" / "a lake branch" (M:342–344) and, in M:1010, "a wetland of 1 ha or more or a lake of 100 ha or more".
- **The selected definition** is "choice" (M:392), "chosen" (M:517), "winner" (M:451) and "tuned threshold" (M:60).

### C
- **The selected definition** is "the recommended habitat definition" (C:35–36), "Recommended" (C:63), "Chosen at 1 SE" (C:176), "the chosen habitat definition" (C:227), "the choice" (C:149) and "The records support…" (C:28).
- **link's definition** is "link's current fish habitat definition" (C:13–14), "link now" (C:61, C:174), "link's" (C:37), "link's habitat definition on stream lines" (C:157–158) and "its default config" (C:19–20).
- **The near-river allowance** is "the near-a-river allowance" (C:144), "Near a river" (C:77), "the flow-and-distance allowance" (C:269–270), "near-a-river pair" (C:248) and "1 km allowance" (C:126). The bcfishpass rule is instead called an "exception" (C:119, C:267–268), "the stream-order exception" (C:268).
- **Stream size** is "Smallest stream" (C:65), "flow floor" (C:143), "width floor" (C:161), "channel width" (C:67) and "average flow" (C:29).
- **"crosswalk" means two different things.** It is the 1:50k-code-to-Atlas lookup ("the Atlas's crosswalk", C:304–305) and the PCIC-flow-to-Atlas transfer ("a crosswalk in New Graph's fork of fwapg", C:315).
- **"the grade"** is "the use to expect on each segment, from 0 to 1" (C:49–50). Later it is "the use to expect on a segment from 0 to 1, where 1 is as high as the top twentieth of reachable stream segments" (C:251–252).
- **The resampling words** are "4 other random splits into sets" (C:218), "Chosen on four sets, scored on the fifth" (C:225), "200 redraws of the groups" (C:232) and "another draw of watershed groups" (C:138). "Sets" are the groups split into 5 (C:339).
- **Close-call width** is "at one standard error" (C:155), "1 SE" (C:176), "A stricter bar" (C:163), "each bar" (C:172) and "1.96 standard errors" (C:156).
- **Where distance is measured from** is "distance downstream to a river" (C:124), "the distance to a river's bank was measured from each site" (C:275), "measured from the bottom of each segment" (C:273–274) and "each segment's downstream end" (C:276).
- **"line"** appears as "stream lines" (C:79), "ordinary stream lines" (C:294), "stream, river and wetland lines" (C:107), "lines through wetlands" (C:104–105) and "Lines drawn through wetlands" (C:245–246). "River polygons" (C:244) are set against "river … lines" (C:107).
- **The sampling unit** is "sites" (C:89, C:106) and "visit" (C:123).
- **The 1.96 choice** is "Chosen at 1.96 SE" (C:178) and "column rule_196" (C:207).
- **The scoring measure** is "Scores" (C:138), "score above the best" (C:154) and "The score adds up how far each prediction was from what the crew found" (C:340–341).
- **The curve** is "A model fitted after the choice" (C:120) and "The fit" (C:127); the word "curve" is not used.

### S
- **Cutting** is "cut" (S:17), "Splitting" (title, S:1) and "starts a segment of its own" (S:147–148).
- **"fish records" means two things.** It means bcfishobs records ("records of the species link models … drawn from bcfishobs", S:94–97). It also stands for electrofishing catches ("some cuts fall exactly where fish were caught", S:17–18; "a cut at a catch", S:88; "An electrofishing visit that caught fish is often such a record", S:104). Separately, "the Province's fish sampling records" (S:75) means FDIS.
- **The minimal slope on full segments** is "the minimal segment it lies in" (S:28–29), "minimal parent" (S:190), "the minimal-network segment it lies within" (S:191), "each segment's minimal-network slope" (S:39–40) and "the slope of the minimal-network segment it lies within" (S:135–136).
- **The slope threshold** is "slope limit" (S:19), "steepest slope" (S:14), "a tuned limit" (S:125), "a chosen limit" (S:292) and "Slope limit chosen" (S:198).
- **The habitat definition** is "habitat definition" (S:12–13), "thresholds" (S:25), "recipe" / "config, a few tables and settings files" (S:54–56), "one row of its thresholds table" (S:57–58), "the tunings" (S:49) and "four tunings' choices" (S:303–304).
- **The near-river allowance** is "how close a large river must be for a smaller stream to count" (S:15–16), "the allowance near a large river (how large the river, and how close)" (S:178–179), "allowance for small streams near a large river" (S:240) and "the allowance near large rivers" (S:265–266).
- **Networks** are "full network" / "minimal network", "three of link's networks" (S:151–152) given as versions (S:158), "build" (S:95, S:288) and "stream network" (S:56).
- **Hand-mapped habitat** is "hand-mapped habitat" (S:22) and "stretches whose habitat has been mapped by hand" (S:93–94).
- **The sampling unit** is "visit" (S:104 and on), "site" (rare) and "records".
- **The species range** is "species range" (S:188) and "chinook's range" (S:161).
- **The methodology article** is "how the tuning works" (S:80, S:262), "the methodology article" (S:282, S:313) and "the methodology article's limits" (S:282).

### B
- **The near-river allowance** is "an exception for small streams near a large river" (B:45–46) and "near-river exception" (B:67, B:116). M and C call this the "allowance".
- **The threshold set** is "thresholds" (B:7), "the few limits" (B:8), "a floor on stream size, a ceiling on slope" (B:44–45) and "habitat definition".
- **The regression** is "The scorer" (B:48), "a regression" (B:48), "the usual fit" (B:306), "the no-habitat-definition side, which runs through the scorer" (B:379–380) and "the model" (B:207).
- **The curve** is "the curve" (B:68), "a second model" (B:67–68), "a smooth surface" (B:68), "Today's curve" (B:455) and "a pooled curve" (B:452).
- **Effort** is "the area fished (the effort)" (B:49–50), "effort" (B:219), "a fixed exposure (an offset)" (B:388) and "exposure" (B:390).
- **The group term** is "base rate" (B:54), "its own base rate" (B:321), "own refitted base rate" (B:347, B:456) and "the groups … Fixed in the scorer" (B:151).
- **The penalty** is "penalty" (B:29, B:295), "Ridge regression" (B:298, B:530) and "finds the single most probable value" (B:295–296).
- **The check on the choosing** is "a check on how the choice is made" (B:32–33), "The tuning's check on the choosing (choosing on four folds and scoring the choice on the fifth)" (B:260–261) and "the check on the choosing" (B:448–449).
- **Close calls** are "close calls" (B:65), "the near-ties" (B:23) and "the range of close calls" (B:145, B:247).
- **The reference level** is "the reference level, the prior's centre" (B:380–381).
- **Left-out units** are "fold" (B:62), "watershed groups" (B:22), "the units it leaves out" (B:245) and "clusters" (B:209).
- **"score" vs "deviance".** "score" is the scorer's deviance (B:56) but is also used for the curve ("the curve scores better", B:72). The publishing test is stated in "deviance" (B:361, B:369).
- **"separation"/"separate"** is the statistical runaway (B:272, B:327), a habitat definition "separating the sites that caught the species from those that did not" (B:324), "separates two tests" (B:209) and "separate a missed species from an absent one" (B:472).
- **"fixed"** is "Fixed in the scorer" (B:151), "fixed exposure" (B:388), "fixed lengths of stream" (B:464) and, in C and M, "fixed before the run".
- **The grade** is "grades each stream by how often the species is caught on streams like it" (B:9–10), "expected use per standard electrofishing visit, not habitat quality" (B:397–398) and "A stream's expected use per standard electrofishing visit, from the curve" (B:514).
- **The unit graded** is "segment" (B:410), "stretch of stream" (B:410) and "stream" ("gives every stream … a grade", B:70–71).
- **A non-catch** is "a miss" (B:185, B:394), "absent" (B:396) and "no catch" (B:187).
- **The full network** is "the full network" (B:411), "its earlier build" / "its current one" (B:415–416) and "earlier and current builds" (B:427).
- **The stream line** is "on the stream branch" (B:425); the other articles use "stream line".
- **The data-set and period terms** are "the sampling terms" (B:50, B:542) and, in M, "the data-set and period terms" (M:419).

### Across articles (the same thing under different names in different articles)
- **The methodology article** is "Tuning fish habitat definitions with fish sampling records" (M:1), "How the tuning works" (C:30, S:80), "the methodology article" (B:17, S:282) and "how two habitat definitions are told apart" (C:141–142).
- **The chinook article** is "The chinook rearing article" (M:83–84).
- **The Bayesian article** is "an article of its own" (M:899).
- **The splits article** is "Splitting streams at fish records shifts the steepest slope mapped as habitat" (M:1139–1140, B:439–441).
- **"parent"** means a flow-source stream ("a parent's flow", M:330), a stream-order parent ("whose parent is order 5", C:116) and the "minimal parent" segment (S:190).
- **Where link expects a species** is "where link expects the species" (M:1012), "groups where link expected chinook" (C:295–296), "chinook's range" / "species range" (S:161, S:188) and "the 136 watershed groups link classified for chinook" (C:101–102).

---

## 3. The same value at two precisions (or in two forms)

- **Slope as % and as m/m.** 5.49 % (M:78, C:27) appears as 0.0549 m/m (M:377). 9 % (M:79) appears as 0.09 (M:377). Slope ceiling 0.2 m/m (M:502) and connectivity slope 0.05 m/m (M:541) are given only in m/m. Elsewhere slopes are in %; C:332 lists the same grid in % ("3 %, 4 %, 5.49 %…").
- **Distance in km and m.** 1 km (M:81, C:30, C:126) appears as 1000 m (M:382) and 1,000 m (C:334). 50 km (C:127–128) appears as 50000 m (M:491). Within C, "1,000" and "1 km" are both used (C:334 vs C:200).
- **Flow units** are written "m³/s" (M:79, C:29) and "m3/s" (M:336, M:373, M:380, M:493).
- **One fifth** is "under a fifth of wet's estimate" (M:290, C:318) and "0.2 ratio" (M:304, M:1391).
- **Close-call width** is "one standard error" (M:391, C:140, B:64), "1 SE" (M:421, M:874, C:176, B:246) and "1" with unit "SE" (M:2038).
- **The stricter width** is "1.96 SE" (M:423) and "about the width of a 95 % interval" (M:895, C:164).
- **The 0.95 grade quantile** is "Grade reference quantile: 0.95 quantile" (M:498) and "the top twentieth of reachable stream segments" (C:252).
- **Edge-type unit** is "6010 edge type" (M:245, M:1963) and "FWA edge type" (M:331 and others).
- **The periods** are "1994 or earlier, 1995 to 2004, or later" (M:395–396) and "Years that divide the periods: 1994, 2004" (M:444).
- **Fished area** is "Fished area kept: 10, 10000 m2" (M:409) and, separately, "least fished area: 10 m2" / "largest fished area: 10000 m2" (M:535–537). "of a usual fished area" (M:1011, C:107) is the same thing in words.
- **Wetland and lake sizes** are given in words at M:1010–1011 ("a wetland of 1 ha or more or a lake of 100 ha or more") and as settings at M:342–344.
- **The cloglog multiplier** is "about 2.7" (M:1203, B:276, B:495) and "e" (B:276).
- **Chinook candidates** are 6,149 (C:142, C:329) and "between 6,100 and 8,400" across species (M:81). Multiplying out the lists in C:330–335 (13 sizes × 11 slopes × (1 + 7×6) allowances) gives 6,292, not 6,149. The text does not explain the gap.
- **Chinook visits** are 7,823 (M:1066, C:293) and "roughly 7,800" (S:160). 4,858 (M:1068, C:298) is "about 4,900" (S:173, S:291).
- **Visit totals** are 45,529 (M:1038, M:1167) and "About 46,000 sites remain" (M:314); 52,000 (M:202) is a rounded total.
- **The segment-start share on the minimal network** is "3.4 % against 3.0 %" at both M:267 and M:1150–1151. In S, 3.4 % is a different value, the minimal-network slope at the visit (S:108). B:369 also has "3.4 in deviance".
- **How a visit "starts its own segment"** is "between 1 m below it and 5 m above it" (S:154) and "Segment start taken as the visit's segment within: 5 m" (M:338).
- **Dates.** "tuned on 3 November 2026" (S:260) vs "bundled on 2026-11-05" (S:301). "written on 2026-11-05 at commit 4590e2f" (M:1141–1142) vs "2026-12-01 at commit fca3e3e5" (M:2082–2083, B:478–479). "minimal network, built on 2026-11-02" (M:1163).
- **link versions.** 0.78.1 (M:2136, C:382, S:340) vs 0.78.2 (B:583). S:158 lists "link 0.66.0's, link 0.78.2's and link 0.78.1's". link is cited as "Irvine 2026b" (M, C, S) and "Irvine 2026" (B:43).
- **Rearing habitat totals** are "104,751 km" / "87,606 km" (C:85, C:87), given to the km, and "about 2,500 km" / "8,400 km" for the wetland part (C:249–253).
- **Prior scale** is "2.5 cloglog" (M:419) and "a normal prior with a standard deviation of 2.5 on the scorer's complementary log-log scale" (B:273–275).
- **The near-river pass-over rule** is "Near-a-river distance under which the choice passes over a close call: 200 m" (M:425–426) and "passing over any whose near-river exception reaches less than 200 m" (B:66–67).
- **The habitat definition** is written in two forms: as text ("is at least 1.5 m wide, no steeper than 5.49 %", M:943–945) and as a table ("1.5 m channel width" / "5.49 %", C:67, C:73).

---

## 4. Counts or shares that seem to report the same thing but differ

1. **Records lost at placement and overall.** Starting point is "About 52,000 site visits" (M:202). "About 4,000 visits are dropped here" at placement (M:228). "66 % of the 6,100 dropped" (M:1003–1004) is about 4,000, so those agree. "About 46,000 sites remain" after step 5 (M:314), and "kept" is 45,529 (M:1038). Then "Crews measured the slope … at 18,759 of the 45,529 placed sites" (M:1167–1168) calls the 45,529 "placed", although it is the count after every step's drops, not just placement. Unclear: whether "A survey loaded twice is kept once" (M:202–203) is counted in the 6,100. Also unclear which "kept sites" the "About 87 % … use PCIC's flow" (M:293–294) covers: before or after step 5.

2. **Number of species and stages tuned.** M says "6 species and life stages with enough records" (M:82–83). Its table lists bull trout rearing, bull trout spawning, chinook, coho, grayling and steelhead (M:917–999), and M:1157 says "3 of the 6". S:279–280 says "the 6 other species and stages" besides chinook, which makes 7. B names westslope cutthroat trout rearing as tuned and graded (B:334, B:368, B:453), which M never lists. M's per-species site table (M:1036–1124) has 5 species, with no bull trout spawning row.

3. **Chinook sites, by set:**
   - 7,823 sites in 111 groups after the "no barrier" filter (M:1066, C:293)
   - 4,858 scored sites in 45 groups, 234 with chinook (M:1068–1070, C:297–298)
   - 11,755 comparison sites, "a wider set" (C:106–108), on "stream, river and wetland lines" in 136 groups (C:101). Its edge-type set appears to be M:546's wider list rather than M:407's.
   - "about 4,900 visits in 45 watershed groups" (S:173)
   - "roughly 7,800 visits in chinook's range" (S:160)

   The 136 groups (C:101–102, "link classified for chinook when the comparison ran") vs 111 groups (C:293, "where link expected chinook when the tuning ran"; B:329) look like the same "range" at two different times. Unclear which is the range used in M:1012 ("where expected").

4. **Groups kept vs dropped for chinook.** B:329–331 gives 111 = 45 kept + 65 with no catch + 1 with every site caught, which agrees with C and M. B:332–335 says steelhead has "more than half the groups … dropped"; M:1124 gives steelhead only 11 groups scored. M:434 says "Groups below which a fit is underpowered: 10 groups"; 11 is just above that.

5. **Visits whose slope flips across a limit (S).**
   - S:160–163: "Of the roughly 7,800 visits … opposite sides of 9 % or 13 % at about 400, and only 7 of those caught chinook."
   - S:291–293: "of the roughly 4,900 visits the tunings scored, 225 read a slope on opposite sides of a chosen limit … and 7 of those caught chinook."

   Both give 7 chinook catches, over different denominators (7,800 vs 4,900) and different limit wording ("9 % or 13 %" vs "a chosen limit"). It is unclear whether the 7 are the same visits, or whether "a chosen limit" includes 15 %.

6. **Segment-start shares.** M:267 and M:1150 give 3.4 % vs 3.0 % on the minimal network for "stream-line site[s]". S:151–157 counts the same 29,335 visits (13,058 with fish, 16,277 without, which add up) on three networks. That 29,335 matches M's "fished area" column (M:1044), which is labelled "Rearing site visits per species" (M:1016) and repeats the same number for every species. S says these are visits where "fish of any species" were caught. B:416–418 says on the current full network "several times as often as an empty site", and M:261–262 says "far more likely". The full-network shares themselves are not given in the text.

7. **The step-8 checks for chinook, as reported in M and C:**
   - M:455–457 says the exact definition "came back on 4 of the 4 other splits", which reads as chosen. C:220 says it "is a close call on 4 of 4". M:458–459 says separately "It stayed a close call on all 4 splits". It is unclear whether "came back" means chosen or merely a close call.
   - Redraws: M:457 gives 10 % for the exact definition and says one part alone "would be at least as high". C:234–236 gives 44 % for the slope limit and says "a flow floor is chosen in every draw".
   - Leave-one-part-out: M:461 gives "1,323 against 1,460" overall. C:227–228 gives "beats link's on 4 of 5 and beats it overall". B:260–264 says this check's test data "were not fully left out".

8. **Close-call counts.** These agree across articles: 102 at 1 SE and 2,011 at 1.96 SE (M:947, M:953; C:142, C:205). For context, M:1157–1158 says scoring on the whole Atlas line slope leaves the choice a close call for "3 of the 6", while S:233–237 says the Atlas-line choice for chinook (15 %) is a close call on neither network.

9. **Habitat drawn.** C:36–37 gives Bulkley 1,547 km vs 2,205 km. M:522–523 gives Bulkley "562 of the 6,052 segments" removed by the overlay steps (a different unit). C:85–87 gives the province at 104,751 vs 87,606 km over 136 groups. S:255–256 says habitat "differs by under 3 % across the four" tunings, and S:272 says "1.1 % less habitat" when the minimal-tuned definition runs on full segments. In S:44–47 (Morkill), 2,150 km are shared, +76 km and +19 km. The two S figures (under 3 % and 1.1 %) are both about how much the network changes habitat; it is unclear which comparison each one covers.

10. **Counts in B's summary vs its table.** B:24 says "Its three main departures". The verdict table has four "departs, defensibly" rows (B:109, B:141, B:147, B:183) and five plain "departs" rows (B:118, B:154, B:167, B:189, B:196). B:32 says "Two things should change", which matches the two "should change" rows (B:126, B:175). B:445 then lists "Three fixes"; the third, stopping a run that fits without its prior, is not one of the two.

11. **Settings totals.** "Of the 70 settings, 11 have been tested and 8 of the untested ones were inherited" (M:1209–1210). I counted the table: 70 rows, 11 "yes", 8 "inherited", which agrees. Note that the flow-source setting "pick" (M:440) and "discharge_source … unset" (M:554) both carry issue #89.

12. **Sites near the slope limit.** M:1175 says "1,527 in all" within one step of the limit, with 37 % on the other side by crew measurement. This sits beside 18,759 sites with a crew slope (M:1167). It is unclear which species and steps the 1,527 covers.

---

## 5. What each article is for, and where I got most lost

### M (tuning-method)
**Purpose and takeaway:** This is the reference for the whole tuning pipeline. It covers 11 steps from FDIS electrofishing records to published thresholds, every setting and its provenance, how close calls are judged, and the known limits. I took away that each species and stage is tuned on link's minimal network: the close call that changes the fewest parts of link's current definition is chosen, and it is checked by resampling groups.

**Where I got most lost:**
1. The "Code and settings" lists at M:328–356, M:407–444 and M:535–555. Bare codes appear with no gloss: edge types 1100/1150/…, "IM, M, MT, SP, ST", "fe", "pick", "mad_pick", "door"/"reported", "Connectivity bridge", "discharge_source: unset".
2. Step 8 (M:449–461). "split 4 other ways", "parts" (which here means subsets of groups, unlike "parts" of a definition), "came back" vs "stayed a close call", and a 10 % figure qualified by "a count of one part alone … would be at least as high".
3. The network discussion (M:1126–1142, M:1150–1165). Full vs minimal network, "link#463", "access gradients", and "Scored on the whole Atlas line's slope instead … close call for 3 of the 6". Also the raw diagram node labels at M:91–195 and M:572–688, which read as noise.

### C (tuning-chinook-rearing)
**Purpose and takeaway:** This is a worked example for one species and stage. It recommends replacing link's chinook rearing definition (1.5 m wide, ≤5.49 %) with ≥0.75 m³/s average flow, ≤9 %, plus small streams within 1 km of a 3 m³/s river. It shows the fit, the stricter 1.96 SE alternative and caveats. I took away that the nearby-river idea is supported, and that the exact slope and flow values are judgment within a broad set of near-equal choices.

**Where I got most lost:**
1. The opening map paragraph (C:34–50). It packs in the minimal-network definition, unseen colours, "link's step that keeps rearing only where it connects to spawning" and a grade switch.
2. The table footnote (C:101–110). It has 136 groups vs the 111 later, 11,755 sites "a wider set" on "stream, river and wetland lines", and wetland lines "test[ed] differently".
3. "Before you use it" on wetlands, rivers and lakes (C:243–254). It mentions "River polygons share the stream slope limit", "near-a-river pair", a grade defined via "the top twentieth" and "Lakes keep their own condition". Also the bcfishpass stream-order "parent" rule at C:115–119.

### S (tuning-stream-splits)
**Purpose and takeaway:** This article shows that where link cuts streams changes the tuned chinook slope limit: 13 % on the full network, 9 % on the minimal, 9 % via minimal-parent slopes and 15 % on whole Atlas lines. The reason is that full-network cuts at fish records make catch sites start their own short segments. I took away that a tuned limit holds only for the slopes it was tuned on, while the habitat drawn barely changes.

**Where I got most lost:**
1. The "three of link's networks" figure caption (S:151–158). The article otherwise speaks of two networks, and the versions "0.66.0", "0.78.2" and "0.78.1" are not matched to names.
2. The four-way table and its "close call on the X network's records" columns (S:194–256). It was hard to tell what "on the minimal network's records" means when the records are the same visits, and what "A verdict is on the habitat definition chosen, not on its limit alone" (S:241) implies.
3. The two counts of flipping visits, about 400 of about 7,800 (S:160–163) vs 225 of about 4,900 (S:291–293), each with 7 catching chinook. Also the panel-selection criteria (S:134–138).

### B (tuning-bayesian-practice)
**Purpose and takeaway:** This is a self-review of the tuning against *Statistical Rethinking* and *Bayesian Data Analysis*. It says what follows the books (scoring on left-out groups, SE of the difference, reporting near-ties), what departs and why, and what should change. I took away that the score ranks within groups rather than predicting new groups, the prior is a penalty with no posterior, and two flaws are acknowledged: the check on the choosing is not fully held out, and the two sides of the publishing test treat unfamiliar levels differently.

**Where I got most lost:**
1. "The answer" paragraph (B:20–38). It is very dense: three departures, two things to change and a third "answered", using "prior", "posterior", "publishing test" and "minimal network" before most are set up. Its counts do not match the verdict table (B:83–203).
2. The publishing-test mismatch (B:377–382): "the reference level, the prior's centre" vs "the most common level in the fit", with no example of such a site.
3. The pooling section (B:342–357): "fitted on at most the groups the scorer keeps", "the pooled spread is never used to predict a group the curve has not seen" and "Grades are still drawn … in the dropped groups too". Also B:254–264 on why the check on the choosing is not fully held out.
