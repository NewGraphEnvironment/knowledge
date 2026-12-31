# Findings — research/habitat_literature.md: consolidate under the length limit (#553)

## Exploration, 2026-12-30

Read at `1e257507`.

- 3,832 prose words. By section: header and scope 349, "What these thresholds are" 91, "Where the modelled values
  come from" 140, chinook's baselines 1,249, bull trout rearing's 1,436, bull trout literature 299, corrections 86,
  timing 62, how a quote is verified 120. The two baseline sections hold 2,685.
- Citers: `inst/method/baselines.csv`; `research/access_gradients.md`, `baseline_anchoring.md`, `bt_spawning.md`,
  `bull_trout_forms.md`, `bull_trout_juveniles.md`, `bull_trout_migration.md`, `bull_trout_redds.md`,
  `ip_models.md`, `README.md`; `research/tuning/blocks/bull_trout_rearing.yml` and its generated page. No test, R
  file or vignette reads the file. The generated page names it in prose and does not pin its bytes.
- Duplicates: `research/baseline_anchoring.md` ("Chinook rearing: a baseline from the literature", "Bull trout
  rearing: a steeper start") holds both retunes' pick tables. The header of `scripts/0280-literature-verify.R`
  documents how a quote is matched. The row corrections listed under "The rows checked" are partly in the rows'
  notes and partly in the #331 archive README; each needs reading before it is cut.
- Superseded: the "< 2 m wetted is the lower limit" bullet, against rows 1314 and 1320 (#544); the truncated coho
  timing key, which `data/life_history_timing.csv` no longer holds.
- The evidence table has 1,346 rows and 17 species codes; the 2026-12-29 gate log verifies every quote (814 text,
  340 table, 123 OCR, 9 abstract) and passes 60 `none` rows.

## Issue context

**If we do it:** `research/habitat_literature.md` is back under the research-file length limit, so a reader finds what the literature says about chinook and bull trout habitat limits without reading two reviews in full. **If we never do:** the research-file check flags it at every pass, and each species' baseline review makes it longer.

`research/habitat_literature.md` holds 3,832 prose words, over the 3,000-word limit (research-file check, 2026-12-30). #544 added bull trout rearing's baselines beside chinook's (#331), and #547 extended them (PR #562, merged 2026-12-30). Consolidate it: revise each statement in place, delete what a later finding superseded, and keep each measurement's date and the issues it came from. `research/baseline_anchoring.md`, `research/bull_trout_redds.md` and the bull trout rearing page's block name its sections by heading, and `research/access_gradients.md` quotes it, so search for a heading or that sentence before changing it. #547 (backlog move 79), which this waited on, has merged.

Move 81 of `planning/backlog.md` (batch 100), its own umbrella. Start it with `/planning-init 553`.

## Resume, 2026-12-30: main merged, nothing the plan names had moved

`origin/main` added only eight lines to `scripts/README.md` (PR #567). The research file is unchanged since the park.

## Phase 1: baseline

Prose words at `1e257507`, the research-file check's counting (`research_check.sh`): 3,832, `FLAG words`. By section:
header and scope 349, "What these thresholds are" 91, "Where the modelled values come from" 140, chinook's baselines
1,249, bull trout rearing's 1,436, bull trout literature 299, corrections 86, timing 62, quote check 120.

What each citer takes (`git grep -n habitat_literature`, outside `planning/` and `scripts/logs/`):

| citer | takes |
|---|---|
| `inst/method/baselines.csv` (CH spawning width) | the 4 m width read as standing in for discharge, a screening device |
| `research/access_gradients.md` | the sentence "BT has no cited source anywhere in bcfishpass", quoted |
| `research/baseline_anchoring.md` | the headings "Chinook's baselines" and "Bull trout rearing's baselines" |
| `research/bt_spawning.md` | Bustard and Schell 2002, 1 to 4 % |
| `research/bull_trout_redds.md` | the heading "Bull trout: what the literature does and does not give", for the thresholds |
| `research/ip_models.md` | the status of the bcfishpass thresholds (screening values) |
| `research/tuning/blocks/bull_trout_rearing.yml` and its page | two Idaho papers and one fitted curve, under "Bull trout rearing's baselines" |
| `research/bull_trout_forms.md`, `bull_trout_juveniles.md`, `bull_trout_migration.md` | spawning gradient and channel size |
| `research/README.md` | the file's index row |
| `NEWS.md` (two released bullets), `planning/backlog.md` | the two baseline headings and the file's name; history, not edited |

## Fold, 2026-12-30: what it measured

- Prose words 3,832 → 2,850, research-file check `OK`. By section: header and scope 349 → 228, chinook 1,249 →
  about 870, bull trout rearing 1,436 → about 1,220, bull trout literature 299 → about 217.
- Light rewording of the two baseline sections saves little: 3,832 → 3,600 by folding the two picks tables,
  → 3,526 by a sentence-level rewrite. The rest came from removing statements the file or a named file holds and
  from cutting wording. The plan's chinook estimate (700 to 800) and bull trout's (1,000 to 1,150) were not met.
- A first wording pass at 2,850 had lost meaning in several places (who a floor applies to, which start a pick
  moved from, "mean annual" on Woll's flow, "no start holds" the exception); they were put back. The Phase 4
  read of old against new is where the rest would show. A rewrap script also flattened the spawning-gradient
  nested list; restored by hand, and check the rendered list again.
- For the ledger:
  - The 2026-12-29 gate log predates three #547 commits to `data/literature_evidence.csv`; only the `note`
    field of rows 98, 124, 482, 486, 1335 and 1342 changed, so its pass still covers every quote and value.
  - "Porter et al. (2008) found bull trout catch per effort highest in steeper streams" rests on evidence data
    row 102 (p. 66), which the file never cited. The claim moved without adding the row (the plan allows no new
    references).
  - Porter 2008's page reference "pp. 15-16" for its Interior Freshwater Ecoregion fit leaves the file: the
    rows' region field carries the correction and `ip_models.md` states the region without pages; the page
    numbers are otherwise only in the #331 planning archive.
  - The scope paragraph now says a quote was found in the cited PDF "or abstract": 9 rows are verified against
    an abstract only.

## Ledger: every sentence and table cell of the `1e257507` text that changed

Rules a, b, c are the plan's (superseded; stated elsewhere and pointed at; follows from a figure kept beside it).
"reworded" quotes the sentence of the new file that carries it, which may carry more than one old sentence. Table cells not
listed are unchanged, bar Montgomery's (below).

### header

- Old: **Verified:** 2026-12-05, re-read against the 1,304 rows of `data/literature_evidence.csv` (#311; first written 2026-09-30); "Chinook's baselines" 2026-12-05 (#331), link's values in it 2026-12-19 (#462); "Bull trout rearing's baselines" 2026-12-29 (#544, then #547), when the table held 1,346 rows
  → reworded: "**Verified:** 2026-12-05 ... each baseline section dated under its heading; consolidated 2026-12-30, nothing re-measured (#553)"; the two sections' dates removed (b): the italic line under each heading
- Old: **Issues:** #19 (this); input to NewGraphEnvironment/link#284; #331 (chinook's baselines); #462; #544 and #547 (bull trout rearing's)
  → reworded: "**Issues:** #19 (this; input to NewGraphEnvironment/link#284), #331, #462, #544, #547, #553"
- Old: **Produced by:** `data/literature_evidence.csv`, gated by `scripts/0280-literature-verify.R`: the 2026-12-01 run (`scripts/logs/habitat/20261201_literature_verify.csv`) found each of the 1,244 quotes in its PDF (1,237 rows) or, for 7 abstract-only rows, in the Zotero item's abstract and passed the other 60 `none` rows; the 2026-12-05 run (`20261205_literature_verify.csv`), after #331's corrections, found the same.
  → reworded: "**Produced by:** `data/literature_evidence.csv`, gated by `scripts/0280-literature-verify.R`: the 2026-12-29 run (`scripts/logs/habitat/20261229_literature_verify.csv`, 1,346 rows) verified 814 quotes in the text, 340 table rows, 123 by OCR and 9 against an abstract, and passed the 60 `none` rows; only row notes have changed since."
- Old: The chinook section's retune is `scripts/logs/habitat/20261205_baseline_repick-CH_rear.*` and `20261205_tune_*-ch-*`, bull trout's `20261228_baseline_repick-BT_rear.*` and `20261228_tune_*-bt-*`.
  → reworded: "Retune logs: `scripts/logs/habitat/20261205_baseline_repick-CH_rear.*` and `20261205_tune_*-ch-*` (chinook), and `20261228_baseline_repick-BT_rear.*` and `20261228_tune_*-bt-*` (bull trout)."
- Old: Sources are in the group library's `Fisheries/habitat_modelling` collection (`scripts/0270`) and the `habitat_modelling` store.
  → reworded: "Sources: the group library's `Fisheries/habitat_modelling` collection (`scripts/0270`) and `habitat_modelling` store."
- Old: This file's conclusions are about CH and BT, the two species link's parameters first needed sources for.
  → reworded: "This file's conclusions are about CH and BT, the first two species link needed sources for."
- Old: The evidence table itself has since grown to 17 species codes (CH 297 rows, BT 219, CO 174, ST 163, GR 145, RB 88, WCT 66 and fewer for the rest) and to temperature, flow, depth, velocity, fish length, groundwater, timing and passage variables.
  → reworded: "The evidence table has grown to 17 species codes and many more variables, some read in other files (`README.md` lists them)."
- Old: What each of those says is in its own file: `thermal_requirements.md`, `flow_requirements.md`, `access_gradients.md`, the bull trout, grayling and coho life history files (`bull_trout_forms.md`, `grayling_forms.md` and `coho_spawning.md` with their siblings), `coho_upper_fraser.md` and the species' `*_tuned.md` files (`README.md` lists them).
  → removed (b): `research/README.md` lists each file; the scope paragraph points there
- Old: The intrinsic-potential models behind several of these sources (Rebellato, Cooney & Holzer, Busch, Agrawal, Woll), and how each sized streams, are in `ip_models.md` (#29).
  → reworded: "The intrinsic-potential models behind several cited sources are in `ip_models.md` (#29)"; the sources named and how each sized streams removed (b): `research/ip_models.md`
- Old: Their threshold rows here carry a `model_id`.
  → removed (b): `research/ip_models.md`, "Each model's thresholds are evidence rows carrying its `model_id`"
- Old: The table is the record; this file keeps the conclusions someone would otherwise re-derive from it.
  → reworded: "The table is the record; this file keeps what would otherwise be re-derived."
- Old: Every statement below has a gated row (a verbatim quote found in the cited PDF) or a `none` row saying what was searched.
  → reworded: "Every statement below has a gated row (a verbatim quote found in the cited PDF or abstract) or a `none` row saying what was searched."
- Old: The gate checks those rows, not this prose: `0280` quote-checks this file's own text only for the files in its `QUOTED_DEFAULT` list, which does not include it, so a sentence here is as right as its row's note.
  → reworded: "The gate checks those rows, not this prose (this file is not in `0280`'s `QUOTED_DEFAULT` list), so a sentence here is as right as its row's note."
### Where the modelled values co

- Old: Tracing each value back through it:
  → reworded: "Traced back:"
- Old: cell [`spawn_gradient_max`] Rebellato gives 0–3 %, citing Busch 2013 and Cooney & Holzer 2006. Neither says 3 %: Busch scores 4–7 % at 0.05 and 0 above 7 %, and Cooney & Holzer exclude > 5 % (C-8) and rate > 7 % None (Table C-1). Montgomery 1999 puts the Chinook zone at < 1 %.
  → reworded: "cell [`spawn_gradient_max`] Rebellato gives 0–3 %, citing Busch 2013 and Cooney & Holzer 2006. Neither says 3 %: Busch scores 4–7 % at 0.05 and 0 above 7 %, and Cooney & Holzer exclude > 5 % (C-8) and rate > 7 % None (Table C-1). Montgomery 1999 puts almost all of the Chinook zone at < 1 %."
- Old: Sources on where bull trout are found in steep reaches (Cannings & Ptolemy 1998, up to 30 %; the provincial guidebook, fish seen well above its 20 % default) were added with #234 and are read in `access_gradients.md`, with Washington's manual, whose 20 % is its own limit on where bull trout are expected to use.
  → reworded: "Sources on bull trout in steep reaches, added with #234, are read in `access_gradients.md`: observations (up to 30 %), not tests of passage, and Washington's manual's 20 % limit on expected use"; Cannings and Ptolemy and the guidebook removed (b): `research/access_gradients.md`
- Old: The first two are observations of where bull trout are, not tests of passage.
  → reworded: "observations (up to 30 %), not tests of passage"; the sources named and the guidebook's reading removed (b): `research/access_gradients.md`, the bull trout row of its table
### Chinook's baselines: what we

- Old: Among its limits for chinook, link's `default` holds six numbers for where it rears and spawns: a steepest gradient, a narrowest channel and a smallest mean annual discharge (MAD) for each stage. (It also holds a largest rearing MAD and the near-river exception below, which this check leaves alone.) bcfishpass's own configuration in link held the same six at v0.106.0; since 0.107.0 it holds five of them, the rearing MAD differing (below).
  → reworded: "Among its limits for chinook, link's `default` holds six on where they rear and spawn: for each stage a steepest gradient, a narrowest channel and a smallest mean annual discharge (MAD). (Its largest rearing MAD, and its near-river exception, which counts a small stream as rearing within 1000 m of a large river, are left alone here.) bcfishpass's configuration in link held the same six at v0.106.0, and all but the rearing MAD since 0.107.0."
- Old: Most of them trace to Rebellato et al.'s Table 1 (the table above), which cites sources that do not give them.
  → removed (b): said above in this file, under "Where the modelled values come from"
- Old: Can each number rest on the literature we hold, and does starting the tuning from those numbers change what it picks?
  → reworded: "Can each number rest on the literature we hold, and does tuning from those numbers change the pick?"
- Old: Its **purpose** says whether it is meant as a limit on where chinook live (`biological`) or as a screen that keeps the model to likely streams (`screening`).
  → reworded: "Its **purpose** says whether it is a limit on where chinook live (`biological`) or a screen for likely streams (`screening`)."
- Old: **What we proposed** (each a row of `inst/method/baselines.csv`, with every row of `data/literature_evidence.csv` it rests on):
  → reworded: "**What we proposed** (rows of `inst/method/baselines.csv`):"
- Old: Only the rearing MAD changed, and link's `default` holds 0.5 m³/s since 0.107.0.
  → reworded: "Only the rearing MAD changed; link's `default` holds 0.5 m³/s since 0.107.0, from this proposal (NewGraphEnvironment/link#588)."
- Old: Link writes a limit at the upper edge of its class, so 5 % is held as 5.49 % and 4 % as 4.49 %.
  → reworded: "Link writes a limit at the upper edge of its class, so 5 % is 5.49 %"; "4 % as 4.49 %" removed (c): the table's spawning gradient row
- Old: The 0.5 m³/s floor is Woll's juvenile summer table: mean annual flow under 0.5 m³/s rates no rearing potential (row 412; the winter table the same, row 417).
  → reworded: "Woll's juvenile tables, summer and winter, rate a mean annual flow under 0.5 m³/s as no rearing potential (rows 412, 417), for chinook nearly all stream-type (a year in fresh water)."
- Old: Woll's chinook are nearly all stream-type, spending a year in fresh water; 0.28 m³/s comes from a model of ocean-type fall-run chinook on the northern California coast.
  → reworded: "for chinook nearly all stream-type (a year in fresh water)"; where 0.28 comes from removed (b): the table above it (rows 118, 120) and the `rear_mad_min` row
- Old: Woll's flows come from a regional regression on drainage area and precipitation, not from wet's model, so the floor is a value carried from one flow model to another (#137).
  → reworded: "Woll's flows are a regional regression, not wet's model, so the floor is carried across flow models (#137)"; its predictors, drainage area and precipitation, removed (b): `research/ip_models.md`
- Old: Where chinook were caught bears on it too, though no register row cites it: on FDIS visits, after effort, chinook were caught under 0.5 m³/s at 0.14 to 0.61 times the average size class's rate (`chinook_stream_size.md`, #52).
  → reworded: "Catch bears on it too, though no register row cites it: on FDIS visits, after effort, chinook were caught under 0.5 m³/s at 0.14 to 0.61 times the average size class's rate (`chinook_stream_size.md`, #52)."
- Old: The tuning scores every rule on a grid by how well it predicts chinook in groups it was not fitted to (the score; lower is better).
  → reworded: "The tuning scores every grid rule by how well it predicts chinook in groups it was not fitted to (the score; lower is better)."
- Old: The rules the records cannot rank against the best, within one standard error, are the region, and among them the tuning picks the one fewest parts from its starting rule.
  → reworded: "The rules within one standard error of the best, which the records cannot rank, are the region, and the tuning picks the one fewest parts from its starting rule: a start moves no score and no region."
- Old: So a start never moves a score or the region: it chooses only among rules the records cannot tell apart.
  → reworded: "a start moves no score and no region"; the second half (c): it follows from picking within the region
- Old: The tuning reads two starts, link's width rule and the same rule with a MAD floor in place of the width (the flow start), both without the near-river exception link's `default` carries (a small stream counts as rearing within 1000 m of a large river, its `rear_river_*` columns): the tuning's grid counts parts from link's size and gradient alone (`R/tune_grid.R`).
  → reworded: "Its two starts, link's width rule and the flow start (the same rule, a MAD floor in place of the width), leave out the near-river exception, since the grid counts parts from link's size and gradient alone (`R/tune_grid.R`)"; what the exception is removed (b): said in the same section, under "What link holds"
- Old: Retuned from the proposed start (a development run, and the same picks read offline from the saved table on link's minimal network and on #92's full network), every rule scores as before, and:
  → reworded: "Retuned from the proposed start (a development run, and the same picks read offline from the saved table on link's minimal network and #92's full network), the published pick does not move"; "every rule scores as before" removed (b): `research/baseline_anchoring.md`, "every score the control's"
- Old: cell [reading] pick from the width start
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [reading] pick from the flow start, before link 0.107.0
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [reading] pick from the flow start, baseline
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [minimal network (published)] `mad>=0.75\|g<=0.09\|Q3@D1000`, the best
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [minimal network (published)] MAD 0.28: 25.7 behind (SE 27.4)
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [minimal network (published)] MAD 0.5: 7.6 behind (SE 17.7)
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [#92's full network] `mad>=0.75\|g<=0.11\|Q3@D1000`, the best
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [#92's full network] MAD 0.28: 24.8 behind (SE 26.9)
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [#92's full network] MAD 0.5: 6.5 behind (SE 17.5)
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: The published pick does not move.
  → reworded: it closes the sentence "Retuned from the proposed start ..., the published pick does not move"
- Old: The width start is three parts (size, gradient, exception) from every one of the 102 rules in the region, so none is nearer it than another and the tie goes to the best score.
  → reworded: "The width start is three parts (size, gradient, exception) from all 102 rules in the region, so the tie goes to the best score"; "none is nearer it than another" removed (c)
- Old: The flow start's pick moves its MAD floor from 0.28 to 0.5 m³/s and sits nearer the best, still one part (the size) from it.
  → reworded: "The flow start's pick moves its MAD floor from 0.28 to 0.5 m³/s, nearer the best and still one part (the size) from it (picks and distances: `baseline_anchoring.md`)."
- Old: Every start sits far outside the region: the width start 238 behind (SE 95), the flow start on link's MAD floor before 0.107.0 199 (SE 85), on the baseline's 213 (SE 84).
  → reworded: "every start sits far outside them (the flow start on link's MAD floor before 0.107.0, 199 behind, SE 85)"; the width start's 238 (95) and the baseline's 213 (84) removed (b): `research/baseline_anchoring.md`
- Old: The 102 rules in the region carry MAD floors from 0.1 to 1 m³/s (16 of them at 0.5) and gradients from 7 % to 30 %, and every one of them carries a near-river exception, which no start holds.
  → reworded: "Those rules have MAD floors from 0.1 to 1 m³/s (16 at 0.5), so the records admit the literature's floor. Their gradients run from 7 to 30 % and every one carries a near-river exception, which no start holds"
- Old: So the literature's floor is one the records admit.
  → reworded: "so the records admit the literature's floor"
- Old: It steers the flow start's pick and not the width start's, because link's `default` sizes rearing by width; a `default` sized by MAD, as link's plan for discharge in every group (NewGraphEnvironment/link#389) would make it, takes the flow start's place, and its MAD floor would then choose among the region's rules.
  → reworded: "The literature's floor steers only the flow start's pick, because link's `default` sizes rearing by width. A `default` sized by MAD ... takes the flow start's place, and its floor would choose among the region's rules"
- Old: A pick from bcfishpass's values was the pick from link's `default` as the run read it, before 0.107.0, since they were the same numbers; bcfishpass's example parameter sets, which are different rules, are scored in `parameter_sets.md`.
  → reworded: "Before 0.107.0 a pick from bcfishpass's values was the pick from link's `default` as run (the same numbers); bcfishpass's example parameter sets, different rules, are scored in `parameter_sets.md`."
- Old: The tuning has no spawning response for chinook, so the spawning numbers are read against #323's scores (`parameter_sets.md`, "Spawning"; the 116 groups all four rule sets can draw, stream lines). link's `default` spawns on its 4 m width floor, which captures 0.935 of the known spawning lines on 0.184 of the reachable length (score 0.752).
  → reworded: "The tuning has no spawning response for chinook, so spawning numbers are read against #323's scores (`parameter_sets.md`, "Spawning"; the 116 groups all four rule sets can draw, stream lines). link's `default`, on its 4 m width floor, captures 0.935 of the known spawning lines on 0.184 of the reachable length (score 0.752); the same rule on the 0.46 m³/s MAD scores 0.761, level."
- Old: The same rule on the 0.46 m³/s MAD scores 0.761, level with it.
  → reworded: "the same rule on the 0.46 m³/s MAD scores 0.761, level"
- Old: The best rule keeps 0.46 m³/s and lifts the gradient to 30 % (0.775, better), but the score is level with `default` up to 11 % and the known reaches are mapped reaches, not redds, so they do not show chinook spawning above the 7 % the literature gives.
  → reworded: "The best rule keeps 0.46 m³/s and lifts the gradient to 30 % (0.775, better), but the score is level with `default` up to 11 %, and the known reaches are mapped, not redds, so they do not show chinook spawning above the literature's 7 %."
- Old: It is not a change to the published table: link took the 0.5 m³/s floor into `default` in 0.107.0, from this proposal (NewGraphEnvironment/link#588), and a promotion of the tuning waits on its own decision.
  → reworded: "It changes no published table; a tuning promotion waits on its own decision"; link taking the floor (link#588) is said in the rearing MAD paragraph
- Old: It does not settle the near-river exception's own size (`rear_river_discharge_min` 3 m³/s and `rear_river_channel_width_min` 15 m, within 1000 m, in link's `default`), which a later piece of #139 takes.
  → reworded: "It does not settle the near-river exception's size (... 3 m³/s and ... 15 m in link's `default`), left to a later piece of #139"; "within 1000 m" removed (c): under "What link holds"
- Old: And it reports no size-matched use rate beside the pick: #139 decided (2026-12-03) that the tuning's pick sets link's flow numbers, with link's use rate as a check, and link's use rates cover bull trout, grayling, kokanee and rainbow, not chinook.
  → reworded: "It reports no size-matched use rate beside the pick: #139 decided (2026-12-03) that the tuning's pick sets link's flow numbers, with link's use rate as a check, and link's use rates cover bull trout, grayling, kokanee and rainbow, not chinook."
- Old: Each of the 42 rows a register row cites or names was read against its PDF (#331).
  → reworded: "All 42 rows the register cites or names were read against their PDFs (#331): every quote is verbatim on its page, and fields were corrected to match their source."
- Old: Every quote is verbatim on its page; the fields were corrected in place where they said more or less than the source:
  → reworded: "All 42 rows the register cites or names were read against their PDFs (#331): every quote is verbatim on its page, and fields were corrected to match their source."
- Old: Woll 2015's chinook rows say stream-type (p. 35), as do its three chinook model-registry rows; its notes place the flow regression and the habitat mapping in Appendix B, as the PDF labels it (the main text calls it Appendix A).
  → removed (b): the `note` of row 412 (Appendix B, which the main text calls A), the rows' and registry rows' `life_history_form` (`stream_type`); p. 35 in `research/ip_models.md`
- Old: Porter et al. 2008's p. 67 rules (rows 42-44, 101, 108, 468-478) were fitted on the Interior Freshwater Ecoregion's FDIS data, not the Thompson's alone (pp. 15-16).
  → removed (b): the rows' `region`, and `research/ip_models.md`; the page numbers "pp. 15-16" then stay only in the #331 planning archive
- Old: Partridge & Platts' widths (rows 52, 53) are an average and a share, not limits; Gregersen's 2 % (row 47) is Tabor and Moore's central tendency in Lake Washington tributaries; Gregersen's 3.5 % (row 46) is the steepest reach sampled.
  → removed (b): the `note` of rows 52, 53, 47 and 46
- Old: Busch et al.'s 7 % (row 23) is about chinook generally; Montgomery's chinook zone (row 28) is almost all under 1 % and wholly under 3 %; Sheer's Bartz table (rows 237, 239) gives equations for three classes only; Cooney & Holzer's 3.8 m bankfull is steelhead's (row 58); and smaller fixes on rows 12, 57, 117 and 120.
  → removed (b): the `note` of rows 23, 28, 237, 239 and 58. One qualifier the file still needs went into the table above: "Montgomery 1999 puts almost all of the Chinook zone at < 1 %"
### Bull trout rearing's baselin

- Old: For where bull trout rear, link's `default` holds three numbers: streams no steeper than 10.49 %, at least 1.5 m wide, and, where a group is sized by flow, with a mean annual discharge (MAD) of at least 0.021 m³/s.
  → reworded: "For bull trout rearing, link's `default` holds gradient at most 10.49 %, width at least 1.5 m and, in a group sized by flow, MAD at least 0.021 m³/s."
- Old: The tuning starts from these numbers, and on the network we publish from, that start chose two parts of the published rule (`baseline_anchoring.md`).
  → reworded: "The tuning starts there, and on the published network that start chose two parts of the published rule (`baseline_anchoring.md`)."
- Old: Can each number rest on the literature, and does starting from better ones change what the tuning picks?
  → reworded: "The chinook questions; standing and purpose mean what they do there"
- Old: Standing and purpose mean what they do for chinook, above.
  → reworded: "standing and purpose mean what they do there"
- Old: **What we propose** (each a row of `inst/method/baselines.csv`):
  → reworded: "**What we propose** (rows of `inst/method/baselines.csv`):"
- Old: The nearest is 10 %, which link's habit would write as 10.49 %: two papers read two Idaho studies as bull trout rare or absent above it (rows 1321, 1330).
  → reworded: "The nearest is 10 % (10.49 % as link writes it), two papers' reading of two Idaho studies as bull trout rare or absent above it; neither study states a limit."
- Old: Neither study states a limit.
  → reworded: "neither study states a limit"; unchanged, joined to the sentence before
- Old: The earlier plots no bull trout in its six reaches steeper than 10 % (row 1318); the later, which adds 35 patches to the earlier one's 46, plots them in six reaches from about 11 to 16 % (row 1316).
  → reworded: "The earlier plots no bull trout in its six reaches steeper than 10 % (row 1318); the later, adding 35 patches to the earlier one's 46, plots them in six reaches from about 11 to 16 % (row 1316)."
- Old: Isaak et al. left out reaches steeper than 15 % because under 1 % of the species occurrences in their fish database were steeper (row 95).
  → reworded: "Isaak et al. (2015) drew the 15 % line in natal habitat to keep nearly every record (under 1 % of species occurrences in their fish database were steeper, row 95), not to test where young bull trout stop: their own figure puts about 2 % of juvenile sites above it (row 487)."
- Old: It is a line drawn to keep nearly every record, not a test of where young bull trout stop: their own figure puts about 2 % of juvenile bull trout sites above it (row 487).
  → reworded: "Isaak et al. (2015) drew the 15 % line in natal habitat to keep nearly every record (under 1 % of species occurrences in their fish database were steeper, row 95), not to test where young bull trout stop: their own figure puts about 2 % of juvenile sites above it (row 487)."
- Old: They kept the cut in 2022, on patches from the same network (row 1336), so it is the same evidence, not a second source.
  → reworded: "Their 2022 reuse of it, on patches from the same network, is not a second source (row 1336)"
- Old: Their 2022 model has occupancy falling as a patch steepens, but not to near zero at a mean slope of 10 % (row 1338).
  → reworded: "Their 2022 reuse of it, on patches from the same network, is not a second source (row 1336), and their 2022 model has occupancy falling as a patch steepens, but not to near zero at a mean slope of 10 % (row 1338)."
- Old: Studies that compared reaches with and without bull trout do not agree.
  → reworded: "Studies comparing reaches with and without bull trout disagree."
- Old: Steeper reaches held them less often in Montana's Bitterroot streams, in Glacier National Park and in Alberta's Kakwa River (rows 1313, 1325, 1345).
  → reworded: "Steeper reaches held them less often in Montana's Bitterroot, Glacier National Park and Alberta's Kakwa River (rows 1313, 1325, 1345; Kakwa from its abstract)."
- Old: Gradient made no difference in the two Boise basin papers (rows 1316, 1318), nor at 56 tributary sites in BC, on the North Thompson and two rivers above Williston Reservoir, where temperature did (row 1333); those sites were picked as good bull trout habitat, so the test is a weak one.
  → reworded: "Gradient made no difference in the two Boise basin studies (rows 1316, 1318) or at 56 BC tributary sites, where temperature did (row 1333), a weak test since the sites were picked as good bull trout habitat"; which rivers removed (b): row 1333's `region` field
- Old: A 2010 review lists five such studies, three of them among those above.
  → reworded: "Of five such studies in a 2010 review, three are above"
- Old: The two it adds split the same way: fewer on steeper reaches in Watson and Hillman's three-state survey, no relation in the other (row 1343).
  → reworded: "Of five such studies in a 2010 review, three are above; Watson and Hillman's three-state survey found fewer on steeper reaches and the other no relation (row 1343)."
- Old: In one Northwest Territories watershed, juvenile occupancy peaked near 5 % and fell to near zero at 10 % (row 1332), though its author says the models did poorly at 8 to 10 %, and a later model of the same watershed did not keep gradient (row 1327).
  → reworded: "In one Northwest Territories watershed, juvenile occupancy peaked near 5 % and fell to near zero at 10 % (row 1332), though its author says the models did poorly at 8 to 10 %, and a later model there did not keep gradient (row 1327)."
- Old: link's own test on eight groups held out from its calibration reads both ways (its `research/habitat_scoring.md`, step 5).
  → reworded: "link's own test on eight groups held out from its calibration (its `research/habitat_scoring.md`, step 5) counts bull trout and Dolly Varden records together, at any life stage."
- Old: It counts bull trout and Dolly Varden records together, at any life stage.
  → reworded: "link's own test on eight groups held out from its calibration (its `research/habitat_scoring.md`, step 5) counts bull trout and Dolly Varden records together, at any life stage."
- Old: The two turned up in the streams added from 10.49 to 13.49 % at 0.60 to 0.71 of their rate in link's rearing habitat, above the test's bar of 0.5, but between 13.49 and 14.49 % there were 8 records where about 25 were expected.
  → reworded: "In the streams added from 10.49 to 13.49 % they turned up at 0.60 to 0.71 of their rate in link's rearing habitat, above the test's bar of 0.5, but from 13.49 to 14.49 % there were 8 records where about 25 were expected."
- Old: Two of the groups are on the Babine, where the records are nearly all Dolly Varden; without them the first two steps read 0.49 and 0.40, under the bar (recomputed here from link's `bands.csv`).
  → reworded: "Without the two Babine groups, where the records are nearly all Dolly Varden, the first two steps read 0.49 and 0.40, under the bar (recomputed from link's `bands.csv`)."
- Old: So for the two species together it supports going past 10.49 % and stops short of 15 %, and for bull trout alone it does not settle either.
  → reworded: "So for the two species together it supports going past 10.49 % and stops short of 15 %; for bull trout alone it settles neither."
- Old: One of the steep sightings is uncertain: the 22.5 % (row 98) was read from map profiles of four Oregon streams, and the study that drew them gives several figures.
  → reworded: "One steep sighting is uncertain: the 22.5 % (row 98) was read from map profiles of four Oregon streams, and the study that drew them also classes the sections with bull trout at 2 to 5 % by eye, puts the headwaters at 5 to 20 %, and gives elevations implying a mean of 6 to 9 % over the bull trout water (row 1335)."
- Old: By eye it classed the sections with bull trout at 2 to 5 %, it puts the headwaters at 5 to 20 %, and its elevations work out to a mean of 6 to 9 % over the bull trout water (row 1335).
  → reworded: "One steep sighting is uncertain: the 22.5 % (row 98) was read from map profiles of four Oregon streams, and the study that drew them also classes the sections with bull trout at 2 to 5 % by eye, puts the headwaters at 5 to 20 %, and gives elevations implying a mean of 6 to 9 % over the bull trout water (row 1335)."
- Old: The owner weighed the 10 % reading of the Idaho studies and kept 15 % (2026-12-28); the Northwest Territories curve and link's test were read after that.
  → reworded: "The owner weighed the 10 % reading of the Idaho studies and kept 15 % (2026-12-28), before the Northwest Territories curve and link's test were read."
- Old: The sources of the 2 m figure measure the wetted stream, and link's width is the modelled channel, which is wider.
  → reworded: "The 2 m figure's sources measure the wetted stream; link's is the wider modelled channel, so 2 m wetted gives no channel width and 1.5 m stays a placeholder."
- Old: So 2 m wetted does not translate to a channel width, and we leave 1.5 m as the placeholder it was.
  → reworded: "-"
- Old: The Morice record says bull trout reared in a channel 1.5 m wide, not that they stop there.
  → reworded: "The Morice record says bull trout reared in a 1.5 m channel, not that they stop there."
- Old: In the Kakwa bull trout were present more often in wider streams and less abundant in them (row 1346).
  → reworded: "In the Kakwa bull trout were present more often in wider streams and less abundant in them (row 1346, from the abstract)."
- Old: Presence was not related to width at the 56 BC sites, but the widths are not given, so that says nothing of how narrow a stream can be (row 1334).
  → reworded: "At the 56 BC sites presence was not related to width, but with no widths given, that says nothing of how narrow a stream can be (row 1334)."
- Old: For flow, the nearest thing to a limit is Isaak et al.'s summer flow of 0.0057 m³/s (rows 122, 1339), which is not a MAD.
  → reworded: "For flow, the nearest thing to a limit is Isaak et al.'s summer flow of 0.0057 m³/s (rows 122, 1339), not a MAD."
- Old: Changing the start changes no score.
  → removed (c): said in this file, "a start moves no score and no region"
- Old: It chooses only among the rules the records cannot tell apart (on the published network 241 of them, all sized by MAD, with gradients from 10.49 % to 30 %).
  → reworded: "The start chooses only among the region's rules (on the published network 241, all sized by MAD, gradients 10.49 to 30 %)."
- Old: Lower is better; "behind" is the distance from the best score:
  → removed (b): `research/baseline_anchoring.md`, which the sentence now points to; "the score; lower is better" is said under chinook
- Old: cell [reading] pick from link's numbers
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [reading] pick from the proposed ones
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [reading] best rule a pick may be
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [minimal network (published)] `mad>=0.35\|g<=0.1049\|none`, 65.3 behind (SE 73.7)
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [minimal network (published)] `mad>=0.15\|g<=0.15\|none`, 30.6 behind (SE 42.3)
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [minimal network (published)] `mad>=0.1\|g<=0.2\|none`, 0.7 behind
  → removed (b): the rule in `research/baseline_anchoring.md`; 0.7 behind in `research/tuning/bull_trout_rearing.md`, same run; the file now points to both
- Old: cell [#92's full network] `mad>=0.1\|g<=0.3\|none`, 0.6 behind (SE 9.9)
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [#92's full network] `mad>=0.15\|g<=0.15\|none`, 39.8 behind (SE 43.2)
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: cell [#92's full network] `mad>=0.1\|g<=0.3\|none`, 0.6 behind
  → removed (b): `research/baseline_anchoring.md`, that section's table and the prose above it
- Old: The width start and the flow start pick the same rule each time.
  → reworded: "From either link's or the proposed numbers, the width and flow starts pick the same rule (picks and distances: `baseline_anchoring.md`, `tuning/bull_trout_rearing.md`)."
- Old: On the network we publish from, the pick moves nearer the best rule: a steeper limit and a lower flow floor, so it admits every stream the published rule does, and more.
  → reworded: "On the published network the proposed numbers move the pick from MAD 0.35 m³/s and 10.49 % to 0.15 m³/s and 15 %, nearer the best; the new pick admits every stream the published rule does, and more."
- Old: On the older full network it moves further from the best.
  → reworded: "On the older full network the pick moves further from the best."
- Old: The start still chooses: on both networks the pick keeps the 15 % it began with.
  → reworded: "On both networks it keeps the proposed 15 %"; "the start still chooses" removed (c): it follows from that
- Old: On the published network it had kept the 10.49 % before.
  → removed (c): the pick from link's numbers is the 10.49 % an earlier sentence of the paragraph moves from
- Old: There neither start is among the rules the records accept (link's is 224.9 behind, SE 77.4; the proposed one 236.9, SE 81.9), because both size streams by width and every accepted rule reads flow.
  → reworded: "On the published network neither link's width rule nor the proposed one is accepted by the records, since every accepted rule reads flow"; 224.9 (77.4) and 236.9 (81.9) removed (b): `research/baseline_anchoring.md`
- Old: The published rule does not change.
  → reworded: "The published rule stays at 0.35 m³/s and 10.49 %"
- Old: It stays at 0.35 m³/s and 10.49 % until the next full retune (#491), which starts from 15 % only if link's build holds it first.
  → reworded: "The published rule stays at 0.35 m³/s and 10.49 % until the next full retune (#491), which starts from 15 % only if link's build holds it first."
- Old: It is not a finding that bull trout stop at 15 %.
  → reworded: "It is no finding that bull trout stop at 15 %, and says nothing about spawning, which waits on redd evidence (#33), or nearness to a large river."
- Old: It says nothing about spawning, which waits on redd evidence (#33), or about nearness to a large river.
  → reworded: "It is no finding that bull trout stop at 15 %, and says nothing about spawning, which waits on redd evidence (#33), or nearness to a large river."
- Old: Where our own records caught bull trout is left out of the case, because the tuning scores the same visits: catch reads lower above 10.49 % (`data/bt_rear_use_curve.csv`, #28).
  → reworded: "Our own catch records are left out of the case, because the tuning scores the same visits: catch reads lower above 10.49 % (`data/bt_rear_use_curve.csv`, #28)."
- Old: Some of the records in link's test come from the same visits, so it is reported here and is not a source of the baseline.
  → reworded: "Some records in link's test are from those visits, so it is not a source of the baseline either."
- Old: The 19 rows the plan named were read against their PDFs, bar row 124, which records a search and has none.
  → reworded: "#544 read the 19 rows its plan named against their PDFs, bar row 124 (a recorded search)"
- Old: Every quote stands.
  → reworded: "every quote stood"
- Old: Notes or fields that said more or less than their source, or that the new reading outdated, were corrected in place (rows 95, 99, 105, 106, 122, 124, 482, 487 and, beside them, 486).
  → removed (b): the corrected `note` and fields of rows 95, 99, 105, 106, 122, 124, 482, 486 and 487
- Old: Rows 1311 to 1332 are new, from three papers filed for this (Rich et al. 2003, Dunham and Rieman 1999, Rieman and McIntyre 1995) and six sources already held.
  → reworded: "added rows 1311 to 1332"; the sources removed (b): each row's `citation_key`
- Old: Rows 1333 to 1346 are #547's: Parkinson and Haas 1996, Ziller 1992, Isaak et al. 2022 and Al-Chokhachy et al. 2010, read whole, and Ripley et al. 2005, from its abstract.
  → reworded: "**The rows checked.** #544 read the 19 rows its plan named against their PDFs, bar row 124 (a recorded search), and added rows 1311 to 1332; every quote stood. #547 added rows 1333 to 1346 from Parkinson and Haas 1996, Ziller 1992, Isaak et al. 2022 and Al-Chokhachy et al. 2010, read whole, and Ripley et al. 2005, from its abstract."
- Old: Rodtka et al. 2015's abstract says nothing of the three values, and the paper was not had.
  → reworded: "Not had: Rodtka et al. 2015, whose abstract says nothing of the three values, and Watson and Hillman 1997, known here through others (rows 99, 106, 1343, 1344)."
- Old: Nor was Watson and Hillman 1997, whose abstract could not be filed; it is known here through Trotter (row 99), the 2010 review (rows 1343, 1344) and Dunham and Chandler, who list it for the 2 m belief (row 106).
  → reworded: "Watson and Hillman 1997, known here through others (rows 99, 106, 1343, 1344)"; who relays it removed (b): the rows and row 1343's note. "Its abstract could not be filed" has no other home and is dropped as provenance of a filing, not a finding
### Bull trout: what the literat

- Old: Bull trout's life history, quoted from the `bull_trout` store, is in `bull_trout_forms.md` (forms and listed units), `bull_trout_migration.md` (spawning runs and temperature), `bull_trout_redds.md` (redd sites and eggs) and `bull_trout_juveniles.md` (fry and juveniles); this section holds the habitat thresholds.
  → reworded: "Life history is in" the four files; what each holds and its store removed (b): their rows in `research/README.md`
- Old: Reach-scale BC data does exist:
  → reworded: "Reach-scale BC data exist:"
- Old: **Rearing gradient.
  → removed: the bullet's label; its four statements are in the rearing baselines' gradient paragraph
- Old: Morice rearing sites span 1–14.5 % (mean 3.2 %, n = 33; Bustard & Schell).
  → moved: "Morice rearing sites span 1 to 14.5 % (mean 3.2 %, n = 33; Bustard & Schell, row 190)"
- Old: Isaak 2015 trimmed natal habitat at 15 %, with < 1 % of occurrences above it.
  → moved to the rearing baselines' gradient paragraph (rows 95, 487 and its table): "Isaak et al. (2015) drew the 15 % line in natal habitat"
- Old: Bitterroot streams with bull trout span 1–15.6 % (Rich 2003).
  → moved: "Bitterroot streams with bull trout 1 to 15.6 % (Rich 2003, row 1312)"
- Old: Porter 2008 found BT CPUE highest in steeper streams.
  → moved: "Porter et al. (2008) found bull trout catch per effort highest in steeper streams" (the claim is row 102, not cited before or now)
- Old: "< 2 m wetted" is the lower limit in two independent lines: Hagen et al. 2015 p. 23 (expert, migratory spawners) and Dunham & Chandler 2001 (any bull trout, relaying Dunham & Rieman 1999).
  → reworded: "For migratory spawners, 2 m wetted is the lower limit in Hagen et al. 2015 p. 23 (expert)"; Dunham and Chandler as a second line for any bull trout removed (a): rows 1314 and 1320, in the rearing table
- Old: Hagen et al. 2020 p. 49 add that large-bodied migratory spawners have built redds in stream sections as small as 2 m wetted, a small share of a population's redds.
  → reworded: "For migratory spawners, 2 m wetted is the lower limit in Hagen et al. 2015 p. 23 (expert); Hagen et al. 2020 p. 49, the same lead author and so one line of evidence, add that large-bodied migratory spawners have built redds in stream sections as small as 2 m wetted, a small share of a population's redds."
### Corrections to earlier readi

- Old: Page corrections to link#284's review:
  → removed, the plan's one decided exception (the rows carry the right page)
- Old: Cooney & Holzer's > 5 % exclusion is on C-8, not C-7;
  → removed, decided exception: row 11 carries page C-8
- Old: Hagen 2015's 2 m sentence is on p. 23, not 22;
  → removed, decided exception: row 86 carries p. 23 and notes the old page
- Old: Hagen 2020's footnote 9 is on p. 31, not 30;
  → removed, decided exception: row 91 carries p. 31 and notes the old page
- Old: Trotter 2000's last-fish values are on p. 10, not 9.
  → removed, decided exception: row 98 carries p. 10
### Timing

- Old: None of the six unsourced CH/BT windows in `data/life_history_timing.csv` (BULK and MORR incubation; BULK BT migration and spawning) is stated exactly by any source in the store.
  → reworded: "As of #19's search (2026-09-29, not repeated), no source in the store stated exactly any of the six unsourced CH/BT windows in `data/life_history_timing.csv` (BULK and MORR incubation; BULK BT migration and spawning)."
- Old: The pieces that are stated, mostly start dates, are timing rows in the evidence table.
  → reworded: "The stated pieces, mostly start dates, are timing evidence rows."
- Old: The BULK coho migration row's key was a truncation of `officeofthewetsuweten2013WetsuwetenTitle`, which p. 24 supports ("early to mid-August").
  → removed (b): that row's `note` in `data/life_history_timing.csv`
### How a quote is verified

- Old: Quote and page are compared as exact token sequences: a number as written, a word, or any other single character.
  → removed (b): the `# --- text ---` comment of `scripts/0280-literature-verify.R`
- Old: Normalization is typography only (quote marks, dashes, invisible characters, ligatures, case).
  → removed (b): the same comment, "light cleaning only"
- Old: Details:
  → removed: a list's lead-in
- Old: A quote may not stop inside a number or a range.
  → removed (b): the same comment and the script's header
- Old: Table rows are matched as adjacent tokens on the `-layout` text.
  → reworded: "a table row's tokens must be adjacent"
- Old: A scan with no text layer is OCR'd with `ocrmypdf`, and there is no fuzzy match.
  → removed (b): the script's header, "There is no fuzzy tier"
- Old: Every value must be stated by its own quote, with only the unit rescalings a unit can carry.
  → removed (b): the script's header and the comment above `value_in_quote()`
- Old: An earlier string-normalizing version passed 21 fabricated rows across two review rounds.
  → reworded: "An earlier string-normalizing version passed 21 fabricated rows across two review rounds; the #19 archive enumerates what closed it."
- Old: See the #19 archive for the enumeration that closed it.
  → reworded: "An earlier string-normalizing version passed 21 fabricated rows across two review rounds; the #19 archive enumerates what closed it."

Also: the header's per-species row counts are removed (b): `data/literature_evidence.csv` itself. The 2026-12-01 and
2026-12-05 gate runs are removed (a): the 2026-12-29 run covers all 1,346 rows. "Dunham & Chandler ... any bull trout"
as a second line for the 2 m floor is superseded (a) by rows 1314 and 1320, and the spawners' floor is one line.
