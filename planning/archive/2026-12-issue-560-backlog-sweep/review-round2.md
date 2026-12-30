# Code check, round 2: backlog sweep 2026-12-30 (#560)

Read at branch head cd57f96e. `origin/main` moved during the round: PR #563 merged 2026-12-30T06:27:52Z (1eb18c6e) and closed #557. Its text was
read on `origin/main`.

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 sections under `## Mechanisms` (table rows and evidence blocks skipped), and "Documentation Staleness" and
  "A preview flag is only safe if it previews"; no other section read.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no section read. The diff holds one Python script and prose, and no index line of
  these three names a tool or shape it uses.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** planning/backlog.md:1277-1280 (batch 46; the same in #491's body) — the batch says what the promotion has to do for the
  outcomes article's westslope cutthroat section, "whose build stops until it is done, is listed in #491's body". That list is short by a guard and a
  sentence. #491 says the build stops until the first item is done (the "did not fully hold its test data out" bullet and the `honest_dev_rec` pin come
  out). In the merged article (`vignettes/tuning-outcomes.Rmd` on `origin/main`, chunk `wct-guard`) the same `stopifnot()` also requires
  `checks_away` to be exactly "nested; curve_gate; power; fdis_inside; bcfishobs_lift", and the prose says "Four checks point against it". #491's own
  table says the corrected nested check has cutthroat beating `default` (1,419.3 against 1,428.8), so `nested` leaves `checks_away` where that verdict
  holds: the build still stops after the listed step, and "Four" is wrong once the bullet goes. The chunk also pins what the visits show (one catch in
  the Kettle River group alone, the two groups with a much lower share, a share that falls class by class), which a new evidence build can move. Fix:
  add to #491's list that the `checks_away` pin and the count of checks change with the bullet, and that the chunk's other guards and the sentences
  they hold are re-read on the new run; and have the batch say the list is a start, not all of it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** planning/backlog.md:1272-1273 (batch 46; #558's body says "#491 waits on it") — "this move's row gains a wait on it" does not
  say which cell, and the natural one does nothing. The `waits on` cell takes move numbers; #558 is a track issue with no move, and the tool that reads
  the table ignores a number after `#`. Tried on a copy: with row 65 `open` and `68, 69, #558` in that cell, `free` prints
  `/planning-init #491`, so the retune would be offered as free before #558's code landed. The wait works only in the state cell, beside the one
  on #162, which is how that track issue is held today. Fix: say "this move's state names #558 among what it waits on, as it names #162".
  - **Rule:** code-check.md "A guard that fails toward pass"
- **[severity: fragile]** planning/backlog.md:1272-1273 and #558's body, "To decide" 1 — if the gate rides, the retune waits on #558, and only #558's
  "retune and promotion" pass to #491. Two other boxes of #558's plan can be done only on the evidence build batch 46 makes: "Before and after for every
  key on one evidence build", and the bull trout one that ends "Confirm on the new build". A session that plans #558 first and takes its plan as
  written cannot finish it before that build, while #491 waits on #558: each waits on the other. "#558's code lands first" points at the way out but does
  not say who does those two. Fix: in both places, give the before and after and the check on the new build to #491 with the retune.
  - **Rule:** none

None of the three touches a line an earlier round changed.

## What was checked

### 1. Acting on it cold

| case | read | result |
|---|---|---|
| (a) #554 | `research/modelled_discharge.md` whole, against wet v0.17.3 (`research/water_balance_method.md`, `research/discharge_publish.md`, `data/checks/gauge_monthly_compare_20260717.txt`, NEWS) and link v0.126.0's `config.yaml` files | every listed statement is right, and no instruction is wrong. What the list leaves out ("among others") is found by the re-read it asks for: the parts count (512 now), 157,112 segments under the cut (the file has 222,906), and the build the published grades were made on. The file's "within 5 % in the other months" for the balance still holds, so "most of that part has moved" is right |
| (b) #553 | `research/habitat_literature.md` whole; every tracked file outside `planning/` and the logs that names it; wet, link, fresh and others beside this checkout | the constraints hold: the three headings, the quoted sentence and the three files. No test reads the file and no other repository searched names it. The bull trout pages that also point to it name no heading, and need only that the spawning gradient and width stay, which the third heading keeps |
| (c) #491 | batch 46 whole and #491's body whole | the new text fits the older text. "#162 is the last of this move's waits to land" stays true if the gate rides, since #558's code comes before the evidence build. The findings above are the exceptions |
| (d) #558 before and after | #558, #132, the Tracks paragraph, batch 46 | after: it waits on the promotion, said in both places. Before: the second and third findings |

`knw_link_barrier_dnstr()` has three callers: `scripts/0310-evidence-build.R`, `scripts/0294-ch-mad-build.R` and `data-raw/grayling_workbook_use.R`. The
fix reaches the last two only when they are next run, and grayling has no visit above such a barrier.

### 2. Older text made stale

Every line of `planning/backlog.md` naming #541, #547, #549, #131, #557, #558, moves 78 and 79, their files or the flow at the segment was read. Outside
the added lines they sit in dated Verified paragraphs, ticked rows and ticked batches. No open move's row, batch or Order row, no line of the Tracks
paragraph and no single is made false.

### 3. The state now

- PR #563 is merged and #557 closed. The added text reads right: "is built in PR #563" and "lands first" are both met, and "the one pull request open at
  the go" is dated. `planning/backlog.md` was not touched by it, so the merge of main brings no conflict there.
- #557 is in the frozen set and is now closed, so the next re-read will print it. The "Closed and transferred" list, which names the others that closed
  since the last report, does not name it yet. Nothing misleads while it is missing.
- #429 and #162 are open, no pull request is open, and neither #553, #554, #558 nor #491 has a branch on origin.
- wet's newest release is 0.17.3 and link's is 0.126.0. wet's move for routed flow at the segment is still waiting there.

### 4. `backlog_edits.py`

Over `origin/main`'s file as it stands after PR #563: 12 edits, and `cmp` finds the result identical to the branch's file. A second run refuses, exit 1,
checksum unchanged. It counts each anchor on the text as edited so far, and writes once, after the last anchor has matched, so a refusal writes nothing.

### 5. `planning/active/`

- Private text: searched for home paths, host names, local addresses and ports, credential and password-manager references, terminal session names and
  references to private repositories (every numbered one is to link, wet or this repository); and `data-raw/public_sweep.py` in `tree` and `commits` modes. No hit.
- Statements: none found false for its date. Those that call PR #563 open are under dated headings.
