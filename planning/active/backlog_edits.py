"""The 2027-01-02 backlog pass (#580), as edits to planning/backlog.md.

python3 planning/active/backlog_edits.py <backlog file>

Edits the file in place. Each edit is a replacement on an anchor that must match exactly once. A second run refuses,
because its own first edit is already there. On any refusal nothing is written and the exit status is 1.
"""
import sys

DONE = "**Verified:** 2027-01-02 against 54 open issues"

EDITS = []


def after(name, anchor, text):
    EDITS.append((name, anchor, anchor + text))


def before(name, anchor, text):
    EDITS.append((name, anchor, text + anchor))


after("verified block", """(#573), and `research/run_archive.md` (#574) and `research/zotero_database.md` (#575) for age · the pass's own issue, #572 ·
moves 82 and 83; no closures
""", """
**Verified:** 2027-01-02 against 54 open issues · **Produced by:** a read of the three open issues the file did not place
(#573, #574, #575, filed by the last pass) and their comments (none); each premise checked against `origin/main` a7c1f747:
`research/large_rivers.md` holds 4,050 prose words against 3,000 and says cutthroat's 40 m³/s limit stands, which link's
`default` and `default_tuned` cleared in 0.129.0; `research/run_archive.md` calls the first archived run pending, and
`data/archive_index.csv` holds five tuning runs, the first archived 2026-10-30; `research/zotero_database.md` was first measured on
Zotero 10.0.7, and 10.0.11 is installed · the waits: move 44's is not met (#429 open), nor move 11's (the owner's word), nor move 65's: link
made its province-wide minimal and full builds on 2027-01-01, and its flow reload, its minimal build on wet's flow and #162
were all still to come when this was read (2027-01-02, 03:10 UTC), with fixes
to three small faults left for a later build; the database holding the published build still has no
`discharge.wet_load`, so the single #239 still waits · no move was claimed and no pull request open when the list was read ·
link's open work on the three subjects (none beyond its province-wide move; searched
`repo:NewGraphEnvironment/link is:open province-wide`, `reload` and `large rivers`) and cred's on Zotero (one issue, on how a
build names a file it skipped; searched `repo:NewGraphEnvironment/cred is:open zotero`) · the research-file check, which flagged
eight files, all carried: the three this pass places, `research/field_gradient.md` by #329, and the coho, grayling, steelhead
and westslope cutthroat `_tuned` files by #426 to #429; no new research issue · the pass's own issue, #580 · moves 84, 85 and
86; no closures
""")

# Anchored on the line below the table, which no tick changes.
before("move rows",
       "Tracks are separate efforts, not moves: baselines (#139",
       """| - [ ] 84 | #573 | 103: `research/large_rivers.md` consolidated, with cutthroat's limit as link holds it (1 issue) | open | AK | — | sonnet |
| - [ ] 85 | #574 | 104: `research/run_archive.md` re-verified (1 issue) | open | AL | — | sonnet |
| - [ ] 86 | #575 | 105: `research/zotero_database.md` re-verified (1 issue) | open | AM | — | sonnet |
""")

after("order rows",
      "| 102 | #568 | the published files read at their new address: #568 | 1 | — | likely | one address in eight files, with "
      "one bundle rebuild and one library edit; the old address keeps working |\n",
      """| 103 | #573 | `research/large_rivers.md` consolidated, with cutthroat's limit as link holds it: #573 | 1 | — | likely | over the length limit, and it says a limit stands that link has cleared |
| 104 | #574 | `research/run_archive.md` re-verified: #574 | 1 | — | likely | its status line is two months behind the index it describes |
| 105 | #575 | `research/zotero_database.md` re-verified: #575 | 1 | — | likely | every store build rests on it, and Zotero has been updated since it was measured |
""")

