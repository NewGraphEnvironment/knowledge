# Blind readability pass, after (#231)

The same brief as `readability-before.md`, on the rendered text after Phases 2-5 (2026-11-28). Its reply, verbatim:

I read all three articles in full and nothing else. Below, "Method" is tuning-method.txt, "Chinook" is tuning-chinook-rearing.txt and "Splits" is tuning-stream-splits.txt. Line numbers are from the text files.

## 1. Terms used before they are explained (or never explained in that article)

**Method**
1. "config": first used in the intro (L44), "answered against a value in a config". Never explained here; only Splits explains it ("A recipe is a config, a few tables and settings files").
2. "left out of the fit", "fit": first used in "What is a threshold…" (L67). Explained only later, in "How are two habitat definitions told apart?" (L817–820).
3. "hand-mapped habitat" / "the ends of hand-mapped habitat": first used at L73. Never explained; step 10 only says "the habitat mapped by hand in link".
4. "carries at least 0.75 m³/s": first used in the intro example (L79). The reader isn't told it is a mean annual flow until Limits (L1047, "30-year averages … averages over the whole year").
5. "standard error": first used in step 7 (L394, and "1 SE" at L423). Explained in "How are two habitat definitions told apart?" (L822).
6. "stream-line site": first used in step 3 (L263). Explained at L927 in "Where are fish sampling records lost?" ("not in a river polygon, a wetland of 1 ha or more or a lake of 100 ha or more"). "river polygon" itself is never explained.
7. "New Graph's fork of fwapg": step 4 (L289). New Graph is never introduced in this article.
8. "PCIC VIC-GL runoff routed by Raven": step 4 settings (L303). VIC-GL and Raven appear only as citations, with no explanation.
9. "on a stream's own line": step 4 (L292). Never explained.
10. "blue line and measure", "fwa_streams_20k_50k": step 2 (L238–239). Never explained.
11. "1:50k code length the check reads", "digits below the basin": step 2 (L249–252). "1:50k" and "basin" are never explained.
12. "edge type" / "FWA edge type": first used in step 2 (L247, "6010 edge type"). Only 6010 is ever explained, at L698. The codes 1000, 1050, 1100, 1150, 1250, 1300, 1350, 1400, 1450, 2000, 2100 and 2300 (steps 5, 7, 10) are never explained.
13. "Width model control: least share within 5 %", "Edge types a parent's flow is never taken from", "a dam's regulated reach", "Degree of regulation", "wetland branch", "lake branch", "USER_DEFINITE": step 5 settings (L330–353). None of these is explained.
14. "walk", "hop": step 5 (L338, L358). Explained at L1066–1069 ("A few words in the table…").
15. "the model also accounts for … which data set the record comes from": step 7 (L395–396). The kind of model is never said, and only one data set (FDIS) is ever described, so "which data set" has no referent.
16. "Fold seed", "Group folds", "Extra fold seeds": steps 7–8. "Fold" is never explained.
17. "How each watershed group's own term is fitted: fe": step 7. Never explained.
18. "Prior spread on the data-set and period terms": step 7. "Prior" is never explained, and the article elsewhere sets itself apart from Bayesian practice.
19. "cloglog": step 7 (L421, L432). Explained at L1071.
20. "deviance": step 7 trial-run setting (L430). Never explained, and the score's actual measure is never named.
21. "Near-a-river distance under which the choice passes over a close call: 200 m": step 7. This rule is never described in prose, and it contradicts "the choice is the close call that changes the fewest parts" (L394–395, L827–829).
22. "Maturity codes that count as spawner evidence: IM, M, MT, SP, ST", "Length counted as a large spawner: 350 mm": step 7. The codes are never explained, and how spawning (e.g. bull trout spawning) is scored is never described at all.
23. "Flow source … : pick", "mad_pick", "segment_gradient" vs "gradient", "channel_width": steps 7 and 9. Never explained.
24. "Open work: #70", "(#91)", "link#463", "link#441": the issue references are never explained.
25. "the groups split 4 other ways", "200 random redraws": step 8. "Split" assumes folds, which are never explained.
26. "(1,323 against 1,460; lower is better)": step 8. The score's units or meaning are not given.
27. "Grade reference quantile: 0.95", "Smooth basis sizes", "Offset before the log of distance": step 9. Never explained.
28. "Connectivity bridge distance/slope", "Through-wetland structures the comparison runs: reported", "discharge_source … unset": step 10. Never explained.
29. "Through-wetland structure … door": step 10 (L550). Explained at L1072–1076.
30. "On the Bulkley": step 10 (L524) and "Three BULK sites" (L707). Neither is introduced as a watershed group, and the code "BULK" is never explained.
31. "a usual fished area": "Where are fish sampling records lost?" (L928). The range 10–10,000 m² appears only in settings and is never tied to this phrase.
32. "no code that could hide it" / column "not hidden": L929. Never explained.
33. "where link expects the species": L929. Species range is never explained.
34. "access gradients": Limits (L1024, L1033). This new term is never tied to the earlier "slopes a species cannot pass".
35. "within one step of its own limit": Limits (L1044). "Step" here appears to mean a grid step, which is not said.
36. "species and life stages with enough records": intro (L82–83). "Enough" is never defined.

