# #309: backlog move 25, coho life history (batch 35, #287)

## Outcome

Coho life history is now six research files quoted from the `coho` store, BC first: `research/coho_spawning.md`,
`coho_incubation.md`, `coho_rearing.md`, `coho_overwintering.md`, `coho_smolts.md` and `coho_interior_fraser.md`.
Each claim is a plain sentence followed by its passage, page and key. All six are in `0280`'s `QUOTED`, NOTICE's quotes
row, `research/README.md` and `habitat_literature.md`'s index. The owner's gate answers split the move: batch 36 (#289,
#285) was left unplaced for the next `/backlog-sweep`, recorded in the backlog and the three issue bodies, and the
missing PDFs were not filed (each file's gaps names those bearing on its topic). The lesson matches #198's: the gate
proves words, not meaning. Every quote passed `0280` before the meaning audit, which then ran five rounds, most finding
defects inside the previous round's fixes. The last ones sat in the unquoted summaries of the read-and-not-quoted
bullets. `/code-check` found the same pattern in the record itself: facts typed from a summary and restated in the
plan, progress, issue bodies and NEWS. It ended by cutting the copies, not rewording each one.

## Measurement

- Store queries, expectations written first: 15; 10 hits, 4 partial, 1 miss (the interior Fraser decline query).
- Quotes: 245, all `verified_text`, across 43 documents, each at one constant printed-to-PDF page offset
  (`audit-enumeration.md`). The full gate's evidence and registry logs are byte-identical to 2026-12-14's, and the
  research log keeps its 446 rows and adds the 245.
- Meaning audit: five rounds, each round's findings and disposition in `audit-round-*.md`. Round 1 read all 315
  statements; the 1998 Coho Response Team report, first unread, contradicted the interior Fraser file's account of
  the decline and was brought in.
- `/code-check branch`: three rounds (`review-round*.md`), ended on an enumeration of the branch's count, quantifier,
  list and attribution claims (`review-verdict.md`).
- Agents: 3 drafters, 10 auditors, 3 code reviewers, past the bound of about five that the plan forecast.
- Wrong turn: my first per-page text extraction wrote 55 empty files (a silenced R step's failure fed `pdftotext` no
  paths); a drafter rebuilt them.

## Evidence

- `scripts/logs/rag/20261215_query_coho_287.log`
- `scripts/logs/habitat/20261215_literature_verify*`

Closed by: the pull request for branch 309-backlog-move-25-coho-life-history-upper
