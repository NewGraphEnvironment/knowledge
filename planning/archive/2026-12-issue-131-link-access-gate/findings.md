# Findings — Tune on link's access with its overrides, leaving each visit out of its own, so resident populations above barriers count (#131)

## Planning probes (2026-12-28, read-only, published evidence and `fresh_default_minimal`)

The published evidence: `visits_link`, `visits_species` and `walks` with the md5s `data/tune/WCT_rear_summary.csv` names
(c746c582, 6a2e28f1, 2e0f0f41), link run `20261102_203300-60ab009d`, link 0.78.1 at 193cb8aa. Populations are
`.tune_base()` with `in_range` and not `blocked`, so "today's drop" equals the published summaries.

**Westslope cutthroat rearing** (lift rule at that build: one record, any date, 20 m):

| gate | visits | catches | groups with both outcomes |
|---|---|---|---|
| today's drop | 1,809 | 577 | 6 |
| link's access, lifts included | 2,998 | 1,139 | 13 |
| and a record from another day, or another survey, behind each lift (the same count) | 2,978 | 1,121 | 13 |

The last row is the count after the plan review: records only from groups the build's presence table admits, and a visit's
own records found by collection id (and by date within 200 m), not by what it caught. The first version of the rule matched
records to catches, which made an empty visit easier to keep than a catch.

Ten groups with both outcomes is the bar for a key not being labelled `underpowered`. The groups gained are CLRH, COLR,
DUNC, KHOR, LARL, REVL and SLOC, several with few catches (REVL 1, DUNC 2).

**Bull trout rearing**, the same count, with bull trout records alone (Dolly Varden and salmon records not read, so it is a
lower bound on the lifts) and with the first version of the rule, so indicative only: 11,805 visits and 1,282 catches under the drop; 17,264 and 2,161 under access; 17,235 and
2,132 with another visit's record; 17,229 and 2,130 with another trip's. Groups with both: 76 and 98.

- **A visit's own record is nearly always found for cutthroat:** 585 of 589 above-barrier catches have a matched `WCT`
  record. For bull trout 809 of 907, because `knw_species()` holds no `DV` and that build's bull trout lifts count it.
- **Slope, above-barrier cutthroat visits the gate lets in:** caught at 62 % (0 to 3 %), 44, 35 (to 8.49 %), 20 (to 11 %), 29
  (to 15 %), 47 (to 20 %, 36 visits), 78 (over 20 %, 18 visits). After the review's
  recount the last class is 13 of 16, 10 of the 16 in KOTL, against 0 of 2 below barriers. The rise on the steepest ground is where the way visits are let in could
  be speaking, hence `slope.csv`.
- **Lifts:** 3,054 cutthroat lifts block it on this network; 571 rest on one record, 367 on stocked fish alone; 14 visits,
  all empty, sit above one of those 367.
- **Trips:** 3 of 5,393 collections span more than a week, so a collection stands for a trip.

**The lift table rounds measures to the metre and `barriers` does not.** An exact join matched 100 of 5,316 cutthroat
lifts, 3,121 within 0.51 m. The other 2,193 were not looked into: probably positions of a gentler gradient class that does not
block cutthroat. Phase 2's check settles it. link's access view joins within 1 m.

**Which builds carry the lift evidence.** `barrier_override_evidence` came with link 0.84.0. Neither province-wide schema
(`fresh_default`, `fresh_default_minimal`, 241 groups each) has it; the ones that do cover 4 to 69 groups. link's next
province-wide builds are queued on its operator's word.

**Dams never enter link's access** (the access view reads gradient, falls, subsurface flow and user-definite barriers), so
the issue's "dams included" changes nothing today.

**Why leaving a visit out is fair to presences and absences alike.** Whether a visit is in depends only on other visits'
records, never on its own catch. In a group of sites with one catch, that catch drops out and the empty sites stay; with
two or more, all stay. Each visit's own outcome is still free, given the others.

