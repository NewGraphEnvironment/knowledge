# Code check, round 3: backlog sweep 2026-12-30 (#560)

Read at branch head 63cf9080. `origin/main` was fetched during the round and holds nothing the branch lacks.

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 sections under `## Mechanisms` (table rows skipped), and "Documentation Staleness" and "A preview flag is only
  safe if it previews"; the other 23 sections not read.
- `code-check-r.md` (142 headings), `code-check-shell.md` (79), `code-check-spatial.md` (103): no section read. The diff holds one Python script and
  prose, and no index line of these three names a tool or shape it uses.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** planning/backlog.md:1274-1275 (batch 46), and #558's body, "To decide" 1, last paragraph — if the gate rides, the text gives #491
  four of #558's boxes and so leaves every other box to #558's code, which "lands first". Two of those cannot be done before the promotion:
  "`inst/method/settings.csv`: replace the `barrier_natural` row and add the leave-one-out rule" and "The methodology article's population section, and the
  `access_bt = 2` note in `CLAUDE.md`". They describe the published run. `vignettes/tuning-method.Rmd:479` says the tuning keeps sites "with no natural
  barrier to it downstream", which stays true of the published tables until #491 promotes. The settings table is printed in the same article from
  `method.rds`, and `tests/testthat/test-vignette-data.R:112-124` fails on a changed or added row until that bundle is rebuilt from the published run. So
  #558's session would put on the public site a gate the published numbers did not use, before both populations have even been scored and
  one chosen. Batch 46 already leaves the haul rule's own wording for "once it is the published build". Fix: in both places, give #491 those two
  boxes as well, or say "what describes the published run" passes to it with "what needs the new build". The files are on batch 46's Touches line already.
  **This hits a round 2 fix** (the list of what is #491's).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** #491's body, "The article's westslope cutthroat section", third bullet — "To bring it back, rerun `data-raw/access_gate_build.R`, then
  `data-raw/access_gate_tune.R`, each with the values it types from the published run brought up to date first". Updating typed values is not enough for
  the first script on this retune's build. It installs the build's own link and calls
  `link:::.lnk_pipeline_prep_obs_province(conn, loaded, schema, observations, excl)` (lines 161 to 168). That is the signature at the published build's
  commit (193cb8aa, 0.78.1). link changed it to `(conn, schema, observations, map, excl_filter)` in 09e8339d, first released in 0.84.0, and it is so at 0.126.0,
  so with any build of 0.84.0 or later the script stops at "the build's link could not make its inputs" (read from both versions, not run). Such a build
  also publishes its own `barrier_override_evidence`, which is what the script exists to make. Fix: say the build script's
  link call has to be rewritten, or that it should read the build's own table as #558 plans. The same sentence is a comment in `data-raw/vignette_method.R`
  (lines 613 to 615), outside this diff. The section is one round 2 changed; its record does not name this bullet.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** #491's body, the same list (and planning/backlog.md:1279-1281, which sends the session to it) — the list does not say what changes if the
  gate rides and its population is the one promoted. Two sentences of the section are then false, and no guard holds either:
  `vignettes/tuning-outcomes.Rmd:336` ("They leave out those it found above a natural barrier to the species") and `:351` ("The tuning leaves out the sites it
  finds above a natural barrier, so few visits to very steep streams does not mean few fish there"). The list's second bullet reaches only sentences a guard
  holds, and #558's plan names the methodology article alone. The bundle's script stops first, loudly: `data-raw/vignette_method.R` rebuilds the
  populations with `.tune_population()` and no gate (lines 543 and 578), so its group counts would not match the gated summaries, and the list
  names only the slope-class stop. `access_gate_build.R` would stop too, since it requires today's drop to be the published population (lines 423 to 430). Fix: add
  one bullet for that case, naming the two sentences and the two calls. **This hits a round 2 fix.**
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** #491's body, the same list, first bullet — "its bullet saying the published run's check 'did not fully hold its test data out' comes out"
  tells the session to drop the article's whole bullet whatever the new run says. Its first sentence ("Choosing from the records did not beat `link`'s definition
  on groups left out") still holds where the corrected check still points away, which a new evidence build can give. Then `nested` stays in
  `checks_away`, that pin still passes, "Four checks point against it" stays, and only three are listed: the one missing is a check against the choice. The
  guard's own comment says "the sentence goes then". Fix: the second sentence comes out with the `honest_dev_rec` pin; the bullet goes only
  where the check no longer points away. **This hits a round 2 fix.**
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

The shared mechanism, as I read it: each list was written for one outcome (today's population, the published build's link, a check that flips) and handed over
as if it covered the others.

## Instructions and predictions

| place | instruction or prediction | what decides it | verdict |
|---|---|---|---|
| Moves 80, 81 | open; 81 free once 79 is ticked | `free` on a copy prints #554 and #553 | right |
| Tracks | #558 needs a build of 0.93.0 or later, as the ones move 65 waits for will be | `R/link_lifts.R` selects `lift_rule`; link is at 0.126.0 | right |
| Order 46 | gate: does #558 ride | #558, "To decide" 1 | right |
| Batch 46 | the old load is kept whole, renamed aside first | #348, as round 1 read it | right |
| Batch 46 | the lookup needs the second arm before the evidence build | `R/link_barrier_dnstr.R` joins on the code alone; `R/link_lifts.R` has both arms; `0310` writes the columns | right |
| Batch 46 | asked by whichever is planned first | #558 and #491's gate both ask it | right |
| Batch 46 | "this move's state cell names #558 beside #162" | tried on two copies, beside #162 and alone: `list` keeps 65 `waiting`, `free` does not offer it | right |
| Batch 46 | an issue in `waits on` does nothing | the tool's header: "a number after `#` is an issue, not a move, and is ignored" | right |
| Batch 46, #558 | what is #491's if the gate rides | #558's boxes; `tuning-method.Rmd:479`; `test-vignette-data.R:112-124` | short: finding 1 |
| Batch 46 | if it follows, #558 waits on the promotion | the same in #558 | right |
| Batch 46 | the fix makes a sentence of `research/access_gate.md` false | "which today's filter misses (#491)" | right |
| Batch 46 | the promotion rebuilds the methodology bundle | `scripts/0335`, line 166 | right |
| Batch 46 | the outcomes article then stops at the cutthroat section | `wct-guard` pins `honest_dev_rec` | right that it stops; where `nested` flips for a key it stops earlier, at the setup chunk's `lost` pin (line 69), which #491 covers with "the article's guards name the keys that lost" |
| #491 | "Four checks" becomes three where `nested` leaves | the four bullets; `power` is told apart from them | right |
| #491 | the first bullet comes out | the guard's comment: "the sentence goes then" | wrong where the check still points away: finding 4 |
| #491 | read each other condition with the sentence it holds | the chunk's conditions | right for guarded sentences; two have no guard: finding 3 |
| #491 | the access-check paragraph leaves by itself | `vignette_method.R` sets `wct_gate` only where run, evidence and gate md5s match; the paragraph is empty for `NULL`, and `test-vignette-data.R:229-239` expects `NULL` | right |
| #491 | rerun the two scripts with typed values updated | link's signature at 193cb8aa against 0.84.0 and later | wrong: finding 2 |
| #491 | a pick off the class edges stops `vignette_method.R`; edit `wct_edges` | the loop at line 590 | right |
| Batch 99, #554 | re-read and revise in place; the citing files are not edited | no test or script reads the file's text; it is not in `QUOTED_DEFAULT` | right |
| Batch 99 | the table is reloaded before the next retune, so name the build a figure is on | #348 | right |
| Batch 100, #553 | keep three headings and the quoted sentence; three files lean on it | the bull trout rearing block and page name one heading by text; no test reads the file | right |
| Batch 100 | the evidence gate does not read its text | `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R` | right |
| #553, #554 | start with `/planning-init 553` and `554` | the Moves rows' umbrellas | right |
| #132 | #558's first question is in #491's gate too | batch 46 | right |

## 1. The round 2 fixes

The state cell, #557's closed record in its four places, and PR #563's paragraph are right against the tool, the issue's state and `scripts/0335`. Batch 46 and #491's
copy of it are the same text (`umbrellacheck 65` prints nothing). Batch 46, #558 and #132 agree on who asks, both orders and the link version, and batch 46
and #558 give the same four boxes. The findings are where they agree and are short.

## 2. Planning files

No statement found false that "What moved" does not cover. `findings.md` says the database was not read again, then, two paragraphs on, that it was after the go: both
are true in order. Counts of 3,459 words and 11 edits are under headings dated before the go.

## 3. The script and the tool

| check | result |
|---|---|
| `backlog_edits.py` on `origin/main`'s file | 12 edits, exit 0, `cmp` identical to the branch's file |
| second run | refuses, exit 1, file unchanged |
| `list` | open 49, 80, 81; waiting 11, 44, 65; no warning |
| `lanes` | 80 and 81 free against every open move, sharing the research index only with each other; no `UNKNOWN`; one `UNORDERED` pair, 44 and 65, not this pass's |
| `free`, `next` | #554 and #553; #554 |
| `unplaced`, over the frozen set | #560 alone, this pass's own |
| `tick`, each open and waiting move, on a copy | six clean ticks |
| `umbrellacheck` 65, 80, 81 | only `move 81 waits`, the accepted wait on ticked move 79 |

## 4. Private text

Every added line was searched for home and temporary paths, host names, local addresses and ports, database service names, credentials and tokens,
password-manager references, terminal session names and numbered references to other repositories (only the public ones link and wet), and
`data-raw/public_sweep.py` was run in `tree` and `commits` modes. No hit, bar round 2's own list of the kinds it searched.
