# Plan review of #307, before the park (2026-12-04)

Blockers raised: 0
Owner forks: 1

A read-only Plan reviewer read `task_plan.md` against #307, #304, #275 and their comments, link's open kokanee issue,
`planning/backlog.md`, and the scripts the plan names. It did not read the Zotero library, run `0270`, `0150` or
`0280`, or verify the starting-point references. Each finding below was probed by the planner before it was folded or
declined. The reviewer's line numbers were those of the draft it read.

## Ordering

1. Phase 1 asked for title pages that Phase 2 fetches. **Folded:** Phase 1 confirms existence from a CrossRef or
   catalogue record; the title-page check is Phase 2's.
2. The member re-check would stop #304's work if another session took #275 before Phase 6 removed its row.
   **Folded:** `--skip 275` under decision A(a) (`members_check.sh` documents `--skip` for a member the gate settled).
3. Phase 3 did not say where `0270` runs, and Phase 2's PDFs are in an ignored directory. **Folded.** Probed: a local
   `pdf` is read relative to the repo root and a `zotero:` row from Zotero's local storage.
4. Phase 5 wrote group codes to a tracked log before reading the terms. **Folded:** the tracked log holds counts only.
   Probed: link's notice at v0.105.0 has no row for the measures file.
5. The backlog's Touches line was corrected only in Phase 6, while open #337 edits the same script. **Folded:** the
   correction is in Phase 1's first commit. Probed: #337 is open and `planning/backlog.md` does not name it.

## Gap

1. #304's fifth topic (the provincial range layers as a baseline) had no box. **Folded:** a Phase 1 box and a
   baselines section in the research file.
2. The script's inputs were not named, and the path link's issue gives for its review table does not exist.
   **Folded**, with the definitions. Probed: the planner reproduced 137, 37, 10, 132 (leaving DRIR, MCGR, OSPK, PARA,
   STUR) and 15 from the measures file, whose md5 is the same at v0.95.1 and v0.105.0; the review table answers at
   `inst/extdata/configs/default/` and not at `configs/default/`.
3. link's three alternatives were not counted. **Folded:** the two the file can express are counted; a minimum lake
   area is stated as needing a field the file lacks.
4. The 8 keyed members already in the collection had no rows. **Folded.**
5. No rule for which duplicate becomes the member. **Folded** from the coho plan: the keyed copy with a PDF; a
   trashed copy restored; URLs percent-encoded; no other library's name or key in a tracked file.
6. `0270` files every DOI row as a journal article. **Folded.** Probed: `crossref_item()` sets
   `"itemType": "journalArticle"`.
7. `0270` cannot correct a row with no DOI after filing. **Folded:** such a row is right before the live run, and a
   later fault is a `patch` verdict through `0275`. Probed: `override_fields(row) if row["DOI"] else []`; `0275` has a
   `patch` action.
8. A work filed abstract-only cannot be quoted in a research file. **Folded.** Probed: `0280` passes only
   `verified_text` and `verified_ocr`.
9. The file-wide quote rules were missing. **Folded:** no stray quotation mark, four words at least, `, OCR` for a
   scan, the page convention in the header, the skills repository's `research_check.sh`.
10. `data/fdis_species_codes.csv` already states the premise, uncited. **Folded:** a Phase 5 box reads it; a change
    is a follow-up issue. Probed: rows `KO` and `SK` carry the note.
11. The `## Order` table's row 33 was not in the split edit. **Folded**, worded as row 16 is.
12. Smaller: the collection name is also a tag on created items (in decision B); the `bm25` check on Phase 4's
    queries; the API key, embedding service and bucket credentials; #304's premise corrected in its body; link's
    "Waits on" line revised at the end; stop and re-plan on A(c) or C(b). **All folded.**

## Assumption

1. False in the draft: "the work loads no other first-party package". `0280` loads the source tree and calls
   `link::lnk_config("default")`. **Folded:** a Phase 5 box checks link and crate where `0280` runs and installs if
   stale, reporting the versions.
2. The draft pointed at a note outside the repository for where builds run. **Folded:** the conditions are stated in
   decision 4.
3. Not confirmed by the reviewer: every Zotero count (it could not read the library). **Kept, with a caution** to
   re-measure in Phase 1. "Permanent in the bucket's manifest" **reworded** to what is known (the file's name in the
   bucket and its manifest key). "40 to 70 items" **labelled** the planner's guess.

## Scope

1. Decision A's options (b) and (c) depart from the backlog header's rule. **Folded:** each option says so.
2. The counting script goes beyond #304's literal ask. **Kept**, limited to counts in its tracked log: the rule is
   offered to link in link's fields, and a rule with no count of what it does cannot be weighed.
3. No fallback if the PR grows past one review. **Folded** as decision 9: two PRs, put to the owner when it arises.

## Acceptance

1. A PDF with no text goes unseen on a first build. **Folded:** documents counted against PDFs handed over. Probed:
   `0150` prints its dropped list only `if (length(before))`.
2. The second dry run proves server state only; a bad `zotero:` or local source shows only live. **Folded:** each
   source checked for `%PDF` before the live run.
3. Two `0280` runs write the same log. **Folded:** `LOG=` on the single-file run.
4. The gate passes a file with one quote. **Folded:** the audit lists sentences, not quotes.
5. The rule's counts had no check of their own. **Folded:** the classes partition the 137; the header is asserted.
6. Public text had no named check. **Folded:** `public_sweep.py` and a search of the new logs.
7. The split's proof was incomplete. **Folded:** `backlog_moves.sh unplaced`.

## Decisions

- The draft's decision D (when the rule reaches link) is mechanism: editing our own repositories' issue bodies needs
  no asking. **Moved** to "Decided at the gate" (decision 8: after the merge).
- **Owner fork, written under `## Open decisions` as the new D:** two of link's four questions are policy the
  literature cannot settle (whether introduced kokanee count; whether lake-resident `SK` above a barrier is pooled).
  Whether the research file takes a position on them or gives variants with counts is the owner's. This is the
  reviewer's reading of the gate line "the counting rule offered to link"; the planner agrees.
- Nothing under "Decided at the gate" was found to be the owner's.
- Starting points: three ways an unconfirmed reference could reach a list (a `none` row confirmed by CrossRef alone;
  a "held" mark from a loose title match; the gap and hand-download lists). **Folded** into Phases 1 and 2.

## Not checked by the review

The references themselves; the Zotero library's state; any run of `0270`, `0150` or `0280`; cred's manifest
behaviour; the installed packages of the machine that will build.

## Files the plan names

planning/backlog.md
scripts/0270-habitat-collection-build.py
scripts/0153-reports-to-zotero.py
scripts/0275-zotero-attachments-tidy.py
scripts/0150-store.R
scripts/0280-literature-verify.R
scripts/README.md
data/sockeye_kokanee_members.csv
data/sockeye_kokanee_additions.csv
data/coho_members.csv
data/coho_additions.csv
data/fdis_species_codes.csv
data-raw/kokanee_presence_rules.R
research/kokanee_sockeye.md
research/README.md
research/coho_upper_fraser.md
inst/NOTICE.md
CLAUDE.md
planning/archive/2026-10-issue-56-public-flip/public_sweep.py
