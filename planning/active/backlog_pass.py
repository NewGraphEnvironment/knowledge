"""Apply the 2026-12-25 backlog pass (#528) to planning/backlog.md.

Usage: python3 planning/active/backlog_pass.py <in> <out> <move 73's umbrella number>
Each edit must match exactly once, or nothing is written. Move 74 is #527, its own umbrella.
"""
import re
import sys

src, dst, umb = sys.argv[1], sys.argv[2], sys.argv[3]
if not re.fullmatch(r"[0-9]+", umb):
    sys.exit(f"REFUSE: umbrella {umb!r} is not a number")
t = open(src, encoding="utf-8").read()


def rep(old, new):
    global t
    n = t.count(old)
    if n != 1:
        sys.exit(f"REFUSE: {n} matches for: {old[:80]!r}")
    t = t.replace(old, new)


def row(pattern, new):
    """Replace the one table row the pattern matches; new is a function of the row."""
    global t
    m = re.findall(pattern, t, re.M)
    if len(m) != 1:
        sys.exit(f"REFUSE: {len(m)} rows match {pattern!r}")
    out = new(m[0])
    if out == m[0]:
        sys.exit(f"REFUSE: nothing changed in the row {pattern!r}")
    t = t.replace(m[0], out)


rep("\nHow to use this file:", """
**Verified:** 2026-12-25 against 57 open issues · **Produced by:** a read of the four open issues the file did not place
(#482, #520, #521, #527) and their comments (none); each premise checked against `origin/main` e0c57f43: the listing
script `data-raw/zotero_duplicate_groups.py`, rerun, gives 83 groups of 178 records, the 16 a search store reads all
settled and 67 with no verdict, as #521 counts; `data/segment_low_flow_run.csv` still names wet's catchment tree of
2026-12-04, and wet's manifest now reads 2026-12-25; wet 0.15.0 and link 0.116.0, both released 2026-12-25, carry what #527
and #520 wait on from them · #482, left open by move 67's pull request for the 13 groups it did not merge, read ask by
ask: one record per work is not reached, so it is placed and not closed · the waits: move 44's is not met (#429 open), nor
move 65's (link's move for the province-wide builds is still listed as waiting there, and #162 is open; its two moves, 68
and 69, have merged), nor move 11's (the owner's word); the database holding the published build still has no
`discharge.wet_load`, so the single #239 still waits · no move is claimed and no pull request is open · wet's open work on
the new move's subject (one issue and its move, giving the flow tables the same mended area; searched
`repo:NewGraphEnvironment/wet is:open flow tables`) · the research-file check, which flagged six files: five carried
(`research/field_gradient.md` by #329, and the coho, grayling, steelhead and westslope cutthroat `_tuned` files by #426 to
#429) and `research/fdis_export.md`, over the length limit again, for which this pass files an issue the next one
places · the pass's own issue, #528 · moves 73 and 74; #520 joins move 65; no closures

How to use this file:""")

row(r"^\| - \[[ x]\] 72 \| #509 \|.*$", lambda r: r + f"""
| - [ ] 73 | #{umb} | 92: the duplicate central Zotero records no search store reads, and what is left of the ones a store does (2 issues) | open | W | — | opus |
| - [ ] 74 | #527 | 93: the low-flow flag on wet's mended segment areas (1 issue) | open | AG | — | sonnet |""")
row(r"^\| - \[ \] 65 \| #491 \|.*$", lambda r: r.replace(
    "with the exception and rainbow trout remainders (4 issues;",
    "with the exception and rainbow trout remainders and the coho pick report on link's wider range (5 issues;"))

row(r"^\| 46 \| #491 \|.*$", lambda r: r.replace(
    "#348, #349, #63, #148 (left unplaced at move 8's gate) | 4 |",
    "#348, #349, #63, #148 (left unplaced at move 8's gate), #520 | 5 |"))
