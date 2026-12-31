"""The 2026-12-31 backlog pass (#572), as edits to planning/backlog.md.

python3 planning/active/backlog_edits.py <backlog file>

Edits the file in place. Each edit is a replacement on an anchor that must match exactly once. A second run refuses,
because its own first edit is already there. On any refusal nothing is written and the exit status is 1.
"""
import sys

DONE = "**Verified:** 2026-12-31 against 53 open issues"

EDITS = []


def replace(name, old, new):
    EDITS.append((name, old, new))


def after(name, anchor, text):
    EDITS.append((name, anchor, anchor + text))


def before(name, anchor, text):
    EDITS.append((name, anchor, text + anchor))


after("verified block", """westslope cutthroat `_tuned` files by #426 to #429; no new research issue · the pass's own issue, #560 · moves 80 and 81; no
closures
""", """
**Verified:** 2026-12-31 against 53 open issues · **Produced by:** a read of the two open issues the file did not place
(#568, #571) and their comments (none); each premise checked against `origin/main` ac6e2fe6: link's `default` holds bull trout
rearing to 13.49 % from 0.128.0 and held 10.49 % at 0.127.0, while the baselines register still proposes 15 %; six public files
of the `fresh-bc` bucket came back with the same bytes and ETags at the new address, and two private ones were refused at both ·
the waits: move 44's is not met (#429 open), nor move 65's (link's move for the province-wide builds was claimed there on
2026-12-31, its last prerequisite merged the same day, and the builds had not been made when this was read; #162 is open), nor
move 11's (the owner's word); the database holding the published build still has no `discharge.wet_load`, so the single #239 still waits · no move was
claimed and no pull request open when the list was read ·
link's open work on the two subjects (its province-wide move, and nothing beyond it on bull trout's gradient; searched
`repo:NewGraphEnvironment/link is:open province-wide` and `bull trout gradient`) · the research-file check, which flagged eight
files: five carried (`research/field_gradient.md` by #329, and the coho, grayling, steelhead and westslope cutthroat `_tuned`
files by #426 to #429) and three for which this pass filed an issue the next one places, `research/large_rivers.md` for length
(#573), and `research/run_archive.md` (#574) and `research/zotero_database.md` (#575) for age · the pass's own issue, #572 ·
moves 82 and 83; no closures
""")

# Anchored on the line below the table, which no tick changes.
before("move rows",
       "Tracks are separate efforts, not moves: baselines (#139",
       """| - [ ] 82 | #571 | 101: bull trout rearing's gradient as link adopted it (1 issue) | open | AD | — | sonnet |
| - [ ] 83 | #568 | 102: the published files read at their new address (1 issue) | open | AJ | — | sonnet |
""")

replace("baselines track",
        "were sought in move 79 (PR #562), which moved no baseline)",
        "were sought in move 79 (PR #562), which moved no baseline; #139 closed 2026-12-31, and what link then adopted for bull "
        "trout's gradient is move 82)")

replace("habitat-map track",
        "for westslope cutthroat rearing, done in PR #563; #303 waits on",
        "for westslope cutthroat rearing, done in PR #563; #564, where young cutthroat and bull trout are caught on the map's "
        "large rivers, done in PR #566; #303 waits on")

after("order rows",
      "| 100 | #553 | `research/habitat_literature.md` consolidated: #553 | 1 | — | likely | over the length limit, and "
      "longer since move 79 added to it |\n",
      """| 101 | #571 | bull trout rearing's gradient as link adopted it: #571 | 1 | which label the register gives a value that rests on field judgement: one of its own (recommended), or one of today's three | — | the register, and #491's instructions for the retune, still name 15 %; best done before the retune (move 65) |
| 102 | #568 | the published files read at their new address: #568 | 1 | — | likely | one address in eight files, with one bundle rebuild and one library edit; the old address keeps working |
""")

