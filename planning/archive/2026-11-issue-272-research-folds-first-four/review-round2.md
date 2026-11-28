## Checklist read

I applied the mechanism the brief names (a fold trim that keeps a sentence but drops what made it true), not the soul code-check checklist. I read each original at `origin/main` in full beside its folded file and enumerated every sentence with a number, a quantifier, a caveat or a row-cite. Approximate set sizes: chinook_window_flow about 95 sentences (plus 4 tables), database_builds about 105, minimal_network_tuning about 150, rainbow_rearing_tuned about 120. These are my counts from reading, not a script's. I also checked the guard edit in `data-raw/chinook_window_tune.R`: extracting the "### The verdict rule" section (to the next level 2 or 3 heading) from `267fcd06` and from the working file gives identical text (32 lines), so the guard still passes.

The eight HEAD fixes are accurate against the originals. Two notes on them:
- `minimal_network_tuning.md:158` "All but 0.4 km (the connectivity stage)" corrects an original that was self-contradictory. It is right, but `:162-163` still says the 1.2 % "all of it in small streams near large rivers", which is the original's wording.
- `database_builds.md:252` now names the added column and parent flows. It lost the original's reason that the published build's species-column order is catalog order, so "moves those two tables' species columns once" has no stated cause (finding D2).

## Findings

### chinook_window_flow.md

**C1 (cosmetic).** `:262-263`. The folded wording is "…and only 16 chinook visits moved, a difference that small was always going to be hard to score". It is a comma splice between two clauses. No facts are lost. **Rule:** none

No other defect. The dropped sentences (no parent segment, 233,984 rows, the group list, "What next") have no dependent pointer left. The "6 of 4,858 / 138 of 300 / 16 chinook / 41 windows / 75 % / third to nine-tenths" figures all check against the original and its tables.

### database_builds.md

**D1 (wrong count).** `:117-118`.
- Original (`:123-124`): "for CO and ST … RB, CO and ST borrow another key's share … BT spawning and GR have only `door`", so three keys borrow in the #92 estimate of "about 46 of its 164, 28 %".
- Folded: "five keys borrow another key's share".
- Five is the count for the later `default`-cost projection, where BT spawning and GR also borrow. In the structures section BT spawning and GR have no dropped rules, so they contribute 0 and do not borrow. The sentence now says five where the original said three, and loses "BT spawning and GR have only `door`". **Rule:** none

**D2 (cause dropped).** `:249-253`.
- Original (`:262-266`): "That order is not the published build's (its ledger lists both species groups in catalog order), so the next evidence build moves the two tables' species columns once."
- Folded keeps "so the next evidence build moves those two tables' species columns once" but drops the parenthetical reason. Nothing says the published build's order differs from the sorted one. **Rule:** none

**D3 (staging caveat dropped).** `:119-121`.
- Original (`:125-128`): the WCT every-structure run equalled #92's tracked tables "on fresh 0.44.0 where #92 ran 0.43.0, from #92's grade, curve and evidence tables staged for the first pass. The reruns read the host's own older tables (2026-10-25's picks) … and so differ from the tracked tables as they should."
- Folded: "WCT rearing's every-structure run equalled #92's tracked tables row for row (1.7e-14)". It no longer says the equality held only on staged #92 inputs, and that the other runs used the host's own, different tables. **Rule:** none

**D4 (minor).** `:117`. The original's "(from the remote link)" on #92's minutes, and its CH 31 % equality for the contended pass, are gone. The conclusion "cannot tell contention from inputs" still stands on WCT alone, so this is not a defect. **Rule:** none

### minimal_network_tuning.md

**M1 ("each" with its exception dropped).** `:194-195` against original `:241-242`.
- Folded: "`0310` … placed the published build's 45,529 visits, each at the same blue line, measure and Atlas line".
- Original: "every visit at the same blue line, measure and Atlas line as on the published build. **172 sit on a minimal segment that runs across Atlas lines and keeps another line's id**; the visit's flow, width and walks read the visit's own line, so nothing the tuning reads moves."
- The 172-visit qualifier is gone, and the later "732 visits sit on a segment of another line" (`:185`) now has no companion. **Rule:** none

**M2 (limitation dropped, claim kept).** `:232-233` against original `:281-283`.
- Original: "Taking out every break but barriers and access gradients together (fish records, crossings and habitat end points, **on another link version**) barely moves the segment gradient's agreement with gradients measured on site (0.678 against 0.690); **these runs cannot say how much of that any one break source carries.**"
- Folded: "Taking out every break but barriers and access gradients barely moves the segment gradient's agreement … (0.678 against 0.690)", under the "Fish records" bullet.
- Dropped: that 0.690 is a different link version, and that no single break source can be separated. Only the crossings bullet's "cannot tell their effect apart" survives, and it covers just crossings. **Rule:** none

**M3 (scope of the Atlas-line figure dropped).** `:67-69` against original `:84-87`.
- Original: "each on 4,858 visits … 15 % on the whole Atlas line (117, `data/tune/grad_fwa/`, **on the published evidence**)".
- Folded: "15 % on the whole Atlas line (117)". The three readings are on different evidence, and "117" also appears for the full-network Atlas setup in the Chinook section. Neither the evidence nor the 4,858 survives. **Rule:** none

**M4 (justification for "one thing only" dropped).** `:73-75`.
- Original: "(0.78.1; 0.78.2 changed no code, and link's `R/` and `configs/` are identical at the two runs' commits)" supports "same species range … differs in one thing only, the network".
- Folded keeps the conclusion without it. **Rule:** none

