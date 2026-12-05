# Review round 5 (#331): round 4's fixes (commit 4b527798) and link#588's last paragraph

## Checklist read

`code-check.md`, `## Mechanisms`: the H3 prose (tables skipped) of "A guard that fails toward pass", "A fixture that
cannot reach the failure mode" and "A proxy is not the property", and the headings of the rest from the index
("Verification that reads its own output", "A guard's scope, escape hatches, and remedies", "One fact derived twice",
"Written data outlives the fix"). The index's `writing.md` headings ("State each claim by the code's definition",
"Check that each guard covers the set its sentence names") and the repo's `CLAUDE.md` conventions for evidence rows
(data row N is file line N + 1; `discharge` is stream size, `instream_flow` a flow need).

## Enumeration

Every line 4b527798 changed outside `planning/`, and link#588's last paragraph and its two knowledge links.

| where | the claim | evidence | verdict |
|---|---|---|---|
| `NEWS.md:3` | 44 rows of `literature_evidence.csv` and 12 of `ip_model_registry.csv` were corrected in place | `read.csv(colClasses = "character")` of each file at 2dfe4d75 (the merge base with `origin/main`) and at HEAD: 1304 and 81 rows both sides, same columns; rows differing 44 (12, 23, 28, 40-44, 46, 47, 52, 53, 57, 58, 101, 108, 117, 120, 237, 239, 412-419, 429, 434, 436-438, 468-478) and 12 (55-62, 77-80) | holds |
| `NEWS.md:3` | Porter et al.'s rules were fitted on the Interior Freshwater Ecoregion | Porter PDF printed p. 16 (PDF p. 18): "we instead extracted a larger FDIS dataset encompassing sampling within the entire Interior Freshwater Ecoregion"; p. 67 rules are on printed p. 67 (PDF p. 69) | holds |
| `data/literature_evidence.csv:102` (data row 101) | region "Interior Freshwater Ecoregion, BC" | same region string as the other 15 Porter p. 67 rows; only `region` changed; quote "If Bankfull Width >= 3.05m and Bankfull width <=3.35m and Gradient >= 9.75% Then" is on printed p. 67 | holds |
| `data/literature_evidence.csv:109` (data row 108) | region "Interior Freshwater Ecoregion, BC" | as above; quote "If Bankfull Width < 3.05m Then LOW" on printed p. 67 | holds |
| `data/literature_evidence.csv` | still parses, same row count | 1304 rows at 2dfe4d75 and HEAD, identical names | holds |
| `inst/method/baselines.csv:11` (CH spawn gradient note) | "redds under 1 % (row 31)" | row 31: Roberge et al. 2002, "Chinook salmon redds in the Skagit River were observed exclusively in channels ... with < 1% slope" | holds |
| `inst/method/baselines.csv:11` | "a chinook zone almost all under 1 % (row 28)" | row 28: Montgomery et al. 1999, "the chinook zone correlates with reaches with slopes <1%"; note: 14 of the 15 % of network length under 1 %, all under 3 % | holds |
| `inst/method/baselines.csv:13` (CH spawn MAD note) | "No source gives a spawning MAD minimum" | CH spawning `discharge` rows: 117 (Rebellato's 0.46, whose five cited sources do not give it), 278 (Agrawal, `qual`, no value), 301 (Bjorkstedt, a 50 m³/s upper breakpoint, not a minimum); the CH spawning `instream_flow` minima (830, 832, 858) are flow needs, not stream-size MAD floors | holds |
| `inst/method/baselines.csv` | the register checker passes | `.knw_baselines_check(..., root = ".", link_repo = "../link")` returns `character(0)` (it checks every `literature_evidence:<row>` source's species, stage and parameter, and each versioned row against link's `default` at its tag) | holds |
| `research/habitat_literature.md:64-66` | link's `default` holds six chinook numbers for where it rears and spawns, and also a largest rearing MAD and the near-river exception | link v0.106.0 `configs/default` CH row: spawn 0.0449 / 4 / 0.46, rear 0.0549 / 1.5 / 0.28; `rear_mad_max` 100; `rear_river_*` model, 3 m³/s, 15 m, 1000 m. The other maxima are 9999 sentinels ("Among its limits" covers them) | holds |
| `research/habitat_literature.md:66-67` | bcfishpass's configuration in link holds the same six | v0.106.0 `configs/bcfishpass` CH row: the same six values | holds |
| `research/habitat_literature.md:79` | table column "the evidence, for and against" | header only | holds |
| `research/habitat_literature.md:81` | for: 5 % in the Interior Columbia (row 12) and the Mat-Su (row 40) | row 12 Cooney & Holzer, Interior Columbia, 5 % expert; row 40 Woll 2015, Mat-Su, 5 % hsi | holds |
| `research/habitat_literature.md:81` | against: "6.5 % to 10 % elsewhere (rows 45, 37, 401, 57, 50)" | values 6.5 (45, Whidbey), 7 (37, Nushagak/Kvichak), 7 (401), 8 (57, S. Oregon / N. California), 10 (50, Idaho): the range holds. Row 401 is Cooney & Holzer's Table C-1, region Interior Columbia Basin, the same source and region as row 12 on the "for" side, so it is not "elsewhere" | fails (finding 2) |
| `research/habitat_literature.md:82` | no source gives 1.5 m, so it is a screen (rows 5, 69); against any floor, the smallest interior streams rate highest (row 43) | row 5 note: "the width is uncited"; row 69: no source found; register purpose `screening`; row 43 note: smallest streams (<2.6 m BFW, >=3.25 %) are the HIGH class, no minimum width | holds |
| `research/habitat_literature.md:86` | bcfishpass's value, "printed uncited in Rebellato's Table 1 (row 117)" | row 117's `cited_source` lists five works (Bjornn and Reiser 1991; Neuman and Newcombe 1977; Woll et al. 2017; Roberge et al. 2002; Raleigh and Miller 1986) and its note says none states 0.46; the register note (`baselines.csv:13`) says "where none of the five sources it cites gives it"; the same file's line 46 says "Rebellato cites five works". Row 5, by contrast, is the uncited one (the rearing width) | fails (finding 1) |
| `research/habitat_literature.md:86` | no source gives a spawning MAD minimum | as `baselines.csv:13` above | holds |
| `research/habitat_literature.md:143` | Porter's p. 67 rules are rows 42-44, 101, 108, 468-478 | every `porter_etal2008DevelopingFish` row with page 67: 42, 43, 44, 101, 108, 468-478 (16 rows); the other Porter rows are pp. 66 (102, 485), 37 (488) and 51 (489). Nothing missing, nothing extra | holds |
| `research/habitat_literature.md:143-144` | fitted on the Interior Freshwater Ecoregion's FDIS data, not the Thompson's alone (pp. 15-16) | printed p. 16 holds the sentence; printed p. 15 is the reach-scale subset of the Thompson, the contrast | holds |
| link#588, last paragraph | `default_tuned`'s CH row carries the tuning's chinook rearing pick's MAD floor and gradient (0.75 m³/s, 9 %) | link v0.106.0 `configs/default_tuned` CH: `rear_mad_min` 0.75, `rear_gradient_max` 0.09; `data/thresholds.csv` CH_rear_v1 size 0.75, gradient 0.09; `CH_rear_summary.csv` pick `mad>=0.75\|g<=0.09\|Q3@D1000` | holds |
| link#588, last paragraph | "its GR, RB and KO MAD minima are #343's" | link#343 (open) is "Re-tune default_tuned's GR, RB and KO MAD minima on wet's discharge", so the number names the right issue. But its premise is that `default_tuned` keeps #302's fwapg-fitted values (GR 0.96 / 0.97, RB 0.011 / 0.019, KO 0.57). At v0.106.0 `default_tuned` holds `default`'s values (GR 0.2 / 0.021, RB 0.041 / 0.021, KO 0.041): link commit 7729ed771 (#346, in v0.106.0) replaced them and says "Its link calibrations (#284, #302, #331) retire", and `configs/default_tuned/README.md` at v0.106.0 says RB and KO "keep `default`'s values" and GR's MAD floor is 0.021 because "the rule was fitted on width" | fails (finding 3) |
| link#588, two knowledge links | point at a commit on `331-chinook-baseline-gradient-width-and-disc` | both use `blob/4b527798943bcfb850498d014add612c84c48ebd/...`; `git branch -r --contains 4b527798` gives `origin/331-chinook-baseline-gradient-width-and-disc` (its tip); the GitHub commits API resolves the sha | holds (note: the linked `habitat_literature.md` carries finding 1's sentence and finding 2's word; a fix needs a new commit and the links re-pointed) |
| other copies | a fact these fixes changed, restated elsewhere | grep of `research/`, `NEWS.md`, `inst/method/`, `CLAUDE.md` for "Thompson River drainage", "no row gives", "uncited", "42 rows", "44 rows", Porter's region: `ip_model_registry.csv` lines 78-81 already "Interior Freshwater Ecoregion, BC"; `ip_models.md:11,32`, `coho_rearing_tuned.md:22`, `westslope_cutthroat_rearing_tuned.md:23` agree; `bull_trout_tuned.md:72` and `rainbow_rearing_tuned.md:46` name the model the Thompson's, which is its applied area, not its fitting data. `habitat_literature.md:139`'s "42 rows a register row cites or names" recounted: 42 (rows named in the six CH notes plus their sources). Only `habitat_literature.md:46` disagrees, with line 86 (finding 1) | holds bar finding 1 |

## Findings

1. **`research/habitat_literature.md:86` says Rebellato prints 0.46 m³/s "uncited"; Rebellato cites five sources for it.**
   Row 117's `cited_source` names five works and its note says none states 0.46; the register note this row restates
   (`inst/method/baselines.csv:13`) says "where none of the five sources it cites gives it", and the same file's line 46
   says "Rebellato cites five works". "Uncited" is row 5's word, for the rearing width. Suggested wording: "bcfishpass's
   value, printed in Rebellato's Table 1 (row 117), where none of the five sources it cites gives it; no source gives a
   spawning MAD minimum". Rule: `writing.md`, "State each claim by the code's definition" (the sentence restates the
   register and evidence row with a word they contradict); `code-check.md`, "One fact derived twice" (lines 46 and 86 of
   one file now disagree).

