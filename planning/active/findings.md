# Findings — Bull trout rearing: read seven more sources on gradient, width and flow limits (#547)

## Issue context

If we do this, bull trout rearing's width and flow baselines, both placeholders now, may get a source, and the 15 % gradient is tested against more studies. If we never do, they stay as #544 leaves them, which changes nothing published.

## What

#544 searched for sources for bull trout rearing's gradient, width and discharge limits and filed three (Rich et al. 2003, Dunham and Rieman 1999, Rieman and McIntyre 1995). These bear on the same values and were not filed:

| source | why it may matter |
|---|---|
| Ripley et al. 2005, CJFAS 62:2431–2442 | occurrence rises with wetted width and falls with reach slope; read only as a summary |
| Isaak et al. 2022, Ecological Applications, Appendix S3 | natal patches cut at mean August temperature under 11 °C, summer flow over 0.0057 m³/s and slope under 15 %; shows whether the 2015 cut is still in use |
| Watson and Hillman 1997 | the original behind evidence row 99 |
| Ziller 1992 | the original behind evidence row 98 |
| Parkinson and Haas 1996 | British Columbia; not read |
| Al-Chokhachy et al. 2010 | not read |
| Rodtka et al. 2015 | not read |

## How

Backlog move 79 (`planning/backlog.md`, batch 98) carries this issue: `/planning-init 547` runs it. Placed by the 2026-12-28 pass (#551). Its gate: a channel width or flow limit that would move a baseline value is the owner's to decide, once the sources are read. Two other open issues edit its files, and neither order matters: #351 (`track:access`) also appends rows to `data/literature_evidence.csv`, so whichever merges second appends after the other's rows and corrects the row numbers it cites; #464 (`track:tuning-pages`) rewrites every generated page, bull trout rearing's among them, so the second generates them again. #553 consolidates `research/habitat_literature.md` after this move, which adds to that file.

Evidence row 116 also rests on one of these sources; other rows that cite one through a review are found by searching the table's `cited_source` column. A source that cannot be had as a paper or a publisher abstract gets no row, and `research/habitat_literature.md` says it was not read.

- [ ] Get each (or its publisher abstract), read it for a value or a fitted effect on gradient, width or flow, and file the ones that give one through `scripts/0270`
- [ ] Append evidence rows, run `scripts/0280`, and update the stores that take them
- [ ] Where one gives a channel width or MAD limit, revise bull trout's rows in `inst/method/baselines.csv`; a moved value is the owner's to decide

Relates to #139, #544.



## Found while planning (2026-12-29, read-only)

- **The library holds none of the seven** (searched the group's 2,815 items by author and title). Isaak 2015 is there as one
  PDF that includes its Appendix S1, cited `S1-1`.
- **Rows that cite one of the seven through a review:** 98 and 116 (Ziller, through Trotter 2000), 99 (Watson and Hillman,
  through Trotter), 106 (Watson and Hillman, in Dunham and Chandler's list), 110 (Ziller, in Rieman and McIntyre 1993's list),
  151 (Ziller, a temperature row, in McPhail and Baxter's list), 547 (Parkinson and Haas 1996, a temperature row, in Hagen and
  Weber's list). Rows 548 and 551 cite Parkinson et al. 2012 and 2016, which are other works.
- **Isaak 2022, Appendix S3, read** (the Forest Service page refuses scripts; the Internet Archive's copy opens). Table S1:
  natal patches are "contiguous 1-km stream reaches (> 3 km) that have mean August temperatures < 11°C, summer flows > 0.0057
  m3/s and reach slopes < 15%", taken from the Climate Shield network that Isaak 2015 describes. So both cuts were still in
  use in 2022, and they are the same cuts, not new evidence. It predicts a negative effect of a patch's mean slope; the
  paper's abstract says patch slope stayed in the best model, without its sign.
- **Abstracts CrossRef holds:**
  - Ripley 2005: occurrence "positively related to stream wetted width but negatively related to percent fines, percent
    cobbles, reach slope"; abundance negatively related to stream width and slope. No value.
  - Al-Chokhachy 2010: classification trees on reach data; larger substrate, deeper pools and more cover, along a gradient
    of stream depth. No gradient, width or flow value in the abstract.
  - Rodtka 2015: juvenile occupancy at 92 Alberta sites; conductivity drives detection. No habitat effect in the abstract.
  - Watson and Hillman 1997: CrossRef holds none. The publisher's page describes 1,057 sites on 93 streams in Washington,
    Idaho and Montana, and density related to "diverse gradients" (read as a search summary only).
- **Not found in one web search each:** full text of Ripley, Watson and Hillman, Al-Chokhachy and Rodtka; any copy of
  Ziller 1992 or Parkinson and Haas 1996.
- **What this forecasts:** on what is readable now, no source gives a channel width or MAD limit, so the two placeholders
  probably stay. Watson and Hillman, Ripley and Parkinson and Haas in full are the ones that could change that.
- **A changed row 124 changes the bull trout page's pins**: the page's block holds that row's md5, and the generator stops
  until it is updated.
- **Plan review, 2026-12-29** (`review-plan.md`): 17 findings, none a blocker, each checked in the code and folded in.
