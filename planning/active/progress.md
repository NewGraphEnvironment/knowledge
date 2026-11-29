# Progress — Backlog move 21: the dormant Zotero libraries merged and retired (#273)

## Session 2026-11-28

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `273-backlog-move-21-the-dormant-zotero-libra` off origin/main
- Scaffolded PWF baseline from issue #273 with the drafted phases
- Next: parked 2026-11-28; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#273 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `273-backlog-move-21-the-dormant-zotero-libra`,
parked 2026-11-28 by `/planning-init knowledge#273 park review`, branched from origin/main at 9eadc74.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[273-backlog-move-21-the-dormant-zotero-libra]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-273 273-backlog-move-21-the-dormant-zotero-libra and cd there
git checkout 273-backlog-move-21-the-dormant-zotero-libra   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data/zotero_library_triage.csv data-raw/zotero_library_triage.py data/zotero_library_merges.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- data/zotero_attachment_verdicts.csv data/detection_members.csv data/temperature_members.csv data/detection_additions.csv   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- scripts/0270-habitat-collection-build.py scripts/0153-reports-to-zotero.py scripts/0275-zotero-attachments-tidy.py   # plan files that moved on main since the park
git diff --name-only 9eadc74771f666a7ed3b85305eafb866ea593b16 origin/main -- scripts/0276-zotero-libraries-merge.py scripts/README.md research/zotero_libraries.md CLAUDE.md   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
One exception: anything task_plan.md lists under its "## Open decisions" heading is not
settled. Ask me each before the phase that needs it, move it to the decisions once I
answer (when the last item moves out, delete the heading), and write a fork you meet
yourself under that same heading.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```

## Phase 1, 2026-11-28
- Members check FREE (#251). Triage re-run on m1 (m4's Zotero lacks three satellite groups): unchanged from
  2026-11-21. No merge row is held under another title; every stored file on disk with its md5; no notes or
  annotations to carry.
- Al answered the four open decisions (all as recommended). Personal-library triage filed as #295; #251's and
  #273's bodies point at it.
- Commits: f2fc4175 (re-run, decisions); the #295 tick rides in Phase 2's commit.

## Phase 2, 2026-11-28
- `scripts/0276-zotero-libraries-merge.py`; `data/zotero_library_merges.csv` (51 copy, 12 upload rows); the triage
  script's same-document rule and per-group ready lines; `0153`'s `upload()` takes a content type, which `0275` passes.
- Phase 4's file comparison ran first (read only), so the driver's upload action carries only what it needs to.
- Dry run on m1: 63 rows, 0 failed, no copy already made. Input guards proved on mutated inputs.

## Phase 3 (and Phase 4's uploads), 2026-11-29 UTC
- Live `0276` on m1 (00:05 to 00:09 UTC): 51 items copied, 12 uploads, 62 of 63 rows clean. The upload to
  `CBDKDPST` (JR4N7733) failed with a server 500 at the file-authorization step, leaving an attachment with no file;
  the driver refused it as designed. Trashed the empty attachment (`MEQKH29P`) and re-ran the row: held.
- Second full run: all 63 rows `copy exists` / `held` / `note present`; nothing copied, uploaded or added.
- Triage file: 51 merged rows now hand `present` naming their copies; the two partial uploads and F9AFFPEF carry
  `same document:` reasons; 12 more rows decided the same document from Phase 4's comparison. Three `replace` rows
  appended to `data/zotero_attachment_verdicts.csv`, files staged on m1 under the ignored `data/rag/pdf/`.

## Phase 4 and the end of Phase 3, 2026-11-29 UTC
- `0275` live on m1: three `replace` rows (Evans et al. 2017's typeset paper; Bell's third edition onto the 1991
  record, which held the 1986 printing, while the central library keeps a separate 1986 item `8N4AAI5S`; the later
  revision of the Word file); added `STARGQ26 N6NVWWHX TGGJWK3M`, trashed `84JPQ62P H93U3PAU YD6W7HYD`.
- The truncated title: the copy `2XWNH9QF` was a book titled with the title's last words and four of eight authors;
  a `patch` row set it from its PDF's first page (Solà et al. 2011, Limnetica 30(2): 273-292).
- Triage re-run after sync: every group reads "ready to retire"; `--check` current; 0 file-lacking rows.
- 26 detection keys appended to `data/detection_members.csv`, the thermal review's to `data/temperature_members.csv`.

## Phase 5, 2026-11-29 UTC
- Store list derived from the collections of every central item the merges, uploads, replacements and patch touched,
  against `scripts/README.md`'s build lines: `statistics` (73PNRGJF, LP4R4VYR, Z7JP8UN2), `temperature` and
  `habitat_modelling` (SW2RXUJC; RXNFPBPH). `Fisheries/Fish Passage/*`, `regions/kootenays`, `species/sockeye_kokanee`,
  `Fisheries` and `methods/*` feed no store.
- On m1, Zotero quit with a 0-byte `-wal`; each store pulled into the worktree's `data/rag/` and updated with its whole
  build list (cred 0.8.1): statistics 38 -> 68 documents, temperature 54 -> 55, habitat_modelling 463 -> 465; none
  dropped. Pushed; each manifest md5 matches its local file. The first push ran from a detached worktree and recorded
  `branch: HEAD`; re-pushed from the issue branch, so the entries name it (their `head_sha` is 04bafa87, the branch's
  commit m1 had fetched, which the stores' inputs had reached).
- Queries (hybrid, every row `method hybrid`): statistics returns lahoz-monfort_etal2016Statisticalapproaches,
  temperature mayer_etal2024Thermaltolerance, habitat_modelling shrimpton_heath2003Census (the chinook Ne paper).

## Phase 6, 2026-11-29 UTC
- Al deleted 2796581 on zotero.org (the API answered 404 for it from about 01:13 UTC; 200 before) and kept 2517476,
  the collaborator's shared group. Al's account was already out of 2769586, 2796596 and 4573988; their local copies
  were removed from m1's Zotero. m4 holds only 2517476 and the central library.
- `RETIRED` lists the four with 2026-11-29; `KEPT` names 2517476. On m4 the triage carries the four, reads 2517476
  "kept, every row held", and `--check` reports the file current. On m1, whose Zotero still held a local copy of the
  deleted 2796581 at 02:14 UTC, the script refuses, as designed, until that copy is removed.
- `research/zotero_libraries.md` revised to the outcome; `CLAUDE.md`, "One Zotero library is the source", says the
  four are retired and the fifth kept.

## Review, 2026-11-29 UTC (`/code-check branch`, five rounds)
- R1: 4 findings (same-document row held at central_file `none`; a library count; two prose over-claims), fixed ae0d9f44.
- R2: 2 (inside R1's fix: `other` is not "the named copy holds a file"; the judged-files limit, accepted and
  documented), fixed e1859027.
- R3: 3 (inside R2's fix: a live test refusing retired groups' frozen rows; summary wording; the KEPT label), fixed
  297f49d8.
- R4: 2 (inside R3's fix: early return on frozen `same`/blank hid a lost file; a docstring refusal the code could not
  make), fixed 5cadde36.
- R5: re-walked the enumeration of every read of the triage columns, RETIRED and KEPT and the prose about them, 57
  rows: 56 match; row 54, a research sentence R4 added, widened the warning to every carried row, cut back to the
  docstring's same-document scope and checked against the two warnings' code. Ended by that enumeration.
