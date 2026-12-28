# Task: Tune the habitat definitions and review them on a map (#301)

**If we do it:** the tuned fish habitat definitions are drawn on the network `link` draws, on a review map, first for the
Morice, Bulkley, Pine and Seton. **If we never do:** they stay in this repo's tables, and errors in them surface only when
someone happens to look.

#301 is an umbrella. Its next member is `link`'s (the review map's tiles), and no member in this repo is free: the pick
report (#303) waits on `link`'s province-wide build. This plan takes the one open question on the map that this repo's
records can speak to: **should chinook, coho and steelhead rearing stop at an upper flow limit?** `link`'s limits (chinook
100, coho 40, steelhead 60 m³/s mean annual discharge, MAD) take the Bulkley main stem off the map for all three, and the
lower Morice for coho and steelhead. `link`'s issue on them says coho and steelhead have not been looked at. If the limits
go, the build, the grades, the review layer and the tiles are all made again, so the evidence is worth having before
people are shown the map. The tiles are not held for it: they may be built with the limits in, and made a second time.

**Moved since the park (read at the resume, 2026-12-28).** The owner decided in `link`'s issue to clear all three limits, and
#301's body says so since 14:17 UTC; the gate answer below, given at 14:59 UTC, still asks for the check. So the page does not
come before that decision: it says whether the records support it, species by species, what the map can tell a reader about
those rivers, and what a retune would need to score a limit. `link`'s rebuild does not wait on it. `link` cleared the limits, rebuilt and
regraded the same day (0.120.0), so the regrade this plan owed is done.
Of the plan's files, `data/literature_evidence.csv` (rows 119, 333 and 341 unchanged), `CLAUDE.md`, `NEWS.md` and
`research/README.md` moved on main (#544), none in a passage this plan edits.

## Decided at the gate

No plan gate in this pane: these are the planning session's mechanism choices, open to the coordinator's plan gate.

- **Check the records from big rivers (open decision 1, answered at the plan gate, 2026-12-28): (a), check first.** A short
  page with a recommendation per species; nothing published changes and the tiles are not held up; it may not settle steelhead.
- **Measure, never change a limit.** The limits are `link`'s, and removing, labelling or keeping them is decided in
  `link`'s issue. This plan hands it numbers and a recommendation. No published threshold, pick or grade moves.
- **The published evidence build, no new one.** `visits_link.csv` `c746c582…`, `visits_species.csv` `6a2e28f1…`, `walks.csv`
  `2e0f0f41…` and the build's `fish.rds`, refused on any other md5, as `data-raw/grayling_use.R` does. wet's reload (#541) and the retune (#491) are not waited for.
- **Double-line rivers are in, and shown apart.** The tuning leaves them out, and nearly every visit above the limits is on
  one. So the population is the tuning's own with the river filter lifted (edge types 1250 and 1350 added), as
  `grayling_use.R`'s river sensitivity has it. Edge type 1450 stays out: those connectors carry their tributary's flow. It
  holds 2 of each species' unregulated visits above the limits.
- **Regulated rivers are out of the headline and tabled beside it.** wet's flow is natural flow. On the Bridge River below
  its dam, which holds 106 of the 225 regulated steelhead-range visits above 60 m³/s, it is not the flow the fish meet.
- **Rainbow trout are counted beside steelhead.** They are one species, and crews often record the young as rainbow. A
  steelhead zero is read as an absence only where steelhead were recorded at all.
- **The pull request closes the issue Phase 1 files, never #301.** #301 is the umbrella and stays open for the tiles, the
  review and the release. This overrides the resume block's stock line that asks for the closing word on #301: the body
  relates to #301 instead.
- **One research topic, `research/large_rivers.md`,** not a section of `chinook_stream_size.md`, which is chinook alone on
  the frozen v2 build.

## Phase 1: Give the piece an issue and a place

- [x] File the issue in this repo ("Are chinook, coho and steelhead young caught above link's upper flow limits?"), with
      this plan's phases and the counts in `findings.md`; label it `track:habitat-map`: #549
- [x] Add it to #301's members table after `link`'s flow-limit row (the next piece), waiting on nothing

## Phase 2: Count catches by river size

- [x] Write the specification in `findings.md` and commit it alone, before any model is fitted (review): population, classes
      (up to 1, 1–10, 10–30, 30 to the limit, the limit to twice it, above twice it; coho's 30–40 joins 10–30 if it falls
      under the floor), both contrasts of Phase 3, and the floors, of streams and groups as well as visits and detections
- [x] `data-raw/large_river_use.R`, following `grayling_use.R`, no database. It reads `EVIDENCE_DIR`, since this worktree has
      no `data/fdis/` (review), and refuses uncommitted changes to itself, which `grayling_use.R` only notes. It logs the
      funnel, the md5s and the commit
- [x] Per species and class: visits, visits that caught it, groups, streams; river polygon or not; regulated or not; rainbow
      trout beside steelhead on the same visits. The funnel shows the visits dropped for having no fished area: above the
      limits, unregulated, 24 chinook (9 caught), 46 coho (18) and 40 steelhead (0) (review)
- [x] The age of what was caught above the limits: lengths and age codes where recorded, and on how many visits they are
- [x] Steelhead: counts only, no ratio, since no unregulated visit above its limit caught one. Of the 13 groups with such
      visits only the Lower Iskut (`LISR`) caught steelhead at any river size, on 2 visits, so at most 78 of the 177 visits
      could have shown it (review)
- [x] What the tuning's own population holds above each limit: no unregulated visit for any species, and 35 regulated each for
      coho and steelhead, nearly all with fish (review; the script's count replaces these)
- [x] Outputs: `data/large_river_use.csv` and a log in `scripts/logs/habitat/`
- [x] Check: re-derive one species' counts from the evidence by an independent path (base R, not the script's functions)

## Phase 3: Compare large rivers with smaller ones, chinook and coho

- [x] The contrast the question asks for: above the limit against below it, within groups that hold visits on both sides,
      corrected for effort as `0291` is (complementary log-log; area, data set, era, group), with a stream bootstrap (review)
- [x] Beside it, each class against 10–30 m³/s, and both on river-polygon visits alone: every visit above the limits is on a
      river polygon and most small-stream visits are not, so size and river-margin sampling are otherwise mixed (review)
- [x] Leave out the largest group in turn. `LISR` holds 83 of the visits above the limit for either species, all on one stream
      and 75 of them from 2015 and 2016; the Kitlope (`KITL`) holds 50 and has no 10–30 visit to compare with (review)
- [x] A class under the floor of streams or groups is called underpowered and gets its raw rate only. Aim for about a minute:
      parallel bootstrap, as `grayling_use.R` has it

## Phase 4: What is recorded on the Bulkley and Morice main stems

- [x] `data-raw/large_river_records.R`, read-only on the database: provincial observations of the three species and rainbow
      trout on both main stems, by life stage, on stretches where MAD is above each limit, not the whole river. Counts go
      to the log, and to the page as aggregates. A record with no life stage is counted apart and shows nothing about rearing
- [x] One bounded search of the existing report stores for juveniles on these two main stems. Cite what is found by page,
      read against the PDF; if nothing is found, the page says what was searched. The submission workbooks cover neither
      river (review), which the page says in one sentence

## Phase 5: Write it up

- [x] `research/large_rivers.md`: the answer first, per species; the table; the two rivers; limits. Says plainly that
      electrofishing samples river margins, so a catch shows use of the margin and not the channel; that MAD is modelled
      natural flow; where the limits come from (`data/literature_evidence.csv` rows 119, 333 and 341: one table of one
      report, no fish record of ours); that most of the visits are on the Lower Iskut and Kitlope; and whether an upper limit
      can be scored at the next retune
- [x] A recommendation per species, given that the limits are being cleared: do the records support clearing, what should the
      map say, and can a limit be scored later. "The records do not say" is an allowed answer, and
      likely for steelhead (review)
- [x] Rows in `research/README.md`, `data-raw/README.md` and `CLAUDE.md`'s data list; the new files under their sources in
      `inst/NOTICE.md`; a pointer from `chinook_stream_size.md`'s paragraph on `rear_mad_max`; a `NEWS.md` bullet

## Phase 6: Hand it over

- [x] `link`'s flow-limit issue: the evidence and the recommendation written into its body, linking the page. Its third
      option (score a limit at the next retune) gains what stands in the way: the tuning holds no unregulated visit above any
      limit, and its rule grid has no upper flow term (review)
- [x] #301's body: "What link draws of the tuned rules" says what the records show above the limits, beside the decision
- [x] #491's body: one line saying the same two things
- [x] `planning/backlog.md`'s habitat-map sentence is out of date: `link`'s review layer and tiles are built, and the limits are
      being cleared, which makes them again

## Owed at the end (reported, done after merge)

- [ ] `research/review_grades.md` takes this finding once #550 and this branch's pull request have both merged, and `link`'s map
      text at its next tiles

## Validation

- [x] Tests pass (file by file in parallel; the whole suite takes about 72 s that way)
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] `data-raw/public_sweep.py tree` and `commits`: no new hits
- [x] The pull request body closes Phase 1's issue and only relates to #301
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

The measurement is proved by the independent count in Phase 2, by md5s that match the published build, and by a second run
that gives the same table. Every number on the page is read from `data/large_river_use.csv` or a log.