row(r"^\| 91 \| #509 \|.*$", lambda r: r + f"""
| 92 | #{umb} | duplicate central Zotero records no store reads, and the groups move 67 left: #521, #482 | 2 | whether #482 closes once the four groups this repository can settle are settled, the other nine left recorded in `data/zotero_duplicate_groups.csv` (recommended), or stays open for them; whether the live library writes and any store push run unattended, as batch 86's did by the owner's answer | — | one search of our repositories for the keys, one read of the groups and one triage rerun serve both |
| 93 | #527 | the low-flow flag on wet's mended segment areas: #527 | 1 | — | likely | the published run names a catchment tree wet has replaced; one rerun |""")

rep("Members: #348, #349, #63, #148.\n", """Members: #348, #349, #63, #148.

#520 (filed 2026-12-24, split from #506 in move 71) joins it at the 2026-12-25 pass: link 0.116.0 models coho in the Nazko
group, and `0310` takes each species' range from the installed link, so an evidence build made with that release or
a later one adds the Nazko's visits to the coho rearing population. None of them caught coho, and the scorer drops a group
without both outcomes before it deals the folds (`.tune_modelled()`), so the wider range alone moves neither the folds nor
the pick (measured 2026-12-25 on the published evidence: the same folds on all five seeds). Do not credit a move in the
pick to it. #520 closes with this move, or at #303's pick report (the habitat-map track) if that comes first, unless the
owner closes it sooner on that measurement. Moves 68 and 69, which this batch waited on, have merged.
Members add #520.
""")