after("the new sections",
      "### Singles, tracks and closures, 2026-12-30\n\n- Tracks: #132 (`track:access`) keeps #558.\n",
      """
### 101. Bull trout rearing's gradient as link adopted it

- [ ] Carried by move 82, #571

#571 (filed 2026-12-31): the baselines register proposes 15 % as bull trout rearing's steepest gradient, and link's `default` has
held 13.49 % since 0.128.0. That value rests on professional judgement from field experience with bull trout in British Columbia,
taken with link's held-out check against fish records. The register's row takes 0.1349 at 0.128.0, with that basis in its note; the
literature rows it cites stay, since they read both ways. With a version named, the register's test holds the row to link's
`default` at that tag, which a `proposed` row skips.

Gate: the register labels each starting value by what it rests on: a source (`grounded`), another model (`borrowed`), or nothing better
known (`placeholder`). This one rests on field judgement, which is none of them. (a) Recommended: a fourth label for judgement, so a
reader sees it is neither a source's number nor a stopgap. (b) `placeholder`, with the basis in the note: readers will take it for a stopgap.
(c) `grounded`: readers will take it that a source gives 13.49 %, and none does. If not answered: (a). No answer changes a map, a pick or
the retune; (a) adds the label to the check in `R/baselines_register.R` and its test, which refuse a word they do not know.

Then the text that says 15 % is proposed: `research/habitat_literature.md` ("Bull trout rearing's baselines"),
`research/baseline_anchoring.md` ("Bull trout rearing: a steeper start"), their two rows in the research README, and two
sentences in the bull trout rearing page's block: what the register proposes, and what the tuning would pick from it, with the numbers as
placeholders, since a block types no digit. The page is generated again from it (its table prints the row).
`research/habitat_literature.md` has about 150 words of room under its limit, so it is revised in place. The history stays: what was
proposed, when, and what was adopted instead. The tuning's grid already holds a 13.49 % step, so
`KEY=BT_rear Rscript data-raw/baseline_repick.R` gives the pick from the new start with no database and no retune. Tried 2026-12-31 on a
copy of the register, the start picks MAD ≥ 0.35 m³/s and 13.49 % on the published network, 56.5 behind the best (SE 75.5), and the
same rule on #92's tables, 69.3 behind (SE 73.7). From 10.49 % the published network's pick has the same flow and is 65.3 behind; from 15 % it was
MAD ≥ 0.15 m³/s, 30.6 behind. No published rule moves: `default_tuned` keeps the fitted 10.49 %, and the pick is made again
at the retune. #491's body has a paragraph on this start, written for 15 %, with a dated line under it that names the adopted value; this move
rewrites the paragraph with the new pick. The retune reads its start from link's `default` and never from the register, so it need not wait for this move. #464 (`track:tuning-pages`) rewrites every generated page, so whichever of the two merges second generates this one again.
The move is its own umbrella: one issue, no umbrella filed. Members: #571.

**Touches:** `inst/method/baselines.csv`, `R/baselines_register.R`, `tests/testthat/test-baselines-register.R`,
`research/habitat_literature.md`, `research/baseline_anchoring.md`, `research/tuning/blocks/bull_trout_rearing.yml`,
`research/tuning/bull_trout_rearing.md`, `research/README.md`, `CLAUDE.md`,
a new `scripts/logs/habitat/20270101_baseline_repick-BT_rear.csv`, a new `scripts/logs/habitat/20270101_baseline_repick-BT_rear.txt`

### 102. The published files read at their new address

- [ ] Carried by move 83, #568

#568 (filed 2026-12-30): the public files of the `fresh-bc` bucket are also served at `https://fresh-bc.data.a11s.one/`, same
paths, same bytes. Point this repo's readers and links there: the base address in `data-raw/nuseds_dates_read.R`, the input headers of
`data-raw/nuseds_dates_check.R` and `data-raw/timing_nuseds.R`, and the links in `README.md`, `inst/NOTICE.md`,
`data/fdis_README.md` and `data-raw/vignette_method.R`. `s3://` paths stay, since the scripts that use them read and write the bucket itself,
and so do the records of past runs. Two places the issue does not name carry the old address too. The methodology article's
flow figure is drawn into `inst/vignette-data/method.rds`, so its link moves only when that bundle is built again: on a
machine whose `data/fdis` holds the six files the bundle pins (`0336 PULL=TRUE` restores them), with a database, and with
every element but the figure and the build stamp identical to today's. And three bibliographies cite the extract at another form of
the old address, `fresh-bc.s3.amazonaws.com`: they are written from the group library, so that item's URL is changed there first, then
`data-raw/vignette_bib.R` runs once Zotero has synced. That script writes all six of the articles' bibliographies: keep the three changed addresses and
report any other change. The library item is shared, so a report that cites the extract prints the new address when it next rebuilds its references. `data-raw/review_grade_check.R` keeps its check that S3 refuses a private file and
gains the same check of the new address, which refused that file on 2026-12-31. `data/fdis_README.md` is the source of the
published provenance note, whose copy in the bucket already differs from it (read 2026-12-31); `0299` uploads it with its tables, so the
note goes up with the next publication (move 65), not here. The old address stays in the provenance lines of three tuning pages and in
the bundle's record of its flow load, since they quote what the run read. Proof: the NuSEDS reader, run at both addresses, prints the same sha256
for the records file (one run alone checks that file only against the manifest from the same address), and each changed link
answers with the ETag the old address gives. The move is its own umbrella: one issue, no umbrella filed. Members: #568.

**Touches:** `data-raw/nuseds_dates_read.R`, `data-raw/nuseds_dates_check.R`, `data-raw/timing_nuseds.R`,
`data-raw/vignette_method.R`, `data-raw/review_grade_check.R`, `inst/vignette-data/method.rds`, `README.md`, `inst/NOTICE.md`,
`data/fdis_README.md`, `vignettes/tuning-chinook-rearing.bib`, `vignettes/tuning-method.bib`, `vignettes/tuning-stream-splits.bib`

### Singles, tracks and closures, 2026-12-31

- No single and no track member is added by this pass.
""")

after("closed since the last pass",
      "- #557: filed and closed since the 2026-12-28 report, done in PR #563 (habitat-map track)\n",
      """- #553: closed since the 2026-12-30 report, move 81's umbrella and its one member, done in PR #569
- #554: closed since the 2026-12-30 report, move 80's umbrella and its one member, done in PR #570
- #564: filed and closed since the 2026-12-30 report, done in PR #566 (habitat-map track)
- #139: closed 2026-12-31, the baselines track's umbrella, with every listed member done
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