2. **`research/habitat_literature.md:81` calls row 401 "elsewhere"; it is the Interior Columbia, the "for" side's own
   region and source.** Row 401 is Cooney & Holzer's Table C-1 (Interior Columbia Basin, 4-7 % rated Negligible/Low,
   above 7 % None), the same report as row 12's 5 % exclusion. The register note says "some rating to 7 % (rows 37,
   401)" without "elsewhere". Suggested: drop "elsewhere", or "6.5 % to 10 % in other sources and Cooney & Holzer's own
   Table C-1 (rows ...)". Low severity; the line was rewritten by 4b527798 (the "for:/against:" labels), so it falls in
   this round. Rule: `writing.md`, "Check that each guard covers the set its sentence names" (the word "elsewhere" is a
   claim about every row the parenthesis names).

3. **link#588's last paragraph sends GR, RB and KO's `default_tuned` MAD minima to link#343, whose premise is stale at
   v0.106.0.** The sentence reads as though those minima are fitted values awaiting #343's re-tune. At v0.106.0 they
   are `default`'s own (GR 0.2 / 0.021, RB 0.041 / 0.021, KO 0.041): #346 (commit 7729ed771, in v0.106.0) filled
   `default_tuned` from knowledge's published thresholds, kept `default`'s values for every species and stage without
   a fitted rule, and retired the #302 calibrations #343 proposes to re-tune (#343 still lists GR 0.96 / 0.97, RB
   0.011 / 0.019, KO 0.57). Suggested: "its other species' MAD minima are `default`'s, as `configs/default_tuned/README.md`
   says", or drop the clause; whether #343 should be closed or rewritten is link's to decide and outside this branch.
   Rule: `none` (an issue body's claim about a peer repo's file at a tag).

All three are wording; no data row, register value or test changes. If finding 1 or 2 is fixed, link#588's two
knowledge links should be re-pointed at the fixing commit.

planning/active/review-round5.md
