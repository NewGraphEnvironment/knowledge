## Checklist read

- `/private/tmp/claude-501/s/759346687945/scratchpad/r5/delta.diff` (git diff ef29df91 HEAD, planning/ excluded: CITATION.cff, DESCRIPTION, NEWS.md)
- Index `/private/tmp/claude-501/s/759346687945/scratchpad/codecheck.JVplM7/index` (headings checked: "Documentation Staleness", "Written data outlives the fix", "One fact derived twice")
- `git show origin/main:NEWS.md`, `git show ef29df91:NEWS.md`, NEWS.md at HEAD (befb30c5)
- `git diff origin/main HEAD -- DESCRIPTION CITATION.cff`; merge parents of c05415e8

## Checks made

- origin/main (62c33fd1, the Release v0.7.1 commit plus the CITATION auto-update) is the merge's second parent, so main is fully in.
- `diff origin/main:NEWS.md NEWS.md`: the only difference is the four added lines at the top, "# knowledge (development version)", a blank line, the batch 32 bullet and a blank line. The 0.7.1 heading and its single #286/#278 bullet match main byte for byte; 0.7.0 and below are unchanged.
- `diff ef29df91:NEWS.md NEWS.md`: the only difference is the inserted "# knowledge 0.7.1" heading between the batch 32 bullet and the #286 bullet, which is where main released the #286 bullet. No bullet is dropped or duplicated: the batch 32 bullet appears once, under the development heading.
- Heading order: development version (line 1), 0.7.1 (line 5), 0.7.0 (line 9), 0.6.1 ... One development heading.
- DESCRIPTION (Version 0.7.1, Date 2026-12-04) and CITATION.cff (version 0.7.1 twice, date-released 2026-12-04) are identical to origin/main: `git diff origin/main HEAD -- DESCRIPTION CITATION.cff` is empty. The branch has left the version alone, as the convention asks.
- Branch delta kept: `git diff <merge-base> ef29df91` and `git diff origin/main HEAD` are identical outside planning/ and NEWS.md, so the merge dropped nothing from the branch and added nothing to it.

## Clean