after("batch 46: the published builds' names",
      """cutthroat section until its guards agree with the new run. The whole section is read again then, guarded or not; #491's body
has what is known.
""", """
On 2027-01-01 link renamed the two November builds this repo reads, as its new ones began: the minimal one, run
`20261102_203300-60ab009d`, which the published tables are of, is now `fresh_default_minimal_20261102`, and the full one, run
`20261103_163715-269b585a`, is `fresh_default_20261103`. The plain names `fresh_default_minimal` and `fresh_default` hold link's new
builds. `0300`, `0310`, `0320` and `0330` take `SCHEMA=` and default to `fresh_default`, so a run on either November build has to
name the dated one. Some scripts cannot be pointed at one that way. Some of them write a plain name in their code
(`git grep -nE '<- "fresh_default|FROM fresh_default' -- data-raw 'scripts/*.R'`). And whatever
calls `knw_parent_read()` stops on either name, since the renamed parent table still names the minimal build by its old one.
`data-raw/minimal_network_check.R` with `STORED=TRUE` takes the names from the ledgers of the evidence it is given and checks no run,
so on the November evidence it would read link's new builds, with no error. The owner
has decided that link deletes the dated builds once its new ones have passed their checks and nothing here reads them. The published
tables are of the minimal one until this batch's promotion, so for that one it is not before then. The full one is read by several
of the scripts above, the stream-splits article's stage (`data-raw/cut_points_stage.R`) among them. link has also measured three small faults in how its new builds
cut and block streams (the largest, 52 km of bull trout stream read as blocked), whose fixes go into a later province-wide build: this
batch's plan reads link's move for where that stands before it builds the evidence.
""")

