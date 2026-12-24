## Checklist read

- code-check-python.md: in full (headings checked; nothing in the diff is Python).
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), plus "Documentation Staleness"; the other stand-alone, Security and Spreadsheets headings not read (about 20), since the diff is prose, ledgers and planning text with no code.
- code-check-r.md: no heading read in full; the diff changes only a comment block in one R script, and no heading names a tool or shape that comment uses (about 150 not read).
- code-check-shell.md: no heading read; the diff has no shell (about 110 not read).
- code-check-spatial.md: no heading read; the diff has no spatial code (about 110 not read).

Facts checked against the repo: `0299`'s VERSION default (v3) and PULL behaviour (writes `data/fdis/derived/<table>.csv` for every manifest table, sha256 and rows checked), its v2/v3 whitelist; `data/thresholds.csv` (all 43 rows name `knowledge/fdis/v3`); `data/fdis_README.md` (carries the v3 paragraph, so "the bucket's FDIS README gains v3's paragraph" holds); the three 2026-12-23 ledgers are byte-identical to the 2026-12-05 ones (`cmp`); `12f0bc26` is on `main`; NEWS's development heading sits above 0.20.5; remaining "unpublished / v2" copies in `research/`, `scripts/README.md` and `CLAUDE.md` (none stale outside the finding below; the backlog's lines 643 and 757 sit in closed moves' records).

Private text: searched the diff for home paths, host names, tunnel/port/service references, private repository names and client identifiers. Home paths, ports, private repository names and client identifiers: none found. Host names: see finding 1.

## Findings

- **[severity: security]** planning/active/findings.md:100 and planning/active/progress.md:87 — each heading carries a machine label (host name kind). The machine is where the run happened, not the subject of a measurement, so the public-repo rule for `planning/` (no host names) applies.
  - **Rule:** none

- **[severity: fragile]** planning/backlog.md:335-339 — the edited tracks sentence now says `knowledge/fdis/v3` was uploaded on 2026-12-23, but the same sentence goes on to say "#365, in flight, makes `0299` publish v3 ... (its open pull request ...) ..., the route batch 46's gate names as going up first, so it comes before that upload". #365 is closed (its PR merged), the upload is done, and this diff deleted the very route question from batch 46's gate (row 46, line 428). The sentence now contradicts itself and points at a gate question that no longer exists, in the file the coordinator reads to order moves.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** planning/active/progress.md:64 — the committed resume block tells the session to "check the PR body says Closes #301 outside a code span (add it with gh pr edit if not)". That contradicts task_plan.md:43 ("The PR body says `Relates to #301` and never closes the umbrella") and the PR convention (Closes #219, Relates to #301). #301 is open with members still waiting (#302, #303, link's export pieces). A session that follows the resume step at `/gh-pr-push` would put "Closes #301" in the body, and the merge would close the umbrella early.
  - **Rule:** none

index, diff and changed files read from file
