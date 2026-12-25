## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the header, the prose of all 14 headings under `## Mechanisms` (their `|` table rows skipped), and three standalone rules, "Documentation Staleness", "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it" and "A link to a repo-hosted artifact must be *tracked*, not merely present". The other 22 headings were not read in full.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "A failed `git fetch` leaves the comparison you make next reading stale refs", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`". The other headings were not read in full.
- `code-check-spatial.md`: "A relation between FWA watershed codes is not a place". The other headings were not read in full: the diff runs no spatial code.
- `code-check-r.md`: no section read in full: the diff holds no R.
- index, diff and changed files read from file

## Findings

- **[severity: bug]** link#669 body, "It is the only cell that changes" paragraph (the research file link) — the issue sends `link`'s maintainer to `research/coho_upper_fraser.md` at commit b9388b26, which predates round 1's fixes, and a commit link never moves. (Hits earlier changes 1, 2 and 3: they are right in the branch and missing where the proposal points.) At that commit the rule reads "A survey is a record judged so above", and the Nazko has one such record (`nuseds:44756`), so by the linked text NAZR holds one unconfirmed survey and stays out, the opposite of the one cell the issue proposes. The same version says `link`'s check "never flagged NAZR", which `link`'s own tracker contradicts (its NAZR `KO` row, `absent_recorded`). The live body still carries that commit, and the fixing commit 93f74a45 is not on origin yet. Fix: push, then point the link at the pushed commit that holds the final text, after this review's own fixes.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** research/coho_upper_fraser.md:216 — COTR's "1996" is offered as a survey year, but the only date behind it is a report's. (Found by applying earlier change 2, the definition that a year counts when coho were present in it.) The record is `obs:c1262aeb8a`; in the 52-record log its one source is the Upper Fraser River EEM cycle one interpretive report, dated 01-JUN-96, and the record's date is the same day. The report is not held, so the year the fish were caught is not known; an interpretive report of June 1996 probably covers earlier sampling. The file already corrects this for Dahl Creek, whose Province date is "the report's date". The outcome does not change: COTR has 2001 (`nuseds:287`, 6 spawners) and 2014 (`obs:94e4f8d30d`), and is already in the range. Fix: give COTR as 2001 and 2014, or say the 1996 is the report's year.
  - **Rule:** code-check.md "A proxy is not the property"

## Checked and found right

**The definition (earlier change 2), applied to all eleven groups:**

| group | records judged survey, with coho present | years | result under the rule | file says |
|---|---|---|---|---|
| BOWR | none (`obs:59bce25800` doubtful) | none | stays, already in | same |
| WILL | none (`obs:ad92d4930e` compilation) | none | stays, already in | same |
| NAZR | `nuseds:44756` | 1999, 2001 | comes in | same |
| FRAN | `obs:026afad5a5`, `obs:785aff6b11`, one event | 2018 | out, unconfirmed | same |
| CHES | none (`obs:ce739e353a` compilation) | none | out | same |
| STUR | none (`obs:d578bf599c` compilation) | none | out | same |
| STUL | none (`obs:7a98d34717` doubtful) | none | out | same |
| BLAR | `nuseds:45985` (2001: none observed, not counted) | 1996, 1999 | in | same |
| COTR | `obs:c1262aeb8a`, `nuseds:287`, `obs:94e4f8d30d`, `fdis:172649_1_1` | 2001, 2014, and 1996 as above | in | same |
| LCHL | `obs:c3caf22396`, `obs:2cd410cabc`, `obs:75afbf2f4b` | 1984, 1996 | in | same |
| NECR | `obs:bb1787d1bf`, `obs:02652e805d` | 1978, 2010 | in | same |

- `nuseds:1812` (Nechako River, 2004) is judged a survey too. NuSEDS gives it no group, and leaving it out of LCHL and NECR changes neither.
- **Earlier change 1.** `link`'s tracker holds no NAZR `CO` row, only `KO`. "Never flagged NAZR for coho" holds.
- **Earlier change 3.** The log's 21 samples lie in MORK, UFRA, WILL, TABR and NECR only, so none is in the six groups named.
- **Earlier change 4.** It agrees with #506's body and with #505, which names the same six groups for 2026. That no 2026 site is recorded for WILL, CHES or STUR could not be checked against the site list itself.
- **"The four other groups in the range with records here".** The log's groups marked for coho in `link`, less BOWR and WILL, are BLAR (overlay), COTR, LCHL and NECR (copy). EUCL, LTRE and MIDR are unmarked.
- **"What link does today".** The one-record rule, the date floor, releases and exclusions, the 2026-11-01 reasons for CHES, FRAN and STUR and the separate reason for STUL match `link`'s tracker and `research/species_presence.md` at `origin/main` (0.115.1).
- **"What would change an answer".** Each bullet agrees with the rule and the table. The eDNA case with no survey goes back to the owner here and in #505 alike.
- **The owner's answers.** Questions 1, 2 and 4 are written as asked and answered; 3 is moot under 1 (a), and the plan says so.
- **Issue bodies.** The live bodies of link#669, #520, #506 and #505 match the copies reviewed, and apart from the link above they agree with the file.
- **Private text.** A search of the added lines for local paths, host names, database settings, credentials and addresses found nothing.

## Not checked

The kilometre figures, the visit and fold counts, the stream line counts, the `0280` quote run and the test counts; round 1 re-derived most of them.

For the merge, not a defect in the diff: main released 0.21.2 while this branch was open, so the new `NEWS.md` bullet must stay under the development heading, above 0.21.2, when main is merged in.