**Chinook**
1. "watershed group": first used in the intro (L33, "Bulkley watershed group"). Never explained in this article.
2. "default config": intro (L19–20). Never explained.
3. "hand-mapped habitat": intro (L38). Never explained.
4. "Scores carry error": "How sure are we?" (L159). The score is explained only in "How was this done?", Scoring row (L384–386).
5. "another draw of watershed groups": L159. Never explained.
6. "near-a-river allowance": first named at L165. Only implied earlier.
7. "on stream lines" as a qualifier ("none on stream lines", "the value of link's habitat definition on stream lines", "changes all three parts on stream lines"): first used in "What changes?" and "How sure are we?". The reason for it (wetland lines are treated differently) comes only in "Before you use it".
8. "4 other random splits into sets", "Chosen on four sets, scored on the fifth": "How sure are we?", Three other checks. "Sets" is explained in the Scoring row (L384).
9. "200 redraws of the groups": never explained.
10. "when the comparison ran": "What changes?" note (L123). "Comparison" is never explained.
11. "all of link's steps": L124, L392. Never explained.
12. "a usual fished area": L127, L343. Never explained.
13. "one standard visit": figure caption (L144). Never explained.
14. "River polygons", "a near-a-river pair", "Lakes keep their own condition": "Before you use it" (L295–305). Never explained.
15. "1:50k tributary code the Atlas's crosswalk knows": "How was this done?", Placement row. Never explained.
16. "PCIC's VIC-GL runoff … routed with Raven", "on a stream's own line": Flow row. PCIC is never spelled out in the text (only in the references), and VIC-GL and Raven are not explained.
17. "wet", "fwapg", "fresh": "How was this done?". Each appears only as a name with a citation. The article never says what fwapg or fresh is, and wet only as "modelled average flow".
18. "code in the catch that could hide chinook": Records row. Never explained.
19. "this package": intro (L21, "which builds link and this package"). The name "knowledge" never appears in the prose, only in the citation.
20. "data/thresholds.csv, column rule_196": note under the 1.96 table. Never explained.