**The records the build counted are not the database's today.** 226 of 6,777 cutthroat records sit in groups the build's
presence table does not admit, and 14 of the 3,329 above lifted barriers have a key the evidence does not hold (re-keyed by a reload, round 4 of the review found). Neither would show
in a lifted-or-not check, so Phase 2 holds the records themselves.

**The gate also leaves out visits that count today:** 11 for cutthroat (1 catch) have no barrier downstream but no access.

## Issue context

**Member of the access track (#132).** It is several PRs (two retunes, a code change, a promotion): when reached, it is cut so its plan carries the first piece and files the rest.

**If we do it:** each species is tuned on the visits link would apply its rule to: resident populations above falls and gradient barriers count (bull trout and westslope cutthroat in the upper Kootenay, e.g. Howser and Glacier creeks), and a visit is never in the sample only because it caught fish. **If we never do:** every visit above a natural barrier stays out of its species' tuning, populations behind those barriers never inform a rule, and link still applies the rule to them through its overrides.

## Decided (2026-12-28)

Al: plan this now, and start with westslope cutthroat, the species it could move most. The plan comes back to him before anything is built, and no tuned rule changes without his yes. What it waited on is done: NewGraphEnvironment/link#400, NewGraphEnvironment/link#415 and NewGraphEnvironment/link#434 are closed, and backlog moves 29 and 32 are merged.

## Today

`0310` flags each visit with `barrier_dnstr_<sp>` (`knw_link_barrier_dnstr()`): a `GRADIENT`, `FALLS`, `SUBSURFACE_FLOW` or `USER_DEFINITE` barrier that blocks the species lies downstream, read from link's barriers **before** observation overrides. `knw_tune_run()` drops every flagged visit from that species' population. On the 2026-10-27 evidence build that is 18,505 of about 45,500 visits for BT and 20,370 for WCT.

It was built that way because link's overrides come mostly from these same electrofishing records, so gating on them would let a visit's catch decide whether it is in the sample (the `access_bt = 2` note in `CLAUDE.md`). That concern is right, but dropping every above-barrier visit goes further than it needs to:

- **A presence above a barrier is evidence anywhere.** It shows the species there and the gradient, width and stream size it uses.
- **An absence above a barrier is evidence only where a population exists upstream.** Above an impassable barrier with no population it says nothing about habitat, and above a `GRADIENT` barrier it is steep by definition, so counting it would restate link's access rule inside the habitat rule.
- **Score where the rule is applied** (the principle of #92). link applies a habitat rule behind its access gate, overrides included, so the population should be the visits that gate lets in.

**What the drop costs westslope cutthroat** (counted 2026-12-28 from `knowledge/fdis/v3`'s visits with the tuning's own filters, whose 1,809 visits and 577 with a catch match `data/tune/WCT_rear_summary.csv`):

- The dropped above-barrier visits number 3,758, and 589 of them caught cutthroat, in 13 groups, more catches than the 577 kept. Several of the 13 hold only a few (DUNC 2, REVL 1). Of the 589, 558 lie where link's access already reads the species as recorded upstream.
- In the 6 groups scored, crews caught cutthroat on 109 of 317 visits (34 %) on segments steeper than `default`'s 8.49 %, against 468 of 921 (51 %) at or under it. By slope: 59 % at 0 to 3 %, 46 % to 5.49, 38 % to 8.49, 41 % to 11, 29 % to 15, 26 % to 20, and 1 of 5 above 20. Nothing drops at 8.49 %.
- The 6 groups disagree about slope, which is what keeps the rule underpowered: at or under 8.49 % against above it, ELKR 68 % and 36 %, SMAR 65 % and 15 %, BULL 77 % and 82 %, KOTL 34 % and 39 %, KOTR 35 % and 35 %, KETL 2 % and 2 %.

So cutthroat is the species this change could move most, and a retune could start with it.

## Proposed

Gate each species' population on link's access at the visit's segment (`streams_access.access_<sp> > 0`, overrides included) on the minimal network, in place of the pre-override barrier drop, with one guard:

**Leave-one-out.** A visit above a natural barrier counts only when the evidence that lifts the barrier comes from records other than the visit itself. Without it, a lone visit above a falls enters only when it caught fish while its empty twin stays out, which inflates presence above barriers. With it, presences and absences above a lifted barrier enter on the same terms, and both stay out above a barrier no other record lifts. The rule is the same for every species: anadromous species above falls drop because no record lifts the barrier, residents with known populations stay. No separate stratum is needed.

Whatever else link's access codes (dams included) follows into the gate. Today a visit above a dam stays in unless a natural barrier also sits below it.

## Decisions (operator)

1. **What counts as evidence independent of the visit.** Recommended: any record above the same barrier except the visit's own (its FDIS record and the observation(s) that record became), under the rule NewGraphEnvironment/link#400 settles for which records make a species known (dates, pooling), so knowledge and link agree on "known". Open: whether another visit on the same survey trip counts as independent.
2. **Where the code lives.** Recommended: link codes access with its overrides on the minimal network (`access_<sp>`: -9 species not in the group, 0 a barrier downstream after overrides, 1 accessible with no record upstream, 2 accessible with a record upstream) and publishes a table of the barriers each override lifted, with the records behind each lift and the rule they met (NewGraphEnvironment/link#434). knowledge gates on `access_<sp> > 0`, which replaces both `in_range` and the `barrier_dnstr_<sp>` drop, and applies leave-one-out by recounting each lift without the visit's own records against link's rule, so the override rule lives only in link. Its own part is matching a visit to its observation records (location, date, species). Code 2 against 1 never enters the tuning: it is set by the same records the tuning scores.

## Tasks

- [ ] Waits on NewGraphEnvironment/link#415 (the minimal network, built from the same commit as the full one) and NewGraphEnvironment/link#434 (the barriers each override lifted, and the records behind each). NewGraphEnvironment/link#400 sets which records count as known.
- [ ] Two retunes, not one. The first on the minimal network keeps today's `barrier_dnstr_<sp>` drop, which reads barriers before overrides and so needs neither NewGraphEnvironment/link#434 nor NewGraphEnvironment/link#400: it changes the segmentation alone. This issue's gate is the second, on the same network and evidence, so its before and after shows the population change alone.
- [ ] Settle decisions 1 and 2.
- [ ] Replace the `barrier_dnstr_<sp>` drop in `knw_tune_run()` with the access gate and leave-one-out; add the leave-one-out rule to `inst/method/settings.csv` and replace the `barrier_natural` row; revise the `access_bt = 2` note in `CLAUDE.md`, which keeps code 2 in the population without the guard.
- [ ] Before and after on one evidence build: each key's population (visits in, detections, groups, groups with both outcomes) under the old drop and the new gate, beside each key's pick. Every summary already records these fields.
- [ ] A full retune and a promotion, each on Al's word; the methodology article's population section follows.

Relates to #120 (chinook rearing on the same minimal network; the two can share one evidence build) and #92.






**Order (backlog pass #332, 2026-12-04):** after backlog moves 29 (#343) and 32 (#345): this issue's leave-one-out reads each visit's bcfishobs records through `knw_bcfishobs_match()`, which move 32 may change (move 32's match by species, date and distance is for workbook records, which lack a collection id; an FDIS visit keeps its exact match by collection id, species and date); and after move 29 a new settings key is a row of `research/bayesian_alignment.md`'s settings table, which `data-raw/bayesian_alignment_check.R` holds to `inst/method/settings.csv`.



## Build findings (2026-12-29)

- A survey's copies: 29 cutthroat and 121 bull trout records carry a dropped copy's collection id. Counting them as one survey
  moves no visit on this build.
- Five lifts looked extra against the published table. Each was the same barrier rounded the other way at a half metre.
- The visits with no barrier below and no access are at a barrier's foot: placement puts them on the segment that starts there.
- The barrier walk took most of the build's 9 minutes and ran twice; walking it once, in four slices, brought the script to 2.3.
- `tibble(rules = nrow(rules), ...)` hides the data frame `rules` from every later column.
