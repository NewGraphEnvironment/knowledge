# Code-check round 3 (#280), branch 280-grayling-propose-link-s-default-from-the against origin/main 62c33fd1, at 20f5df5d

## Checklist read

- code-check-python.md: in full. The diff has no Python.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, without their table rows. No standalone rule read.
- code-check-r.md: read 9 headings: "`strsplit()` drops a trailing empty field, so a trailing separator vanishes";
  "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never
  fires"; "A `skip_if_not()` skips only its own `test_that()` block"; "Tests that silently do not run"; "Under `R CMD
  check`, tests run from a temp dir against the INSTALLED package"; "CSV whitespace: `trim_ws` and `strip.white` do not
  do what the name suggests"; "`normalizePath()` renames through a symlink and returns a missing path as it was";
  "`paste()` with a zero-length argument returns length ONE, not zero"; "A `data-raw/` script must load the source
  tree, not the installed package". The other 127 were not read.
- code-check-shell.md, code-check-spatial.md: no heading read. The diff has no shell script and no spatial code.

## Mechanism

One shared assumption produced every earlier finding and the ones below: **a statement or check was written from the
member of its population the author had in mind, then stated over the whole population.** In prose, a summary carried
one case's truth onto a set holding other members: "low gradient" from rows 1194-1197 onto 1193; "every pick" from the
one-SE `default` picks onto the 1.96-SE picks; "each pick two parts" from the `default` pick onto the flow pick;
"retuned" from the minimal-network DEV run onto #92's repick; the season onto the code's BT-only response; and, this
round, "no source gives a MAD" from "no source gives a MAD *limit*" onto rows 1278 and 1279. In code, one member's
failure or absence was folded into a state that covers the set: any `git` failure (a `~` path, a quoted path) read as
"no tag"; an untracked script read as a clean tree; a trailing empty field read as no field; and, this round, one row's
absent tag skips the value check of every row. A third reach is the copy: a filed text pinned at one commit (link#580's
evidence links, the logs' md5s) keeps that commit's members after the fixes change them.

Where it reaches in this diff: every quantified sentence in the five prose files, the six register notes and
link#580 (enumerated below); every helper that returns NULL or `character()` for "not there"
(`.knw_link_default_at()`, the test's skips, `tune_table_compare.R`'s pick sets, the per-key `grid_args` split); and
every artifact that names a commit or md5 (link#580's links, the logs' headers).

## Findings

- **[severity: bug]** tests/testthat/test-baselines-register.R:35-36 — one row with an absent tag skips the value
  check for every row. `no_tag` collects every version whose tag `.knw_link_default_at()` cannot resolve, and
  `skip_if(length(no_tag) > 0, …)` ends the whole `test_that()` block, so the `expect_identical(.knw_baselines_check(r,
  link_repo =), character())` that holds the other rows never runs. Probed in a detached worktree with the link checkout
  given absolutely: the register with `rear_mad_min`'s value set to 0.5 (link holds 0.021 at v0.104.0) and
  `spawn_mad_min`'s `link_version` set to `0.10.4` (well formed, no such tag) gives the block `skipped TRUE, failed 0`;
  the first block passes too, because `0.10.4` is a valid version string. So a typo'd version, or a row naming a link
  release the local checkout has not fetched, hides a wrong value on any other row. `.knw_link_default_at()`
  (R/baselines_register.R:22) also returns NULL for every non-zero `git rev-parse` status, so a path that is not a git
  repository (status 128, measured) or a missing `git` (127) reads as "lacks tag(s)" and skips the same way. CLAUDE.md
  ("holds each row with a version to link's `default` at tag `v<version>`"), NEWS ("holds every row with a version")
  and grayling_habitat.md:89-90 state the hold without the condition. Fix: check the rows whose tags resolve and skip
  (or report) only the others, e.g. `expect_identical(.knw_baselines_check(r[!r$link_version %in% no_tag, ],
  link_repo = link_repo), character())` before a skip naming `no_tag`; and return NULL only for status 1, stopping on
  any other status.
  - **Rule:** code-check.md "A guard that fails toward pass"; code-check-r.md "A `skip_if_not()` skips only its own
    `test_that()` block"

- **[severity: bug]** link#580 body (the filed issue; local copy link580.md:24) — the two evidence links pin knowledge
  commit 45009ad3, which predates both review rounds' fixes. At 45009ad3 `research/grayling_habitat.md` still says the
  reviews call rearing habitat low gradient "(rows 1193-1197)", "No score moved and no pick moved, on the published
  tables … or on #92's", "Each pick sits two parts from them", "where every pick already was" and "Summer electrofishing
  records no spawning, so the tuning has no response"; and the register's first note carries the 1193 error (`git diff
  45009ad3 HEAD -- research/grayling_habitat.md inst/method/baselines.csv`). The issue's own text was corrected in round
  2, but a link maintainer following its "Evidence and rows" reaches the five statements rounds 1 and 2 found false.
  The commit stays reachable after a merge-commit merge, so the links will not 404; they will keep resolving to the
  wrong text. Fix: re-point both links at the branch's final commit (or main's merge commit after the merge) and say in
  the body that they were re-pointed.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: bug]** inst/method/baselines.csv:4 (note: "No source gives a MAD.") and research/grayling_habitat.md:83
  (rests on: "no source gives a MAD") — rows 1278 and 1279 give rivers' long-term mean daily flow where fry were
  caught: the Table River's estimated average daily discharge, 12.9 m³/s, and the Parsnip's mean daily flow 1985-1995,
  142 m³/s, which is its mean annual discharge. Their notes, unlike 1276, 1277, 1280 and 1281, do not say "not MAD", and
  the same file's MAD section (line 282) reads them as "a river's mean daily flow where fry were caught". What no source
  gives is a MAD *limit*, which is what line 35, line 282 and link#580 ("as a limit") say. The compression dropped the
  qualifier, as round 1's row 1193 did. Fix: "No source gives a MAD limit" in both places (the note edit moves the
  register md5 again; the logs name ee704ec6, where c28a3e8c is recoverable).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression runs both ways)

- **[severity: bug]** link#580 body, first paragraph: "with rearing limited to 3.49 % where the capture records find
  grayling to 5.49 %". The capture records find grayling above 5.49 %: 2 of 152 visits at 5.49-8 % and 5 of 49 at
  8-12 % (`data/gr_use.csv`), and the issue's own next section cites sites holding grayling on segments to 6.96 % (row
  1263). What holds to 5.49 % is the catch rate. Fix: "where the capture records' catch rate holds to 5.49 %".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/baseline_anchoring.md:116 — "Retuned from it, on the published run's evidence (…) and
  from each saved table (`data-raw/baseline_repick.R`)". Round 2's finding (#92's reading repicked, not retuned) was
  fixed in grayling_habitat.md, NEWS and link#580 but not in this sibling: #92's table was repicked from its saved
  scores, and the minimal table was retuned once (DEV) and repicked once. The result the sentence reports holds (every
  row's pick, distance and parts unchanged, from the repick log and both anchor logs). Fix: "Retuned from it on the
  published run's evidence (…), and picked again from each saved table (…)".
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness" (a fix reaching one copy of a
    restated claim)

- **[severity: nit]** link#580 body, last paragraph: "These are `default`'s width-based floors." The table above it
  holds six values, two of them gradient maxima and two MAD minima (`rear_mad_min`, `spawn_mad_min`), so "these" is
  not width-based floors. If the intent is that `default`'s rule sizes streams by width where `default_tuned` sizes them
  by MAD, say that.
  - **Rule:** none

## Round 2's fixes, re-checked

- `shQuote(path.expand(link_repo))`: a `~` path resolves (the clean check returned 0 problems with the link checkout
  given absolutely; round 2 probed `~`). The NULL return still covers every non-zero status (finding 1).
- grayling_habitat.md:64-69 (the flow pick one part on the published tables, two on #92's): holds against the repick
  log's `flow_moved_allowed` (1 exception; 2 size+exception) and both anchor logs.
- The spawning cause (lines 72-74): holds against R/spawner_evidence.R:40 ("defined for BT only") and the DEV log line
  1725 (`GR_spawn: no_response`).
- "Retuned on the published network, repicked from #92's": holds in grayling_habitat.md:58-61, NEWS and link#580; not
  in baseline_anchoring.md:116 (finding 5).
- Log provenance: the repick log and the proposed anchor log name 14bba1bc, and the proposed DEV log names ee704ec6;
  `git diff --stat 14bba1bc HEAD -- R data-raw inst scripts/0320-tune-run.R` is empty, and the register's md5 is
  c28a3e8c at 14bba1bc, ee704ec6 and HEAD. `baseline_repick.R`'s dirty check now counts untracked files.
- The trailing `;`: `grepl("(^|;)\\s*(;|$)", …)` fires on `a;`, `;a`, `a;;b` and `a; `; the test holds `a;` and `;a`.

## Enumeration: every sentence the diff wrote or changed

### CLAUDE.md

- C1 "Beside it, `inst/method/baselines.csv` (#139, #280) is the baselines register: one row per species × stage ×
  part … with the link version that holds it (or `proposed`), its sources (…), purpose and standing" — holds (the CSV's
  columns; the source forms match `.knw_baselines_check()`'s `ok_form`).
- C1 cont. "`test-baselines-register.R` holds each row with a version to link's `default` at tag `v<version>` in the
  checkout `LINK_REPO` names (default `../link`)" — does not hold when any row's tag is absent: the whole check skips
  (finding 1). The default path holds (`file.path(root, "../link")`).
- C1 cont. "and `0320 START=register` (DEV only) reads the tuning's start from it" — holds (0320:163-168, 357-406).

### NEWS.md

- N1 "The baselines register … one row per species, stage and part of `link`'s `default` rule we stand behind, with
  the `link` version that holds it or `proposed`, what it rests on, whether it is a biological limit or a screening
  choice, and its standing." — holds (CSV columns; `purpose` ∈ biological/screening).
- N2 "Grayling's six rows are the first: rearing streams to 5.49 % rather than 3.49 % and spawning streams from 3 m
  wide rather than 4 m are proposed to `link`, and the other four values are kept." — holds (register; link's GR row at
  v0.104.0: 0.0249, 4, 0.2, 0.0349, 1.5, 0.021).
- N3 "`tests/testthat/test-baselines-register.R` holds every row with a version to `link`'s `default` at that version's
  tag and every cited source to the table it names." — first half does not hold when any tag is absent (finding 1);
  second half holds for `literature_evidence:` and `gr_use:` (resolved to a row), `hagen_segments` (file existence
  only); `start` and `borrowed:` name no table and are checked by form only.
- N4 "`scripts/0320-tune-run.R` takes `START=register` (DEV only) to read a key's start from the register while keeping
  the published grid, through per-key entries in `knw_tune_run()`'s `grid_args`" — holds (0320:383-403; DEV log: "the
  grid's 7740 rules are those from link's default").
- N5 "`data-raw/baseline_repick.R` gives the same picks from a saved table, and `data-raw/tune_table_compare.R`
  compares two tuning tables." — holds (repick log minimal/register = DEV proposed picks, compare log).
- N6 "Retuned from the proposed start on the published network, and picked again from #92's saved full-network table,
  grayling rearing's picks do not move (`research/grayling_habitat.md`)." — holds (compare log proposed-vs-control;
  repick log `published_92` rows).

### research/README.md

- R1 grayling_habitat.md row, changed tail: "the baseline proposed from it (#280: rearing to 5.49 %, spawning from 3 m,
  the other four kept, each a row of `inst/method/baselines.csv` with its source, purpose and standing) and grayling
  rearing retuned from it, which moves no pick" — holds (register; compare log).
- R2 baseline_anchoring.md row, changed tail: "grayling rearing's "before" and "after" for the proposed baseline (#280:
  the same picks, distances and parts)" — holds (repick log; both anchor logs).

### research/baseline_anchoring.md

- B1 header "**Verified:** 2026-11-04; grayling rearing's "after" 2026-12-04 · **Issues:** … and #280 (grayling's
  baseline from #140's evidence, read against the "before" below)" — holds (log dates, UTC).
- B2 "The proposed baseline (`inst/method/baselines.csv`) moves the rearing gradient to 5.49 % and keeps the width
  floor of 1.5 m and the MAD floor of 0.021 m³/s, so its start is `width>=1.5|g<=0.0549|none`." — holds (register;
  repick log `default` register rows).
- B3 "Retuned from it, on the published run's evidence (…) and from each saved table (…), every row of the table above
  stands: the same picks, the same distances and the same parts from the best." — the result holds (repick log, both
  anchor logs); "retuned … from each saved table" does not hold for #92's (finding 5).
- B4 "On the minimal network the new start is the pick and inside the region (9.3 behind, SE 10.9)." — holds (repick
  log: minimal/register `default_in_region` TRUE, 9.342027 / 10.942872).
- B5 "On #92's tables it stays outside (10.0, SE 5.5), and the pick is one part from it, the size." — holds (FALSE,
  10.017714 / 5.539116; `width>=2|g<=0.0549|none` against `width>=1.5|g<=0.0549|none`).
- B6 "The start now carries the one-SE picks' gradient, but it chooses no less: the width floor and the exception the
  best carries are still set by the start (logs …)" — holds (all four one-SE picks at `g<=0.0549`; `rec_moved_allowed`
  2 size+exception from both starts on both readings).

### research/grayling_habitat.md

- G1 "**Verified:** 2026-11-26 (the evidence); 2026-12-04 (the proposed baseline and its retune)" — holds.
- G2 "**Issues:** #140 (this evidence), #280 (the proposed baseline and its retune) and #139 (the baseline review); the
  FISS workbook records are #281" — holds.
- G3 "the baseline: `inst/method/baselines.csv`, `data-raw/baseline_repick.R` and `scripts/0320-tune-run.R`'s
  `START=register` (logs `scripts/logs/habitat/20261204_*`)" — holds.
- G4 "**Status:** evidence gathered; a baseline proposed to link (#280), not yet adopted." — holds (link#580 open; link
  v0.104.0 holds 0.0349 and 4).
- G5 "This file gathers what can stand behind them, and its section "The baseline we propose" (#280) reads a baseline
  from it." — holds (section "The baseline we propose, and what the retune says").
- G6 "We propose two changes to link's grayling `default` and keep its other four values." — holds.
- G7 "Rearing streams run to 5.49 % rather than 3.49 %, the one change the evidence carries firmly: the catch rate
  holds to 5.49 % and falls at 5.49-8 %, and sites holding grayling sit on segments to 6.96 %." — holds (`gr_use`
  ratios to 3.49-5.49 % hold 1; 5.49-8 % 0.124 (0-0.312); row 1263 Present 0.00-6.96).
- G8 "Spawning streams start at 3 m wide rather than 4 m." — holds.
- G9 "That rests on one constructed channel 3 m wide that drew spawners, so it is a placeholder: no source gives a
  minimum." — holds (row 1203 quote and note).
- G10 "The spawning gradient (2.49 %) stays, grounded in sources that place spawning on low gradients and in Hagen et
  al.'s spawning segments." — holds for rows 1191, 1192, 1255 and the segments log (99.7 %); the register also cites row
  1190, which says medium, and this sentence names only the low ones (not a false claim; noted).
- G11 "The rearing width and both MAD floors stay as placeholders, because nothing gives a better number." — holds.
- G12 "Each value is a row of the baselines register (…), with what it rests on, whether it is a biological limit or a
  screening choice, and its standing." — holds.
- G13 "The tuning keeps every rule whose held-out score is within one standard error (SE) of the best, a set the data
  cannot rank, and picks the one closest to its start, link's `default`." — holds (R/tune_repick.R:50-52).
- G14 "So the start chooses among equals, and a better start should choose less." — holds (statement of method).
- G15 "We retuned grayling rearing from the proposed start on the published run's evidence (link's minimal network): no
  score moved and no pick moved." — holds (compare log proposed-vs-control: 0 differences, same picks).
- G16 "On #92's tables (the full network, published until 2026-11-04) we picked again from the saved scores, which a
  start does not change, and no pick moved there either." — holds (repick log `published_92`).
- G17 "What changed is where the start sits." — holds.
- G18 "On the published tables the proposed `default` is itself the pick, one of the rules the data cannot tell from
  the best, where link's current one is not." — holds (`default_in_region` TRUE register, FALSE link).
- G19 "On #92's tables it is still outside them." — holds.
- G20 "The best rules on both readings carry a near-river exception (a river of 50 m³/s within 500 m)." — holds
  (`Q50@D500`, R/tune_grid.R:106 `Q%g@D%g`).
- G21 "The pick from either start sits two parts from them, the width floor and the exception, as it did before; the
  pick from the flow start sits one part from them (the exception) on the published tables and two on #92's." — holds
  (repick log anchoring block).
- G22 "The proposed start moves the gradient to where every one-SE pick already was, so it says nothing about the width
  floor or the exception." — holds.
- G23 "The rearing gradient rests partly on the capture records the tuning scores." — holds (`gr_use` is on the
  tuning's GR rearing population).
- G24 "That use was decided at #280's plan gate, and it means the retune agreeing with that gradient is no independent
  check of it." — holds (#280 body, Decisions, 1: a).
- G25 "Spawning is not retuned." — holds.
- G26 "The tuning's spawning response is spawner evidence read from the maturity of the fish caught, which it reads for
  bull trout alone, so grayling spawning has no response (`GR_spawn` is `no_response`), and the three spawning values
  rest on the literature and Hagen et al.'s segments alone." — holds (R/spawner_evidence.R:1,40; DEV log line 1725).
- G27 table row rearing gradient — holds (gr_use; row 1263; rows 1194-1197 low, 1193 medium).
- G28 table row rearing width — holds (row 1272 Present 0.96-43 m wetted; row 1215; any-fish ratios 0.215, 0.149).
- G29 table row rearing MAD, "no source gives a MAD" — does not hold (rows 1278, 1279; finding 3); "the low catch rate
  under 0.021 m³/s goes with few visits catching any fish" holds (gr 0.314, any fish 0.143).
- G30 table row spawning gradient — holds (rows 1190, 1191, 1192, 1255; segments log 99.7 %).
- G31 table row spawning width — holds (row 1203).
- G32 table row spawning MAD — holds (rows 1223, 1224, 1225 and their "not MAD" notes).
- G33 "Row numbers are data rows of `data/literature_evidence.csv`." — holds (read.csv row N is each cited row).
- G34 "'In link' is the link version that already holds a value, which `tests/testthat/test-baselines-register.R` holds
  the register to; a `proposed` value becomes a version once link adopts it." — values hold at v0.104.0; the test's hold
  is conditional on every tag resolving (finding 1).
- G35 "Each distance is behind the best-scoring rule, in held-out deviance, with its SE." — holds.
- G36 "The flow start is link's MAD floor with `default`'s gradient." — holds (R/tune_grid.R:95).
- G37 table row published/link's — holds (14.4/11.8; 9.3/10.9; 3.9/5.3; 1.96 picks the two link starts).
- G38 table row published/proposed — holds (TRUE, 9.3/10.9; same picks; 1.96 picks the two proposed starts).
- G39 table row #92's/link's — holds (19.3/6.7; 5.7/10.4; 11.6/13.9; 1.96 picks as listed).
- G40 table row #92's/proposed — holds (FALSE 10.0/5.5; same picks and 1.96 picks).
- G41 "At 1.96 SE the region is wider." — holds.
- G42 "On the published tables it then holds each start itself, so the picks there are the starts: link's 3.49 % rules
  before, the proposed 5.49 % rules after." — holds (`rule_recommended_196` / `_flow_196` = each start's two rules).
- G43 "The best-scoring rules, two tied on each reading, are `width>=2|g<=0.0549|Q50@D500` (published) and
  `width>=1|g<=0.0549|Q50@D500` (#92's)." — holds for `rule_best` and `best_n` 2; the second tied rule of each reading
  is not named (wording, not a false claim).
- G44 "From either start the pick sits two parts from the best (size and exception) on both readings." — holds.
- G45 "The flow pick sits one part from it (the exception) on the published tables and two on #92's
  (`research/baseline_anchoring.md`)." — holds.
- G46 "`scripts/0320-tune-run.R` with `START=register` replaces link's `default` values with the register's rows for the
  species it holds." — holds (0320:372-381, filtered to `SPECIES`).
- G47 "It adds link's current values as extra steps on each replaced key's ladders and refuses a key whose grid's rules
  are not those of the grid from link's `default`, so the scores are the published start's." — holds (0320:383-403;
  compare logs 0 differences).
- G48 "It runs only as `DEV=1` into a named `DEV_DIR`, on the published run's evidence
  (`EVIDENCE_DIR=data/fdis/derived_minimal`), with link's thresholds read at the build's commit." — holds (0320:163-168;
  DEV log line 1 ledger `-derived_minimal`, link 193cb8aa; line 8).
- G49 "Its log names each replaced value and the register's md5 (`20261204_tune_run-gr-dev-proposed.txt`)." — holds
  (log lines 9-15).
- G50 "A control run, the same with no `START`, reproduced the published table: every one of the 7,740 rules' held-out
  deviance, distance to the best and SE differ by 0, with the same region and picks (…)" — holds (compare log control).
- G51 "The proposed run's scores equal the control's (`…-gr-proposed-vs-control.txt`)." — holds.
- G52 "Neither the scores nor the region depend on the start, so the after can also be computed from a saved table:
  `data-raw/baseline_repick.R` recounts each rule's departures from the register's values and picks again
  (`knw_tune_repick()`, `knw_tune_anchor()`)." — holds (`departures_from()` mirrors R/tune_grid.R:90-96).
- G53 "It first repicks from the table's own start and stops unless that gives back the table's picks." — holds
  (baseline_repick.R:101-108). Note: that guard reads the table's own `departures`, so it validates the repick, not
  `departures_from()`; the recount is validated on the minimal table only by agreeing with the DEV run.
- G54 "On the published table it gives the DEV run's picks, and it gives #92's reading its after from the table at
  `5500b94a` (`20261204_baseline_repick-GR_rear.*`)." — holds (md5 ebca15d4 = `20261104_tune_anchor_check-published.txt`
  line 77).
- G55 "The anchoring logs of both DEV runs are `20261204_tune_anchor_check-gr-{control,proposed}.*`." — holds.
- G56 "The evidence is the proposed baseline's basis, and it is thin where link needs it most." — holds.

### inst/method/baselines.csv notes

- Row 1 (rear gradient): "Replaces 0.0349." holds. "The grayling catch rate holds to 5.49 % and falls at 5.49-8 % (2 of
  152 visits); with river-polygon visits kept the 2-5.49 % classes read somewhat lower (0.62-0.78)." holds (0.656,
  0.785, 0.625 in `20261126_grayling_use.txt`, truncated). "Sites holding a grayling of any size sit on segments to
  6.96 % (row 1263)." holds. "Against it, reviews call grayling rearing habitat low gradient (rows 1194-1197), and one
  review medium gradient (row 1193)." holds. "gr_use counts the visits the tuning scores, so this start is not
  independent of the region it is read against (#280, decision 1)." holds.
- Row 2 (rear width): "Juveniles at sites from about 1 m wetted (row 1272; wetted, where link's floor is channel width)
  and selecting 1-8 m channels (row 1215)." holds. "The grayling catch rate's drop under 2 m goes with fewer visits
  catching any fish, so it says little about grayling." holds.
- Row 3 (rear MAD): "No source gives a MAD." does not hold (finding 3). "The grayling catch rate's drop under 0.021
  m3/s goes with fewer visits catching any fish." holds.
- Row 4 (spawn gradient): "Spawning streams of medium (row 1190) and low gradient (rows 1191, 1192); spawning where
  gradient and scour are less severe (row 1255); 99.7 % of the km of Hagen et al.'s spawning segments under 2.49 % (…)"
  holds.
- Row 5 (spawn width): "Replaces 4." holds. "One constructed channel averaging 3.0 m (width type not stated) drew
  spawners (row 1203); no source gives a minimum." holds.
- Row 6 (spawn MAD): "Peak-spawning flows of 0.21 and 0.25 m3/s in that 3 m channel (rows 1224, 1225); spawning flows
  from 0.096 m3/s (row 1223); none of them is a MAD." holds.

### link#580 (live body identical to the local copy, compared with `gh issue view`)

- L1 "If we do this, `default`'s grayling thresholds rest on the evidence knowledge gathered (…#140), each recorded with
  what it rests on and its standing." — holds.
- L2 "If we never do, they stay as set to get started, with rearing limited to 3.49 % where the capture records find
  grayling to 5.49 %." — does not hold as worded (finding 4).
- L3 "`default`'s GR thresholds (the same from v0.78.1 to v0.104.0) were set to get the work started." — holds (the GR
  row is identical at every tag from v0.77.0 to v0.104.0).
- L4 "…#280 reads a baseline from the evidence and records it in knowledge's baselines register,
  `inst/method/baselines.csv`." — holds.
- L5 "Two changes to `configs/default/parameters_habitat_thresholds.csv`'s GR row; the other four values stay:" — holds
  (the file is under `inst/extdata/`).
- L6 the table — holds (values at v0.104.0; register's purpose and standing).
- L7 "The grayling catch rate in the FDIS electrofishing records holds to 5.49 % and falls at 5.49-8 % (2 of 152
  visits), and sites holding grayling sit on segments to 6.96 %." — holds.
- L8 "Reviews call rearing habitat low gradient, which is set against it." — holds (rows 1194-1197).
- L9 "Part of this rests on the same visits the tuning scores, so the tuning's agreement does not confirm it
  independently." — holds.
- L10 "One constructed channel averaging 3.0 m drew spawners; no source gives a minimum, so it is a placeholder." —
  holds.
- L11 "The spawning gradient is grounded (sources place spawning on low gradients; 99.7 % of the km of Hagen et al.'s
  spawning segments are under 2.49 %)." — holds (as G10).
- L12 "No source gives a rearing width, a rearing MAD or a spawning MAD as a limit." — holds.
- L13 "Evidence and rows: … at knowledge's branch commit." — does not hold as a pointer to the current evidence
  (finding 2).
- L14 "knowledge retuned grayling rearing from the proposed start on the minimal network, and picked again from the
  saved scores of an earlier full-network run, which a start does not change." — holds.
- L15 "No pick moved on either: the pick is `width>=1.5|g<=0.0549|none` on the minimal network, which is the proposed
  rearing rule itself, and `width>=2|g<=0.0549|none` on the full network." — holds.
- L16 "Both picks sit two parts from the best-scoring rules, which carry a near-river exception (Q50 within 500 m) and
  another width floor, so the proposal does not settle the width floor or an exception." — holds.
- L17 "These are `default`'s width-based floors." — does not hold as worded (finding 6).
- L18 "`default_tuned`'s GR MAD minima are #343's." — holds (link#343: re-tune `default_tuned`'s GR, RB and KO MAD
  minima on wet).
- L19 "Relates to #343, …#280, …#139." — holds.

## Enumeration: every path in the diff where a failure returns NULL, skips or reads as absent

| # | file:line | what returns NULL / skips / reads absent | can it pass a check that should fail? |
|---|---|---|---|
| 1 | R/baselines_register.R:20-22 | `.knw_link_default_at()` returns NULL for any non-zero `git rev-parse` status: 1 (tag absent), 128 (not a repository, measured), 127 (no `git`) | In `.knw_baselines_check()` no: it reports "link has no tag", a failure (misnamed cause). In the test yes (row 12) |
| 2 | R/baselines_register.R:26-28 | `git show` failure or an empty file | No: stops |
| 3 | R/baselines_register.R:76 | `root = NULL` skips every source check (0320 calls it so; the test's first block too) | Not for the published path: the test's second block and `baseline_repick.R` pass `root` |
| 4 | R/baselines_register.R:105 | `link_repo = NULL` skips the link check (every caller but the test) | Only through the test (row 12) |
| 5 | R/baselines_register.R:98-99 | `hagen_segments` checks that two files exist, not what they hold | A source naming a deleted analysis fails; one naming a changed log passes (by design) |
| 6 | R/baselines_register.R:67-68 | `start` and `borrowed:<anything>` pass on form alone; nothing resolves them | Yes for a `borrowed:` naming nothing; no row uses `borrowed:` yet |
| 7 | R/baselines_register.R:38-41 | wrong columns or no rows return one message | No: a non-empty result |
| 8 | R/baselines_register.R:64-66 | an empty source field (leading, trailing, doubled `;`, empty cell) | No: fixed in round 2, tested both ends |
| 9 | R/tune_run.R:125-127 | `names(grid_args)` NULL gives `is_key_args` = `logical(0)`, so `grid_shared` is empty and an all-unnamed list is dropped silently (a partly named list keeps its unnamed elements) | No caller passes unnamed elements; not a check |
| 10 | R/tune_run.R:157-158 | a key with no entry keeps the shared args (`ga[NULL] <- NULL`); an entry for a key not run is ignored | No: 0320 builds keys from the register's species within `SPECIES` |
| 11 | scripts/0320-tune-run.R:387 | `if (nrow(thx) != 1L) thx <- NULL` | No: the same as `knw_tune_run()`'s own `extra` |
| 12 | tests/testthat/test-baselines-register.R:35-36 | one absent tag (or row 1's other statuses) skips the value check of every row | **Yes: finding 1** (probed) |
| 13 | tests/testthat/test-baselines-register.R:26, 31, 60, 78 | `has_data` / `has_link` skips (CI, an installed package, no checkout) | By design: CI has no `data/` or link checkout; the row checks in blocks 1 and 4 always run |
| 14 | tests/testthat/test-baselines-register.R:34, 81-82 | no versioned row, or the first versioned row's tag absent | Only with no versioned rows, or as row 12 |
| 15 | scripts/0320-tune-run.R:390-392 | `na.omit(v(...))` on an absent column adds nothing to a ladder | No: the grid-equality refusal (395-398) still runs |
| 16 | scripts/0320-tune-run.R:399 | an empty grid (a stage with no stream rule) passes the equality silently | No: the run then reports `no_stream_rule` |
| 17 | data-raw/baseline_repick.R:45 | `file.copy()`'s FALSE is unchecked | No: `read_csv()` then fails on the missing file |
| 18 | data-raw/baseline_repick.R:87 | the dirty check covers `R`, `data-raw`, `inst`, untracked included | No (fixed in round 2) |
| 19 | data-raw/tune_table_compare.R:64-69 | a pick column with no TRUE in both tables gives two `character(0)`, read as "the same" | Yes in principle (two tables that both lost their pick compare equal); not reachable on the logged tables, which carry picks |
| 20 | data-raw/tune_table_compare.R:50-62 | a column NA in every row of both tables counts 0 differences | Yes in principle (an all-NA score column reads as agreement); the logged columns are populated (max difference 0 over 7740 rules) |
| 21 | data-raw/tune_table_compare.R:25 | `PICKS=` empty compares no picks | No: the log says "picks compared: none" |

Index, diff and changed files read from file.
