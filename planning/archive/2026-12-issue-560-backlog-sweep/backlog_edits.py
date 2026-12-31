"""The 2026-12-30 backlog pass (#560), as edits to planning/backlog.md.

python3 planning/active/backlog_edits.py <backlog file>

Edits the file in place. Each edit is a replacement on an anchor that must match exactly once. A second run refuses,
because its own first edit is already there. On any refusal nothing is written and the exit status is 1.
"""
import sys

DONE = "**Verified:** 2026-12-30 against 57 open issues"

EDITS = []


def replace(name, old, new):
    EDITS.append((name, old, new))


def after(name, anchor, text):
    EDITS.append((name, anchor, anchor + text))


def before(name, anchor, text):
    EDITS.append((name, anchor, text + anchor))


after("verified block", """issue the next one places, `research/habitat_literature.md` for length and `research/modelled_discharge.md` for age · the
pass's own issue, #551 · moves 78 and 79; no closures
""", """
**Verified:** 2026-12-30 against 57 open issues · **Produced by:** a read of the four open issues the file did not place
(#553, #554, #557, #558) and their comments (one, a claim on #557); each premise checked against `origin/main` f94b6cc4 and
wet's release 0.17.3, and again at the go against dd0c98a6, after moves 78 and 79 merged:
`research/habitat_literature.md` holds 3,832 prose words against 3,000, seven in ten of them in the
chinook and bull trout baseline sections; `research/modelled_discharge.md` gives routed flow's error at the gauges as 24.2 %
where wet now has 23.1 %, and says no daily flow is published where wet publishes day-of-year means · #557 and #558 are their
tracks' members (habitat-map, access), so they join no batch · the waits: move 44's is not met (#429 open), nor move 65's
(link's move for the province-wide builds is still listed as waiting there, and #162 is open), nor move 11's (the owner's
word); the database holding the published build still has no `discharge.wet_load`, so the single #239 still waits · #541
and #547 closed between the report and the go, with moves 78 and 79 (PRs #561 and #562), and #557 during this pass's
review (PR #563) ·
link's open work on move 65's wait (its province-wide move and the flow reload before it; searched
`repo:NewGraphEnvironment/link is:open province-wide` and `reload`) and wet's on move 80's subject (routed flow on the
segments measured further down their river, and scenario flows, each with its move; searched `repo:NewGraphEnvironment/wet
is:open segment flow`) · the research-file check, which flagged seven files, all carried: `research/habitat_literature.md` by
#553, `research/modelled_discharge.md` by #554, `research/field_gradient.md` by #329, and the coho, grayling, steelhead and
westslope cutthroat `_tuned` files by #426 to #429; no new research issue · the pass's own issue, #560 · moves 80 and 81; no
closures
""")

# Anchored on the line below the table, which no tick changes: a move that merges before the go ticks its own row.
before("move rows",
       "Tracks are separate efforts, not moves: baselines (#139",
       """| - [ ] 80 | #554 | 99: `research/modelled_discharge.md` re-verified (1 issue) | open | AI | — | sonnet |
| - [ ] 81 | #553 | 100: `research/habitat_literature.md` consolidated (1 issue) | open | AD | 79 | sonnet |
""")

replace("baselines track",
        "bull trout rearing's baselines, and the seven sources it left unread are move 79)",
        "bull trout rearing's baselines; the seven sources it left unread were sought in move 79 (PR #562), which moved no "
        "baseline)")

replace("habitat-map track",
        "#549, what fish records show above those limits (`research/large_rivers.md`), waits on nothing; #303 waits on",
        "#549, what fish records show above those limits (`research/large_rivers.md`), done in PR #552; the Elk River joined "
        "the target groups on 2026-12-29, its grades in PR #556; #557, the articles' wording on what six groups show for "
        "westslope cutthroat rearing, done in PR #563; #303 waits on")

replace("access track",
        """#131 a member, after move 32 (its leave-one-out reads each visit's records through
`knw_bcfishobs_match()`, which move 32 may change; move 32's match by distance is for workbook records, and an FDIS
visit keeps its exact match by collection id) and after move 29, since its new settings key is a
row of `research/bayesian_alignment.md`'s settings table, which `data-raw/bayesian_alignment_check.R` holds to
`inst/method/settings.csv`)""",
        """#131 done in PR #559: the gate that lets in a visit above a lifted barrier on other surveys' records or confirmed
habitat, never its own records, off in every published path, with cutthroat rearing tuned behind it (`research/access_gate.md`); then #558, the gate for every
species, whose evidence needs a link build of 0.93.0 or later, as the builds move 65 waits for will be, and which asks whether it rides that
move's retune or follows it)""")

