# How the tuning method stands against Bayesian practice

**Verified:** 2026-12-22 (#474: the scorer's fallback re-read and the scorer's lines brought current; 2026-12-20, #203
in move 8, #177: the three choices it changed re-read; the rest as folded 2026-12-05, #263; the gate's figures are the
minimal network's run, read 2026-11-14) · **Issues:** #185 (this review), #263 (fold); the
store is #95's; it scopes #186 and #203 and feeds the methodology article (#93) and the article on Bayesian practice
(#204) · **Produced by:** the code at this commit, read line by line; the `statistics` store (McElreath 2020 and Gelman
et al. 2013, searched through cred); every quote that cites a page checked on that page by
`data-raw/bayesian_alignment_check.R` (log `scripts/logs/habitat/*_bayesian_alignment_check.txt`) · **Status:** review
complete; the changes it recommends are filed as issues (end of file).

The two books are McElreath, *Statistical Rethinking*, 2nd ed. (2020; "Rethinking") and Gelman et al., *Bayesian
Data Analysis*, 3rd ed. (2013; "BDA3"). Pages are the printed ones. Quotes are short and only where a passage decides
a row; each carries its citekey, the form the check reads.

## In brief

**What the tuning does.** For each species and stage it builds a grid of rules (a size floor, a gradient maximum and
an exception near a river), asks of every rule whether a visit was "in" or "out", and scores how well that predicts
where fish were caught in watershed groups held out of the fit. The rules close to the best form a region; the pick is
the region rule closest to link's `default`. Then one smooth curve of use on size, distance to a river and gradient
grades every segment, unless it predicts held-out groups no better than no rule at all.

**What stands.** The core is what Rethinking's chapter 7 asks for: rules compared by how well they predict data they
were not fitted to, with whole groups held out, the standard error taken from the difference between two rules, and the
near-ties kept together beside the pick. The prior on the sampling terms is a regularising prior at BDA3's default
scale, and the curve already pools groups as a random effect.

**Where it differs, defensibly.** The scorer gives each group a fixed intercept, refitted for a held-out group on its
own visits, so the score asks "within a group, does the rule put fish where they were caught?", not "how many fish will
a new group hold?": the right question for a rule that ranks streams. The prior is a penalty that finds one best value,
not a posterior, and thresholds are reported as a pick and a range, not a distribution.

**What changed.** From knowledge 0.18.0 the curve reads a sampling level unseen in training at the scorer's reference,
the "nested" selection check is nested, and a run stops if the scorer would drop its prior (#203); none moves a
published pick, and the published tables predate all three until the next retune. A fourth, the rules reading a gradient that depended on where fish were caught, was answered by
the move to link's minimal network (#120). #186's pooled curve could use the groups the scorer drops for holding one
outcome (66 of the 111 groups chinook rearing's visits fall in).

**What this is not.** A refit of anything, or a verdict that the method is wrong.

## The questions, one at a time

### Is the score an honest out-of-sample test? (Rethinking ch. 7, 13; BDA3 ch. 7)

With clustered data Rethinking splits the out-of-sample test in two:

> "If we wish to validate a model against the specific clusters used to fit the model, that is one thing. But if we instead wish to compute predictions for new clusters, other than the ones observed in the sample, that is quite another." (mcelreath2020StatisticalRethinking, p. 426)

Each fold of whole groups is held out (`.tune_fold_setup`); the rule, effort, data-set and era coefficients come from
the other folds; each held-out group refits its own intercept on its own visits (`.tune_group_dev`), and the score is
the summed binomial deviance at that estimate. Holding out whole groups is the strict form the book describes for new
clusters (p. 428), but the book then predicts the left-out cluster from the population, which the scorer does not. The
score is a plug-in deviance where lppd averages over the posterior (BDA3 p. 174), and since the held-out intercept is
fitted on the outcomes scored, it measures how well a rule ranks visits within a group, optimistic by about one
parameter per group, about alike for every rule (derived here), so comparisons between rules hold. **Differs, defensibly**: a group's base rate is not the rule's to predict.

### Is the region a comparison or a selection? (Rethinking ch. 7; BDA3 ch. 7)

Two scores are told apart by the uncertainty of their difference:

> "we don’t use their standard errors but rather the standard error of their difference." (mcelreath2020StatisticalRethinking, p. 227)

and picking the single lowest throws away what the differences say:

> "This kind of selection procedure discards the information about relative model accuracy contained in the differences among the CV/PSIS/WAIC values." (mcelreath2020StatisticalRethinking, p. 225)

The SE of each rule's difference from the best is √(groups) × the sd of the per-group differences, the book's
`sqrt(n*var(diff))` (p. 228) with the group as the unit: **aligned**, though the book warns that each score's SE
understates uncertainty in small samples (p. 227), and the thinnest keys have 6 and 11 groups. The one-SE width is a parsimony
convention neither book sets (`R/tune_repick.R`), and the pick inside the region is a preference for link's rule the
scores do not make, whose pull `research/baseline_anchoring.md` measures (#141). Choosing among thousands of rules also
flatters the winner:

> "when these methods are used to choose a model selection, the predictive performance estimate of the selected model is biased due to the selection process." (gelman_etal2013Bayesiandata, p. 182)

The nested check (`honest`) was meant to measure that and, until knowledge 0.18.0, was not nested: fold *k*'s pick read
scores from fits that trained on fold *k*. BDA3's remedy is "another level of cross-validation" (gelman_etal2013Bayesiandata, p. 182). From 0.18.0 each fold's pick is made from the other four folds' scores alone, scored on inner folds (**aligned**); the published tables predate it. The bootstrap resamples groups of the fixed scores and refits nothing,
so it measures the choice's stability given the scores (**differs**).

### Is the prior a prior? (Rethinking ch. 4, 7, 11; BDA3 ch. 13, 16)

A regularising prior slows learning from the sample (Rethinking p. 214), and fitted as a penalty gives the posterior
mode and nothing more:

> "Ridge regression does not compute a posterior distribution." (mcelreath2020StatisticalRethinking, p. 216)

The data-set and era coefficients carry a normal prior, SD 2.5 on the cloglog scale, as a ridge in the scorer and a
fixed `paraPen` penalty in the curve; the rule, effort and group terms carry none. It is **aligned** in purpose: without
it separated levels ran to hazard ratios past a hundred million (#84), the instability BDA3 calls common:

> "Separation is surprisingly common in applied logistic regression, especially with binary predictors, and in practical work is often handled inappropriately." (gelman_etal2013Bayesiandata, p. 412)

BDA3's default is scale 2.5 (p. 416), with binary inputs put on this footing:

> "Binary inputs are shifted to have a mean of 0 and to differ by 1 in their lower and upper conditions." (gelman_etal2013Bayesiandata, p. 415)

Our dummies differ by 1, so the scale per unit matches (era's two later levels differ from each other with prior SD
2.5·√2), and centring would move only the intercept, which the group intercepts absorb. It differs in family (normal,
not Cauchy), link (cloglog, not logit) and scope (the sampling terms only, where BDA3's covers every coefficient but the
constant). A prior on a link scale is best checked on the outcome scale, since

> "A flat prior in the logit space is not a flat prior in the outcome probability space." (mcelreath2020StatisticalRethinking, p. 328)

and no such check was run (#186 takes it). The scorer's fallback to `stats::glm.fit`, which takes no prior, is out of
reach of the penalised terms, because the ridge gives each data-set or era column a pseudo-row of its own; only an
unpenalised column aliased with the groups could reach it. That is a check: under the prior such a fold stops the run,
naming the fold and the column (#203). The absorbed fit finds such a column by its size once the group means are taken
out, against its size before (#474). From knowledge 0.18.0 until #474 it looked for exactly zero, which rounding leaves
only where every group's value is zero or a power of two, so a log area constant within the groups was kept, with an arbitrary coefficient, and the check
said nothing. No fold of the published run holds one: of the groups the seven keys model, one coho group was fished over
a single area throughout, and on the main folds the log-area, data-set and era columns keep at least 0.14 of their size
(2026-12-22).

### Fixed or pooled groups? (Rethinking ch. 13; BDA3 ch. 5, 15)

A fixed intercept per group is a group effect with no shared prior:

> "The first J1 components, which are implicitly modeled as exchangeable with infinite prior variance, are sometimes called fixed effects." (gelman_etal2013Bayesiandata, p. 383)

Rethinking calls such models amnesiac (p. 399), and pooling helps most where a group has little data (p. 413). The
scorer absorbs a fixed intercept per group (`.tune_glm_fe`, #83) and first drops each group whose visits all caught the
species or none did (`.tune_modelled`), whose intercept would run to infinity: chinook rearing keeps 45 of the 111
groups its visits fall in, steelhead 11 of 78, westslope cutthroat 6 of 14 (each key's `groups` and `groups_both`). The
curve pools the group as a random effect by REML, but on the same reduced groups, and scores a held-out group by its own
refit intercept. **Differs**: cheap for scoring thousands of rules and right for the within-group question, but the
dropped groups, most groups for the thinnest keys, inform nothing. #186 tests a pooled curve.

### What does the grade predict, and for which group? (Rethinking ch. 13)

A multilevel model can predict for an average cluster or marginally over clusters, chosen by the question (Rethinking
pp. 428–429). The grade leaves the group effect out (mgcv's `exclude`), reads at the median effort, the commonest
data set and the latest era, and divides by the 95th percentile of the rates of accessible segments. **Aligned**: the average
group is the right reading for a map compared across groups. What no score tests is the between-group part, since every
score refits the group's base rate.

### Is the gate a fair comparison? (Rethinking ch. 7; BDA3 ch. 7)

A curve's grades are withheld when its held-out deviance is no better than no rule's on the same visits and folds: a
point comparison, with no SE, where a tie withholds. The curve's smooths are penalised, a prior on wiggliness ("Bayesian penalized (P) splines" (gelman_etal2013Bayesiandata, p. 490); a fixed ridge in Rethinking p. 118), so the gate does not double-count
complexity. **Differs**: two things lean toward publishing, the curve's variables chosen on the folds that score it
(BDA3 p. 182) and a point comparison that publishes on any improvement. On the minimal network's run it withholds two
keys of seven (coho and westslope cutthroat rearing).

### Effort: offset or covariate? (Rethinking ch. 11)

Exposure enters a rate model as an offset, and a free coefficient is a hypothesis of its own:

> "You can also put a parameter in front of log τi , which is one way to model the hypothesis that the rate is not constant with time." (mcelreath2020StatisticalRethinking, p. 357)

`log(area)` enters the scorer and curve free and unpenalised. Under a cloglog link a coefficient of one is the model in
which each square metre fished carries the same chance of a catch (derived here), so the free coefficient lets the rate
per square metre change with area; electrofishing a larger area plausibly catches less per square metre (not tested).
**Differs, defensibly**; the offset is a cheap test for #186.

### Is "no fish caught" an absence? (Rethinking ch. 12, 15)

> "In ecology, the absence of an observation of a species is a subtle kind of observation. It could mean the species isn’t there." (mcelreath2020StatisticalRethinking, p. 499)

Or it is there and was missed. The response is whether the species was caught at the visit, and the grade says so:
expected use per standard electrofishing visit, not habitat quality (`R/grade.R`). **Differs**, honestly labelled.
Separating absent from missed needs repeat visits and an occupancy model, which Rethinking names (p. 499) and does not
teach; `data/fdis_repeat_surveys.csv` lists duplicate loads of one survey, not repeat visits.

### What causes what? (Rethinking ch. 5–6; BDA3 ch. 8)

Which variables belong in a model is a causal question a predictive score cannot settle:

> "It means that WAIC cannot be used to infer causation." (mcelreath2020StatisticalRethinking, p. 228)

and how data were collected belongs in the model unless the design makes it ignorable (BDA3 p. 198). Crews chose where
and how hard to fish by era and data set, which the method adjusts for as nuisance terms, the move for a confound
(Rethinking p. 183). Three arrows run from the outcome into the inputs. link codes `access_bt = 2` when a bull trout
record sits upstream, and the method never uses the code as a predictor. link's full network cuts segments at fish
records, which is why the tuning reads the minimal network since 2026-11-13 (`gradient_col`, #120; fixed-window
gradients are #70). And a visit whose catch blocks the species' absence (`status` `blocked`) is left out, which drops
recorded zeros only:

> "Complete case analysis is at best inefficient. It throws away data. But it can also produce bias, depending upon the causal details." (mcelreath2020StatisticalRethinking, p. 499)

A blocking code is mostly a fish named too loosely to rule the species out (`data/fdis_species_codes.csv`), so a
blocked absence may be the species itself, missingness caused by the outcome, where "the variable causes its own missing values" (mcelreath2020StatisticalRethinking, p. 503). Access does
not turn on the catch (it reads natural barriers before link's observation overrides), nor does range (link's fixed
table per group, `wsg_species_presence`); under fixed intercepts range decides which groups are compared, not the
comparison within one.

### Are the inputs measured? (Rethinking ch. 15)

Every input the rules read is an estimate: placement, gradient, modelled flow, a width model, a walk capped at 50 km.
Rethinking carries such error into the model:

> "Each observed predictor value is a draw from a distribution with an unknown mean, the true value, but known standard deviation." (mcelreath2020StatisticalRethinking, p. 495)

The method drops the worst cases (snap limits, `d_floor`) and carries the rest as exact. **Differs**; for most inputs
the error's size per visit, which the book's approach needs, is not known.

## The steps

One row per step of `inst/method/pipeline.csv`. A step's verdict is its overall reading; a part that should change
is named in its text, and its settings and unkeyed choices carry their own verdicts below.

| step | what it does | against the books | verdict |
|---|---|---|---|
| 1 | The fish records | Reads the export and keeps one copy of a survey loaded twice: data, not inference. | no bearing |
| 2 | Putting sites on the stream map | A visit's placement is an estimate carried as exact; the snap limits drop the worst (Rethinking ch. 15). | differs |
| 3 | `link`’s stream segments | link's full network cuts segments at the fish records of the species it models, so there a segment's length and gradient depend on the outcome (an arrow from outcome to predictor; Rethinking ch. 6). Since 2026-11-13 the tuning reads the minimal network, which makes no such cut (#120); the rules' reading of it is step 7's `gradient_col` (#70). | aligned |
| 4 | How much water each stream carries | A modelled flow read as measured (Rethinking ch. 15). | differs |
| 5 | Joining each site to its segment | Joins the inputs and each species' presence where link expects it. Access reads barriers before observation overrides and range is link's table per group, so neither is decided by the visit's catch; an absence blocked by another code is dropped, which removes recorded zeros only, some of which may be the species under a looser name: complete-case analysis (Rethinking pp. 499, 503). | differs |
| 6 | Candidate habitat definitions | A set of candidate models compared out of sample, as Rethinking ch. 7 asks; the larger the set, the more the winner's score flatters it (BDA3 p. 182), and the grid is that set (the bias of choosing among it is step 7's). | aligned |
| 7 | Scoring and choosing | Whole groups held out and the SE of a difference taken over groups (aligned); a plug-in deviance with each held-out group's intercept refit on its own outcomes, fixed group intercepts, a one-SE width, and a pick by nearness to `default` inside the region (differs, each defensible), with the region anchored on the best score, which choosing among thousands of rules flatters (BDA3 p. 182; step 8's nested check measures it from knowledge 0.18.0, and the published tables' check was not nested); since the tuning moved to the minimal network no cut the rules' gradient reads is made at a fish record, though a visit with fish still sits at a cut slightly more often (3.4 % against 3.0 %; `gradient_col`, #120). | differs |
| 8 | Checking the choice is not luck | Other fold seeds (aligned); a bootstrap of fixed scores, which measures stability, not estimation uncertainty (differs); and a nested check, nested from knowledge 0.18.0 (aligned, `honest_nesting`; the published tables predate it). | differs |
| 9 | A curve and a grade | Groups pooled as a REML random effect and smooths penalised (aligned), graded at the average group (aligned); scored by refit intercepts on an outcome-selected set of groups, and gated by a point comparison on the folds that chose its variables (differs); an unseen sampling level read as the scorer reads it from knowledge 0.18.0 (aligned, `curve_unseen_mode`; the published tables predate it). | differs |
| 10 | Running the habitat definitions on `link`’s streams | Regenerates link's flags under each rule: no inference, apart from the lift's bootstrap of placed record locations (`cmp_n_boot`). | no bearing |
| 11 | Publishing | Publishes a pick, its region's range and a 1.96 reading, not a distribution of thresholds (Rethinking ch. 3's summaries of a posterior). | differs |

## The settings

One row per key of `inst/method/settings.csv`. `no bearing` means no statistical choice turns on the value.

| key | step | value | against the books | verdict |
|---|---|---|---|---|
| `sentinel_min` | 1 | 9999 | A data-cleaning code: FDIS's no-value marker read as missing. | no bearing |
| `junk_year_min` | 1 | 1950 | Which visits are in the record at all; no estimate turns on it beyond the era term. | no bearing |
| `junk_year_max` | 1 | 2022 | As `junk_year_min`. | no bearing |
| `snap_search` | 2 | 500 m | A search radius; the two limits below decide which placements are kept. | no bearing |
| `snap_limit` | 2 | 200 m | A visit snapped further than this from an unconfirmed stream is dropped, and one kept is placed as if exactly. Placement is measurement error in every predictor the visit reads (Rethinking ch. 15, p. 495); the method drops the worst cases and carries the rest as exact. Its sensitivity was measured (#91). | differs |
| `snap_limit_code` | 2 | 500 m | As `snap_limit`, for a pick on a stream the 1:50k code names. | differs |
| `snap_edges_excluded` | 2 | 6010 edge type | Which Atlas lines a visit may land on: topology, not a statistical choice. | no bearing |
| `ws50_code_length` | 2 | 45 characters | A format check on the 1:50k code. | no bearing |
| `ws50_code_zeros` | 2 | 42 characters | A format check on the 1:50k code. | no bearing |
| `flow_far_low` | 4 | 0.2 ratio | Which modelled flow a segment carries. The flow is an estimate read as if measured: predictor measurement error (Rethinking ch. 15), never carried into the fit. | differs |
| `cw_agree_min` | 5 | 0.9 share | A control on the width model, not an input to any fit. | no bearing |
| `flow_parent_edges` | 5 | 1100; 1150; 1300; 1350; 2300 FWA edge type | Topology of the parent-flow fallback (26 visits in the published evidence build, its ledger's `flow_from_parent`). | no bearing |
| `regulated_edges` | 5 | 1100; 1150; 1300; 1350; 2300 FWA edge type | Topology of a dam's regulated reach. | no bearing |
| `walk_q` | 5 | 1; 3; 5; 10; 20; 30; 50 m3/s | The river sizes a walk is measured to; each is a candidate in the grid and scored out of sample. | no bearing |
| `place_window` | 5 | 5 m | How a visit is matched to its segment's start. | no bearing |
| `place_overlap` | 5 | 0.01 m | A geometric tolerance at segment breaks. | no bearing |
| `wetland_ha_min` | 5 | 1 ha | Defines which lines are a wetland branch, outside the stream population scored. | no bearing |
| `lake_ha_min` | 5 | 100 ha | Defines which lines are a lake branch, outside the stream population scored. | no bearing |
| `dam_snap` | 5 | 500 m | Matches dams to segments. | no bearing |
| `regulation_min` | 5 | 10 % | Which dams count as regulating. | no bearing |
| `barrier_natural` | 5 | GRADIENT; FALLS; SUBSURFACE_FLOW; USER_DEFINITE | Which natural barriers block access, read before link's observation overrides so fish records do not decide access, and so which visits are in the population (`population_gate`). | no bearing |
| `walk_nontarget_edges` | 5 | 1100; 1150; 1300; 1350; 2300; 1400; 1450 FWA edge type | Where a walk may end (the bank rule, #73). | no bearing |
| `walk_hops` | 5 | 60 hops | When a walk stops; a stopped walk reads the cap (`dist_cap`). | no bearing |
| `grid_mad` | 6 | 0.1; 0.15; 0.2; 0.28; 0.35; 0.5; 0.75; 1 m3/s | The flow floors compared. A grid of candidate rules scored out of sample is the model set Rethinking ch. 7 compares; the range was not varied. | aligned |
| `grid_width` | 6 | 1; 1.5; 2; 3; 4 m | As `grid_mad`, for width floors. | aligned |
| `grid_grad` | 6 | 0.03; 0.04; 0.0549; 0.07; 0.09; 0.11; 0.13; 0.15; 0.2; 0.25; 0.3 m/m | As `grid_mad`, for gradient maxima; the ladder's top was tested (#67). | aligned |
| `grid_q` | 6 | 1; 3; 5; 10; 20; 30; 50 m3/s | As `grid_mad`, for the near-river exception's river sizes. | aligned |
| `grid_d` | 6 | 100; 250; 500; 1000; 2000; 5000 m | As `grid_mad`, for the exception's distances. | aligned |
| `edge_stream` | 7 | 1000; 1100; 2000; 2300 FWA edge type | Which branch is scored; rivers, wetlands and lakes are scoped out, not modelled. | no bearing |
| `area_range` | 7 | 10; 10000 m2 | Trims fished areas outside 10 to 10,000 m²; with `log_area` free (`log_area_free`) it bounds the range the effort slope is fitted on. | no bearing |
| `cmp_area_min` | 10 | 10 m2 | The comparison's restatement of `area_range`. | no bearing |
| `cmp_area_max` | 10 | 10000 m2 | As `cmp_area_min`. | no bearing |
| `gradient_col` | 7 | segment_gradient | The rules read link's segment gradient. link's full network cuts segments at the fish records of the species it models, so there the segment, and its gradient, depend on the outcome: a predictor partly caused by the outcome, which a DAG of the evidence (Rethinking ch. 6, p. 185) draws as an arrow from outcome to predictor. The method measured it (#92, #149), scored setups on other gradients, and since 2026-11-13 reads the minimal network, cut at no fish record (#120), where a visit with fish starts its own segment about as often as one without (3.4 % against 3.0 %); fixed-window gradients, whose length would not depend on where streams are cut, are #70. | aligned |
| `seed` | 7 | 54 | The fold seed, fixed, and the pick repeated on four more (`seeds_more`). | aligned |
| `folds` | 7 | 5 | Five folds of whole watershed groups, each held out once: cross-validation with the group, not the visit, as the unit, as Rethinking ch. 13 frames prediction for clusters not in the sample (p. 428). BDA3 notes that each fold's prediction, made from less than all the data, underestimates the fit (p. 175). | aligned |
| `fit` | 7 | fe | The scorer absorbs a fixed intercept per group: in BDA3's terms a group effect with infinite prior variance (p. 383), which Rethinking ch. 13 calls amnesia (p. 399). It drops every group with only one outcome (`one_outcome_groups`), so chinook rearing scores 45 of the 111 groups its visits fall in. Defensible for comparing rules within groups; a pooled curve is tested in #186. | differs |
| `prior_sd` | 7 | 2.5 cloglog | A normal prior, SD 2.5 on the cloglog scale, on the data-set and era terms, as a ridge (MAP, not a posterior: Rethinking p. 216, BDA3 p. 311). Rethinking calls this a regularising prior (p. 214) and BDA3's default for logistic coefficients is scale 2.5 (p. 416). Its dummies differ by 1, as BDA3's binary inputs do (p. 415); it differs in its family (normal, not Cauchy), its link (cloglog, not logit) and its scope (the sampling terms only, where BDA3's default covers every coefficient but the constant, p. 416), and no prior predictive check was run (Rethinking p. 328). Compared with no prior in #84. | aligned |
| `se_region` | 7 | 1 SE | The region's width: every rule within one SE of the best is in it. A parsimony rule fixed before the run (`R/tune_repick.R:6-7`), a convention neither book sets; the SE itself is Rethinking's SE of a difference (`se_formula`, aligned). | differs |
| `se_strict` | 7 | 1.96 SE | 1.96 SE widens the region, so its pick moves toward `default`; stricter only about calling `default` worse. 1.96 is a convention Rethinking says is hard to defend (p. 56); it is reported beside the main reading, not used to pick. | differs |
| `d_floor` | 7 | 200 m | The pick moves off an exception under 200 m, because mainstem catches snapped to a tributary mouth cannot be told apart: placement error handled by excluding rules, not by modelling it (Rethinking ch. 15). | differs |
| `smoke_tol_null` | 7 | 0.25 deviance | The no-rule model's held-out deviance may exceed the in-sample null (each group at its own rate) by at most 25 %: a check that the scoring machinery works. | no bearing |
| `smoke_coef_max` | 7 | 5 cloglog | Fails a key whose largest non-group coefficient (nuisance or rule) on the smoke run's rules exceeds 5, twice `prior_sd`: a detector of separation, the instability BDA3 ch. 16 names (p. 412) and the prior is there to hold. | aligned |
| `min_wsg` | 7 | 5 groups | A key needs five groups with both outcomes to be fitted; under fixed intercepts only those groups inform a rule. | no bearing |
| `power_wsg` | 7 | 10 groups | A label: under ten groups a fit is called underpowered. | no bearing |
| `spawn_codes` | 7 | IM; M; MT; SP; ST | The maturity codes that make a spawning response: the outcome is a proxy, read as exact (Rethinking names outcomes that cannot be trusted, p. 249, and treats error on a continuous outcome, p. 491). | differs |
| `spawn_large` | 7 | 350 mm | As `spawn_codes`, a length that counts as a spawner. | differs |
| `flow_src` | 7 | pick | Which flow the rules read (wet's pick). | no bearing |
| `lake_target` | 7 | FALSE | Which rivers a walk may end on. | no bearing |
| `era_breaks` | 7 | 1994; 2004 | Era is in the model so a rule is not credited with a change in how crews sampled: adjustment for a confound in the sense of Rethinking ch. 6 (p. 183), with a prior (`prior_sd`). The breaks are a convention, not varied. | aligned |
| `seeds_more` | 8 | 55; 56; 57; 58 | The pick repeated on four more fold splits: a check that the pick does not rest on one split of the groups. | aligned |
| `n_boot` | 8 | 200 | 200 resamples of the groups' rows of the fixed held-out scores, re-picking each time with no refit: the stability of the choice given the scores, not uncertainty in the estimates (`boot_no_refit`). | differs |
| `seed_boot` | 8 | 541 | The bootstrap's seed. | no bearing |
| `dist_cap` | 9 | 50000 m | A walk that reaches the sea or stops reads 50 km: a censored predictor carried as observed (BDA3 treats censored outcomes, p. 224; a censored predictor is the missing-covariate case). | differs |
| `q_default` | 9 | 10 m3/s | The river size the curve walks to when the pick has no exception. | no bearing |
| `curve_k` | 9 | 6; 6; 6 | Basis sizes of the smooths, whose wiggliness REML penalises: a prior on wiggliness, as in BDA3's Bayesian penalised splines (p. 490; Rethinking's fixed ridge on spline weights, p. 118, is the same idea), with the smoothing parameter estimated (empirical Bayes), not integrated. mgcv's penalty is not checked against Wood, which is not in the store. | aligned |
| `grade_ref` | 9 | 0.95 quantile | The grade is a segment's rate over the 95th percentile of accessible segments' rates: a scaling. | no bearing |
| `grade_classes` | 9 | 0; 0.2; 0.4; 0.6; 0.8; 1 | Fifths of the grade, for maps. | no bearing |
| `grad_clamp` | 9 | 0.2 m/m | Gradients over 20 % are read as 20 % by the curve and the grade, so the curve is not extrapolated past where the visits are. | no bearing |
| `dist_offset` | 9 | 10 m | A constant before the log of distance. | no bearing |
| `grade_grad_col` | 9 | gradient | A column choice, held to the curve's gradient. | no bearing |
| `grade_size_mad` | 9 | mad_pick | A column choice. | no bearing |
| `grade_size_width` | 9 | channel_width | A column choice. | no bearing |
| `bridge_distance` | 10 | 10000 m | link's connectivity rule, applied as link applies it. | no bearing |
| `bridge_gradient` | 10 | 0.05 m/m | As `bridge_distance`. | no bearing |
| `cmp_n_boot` | 10 | 200 | 200 resamples of placed bcfishobs record locations for the comparison's lift. Locations cluster by group and the bootstrap ignores it, so the interval is likely too narrow (Rethinking ch. 13's clusters; not measured). | differs |
| `cmp_check_edges` | 10 | 1000; 1050; 1100; 1150; 2000; 2100; 2300; 1250; 1350 FWA edge type | Which visits the comparison counts. | no bearing |
| `tuned_as` | 10 | door | Which wetland structure is reported as tuned. | no bearing |
| `structures` | 10 | reported | Which through-wetland structures the comparison runs: the reported one beside `default`, or every one a species has. | no bearing |
| `cmp_seed_boot` | 10 | 542 | The comparison bootstrap's seed. | no bearing |
| `link_default_flow` | 10 | unset | Which flow link's `default` reads. | no bearing |

## Choices with no settings key

The choices this review most needs have no settings key; each row names the line that makes it, and the check fails
when that line no longer holds the code it names or the code appears elsewhere in the file too.

| choice | where | what it does, against the books | verdict |
|---|---|---|---|
| `response_presence` | `R/tune_run.R:323` | The rearing response is whether the species was caught at the visit; a miss reads as an absence (Rethinking p. 499). | differs |
| `population_gate` | `R/tune_run.R:320` | Visits outside link's range for the species (a fixed table per group) or with a blocked absence are left out (the barrier filter on the next line is `barrier_natural`). Only the blocked absence turns on the catch: it drops recorded zeros only, some of which may be the species under a looser name (Rethinking pp. 499, 503). | differs |
| `cloglog_link` | `R/tune_score.R:278` | A binomial GLM with a complementary log-log link: a hazard reading, natural for detection with effort. BDA3 names it a standard link (p. 407); neither book fits it. The GLM frame is Rethinking ch. 10's. | aligned |
| `log_area_free` | `R/tune_score.R:246` | Effort as a free, unpenalised coefficient, not an offset: the hypothesis that the catch rate per square metre changes with the area fished (Rethinking p. 357). | differs |
| `one_outcome_groups` | `R/tune_score.R:223` | Groups whose visits all caught the species, or none did, are dropped before scoring and before the curve: under fixed intercepts they inform nothing, under pooling they would. | differs |
| `stratified_folds` | `R/tune_score.R:233` | Groups are ranked by detections and dealt to folds in shuffled blocks, so the folds hold similar numbers of detections: a design choice for the score's variance. | no bearing |
| `heldout_intercept` | `R/tune_score.R:465` | Each held-out group refits its intercept on its own outcomes before its deviance is taken: a score conditional on the group's base rate (Rethinking p. 426). | differs |
| `prob_clamp` | `R/tune_score.R:452` | Probabilities held inside 10⁻¹² of 0 and 1, capping one visit's deviance: a numerical guard, and the smoke run stops a key with any visit at the cap. | no bearing |
| `fallback_no_prior` | `R/tune_score.R:291` | A fold where the absorbed fit drops a column the dense fit keeps would be refit by `glm.fit`, without the prior; under the prior only an unpenalised column aliased with the groups can send it there. Such a fold stops the run with the fold and column named, so the method never scores a fold without its prior (#203), for any log area constant within the groups from #474 and, before it, only where rounding left exactly zero; the published tables predate the guard. | aligned |
| `unseen_reference` | `R/tune_score.R:256` | In the scorer a held-out visit whose data set or era training lacked takes the reference level: a zero contrast, the mean of the zero-centred prior on that contrast. One such visit in the scorer's population on the full-network run before the promotion (westslope cutthroat rearing), none in the other six keys; the same on the minimal network's run, the published one (`unseen_level_visits` in each `data/tune/<key>_tune.csv`). | aligned |
| `curve_unseen_mode` | `R/tune_curve.R:155` | From knowledge 0.18.0 the curve reads a held-out visit at a level training lacked at the training factor's first level, the zero contrast the scorer gives it, and counts such visits (`curve_unseen_level_visits` in the summary); before, it took training's commonest level, so the gate's two sides treated it differently. It matters only where a held-out group mixes seen and unseen levels. The published tables predate it (#203). | aligned |
| `se_formula` | `R/tune_score.R:498` | √(groups) × the sd of per-group differences from the best: Rethinking's SE of a difference (p. 227) with the group as unit. | aligned |
| `pick_nearest_default` | `R/tune_score.R:505` | Inside the region, the rule with the fewest departures from `default`: a preference the scores do not make (#141). | differs |
| `honest_nesting` | `R/tune_score.R:203` | From knowledge 0.18.0 fold *k*'s pick is made on the other folds alone, every rule rescored there on fits that never saw fold *k*, and scored on fold *k* from a fit trained without it: the check is nested (#203). The published tables' nested-check columns predate it. | aligned |
| `boot_no_refit` | `R/tune_score.R:179` | Resamples groups of the fixed score matrix and re-picks, refitting nothing. | differs |
| `curve_group_effect` | `R/tune_curve.R:114` | The group as a random effect by REML: partial pooling with its variance estimated, not integrated (Rethinking ch. 13; BDA3 ch. 5). | aligned |
| `curve_reference` | `R/tune_curve.R:124` | The curve and grade are read at the median effort, the commonest data set and the latest era: a reference point, a convention. | no bearing |
| `grade_gate` | `R/tune_run.R:294` | Grades withheld when the curve's held-out deviance is no lower than no rule's on the same visits: a point comparison, a tie withholds. | differs |
| `grade_average_group` | `R/grade.R:64` | The grade leaves the group effect out: Rethinking's average actor (p. 428), an average cluster, right for comparing segments across groups. | aligned |


## What to try in the retune

Each item is an issue, planned and reviewed on its own.

- **Done in knowledge 0.18.0, published at the next retune: the curve takes the reference for an unseen level, the
  fallback is guarded and the nested check is nested** (`curve_unseen_mode`, `fallback_no_prior`, `honest_nesting`):
  #203. None moves a published pick. The unseen level could move only a gate; on the published run the curve reads one
  such visit, in westslope cutthroat rearing, and its held-out deviance moves by 0.013 (#63's control,
  `data-raw/exception_evidence_check.R`). The closest gates are bull trout spawning (published by 3.4) and grayling
  rearing (published by 16.2).
- **Score rules on slopes over fixed lengths of stream, and check modelled slopes against measured ones**
  (`gradient_col`): #70.
- **A pooled curve, scored both ways** (#186): a full posterior rather than REML plug-ins, priors on the smooths, the
  one-outcome groups kept, and each held-out group scored both by its own refit intercept and as a new group, for the
  pooled curve and today's alike. Two cheap additions: an offset for `log(area)` beside the free coefficient, and a
  prior predictive check of the data-set and era prior on the rate scale.
- **An article says where the method stands** (#204): `vignettes/tuning-bayesian-practice.Rmd`.

## Limits of this review

- It reads the method; it fits nothing. Every verdict about a size of effect is a question for the issue that makes
  the change.
- Occupancy models (MacKenzie et al.) and mgcv's penalty scale (Wood) are not in the store, so those rows stop at what
  the two books say.
- A page cited without a quote is not machine-checked; the meaning audit re-read each one.
- Statements about the method hold for the code at this file's commit. The check fails when the line behind an unkeyed
  choice moves, but not when a function's meaning changes around it; the code paths named in the prose by function are
  not machine-checked.

## The meaning audit

A second reader audited every row for meaning against the code and the pages over three rounds on
2026-11-12, each reading the previous round's fixes, ending on an enumeration of the should-change verdicts. Pages re-read, quoted or not. Rethinking: 56,
118, 119, 161, 162, 183, 185, 210, 214, 216, 225, 227, 228, 249, 328, 357, 376, 377, 399, 413, 426–430, 491, 495,
499–503, 517, 521. BDA3: 174, 175, 182, 198, 224, 225, 311, 383, 407, 412, 415, 416, 490. The rounds' findings are in
the #185 planning archive.