after("the new sections",
      "### Singles, tracks and closures, 2026-12-31\n\n- No single and no track member is added by this pass.\n",
      """
### 103. `research/large_rivers.md` consolidated, with cutthroat's limit as link holds it

- [ ] Carried by move 84, #573

#573 (filed 2026-12-31 from the research-file check): 4,050 prose words against the 3,000 limit, since #564 added cutthroat and
bull trout. Revise each statement in place, delete what a later finding replaced, and keep every number traceable to
`data/large_river_use.csv` or one of the two logs the header names.

One thing it says is out of date. link's `default` and `default_tuned` set no upper flow limit on westslope cutthroat rearing since
0.129.0 (2026-12-31), and the file treats 40 m³/s as standing in the answer's text and table, in "Where the limits come from" and in
"What we recommend", where the decision it leaves to link has been made. Its other limits need the same care: `default_tuned` cleared
chinook's 100, coho's 40 and steelhead's 60 m³/s in 0.120.0, while `default` still holds all three (read at 0.130.0). `default`
sizes streams by width, so there they draw nothing, but they do act in the two bundles that take `default`'s thresholds and size by flow
(`default_mad` and `default_minimal_mad`, the second the one #348 waits for). "What that says of the limit" reads as if cutthroat's still stood too.

Other places that state it change with the file: its row in the research README, the instructions file's line on
`data/large_river_use.csv`, and the words on the limit in `data-raw/large_river_use.R` (its header, the comment above its limits and the label
its log prints) and in the header of `data-raw/large_river_records.R`. The 40 in both scripts stays, since it is the edge the counts were made on,
and neither is rerun. The entry in `NEWS.md` is a released one and stays.

The move also corrects one passage of the instructions file that has nothing to do with rivers, since it is wrong now and the retune is not
soon: the one that gives the published minimal build and the full one by the schema names link has since renamed (batch 46 has the new ones).

link's review map quotes the file's finding for the Elk River (45 to 55 m³/s, four places, one of them the pond above Elko Dam), so
that stays as it is. The quotes are checked with
`ONLY=research QUOTED=research/large_rivers.md LOG=<scratch>.csv Rscript scripts/0280-literature-verify.R`, with a poppler other than 26.04.0, which stops on one of the PDFs the file quotes.

Three issue bodies say the same and are corrected with it: the last paragraph of #558, "An upper flow limit cannot be scored as the
tuning stands" in #491, and "Cutthroat and bull trout on the large rivers" in #301. The move is its own umbrella: one issue, no
umbrella filed. Members: #573.

**Touches:** `research/large_rivers.md`, `data-raw/large_river_use.R`, `data-raw/large_river_records.R`, `research/README.md`, `CLAUDE.md`

### 104. `research/run_archive.md` re-verified

- [ ] Carried by move 85, #574

#574 (filed 2026-12-31 from the research-file check): 2,528 prose words, verified 2026-10-30 with later additions. Its status line says
the first archived run is pending. `data/archive_index.csv` has 285 rows: 249 stored objects (five tuning runs,
their evidence and one retired search store), the first stored on 2026-10-30, and 36 promotion events (read 2027-01-02). Read each statement against `R/archive.R`,
`scripts/0336-archive.R`, `R/grade_receipt.R`, `R/evidence_receipt.R`, the declarations in
`inst/receipt/` and the index, and revise it in place. "What is kept, and where" lists runs and evidence only, and the index also holds the retired
search store. Its
sentence that the first receipts arrive with the next retune is out of date, since some published sets already have a `receipt.json`
beside their manifest. List the bucket for the sets that have one, and say what is still to come, with the date it was read.

The issue also asks about five ignored folders on one machine. None of them is archived, though
two kinds of file in them match archived copies, and what each folder is was read on 2027-01-02. `data/tune/candidate/20261102_173001` and `20261102_173002` are the bull trout rearing runs of
the test on four watershed groups that came before the province-wide minimal run, and
`data/fdis/derived_zz415_default` and `derived_zz415_minimal` the evidence they were scored on: no threshold rests on them, and
`research/minimal_network_tuning.md` holds what they found (each run's comparison is in the folder of the same name under `data/compare/candidate/`), but `data-raw/minimal_network_check.R` reads the two evidence folders by
default. `data/fdis/derived_window` is the input of `data-raw/chinook_window_tune.R`, made on the flow load wet no longer publishes, so once
the kept copy of that load is gone it cannot be made again. The file says of each what it is for and whether it is worth keeping. This move
deletes and uploads nothing: its pull request lists what could go or be archived, for the owner to decide.
The move is its own umbrella: one issue, no umbrella filed. Members: #574.

**Touches:** `research/run_archive.md`, `research/README.md`

### 105. `research/zotero_database.md` re-verified

- [ ] Carried by move 86, #575

#575 (filed 2026-12-31 from the research-file check): 1,224 prose words, verified 2026-10-31 with later readings to 2026-12-19. Zotero was
10.0.7 at the first measurement (2026-10-31), the later logs do not name their version, and 10.0.11 is installed now; cred is still 0.17.0, the version measured, and its latest (read 2027-01-02). Rerun
`data-raw/zotero_copy_check.R` with Zotero open, since its live reads are of a database in use, and keep its log,
with the file naming the Zotero version this time. Then read each statement
against that log, `scripts/0150-store.R`, `scripts/0270-habitat-collection-build.py`, `scripts/0280-literature-verify.R`, `R/zot_check_files.R` and
`R/literature_verify.R`. What the check does not reach is read by hand. Its log
does not show the live file's header bytes, which say the file is in WAL mode, and it does not open that file with a plain read-only connection. What the
file says of an attachment whose file has not arrived was read from Zotero's own sync code, so it is read again in the installed version, and
its counts of stored files are given as of a date. Three of those scripts act on that reading, so if it has changed, the change to the code is
filed as an issue of its own. The instructions file repeats the main findings, and its lines change only where a
reading does. The move is its own umbrella: one issue, no umbrella filed. Members: #575.

**Touches:** `research/zotero_database.md`, `research/README.md`, `CLAUDE.md`,
a new `scripts/logs/rag/20270102_zotero_copy_check.txt`

### Singles, tracks and closures, 2027-01-02

- No single and no track member is added by this pass.
""")

after("closed since the last pass",
      "- #139: closed 2026-12-31, the baselines track's umbrella, with every listed member done\n",
      """- #571: closed since the 2026-12-31 report, move 82's umbrella and its one member, done in PR #578
- #568: closed since the 2026-12-31 report, move 83's umbrella and its one member, done in PR #577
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