replace("order row 46",
        "the near-a-river tie-break, put again on `research/exception_evidence.md`'s numbers before the promotion | — | each "
        "is a full regrade",
        "the near-a-river tie-break, put again on `research/exception_evidence.md`'s numbers before the promotion; whether "
        "the access gate of #558 rides this retune, scored beside today's visits on one evidence build, or follows it | — | "
        "each is a full regrade")

after("order rows",
      "| 98 | #547 | seven more sources on bull trout rearing's limits: #547 | 1 | whether a channel width or flow limit a "
      "source gives moves a baseline value, asked once the sources are read | — | one read, one evidence run and one store "
      "update serve all seven |\n",
      """| 99 | #554 | `research/modelled_discharge.md` re-verified: #554 | 1 | — | likely | it describes a flow build wet has replaced, and gives figures wet has since revised |
| 100 | #553 | `research/habitat_literature.md` consolidated: #553 | 1 | — | likely | over the length limit, and longer since move 79 added to it |
""")

replace("batch 46's old load, decided",
        """Whether the load the published grades were made on (wet's of
2026-10-24, which wet no longer publishes) is kept whole or only as link's side copy of its annual pick is the owner's to decide on
link's issue, before its reload and before any load of this batch's.""",
        """The load the published grades were made on (wet's of
2026-10-24, which wet no longer publishes) is kept whole, renamed aside before link's reload, and deleted only on the owner's
word (decided 2026-12-28; the steps are in #348).""")

after("batch 46's access gate",
      "one of the 20,497 segments (read 2026-12-28; the distances to a river that pass one were not counted).\n",
      """
Two things #131 (PR #559, merged 2026-12-30) left for this batch. `knw_link_barrier_dnstr()` finds a barrier downstream by its
watershed code, so it misses the gradient barriers link's build holds with none, and today's populations keep a few empty
visits above one: 5 for bull trout rearing and 5 for chinook's, 4 for coho's, 3 for steelhead's. Its lookup gains the second
arm `knw_link_lifts()` has (the same line, no codes) before this batch's evidence build, with the function's first test. And
#558, on the access track, would tune every species on the visits link's access lets in: its first question is whether that
gate rides this retune, both populations scored on one evidence build (what the issue recommends), or follows it. Whichever of
the two is planned first puts it to the owner, before this batch's evidence build. If it rides, #558's code lands first, and this
move's state cell names #558 beside #162 until it has (a wait on an issue does nothing in the `waits on` cell, which takes move
numbers). #558 then lands code alone, with the gate off and every published number,
register and page as it was. Whatever needs the new build, or describes the published run, comes to this move. If it follows, #558 waits on this move's promotion.
The access track keeps the issue either way. The fix to the lookup also makes a sentence of `research/access_gate.md` false, the
one that says today's filter misses those barriers.

PR #563 (#557, merged 2026-12-30) reworded the outcomes and methodology articles and added a table to the methodology bundle from
the published run. This batch's promotion rebuilds that bundle, and the outcomes article's build then stops at its westslope
cutthroat section until its guards agree with the new run. The whole section is read again then, guarded or not; #491's body
has what is known.
""")

replace("batch 46's touches",
        "`scripts/0230-fdis-load.R`, `scripts/0240-fdis-evidence.R`, `data-raw/fdis_downstream_end_check.R`\n\n### 47. ",
        "`scripts/0230-fdis-load.R`, `scripts/0240-fdis-evidence.R`, `data-raw/fdis_downstream_end_check.R`,\n"
        "`R/link_barrier_dnstr.R`, a new `tests/testthat/test-link_barrier_dnstr.R`, `research/access_gate.md`,\n"
        "`data-raw/vignette_method.R`, `data-raw/access_gate_build.R`, `data-raw/access_gate_tune.R`\n\n### 47. ")

