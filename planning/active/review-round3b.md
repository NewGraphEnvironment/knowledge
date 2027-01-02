# Code-check round 3, second half: claims 64 to 110 (#580)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under "Mechanisms" (table rows and evidence blocks skipped), then "Documentation
  Staleness", "An assertion that matches an interpolated value cannot see the claim around it", "A link to a repo-hosted artifact must
  be *tracked*, not merely present" and "Secrets in Committed Files". The other 21 of its 39 were read in the index only.
- `code-check-shell.md`: "Quoting", "Paths" and "git pathspec excludes: use the long form". The other 78 in the index only.
- `code-check-r.md`: "Copy a live SQLite database with its `-wal`". The other 143 in the index only.
- `code-check-spatial.md`: none of its 103; the diff uses no spatial tool. Headings read in the index.
- index, diff and changed files read from file (of the changed files: the backlog's header, Moves and Order rows, batches 104 and 105, the
  singles and closed lists, and the plan)

## Claims

"Main checkout" is the ignored `data/` of the repo's main checkout on this machine.

| claim | source opened | verdict |
|---|---|---|
| 64 move 85, #574 | Moves row 85, Order row 104, #574's body | held |
| 65 filed 2026-12-31 from the research-file check | #574: created 2026-12-31 19:11 UTC | held |
| 66 2,528 words, verified 2026-10-30, later additions | the research-file check, rerun: 2,528, 2026-10-30, flagged for age; the file's header | held |
| 67 status line calls the first archived run pending | `research/run_archive.md`, header | held |
| 68 285 rows | `data/archive_index.csv`, parsed | held |
| 69 249 objects, five runs, their evidence, one store, first 2026-10-30, 36 promotion events | the same: 249 `archived`, 22 `promoted` and 14 `superseded`; five `tune_run` names; one `rag_fraser` row; first date 2026-10-30 | held |
| 70 what to read the file against | each path exists; `inst/receipt/` holds seven declarations | held |
| 71 "What is kept, and where" lists runs and evidence only | that section; the `rag_fraser` row | held |
| 72 the sentence holds for a grade table's and an evidence build's receipt | the header's last clause; the receipts #160 and #165 wrote were trials and are not kept | held |
| 73 none of either in the index or under `data/tune/` | every field of the index; a listing of the archive prefix in the bucket; `data/` of every checkout of this repo beside this one, `data/fdis/` included | held |
| 74 three published sets have a `receipt.json` beside their manifest | a listing of every manifest and receipt under the bucket's `knowledge/` and `habitat/` | **false: a fourth** (finding 1) |
| 75 the three named | `receipt.json` answers 200 for each; `knowledge/fdis/v1` and `v2` have a manifest and no receipt | held for the three |
| 76 say which there are and which are still to come | as 74 | instruction; rests on 74 (finding 1) |
| 77 the issue also asks about five ignored folders on one machine | #574's body: the same five | held (see the note under the table) |
| 78 none archived; two kinds of file match; read 2027-01-02 | every file of the five by md5 against the index: `bcfishobs_fdis_match.csv` in two folders, `visits_species.csv` in one | held |
| 79 the two runs, the test, the two evidence folders | each `BT_rear_summary.csv`: `evidence_dir` and `evidence_md5` match the folders, four folds; link's minimal run is stamped three hours later | held |
| 80 no threshold rests on them; the research file; the script's defaults | `research/minimal_network_tuning.md`, "The four-group test"; `data-raw/minimal_network_check.R:27` and `:28` | held |
| 81 `derived_window` is the tuning script's input, on a load no longer published | `data-raw/chinook_window_tune.R:51`; the folder's `window_run.csv` names the build of 2026-10-24; wet's public manifest is now of 2026-12-27; `data-raw/chinook_window_evidence.R` needs that load in a database | held |
| 82 the file says of each what it is for | #574's last box | held, agrees |
| 83, 84 deletes and uploads nothing; the pull request lists | #574; the plan's decision | held, agree |
| 85 to 88 own umbrella, member #574 | #574 | held |
| 89 Touches | see below | held |
| 90 move 86, #575 | Moves row 86, Order row 105, #575's body | held |
| 91 filed 2026-12-31 | #575: created 2026-12-31 19:11 UTC | held |
| 92 1,224 words, verified 2026-10-31, later readings to 2026-12-19 | the research-file check, rerun; the file's header | held |
| 93 10.0.7 first, later logs silent, 10.0.11 installed | the archived plan of #127; both later logs, searched for a version; the installed application | held |
| 94 cred 0.17.0, the version measured and the latest | both logs; the installed package; cred's `main` | held |
| 95 rerun the check with Zotero open, keep its log | the script, which runs here (fixtures and interference only: pass, 1.5 s); it writes to the console, and its live part reads the database in use | held |
| 96 what to read the file against | each path exists and is a reader the file names, or holds one | held |
| 97 "Two parts the check does not reach" | every statement of the research file against the script and its log of 2026-12-06 | **false: at least two more** (finding 2) |
| 98 the two parts | the file's "An attachment row can be there before its file"; the script reads no attachment | held for the two |
| 99 three of those scripts act on that reading; a change is its own issue | every use of `syncState`, `storageHash` and `file_state()` in `R`, `scripts` and `data-raw`: the rule is written in the three; `0150`, `0280`, `0276` and the library triage reach it through them | held |
| 100 the instructions file repeats the main findings | `CLAUDE.md`, "Read `zotero.sqlite` from a guarded copy while Zotero runs" | held |
| 101 to 104 own umbrella, member #575 | #575 | held |
| 105 Touches | see below | held |
| 106 no single and no track member added | the diff of the singles list and the tracks paragraph: untouched | held |
| 107, 108 #571 closed, move 82's one member, PR #578 | #571: completed, 2027-01-01; PR #578 merged one second earlier, its body closes #571; Moves row 82 | held |
| 109, 110 #568 closed, move 83's one member, PR #577 | #568: completed, 2027-01-01; PR #577 merged two seconds earlier, its body closes #568; Moves row 83 | held |

