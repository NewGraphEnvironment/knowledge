# Code-check round 3, branch 507-backlog-sweep-2026-12-22 at c5d87bf9

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the 14 headings under Mechanisms and "Documentation Staleness", in full; the other 24 by their index
  lines only.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading in full (137, 77 and 101), since the diff
  holds no R, shell or spatial code. Their index headings were read.

This round's own folder held an empty index and no list of changed files, and only the Python text by heading. Round 2's
copies of the index and the texts were used, and the changed files were read from the tree. The round's diff equals the
branch's diff from its merge base, byte for byte.

## Clean

No issues found.

## The mechanism behind the earlier findings

Rounds 1 and 2 found one thing in several places: a batch's text restated its issue, and was not checked against the
files that read, generate or pin what the batch edits. A list was cut short (batch 87's clusters), a "none" was wider than
its source (batch 90's groups), and a pinned bundle was left out (batch 88). Each place in batches 84 to 90 that it
reaches was checked:

- **84:** the generated tuning pages pin 22 rows of `data/literature_evidence.csv`, none of them a row the batch
  reads or edits. No bundle pins the table. 13 rows hold the word "zero" and none has 0 as its value; 11 rows match #492's
  table and seven quotes match #498's.
- **85 and 86:** the items #477 and #483 name were traced through every tracked table. The record #477 splits sits in
  `data/peace_members.csv` and the verdicts table, both listed. The chinook document's move needs no members file,
  because `species/chinook` has none.
- **87:** the batch defers to #496 for the clusters, and #496 names them all.
- **88:** see below.
- **89:** both articles build their wording in their own setup chunks, so a short form needs no bundle rebuild. chef is
  public and exports `chf_kable()` and `chf_lt()`.
- **90:** the 2025 and 2026 sample groups agree across the batch, #505 and #506.

The tuning pages pin no other file these batches name, and every path in their Touches lines exists.

## Is batch 88's new instruction right and workable?

Yes. Both halves were run in a scratch clone, against a database holding the published build:

- With #277's proposed blocks added, brook trout put in `char`, and the published site table in place,
  `data-raw/vignette_method.R` finished in seconds. Against a run on the unedited table, the bundle differed only in its
  commit and the species-code table's md5: no number the article prints moved. (The clone's
  `fdis_sites.csv` was an older copy than the one the bundle pins; both runs used it, so the comparison stands.)
- With one value changed in `sites.rds`, the script refused it at its ledger check, as the batch says.

The batch's conditional list is exact too. With brook trout in `char`, `scripts/0240` changed
`data/fdis_evidence.csv` (1,248 rows added), `data/fdis_maturity_check.csv` and `data/fdis_summary_ch_bt.csv`, and
`scripts/0250` changed `data/fiss_evidence.csv` alone (13 rows added). With only the proposed blocks, `scripts/0250`
changed nothing.

One consequence for the plan, not an error in the text: the bundle also pins the ignored
`data/fdis/derived/fdis_sites.csv`. Once a corrected copy takes that path, the bundle test for ignored sources fails on
that machine until move 65 rebuilds the bundle. The batch already leaves where the corrected table is kept to the plan.

## Also checked

- The new sentence and the Touches list read the same in `planning/backlog.md`, the pass script, `task_plan.md` and #512.
- Counts: 83 issues, less six closed, plus #509, gives the 78 at the go. Less move 62's three, plus the three
  umbrellas, gives the 78 open now.
- PR #480, #501 and #508 are merged, and #502, #503 and #504 are open, as the batches say. `main` has not moved past the
  commit this branch merged.
- Private text in the added lines: searched for home and temporary paths, machine labels, addresses and ports,
  remote-access terms, credentials, session links and private-repository references. None found.
- Not run this round: the move-order parser and the pass script. Round 2 ran both, on the file as it stood before its own
  fixes.

index, diff and changed files read from file
