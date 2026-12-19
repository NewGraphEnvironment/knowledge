# Code-check round 3 (#462, branch review)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings, `|` table rows skipped); no other heading read.
- code-check-r.md: "Read-back shape must match write-back shape", "CSV whitespace: `trim_ws` and `strip.white` do not do
  what the name suggests", "R's `yaml` returns a mixed int/float sequence as a list, not a numeric vector" (3 read; the
  other headings, about 160, not read: the diff holds no R code, only a csv edited as text, a YAML block of R
  expressions and prose).
- code-check-shell.md: no heading read (the diff holds no shell).
- code-check-spatial.md: no heading read (nothing spatial in the diff).

## The mechanism behind round 2's two findings

Prose written while link's `default` held 0.0349, 4 m and 0.28 refers to it as "link's", "`default`", "link's limit" or
"link's start" with no version: the referent is implicit, the `default` of the day the sentence was written. When link
moved, every such sentence silently changed meaning. The author's sweep after round 2 searched for lexical tells of the
old state (time words `now|current|today`, the old numbers) rather than for the referent itself, so a sentence that
names link's `default` as the owner of an old value through a label ("link's", "proposed") and no time word is found
only if it also spells an old number, and then was classed "a dated run" by the number's context alone. The coverage
gap is therefore every bare "link's" / "`default`" owner label in a table or sentence of these sections, which no grep
for time words reaches.

## Where it reaches (enumerated: every mention of link's `default` or "link's" as the owner of a GR or CH value in the
five edited research files, `research/README.md`, the chinook block and page, and the other files of `research/`,
`vignettes/`, `inst/` and `NEWS.md`'s development section; searched with `git grep` for `default`, `link's`, `propos`,
`3\.49|0\.0349`, `0\.28`, `4 m`, `flow start`, `default_tuned`, read in context)

| place | verdict |
|---|---|
| `grayling_habitat.md` 17-20 (In brief), 41-55 (heading, lead, table), 120, 206, 230 | holds: each dates the old value "before link 0.107.0"; GR values at v0.78.1, v0.90.0, v0.100.0, v0.103.0, v0.104.0, v0.106.0 all 0.0249/4/0.2/0.0349/1.5/0.021, at v0.107.0 and v0.112.3 0.0249/3/0.2/0.0549/1.5/0.021 |
| `grayling_habitat.md` 64-70 (retune lead) | holds: "link's `default` before 0.107.0 is outside the region" |
| `grayling_habitat.md` 72-77 (retune table: `start` "link's" on the `g<=0.0349` rows, "link's two starts") | **wrong**, finding 1 |
| `grayling_habitat.md` 27-28, 114-115, 186 (classes "at or under 3.49 %") | holds: measured classes |
| `grayling_habitat.md` 188, 265 ("the proposed baseline") | holds: the proposal named as such |
| `grayling_rearing_tuned.md` 15-31 (plain words, table) | holds: "as this run read it" |
| `grayling_rearing_tuned.md` 58-128 (`default` = 3.49 %, "Recommended rule: `default` (... ≤ 3.49 %)") | holds: #73's run record, dated in the header and by the edited plain-words paragraph |
| `habitat_literature.md` 39-51 (origins table, "Model value" 0.28 with its new clause) | holds: bcfishpass config in link holds 0.28 at v0.107.0 and v0.112.3 |
| `habitat_literature.md` 64-67 ("held the same six at v0.106.0; since 0.107.0 it holds five") | holds (checked at both tags) |
| `habitat_literature.md` 77-95 (table "before link 0.107.0", "Only the rearing MAD changed") | holds; round 2's fix |
| `habitat_literature.md` 98-106 ("link's width rule ... the near-river exception link's `default` carries") | holds: `default` carries `rear_river_*` 3/15/1000 at v0.78.1 through v0.112.3 |
| `habitat_literature.md` 107-124 ("What it shows" table and paragraph) | holds; round 2's fix; "sizes rearing by width" true: method `cw` in all 188 groups at v0.107.0 and v0.112.3 |
| `habitat_literature.md` 128-133 ("link's `default` spawns on its 4 m width floor") | holds: CH spawning width 4 m at every tag read |
| `habitat_literature.md` 135-141 ("link took the 0.5 m³/s floor into `default` in 0.107.0") | holds: link's 0.107.0 NEWS names the three cells and the register |
| `baseline_anchoring.md` 61, 78 (`default`'s MAD floor of 0.28) | holds: "What the tables say", #92's and the minimal run's tables |
| `baseline_anchoring.md` 102 ("`default` is `...g<=0.0349...` on both readings") | holds: dated by "on both readings" and the section's "before" heading |
| `baseline_anchoring.md` 115-124, 128-147 (the after sections, new closing clauses) | holds |
| `research/README.md` 15, 45, 57 ("holds them / it since 0.107.0", "both baselines are link's `default` since 0.107.0") | holds: all six CH and all six GR register values are `default`'s at v0.107.0 (five CH values held earlier too; the set holds from 0.107.0) |
| `research/README.md` 44 (`default` (width ≥ 1.5 m, ≤ 3.49 %) is ... the pick) | holds: "#73's run" in the same row; round 2's fix |
| `research/tuning/chinook_rearing.md` and its block (new sentence, "link draws ... 1.5 m", `default_tuned` MAD 0.28) | holds: the page dates `default` and `default_tuned` to link 0.78.1, and the new sentence names its own version |
| `research/parameter_sets.md` 17, 37, 58 ("link's `default` = `example_newgraph`") | holds: dated scoring; `default` sizes CH rearing by width, so its MAD floor is not in the rule scored |
| `research/coho_*`, `steelhead_*`, `rainbow_*`, `westslope_cutthroat_*`, `bull_trout_*`, `minimal_network_tuning.md` | holds: no GR or CH value of the three |
| `vignettes/` | holds: no mention of the three values, `proposed` or the register |
| `inst/method/settings.csv`, `pipeline.csv`, `checks.csv` | holds: `grid_mad`'s ladder lists 0.28 and 0.5 as rungs, no owner |
| `inst/method/baselines.csv` notes ("Replaces 0.0349 / 4 / 0.28") | holds |
| `NEWS.md` development bullet | holds |

## Findings

- **[severity: bug]** research/grayling_habitat.md:74-77 — The retune table in "What the retune says" labels its
  `g<=0.0349` rows' `start` "link's" and their 1.96 SE picks "link's two starts", and the `g<=0.0549` rows "proposed",
  in an untimed present. The diff renamed the section two paragraphs above to "The baseline we proposed, which link holds
  since 0.107.0", wrote that "link took both in 0.107.0", and changed the lead sentence right above the table to "link's
  `default` before 0.107.0 is outside the region". So the table now names as link's the start the section says link no
  longer holds, and calls link's present `default` "proposed". This is the same instance as round 2's first finding (the
  "pick from the flow start, now | ... proposed" head in `habitat_literature.md`, fixed in a466b786 to "before link
  0.107.0 | ... baseline") in the sibling file; the sweep after round 2 grepped `0\.0349` and hit these rows, but judged
  them a dated run while the identical labels in `habitat_literature.md` were relabelled. Labelling the column the same
  way ("before link 0.107.0" and "baseline", or "link's before 0.107.0") makes the two files and the section agree.
  - **Rule:** code-check.md "Written data outlives the fix"

index, diff and changed files read from file