rep("\n\n## Singles\n", f"""

### 92. Duplicate central Zotero records no search store reads

- [ ] Carried by move 73, #{umb}

#521 (filed 2026-12-24, split from #482 in move 67): of the groups of central records that look like one work, 67, holding
141 records, are read by no search store and have no verdict. Search the organisation's repositories for their citation
keys, read each group file against file, write its verdict in `data/zotero_duplicate_groups.csv`, merge what is one work
through `0275`'s rows, point the triage's rows at the kept records and rerun it, and widen the listing script from the
groups a store reads to every group. By move 67's rules a group stays as it is where our documents cite both copies or the
records carry different EcoCat report ids. 18 of the 67 hold no PDF on any record. `0275`'s `merge-items`
refuses those, and its `patch` rows merge them (`scripts/README.md`), as move 67 did for three groups; `patch` rows check nothing, so
read first what only the copy to go holds, a saved web page or a note. 11 of the 67 hold a record with a note, which
`merge-items` leaves behind unless the row names it (read in the script, so dry-run it first). #482 (left open by move 67's pull request, PR #522): its own tasks are done, but 13 of the
39 groups a store reads were left with more than one record, ten because our documents cite more than one copy, two for
different report ids and one because the copy to go holds a note. Three records in the ten are cited by no document:
#521 merges `GGQI5PI7` and `JQ79N33U`, and `TV74532E`, whose group holds no stored PDF, by `patch` rows. Four of the 13 can be settled here: in three, one copy is cited only by this repository
(`PJKEP8P6`, `DSV49VIG` and `87KUWYF3`; code search of 2026-12-25, default branches only), so citing the other copy's key
frees it, and `8YL29334;ZBQX4NDZ` is held only by its note. The other nine stay for the reasons in the verdict table. The 67 touch no store, but #521's side items can:
`5F63ZQUX` and `3H7AW369` are both in `fraser`, and a merge that hands a file to a record a store reads changes that
store, so the plan says which stores it updates and pushes, with the key map and corpus tags where that is `fraser`. If
the 67 are more than one pull request's work, the plan carries the first piece and files the rest. Gate: whether #482 closes once
those four are settled, the other nine left recorded in the verdict table (recommended), or stays open for them, when the
plan writes what it waits on so the next pass can make it a single; whether the live writes and any push run unattended, as
batch 86's did by the owner's answer (decision 3 of #511). Members: #521, #482.

**Touches:** `data/zotero_duplicate_groups.csv`, `data-raw/zotero_duplicate_groups.py`,
`data/zotero_attachment_verdicts.csv`, `data/zotero_library_triage.csv`, `data/zotero_library_merges.csv`,
`data/zotero_key_map.csv`, `data/corpus_tags.csv`,
`research/zotero_libraries.md`, `research/README.md`, `scripts/README.md`, `CLAUDE.md`, and, where the three
keys are changed, `data/literature_evidence.csv`, `data/coho_members.csv`, `data/bull_trout_members.csv`,
`data/temperature_members.csv`, `research/kokanee_sockeye.md`, `research/coho_rearing.md`, `research/coho_smolts.md`,
`research/coho_overwintering.md`, `vignettes/planning-method.Rmd`, `vignettes/planning-method.bib`

### 93. The low-flow flag on wet's mended segment areas

- [ ] Carried by move 74, #527

#527 (filed 2026-12-25 from wet's side): wet rebuilt its catchment tree on 2026-12-25, so a segment partway up a river now
carries its own upstream area, and `area_source` says which area a row holds. On the upper Bulkley's line five segments
move from 1,103 km² to 1,056 (one) or 882 (four). `data-raw/segment_low_flow_flag.R` sets each segment's size class from
that area and records the digest of the part it read, so its run record names a tree wet has replaced. Rerun it on wet 0.15.0
or later, say in `research/segment_low_flow.md` which segments change size class, and rewrite that file's section on the
segments that carried a point further down the river, and the script's own block and note on them, since the area half is
mended; the script's version guard rises to 0.15.0, and the lines on it in `scripts/README.md`, `research/README.md` and
`inst/NOTICE.md` follow. Move 73 also edits the first two: whichever merges second brings `main` in. The last run worked the size readings again at the main-flow tree's areas and 0 km changed outcome, so the reach table's km by
class are expected to stand; a figure that moves is reported with its cause. The water balance's flow on those segments still rests on the old
area until wet mends its flow tables, open work there, so this run does not wait for it and the research file says so. The
gauge table reads no segment area and should come back byte-identical. It needs wet 0.15.0 installed from GitHub, the HYDAT release the run record
names (through `HYDAT=`) and an fwapg database. The move is its own umbrella: one issue, no umbrella filed. Members: #527.

**Touches:** `data-raw/segment_low_flow_flag.R`, `research/segment_low_flow.md`, `data/segment_low_flow_run.csv`,
`data/segment_low_flow_reach.csv`, `data/segment_low_flow_gauges.csv`,
`scripts/README.md`, `research/README.md`, `inst/NOTICE.md`,
a new `scripts/logs/flow_window/20261226_segment_low_flow_flag.txt`

### Singles, tracks and closures, 2026-12-25

- Folded into open moves: #520 into batch 46 (move 65).

## Singles
""")

t = t.rstrip("\n") + """
- #219: closed since the 2026-12-24 report, done in PR #514 (habitat-map track)
- #486, #487, #492, #493, #498: closed since the 2026-12-24 report, done in PR #517 (move 66)
- #510: closed since the 2026-12-24 report, move 66's umbrella, done in PR #517
- #477, #483, #484, #495: closed since the 2026-12-24 report, done in PR #522 (move 67)
- #511: closed since the 2026-12-24 report, move 67's umbrella, done in PR #522
- #277, #499: closed since the 2026-12-24 report, done in PR #525 (move 69)
- #512: closed since the 2026-12-24 report, move 69's umbrella, done in PR #525
- #500: closed since the 2026-12-24 report, move 70's umbrella and its one member, done in PR #516
- #506: closed since the 2026-12-24 report, move 71's umbrella and its one member, done in PR #523
- #509: closed since the 2026-12-24 report, move 72's umbrella and its one member, done in PR #524
"""
open(dst, "w", encoding="utf-8").write(t)
print("WROTE", dst)
