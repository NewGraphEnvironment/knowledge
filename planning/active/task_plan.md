# Task: Tune the habitat definitions and review them on a map (#301)

**If we do it:** the tuned fish habitat definitions for bull trout, chinook, coho, grayling, sockeye and westslope
cutthroat are drawn on the network link draws, as GeoParquet and PMTiles that a review map reads, first for a few
target watershed groups. We can explore them, show them to the people we work with, and learn from what they see.
Each species and stage says whether its rule was tuned on fish records or is still link's `default`, and why. When we
judge the outputs ready, they are drawn province-wide and a fixed version is released. **If we never do:** the tuned
definitions stay in this repo's tables and articles, viewing the habitat they draw needs QGIS, a database and a clone,
and errors in them surface only when someone happens to look.

## Where the umbrella stands (read 2026-12-24)

- #219 closed today with PR #514 (`knowledge/fdis/v3` uploaded): stage 1's two public sets are both up.
- No knowledge member is free. #302 (the regrade on the tuned build) waits on link's target-group tuned build, and
  #303 (the pick report on link's provincial builds) waits on link's province-wide `default_parent` build.
- link's target-group build issue says it "waits only on the target groups being chosen with knowledge", and link's
  backlog calls it free once knowledge names them. It is not a move row in link's backlog, so naming the groups makes
  it buildable; when it is built is link's next backlog pass, and its bundle name is its own gate decision.
- So the one step this umbrella can take from knowledge is that choice, which the Roadmap left to "when that member
  is reached". It is the owner's (scope), so it is open decision 1; this move records the answer where each build
  reads it, and records nothing without one.
- `data/thresholds.csv` (what `knowledge/thresholds/v1` publishes and link's tuned config reads) marks six rules
  `fitted`: bull trout rearing and spawning, chinook, coho, grayling and **steelhead** rearing. #301's body lists six
  species without steelhead and counts "5 of the 12 keys" tuned. Whether the umbrella counts steelhead is open
  decision 2.
- The owner has already seen link's trial maps of BULK and MORR: tiles of `default` (closed 2026-12-06), then
  `default` against the tuned config with a layer of what changed (closed 2026-12-14), on link's full network, not
  the parent gradient, and with no grades.
- #301's body ends with a garbled record of the 2026-12-22 answer (`- 1 link?s PMTiles member closed on: a`, after
  nine blank lines). Read as "the last `### Answered at the plan gate`", it would pass for an answer to this plan's
  decision 1.

## Decided at the gate

