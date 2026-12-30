# Task: Tune the habitat definitions and review them on a map (#301)

**If we do it:** the tuned fish habitat definitions are drawn on the network `link` draws, on a review map, for the Morice,
Bulkley, Pine, Seton and Elk River groups. **If we never do:** they stay in this repo's tables, and errors in them surface
only when someone happens to look.

#301 is an umbrella, and none of its listed members is free here: #557 is being built by another session, #303 waits on
`link`'s province-wide build, and the grades page merged as PR #556 (v0.24.1) after the park. This plan takes a gap the map itself states. Its note on
large rivers says of cutthroat in the Elk River that it "was not checked", and says nothing of bull trout, which it draws
in all five groups. #549 answered the question for chinook, coho and steelhead. This plan asks it
for the other two species with a tuned rearing rule there: **are westslope cutthroat and bull trout, young ones above
all, caught on the large rivers the map draws?**

For cutthroat the answer also bears on a limit. `link`'s `default` and `default_tuned` stop cutthroat rearing at 40 m³/s mean
annual discharge (MAD); only the review map's config opens it. If a retune makes the cutthroat rule usable (#558 plans one on
more visits), `link`'s notes say `default_tuned` takes its slope and its minimum flow and keeps the 40 unless someone decides
otherwise.

## Decided at the gate

No plan gate in this pane: these are the planning session's mechanism choices, open to the coordinator's plan gate.

- **Extend #549's script and page, no second one.** `data-raw/large_river_use.R` gains the two species after the three it has,
  so the random draws behind the committed rows do not move, and `research/large_rivers.md` gains a section each.
- **The map's own rivers come first (review).** The main reading is each large river in the map's five groups, by name and flow,
  with the sizes of the fish. The province-wide counts are the background to it.
- **Counts only, no ratio, for both species (review).** Every cutthroat catch above 40 m³/s is on the Elk River, and 43 of the
  45 bull trout catches above 100 are on the Iskut. A ratio would carry an interval and still be one river's evidence.
- **Cutthroat is split at `link`'s limit, 40 m³/s. Bull trout is not split (review):** `link` sets it no upper limit, so its rows are
  size classes alone and its limit column is blank.
- **Measure, never change a limit.** The limit is `link`'s. No published threshold, pick or grade moves.
- **The published evidence build,** the one #549 read, refused on any other md5. The retune (#491) is not waited for.
- **The pull request closes the issue Phase 1 files (#564), never #301.** This overrides the resume block's stock line on #301: the
  body relates to #301 instead.
- **The check goes ahead** (open decision 1, answered (a) at the plan gate, 2026-12-30, in #301's body): two sections on the
  public page and a sentence for each species the map can show; no published definition or grade changes.

## Phase 1: Give the piece an issue and a place

- [x] File the issue in this repo (#564) ("Are cutthroat and bull trout caught on the large rivers the review map draws?"), with
      this plan's phases and the counts in `findings.md`; label it `track:habitat-map`, and claim it when it is filed, so no
      other session starts it
- [x] Add it to #301's members table, waiting on nothing

## Phase 2: Count catches by river size

- [x] Commit the specification in `findings.md` as it stands at the start of this phase, before the script is changed
- [x] `data-raw/large_river_use.R`: add WCT (split at 40) and BT (classes only) after ST. Which species get a ratio, and which a
      split, become settings by species, not tests for `ST`. The log's titles stop calling every split `link`'s limit. The groups
      left out in turn stay as they are, for chinook and coho
- [x] Stage a folder holding copies of the pinned evidence, `fish.rds` and `fdis_catch_age.csv`. (Not needed: the
      Mac that runs it holds every pinned file, so nothing was staged or pulled.) Where the machine lacks the age
      table, take that one table from `knowledge/fdis/v3`: the pull rewrites the evidence tables too, and those are not the pinned
      bytes (review). Never write into the published build's folder
- [x] Log, new: each named river above 10 m³/s in the map's five groups, regulated apart, by flow class: visits, catches, and fish
      measured under 70 mm, 70 to 149 mm and longer
- [x] Log: the visits left out for no fished area, and apart from them those whose recorded area is outside 10 to 10,000 m². On the
      Kettle above 40 m³/s, 203 empty visits of 2010 carry an area of 1 m² (review)
- [x] Check: filtered by species, the chinook, coho and steelhead rows equal the committed ones in every column
- [x] Check: the cutthroat counts and the Elk River's rows are re-derived in base R, without the script's functions

## Phase 3: What reports and the Province's records say

- [x] One bounded search of the report stores for the two species on the large rivers the map draws (Elk, Pine, Bulkley, Morice,
      Fraser, Bridge), young fish first: `westslope_cutthroat`, `bull_trout`, `habitat_modelling`, `pine` and `fraser` (review). Cite
      by page, read against the PDF
- [x] `data-raw/large_river_records.R`: the Province's observations by life stage of both species on the Elk main stem, and of bull
      trout on the Bulkley, Morice and Pine. Its species, limits and rivers are typed in, so they become one table it reads
      (review). It keeps its filters for stocked fish and creek records. Log only, aggregates only
- [x] Check: the chinook, coho and steelhead figures the page quotes from the earlier log come back, or the log says what moved
      (the database's records or flows can have changed)
- [x] Check: the page names every store searched, and says so where nothing was found

## Phase 4: Write it up

- [x] `research/large_rivers.md`: title, answer and table take all five species; a section each for cutthroat and bull trout, the
      map's rivers first; what is not known, plainly. A catch shows use of the margin, not the channel
- [x] What the page recommends: for cutthroat, by the reading set in `findings.md`; for both, the sentence the map can show
- [x] The rows and lines that describe the page and the scripts: `research/README.md`, `data-raw/README.md`, `CLAUDE.md`'s data
      list, `inst/NOTICE.md`'s two passages on the Bulkley and Morice (review), a `NEWS.md` bullet, and the scripts' headers
- [x] `research/review_grades.md`'s limit on large rivers names the two species (owed after merge until PR #556 landed)
- [x] Check: the page's quotes pass `scripts/0280-literature-verify.R` (research files only), and every number on it traces to
      `data/large_river_use.csv` or a named log

## Phase 5: Hand it over

- [x] File an issue in `link` (NewGraphEnvironment/link#717) with the map sentence for each species and what the records say of cutthroat's 40 m³/s, linking the page
- [x] #301's body: the member row, and what the records show, beside "What link draws of the tuned rules"
- [x] #491's body: its paragraph on upper flow limits gains cutthroat
- [x] #558's body: one line, that a usable cutthroat rule would still meet `link`'s 40 m³/s limit (review: #131 closes with PR #559)

## Owed at the end (reported, done after merge)

- [ ] `link`'s map text takes the two sentences at its next tiles

## Validation

- [x] Tests pass (file by file in parallel)
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] `data-raw/public_sweep.py tree` and `commits`: no new hits
- [x] The pull request body closes Phase 1's issue and only relates to #301
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

The measurement is proved by the committed rows coming back unchanged, the independent count in Phase 2, md5s that match the
published build, and a second run that gives the same table. PRs #556 and #559 merged after the park and are
merged in here; `.tune_population()` keeps its default, so the plan stands.
