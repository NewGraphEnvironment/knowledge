# Review round 7: the merge of main into the branch (#506)

Range: `6bfa0998..d43de1f4`, first parent, against main at `87a5da93`. NEWS.md was the only conflict.

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under Mechanisms (table rows skipped), and "Documentation Staleness",
  "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it" and "A link to a repo-hosted
  artifact must be *tracked*, not merely present"; the other 22 of its 39 headings not read.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "Git plumbing calls
  whose default answers a different question" and "A failed `git fetch` leaves the comparison you make next reading stale
  refs"; the other 74 not read.
- `code-check-r.md`: none of 138 read; the resolution holds no R.
- `code-check-spatial.md`: none of 103 read; the resolution holds no spatial code.

index, diff and changed files read from file

## Checked

- **NEWS.md, released sections.** From `# knowledge 0.22.0` to the end, HEAD's bytes equal the whole of main's file.
- **NEWS.md, development section.** The heading and this branch's one bullet equal the same section at `6bfa0998`, byte for
  byte. The file is 668 lines: main's 664 and these 4.
- **Conflict markers.** None at a line start in any tracked file at HEAD.
- **The rest of the tree.** `git merge-tree --write-tree` of the two parents, compared with HEAD's tree: NEWS.md is the
  only path that differs. Against main, HEAD changes NEWS.md, `research/README.md`, `research/coho_upper_fraser.md` and
  the issue's own archive, and nothing under `data/`, `scripts/`, `R/`, `tests/` or `inst/`.
- **`research/README.md`.** Main changed the `zotero_libraries.md` and `segment_low_flow.md` rows and the branch the
  `coho_upper_fraser.md` row. HEAD holds all three changes and drops no row.
- **Citation keys.** All 8 keys the research file cites resolve in the group library, each to one live record with one
  PDF, in a scratch copy of the local database. None of the 8 records is in `data/zotero_duplicate_groups.csv`, so no
  merge touched one.
- **Quotes.** The 6 quotes main's 2026-12-24 run verified in this file are all still in HEAD's copy, word for word.
- **The FDIS changes.** The one FDIS visit the file cites (`172649_1_1`) is not in `data/fdis_split_hauls.csv`. The coho row
  of `data/fdis_species_codes.csv` did not change. The file uses recorded presence and no FDIS absence, so the wider
  absence blocking changes no sentence, and main says the published evidence is unchanged.
- **Counts.** The table still has 31 rows: 14 survey, 13 compilation, 3 doubtful, 1 no observation, as the text says.
- **Other data main changed.** The changed lines of the corpus tags, members lists, triage and merge tables name no record
  or key this branch cites. The only place names they share with it are in another report's title.
- **Pointers.** The repository paths the research file names are tracked. #228, #284, #285, #289, #505, #506 and link#669
  resolve to issues about what the text says; #505, #506 and link#669 are open.
- **Private text.** The branch's added lines were searched for home paths, local addresses, ports and credentials: none.

## Clean

No issues found.