**Splits**
1. "full network": intro (L20). Its cuts are described in "Why does a cut at a catch matter?" (L92–97).
2. "hand-mapped habitat": intro (L22). Explained at L93 ("stretches whose habitat has been mapped by hand").
3. "this package's thresholds", "tuned on": intro (L25–26). Before "knowledge" is introduced (L69) and before tuning is described (L166ff).
4. "our stream network modelling engine": "What do link and knowledge do?" (L63). "Our" (who?) is never said; New Graph appears only in the references.
5. "research notes": L85, L323. Never explained.
6. "Atlas line" ("where one Atlas line meets the next", "whole Atlas line"): L90. Never explained.
7. "as bcfishpass … does": L99–100. bcfishpass is never explained in this article.
8. "a tuned limit": L125. Comes before the section on how the tuning chooses (L166).
9. "watershed groups left out of the fit", "score": L172. The score's meaning is not explained.
10. "species range" / "chinook's range": L161, L188. Never explained.
11. "on three of link's networks … link 0.66.0's, link 0.78.2's and link 0.78.1's": figure caption (L151–158). The article otherwise has only two networks. The third is never identified, nor which version is which.
12. "fished area in the usual range": L157. Never explained.
13. "A verdict": note under the network table (L262). Not explained ("close call yes/no").
14. "wet", "PCIC", "fwapg": "How was this done?" (L329–332). PCIC is never spelled out, wet is not explained, and fwapg is not explained.

## 2. One thing under several names (and one name for several things)

