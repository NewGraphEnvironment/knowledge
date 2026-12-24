"""Apply the 2026-12-24 backlog pass (#515) to planning/backlog.md.

Usage: python3 planning/active/backlog_pass.py planning/backlog.md <out>
Each edit must match exactly once, or nothing is written. No umbrella is filed: move 72 is #509, its own umbrella.
"""
import re
import sys

src, dst = sys.argv[1], sys.argv[2]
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
    t = t.replace(m[0], new(m[0]))


rep("\nHow to use this file:", """
**Verified:** 2026-12-24 against 73 open issues · **Produced by:** a read of the one open issue the file did not place
(#509) and its comments (none); its premise checked against `origin/main` 2c213089
(`data-raw/segment_low_flow_flag.R` holds the repo's only five calls into wet's internals) and against wet 0.14.0,
released 2026-12-23, which has the three replacements it names; the two published manifests that script reads, unchanged
since its last run (built 2026-12-04 and 2026-12-05); the database holding the published build, which still has no
`discharge.wet_load`, so the single #239 still waits · the waits: move 69's is met (`knowledge/fdis/v3` uploaded
2026-12-23, its manifest answering without credentials), so it opens; move 44's is not (#429 open), nor move 65's
(link's move for the province-wide builds is still listed as waiting there, and #162 is open), nor move 11's (the
owner's word) · the five moves claimed since the last pass (66, 67, 68, 70 and 71), none of whose branches changes
#509's files; move 68 merged between the report and this file, so 72 of the 73 are still open · wet's open work on the new move's subject (two issues, both named in #509, on the area and flow
of the segments it lists; searched `repo:NewGraphEnvironment/wet is:open catalog` and `segment_traits`) · the research-file check, which
flagged two files, both carried: `research/field_gradient.md` by #329 and `research/grayling_rearing_tuned.md` by #427
(the tuning-pages track); no new research issue · the pass's own issue, #515 · move 72; no closures

How to use this file:""")

row(r"^\| - \[ \] 69 \| #512 \|.*$", lambda r: re.sub(
    r"\| \*\*waiting\*\* on [^|]* \|", "| open: `knowledge/fdis/v3`, which it waited on, uploaded 2026-12-23 |", r))
if "| open: `knowledge/fdis/v3`, which it waited on" not in t:
    sys.exit("REFUSE: move 69's state cell was not the waiting one")
row(r"^\| - \[[ x]\] 71 \| #506 \|.*$", lambda r: r + """
| - [ ] 72 | #509 | 91: the low-flow script on wet's exported catalogue functions (1 issue) | open | AG | — | sonnet |""")

row(r"^\| 90 \| #506 \|.*$", lambda r: r + """
| 91 | #509 | the low-flow script on wet's exported catalogue functions: #509 | 1 | — | likely | the repo's only calls into wet's internals; provable while the published trees are the ones its last run read |""")

rep("""It waits on #219's `knowledge/fdis/v3` upload, which the
owner put first, from the published build (2026-12-22): that build reruns""",
    """It waited on #219's `knowledge/fdis/v3` upload, which the
owner put first, from the published build (2026-12-22), and which went up on 2026-12-23: that build reruns""")

rep("The gradient track's #322 adds to that research file: whichever merges second\nbrings `main` in. Gate: whether such",
    "The gradient track's #322 and PR #514 (the upload's own) edit that research file\ntoo: whichever merges second brings `main` in. Gate: whether such")

rep("\n\n## Singles\n", """

### 91. The low-flow script on wet's exported catalogue functions

- [ ] Carried by move 72, #509

#509 (filed 2026-12-22 from wet's side): `data-raw/segment_low_flow_flag.R` reads and checks wet's published trees
through three of wet's internals, at five calls, so a rename there would stop it. wet 0.14.0 exports two of them, and
`wet_catalog(tree = "catchment")` replaces the third, an address; call those, and have the script refuse an older wet by
name. Proof: both published trees are still the ones the last run read
(read 2026-12-24: the catchment tree built 2026-12-04 and the monthly flows 2026-12-05, as the run record holds), so a rerun gives the two digests already in `data/segment_low_flow_run.csv` and
byte-identical gauge and reach tables, and only the run record's commits and wet version change. The rerun needs wet
0.14.0 installed from GitHub, the HYDAT release the run record names (through `HYDAT=`) and an fwapg database. If wet has
republished by then, compare the old and new calls' digests on one tree instead and leave the three tracked tables as
they are: moved figures are an issue of their own. `research/segment_low_flow.md` gains the fact #509 records: five segments of the reach read more upstream
area than the river has there, four of them across the 1,000 km² its size classes turn on, and the balance's flow
there rests on the same area, until wet's later builds mend them. The move is its own umbrella: one issue, no umbrella filed. Members: #509.

**Touches:** `data-raw/segment_low_flow_flag.R`, `research/segment_low_flow.md`, `data/segment_low_flow_run.csv`,
a new `scripts/logs/flow_window/20261224_segment_low_flow_flag.txt`

## Singles
""")

t = t.rstrip("\n") + """
- #442, #444: closed since the 2026-12-22 report, done in PR #504 (move 55)
- #465: closed since the 2026-12-22 report, move 55's umbrella, done in PR #504
- #467, #470: closed since the 2026-12-22 report, done in PR #501 (move 62)
- #490: closed since the 2026-12-22 report, move 62's umbrella, done in PR #501
- #474: closed since the 2026-12-22 report, move 63's umbrella and its one member, done in PR #502
- #463: closed since the 2026-12-22 report, move 64's umbrella and its one member, done in PR #503
- #496: closed since the 2026-12-24 report, move 68's umbrella and its one member, done in PR #518
"""
open(dst, "w", encoding="utf-8").write(t)
print("WROTE", dst)
