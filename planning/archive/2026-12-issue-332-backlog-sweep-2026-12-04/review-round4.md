# Code-check round 4: #332's backlog pass (branch at e07c9f3e)

## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`: 0 headings read in full. None of its index lines names a tool, shape or pattern this diff uses
  (the diff is markdown read by a shell parser and plan files); I ran one R script, `data-raw/bayesian_alignment_check.R`,
  unchanged, in a scratch worktree of `origin/main`.
- `code-check-shell.md`: 1 heading read, "Reading a file line-by-line drops the last line without a trailing newline"
  (the parser reads `planning/backlog.md` line by line; the file ends in a newline). The other headings were not read
  (none names a tool the diff uses).
- `code-check-spatial.md`: 0 headings read (no spatial tool, shape or pattern in the diff).
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms`, without the `|` table rows or the evidence
  blocks. Under "Rules that stand alone", only the index lines.

Index, diff and changed files read from file.

## Method

The population is files, not issues. The files are the substantive Touches of batches 42 to 45. `research/README.md`,
`CLAUDE.md`, `scripts/README.md` and `NEWS.md` are left out, because the new sentence in the Tracks paragraph covers
them. For each file I read what it states on `origin/main` (15a08d58, fetched 2026-12-04, about 17:10 UTC). I then
read every open issue's body: 86 issues, from `gh issue list --state open --limit 200`, with no word filter. For each
issue I asked whether its work would change what the file states. The in-flight branches' plans and diffs were read
too: `281-grayling-read-the-fiss-workbook-records` (PR #347), `307-backlog-move-23-two-new-literature-store` and
`11-quick-read-of-the-north-thompson-fish-pa`; the two CI branches touch no file here. I also ran the parser
(`list`, `next`, `free`, `lanes`, `prwaits`, and `unplaced` over all 86 open issues), and I ran
`data-raw/bayesian_alignment_check.R` on a scratch worktree of `origin/main`. "Ordered" means one of three things: a
`waits on` edge between moves (direct, or through a chain of edges); a written order in the backlog and the target
issue's body; or the issue's own body tying it to an ordered move.

## Enumeration: file × the open work that would change it

| file (move) | what it states that other work changes | issues whose work changes it | ordered? |
|---|---|---|---|
| `research/bayesian_alignment.md` (29) | the steps, settings and unkeyed-choice tables, which the check holds to `inst/method/{pipeline,settings}.csv` and to the line each anchor stands on in `R/tune_run.R`, `R/tune_score.R`, `R/tune_curve.R` and `R/grade.R`; prose code-line citations; the experiments it lists as still to run (#186, #203) | #263 (itself); #299 (move 27, batch 39); #211 (move 13: new settings keys); #203, #72, #63 (move 8: the anchor files; three rows read "should change (#203)"); #131 (a settings key; the `population_gate` anchor); #331 and #323 (baselines track: `R/tune_run.R` and `R/tune_score.R`, as #280 and #276 did); #186 (the pooled curve the file says is still to run); #85 (`R/grade.R` if its walk rewrite reaches it; the walk settings rows); #348, #349 (retune figures) | 27, 13: yes. Move 8: yes, through 8 → 27 → 29, though move 8's Touches do not name the file. #131: yes (written). **#331, #323, #186, #85: no.** #348, #349: filed after e07c9f3e, so next pass. **The check already fails on main (finding 2).** |
| `data-raw/bayesian_alignment_check.R` (29) | the anchor text in `choices` | #203 (move 8: `honest_nesting`, `curve_unseen_mode`, `fallback_no_prior`); #131 (`population_gate`: `in_range` replaced); #72 (move 8: `grade_gate` neighbourhood) | yes (8 through 27; #131 written) |
| `research/fdis_export.md` (29, 32) | Where it lives (v2 newest); the codes table's blocks; Placement; the site span and bcfishobs match; measured and modelled gradient; the workbook supplement | #266 (29); #333 (32); #322 (FDIS sorted both ways); #277 (codes-table row); #219's owed v3 upload (makes "Where it lives" stale; no edit planned); #246 (Placement figures only if a rerun is published); read only: #51, #71, #238, #289 | 29 → 32: yes. #322: settled at the gate, one after the other with 32. #277: after 29. **#277 and 32, #277 and #322: no (finding 5).** #219, #246: no edit planned |
| `research/habitat_thresholds_tuned.md` (29) | the published run's results, Method, Limits, the 1.96-SE table, the `knw_bcfishobs_match()` count; cited as "the method and the cross-species table" by seven species files | #267; #63, #72, #148 and the next promotion (move 8); #211, #90, #64 (move 13); #131 (its promotion); #85 and #162 (both bodies say they ride the next retune, move 8); move 32 (the match count); #348, #349 | yes (8 through 27; 13; #131 written; 32 waits 29). #348, #349: next pass. #331: #280's analogue (PR #341) did not edit this file. **The citer list is incomplete (finding 6).** |
| `research/minimal_network_tuning.md` (29) | the setup table; the first results section of the thresholds file | #70 step 3 and #132 member 4 (not yet filed; wait on fresh#257 or until reached); #348, #349 | nothing filed is unordered |
| `research/bull_trout_life_history.md` (30) | its quotes; "not in the collection (#209)" | #264; #209 (makes one sentence stale if access is granted; no edit planned) | yes / no edge needed |
| `research/grayling_life_history.md` (30) | its quotes | #292 (#281 writes `research/grayling_habitat.md`, not this file) | yes |
| `research/habitat_literature.md` (31) | the CH and BT thresholds; the heading move 30 cites | #311; read only: #63, #64, #331 | yes |
| `research/bt_spawning.md` (31) | Tracks 1 to 3; the gaps (Baxter papers, the Williston layer) | #326; #33 (Track 3); #209 and #199 (close a listed gap; no edit planned) | #33: yes (written, after 31) |
| `research/habitat_weights.md` (31) | the BT use curve and its weights | #327 | yes |
| `research/ip_models.md` (31) | the IP registry | #328 | yes |
| `R/bcfishobs_match.R`, a new `tests/testthat/test-bcfishobs_match.R` (32) | the match by collection id; the new match by species, date and distance | #333; #228 (reads the matcher); #131 (matches a visit to its own observation records by "location, date, species"); #238 (gives each record above a barrier "the survey behind it, from bcfishobs and the FDIS and FISS tables") | #228: yes (written). **#131, #238: no (finding 3).** |
| `scripts/0250-fiss-evidence.R` (32) | the method reading (`method_of()`); the species kept; the dedupe | #281 (PR #347); **#346** (one shared electrofishing reading with 0250's `method_of()`) | #281: yes (written). **#346: no, and placed nowhere (finding 1).** |
| `scripts/0310-evidence-build.R` (32) | the evidence build; its `knw_bcfishobs_match()` call (line 453); `in_range` and `barrier_dnstr` | #333 (if the signature changes); #131 (its access gate and leave-one-out on the match 0310 writes); #348 (flows); run only: #303, #349, #162, #246 | #131: no (finding 3). #348: next pass |
| `data-raw/README.md`, `NAMESPACE`, `_pkgdown.yml` (32) | the index of data-raw scripts; the exports and reference index | new scripts or exports from move 23 (`data-raw/kokanee_presence_rules.R`), move 26, move 27 (`_pkgdown.yml` articles), move 11 (#15's `knw_reach_*`), #131, #210, #323, #331, #346 | 23, 26, 27: yes. The rest are index lines, where merging `main` in settles the order, as the new sentence says of the other index files |
| a new `data-raw/workbook_bcfishobs_class.R` (32) | — | none | — |

Against the session's table (`planning/active/findings.md`, "Code-check: items `lanes` cannot see, enumerated"), this
read finds four things it lacks: #346 (not in its population: filed at 15:41 UTC, after round 2's enumeration);
#131's and #238's use of the matcher move 32 changes (it read #131 only for `0310` and the settings key); #186 (it read
#186 as citing a source); and the coupling of `research/bayesian_alignment.md` to the line numbers in `R/tune_*.R` and
`R/grade.R`, which is what reaches #323, #331 and #85.

e07c9f3e's own edits check out. The move 23 decision reads the same everywhere it is stated: the Verified paragraph,
move 23's row (`20, 22`), move 32's row (`23, 29`), batch 45, the bodies of #342 and #345, and `task_plan.md`'s
Decisions bullet. Every `lanes` CLASH has a `waits on` edge in one direction, except 23 and 29, 30, 31, which the
owner accepted. There is no cycle: 31 → 29 → 30; 29 and 23 → 32; and 13, 25, 26, 27 and 28 wait after them. The
parser refuses nothing. `next` gives #307 and `free` gives #307 and #342. The nine bodies the pass edited (#342 to
#345; the order lines on #322, #329, #33, #228, #131, #277 and #281; #70's row) hold no host name, home path or
private repository name.

## Findings

- **[severity: bug]** planning/backlog.md:66, batch 45 (planning/backlog.md:745-767), and #345's body: #346 is placed
  nowhere and ordered against nothing, yet move 32's own member now depends on it.
  - #346 was filed at 15:41:32 UTC, 70 minutes before e07c9f3e (16:51 UTC).
  - At 15:41:49 #333's body gained the task "Read the workbook effort through a fixed `knw_fiss_visits()` (#346)".
  - #346's work reads effort "by `0250`'s own reading (one shared function, not a second list)". So it edits
    `scripts/0250-fiss-evidence.R`, which batch 45 touches, as well as `R/fiss_visits.R`. It also moves the evidence
    recipe.
  - Line 66 lists the issues filed since the report ("#334, #337, #338 and #339 ... left for the next pass") and omits
    #346. `unplaced` prints #346.
  - Move 32 becomes `free` as soon as moves 23 and 29 tick. Its plan would then meet a prerequisite in #333's body
    that no move, single or written order carries.
  - #348 and #349 were filed 21 s after e07c9f3e, so they are the next pass's.
  - **Rule:** code-check.md "The probe is broken before the world is"

- **[severity: fragile]** planning/backlog.md:703 (batch 42), and the same text in #343's body: the batch names
  `data-raw/bayesian_alignment_check.R` as the fold's check but does not say the check fails on `main`.
  - Run on a scratch worktree of `origin/main`, the check prints `FAILED: 15 problems`. All 15 are choice rows whose
    cited line has moved: `R/tune_run.R` by 8 lines (PR #341, #280) and `R/tune_score.R` by 6 lines (PR #325, #276).
  - The pass checked its premises at 8bb4b42a, which is before #341 merged.
  - So the fold's session will meet 15 failures it did not cause, in a file it is folding.
  - The mechanism behind it: the file's choice table cites `file:line`, and the check holds each cell to the line its
    anchor stands on. Any edit above an anchor in `R/tune_run.R`, `R/tune_score.R`, `R/tune_curve.R` or `R/grade.R`
    therefore changes `research/bayesian_alignment.md`. Nothing in CI runs the check, which is how #276 and #280 left
    it stale.
  - After the fold, #331 and #323 (baselines track, the same files #280 and #276 edited) and #85 (speed track) can
    stale it again. None of the three is ordered against move 29.
  - #186 is also unordered. The file states its pooled-curve experiment as still to run ("#186 tests a pooled...",
    "What to try in the retune"), so #186's result revises the file.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** planning/backlog.md:123 (#131's order) and the access track's #238: #228 follows move 32 for
  the matcher; its two siblings do not.
  - #228 was ordered after move 32 because it "reads the Province's observations through `knw_bcfishobs_match()`, which
    move 32 changes" (line 776).
  - #131's body says its own part is "matching a visit to its observation records (location, date, species)". That is
    the match by species, date and distance that batch 45 builds. #131 also changes `0310`'s `in_range` and
    `barrier_dnstr` gate. Its written order is "after move 29" only, and move 32 also waits on 29, so nothing orders
    #131 and move 32.
  - #238 gives each record above a barrier "the survey behind it, from bcfishobs and the FDIS and FISS tables". That is
    move 32's workbook-to-bcfishobs class.
  - Either issue, started before move 32, builds a second matcher. Started after, it reuses move 32's.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** planning/backlog.md:756-757 and #345's body: the claim about callers is incomplete.
  - Both say "`scripts/0310-evidence-build.R` calls `knw_bcfishobs_match()`, so a change to its signature reaches it",
    as if 0310 were the only caller.
  - `data-raw/fdis_downstream_end_check.R:84` also calls it. That is the script behind `research/fdis_export.md`'s
    "The site span" figures, which batch 42 lists as a heading the fold keeps.
  - A changed signature breaks that script, and it is in neither Touches line.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** planning/backlog.md:130 and 787-790: three pieces of work edit `research/fdis_export.md` after
  the fold (move 32, #322 and #277), and the file orders only one pair of them.
  - #322 and move 32 "run one after the other".
  - #277 is ordered only "after move 29". Its own order line says moves 29 and 32 and #322 change that file, yet it is
    given no order against move 32 or #322.
  - The pass orders one pair of the three on the same grounds that apply to the other two.
  - **Rule:** none

- **[severity: fragile]** planning/backlog.md:698-702 (batch 42's list of what citers pin): for
  `research/habitat_thresholds_tuned.md` the list names only "Limits" and the 1.96-SE table.
  - Seven files say "The method and the cross-species table are `habitat_thresholds_tuned.md`":
    `research/{bull_trout,chinook_rearing,coho_rearing,grayling_rearing,rainbow_rearing,steelhead_rearing,westslope_cutthroat_rearing}_tuned.md`.
  - #267's body says the fold keeps "the cross-key answer only", and the gate decides how much stays.
  - If the method leaves the file, those seven sentences go false, and they are outside batch 42's Touches. Moves 8
    and 13, which also edit `research/*_tuned.md`, wait on move 29, so this gap is in the spec, not the order.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Noticed outside this diff, not this pass's edit: #219's body (owed upload task, `fdis_sites.csv` sentence) names a
machine of ours and a local worktree. That is a host identifier in a public issue.