after("the new sections",
      "- Tracks: #301 (`track:habitat-map`) keeps #549, which PR #552 builds on the track's claimed branch.\n",
      """
### 99. `research/modelled_discharge.md` re-verified

- [ ] Carried by move 80, #554

#554 (filed 2026-12-28 from the research-file check): 2,327 prose words, last verified 2026-10-27, its older sections
2026-10-07. The file says which modelled flow to use, and its first section describes wet's flow build of 2026-10-19. wet has
published several since, the live one built 2026-12-27. Re-read each statement against wet's release and published files, and
link's bundles at its current release, and revise it in place. Read 2026-12-30 at wet 0.17.3, these no longer hold, among others: routed
flow's mean absolute error at the 290 gauges is 23.1 %, not 24.2 % (the default's 23.0 % and the balance's 27.6 % stand);
routed is the default on 3,219,925 segments and the balance on 1,312,918, not 3,154,131 and 1,378,712; the Nechako Reservoir
groups' outlets are placed; the table has an `area_source` column, and the balance's flow on 53,833 main-flow segments is taken
at the segment (#541); day-of-year means are published for both sources, though a mean day gives no dry year's 7-day minimum.
The months matter most to a reader choosing a flow, and most of that part has moved. The balance's monthly shares now come from
the five most similar gauges, not from a model of climate and snow, so the sentences on Buck Creek's flattened peak and on low
winters in the Liard are of the old method. Against the gauges the balance reads 8 % high in April and 6 % in May, and routed
flow 12 % low in March and April and 17 % high in July and August. link's `default_mad`, `default_minimal_mad` and
`default_tuned` read wet's flow while `default` still reads fwapg's table, so the last section's sentence that link reads
fwapg's is now true of some bundles only; whether fresh reads it is not checked.
The research README's row says link does not read wet's flow yet, and several of its bundles do. The table is reloaded before
the next retune (#348), so the file says which build each figure is on, never which one a database holds. The files that cite
it for the default's 23.0 %, for the segments with no flow and for fwapg's coverage stay right, so they are not edited; one
whose figure is found to have moved is. wet's open work on routed flow at the segment can move the routed figures again, and
the file says so. The move is its own umbrella: one issue, no umbrella filed. Members: #554.

**Touches:** `research/modelled_discharge.md`, `research/README.md`

### 100. `research/habitat_literature.md` consolidated

- [ ] Carried by move 81, #553

#553 (filed 2026-12-28 from the research-file check): 3,832 prose words against the 3,000 limit, now that move 79 (PR #562) has
added what its sources say, the merge this waited on. Seven in ten of them are the chinook and bull trout baseline
sections (1,249 and 1,436 words, read 2026-12-30), each a proposal followed by what a retune showed. Revise each statement in
place, delete what a later finding superseded, and keep each measurement's date and issues. Leave room under the limit, since
a later species' baseline review can add a section here. Other files name three headings, "Chinook's baselines", "Bull trout
rearing's baselines" and "Bull trout: what the literature does and does not give", so all three stay, and
`research/access_gradients.md` quotes the sentence that bull trout has no cited source in bcfishpass, so that stays too. Three
more files lean on what it says, and no test would see it go: `inst/method/baselines.csv` (chinook's 4 m spawning width stands
in for discharge, a screening device), `research/bt_spawning.md` (Bustard and Schell 2002, 1 to 4 %) and `research/ip_models.md`
(the status it gives bcfishpass's thresholds). The
evidence gate does not read this file's own text, so each sentence that is reworded is read against the evidence row it rests
on. The move is its own umbrella: one issue, no umbrella filed. Members: #553.

**Touches:** `research/habitat_literature.md`, `research/README.md`

### Singles, tracks and closures, 2026-12-30

- Tracks: #132 (`track:access`) keeps #558.
""")

after("closed since",
      "- #544: filed and closed since the 2026-12-27 report, done in PR #548 (baselines track)\n",
      """- #549: closed since the 2026-12-28 report, done in PR #552 (habitat-map track)
- #131: closed since the 2026-12-28 report, done in PR #559 (access track); its second piece is #558
- #541: closed since the 2026-12-28 report, move 78's umbrella and its one member, done in PR #561
- #547: closed since the 2026-12-28 report, move 79's umbrella and its one member, done in PR #562
- #557: filed and closed since the 2026-12-28 report, done in PR #563 (habitat-map track)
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