**M5 (caveat dropped).** `:248-257` against original `:349-351`.
- Original: "On link 0.66.0's province-wide build, 86 % … against 10 % … link has changed which records it cuts at since then (link#396), and these are four groups, **so the 52 % here is not compared with it**."
- Folded: the four-group table gives 52.0 % / 5.8 % with no warning, and the answer table above gives 86 % / 10 %. **Rule:** none

**M6 (qualifier dropped).** `:172`.
- Folded: "Every setup's verdict on every segment is in ignored `data/compare/setups/CH_rear_setups.gpkg`".
- Original: "every **full-network** segment". The file does not hold the minimal network's segments. **Rule:** none

**M7 (quantifier lost).** `:220-223` against original `:263-271`.
- Original: "**Almost every** differing segment is one link stores as rearing and the regeneration drops", then the list of what was "Ruled out: spawning upstream in another group, the access gate (0 km differ), user habitat, fresh's version".
- Folded: "segments link stores as rearing and the last stage … drops on regeneration" (no "almost every"). It still says "The cause is not established", but the negative evidence is gone. This is low severity. **Rule:** none

**M8 (minor).** `:44-48`. The grayling bullet keeps "does the same against the published `width>=2`" but drops "(9.3 behind, standard error 10.9; the published rule 3.9)". The table's 3.92 / 5.25 covers the published rule's gap. No dependency is left, so this is acceptable. **Rule:** none

### rainbow_rearing_tuned.md

**R1 (verdict outlives its support).** `:105-107`. The *Profiles* bullet ends "For a width floor between 2 and 4 m and against any limit under about 20 %".
- Original (`:129-133`) held "width 3 m best, **4 m +80.2 (94.2)**, 2 m +81.5 (75.4)", and for gradient "25 % +25.5 (11.3), 15 % +63.8 (59.5)".
- Folded keeps 2 m, 1.5 m and 1 m but drops the 4 m row. The "between 2 and 4 m" verdict now rests on a number the file no longer shows (half a claim beside its support). The 25 % and 15 % rungs are also dropped. **Rule:** none

**R2 (the stated direction of a check dropped).** `:110-111`. The block is headed "The checks, each with its direction", but the *joint curve* bullet ends at "the largest gap of any key".
- Original: "…the largest gap of any key. **Against a cut being all the structure there is (below).**"
- It is the only check with no For or Against. **Rule:** none

**R3 (over-claim after dropping the second clause).** `:136-138`.
- Folded: "The 232,436 km left out have no width (99.9 % of those segments are first order)".
- Original: "no width (1,127,940 segments, 99.9 % …) **or, for 1,592 segments that have a width, no predicted rate (the cause was not traced)**".
- 2,350,883 − 1,221,351 = 1,129,532 = 1,127,940 + 1,592. So 1,592 of the left-out segments do have a width, and the folded sentence says none do. **Rule:** none

**R4 (breakdown cut, table now unexplained).** `:149-150`.
- Folded: "Under the door, 44,368 km are lost to the width floor … and 11,402 km are gained".
- The table beside it reads lost 49,797 and gained 11,593.
- Original also gave "5,429 km are through-wetland lines that pass `default`'s door and fail the tuned one" and "184 km on the river-polygon branch or mixed, and 7 km through-wetland", which account for the 5,353 and 191 km gaps. A reader sees 44,368 against 49,797 with no bridge. **Rule:** none

**R5 (population qualifier dropped).** `:74`.
- Folded: "Among the modelled visits inside link's steelhead range (4,726 visits in 56 groups)".
- Original: "…inside link's steelhead range **with no natural barrier to steelhead downstream**". The 4,726 / 56 depend on that condition. **Rule:** none

**R6 ("the one IP model" lost "for rainbow").** `:45-46`.
- Folded: "The one intrinsic-potential model the registry holds is Porter et al. (2008)".
- Original: "The one intrinsic-potential model the registry holds **for rainbow**". The registry holds many species' models, so the unqualified quantifier is false. **Rule:** none

**R7 (Raleigh definition and the middle class dropped, and "print 55 %" is now ambiguous).** `:54-55`.
- Original: "a base flow (**the lowest flows of late summer to winter**) under 25 % … poor, **25 to 50 % fair** and 50 % or more excellent … Ford et al. 1995 **print the excellent class as 55 %**".
- Folded: "a base flow under 25 % … poor and 50 % or more excellent … Ford et al. 1995 print 55 %". It no longer says what "base flow" means, and "print 55 %" no longer says what was printed. **Rule:** none

**R8 (caveats dropped).** Low severity; no pointer dangles.
- `:89`: "(every rule within one SE of the best)" lost "a rule of thumb fixed before the run, not a boundary of noise".
- `:102-103`: bootstrap shares are the original's "width start | flow start" figures, now only the width-start values, unlabeled.
- `:125-126`: "default misses them too" was dropped from the unmeasured-width bullet. Without it the blind spot reads as a cost of the tuned rule only.
- `:118`: "link's access gate is a separate rule and is not tested here" was dropped. "The evidence supports **only**…" adds a quantifier the original lacks.
- `:132-138`: the grade's own limits were dropped (36,435 km read distance 0 where the curve is an extrapolation; 18,941 found their river in another group; 19,010 none).
- The FDIS comparison's "these visits are a wider set than the 12,959 scored" was dropped, along with "presence only, never scored" for bcfishobs. **Rule:** none

## Net

Genuine defects worth fixing before merge: D1, D3, M1, M2, R1, R2, R3, R4, R5, R6. The rest (D2, M3 to M7, R7, R8, C1) are lower-severity dropped qualifiers.
