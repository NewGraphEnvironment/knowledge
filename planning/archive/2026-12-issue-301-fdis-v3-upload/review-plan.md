# Plan review for #301 (synchronous, before the baseline, 2026-12-22)

Blockers raised: 1
Owner forks: 2

A `Plan` agent read #301, #219 and #491, the member states, #365's archive, `CLAUDE.md`, the seven recipe scripts and
the helpers they call. It ran no script and touched no database. It found the recipe's commands, env vars, md5s and
row counts right, and the clean-tree worry void (`0299` reads `git status --untracked-files=no`, and new ledgers are
untracked). Each finding below was probed before being folded or declined.

1. **Blocker (owner fork): the upload's route is open at another gate.** Folded. #491's body and backlog lines 428,
   1085 and 1909 hold "whether #219's `knowledge/fdis/v3` upload waits for this evidence rebuild or goes up first"
   (probed: `gh issue view 491`, `sed -n` on the backlog). Open decision 1 now carries the route as option (c), and
   Phase 4 settles it in each place it is held.
2. **Gap: Open decision 1 was worded in code terms, and did not say the README is the Province's provenance note.**
   Folded: reworded for the owner.
3. **Acceptance: `PUBLISH=TRUE` rewrites the local manifest before uploading, so comparing the bucket with it compares
   the upload with itself.** Folded: the upload is checked against Phase 2's record in `findings.md`, plus
   `receipt.json`'s presence.
4. **Acceptance: only three tables' counts were compared, and a ledger difference was recorded, not stopped on.**
   Folded: all 16 counts, ledgers diffed, stop on any difference.
5. **Gap: the umbrella table edit did not respect the umbrella script's `waits on` grammar.** Folded: status goes in the
   piece cell.
6. **Scope: link's PMTiles member closed with province tiles, not the grade-bearing target-group tiles. The habitat
   export's title says GeoPackage. The target-group build's piece text is out of date.** Folded. The PMTiles count is
   Open decision 2 (owner fork). The title mismatch is noted in the row, since the format was decided on 2026-11-29.
   The piece text is refreshed.
7. **Ordering: #219 was marked done before the PR closes it.** Folded: "uploaded <date>; closes with PR #N".
8. **Ordering: editing `data/fdis_README.md` after the upload would leave the bucket copy stale.** Folded: this branch
   does not edit it, and Phase 2 compares it with the bucket copy before the upload.
9. **Ordering: the bucket check came after the costly rebuild.** Folded: it is first. Probed 2026-12-22: unsigned GET
   of v3's `manifest.json` answered 403, against 200 for v2's.
10. **Gap: the plan bumped the version itself, and `NEWS.md` has no development heading.** Folded: `Bump:` in the PR
    body, plus a development heading. Probed: `NEWS.md` opens at `# knowledge 0.20.1`.
11. **Gap: the text sweep missed `0299`'s header, `CLAUDE.md`'s v2 sentence and the backlog lines.** Folded.
12. **Gap: no branch if crate 0.26.0 fails or changes the receipt.** Folded: stop before `0299` and ask.
13. **Assumption: "starts with no `data/`" is wrong, and the credentials step was unnamed.** Folded.
14. **Gap: `0336` prints absolute paths into what `findings.md` would record.** Folded: md5s and repo-relative paths
    only.
15. **Gap: `progress.md` named a Resume block that did not exist yet.** Declined: the park's resume block is appended
    by the skill before the baseline commit.
16. **Gap: the run and scratch worktrees were never removed.** Folded.
17. **Assumption: `0230` never reads `sites.rds`, and the answers' issue was unnamed.** Folded: the sentence is
    corrected, and #301 is named.

## Files the plan names

scripts/0336-archive.R
scripts/0230-fdis-load.R
scripts/0240-fdis-evidence.R
scripts/0290-bt-use-build.R
scripts/0294-ch-mad-build.R
scripts/0296-ch-rule-build.R
scripts/0299-fdis-publish.R
R/publish.R
R/archive.R
R/receipt.R
tests/testthat/test-receipt.R
data/archive_index.csv
data/fdis_README.md
inst/receipt/fdis.yaml
scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv
scripts/logs/habitat/20261205_bt_use_build_ledger.csv
scripts/logs/habitat/20261205_ch_mad_build_ledger.csv
scripts/logs/habitat/20261205_ch_rule_build_ledger.csv
planning/archive/2026-12-issue-365-fdis-v3-from-restored-build/findings.md
research/fdis_export.md
CLAUDE.md
NEWS.md
README.md
planning/backlog.md
