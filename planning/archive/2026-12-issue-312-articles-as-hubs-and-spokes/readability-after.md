# Blind readability pass, after (#312)

The same brief as `readability-before.md`, on the rendered text of the five tuning articles after Phases 2-6
(2026-12-17), the outcomes article added. Its reply, verbatim:

I read all five files from start to finish and nothing else. File labels used below:
- M = <scratch>/after/tuning-method.txt
- O = <scratch>/after/tuning-outcomes.txt
- C = <scratch>/after/tuning-chinook-rearing.txt
- S = <scratch>/after/tuning-stream-splits.txt
- B = <scratch>/after/tuning-bayesian-practice.txt

"Late" means the article explains the term, but only after it is first used. "Never" means the article does not explain it at all; if only a sibling article explains it, that still counts as never.

---

## 1. Terms used before they are explained (or never explained)

### M (tuning-method)
- "BC Freshwater Atlas" (M:25-26). The article never says what the Atlas is beyond "draws each stream as one or more lines" in Terms (M:2158-2159). "Atlas line" (M:96) is late (M:2158). "the Atlas" (M:96, 250).
- "a value in a config" (M:44): never. Later forms are "link's default configuration" (M:307, 584) and "link's default config" (M:608-609), also never explained. Nothing says what "default" names.
- "parameter sets" (M:36-37): never.
- "link's minimal network (below)" (M:65): late (M:90).
- "Bayesian practice" (M:67, 1063): never explained in M. "prior" and "penalty" (M:1071-1072) are not explained in that passage. "penalty" is late (M:2204).
- "watershed groups" (M:88): defined at M:86-88, before its first use. Fine.
- "the records" (M:17, 55, 59): roughly "fish sampling records" (M:14). Fine.
- "carries at least 0.75 m³/s" (M:104): which flow is never said at that point. "Average-flow floors" (M:411) comes later and "mean annual flow" only in Terms (M:2186).
- "candidate habitat definitions" (M:107): late (M:396-401).
- Diagram node labels, never explained: "pipeline", "cluster_src", "cluster_leg", "x_fdis", "x_fwa", "x_pcic", "l_link", "x_obs", "l_knowledge", "l_fwapg", "l_wet", "l_fresh", "s1"…"s11", "s1->s2" … "s10->s11" (M:116-220). In the second diagram: "lineage", "l_source", "source", "fdis", "sites", "fwa", "atlas", "pcic", "cross", "obs", "segs", "flow", "evid", "cmp", "tune", "pub", and arrows such as "fdis->sites" and "pcic->cross" (M:628-744).
- "FDIS" (M:124): late (M:225).
- "PCIC" (M:132): late (M:315).
- "bcfishobs" (M:139): late (M:289-290, and only as the source of "observed" cuts).
- "fwapg" (M:145): late (M:249, "held in a database by fwapg"). "PostgreSQL tools fwapg" only appears at M:2237.
- "wet" (M:152): late (M:313).
- "a survey loaded twice" (M:227-228): "survey" is never explained.
- Function and script names, never explained: "scripts/0230-fdis-load.R; knw_fdis_quality()" (M:232); "fresh::frs_point_snap(), knw_fdis_place()" (M:260-261); "link::lnk_pipeline_run(), fresh::frs_habitat_classify()" (M:304-305); "knw_build_record(), knw_link_place(), knw_fdis_species(), knw_link_flow(), knw_link_width(), knw_link_barrier_dnstr(), knw_link_walks(), knw_bcfishobs_match()" (M:351-355); "knw_tune_grid(), knw_rule_in()" (M:405-406); "knw_tune_smoke(), knw_tune_score(), knw_tune_repick()" (M:442-443); "knw_tune_curve(), knw_grade_species(), knw_grade()" (M:533-534); "knw_compare_rules(), fresh::frs_habitat_predicates(), fresh::frs_habitat_overlay()" (M:580-582); "knw_thresholds_table(), knw_publish()" (M:620-621).
- File and table names, never explained: "data/fdis/derived/fdis_sites.csv" (M:235); "fwa_streams_20k_50k" (M:263); "fresh_default_minimal.streams; streams_access; streams_habitat_<species>" (M:308-309); "discharge.fwa_v1_segment_monthly" (M:332, 358); "SCHEMA" (M:357); "visits_link.csv; visits_species.csv; walks.csv" (M:359); "parameters_habitat_thresholds.csv" (M:408); "data/tune/<key>_tune.csv" (M:445), where "<key>" is never explained; "<key>_seeds.csv; <key>_honest.csv; <key>_summary.csv" (M:512-513), where "honest" is never explained; "<key>_curves.csv; <key>_grades.csv" (M:537); "fresh_default_minimal" (M:584); "data/compare/" (M:585); "data/thresholds.csv; data/thresholds_groups.csv; habitat_grade/v1" (M:623-624); "inst/method/settings.csv" (M:1281).
- "FDIS electrofishing export (2020-11-16; 2022-03-22)" (M:234): the article never says why there are two dates.
- "Words in these lists: Terms" (M:243 and after each step): forward pointer. Terms starts at M:2156.
- "tributary" / "names the site's tributary in a form the Atlas can check" (M:250-251): late (M:2177-2181). "tributary code" (M:268, 271) is also late.
- "placed visits (blue line and measure)" (M:264): late (M:2158-2162). "blue line key" (M:2160) is a third form.
- "6010 edge type" (M:273): late (M:750, 2174-2175). "edge type" in general is late (M:2164).
- "1:50k tributary code" (M:275): late (M:2177). "3-digit basin" (M:277): late (M:2179).
- "42 characters" / "Digits after a 1:50k code's 3-digit basin" (M:277-278): the unit is "characters" while the label says digits. The "6-digit level" (M:2179) is not tied back to this setting.
- "start a short segment of its own" (M:292): what "start" means is never defined in M. Only the setting "Segment start taken as the visit's segment within: 5 m" (M:372) hints at it.
- "access" (M:287, 341, 1231 "access gradients"): never defined.
- "crossings and hand-mapped habitat (why)" (M:295): what hand-mapped habitat is never explained.
- "The observations" (M:297-298): it is never said directly that this means bcfishobs.
- "link's province-wide run" (M:303): never.
- "New Graph's fork of fwapg" (M:317-318): "New Graph" is never introduced. It appears only in the citation at M:2248.
- "water balance" (M:321, 331, 334): never explained.
- "Water Survey of Canada gauges" (M:321-322): never explained.
- "on a stream's own line" (M:320): never.
- "VIC-GL runoff routed by Raven" (M:331): VIC-GL and Raven are never explained (they appear only in the references).
- "Routed flow" (M:334): never tied to "PCIC's flow".
- "ratio" (M:335): unit.
- "the recomputed width model … the stored ones" (M:361-362): never.
- "FWA edge type" (M:365, 368, 390, 447, 600): "FWA" is never expanded.
- Edge-type codes "1100, 1150, 1300, 1350, 2300" (M:365, 367), "1400, 1450" (M:389-390), "1000, 1100, 2000, 2300" (M:447) and "1000, 1050, 1100, 1150, 2000, 2100, 2300, 1250, 1350" (M:600): all late (M:2164-2175). "construction line" (M:2169, 2171) is never explained. "double-line river" (M:2168-2169) is never explained.
- "a dam is never placed on" (M:367); "Dam to segment snap" (M:382); "Degree of regulation that counts a dam without a reservoir: 10 %" (M:384): dams are never part of the described steps, and "degree of regulation" and "snap" are never explained.
- "Natural barrier classes downstream: GRADIENT, FALLS, SUBSURFACE_FLOW, USER_DEFINITE" (M:386-387): never.
- "River sizes a walk looks for downstream" (M:370): "walk" is late (M:2211).
- "Segment start taken as the visit's segment within: 5 m" (M:372): never.
- "Largest segment overlap tolerated: 0.01 m" (M:374): never.
- "Most hops a walk takes" (M:392): "hop" is late (M:2211-2214).
- "m/m" (M:415): slope unit, never explained next to the "%" used elsewhere.
- "Near-a-river allowance" (M:418-420): explained earlier as "allowance" (M:79-80). Fine.
- "standard error" (M:431): late, "standard error (SE)" at M:928.
- "which data set the record comes from" (M:434-435): what the data sets are is never said.
- "A short trial run" (M:437): late (M:2216).
- "In: the evidence; the grid." (M:445, 512; "the evidence" again M:536): never defined. "the evidence" reappears only as "(the evidence and the tuning)" (M:2243).
- "segment_gradient" (M:451): never.
- "Seed … folds" (M:453-455): late (M:2194-2196).
- "fe" (M:457): late (M:2189).
- "the penalty … data-set and period terms … cloglog" (M:459-460): late (M:2204-2209).
- "SE" as a unit (M:462, 464): late (M:928).
- "deviance" (M:470): late (M:2200).
- "coefficient" (M:472): never.
- "Least groups with both outcomes to fit" (M:474): "both outcomes" is never explained.
- "underpowered" (M:476): never.
- "Maturity codes … IM, M, MT, SP, ST" (M:478-479): late (M:2219-2224).
- "spawner evidence" (M:479): late (M:2223) and only for bull trout.
- "Length counted as a large spawner: 350 mm" (M:481): "large spawner" is never explained or used anywhere else.
- "Flow source the habitat definitions read: pick" (M:483): late (M:2183-2184).
- "Walk targets on a lake or regulated river excluded: FALSE" (M:485): "walk targets" and "regulated river" are never explained.
- "Open work: #70" (M:489-490); "#91" (M:1224); "#120" (M:1230); "#92" (M:1234); "#121" (M:1252); "#226" (M:1257); "link#441" (M:1239). The issue numbers in the settings table (#89, #73, #67, #83, #84, #79, #112) are never explained either.
- "folds 4 other ways" / "dealings" (M:498, 502): late (folds at M:2194).
- "200 random redraws" (M:500): late (M:2197).
- "(1,323 against 1,460; lower is better)" (M:506): the unit is never stated.
- "a curve" (M:524, 526) and "grade" (M:527): explained in passing only. "expected use" (M:528) is never defined.
- "basis sizes" (M:544-545): never.
- "Quantile of expected use on reachable stream segments that a grade of 1 stands for: 0.95 quantile" (M:547-548): never explained.
- "grade classes" (M:550): never.
- "gradient" (M:556): never tied to "slope".
- "mad_pick" (M:559): late (M:2185).
- "channel_width" (M:562): never.
- "the habitat mapped by hand in link, and dropping rearing that has no spawning nearby" (M:572-573): explained late as "Connectivity step" (M:2226-2228).
- "On the Bulkley" (M:574): never said to be a watershed group in M.
- "Comparison check" (M:587, 589, 599): never said what the comparison checks.
- "Comparison bootstrap resamples" (M:597): "bootstrap" only appears in a parenthesis in Terms (M:2198).
- "the connectivity step" (M:591, 594): late (M:2226).
- "Through-wetland structure reported as tuned: door" (M:602): late (M:2230-2233).
- "Through-wetland structures the comparison runs: reported" (M:604): "reported" as a value is never explained.
- "discharge_source in link's default config: unset" (M:608-609): never.
- "Three BULK sites" (M:759): "BULK" is never explained.
- Site IDs "117123_15_1", "48104_117_1", "103962_6_1" (M:774-888): the format is never explained.
- Table columns "fate", "snapped to" (M:764, 772); values "kept", "moved", "dropped": "moved" sites were also kept, which the table does not make clear.
- "pruning classification trees" (M:939): never.
- "unbiased estimate" (M:945): never.
- "95 % interval" (M:952): never.
- "link 0.107.0" (M:1061): version history is never explained.
- "the check on the choosing" (M:1074): never named as such earlier. Step 8 is titled "Checking the choice is not luck" (M:494).
- "the publishing test" (M:1075): never defined in M.
- "a site from an unfamiliar data set or period" (M:1075-1076): never.
- "Site visits each step drops" (M:1087): figure caption with no data.
- Filter-table columns "where expected", "not hidden", "no barrier", "scored", "groups scored" (M:1107-1115): explained only loosely by the prose at M:1089-1095. "not hidden" in particular is never stated as meaning "no fish recorded under a broader code".
- "a broader code that could include it (such as salmon in general)" (M:1093-1094): never.
- "Splitting streams at fish records shifts the steepest slope mapped as habitat" (M:1216-1217); "commit 4590e2f" (M:1218): never.
- "access gradients" (M:1231, 1240): never.
- "rank correlation" (M:1246): never.
- "within one step of its own limit" (M:1251): "step" here (a grid step?) is never explained and clashes with the 11 pipeline steps.
- "Source", "Tested" (M:1263-1270): defined. Values "inherited", "convention", "measured", "source" (M:1306, 1417, 1407, 1439): "source" as a value is only implied by "a published source".
- "default_tuned" is not in M. In "link's default config" (M:608-609), "default" is never explained.
- "construction line", "main flow", "secondary flow", "main stem" (M:2165-2187): never explained.
- "fixed effect" (M:2191): never.
- "normal prior of spread 2.5" (M:2205): "normal prior" and "spread" are never explained.

### O (tuning-outcomes)
- "How the tuning works" (O:15): pointer only.
- "watershed groups" (O:24, 26, 35): never defined in O.
- "link's definition" at "version 0.78.1" (O:23, 33): what the versions mean is never explained.
- "minimal network" (O:34-35): never.
- "beat link's on groups left out" (O:53): late (O:177-180).
- "grade" (O:55): late (O:180-183).
- "published" / "withheld" (O:71, 125): late (O:181-183).
- "four of five sets of watershed groups" (O:178): "sets" (folds) is never explained.
- "lines drawn through wetlands within 1 km of a large river, an allowance none of the tuning's candidates carries" (O:184-185): "candidates" is never explained in O.
- "default_tuned configuration" (O:191): never.
- "default's 5.49 %" / "default's definition" / "default's flow floor" (O:193-196): "default" as a configuration name is never explained. It is also unexplained why a width-based default has a "flow floor".
- "link 0.107.0", "link 0.112.1" (O:190, 197): never.
- "spawner evidence" (O:212): explained inline. Fine.
- "observation records from outside the electrofishing visits do not gather in the tuned habitat" (O:219-221, 262-263, 287-288): what these records are (no source named) and what "gather" means are never explained.
- "catch rate is not both higher inside the tuned habitat and lower outside it" (O:217-219): the test is never explained.
- "The research pages" (O:225): never.
- "rearing capacity" (O:243): never.
- "p. {C-17}" (O:271): rendering artifact.
- "the 10 the tuning asks for before it trusts a choice" (O:283): the rule is never explained in O.
- "no stream test" / "no stream rearing test" (O:298-300): never.
- "the build the tuning ran on" (O:303): never.
- "slope test" (O:78): never.

### C (tuning-chinook-rearing)
- "default config" (C:22-23): never.
- "average flow" (C:32, 73): which average is never said.
- "recommended habitat definition" (C:38-39): first used with no statement that it is the chosen or tuned one.
- "barriers" (C:42): never.
- "(orange)", "(green)" (C:46-47): refer to a map not present in the text.
- "floor" (C:47): never explained as a term.
- "grade" (C:53): explained inline. Fine.
- "none on stream lines" (C:83, 205): "stream lines" is late (C:301-302, as "ordinary stream lines").
- "(the comparison)" (C:107): never otherwise explained.
- "fresh's habitat test" (C:109): fresh is not introduced until C:356-357, and then only as "fresh (Irvine 2026a)".
- "reachable stream, river and wetland lines" (C:113-114): never.
- "stream order", "first-order stream", "order 5 or more" (C:122-124): never.
- "its chinook model" (C:126): pointer.
- "A model fitted after the choice" (C:127): it is never named as the curve.
- "one standard visit" (C:130): never.
- "standard error" (C:147): never explained.
- "Dark blue … light blue … white … orange ring" (C:161-165): figure not present.
- "A stricter bar" (C:170): never.
- "Chosen at 1 SE" (C:183): "SE: standard error" is late (C:211).
- "Bold: differs from link's." (C:211): no bold is visible in the text.
- "thresholds table (data/thresholds.csv, column rule_196)" (C:214): "rule_196" is never explained.
- "4 other random splits into sets" (C:225): never.
- "Chosen on four sets, scored on the fifth" (C:232): never.
- "200 redraws of the groups" (C:239): never.
- "River polygons" (C:251): late (C:301).
- "near-a-river pair" (C:255): never.
- "Lakes keep their own condition" (C:260-261): never.
- "stream-order exception" (C:275-276): only by reference back to C:122-126.
- "the distance to a river's bank" (C:282): "bank" is never explained.
- "1:50k tributary code" (C:314): never.
- "PCIC's VIC-GL runoff" (C:324): "PCIC" is never expanded in C. "VIC-GL" and "Raven" are never explained.
- "crosswalk" (C:326): never.
- "wet's own water balance" (C:322, 328): neither wet nor water balance is explained.
- "(More)" (C:308, 318, 336, 352, 369): pointers.
- "a broader code that could include chinook (such as salmon in general)" (C:303-304): never.
- "bcfishobs" (C:364): explained only as other observations.

### S (tuning-stream-splits)
- Title word "Splitting" (S:1) vs "cuts" in the text: never tied together.
- "the methodology article" (S:8-9): pointer.
- "full network" (S:24): defined only by contrast at S:25-27 and S:100-103.
- "minimal segment it lies in" (S:33): late, as "minimal parent" (S:262-263).
- "default_parent" (S:34, 344): explained only by what it does (S:343-344).
- "version 0.81.0" (S:35): never.
- "link's notes" (S:35-36): pointer.
- "Line width follows stream order" (S:47); "stream order 3 or less" (S:55): never.
- "Esri World Topographic Map and World Shaded Relief" (S:49): unexplained basemap credit.
- "thresholds table" (S:64-65): never.
- "research write-up" (S:92, 378): never.
- "bcfishobs" (S:104): source only.
- "bcfishpass" (S:107-108): never explained in S.
- "cut-full-top", "cut-min" (S:117, 120): never.
- "Gradient barriers at 15, 20 and 25 %, where a modelled species' access changes" (S:129-130): "access" is never explained.
- "Barriers entered by hand as definite" (S:142): never.
- "lifts that barrier" (S:167-168): explained in passing.
- "ticks" (S:184): figure only.
- "tuned limit" (S:194, 205): never.
- "link 0.66.0's" (S:227): never.
- "chinook's range" (S:232, 260): never.
- "standard error" (S:246): never.
- "verdict" (S:313): never.
- "PCIC's modelled flow" (S:386): "PCIC" is never expanded.
- "wet's" (S:384): never.
- "logs" (S:381): never.

### B (tuning-bayesian-practice)
- "the methodology article" (B:8, 20): pointer.
- "grades each stream" (B:12): late. The body only says "gives … a grade" (B:73-74), and the definition is in the glossary (B:517-518).
- "watershed groups left out of the fit" (B:24-25): late (B:56-58).
- "near-ties" (B:26): never.
- "the publishing test" (B:35-36): late (B:74-76).
- "a check on how the choice is made" (B:35): late (B:263-267).
- "an unfamiliar data set or period" (B:37): late (B:380-385).
- "minimal network" (B:39-40): defined only in the glossary (B:523-526).
- "fish records" (B:40): never explained as observation records rather than sampling records.
- "grid" (B:45): never.
- "scorer", "regression" (B:51): "regression" is never explained.
- "effort", "sampling terms", "base rate" (B:53-57): explained.
- "deviance" (B:59): explained.
- "folds" (B:65): explained.
- "curve" (B:71): explained.
- Table: "regularising prior" (B:131) is late (B:271). "Cauchy" (B:134) is late (B:285). "complementary log-log not logit" (B:134-135): "logit" is never explained. "Fixed in the scorer" (B:154): "fixed" is never explained. "pooled" (B:152, 154) is late (B:313-318). "reference level" (B:175) is late (B:383). "the most common one" (B:175) is late (B:384). "fitted slope" (B:184) is late (B:389-391).
- "clusters" (B:211): never.
- "posterior" (B:233): explained at B:32-33.
- "separation" (B:275): explained.
- "standard deviation" (B:277): never.
- "e" (B:279): never.
- "logistic regression coefficients … the constant" (B:283-284): never.
- "Ridge regression" (B:301): late (glossary B:533).
- "fallback" (B:308): explained loosely.
- "partial pooling" (B:317): explained.
- "smooths" (B:457): never.
- "offset", "exposure" (B:390, 462): explained only loosely.
- "Occupancy models", "penalised splines", "the smoothing library's penalty scale" (B:475-478): never.
- "link#463", "#120", "#203", "#186", "#70" (B:437, 441, 448, 455, 465): never.
- "the stream branch" (B:428): never.
- "slope class" (B:515): never.
- "point comparison" (B:167, 368): never explained beyond "no standard error".
- "an average group" (B:161, 355): explained loosely.

---

## 2. One thing, several names

### M
- The sampling data: "fish sampling records" (M:14), "the records" (M:17), "fish records" (M:40, 47), "electrofishing records" (M:224), "FDIS electrofishing export" (M:234), "site visits" (M:227), "visits" (M:255), "sites" (M:46, 347), "survey" (M:227), "the evidence" (M:445, 512, 536). Counts mix "site visits" and "sites" (M:227 vs M:347).
- The threshold set: "habitat definition", "spawning and rearing limits" (M:35), "parameter sets" (M:36-37), "thresholds" (M:11), "config" (M:44), and "rules" inside function names "knw_compare_rules", "knw_rule_in" (M:406, 580).
- The candidates: "candidate habitat definitions" (M:107, 396), "the grid" (M:445), "thousands of habitat definitions around link's current" (M:398).
- link's existing definition: "link's current habitat definition" (M:81, 399, 433), "link's habitat definition when the tuning ran" (M:962-963), "its default at version 0.78.1" (M:1057-1058). "current" is ambiguous, because M:1058-1061 says the default changed at 0.107.0.
- The size threshold: "the smallest stream" (M:78), "a floor" (M:74), "minimum stream sizes" (M:399-400), "Average-flow floors" / "Channel-width floors" (M:411, 413), "stream size" (M:527).
- The slope threshold: "the steepest slope" (M:78), "a limit" (M:75), "slope limit" (M:415, 503), "Slope ceiling" (M:552), "steepest slope counted" (M:75-76).
- Slope: "slope", "gradient" (M:556), "segment_gradient" (M:451), "access gradients" (M:1231), and the barrier class "GRADIENT" (M:386).
- The near-river rule: "allowance its biology adds" (M:79), "chinook rearing's allowance for small streams within a set distance of a large river" (M:79-80), "an allowance for small streams close to a big river" (M:400-401), "Near-a-river allowance" (M:418), "its allowance near a river" (M:934).
- "river" has two meanings: a stream above a flow ("a river carrying at least 3 m³/s", M:105-106; "big river" M:401; "large river" M:80) and a double-line river polygon ("river polygon (a river wide enough for the Atlas to draw both its banks)", M:96-97; "double-line river", M:2168).
- Flow: "flow", "carries" (M:104), "average flow" (M:411), "mean annual flow" (M:2186), "streamflow" (M:133, 316), "discharge" (M:332, 608), "Routed flow" (M:334), "PCIC's flow" (M:319, 324), "PCIC VIC-GL runoff routed by Raven" (M:331), "pick" (M:483), "mad_pick" (M:559).
- "line" has several meanings: "Atlas line" (M:96, 343), "stream line" (a category, M:95-99), "stream-line site" (M:291), "a stream's own line" (M:320), "blue line" (M:264, 2159), "single-line stream" (M:2165), "line drawn through a double-line river" (M:2168).
- The Atlas: "BC Freshwater Atlas" (M:25), "Freshwater Atlas" (M:128, 247), "the Atlas" (M:96), "FWA" (M:365), "fwa" (M:263, 661).
- Segment and stretch: "segments" (M:89), "stretch of stream" (M:42), "the stretch a site's slope is worked out over" (M:1229), "stretches whose habitat has been mapped by hand" (M:94).
- Hand-mapped habitat: "the ends of stretches whose habitat has been mapped by hand" (M:94-95), "hand-mapped habitat" (M:295), "the habitat mapped by hand in link" (M:572-573).
- Cutting: "cuts" (M:89-94), "starts a segment of its own" (M:296), and "Splitting streams" in the linked title (M:1216).
- Observations: "where fish have been observed" (M:95), "bcfishobs" (M:289), "The observations" (M:297).
- Close-call width: "Close-call width: 1 SE" (M:462), "within one standard error" (M:431), "1 SE" (M:930).
- The out-of-sample check: "Checking the choice is not luck" (M:494), "honest" (M:513), "the check on the choosing" (M:1074).
- Resampling: "redraws" (M:500, 518), "bootstrap" (M:2198), "Comparison bootstrap resamples" (M:597), "other dealings" (M:502), "extra ways of dealing the groups into folds" (M:515).
- The trial run: "A short trial run" (M:437), "Trial run" (M:469), "knw_tune_smoke()" (M:442).
- Grading: "a curve and a grade" (M:524), "expected use" (M:528), "grade classes" (M:550). The no-grade rule appears as "gets no grade" (M:529) and later as "the publishing test" (M:1075).
- The deal-out: "watershed groups left out of the fit" (M:88), "folds left out" (M:505-506), "fold left out" (M:499).
- Score and deviance: "score" (M:427) vs "deviance" (M:470, 2200).
- "kept" has three meanings: retained sites ("kept sites", M:323); "fate: kept", which in the placement table means placed on the nearest stream (M:776), although "moved" sites are kept too; and the filter-table column "kept" = 45,529 (M:1101).
- Placement: "moved onto a stream" (M:247), "goes to" (M:252), "snapped to" (M:772), "frs_point_snap" (M:260), "placed" (M:264), "Dam to segment snap" (M:382).
- Losses: "dropped" (M:255) vs "lost" (M:1081-1083).
- "step" has several meanings: pipeline step (M:113), "those last two steps" within fresh (M:574), "connectivity step" (M:591), and "within one step of its own limit" (M:1251).
- "test" has two meanings: testing against records (M:14, 1266-1270) and the habitat predicate ("the habitat definition's test", M:572; "fresh (the habitat tests)", M:2242; "a stream line's test", M:2232).
- "source" has three meanings: a column (M:1291), a value in that column (M:1439, 1456, 1756), and a lineage-diagram legend node (M:632-634).
- The model terms: "data-set and period terms" (M:459) vs "data set … period" (M:434-435).
- Places: "Province", "BC", "British Columbia" (M:14, 24).
- The minimal network: "link's minimal network" (M:65) vs "fresh_default_minimal" (M:308, 584).
- Codes: "tributary code" (M:268) vs "1:50k tributary code" (M:275, 2177) vs "names the site's tributary in a form the Atlas can check" (M:250-251).

### O
- "fish habitat definition", "definition", "habitat definition", "tuned definition", "chosen definition" (O:1, 7, 20, 27).
- link's definition: "link's habitat definition" (O:43), "link's default habitat definition at version 0.78.1" (O:32-33), "link's definition" (O:23), "default" as a configuration (O:193-196). "default_tuned" is a separate configuration (O:191).
- "groups left out" (O:53), "watershed groups it was not chosen from" (O:24), "four of five sets of watershed groups … the fifth" (O:178-179).
- Data sources: "fish sampling records" (O:13), "the records" (O:19), "electrofishing visits" (O:220), and "observation records" (O:219), which is a different source but not named.
- "grade" (O:55), "the use to expect on each stretch of stream" (O:180-181), "the model behind it" (O:181).
- Slope threshold: "slope limit" (O:208), "slope test" (O:78), "no steeper than" (O:59).
- Size threshold: "width floor" (O:256), "flow floor" (O:196), "sizes a stream by its flow" (O:209).
- Near-river rule: "a smaller stream also counts … near a large river" (O:211) vs "an allowance" (O:184).
- "sites" means sampling sites (O:212 context) and also literature "spawning sites" (O:204).
- Segments: "stretch of stream" (O:181) vs "link's segments" (O:217).
- The sufficiency rule: "rests on 6 watershed groups" (O:26) vs "6 watershed groups where the species was both caught and missed" (O:282-283).

### C
- The chosen definition: "recommended habitat definition" (C:38), "Recommended" (C:67), "chosen" (C:234), "Chosen at 1 SE" (C:183), "the choice" (C:156), "best scorer" (C:157).
- link's definition: "link's current fish habitat definition" (C:16-18), "link now" (C:65, 181), "link's" (C:40). The current one is cited as version 0.78.1 (C:394).
- Size threshold: "Smallest stream" (C:69), "flow floor" (C:174), "0.75 m³/s average flow" (C:73), "channel width" (C:71), "width floor" (C:168).
- Near-river rule: "Near a river" (C:81), "near-a-river allowance" (C:151), "the 1 km allowance" (C:133-134), "flow-and-distance allowance" (C:276), "near-a-river pair" (C:255), and, for bcfishpass, "exception" (C:125) and "stream-order exception" (C:275).
- Folds: "5 sets" (C:350), "random splits into sets" (C:225), "four sets … the fifth" (C:232).
- Resampling: "another draw of watershed groups" (C:145) vs "200 redraws of the groups" (C:239).
- "split" in this article means a split of watershed groups into sets (C:225), unlike the stream "splits" of the sibling article.
- Width of close calls: "A stricter bar" (C:170), "1.96 standard errors" (C:170), "1.96 SE" (C:185), "rule_196" (C:214), "each bar" (C:179).
- Sites and visits: "sites" (C:93, 113, 300) vs "one standard visit" (C:130).
- Grade: "grade, the use to expect on each segment, from 0 to 1" (C:53-54) vs "median grade, the use to expect on a segment from 0 to 1, where 1 is as high as the top twentieth" (C:257-259).
- "river" has two meanings: a flow-sized river ("a river of at least 3 m³/s", C:131) and "River polygons" (C:251).
- Line categories: "stream lines" (C:83), "ordinary stream lines" (C:301), "stream, river and wetland lines" (C:114).
- Segments: "segments" (C:41), "reaches" (C:46, 48), "stretches" (C:44, 51).
- Tests and checks: "fresh's habitat test" (C:109), "the tests use the 45 groups" (C:306), "Three other checks" (C:217).
- Comparison sites: "the comparison" (C:107) vs "In the comparison" (C:254); the sites in it are not the ones scored.

### S
- Cutting: "cut" / "cuts" (S:20), "Splitting" (S:1), "a cut at a catch" (S:95), "starts a segment of its own" (S:217).
- "fish records" has two meanings: bcfishobs observations ("cuts at fish records", S:25-26, 103-105, 166) and sampling records ("the records argue for", S:318; "the full network's records", S:272).
- Parent segment: "the minimal segment it lies in" (S:33), "minimal parent" (S:262), "the minimal-network segment it lies within" (S:263), "the minimal parent's slope" (S:323), "default_parent" (S:34).
- Configuration: "recipe" (S:61), "config" (S:63), "configuration" (S:34).
- Full network: "full network" (S:24) vs "cut-full-top, link 0.78.2" (S:117); "an earlier full network (link 0.66.0's)" (S:227).
- Minimal network: "minimal network" vs "cut-min" (S:120).
- Slope threshold: "slope limit" (S:23), "steepest slope" (S:18), "limit" (S:194), "tuned limit" (S:194).
- Slope: "slope" vs "Gradient barriers" (S:129) vs "steep sections" (S:67, 99).
- Sites and visits: "visit" (S:173), "electrofishing visit" (S:173), "catch" (S:95), "a visit that caught fish" (S:216).
- Scope: "watershed group" (S:37) vs "chinook's range" (S:232).
- The other articles: "the methodology article" (S:8, 356), "how the tuning works" (S:87, 334), "research write-up" (S:92, 378).
- Tunings: "the four tunings" (S:380), "tuned four ways" (S:259), "each network and slope" (S:266).

### B
- Close calls: "close calls" (B:68) vs "near-ties" (B:26).
- Near-river rule: "near-river exception" (B:70, 119) and "an exception for small streams near a large river" (B:48). The sibling articles call it an "allowance".
- Scoring model: "scorer" (B:51), "regression" (B:51), "the fit" (B:25).
- Curve: "the curve", "a second model" (B:70-71), "a smooth surface" (B:71), "pooled curve" (B:455).
- Score: "score" (B:58) vs "deviance" (B:59).
- The check: "the check on the choosing" (B:263), "a check on how the choice is made" (B:35).
- Effort: "effort" (B:53), "the area fished" (B:52), "exposure" (B:390).
- Sampling terms: "sampling terms" (B:53) vs "data set … and its period" (B:53-54).
- The prior: "prior" (B:31), "penalty" (B:32), "Ridge regression" (B:301), "regularising prior" (B:131).
- "slope" has two meanings: stream slope (B:47) and the fitted slope of area fished ("the area fished has a fitted slope", B:184; "with a fitted slope", B:390).
- "scale" has two meanings: the prior's scale 2.5 (B:134, 282) and the complementary log-log scale (B:277). "standard deviation of 2.5" (B:276-277) is a third name for the prior's scale.
- "spread" has three meanings: posterior "spread of values" (B:32-33), "spread of base rates" (B:349), and "spread of groups" (B:460).
- "fixed" has three meanings: fixed effects ("Fixed in the scorer", B:154), "fixed exposure (an offset)" (B:390), and "fixed lengths" (B:466).
- "fish records" (B:40, 423) means observation records, while "fish sampling records" (B:11) is the electrofishing data.
- Sites and visits: "site" (B:49), "visit" (B:398), "site visits on the stream branch" (B:428).
- Grade: "grade" (B:74) vs "expected use per standard electrofishing visit" (B:400, 517).
- Full network: "full network" (B:414), "earlier build" (B:418), "current one" (B:419). The citation gives link version 0.78.2 (B:586).
- "level" (B:175, 383-384): "reference level" is "the prior's centre". "most common level" is a data-set level.

---

## 3. The same value at two precisions (or in two forms)
- 5.49 % (M:102) vs 0.0549 m/m (M:415). Also 9 %, 13 %, 25 % vs 0.09, 0.13, 0.25 m/m (M:415-416). C gives the slope grid as "3 %, 4 %, 5.49 % …" (C:343) where M gives "0.03, 0.04, 0.0549 …" (M:415).
- 1 km (M:106; C:33) vs 1000 m (M:420) vs "1,000" (C:345). 2 km (M:1023; O:115) vs 2000 (M:420).
- Connectivity: "10 km downstream over no segment steeper than 5 %" (M:2228) vs "10000 m" and "0.05 m/m" (M:592, 595).
- "under a fifth" (M:319-320; C:329) vs "0.2 ratio" (M:334-335).
- "one standard error" (M:431) vs "1 SE" (M:462, 930) vs "1 standard error".
- "1.96 SE" (M:464) vs "about the width of a 95 % interval" (M:952; C:170-171).
- "0.95 quantile" (M:547-548) vs "the top twentieth of reachable stream segments" (C:259).
- Fished area: "10, 10000 m2" (M:449) vs "10 to 10,000 m²" (M:1091; C:113, 302) vs separate settings "10 m2" and "10000 m2" (M:587-589). "m2" vs "m²", "m3/s" (M:370) vs "m³/s" (M:104), and "10000" vs "10,000" are formatting differences.
- "1:50k" (M:275) vs "1:50,000" (M:2178).
- cloglog step: "about 2.7" (M:2209) vs "e, about 2.7" (B:279, 498).
- Prior: "spread 2.5" (M:2205) vs "standard deviation of 2.5" (B:276-277) vs "scale 2.5" (B:134).
- Visits after the early steps: "About 46,000 sites remain" (M:347) vs "45,529" (M:1119, 1243).
- Chinook scored visits: 4,858 (M:1149; C:307) vs "about 4,900" (S:245, 365).
- Chinook visits in range: 7,823 (M:1147; C:300) vs "roughly 7,800" (S:232).
- Chinook candidates: 6,149 (C:149, 340) vs "between 6,100 and 8,400 … for each" (M:106-107).
- Placement losses: "About 4,000 visits are dropped here" (M:255-256) vs "66 % of the 6,100 dropped" (M:1083-1084), which works out to about 4,026.
- Distance cap: "50000 m" (M:539) vs "50 km or more" (C:134-135).
- Dates: "2026-11-02" (M:1239) vs "2 November 2026" (S:171). "3 November 2026" appears both for the full network build (S:170) and for "tuned on 3 November 2026" (S:332). "2026-11-05" appears in M:1218 and S:377.
- Habitat change: "-43 %" (O:67) vs "43 % less" (O:210); +65 %, -16 %, -3 %, +11 %, -18 % and +18 % are likewise repeated in the prose. I checked the km figures and the rounding is consistent; coho is -2.6 %, shown as -3 %, and steelhead -17.5 %, shown as -18 %.
- link version: 0.78.1 is cited in M:2301, O:331, C:394 and S:416; B's reference gives "Version 0.78.2" (B:586).
- "10 %" of redraws (M:502; C:243).
- Visits that start their own segment: "3.4 % against 3.0 %" (M:297, 1226-1227). S shows the same thing only as a figure (S:220-229).

---

## 4. Counts or shares that seem to report the same thing but differ
- **How many species/stages were tuned.**
  - 7 in M:53-54, O:18 and O's table (O:57-175, which includes westslope cutthroat trout).
  - 6 in M:107-108 ("each of the 6 species and life stages with enough records"), in M's table at M:973-1055 (no westslope cutthroat), and at M:1233-1234 ("3 of the 6 species and stages").
  - S:353-354 says "the 6 other species and stages", which with chinook makes 7.
  - M's filter table (M:1117-1205) lists only 5 rearing species: no bull trout spawning and no westslope cutthroat.
  - It is unclear whether "6" excludes westslope cutthroat because it has too few groups (O:26: 6 groups, fewer than the 10 needed).
- **Which other species the network moves.** "some other species and stages" (M:1216); "bull trout rearing, bull trout spawning and steelhead rearing too" (B:438-439); "for some of those too" (S:357-358). M:1233-1234 has "3 of the 6" for the separate Atlas-line check.
- **Total visits.**
  - "About 52,000 site visits" are loaded (M:227).
  - "About 4,000 visits are dropped" at placement (M:255).
  - "About 46,000 sites remain" after step 5 (M:347).
  - 45,529 "kept" (M:1119) / "45,529 sites kept after every step above" (M:1243).
  - "6,100 dropped" in total (M:1084).
  - 52,000 − 45,529 is about 6,500, not 6,100. It is unclear whether 52,000 is before de-duplication ("A survey loaded twice is kept once", M:227-228) and whether 6,100 counts from a different start.
  - M also switches between "site visits" and "sites" for these counts.
- **Visits on stream lines.** 31,585 stream-line and 29,335 after the fished-area filter (M:1121-1123). S:224-226 counts "The same 29,335 visits … (13,058 with fish, 16,277 without)", covering fish of any species. M:1226-1227 gives the 3.4 % / 3.0 % for "stream-line sites", so it is unclear whether that share uses 31,585 or 29,335.
- **What "starts a segment" means.** "Segment start taken as the visit's segment within: 5 m" (M:372) vs "when the segment begins between 1 m below it and 5 m above it" (S:222-223).
- **Chinook sites and groups.**
  - 7,823 sites in 111 groups; 45 groups, 4,858 sites, 234 with chinook (C:300-308).
  - M:1147-1151 gives 7,823 / 4,858 / 45.
  - "roughly 7,800" and "about 4,900 … 45" (S:232, 245).
  - 111 groups, 45 kept, 65 + 1 dropped (B:332-335).
  - These agree. But the habitat totals are "summed over the 136 watershed groups link classified for chinook" (C:105-106), and the comparison sites are "the 11,755 electrofishing sites … on reachable stream, river and wetland lines in those groups" (C:112-114).
  - 136 vs 111 groups looks like modelled groups vs groups with sites. That is not stated.
  - O:35-36 describes the same km totals as "across the watershed groups link models the species in" without a number.
- **Chinook habitat totals.** 104,751 vs 87,606 km (O:99-101; C:89-91). O:183-185 says only the km under link's include wetland lines within 1 km of a large river. C:111-112 says "Both totals include lines through wetlands", and C:256-260 gives about 2,500 km of wetland lines under the recommended definition and 8,400 km under link's.
- **Visits on opposite sides of a slope limit.** "about 400" of about 7,800 visits in chinook's range, 7 with chinook (S:234-235); "225" of about 4,900 scored visits, "the same 7" (S:367-369).
- **Bulkley.** "removed 562 of the 6,052 segments" (M:574-575) vs "1,547 km … against 2,205" (C:39-40). Different units; it is unclear whether both are on the minimal network.
- **Habitat drawn across networks.** "differs by under 3 % across the four" (S:328) vs "1.1 % less habitat than on the minimal network itself" for default_parent (S:346-347). Different comparisons, close wording.
- **Steelhead groups.** 11 groups scored (M:1205) vs "11 watershed groups … of the 78 it was sampled in" (O:275-276). The 78 appears nowhere else.
- **Out-of-sample check for chinook.** M:500-506 says the exact definition was "chosen again on 4 of the 4 other dealings" and "stayed a close call on all 4", and the out-of-sample score was "1,323 against 1,460". C:227-235 says only "a close call on 4 of 4" and "beats link's on 4 of 5 and beats it overall". The fold-by-fold count is not in M, and the totals are not in C.
- **Groups dropped.** B:336-338 says more than half the groups are dropped for "bull trout spawning, chinook rearing, steelhead rearing and westslope cutthroat trout rearing". Only chinook (66 of 111), steelhead (67 of 78, using O:276) and, by implication, westslope can be checked in the text. Bull trout spawning has 22 groups (O:214) but its total is never given.
- **Default "500 m" values.** "Distance searched for streams around a site's point: 500 m" (inherited, untested, M:1297-1310) and "Farthest a site is moved to a stream its tributary code names: 500 m" (measured, tested, M:2025-2038) look like one value but are two settings with different status.
- **Edge types counted.** Scoring: 1000, 1100, 2000, 2300 (M:447). Comparison check: 1000, 1050, 1100, 1150, 2000, 2100, 2300, 1250, 1350 (M:600). The two counted sets differ, and the article does not say how the comparison's site count relates to this.
- **The full network's cuts.** "cuts streams where the species it models have been observed" (M:287-289), "each such species' highest record on each stream" (S:103-104), and "earlier build cut at every record; its current one cuts only at the highest" (B:418-420, 513-515). The earlier build is "link 0.66.0's" (S:227); the current one is 0.78.2 (S:118).
- **Sites scored by slope readings.** 18,759 of 45,529 sites have a crew slope; 1,527 are near a limit, and 37 % of them fall on the other side (M:1243-1252). How many of the 1,527 are rearing sites, and which species, is unclear.

---

## 5. What each article is for, and where I got most lost

**M (tuning-method).** It lays out the whole pipeline, from FDIS electrofishing records to published thresholds and grades for link, with every setting listed and marked as tested or not. What I took away: candidates are scored by deviance on left-out watershed groups; any candidate within 1 SE of the best is a close call; the choice is the close call that changes link's current definition least; and slopes come from the minimal network. Most lost:
1. The two diagrams flattened into node IDs and glued words (M:116-220, M:628-744).
2. The step 5 and step 7 settings lists (M:361-392, M:447-487). Codes like 1100/2300, "fe", "cloglog", "IM, M, MT, SP, ST", "pick", "segment_gradient", "the evidence; the grid" and "Walk targets … FALSE" are unexplained until Terms at M:2156, or never.
3. The site counts and species counts that do not reconcile: 52,000 / 46,000 / 45,529 / 6,100 dropped, and 7 vs 6 vs 5 species (M:227, 347, 1084, 1119; M:53, 107, 1117-1205).

**O (tuning-outcomes).** It is a results summary, species by species: what each tuned definition is, how much habitat it maps against link's, whether it beat link's out of sample, and whether a grade is published. What I took away: four definitions shrink habitat, three grow it, and grayling, steelhead and westslope cutthroat have weak support. Most lost:
1. The paragraph on default, default_tuned and "flow floor" (O:187-197).
2. "observation records from outside the electrofishing visits do not gather in the tuned habitat" (O:219-221, 262-263, 287-288).
3. The note that the chinook km under link's include wetland lines through "an allowance none of the tuning's candidates carries" (O:183-185).

**C (tuning-chinook-rearing).** It is a worked example: chinook rearing moves from a 1.5 m width / 5.49 % rule to a 0.75 m³/s flow / 9 % rule with a 1 km near-river allowance, the evidence for it, and its caveats. What I took away: small streams near a river count, slope is weakly identified (close calls run from 7 to 30 %), and at 1.96 SE the choice moves back toward link's slope. Most lost:
1. The wetland-line paragraph (C:252-261): the 2,500 vs 8,400 km, the "near-a-river pair", and "Lakes keep their own condition".
2. The comparison sites (11,755 in 136 groups) vs the tuning sites (7,823 in 111 groups), and "none on stream lines" (C:83, 105-117).
3. The passages that depend on figures missing from the text: the dashed line and grey (C:130-135), dark blue / light blue / white and the orange ring (C:160-168), and the orange/green map (C:46-48).

**S (tuning-stream-splits).** It shows that where link cuts streams (full vs minimal network, and the parent or Atlas-line slope) moves the chinook slope limit from 9 to 13 to 15 %, while the habitat drawn barely changes. What I took away: tune on the minimal network and run the result on the full network via default_parent. Most lost:
1. "fish records" means bcfishobs observations here, but the sampling records elsewhere ("records argue for", S:318). The bridge "An electrofishing visit that caught fish is often such a record" (S:173) is never explained.
2. The four-way table, with its columns "A close call on the full network's records?" / "On the minimal network's?" and the "verdict" footnote (S:266-316).
3. The counts "about 400 … 7" vs "225 … the same 7" (S:231-236, 365-369).

**B (tuning-bayesian-practice).** It audits the tuning against Statistical Rethinking and Bayesian Data Analysis, listing where the method follows them, where it departs defensibly, and two things to fix: the check on the choosing is not fully nested, and the publishing test handles unfamiliar levels inconsistently. What I took away: the score is a within-group ranking test, not a new-group prediction, and the prior is only a penalty. Most lost:
1. Refitting a left-out group's base rate "on that group's own sites" before scoring it, and why that does not leak (B:62-63, 109-110, 222-231).
2. "reference level, the prior's centre" vs "the most common level" (B:175, 380-385).
3. "site visits on the stream branch" (B:428), together with the earlier and current full-network builds (B:418-421, 510-515). The "spread", "scale" and "slope" double meanings (B:184, 277-282, 349) added to this.

## What was done with it (2026-12-17)

Fixed on the branch after the pass:
- "6 species" (method) against 7 (outcomes): the method article now says westslope cutthroat trout rearing has a
  definition chosen but not trusted, which makes 7, with a guard over `outcomes`’ statuses.
- 52,000 / 46,000 / 45,529 / 6,100: steps 1 and 5 now print the exact 51,587 and 45,529, so they add up with the
  dropped 6,058 the lost-sites section rounds to 6,100.
- Outcomes: `default` and `default_tuned` are named as `link`’s configurations before use; "observation records … do not
  gather" is now the `bcfishobs` observations, linked at first mention, "not more frequent per km".

Answered, left as they are:
- Diagram node ids and function, file and table names: the stripped text reads Graphviz ids and the folded code views,
  which a reader of the page does not see as prose.
- Settings-list codes used before Terms: each step's settings fold links Terms (#299's fix); the list stays where it is.
- Issue numbers in the settings table and the "open work" lines: links for a reader who wants the history.
- Figures missing from the text (map colours, curves): the pass read stripped text; the captions name every mark.
- Spokes' terms defined only in the hub (`minimal network`, `default`): each spoke opens with its link back, and #312's
  terms pass defined those #299 listed; the rest are for the per-article passes after #291.
- Two `500 m` settings (search radius, inherited; tributary-code limit, measured): two settings, named apart in the list.
