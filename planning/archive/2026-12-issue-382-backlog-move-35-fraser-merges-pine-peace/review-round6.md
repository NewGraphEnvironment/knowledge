# Review round 6: the merge of origin/main into #382's branch (5d1b1b06)

## Checklist read

- The index at the scratchpad `codecheck.x1akOY/index` is gone (the directory is empty), so each Rule line would read `none`.
- Read soul's `conventions/code-check.md`, "A fix lands in one of two callers that share a harness", including its merge
  paragraph: grep main's added lines for the old form of the branch's invariant.
- Read `git show 5d1b1b06 -- NEWS.md`, `git diff 5d1b1b06^2 5d1b1b06 -- NEWS.md`, `git diff 5d1b1b06^1 5d1b1b06 -- NEWS.md`,
  `git diff c925f883 5d1b1b06 -- CLAUDE.md scripts/README.md data-raw/README.md NEWS.md scripts/0153-reports-to-zotero.py`,
  `git show c50fa866` (CLAUDE.md, scripts/README.md, 0156), `git diff 873291cb c925f883 -- data-raw/store_key_map.R`,
  and CLAUDE.md lines 280-312 and 350-353, scripts/README.md lines 262-296, and the 0153, 0275 and 0276 import sites.
- Diff and changed files read from git.

## What was checked

1. **NEWS.md resolution.** Compared with main's side (`^2`), the merge adds only the branch's "development version"
   heading and its one bullet. Compared with the branch's side (`^1`), it adds only main's `0.12.0` heading and its two
   bullets. Both entries are intact, neither is duplicated, and the headings run development version, 0.12.0, 0.11.2,
   0.11.1 and so on. No version heading appears twice. DESCRIPTION reads 0.12.0, which is main's. The branch never
   bumped it.
2. **The three auto-merged prose files.**
   - CLAUDE.md. The "outside Zotero storage" refusal names `fraser` (line 292). `fraser` is "the one store cred did not
     build" (304). `pine` and `peace` are cred-built from #375 and #376 (309). The layout entry for the key map
     (129-130) says it covers `fraser` alone. Main's #380 sentence on 0153 (352-353) is about which documents are
     filed and touches none of these.
   - scripts/README.md. The 0153 section reads coherently: main's "main PDF + data files" text sits beside the
     "Idempotent" bullet, which already said report ids are "read from parent items only". The branch's lines 27-29
     and 206-209 (pine and peace builds), 308, 315, 330 and 686-691 (0275 `merge-items`) agree with main's.
   - data-raw/README.md. Main added only the tuning_reports paragraph, which is unrelated. The branch's key-map
     paragraph (76-77) is unchanged.
   - Grepping main's added lines (873291cb to `^2`) for the old forms (`pine`/`peace` in the key map, the "three
     stores", `(fraser, peace, pine)`) finds hits only in `planning/`. Those are main's backlog rows, which expect move
     35 to make `peace` cred-built, and they agree with the branch. Outside `planning/` and `scripts/logs`, no tracked
     file still says 0153 files "all documents".
3. **Main's 0153 against what the branch relies on.**
   - Main's change since the merge base touches only 0153's docstrings, `DOC_RE` (#399) and one `continue` in
     `collection_reports()` that skips a top-level attachment or note (#380). It does not touch `api`, `upload`, `tok`,
     `BASE`, `GROUP`, `API` or `COLLECTIONS`.
   - I loaded 0275 through its importlib path with a dummy key, offline: `z.api`, `z.upload`, `z.tok`, `z.BASE`,
     `z.GROUP` and `z.API` all resolve. The signatures are `upload(parent_key, data, fname, ctype=None)` and
     `api(method, url, data=None, headers=None, raw=False, tries=6)`, which match 0275's calls.
   - `data-raw/store_key_map.R` still reads `COLLECTIONS` from 0153's source. The branch's edit kept its live-parent
     SQL, which leaves out attachments, notes and deleted items. So 0153's new docstring claim that the two define a
     parent the same way still holds.
   - #380 can only shrink 0153's ambiguous set, so the branch's NEWS claim that 0153 "finds no report ambiguous"
     stands.
   - `python3 -I data-raw/zotero_upload_check.py` (an in-memory fake with no network) reads "33 of 33 passed" on the
     merged tree, including (af), a standalone attachment, and (ag), xlsx and docx links. The working tree was
     unchanged afterwards.

## Clean
