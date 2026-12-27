"""The 2026-12-27 backlog pass (#539), as edits to planning/backlog.md.

python3 planning/active/backlog_edits.py <backlog file>

Edits the file in place. Each edit is a replacement on an anchor that must match exactly once. A second run refuses,
because its own first edit is already there. On any refusal nothing is written and the exit status is 1.
"""
import sys

DONE = "**Verified:** 2026-12-27 against 55 open issues"

EDITS = []


def replace(name, old, new):
    EDITS.append((name, old, new))


def after(name, anchor, text):
    EDITS.append((name, anchor, anchor + text))


after("verified block", """places · the pass's own issue, #528 · moves 73 and 74; #520 joins move 65; no closures
""", """
**Verified:** 2026-12-27 against 55 open issues · **Produced by:** a read of the three open issues the file did not place
(#530, #531, #537) and their comments (none); each premise checked against `origin/main` 6eabbd30: `data-raw/public_sweep.py
tree` exits 1 on three lines of `.gitleaks.toml`; `R/compare_rules.R` takes two of fresh's internals by name, and fresh
0.67.0 exports a function for each; the research-file check reads `research/fdis_export.md` at 3,472 words against 3,000 ·
#520, a member of move 65, was closed on the owner's word on 2026-12-26 as the last pass merged, so it leaves the batch ·
the waits: move 44's is not met (#429 open), nor move 65's (link's move for the province-wide builds waits on the
operator's word there, and #162 is open), nor move 11's (the owner's word); the database holding the published build
still has no `discharge.wet_load`, so the single #239 still waits · no move was claimed and no pull request open when the
list was read · fresh's open work on the new move's subject (one issue, which folds the internal into its export once this
repo stops calling it; searched `repo:NewGraphEnvironment/fresh is:open near river specs`) · the research-file check
flagged six files, all carried: `research/fdis_export.md` by #530, `research/field_gradient.md` by #329, and the coho,
grayling, steelhead and westslope cutthroat `_tuned` files by #426 to #429; no new research issue · the pass's own issue,
#539 · moves 75, 76 and 77; no closures
""")

replace("move 65's row",
        "46: the retune on link's current builds, with the exception and rainbow trout remainders and the coho pick "
        "report on link's wider range (5 issues; left unplaced at move 8's gate)",
        "46: the retune on link's current builds, with the exception and rainbow trout remainders (4 issues; left "
        "unplaced at move 8's gate)")

after("move rows",
      "| - [x] 74 | #527 | 93: the low-flow flag on wet's mended segment areas (1 issue) | done: "
      "https://github.com/NewGraphEnvironment/knowledge/pull/534 | AG | — | sonnet |\n",
      """| - [ ] 75 | #537 | 94: the public sweep's tree mode passes again (1 issue) | open | AB | — | sonnet |
| - [ ] 76 | #531 | 95: the comparison calls fresh's exported functions (1 issue) | open | AH | — | sonnet |
| - [ ] 77 | #530 | 96: `research/fdis_export.md` consolidated again (1 issue) | open | Y | — | sonnet |
""")

replace("gradient track's order",
        "move 52 folds the file again (#431) after move 43, and #322 adds to that fold after it;",
        "move 52 folded the file again (#431) after move 43, and move 77 folds it once more (#530), so #322 adds to that "
        "fold after it;")

replace("batch 46's order row",
        "#348, #349, #63, #148 (left unplaced at move 8's gate), #520 | 5 |",
        "#348, #349, #63, #148 (left unplaced at move 8's gate) | 4 |")

after("order rows",
      "| 93 | #527 | the low-flow flag on wet's mended segment areas: #527 | 1 | — | likely | the published run names a "
      "catchment tree wet has replaced; one rerun |\n",
      """| 94 | #537 | the public sweep's tree mode passes again: #537 | 1 | — | likely | the check fails on every branch, so a real hit in it goes unread |
| 95 | #531 | the comparison calls fresh's exported functions: #531 | 1 | — | likely | fresh keeps the internal only until this is done; best landed before the retune's comparison (move 65) |
| 96 | #530 | `research/fdis_export.md` consolidated again: #530 | 1 | — | likely | over the length limit for the third time (#266, #431); folded before #322 and move 65 add to it |
""")

