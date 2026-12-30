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

## Phase 1: the seven sources, how each was had and what it gives (2026-12-29)

One pass per source. A route refused means the site answers scripts with a block page; this session had no browser.

| source | routes tried and result | read | verdict |
|---|---|---|---|
| Parkinson and Haas 1996 | web search (2), EcoCat (3 keywords), Internet Archive's list of the provincial report folder: found (`FPR51.pdf`) | whole, 16 pages, OCR and renders | **gives rows**: gradient and width, no relation with presence |
| Ziller 1992 | web search (4), Internet Archive, the Columbia Basin library's bibliography, State Library of Oregon: found, the whole volume | whole, pp. 18-29, figures from renders; the rest of the volume searched for gradient and width | **gives a row**: gradient; no width or flow |
| Isaak et al. 2022 | the Forest Service's paper and Appendix S3 through the Internet Archive: found | whole, with S3; Tables 1 to 3 and Fig. 2 from renders | **gives rows**: the three cuts, the range of patch slopes, a fitted slope effect |
| Al-Chokhachy et al. 2010 | web search, the university's copy: found | whole; Table 1 and Figs. 2 and 3 from renders | **gives rows**: its own reaches, and what eight reach studies found |
| Ripley et al. 2005 | publisher and ResearchGate (refused), Semantic Scholar (closed), two web searches, no thesis found | CrossRef's abstract | **gives rows**, abstract only: gradient and width |
| Watson and Hillman 1997 | publisher (refused), three web searches, the Columbia Basin library's bibliography (a link to the publisher); CrossRef holds no abstract | not read; known through Al-Chokhachy's Table 1 | paper not had; its two directions are in the rows for that table |
| Rodtka et al. 2015 | publisher and ResearchGate (refused), Semantic Scholar (closed), two web searches | CrossRef's abstract | **gives none**: conductivity drives detection; nothing on gradient, width or flow |

What each says:

- **Parkinson and Haas:** 56 tributary sites of the North Thompson, Mesilinka and Osilinka; 26 with bull trout, mostly under 20 cm.
  Temperature predicted presence; "physical habitat variables were not significant" (p. 7), gradient and width among them. Sites
  within streams were picked as good habitat (p. 10). No range of gradient or width is printed. It is a preliminary report.
- **Ziller:** sections with bull trout only were 4 to 5 % by eye; sections with other trout too, or with no bull trout, 2 to
  3 % (Table 4). Trotter's 7.5, 10, 20 and 22.5 % (rows 98 and 116) come from the profiles in Figs. 2 and 3. Read from a
  render, the slope at the uppermost catch is about 8 % in Boulder Creek, 11 % just below it in Brownsworth, 21 % in Deming and
  20 % in Leonard, so his reading stands. The paper does not reconcile the two.
- **Isaak 2022:** the patches are Isaak 2015's, cut at 15 %, 0.0057 m³/s of summer flow and 11 °C. Slope effect -0.164 per
  percentage point (SE 0.042), against -0.166 in 2015. Predicted occupancy at a mean patch slope of 10 % runs from about 0.2 to over
  0.9 with patch size (Fig. 2e), so it does not near zero there.
- **Al-Chokhachy:** used only streams over 2 m wetted and mostly reaches under 3 %, so its own data test neither limit. Its Table
  1: fewer bull trout on steeper reaches in three of five studies (Watson and Hillman, Rich, Ripley), more in larger streams in
  three of six (Watson and Hillman, Dunham and Rieman, Ripley).
- **The Alberta report behind Ripley's data** (Northern Watershed Project Report 3, 2003) was opened as a route to it. Its bull
  trout presence model keeps watershed harvested and watershed area, not slope. It is not one of the seven and is not filed.

**Rows read against the originals:** 98 and 116 stand (above). 151: Ziller's warmest record is 15.0 °C at the lower end of Deming
Creek, which fits the review's 15 °C. 110: Ziller's streams are headwaters; the paper gives no stream order. 547: Parkinson and Haas state no
15 to 16 °C limit of their own, so its note says so; the row quotes the review correctly. 99 and 106: Watson and Hillman was not had.

**Does anything go to the owner?** No. No source gives a channel width or a mean annual discharge limit. None states a gradient
limit other than 15 %, shows occupancy near zero below it, or adds sightings above it that row 98 does not already hold.

**An error that cost a retry:** a helper named `c` in a one-line command met the shell's alias for the clipboard and hung for
two minutes; helpers go in script files.

## Phase 2: each new or changed row read again for its meaning (2026-12-29)

Against the PDF's text, and a render where a figure, table or sign mattered; an abstract row against CrossRef's abstract.

| row | checked | verdict |
|---|---|---|
| 1333, 1334 | pp. 2-4, 7, 10 and the abstract: which variables were measured, 26 of 56 sites, how sites were picked | stands; no range is printed, so none is given |
| 1335 | Table 4 and Figs. 2 and 3 in renders; pp. 18, 20, 23, 26 | stands; the profile slopes and the field estimates disagree, and the note says so |
| 1336, 1339, 1340 | p. 5: the three criteria and the reasons for them; S3 p. 1 | stands; the same cuts as rows 95, 122 and 107, so not independent |
| 1337 | Table 1, p. 9 | stands; patch means of reaches already cut at 15 % |
| 1338 | Table 3 in a render (the minus sign), Fig. 2e in a render | stands |
| 1341 | p. 473 and Fig. 3 in a render: the branch is 124 reaches | stands; the text prints 54 %, the figure 59 % |
| 1342 | Fig. 2 in a render; p. 466 | stands; the 2 m screen is Dunham and Rieman's, not a finding |
| 1343, 1344 | Table 1 in a render, study by study | stands; Rich et al. is coded as no relation with size, against its own odds ratio (row 1315) |
| 1345, 1346 | the abstract | stands; signs only |
| 98, 116 | Ziller's Figs. 2 and 3 in renders, p. 20 | stand; notes extended |
| 99 | Al-Chokhachy's Table 1; the original was not had | stands; note extended |
| 547 | Parkinson and Haas, whole | stands as the review's; note says the original gives no such limit |
| 124, 482, 486 | the rows they name | notes brought level |
