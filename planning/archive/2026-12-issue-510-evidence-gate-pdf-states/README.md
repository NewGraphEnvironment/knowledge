## Outcome

The evidence gate (`scripts/0280-literature-verify.R`) now says why it could not read a PDF. A quote found in none of an
item's current files fails as `pdf_out_of_date`, `pdf_not_downloaded` or `pdf_not_on_disk` before it can read as "not
found", and a quote no longer passes against a file Zotero has replaced (#498). It reads "zero" as 0 (#486), and its PDF
tests run in a CI job of their own (#498). The evidence rows that relayed Brett 1952 and Konecki et al. 1995 through
reviews say what the originals give, and three rows from Brett were added, 1308 to 1310 (#492).
`research/coho_spawning.md` gives the Big Qualicum's return dates from Fraser et al. 1983 (#493), and the sweep's modes
and `window_low_flow.R` are documented (#487).

What was learned: the review's findings share one cause, a sentence about a whole set (every state, every window, each
mode) written from the one member in view. The sharpest was in the code: the states were taken from an older reader that
names two of Zotero's six sync states, so a file in conflict with the server's read as current until round 1 checked
Zotero's own source. Two older readers still do (`findings.md`).

## Measurement

- The gate, before and after the code change: three logs byte-identical, so no row or quote changed its result.
- Forced states, each on a real item: out of date, not downloaded and not on disk each exit 1; a current file beside an old
  one passes.
- The closing run: 1,310 rows and 703 research quotes (31 by OCR), exit 0.
- Four values credited to Brett 1952 are not in his paper (rows 595, 599, 610 and 646).
- Read and not drafted as rows, from Fraser et al. 1983 p. 60: the spawning places and the time to death.
- Code-check: three rounds (five findings, two, none), none inside an earlier fix.

## Evidence

`scripts/logs/habitat/20261223_literature_verify*`

Closed by: the pull request for branch 510-backlog-move-66-the-evidence-gate-s-numb