replace("batch 46's closed member",
        """#520 (filed 2026-12-24, split from #506 in move 71) joins it at the 2026-12-25 pass: link 0.116.0 models coho in the Nazko
group, and `0310` takes each species' range from the installed link, so an evidence build made with that release or
a later one adds the Nazko's visits to the coho rearing population. None of them caught coho, and the scorer drops a group
without both outcomes before it deals the folds (`.tune_modelled()`), so the wider range alone moves neither the folds nor
the pick (measured 2026-12-25 on the published evidence: the same folds on all five seeds). Do not credit a move in the
pick to it. #520 closes with this move, or at #303's pick report (the habitat-map track) if that comes first, unless the
owner closes it sooner on that measurement. Moves 68 and 69, which this batch waited on, have merged.
Members add #520.
""",
        """The Nazko in link's coho range (#520, a member from the 2026-12-25 pass until the owner closed it on 2026-12-26):
link 0.116.0 models coho in the Nazko group, and `0310` takes each species' range from the installed link, so an evidence
build made with that release or a later one adds the Nazko's visits to the coho rearing population. None of them caught
coho, and the scorer drops a group without both outcomes before it deals the folds (`.tune_modelled()`), so the wider range
alone moves neither the folds nor the pick (measured 2026-12-25 on the published evidence: the same folds on all five
seeds). Do not credit a move in the pick to it. Moves 68 and 69, which this batch waited on, have merged.

#491's body holds the steps move 69 left for this batch: the evidence build on the corrected site table, its publication as
a later version of the FDIS tables, and, once it is the published build, the lines that say the published one predates
it. The Touches line gains the files those steps edit, `scripts/0325-publish.R` among them, whose constant names the
evidence version every threshold and grade row carries (the 2026-12-27 pass). The commands that give `HAULS=recorded` for
the published build go wrong at the same moment, three of them in error messages. `git grep -n 'HAULS=recorded'` finds them,
among others that stay true: on 2026-12-27 in `scripts/0230-fdis-load.R`, `scripts/0240-fdis-evidence.R`,
`scripts/README.md`, `data-raw/fdis_downstream_end_check.R` and `CLAUDE.md`. Move 76 (#531) is best landed before this
batch's comparison and move 77 (#530) before its write-up, an order of preference and not a wait.
""")

replace("batch 46's Touches",
        """`vignettes/tuning-stream-splits.Rmd`, `README.md`, `research/habitat_thresholds_tuned.md`,
`research/rainbow_rearing_tuned.md`
""",
        """`vignettes/tuning-stream-splits.Rmd`, `README.md`, `research/habitat_thresholds_tuned.md`,
`research/rainbow_rearing_tuned.md`, `scripts/0299-fdis-publish.R`, `inst/method/pipeline.csv`, `data/fdis_README.md`,
`research/fdis_export.md`, `scripts/0325-publish.R`, `inst/receipt/fdis.yaml`, `scripts/README.md`, `CLAUDE.md`,
`scripts/0230-fdis-load.R`, `scripts/0240-fdis-evidence.R`, `data-raw/fdis_downstream_end_check.R`
""")

