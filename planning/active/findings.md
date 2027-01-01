# Findings — Baselines register: bull trout rearing gradient is 13.49 % in link's default, not the proposed 15 % (#571)

## Issue context

**If we do it:** the baselines register says what link's `default` holds for bull trout rearing and what that rests on, so the next full retune starts from the value in use. **If we never do:** the register goes on proposing 15 %, which was considered and not adopted, and nothing flags the difference, because the register's tests skip a `proposed` row.

## Problem

`inst/method/baselines.csv` proposes `rear_gradient_max` 0.15 for bull trout rearing. link 0.128.0 set `default` to 0.1349 instead (link's own issues, named in the issue body). The basis is professional judgement from field experience with bull trout in British Columbia, taken with link's held-out check against fish records.

## Proposed Solution

- [ ] The register's row reads 0.1349 at link 0.128.0, no longer `proposed`, with that basis in its note. The literature rows it cites stay, as evidence that reads both ways.
- [ ] The pages and research notes that say 15 % is proposed say what was adopted: search for `0.15`, `15 %` and the link proposal's issue number.
- [ ] The retune in #491 starts from 0.1349, not 0.15.

What the change moves on the map is in link's `research/habitat_baselines.md`.

Relates to #139, #491

## Before it starts

Move 82 of `planning/backlog.md` (batch 101), its own umbrella. Start it with `/planning-init 571`.

**Gate:** the register labels each starting value by what it rests on: a source (`grounded`), another model (`borrowed`), or nothing better known (`placeholder`). This one rests on field judgement, which is none of them.

- (a) Recommended: a fourth label for judgement, so a reader sees it is neither a source's number nor a stopgap. The check in `R/baselines_register.R` and its test refuse a word they do not know, so both gain it.
- (b) `placeholder`, with the basis in the note: readers will take it for a stopgap.
- (c) `grounded`: readers will take it that a source gives 13.49 %, and none does.

If not answered: (a). No answer changes a map, a pick or the retune.

**What the tuning picks from 13.49 %** (tried 2026-12-31 with `data-raw/baseline_repick.R` on a copy of the register): MAD ≥ 0.35 m³/s and 13.49 % on the published network, 56.5 behind the best (SE 75.5), and the same rule on #92's tables, 69.3 behind (SE 73.7). No published rule moves: `default_tuned` keeps the fitted 10.49 %, and the pick is made again at the retune.

The retune reads its start from `link`'s `default`, never from the register, so it does not wait for this. #491 carries a dated line naming 13.49 %; this move rewrites the paragraph above it with the new pick. #464 generates the same pages, in either order: whichever merges second generates them again.


## Exploration, 2026-12-31 (at b4997a01)

- The register row: BT, rear, `rear_gradient_max`, 0.15, `proposed`, sources `literature_evidence:95;190;1312`,
  purpose biological, standing grounded. The width and flow rows name 0.117.1 and do not change.
- link's `default` for BT `rear_gradient_max`: 0.1049 at `v0.127.0`, 0.1349 at `v0.128.0`; `default_tuned` at
  `v0.128.0` holds 0.1049. link's own record of the basis and of the map change is its
  `research/habitat_baselines.md`.
- `R/baselines_register.R` refuses a standing outside `grounded`, `borrowed`, `placeholder`. A row with a version is
  held to link at that tag; `proposed` rows are skipped. No other row is `proposed`.
- The register is read by: `R/tuning_report.R` (each page's table; pins the key's rows only),
  `data-raw/baseline_repick.R` and `scripts/0320` under `START=register`. No vignette, bundle or `method.rds` reads it.
  The generator does not pin `R/baselines_register.R`, and bull trout spawning's page pins the header only.
- 15 % as proposed appears in: `research/habitat_literature.md` (the bull trout section), `research/baseline_anchoring.md`
  (header aside, the bull trout section), `research/README.md` (two rows), the bull trout rearing block and its page.
  Past `NEWS.md` entries, logs and `planning/` are records and stay.
- `research/habitat_literature.md` reads 2,849 prose words; the research-file check flags above 3,000. It is not in the
  quote gate's `QUOTED` list.
- The 2026-12-28 repick log: from link's own start the published pick is MAD >= 0.35 and 10.49 % (65.3 behind); from
  15 % it was MAD >= 0.15 and 15 % (30.6 behind).
- The block's `left_open` says the register proposes Isaak's cut and that the tuning would then pick a steeper limit and
  a lower flow floor. From 13.49 % the flow floor does not move, so the second half becomes false.

## Sweep after the text landed, 2027-01-01 (UTC)

Searched tracked files outside `planning/`, `scripts/logs/`, `data/` and the bibliographies for `0.15`, `15 %`,
`link#697` and "propose" near bull trout or the register. What stays, and why:

- `NEWS.md`, the #544 and #547 entries: what was proposed then.
- `research/habitat_literature.md`, `research/baseline_anchoring.md`: 15 % as the proposal not adopted, and the 15 %
  Isaak et al. cut, which is the source's own number. `research/access_gradients.md` and the tuning page's prior cite
  other 15 % figures.
- `scripts/0320-tune-run.R`'s comments on `START=register` ("the baselines register's proposed start") and the
  grayling and chinook sections' "proposed baseline": generic or other species, and history. Not edited.

#491's paragraph was rewritten with the pick from 13.49 % and its dated line folded into it.
