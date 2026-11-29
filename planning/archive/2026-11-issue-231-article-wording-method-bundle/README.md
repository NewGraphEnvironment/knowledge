# Issue #231: backlog move 12, article wording and one method-bundle rebuild

## Outcome

Batch 19 (#201, #202, #115) and the site span carried from move 6 (#23), in one PR. The methodology, chinook rearing
and stream-splits articles now define each term before using it and give one thing one name: `link`’s current
habitat definition (no more "standard settings" or `default` as a name), three "parts", a threshold as a floor or a
limit, and "watershed group", "close call", "minimal network" and "grade" defined in each article that uses them. The
vocabulary, and the code each definition was read from, is in `findings.md`. The stream-splits article opens with
its question and its answer for a user. The settings register and pipeline say "habitat definition", mark package
names for code font, and gain the `structures` row. #115's `tuned_as` note is the wording the owner approved, and
the parent-flow note was corrected to the published build's 26 visits: the 11 it carried came from an earlier
build. The diagrams use Graphviz HTML-like labels with package names in monospace. `fdis_sites.csv` carries each
visit's fished span, and the published run's evidence is archived under a new id. One rebuild of `method.rds`
carries all of it. What was learned:

- **The blind readability pass found far more than #202 named.** It found 64 term findings before, against #202's
  handful. #202's own items cleared, and the rest (settings-table jargon such as `fe`, fold and prior, edge-type
  codes, FDIS internals) are listed in the PR as follow-up material.
- **A static figure's caption is not on the website.** The chinook article draws an interactive map on the site, so
  a definition placed in the static map's caption never reached a reader there. The after-pass caught it.
- **Code review kept finding one mechanism:** a sentence true of one member of a set (chinook rearing; slope
  limits) or only of the data at hand, stated of the whole set. Round 3 found one inside round 2's fix, so the loop
  ended on enumerations, not a clean round (`review-verdict.md`).

## Measurement

- **Readability pass, before and after** (`readability-before.md`, `readability-after.md`): #202's named items
  ("close call", "minimal network", "grade", "dial", `bcfishpass`, New Graph used before being defined; 5.5 % against
  5.49 %; the 4 % and 44 % stability counts unlinked) are not flagged after. The method article's lines saying "rule"
  went from 19 to 2, and those two are "rule of thumb" and a cited title. Plain package names printed
  from the bundle went from 52 mentions to 0.
- **Words** (rendered body text):

  | article | before | after |
  |---|---|---|
  | methodology | 6,112 | 6,595 |
  | chinook rearing | 2,326 | 2,501 |
  | stream splits | 2,601 | 2,720 |

  No cut was forecast; the definitions set the growth.
- **Rendered numbers:** they moved only as listed. The settings count went from 69 to 70, the slopes print at three
  significant figures (5.5 became 5.49, 3.5 became 3.49, 8.5 became 8.49), and the bundle's date and commit moved,
  which the Bayesian-practice article prints. One new number appears, the exact-habitat-definition redraw share in
  the chinook article (10 %, the method article's own).
- **Bundle:** every element is the old bundle's except the registers, the diagrams, the snap examples' site rows (the
  two span columns only; the FWA lookups are identical on m4's database) and the provenance.
- **Span:** a full `0240` rerun left the tracked tables unchanged. `fdis_sites.csv` keeps its 51,587 rows, every old
  column equal value for value. 5,240 visits have no span (missing, zero or sentinel fished length) and 1,249 are
  capped at the line's top.
- **Archive:** batch `20261129T005822Z-df34a038`, 8 new evidence objects of about 210 MB. A recompression check
  beforehand showed all seven grade tables recompress to their stored md5, and the 28 tune objects kept their stored
  versions. A restore in a fresh worktree gave a byte-identical `fdis_sites.csv`, and `test-vignette-data.R` passed
  there (263).
- **Code review:** six rounds, ended on an enumeration, as follows.

  | round | what it found |
  |---|---|
  | 1 | a best-fit sentence claimed for every threshold; a term count |
  | 2 | NEWS's precision sentence |
  | 3 | inside round 2's fix (the chinook formatter at four significant figures); the sentinel label |
  | 4, enumeration of 136 rows | the alignment check's settings table, the parent-flow count, two guards, a header |
  | 5, enumeration | one missed code citation; then all 32 resolved by script (`review-enumeration.md`) |
  | 6 | the archive index rows, clean |

  Three `R/tune_run.R` citations, stale on main since #271, were fixed on the way.
- **Wrong turns:**
  - A new anchor `#use` would have broken existing links to a stream-splits heading; it was reverted to the
    heading's own id.
  - A run of `0336` without `PULL=TRUE` in an empty worktree refused at its first check and sent nothing.

## Evidence

- `scripts/logs/habitat/20261129_bayesian_alignment_check*`: the alignment checks, PASS.
- The renders, text diffs and recompression log were in the session scratchpad and are summarised above.

## Owed

- Every machine holding the published evidence moves `data/fdis/derived/fdis_sites.csv` aside and runs
  `PULL=TRUE Rscript scripts/0336-archive.R`: a restore refuses a file present with other bytes
  (`R/archive.R:612`), and the old table fails `test-vignette-data.R`'s `md5_local` check

Closed by: the PR for #231 (branch `231-backlog-move-12-article-wording-and-one`)