Note to 77, no finding: both bull trout runs also have a half under `data/compare/candidate/`, with the same run names (about 280 MB, no file
in the index). The five are the issue's own list, so the sentence is true, but a list of what could go is whole only with those two.

## Also checked

- **Issue bodies.** #574 agrees with batch 104, and its second box carries finding 1. #575 agrees with batch 105 and does not say "two
  parts", so finding 2 is in the backlog file and `backlog_edits.py` only.
- **Touches, batch 104.** No test, script or generated file pins or is built from `research/run_archive.md`. It is named in `CLAUDE.md` (three
  pointers, which the move does not change) and in the research README's row. Complete.
- **Touches, batch 105.** The file is named in `CLAUDE.md`, the README's row and comments in `0270` and `0280`, and nothing pins or builds from
  it. The dated log name follows the earlier sections. Complete.
- **`task_plan.md`.** Its moves, batches, members, waits, decisions and the two closed moves agree with the backlog file. It says
  nothing of receipts or of what the check reaches, so neither finding touches it.
- **The script.** On `main`'s file it makes 6 edits, byte-identical to the file in the diff; a second run refuses, exit 1.

## Findings

- **[severity: bug]** planning/backlog.md:2645 (and `backlog_edits.py`, batch 104; #574's second box) — "three published sets already have
  a `receipt.json` beside their manifest" leaves out a fourth. The review map's grades, `habitat/review_grade/` in the same bucket, have had
  a `receipt.json` beside their `manifest.json` since 2026-12-29. This repo's `scripts/0326-review-grade.R` writes it through `knw_publish()`, held to
  `inst/receipt/review_grade.yaml`, one of the declarations the move is told to read. The set is private, so a probe of public addresses or of
  `knowledge/` alone misses it. The move is told to "say which there are and which are still to come", with a date, so the file would
  get a dated list that is one short, or put the review grades among those still to come. It is also the only set of grades that has one: the published
  grade set the file's table lists (`knowledge/habitat_grade/v1`) has no object in the bucket, so its receipt is still to come. Say four
  sets, name the review grades as the private one, and change #574's box to match. This is on a sentence reworded in round 2 (claims 72 to 76):
  the fix listed the public sets, not every set this repo writes a receipt for.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: bug]** planning/backlog.md:2669 (and `backlog_edits.py`, batch 105) — "Two parts the check does not reach" is short by at least
  two, and one is the statement the whole file rests on. (a) "Zotero 10 keeps `zotero.sqlite` in WAL mode: header bytes 18-19 read `02 02`": the
  script reads those bytes on its own fixtures only (`data-raw/zotero_copy_check.R:117`), and its live part prints file names, times and sizes,
  never the header. (b) "A plain read-only connection to the live file did not block": the live part opens copies, and the live file only with
  `immutable=1` (lines 86 to 96), never plainly. So a session that reads the file against the new log and rereads only the two named parts
  would put today's date and 10.0.11 on both without having read either, and a change in the journal mode is what #575 says it is there to
  catch. Name them too: the live file's header bytes and a plain read-only open, each read by hand with Zotero open. Or write "Parts
  the check does not reach, among them".
  - **Rule:** code-check.md "A proxy is not the property"