- **This move builds no code.** Its work is the umbrella's record and the target-group choice, written into the three
  bodies that read it (#301, #302 and link's target-group build issue) and the backlog's track sentence. Drafted
  2026-12-24 with no plan gate in this pane (the coordinator's plan gate); the Plan review ran before the baseline
  and its findings are folded here (`review-plan.md`).
- **No measurement script.** The candidate numbers come from tracked tables at `e2bcf154`
  (`data/thresholds.csv`, `data/thresholds_groups.csv`, and `data/compare/<key>_compare.csv`, structure `door`, the km
  each rule draws on link's minimal network in the published comparison), read with the expression `findings.md`
  holds. A one-off choice does not need a script; the issue body names the tables and the commit, which is the
  producer.
- **Branch named for the work** (`301-target-groups`): the generated name was the previous #301 move's merged branch,
  which that move's archive README names.
- **#302's own gate (how the grade reaches the tuned build, and the private path and format) stays with #302**, planned
  when its wait clears: it is a stored-data decision of that member, and the groups it grades are this move's.
- **The garbled 2026-12-22 record is repaired, not removed**: it is the record of an owner's answer.
- **Groups are named by their codes and Freshwater Atlas group names** (Morice, Bulkley, Pine, Seton) in public text,
  never by the work done there.

## Open decisions

1. **Which watershed groups does the first review map draw?** link builds the tuned definitions for these groups (and
   for the groups downstream of them its build needs, which link lists), #302 grades every segment there, and the
   review map shows the result. The umbrella says the groups can change or grow as the work asks, so the choice can be
   widened later; each added group costs link build time for it and its downstream groups. Westslope cutthroat
   appears under no option: none of these groups has it in the comparison.
   - (a) Recommended: MORR, BULK and PINE (Morice, Bulkley, Pine). The map you have seen of the Morice and Bulkley,
     now on the parent gradient and with each segment's grade, plus the Pine, where grayling's rule was tuned. You see
     every tuned rule but steelhead's tested against fish records in at least one group: bull trout rearing in all
     three, bull trout spawning, chinook and coho in the Morice, grayling in the Pine. Steelhead draws in the Morice
     and Bulkley, on a rule tuned elsewhere.
   - (b) MORR and BULK only. The trial map you have seen, moved onto the parent gradient with grades: the least new
     build for link. Grayling is not on the first map.
   - (c) MORR, BULK, PINE and SETN (Morice, Bulkley, Pine, Seton). As (a), plus the Seton, where steelhead's rule was
     tuned, so every tuned rule is tested against records somewhere on the map; one more basin, in the Fraser, for
     link to build.
   If not answered: nothing is recorded, and link's target-group build keeps waiting for the groups.
2. **Does the umbrella count steelhead rearing as a tuned definition?** It is tuned in the published thresholds and
   link's tuned config draws it, but #301's body leaves steelhead out of its species and counts five tuned keys.
   - (a) Recommended: count it. #301's "What is published" gains a steelhead row (rearing tuned, spawning link's
     `default`) and reads six tuned keys; the review asks about steelhead like the rest. Nothing published changes.
   - (b) Keep the umbrella to its six species. Steelhead still draws on link's tuned build and appears on the map,
     but the review does not ask about it, and the body says so.
   If not answered: the body is corrected to count it, as (a), since the published table already does.

## Phase 1: The umbrella's record

Runs before the owner's answers; it changes no decision.

- [ ] #301's body: the Members row for #219 reads "closed 2026-12-24 by PR #514", replacing "closes with PR #514";
  the 2026-12-22 record under `## Decisions` reads "1. link's PMTiles member closed on what it delivered: (a)", and the
  blank lines before `## Decisions` go. Nothing else in the body moves.
- [ ] `planning/backlog.md`'s habitat-map track sentence: #219 closed (2026-12-24, PR #514); leave the rest as it
  reads.
- [ ] Commit (backlog line with these boxes ticked).

## Phase 2: Record the answers where each build reads them

Read the owner's answers first: a `### Answered at the plan gate` subsection of #301 dated 2026-12-24 or later that
answers this plan's questions (the 2026-12-22 one answers another plan's). Record them under "Decided at the gate"
and move them out of `## Open decisions`. With no answer to decision 1, make only #301's decision 2 edit, record that the
groups are still to be chosen, and stop.

- [ ] Re-read the tables at the branch's base with `findings.md`'s expression and check every claim the chosen option
  makes (which rules were scored on which group, which species the comparison draws there); where one does not hold,
  write it under `## Open decisions` and stop.
- [ ] #301's body, the source of truth, first: a dated bullet under "Decided" naming the groups, why, and the tables
  and commit the coverage was read from; the Members row for link's target-group build says the groups are chosen;
  the Roadmap's stage 1 sentence ("chosen when that member is reached") names them. Decision 2's answer: the "What is
  published" table and its count, as answered.
- [ ] link's target-group build issue: its gate item and its "waits only on" line name the groups, chosen with
  knowledge on the date of the answer; the rest of link's text stays as it reads, and its downstream groups and
  bundle name stay link's.
- [ ] #302's body: the groups in its Problem paragraph ("a few target groups") and its second box ("Grade every key
  with grades on the target groups").
- [ ] `planning/backlog.md`'s habitat-map track sentence names the groups and that link's target-group build is next,
  then #302; merge `main` in first, since other moves edit the file.
- [ ] Commit (backlog line with these boxes ticked).

## Validation

- [ ] Tests pass (`devtools::test()`; no code changes, so this only shows the branch broke nothing)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: each edited body is re-read with `gh issue view` after its edit and its rows checked against the issue
states (`gh issue view` on every member); the same groups and date read alike in #301, #302, link's issue and the
backlog; the 2026-12-22 record reads whole. `data-raw/public_sweep.py tree` and `commits` pass after each commit, and
`github` (about nine minutes) runs once after Phase 2, since every edit here is issue text the tree scan cannot see.
The sweep reads this repo only, so link's edited body is read by hand against its categories (hosts, home paths,
private repositories, client or project identifiers).
