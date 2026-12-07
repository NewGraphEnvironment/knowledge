# Code check round 3: backlog sweep #392 (branch `392-backlog-sweep-2026-12-06`, base origin/main 69c6ec71)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 `## Mechanisms` H3s, with table rows and evidence blocks skipped. None of the
  "Rules that stand alone", Security or Spreadsheets sections read in full: they do not apply to a planning-only diff.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read in full. The diff holds no R, shell
  or spatial code, so no heading names a tool, shape or pattern it uses (all headings unread).

## The mechanism behind rounds 1's findings

Both of round 1's defects come from one fact written in several places, where each copy is edited on its own
(code-check.md, "A guard's scope, escape hatches, and remedies": "one claim written many times"; and "Written data
outlives the fix": enumerate every artifact quoting a fact once it changes).

1. **A measured fact restated in several copies, one broadened.** "No fractional `n_caught` of report 17042 in the
   evidence" became "no row of report 17042" in some copies. When the Plan review's B1 and O1 changed facts, the fold
   had to reach every copy: the `**Verified:**` paragraph, batch 56's section, its Order row, the Moves row, umbrella
   #394, task_plan's premise, batch and draft text, review-plan.md, and the issue bodies of #381, #384, #386, #387 and
   #391.
2. **Two partitions that disagree.** The author reads a cross-reference in a batch's prose as provenance. The parser
   (`unplaced`) reads any issue number in an unticked batch's prose, its members table or a non-gate Order cell as
   placement.

Checked across every place each mechanism reaches in this diff:

- **Mechanism 2, enumerated mechanically.** On scratch copies I ticked each new move alone (38/#394, 39/#395, 40/#380,
  41/#383) and ran `unplaced` over the nine members. Each tick printed exactly its own members: 38 printed #381, #384,
  #386, #387 and #391; 39 printed #385 and #318; 40 printed #380; 41 printed #383. The untouched file prints none of
  them. Over the whole frozen set it prints only #392 (exempt). The issue numbers that new batch prose names outside
  its own members are #345, #346, #357 and #358 (all closed), and #322 and #277 (accepted). The new prose in batches 46
  and 54 names no issue. Order rows 56 to 60 name only their own batch's members and the closed #346. No masking found.
- **Mechanism 1, each restated fact re-derived at origin/main or from the cited issue:**
  - `R/fiss_nfc.R:67-68`, which sums seconds and length.
  - `R/fiss_visits.R:89-91`, where the first pass gives `fished_length_m` and `area_m2`.
  - `scripts/0156-rag-dedup.R:29` against line 120.
  - `scripts/0310-evidence-build.R:423-428`.
  - `scripts/0250-fiss-evidence.R:300` and `group_of()`. LKC, LNC, LSU, NSC and RSC have no group, and GR's group is
    set in the script.
  - `scripts/0225`'s refusal of dirty inputs.
  - `data-raw/grayling_workbook_use.R:100,172`.
  - `data-raw/workbook_bcfishobs_class.R:51`.
  - The data counts:
    - 120 fractional rows in `data/fiss_site_species.csv`, all of report 17042, summing 23,801.42 (RSC 30, LNC 29,
      LSU 29, LKC 23, NSC 9).
    - 52 label rows: 50 "Trout Perch" and 2 "Peamouth".
    - `data/fiss_evidence.csv` holds exactly three rows of report 17042 (17042:72, :77 and :79, all GR, `n_caught` 1)
      and no fractional value.
    - 17042:72's site-table row reads `total_ef_secs` 1962.
  - The figures in #384 (375,959 records; 2,953 of 25,579, 11.5 %; 957 units), #385 (three scans, two in
    `species/coho`, DFO 1996 among them), #318 (three items and three keys, a 2023 report citing
    `moe2024StreamInventory`), #380 (five defects) and #383 (1,079 words, verified 2026-10-06, "NGE" in its H1).
  - None of the nine issues has a comment.
  - #394's and #395's bodies match task_plan's drafts apart from a trailing newline.
  - The waits-on edges match the four clashes `lanes` prints.
  - There are 13 singles. All issues dated "filed during moves 32 to 34" were created while those moves were open
    (#345 closed 21:42Z, #357 22:02Z, #358 18:07Z).
  - Every copy of the 17042 evidence fact now reads correctly. One copy of O1's rerun order does not (finding below).
- No private fact in the new text. The `~/Projects/repo/knowledge` in the resume block has precedent in 42 archived
  planning files on main.

## Findings

- **[severity: fragile]** planning/backlog.md:280 (Order row 56, "why here" cell): "one rerun of `0250`, `0220` and
  `0225` and the class script". This is the list order from before the Plan review's O1 fold. Batch 56's section
  (line 1085 and its "The reruns go `0220`, a commit, `0225` …, `0250` (which reads `0220`'s tables), then the class
  script") and umbrella #394 ("in that order") both give the order as `0220`, `0225`, `0250`, then the class script.
  The O1 fold updated the section and the umbrella but missed this copy, the same mechanism as round 1's 17042 fact.
  Why it matters: `0250` reads `0220`'s site tables and `0225` refuses uncommitted inputs. A session that takes the
  Order table's list as the run order would build `data/fiss_evidence.csv` and the site-species table from stale
  site tables, and `0250` would then report itself byte-identical, so nothing would look wrong. Fix: write the cell as
  "one rerun of `0220`, `0225`, `0250` and the class script, in that order, …". task_plan.md:414 has the same old order,
  but it is the owner-read record and out of scope.
  - **Rule:** code-check.md "Written data outlives the fix"

index, diff and changed files read from file
