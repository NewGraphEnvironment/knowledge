# Plan review for #273 (Plan agent, 2026-11-28), with verdicts

Blockers raised: 3
Owner forks: 3

Each finding was probed against the code before it was folded or declined. The plan's revision is in `task_plan.md`.

## Blockers

1. **Every copy would be tagged `habitat_modelling`.** `item_json()` adds `{"tag": COLLECTION}` (`0270:212`), default
   `habitat_modelling`. Confirmed. Folded: the driver sets its own tags.
2. **0270's file path cannot carry every stored file.** `local_pdf()` returns one child PDF, `ensure()` refuses a
   non-PDF, `0153`'s `upload()` types a non-`.pdf` name as `application/octet-stream` (`0153:227`). Confirmed; the
   Word file is 2796596 `XILGZYL7` (`pdfs` 0, `other`). Folded: the driver reads files by `storageHash` with content
   type and passes the type; the Word file is compared through `textutil` or `pandoc`.
3. **A re-run would never finish a half-done item.** Skipping a copy `group_copy()` finds leaves its files and triage
   row undone after a crash. Folded: a found copy is finished; an attachment with no stored file is not held.

## Gaps

4. **Store list.** `SW2RXUJC` is also in `habitat_modelling`'s build list (`scripts/README.md`). Confirmed. Folded:
   the store list is derived from the merges file and Phase 4's touched items; `habitat_modelling` added.
5. **A merge with two PDFs** (2517476 `F9AFFPEF`). Confirmed. Folded as mechanism: a #126-kind verdict in its `files`
   cell before the copy.
6. **`0275 replace` cannot take the two standalone central attachments** (2796581 `QVS9MZ3G`, `UKZVACL9`;
   `0275:143-148`), and `replace` reads a repo path. Confirmed the two are standalone. Folded: a new parent for those
   two; staged files named by keys only.
7. **What `item_json()` drops** (notes, annotations, tags, relations, linked files). Owner fork: Open decision 3,
   with a count in Phase 1.
8. **The "different work" route** lacked its steps. Folded: flip to hand `merge`, add a merges row, run the driver.

## Ordering

9. Triage cannot run between the driver's write and Zotero's sync; the discards were asked too late; the `RETIRED`
   change must land before the deletion. Folded: the write follows a 2xx and the triage runs after sync; Al's answers
   are applied in Phase 1; `RETIRED` lands before or with the deletion.

## Assumptions

10. **Public discipline:** the note names the group by id only; `--titles` output stays in the terminal; the patch
    title, `replace` rows and appended citation keys are read and swept before each commit. Folded.
11. **The split's citation** was wrong: `research/zotero_libraries.md` lists the personal triage as a retirement
    prerequisite. Folded: the split now rests on #273's split clause and #251 step 4, and Phase 6 revises the research
    file. Declined as an owner fork: #273's body pre-authorises the split.
12. **A group Al does not own can only be left.** Owner fork: folded into Open decision 2.
13. **Counts:** fish passage is 16, not 15. Confirmed from the reasons. Folded.

## The RETIRED set and the same-document flag

14. A reason prefix used as a machine flag is a shape choice for a tracked file. Owner fork: Open decision 4
    (prefix recommended, read only on hand `present` rows). The guards (refuse a retired group the database still
    holds or that is not ready; warn on a dead `library9_key`) are folded as mechanism.

## Acceptance

15. `devtools::test()` reads none of these files. Folded: validation is the triage `--check`, a second driver run with
    no uploads, the public sweep and a query on each updated store.

## Files the plan names

```
data/zotero_library_triage.csv
data-raw/zotero_library_triage.py
data/zotero_library_merges.csv
data/zotero_attachment_verdicts.csv
data/detection_members.csv
data/temperature_members.csv
data/detection_additions.csv
scripts/0270-habitat-collection-build.py
scripts/0153-reports-to-zotero.py
scripts/0275-zotero-attachments-tidy.py
scripts/0276-zotero-libraries-merge.py
scripts/README.md
research/zotero_libraries.md
CLAUDE.md
```
