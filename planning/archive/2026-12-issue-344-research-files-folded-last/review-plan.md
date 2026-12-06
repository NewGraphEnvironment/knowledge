# Plan review for #344 (Backlog move 30: research files folded, the last PR)

Reviewer: a Plan agent, read-only, 2026-12-06T05:56Z to 05:58Z. Probed by me where noted.

Blockers raised: 1
Owner forks: 1

## Findings and verdicts

1. **Blocker, correct and folded.** The plan priced the quotes by the words inside the quotation marks (4,072 and 5,962);
   the check counts the whole `> "…" (key, p. N)` line, so the cost is 4,754 and 6,944 words on quote lines. Probed:
   `awk` over lines starting `>` outside fences gives 4,754 (170 lines) and 6,944 (244 lines). Folded: option (c)'s
   floor, the split counts (bull trout three files, grayling four), and `findings.md`'s split map are redone on that metric.
2. **Gap, folded.** Missed option (d), trimming each passage to its verbatim fragment (at least four word tokens): added,
   with the note that alone it is not enough. The plan now names the gaming routes (table rows, fences, a subdirectory)
   and rejects them, and says which text of #264 and #292 each option departs from.
3. **Gap, folded.** Citer wording that breaks on a split, not only the path (`research/grayling_habitat.md` lines 20 to
   22 and 314, `research/habitat_literature.md` line 153): Phase 4 names them and lands them in the same commit as the
   split. Probed: lines exist as quoted.
4. **Gap, folded.** The baseline quote check in Phase 1 would overwrite the tracked `20261205` log on a same-day run;
   the committed log is the baseline instead (bull trout 168 + 2, grayling 218 + 27) and the real `0280` run is Phase 5's.
5. **Gap, folded.** A new file with no `**Verified:**` line is flagged `undated`; each new file carries one, and no
   `**Issues:**` history in its head.
6. **Assumption, folded.** The issue body's "Nothing left to decide" predates the measurement and the plan gate has not
   run; Phase 1 says so. The split map and which passages go are the plan's to decide (mechanism): they are no longer
   asked. The one owner fork is (a), (b) or (d), which changes the issues' acceptance text.
7. **Probed, no change.** No issue-headed section in either file (`sections=0`); nothing pins a quote or passage count;
   `.Rbuildignore` ignores `research/` and `_pkgdown.yml` lists none, so neither changes; committed `0280` logs and
   `planning/archive/` name the old paths as history and stay.
8. **Private names, folded.** The plan named soul's script paths; reworded to "the shared skills tree". No host,
   tunnel or other repo's issue numbers.

## Files the plan names

planning/backlog.md
research/README.md
research/bull_trout_life_history.md
research/grayling_life_history.md
research/habitat_literature.md
research/bt_spawning.md
research/grayling_habitat.md
scripts/0280-literature-verify.R
