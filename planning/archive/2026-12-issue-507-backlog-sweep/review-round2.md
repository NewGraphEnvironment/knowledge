# Code check round 2: #507, the branch

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under Mechanisms; its other headings not read.
- `code-check-r.md`, `code-check-shell.md` and `code-check-spatial.md`: no heading read; the diff holds no R, shell or
  spatial code.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** planning/backlog.md:2031-2034 (batch 88's Touches; the same list in
  planning/active/backlog_pass.py, planning/active/task_plan.md's move 69 draft, and #512's body) — The list leaves out
  `inst/vignette-data/method.rds`, which move 69 must rebuild whenever it edits `data/fdis_species_codes.csv`, as #277
  asks. The methodology bundle pins that table's md5 (`data-raw/vignette_method.R` lines 70 and 586, `f_codes` in
  `sources`; `meta$md5` holds 83 names, this file among them), and `tests/testthat/test-vignette-data.R` lines 97 to 108
  hold each tracked source to its pin. Shown in a scratch clone: adding `MW` to the `WF` row alone, one of #277's own
  edits, fails "every tracked source of the methodology article is unchanged since its bundle was saved" (1 failure,
  against 0 with the row put back).
  The rebuild also has an order the batch does not give. `data-raw/vignette_method.R` line 214 stops unless
  `data/fdis/build/sites.rds` is the one the published ledger names, so it refuses once #499's corrected site table sits
  in that place. A session working from the batch meets the failing test, reruns the generator as the test says, and is
  told to rerun `0230` and `0310` together, which the batch itself says moves placements (#246).
  Naming the bundle in the Touches, and saying it is rebuilt with the published site table in place, settles both. The
  lanes check then also sees that moves 65 and 69 share a file; they are already ordered.
  - **Rule:** code-check.md "Written data outlives the fix"

## Checked and holding

- The two round 1 fixes: batch 87 now leaves the cluster list to #496, which names all five files; batch 90, #506 and
  findings.md agree with `research/coho_upper_fraser.md` on the 2025 and 2026 samples, group by group.
- The pass script, run on `origin/main`'s file with the three stand-ins replaced, gives the committed file byte for byte.
  The bodies of #510, #511 and #512 equal the drafts in task_plan.md.
- Batches 84 to 90, sentence by sentence, against the fifteen issue bodies, #277, #219, #246 and #322, and the code each
  names: the number words, the two skipped tests, the profile lookup, the workers' export, the effort sums, the code
  table's blocks, the two article tables, and the shared check workflow's header.
- The dates and source moves given for each issue, against its creation time and body.
- PR #501, #502, #503 and #504's files against the widened Touches and the sentences that name them; PR #504 adds
  `ONLY=research`.
- The six edited issue bodies against the file. #491's gate still lists the `knowledge/fdis/v3` route as open; the plan
  leaves that to #301's build, whose parked plan does list #491's body, row 46, its batch and the tracks paragraph.
- The move-order parser on the committed file: `next` and `free` answer, no `UNKNOWN`, and the clashes are nine: six of
  the report's eleven (the pairs with moves 54, 60 and 62 are over), with 44-49, 44-65 and 49-65.
- 78 issues open now: the 78 of the re-list, less move 62's three, plus the three umbrellas.
- Private text in the diff: searched for home paths, machine labels, remote-access terms and ports; none found.
