"""The 2026-12-28 backlog pass (#551), as edits to planning/backlog.md.

python3 planning/active/backlog_edits.py <backlog file>

Edits the file in place. Each edit is a replacement on an anchor that must match exactly once. A second run refuses,
because its own first edit is already there. On any refusal nothing is written and the exit status is 1.
"""
import sys

DONE = "**Verified:** 2026-12-28 against 55 open issues"

EDITS = []


def replace(name, old, new):
    EDITS.append((name, old, new))


def after(name, anchor, text):
    EDITS.append((name, anchor, anchor + text))


after("verified block", """no new research issue · the pass's own issue,
#539 · moves 75, 76 and 77; no closures
""", """
**Verified:** 2026-12-28 against 55 open issues · **Produced by:** a read of the three open issues the file did not place
(#541, #547, #549) and their comments (one, on #541); each premise checked against `origin/main` ecf4d074 and wet's flow
build of 2026-12-27: the 20,497 segments whose default flow changed are as #541 counts them, 124 of the published evidence's
45,529 visits sit on one, and 24 of the upper Bulkley reach's 295 segments carry the changed balance flow, none of them by
default; `scripts/0326-review-grade.R` refuses a database whose flow load or walk is not the one the published curves were
graded on; the central Zotero library holds none of #547's seven sources · #549 is built in PR #552, on its track's
claimed branch, so it joins no batch · the waits: move 44's is not met (#429 open), nor move 65's (link's move for the province-wide
builds is still listed as waiting there, and #162 is open), nor move 11's (the owner's word); the database holding the
published build still has no `discharge.wet_load`, so the single #239 still waits · no move is claimed; PR #550 merged
after the report, and the one pull request open at the go (2026-12-28) is PR #552, the habitat-map track's, which of the new
moves' files edits only the research index · wet's open work on move 78's subject (routed
flow on the same segments, and whether the balance needs their own depth of runoff, each an issue with its move; searched `repo:NewGraphEnvironment/wet is:open segment flow`) and
link's on move 79's (one issue, the 15 % gradient #544 proposed; searched `repo:NewGraphEnvironment/link is:open bull trout
rearing gradient`) · the research-file check, which flagged seven files: five carried (`research/field_gradient.md` by #329, and
the coho, grayling, steelhead and westslope cutthroat `_tuned` files by #426 to #429) and two for which this pass files an
issue the next one places, `research/habitat_literature.md` for length and `research/modelled_discharge.md` for age · the
pass's own issue, #551 · moves 78 and 79; no closures
""")

after("move rows",
      "| - [x] 77 | #530 | 96: `research/fdis_export.md` consolidated again (1 issue) | done: "
      "https://github.com/NewGraphEnvironment/knowledge/pull/546 | Y | — | sonnet |\n",
      """| - [ ] 78 | #541 | 97: the low-flow flag on wet's new segment flow (1 issue) | open | AG | — | sonnet |
| - [ ] 79 | #547 | 98: seven more sources on bull trout rearing's limits (1 issue) | open | AD | — | opus |
""")

replace("baselines track",
        "#462 done in PR #469, link 0.107.0 named on the register's three `proposed` rows), speed",
        "#462 done in PR #469, link 0.107.0 named on the register's three `proposed` rows; #544 done in PR #548, bull trout "
        "rearing's baselines, and the seven sources it left unread are move 79), speed")

replace("gradient track's outside wait",
        "its windows and lidar wait on fresh#257)",
        "its windows, mouth reaches and lidar each wait on an open fresh issue of their own, which replaced fresh#257 on "
        "2026-12-22)")

after("order rows",
      "| 96 | #530 | `research/fdis_export.md` consolidated again: #530 | 1 | — | likely | over the length limit for the third "
      "time (#266, #431); folded before #322 and move 65 add to it |\n",
      """| 97 | #541 | the low-flow flag on wet's new segment flow: #541 | 1 | — | likely | the published run names a flow build wet has replaced; one rerun, and the database's reload stays with move 65 |
| 98 | #547 | seven more sources on bull trout rearing's limits: #547 | 1 | whether a channel width or flow limit a source gives moves a baseline value, asked once the sources are read | — | one read, one evidence run and one store update serve all seven |
""")