1. **The habitat definition**: "fish habitat definition", "habitat definition", "thresholds", "a habitat model" (Method intro), "parameter sets" (bcfishpass, Method intro), "candidate habitat definitions" / "candidates" / "the grid" (Method step 7 "In: the evidence; the grid"), "rules" (knw_compare_rules, Method step 10; "rule_196", Chinook), "recipe" / "config" (Splits), "the habitat definition's test" / "habitat tests" (Method step 10, Software).
2. **The tuned result**: "chosen", "the choice", "chosen at 1 SE" (Method, Chinook tables), "the recommended habitat definition" / "Recommended" (Chinook throughout), "this package's chinook rearing thresholds" (Splits).
3. **link's current definition**: "link's current habitat definition", "link's current values" (step 6), "link's default configuration" (steps 3, 10), "link's default config" (Chinook), "parameters_habitat_thresholds.csv" (step 6), "link now" (Chinook tables), "link's" (bare).
4. **Stream-size part**: "smallest stream", "smallest stream counted", "minimum stream sizes" (step 6), "floor", "flow floor", "width floor", "Average-flow floors" / "Channel-width floors", "stream size", "big enough".
5. **Slope part**: "steepest slope", "steepest slope counted", "slope limit", "limit", "slope test", "too steep", and in settings "segment_gradient" / "gradient".
6. **The third part**: "any allowance its biology adds", "chinook rearing's allowance for small streams within a set distance of a large river" (Method "What is a threshold…"), "an allowance for small streams close to a big river" (step 6), "near-a-river allowance" (step 6 settings, Chinook), "Near a river" (Chinook tables), "a near-a-river pair" (Chinook "Before you use it"), "the flow-and-distance allowance" (Chinook), "the allowance near a large river" / "near large rivers" (Splits), "exceptions" (Splits L57), "exception" (Chinook, for bcfishpass's version).
7. **Flow**: "flow", "average flow", "how much water each stream carries", "modelled streamflow", "discharge" (discharge.fwa_v1_segment_monthly, discharge_source), "PCIC's flow", "routed flow", "wet's estimate", "the balance's", "wet's own water balance", "mad_pick", "pick". **River size** for a river's flow: "river sizes", "a river carrying at least 3 m³/s", "big river", "large river", "a river of at least 3 m³/s".
8. **The FDIS data**: "the Province's fish sampling records", "electrofishing records", "fish records", "the records", "FDIS electrofishing export" (step 1), "Fisheries Data Information System (FDIS)", "Electrofishing Extract" (references), "the evidence" (steps 7–9), "visits", "site visits", "sites", "placed visits", "placed sites", "kept sites". In Method, "About 52,000 site visits" becomes "About 46,000 sites remain" with no change of unit.
9. **bcfishobs data**: "observations", "where fish have been observed", "the province's other fish observations" (Chinook), "records of the species" / "highest record" (Splits), "fish records" (Splits title "Splitting streams at fish records", Chinook "not at fish records"). So "fish records" means FDIS in Method (L48, step 8 heading) and bcfishobs in Splits and in Chinook L38.
10. **Minimal network**: "minimal network", "link's minimal network", "fresh_default_minimal" / "fresh_default_minimal.streams", "the segments the habitat definitions were tuned on" (Chinook), "link's streams", "link's stream segments", "link's segments" (Method steps 3, 9, 10).
11. **The minimal segment a full segment lies in**: "the minimal segment it lies in" (Method, "Does where link cuts…"), "minimal parent", "the minimal-network segment it lies within" (Splits).
12. **Cross-validation subsets**: "groups left out of the fit", "folds" ("Group folds: 5"), "parts" (step 8 "leaving out one part of the groups"), "sets" (Chinook Scoring row, "Chosen on four sets"), "splits" ("4 other splits", "4 other random splits into sets"), "honest" (file <key>_honest.csv).
13. **Bootstrap**: "200 random redraws of the groups", "Group bootstrap resamples", "redraws", "draw" (Chinook "another draw of watershed groups").
14. **Close-call width**: "close call", "within 1 SE", "one standard error", "Close-call width", "Stricter close-call width", "the stricter reading" (Method), "A stricter bar", "at each bar" (Chinook), "each width of close call" (Method table caption).
15. **Grade**: "grade", "expected use", "the use to expect on each segment" (Chinook), "a smooth curve" / "A curve and a grade" (step 9), "A model fitted after the choice" / "fitted chance of catching chinook" (Chinook), "habitat_grade/v1".
16. **Trial run**: "trial run", "short trial run", and "smoke" (knw_tune_smoke).
17. **Running both definitions through link**: "Running the habitat definitions on link's streams", "whole runs" (step 10), "the comparison" (step 10 settings, Chinook "when the comparison ran"), "all of link's steps" (Chinook, Splits), "the steps link itself uses" (Method). Separately, "this comparison" in Method L849 means the score comparison.
18. **Wetland lines**: "through-wetland structure", "door", "lines through wetlands" (Chinook), "Lines drawn through wetlands of 1 ha or more" (Chinook), "a line drawn through a wetland" (Method), "wetland branch" (step 5).
19. **Stream-line filter**: "on a stream line", "stream line", "ordinary stream lines" (Chinook), "stream lines the tuning scores" (Splits), "Stream edge types scored".
20. **Fished-area filter**: "a usual fished area", "fished area in the usual range" (Splits), "Fished area kept: 10, 10000", "Comparison check: least/largest fished area".
21. **Species range filter**: "where link expects the species", "where expected", "in groups where link expected chinook" (Chinook), "species range" / "chinook's range" (Splits).
22. **Hand-mapped habitat**: "hand-mapped habitat", "the habitat mapped by hand in link" (step 10), "stretches whose habitat has been mapped by hand" (Splits).
23. **Barriers**: "natural barriers such as falls and steep slopes", "barriers", "slopes a species cannot pass", "steep sections a species cannot pass" (Splits), "access gradients" (Method Limits), "obstacle to fish passage" (Splits), "natural barrier … downstream".
24. **Rearing–spawning step**: "dropping rearing that has no spawning nearby" (Method step 10), "link's step that keeps rearing only where it connects to spawning" (Chinook).
25. **Tributary code**: "names the site's tributary in a form the Atlas can check", "1:50k code", "1:50k tributary code the Atlas's crosswalk knows" (Chinook), "tributary code" (Limits), "code-confirmed pick".
26. **Placing sites**: "Putting sites on the stream map", "moved onto a stream", "placed", "snap" ("Snap search radius"), "Placement" (Chinook).
27. **Species × stage**: "species and life stages", "species and stages", "species and stage", "<key>".
28. **Bulkley**: "the Bulkley" (Method step 10), "BULK" (Method site table), "Bulkley watershed group, around Smithers" (Chinook).
29. **The sibling articles**: Method is called "How the tuning works" (Chinook, Splits) and "the methodology article" (Splits). Its own title is "Tuning fish habitat definitions with fish sampling records". Splits is called "(why)" and "The article Splitting streams at fish records shifts the steepest slope mapped as habitat" (Method). Chinook is called "The chinook rearing article" (Method) and titled "Tuning habitat: chinook rearing".
30. **The builder**: "New Graph" (Method step 4), "New Graph Environment" (Chinook), "our" / "we" (Splits, Method).

Same name, different things:
- "parent" has three meanings: "a parent's flow" (Method step 5), "a first-order stream whose parent is order 5" (Chinook), "minimal parent" (Splits).
- "crosswalk" means the 1:50k code crosswalk (Chinook Placement row) and the flow crosswalk (Chinook Flow row).
- "model" means link ("The model we tune is link", Method intro) and the statistical scoring model ("The model also accounts for…", step 7).
- "line": "Atlas line", "stream line" (an edge-type filter), "a stream's own line".
- "split": cutting streams (Splits title) versus regrouping folds (Method step 8, Chinook).
- "step": a pipeline step, "link's steps", and "one step of its own limit" (Method Limits).
- "3.4 %" is the share of fish-catching sites that start a segment (Method step 3, Limits) and also the minimal-network slope at the example visit (Splits, "Why does a cut…").
- "6,100" is the lower bound of candidates per species (Method intro) and the number of visits dropped (Method "Where are fish sampling records lost?").

## 3. Same value at two precisions (or in two formats)

1. Chinook sites before the group filter: "7,823 sites" (Chinook Records row; Method table "no barrier") vs "roughly 7,800 visits" (Splits, "Why does a cut…").
2. Chinook scored sites: "4,858 sites" (Chinook Records row; Method table "scored") vs "about 4,900 visits" (Splits "How does the tuning choose…" and Limits).
3. Kept sites: "45,529" (Method table "kept"; Limits "45,529 placed sites") vs "About 46,000 sites remain" (Method step 5).
4. Visits dropped at placement: "About 4,000 visits are dropped here" (Method step 2) vs "66 % of the 6,100 dropped" (Method "Where are fish sampling records lost?").
5. Candidates: "6,149 habitat definitions" (Chinook) vs Method's "between 6,100 and 8,400", whose lower bound reads as 6,149 rounded.
6. One fifth: "carries under a fifth" (Method step 4, Chinook Flow row) vs "0.2 ratio" (Method step 4 settings).
7. Grade reference: "0.95 quantile" (Method step 9) vs "the top twentieth of reachable stream segments" (Chinook "Before you use it").
8. Slopes as percent vs ratio: "5.49 %" vs "0.0549 m/m", "9 %" vs "0.09", "30 %" vs "0.3", "Connectivity bridge slope: 0.05 m/m" (Method step 6 settings vs prose and tables).
9. Distances: "1 km" (Method, Chinook) vs "1000" (Method step 6) vs "1,000 m" (Chinook Candidates row). Also "50 km or more" (Chinook figure) vs "50000 m" (Method step 9).
10. Mixed precision in one table: Chinook "What changes?" gives on-habitat rates as "14 %" / "18 %" and off-habitat rates as "2.0 %" / "1.1 %".
11. Commit hashes: "4590e2f" (7 characters, Method "Does where link cuts…") vs "f4885b2c" (8 characters, Method Software).
12. Dates: "3 November 2026" (Splits) vs ISO dates "2026-11-05" and "2026-11-02" elsewhere.

## 4. Counts or shares that seem to report the same check but differ

1. Number of species/stages: Method intro says "each of the 6 species and life stages with enough records", and its tables list exactly 6 including chinook rearing. Method Limits also says "3 of the 6 species and stages". But Splits Limits says "chinook rearing all four ways, and the 6 other species and stages both networks could fit", which makes 7.
2. Sites flipping across a limit: Splits "Why does a cut…" says "about 400, and only 7 of those caught chinook" (of ~7,800, across 9 % or 13 %). Splits Limits says "225 … and 7 of those caught chinook" (of ~4,900, across "a chosen limit"). The bases differ, but the identical "7" and the near-identical wording read as one check giving two answers.
3. What counts as a visit starting its own segment: Method step 5 setting says "Segment start taken as the visit's segment within: 5 m". Splits figure caption says "between 1 m below it and 5 m above it". Both underlie the "starts a segment of its own" share (3.4 % vs 3.0 %).
4. "Placed sites": Method Limits says "18,759 of the 45,529 placed sites". But 45,529 is the post-step-5 "kept" count. Placement (step 2) leaves about 48,000 (52,000 − ~4,000).
5. Edge types counted: Method step 7 "Stream edge types scored: 1000, 1100, 2000, 2300" vs step 10 "edge types of the electrofishing visits it counts: 1000, 1050, 1100, 1150, 2000, 2100, 2300, 1250, 1350". Method never says why they differ (Chinook does say its 11,755 is "a wider set").
6. Chinook watershed groups: "136 watershed groups link classified for chinook when the comparison ran" vs "111 watershed groups … where link expected chinook when the tuning ran" (Chinook). The text implies link's chinook range changed between runs but never says so or why.
7. Candidate count: the step 6 grids give 13 size floors × 11 slopes × (1 + 7×6) allowances = 6,149, exactly Chinook's count. Nothing explains how another species reaches 8,400. Nor does anything explain how slope values not in the grid get chosen or listed: bull trout "10.5 %", grayling "3.49 %", steelhead "8.49 %" (Method table). Chinook's "link's among them" hints at it.
8. The close-call choice rule: Method step 7 and "How are two…" say the choice is the close call changing the fewest parts, then the best scorer. The step 7 setting "Near-a-river distance under which the choice passes over a close call: 200 m" adds a rule the prose never states.
9. Atlas-line slope check: Method Limits says scored on the whole Atlas line, "the chosen habitat definition is a close call for 3 of the 6". Splits says the Atlas line's own choice (15 %) "is a close call on neither network's records". These look like the same test but are not described as different.
10. Method site table ("How is a site placed?"): the dropped site 103962_6_1 has "snapped to: yes" on its 239.7 m stream. The "moved" site went to an unnamed stream at 223.1 m although "Pine Creek" (366.4 m) is the only named stream listed. A reader can't reconcile either row with the prose.

## 5. Purpose and where I got most lost

- **Method**: Its job is to lay out the whole pipeline: placing FDIS electrofishing sites, joining them to link segments and flows, scoring thousands of candidate thresholds by left-out-group cross-validation, choosing by a 1-SE rule, then publishing. It also lists every setting. I got most lost in step 7, "Scoring and choosing", and its settings. The statistical model is never named, nor are its response or score measure. Then "fe", "Prior spread … 2.5 cloglog", "deviance", "folds" and the unexplained 200 m pass-over rule all arrive at once.
- **Chinook**: Its job is to recommend a new chinook rearing definition (≥0.75 m³/s or within 1 km of a ≥3 m³/s river, ≤9 %) over link's (≥1.5 m wide, ≤5.49 %), and to show how sure the result is. I got most lost in "Before you use it" on wetland and river lines: "near-a-river pair", "River polygons … get 9 % too", "Lakes keep their own condition", the 2,500 vs 8,400 km. That paragraph is what finally explains the repeated "on stream lines" qualifier.
- **Splits**: Its job is to show that cutting streams at fish observations changes segment slopes and so the tuned slope limit (13 % full, 9 % minimal, 15 % Atlas line). It concludes that the thresholds should be run on the full network using each segment's minimal-parent slope. I got most lost at the segment-start figure: "three of link's networks … link 0.66.0's, link 0.78.2's and link 0.78.1's", when only two networks are ever described. The 400 vs 225 (both "7 caught chinook") counts right after it added to the confusion.