replace("the last pass's fold and the new sections",
        """- Folded into open moves: #520 into batch 46 (move 65).
""",
        """- Folded into open moves: #520 into batch 46 (move 65); closed the next day, and out of the batch since.

### 94. The public sweep's tree mode passes again

- [ ] Carried by move 75, #537

#537 (filed 2026-12-26, found while move 73 merged): `python3 -I data-raw/public_sweep.py tree` exits 1 on `main` since PR #536, on three
lines of `.gitleaks.toml`, each the secret scanner's own pattern for a value to pass over. No secret is there. Add the file
to `ALLOWED` in the script, as a (file, text) pair. The text has to be the whole run of characters the script's `token()`
reads around the match, which is the same on all three lines (read 2026-12-27): the matched scheme alone would also pass a
real reference anywhere in that file. Proof: the mode exits 0 on the tree, and a made-up reference added to another line of
that file, at its own path in a scratch clone, still shows: the allowance is keyed on the path, so a copy under another
name would show it whatever the allowed text. The file is copied from a template shared by our repositories, so the plan checks that the
template's current copy holds the same run of characters. The move is its own umbrella: one issue, no umbrella filed.
Members: #537.

**Touches:** `data-raw/public_sweep.py`

### 95. The comparison calls fresh's exported functions

- [ ] Carried by move 76, #531

#531 (filed 2026-12-25 from fresh's side): `knw_compare_rules()` takes `.frs_near_river_specs()` from inside fresh by name,
and fresh keeps that internal only until this repo stops. Call `fresh::frs_near_river_specs()`, exported since 0.62.0 with
the same arguments, and raise the `fresh (>=)` floor in `DESCRIPTION` to 0.62.0. #531 also asks whether an export
fits the connectivity call in the same file. It does: in fresh 0.60.0 and later `.frs_run_connectivity()` only passes its
seven arguments to `fresh::frs_habitat_connect()` (read 2026-12-27 at 0.60.0, 0.62.0 and 0.67.0), so that call changes too,
with the help text, `CLAUDE.md` and `research/database_builds.md` where they name the internal. The frozen
`scripts/0298-ch-rule-compare.R` keeps its call, and `data-raw/walk_bank_check.R`'s internal has no export. Proof:
`data-raw/compare_fresh_check.R` gives the tracked km again (it took 0.1 minutes on 2026-12-20, on fresh 0.61.2, and needs a
database holding the published build), which covers the connectivity call and the `"cw"` pair. No group is on `"mad"` at the
link commit that check reads, so a test covers that pair: the two calls move into a small helper of this package, and the
test pins what it returns for each model (chinook's channel width 15 and discharge 3, each within 1,000 m), so a wrong
or swapped model fails. Its fixture is a copy of chinook's rules and of chinook's row of `parameters_habitat_thresholds.csv`
from link's `default` (link is no dependency of this package): the pair is in that row, and the rules inherit it. A pair
written on a rule reads the same under both models, so it would test nothing. The export only checks `models` and then calls the internal, so comparing the
two proves nothing. The test never names the internal, since fresh's open issue on the fold waits until this repo's
default branch stops taking it. Both proofs need fresh 0.62.0 or later: install it in a library of the move's own (`R_LIBS`), because fresh
0.67.0 breaks link 0.56.0 to 0.115.0, and a shared library can hold one of those. Once the move merges, the function stops
on any library whose fresh is older than 0.62.0, and as fresh is in `Suggests` and the function checks only that it is
installed, the raised floor does not say why. So the function checks the version too, and the move's report says what a
shared library then needs: fresh 0.62.0 to 0.66.0, which still hold the internal those link releases take, or 0.67.0 with
link 0.115.1 or later. `research/database_builds.md` is 40
words under its length limit, so its sentence is reworded, not added to, and its version goes or changes with the name:
it credits fresh 0.42.0, and `frs_habitat_connect()` is exported only from 0.59.0. #101 (parked, on the speed track) also edits
`R/compare_rules.R`: whichever merges second brings `main` in. Best landed before move 65's comparison, an order of
preference and not a wait. The move is its own umbrella: one issue, no umbrella filed. Members: #531.

**Touches:** `R/compare_rules.R`, `man/knw_compare_rules.Rd`, `tests/testthat/test-compare_rules.R`, `DESCRIPTION`,
`CLAUDE.md`, `research/database_builds.md`, a new `scripts/logs/habitat/20261227_compare_fresh_check.txt`

### 96. `research/fdis_export.md` consolidated again

- [ ] Carried by move 77, #530

#530 (filed by the 2026-12-25 pass): the file holds 3,472 prose words against the 3,000 limit, the third time it has needed
folding (#266, then #431 on 2026-12-18). Revise each statement in place, delete what a later finding superseded, and keep each
measurement's date and issues. The longest sections are the comparison with modelled width and gradient, the placement, the
submission workbooks and the hauls entered once per species. It is folded now, before the two issues that still add to it:
#322 follows #320 on the gradient track, and move 65 waits on link's builds, and neither has started. So the fold leaves
room under the limit for both, and no section moves to another file. "Placement" and "The site span" are cited by
heading from `CLAUDE.md`, `scripts/0230-fdis-load.R`, `research/discharge_resolution.md` and
`research/habitat_thresholds_tuned.md`, so both headings stay. The sentence that says the published build predates the
haul and code corrections stays until move 65 publishes the new one. The move is its own
umbrella: one issue, no umbrella filed. Members: #530.

**Touches:** `research/fdis_export.md`, `research/README.md`

### Singles, tracks and closures, 2026-12-27

- No single and no track member is added by this pass. #322 (`track:gradient`) now follows move 77.
""")

after("closed list",
      "- #509: closed since the 2026-12-24 report, move 72's umbrella and its one member, done in PR #524\n",
      """- #520: closed 2026-12-26 on the owner's word, as not planned: its premise was measured and does not hold, since the wider coho
  range alone moves neither the folds nor the pick; the next evidence build still reports the coho rearing pick (move 65)
- #302: closed since the 2026-12-25 report, done in PR #538 (habitat-map track)
- #482, #521: closed since the 2026-12-25 report, done in PR #535 (move 73)
- #529: closed since the 2026-12-25 report, move 73's umbrella, done in PR #535
- #527: closed since the 2026-12-25 report, move 74's umbrella and its one member, done in PR #534
""")


def main():
    if len(sys.argv) != 2:
        sys.exit("usage: backlog_edits.py <backlog file>")
    path = sys.argv[1]
    with open(path, encoding="utf-8", newline="") as f:
        text = f.read()
    if DONE in text:
        print("REFUSE: these edits are already in", path)
        return 1
    for name, old, new in EDITS:
        n = text.count(old)
        if n != 1:
            print(f"REFUSE: the anchor of '{name}' matches {n} times, not once; nothing written")
            return 1
        text = text.replace(old, new)
    with open(path, "w", encoding="utf-8", newline="") as f:
        f.write(text)
    print(f"EDITED: {len(EDITS)} edits in {path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