after("batch 46's reload",
      "`scripts/README.md`, `data-raw/fdis_downstream_end_check.R` and `CLAUDE.md`. Move 76 (#531) is best landed before "
      "this\nbatch's comparison and move 77 (#530) before its write-up, an order of preference and not a wait.\n",
      """
The flow reload this batch's evidence build needs settles #541's first task here (the 2026-12-28 pass). wet's build of
2026-12-27 gives the balance's flow at the segment on 53,800 main-flow segments, the default flow on 20,497 of them. link's own
move for the province-wide builds reloads the table before any of its builds reads wet, so this batch first checks what it
finds: the `area_source` column is there, the table's comment names the load link's builds read, and the comment holds no
`; subset`, since link's own script loads the annual pick alone and `0310` reads both sources. Where a check fails, it loads the
table whole, every month and source. wet's loader refuses to load over a table without that column, so the load the published
grades were made on, wet's of 2026-10-24 as the table's comment names it, is renamed aside, never dropped
(`fwa_v1_segment_monthly_20261024`): link counts the old flow against the new, and wet replaces its published parts in place, so it
cannot be fetched again. Where that load is already aside under that name, nothing is renamed, and a later load that fails a check
(link's annual pick alone) is dropped and replaced, since wet still publishes it. The copy (29 GB) is deleted only on the owner's
word. Where link's reload has already dropped the table and loaded it whole, as that issue's tasks say, every check passes and
nothing is renamed: the 2026-10-24 load then survives only as link's side copy of its annual pick. After a reload
`scripts/0326-review-grade.R` refuses that database and `scripts/0325-publish.R` refuses to publish the published grades, until a
promotion, or, where the old load was renamed aside, until it has its name back. #162's change to the walk stops `0326` run
from `main` in the same way. So #162 is the last of this move's waits to land: once link's builds are in, just before these runs.
The reload also writes `discharge.wet_load`, which the single #239 waits for. 124 of the published evidence's 45,529 visits sit on
one of the 20,497 segments (read 2026-12-28; the distances to a river that pass one were not counted).
""")

after("the new sections",
      "- No single and no track member is added by this pass. #322 (`track:gradient`) now follows move 77.\n",
      """
### 97. The low-flow flag on wet's new segment flow

- [ ] Carried by move 78, #541

#541 (filed 2026-12-27 from wet's side): since wet's flow build of 2026-12-27 the water balance's flow on a segment partway up
a river is the flow there, not at the outlet of a watershed polygon further down. `data-raw/segment_low_flow_flag.R` reads
that build from wet's published parts, so it needs no reload, and its run record names the build of 2026-12-05. Rerun it.
On 24 of the reach's 295 segments (7.66 km) the balance now takes the segment's own area, a fifth less on the four whose
area fell from 1,103 to 882 km². Measured 2026-12-28 against the tracked table, on the gauge's ratios: the balance as
published keeps every class, and scaled to the gauge two segments (0.887 km, about 32 km above the Morice) go from under the
need in a typical September to under it in a normal one. The readings
by basin size do the same: as published nothing moves, and scaled the same two segments do. Routed flow did not change, so its rows, and the gauge table, should come back byte-identical; a figure
that moves otherwise is reported with its cause. `research/segment_low_flow.md` gains the new km and loses what it says of the
balance's flow on those segments (its last paragraph under "Which segments take their area from the main-flow tree"), as do the
script's note on areas off the main-flow tree and the file's row in `research/README.md`; its header, which names the last run
and its builds, and the table's scaled balance row follow. Two things about those segments are still wet's open work, their routed
flow and whether the balance needs their own depth of runoff, and the file says so: either can move these figures again. The run needs HYDAT at the release the run record names (`HYDAT=`), an fwapg database, and wet
installed from GitHub: 0.17.1, whose changed gauge snap was tried on the 31 gauges and gives the tracked flags. #541's other two
tasks are settled outside this move: the count of visits is made (batch 46), and the reload is the retune's on the database it
runs on and link's own issue's on every other, so nothing else is rerun here. The chinook window-flow research
(`data/tune/flow_window/`, `research/chinook_window_flow.md`) and the one-off checks under `data-raw/` that read the flow stay on the
build they were measured on: no published table reads them (`0325`, `0330` and `knw_thresholds_table()` never read
`data/tune/flow_window/`). The move is its own umbrella: one issue, no umbrella filed. Members: #541.

**Touches:** `data-raw/segment_low_flow_flag.R`, `research/segment_low_flow.md`, `data/segment_low_flow_run.csv`,
`data/segment_low_flow_reach.csv`, `data/segment_low_flow_gauges.csv`, `research/README.md`,
a new `scripts/logs/flow_window/20261229_segment_low_flow_flag.txt`

### 98. Seven more sources on bull trout rearing's limits

- [ ] Carried by move 79, #547

#547 (filed 2026-12-28, left by #544): bull trout rearing's channel width and flow baselines are placeholders, because no
source read so far gives a limit. Seven more bear on them and on the 15 % gradient, and the central Zotero library holds none
(searched 2026-12-28 by author and title). Get each paper, or its publisher abstract where the paper cannot be had, read it for
a value or a fitted effect, and file through `scripts/0270` those that give one. Two are the originals behind evidence rows 98,
99 and 116, which quote a later review, so those rows are read against them; other rows that cite one of the seven through a
review are found by searching the table's `cited_source` column. A source that cannot be had either way gets no row, and
`research/habitat_literature.md` says it was not read. New rows are appended, never inserted, each is read
against its PDF, and `scripts/0280` runs over the table. Then the `habitat_modelling` store is updated, and, where a source joins
`species/bull_trout`, the `bull_trout` and `bull_trout_grayling` stores too, since that collection feeds all three. #544's pull request (PR #548) is the pattern for the files a row count or
a finding reaches. A cited row that changes stales the bull trout rearing page's pins, so the page is generated again.
The gradient's 15 % is with link as a proposal: a source that speaks against it is reported to the owner and there. Gate: a width or
flow limit that would move a baseline value is the owner's to decide, once the sources are read. No published rule moves. The retune
(move 65) starts from the `default` of the build it runs on, so a moved value reaches it only if link adopts it before its
province-wide `default` run: a reason to do this soon, and not a wait. The issue this pass files to shorten
`research/habitat_literature.md` comes after this move, which adds to that file. Two track issues share its files, and neither
order matters: #351 (`track:access`) also appends to the evidence table, so whichever merges second appends after the other's rows
and corrects the row numbers it cites; #464 (`track:tuning-pages`) rewrites every generated page, so the second generates them
again. The move is its own umbrella: one issue, no umbrella filed. Members: #547.

**Touches:** `data/habitat_modelling_additions.csv`, `data/bull_trout_additions.csv`, `data/literature_evidence.csv`,
`inst/method/baselines.csv`, `tests/testthat/test-baselines-register.R`, `research/habitat_literature.md`,
`research/habitat_weights.md`, `research/baseline_anchoring.md`, `research/flow_requirements.md`,
`research/thermal_requirements.md`, `research/tuning/bull_trout_rearing.md`, `research/tuning/blocks/bull_trout_rearing.yml`,
`research/README.md`, a new `scripts/logs/habitat/20261229_literature_verify.csv`,
a new `scripts/logs/rag/20261229_0270_habitat_modelling_547_live.log`

### Singles, tracks and closures, 2026-12-28

- Tracks: #301 (`track:habitat-map`) keeps #549, which PR #552 builds on the track's claimed branch.
""")

replace("single #228",
        "it reads the Province's observations through `knw_bcfishobs_match()`, which move 32 changes, so it\n  follows move 32\n",
        "it reads the Province's observations through `knw_bcfishobs_match()`, which move 32\n  changed (PR #389, merged), "
        "so it can start\n")

replace("single #186",
        "after move 29, since `research/bayesian_alignment.md` names it as still to run and its\n  result revises that file\n",
        "it can start, and its result revises `research/bayesian_alignment.md`, which\n  names it as still to run\n")

after("closed since",
      "- #527: closed since the 2026-12-25 report, move 74's umbrella and its one member, done in PR #534\n",
      """- #537: closed since the 2026-12-27 report, move 75's umbrella and its one member, done in PR #542
- #531: closed since the 2026-12-27 report, move 76's umbrella and its one member, done in PR #545
- #530: closed since the 2026-12-27 report, move 77's umbrella and its one member, done in PR #546
- #544: filed and closed since the 2026-12-27 report, done in PR #548 (baselines track)
""")


def main():
    if len(sys.argv) != 2:
        sys.exit("usage: backlog_edits.py <backlog file>")
    path = sys.argv[1]
    with open(path, encoding="utf-8") as f:
        text = f.read()
    if DONE in text:
        print("REFUSE: this pass's edits are already in " + path)
        return 1
    bad = 0
    for name, old, new in EDITS:
        n = text.count(old)
        if n != 1:
            print("REFUSE: the anchor of '%s' matches %d times, not once" % (name, n))
            bad = 1
            continue
        text = text.replace(old, new)
    if bad:
        return 1
    with open(path, "w", encoding="utf-8") as f:
        f.write(text)
    print("EDITED: %d edits in %s" % (len(EDITS), path))
    return 0


if __name__ == "__main__":
    sys.exit(main())
