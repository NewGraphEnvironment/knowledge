# Task: Baselines register: bull trout rearing gradient is 13.49 % in link's default, not the proposed 15 % (#571)

`inst/method/baselines.csv` proposes `rear_gradient_max` 0.15 for bull trout rearing. link 0.128.0 set `default` to
0.1349 instead. The basis is professional judgement from field experience with bull trout in British Columbia, taken
with link's held-out check against fish records. The register's tests skip a `proposed` row, so nothing flags the
difference.

## Decided at the gate

No plan gate was held in this pane (parked for the coordinator's plan gate). These are mechanism choices made while
drafting and reviewing, 2026-12-31:

- The value and version are link's `default` at tag `v0.128.0`, read from the link checkout: 0.1349 there, 0.1049 at
  `v0.127.0`.
- The row's `source` column does not change: the literature rows it cites read both ways and stay (the issue).
- The pick from the new start is measured by `data-raw/baseline_repick.R` on the committed register. No development
  tuning run and no database: the start changes no score, and the published table's grid holds the 13.49 % step.
- `R/tuning_report.R` is not edited (its fixed status line is #464's), so only bull trout rearing's page changes. #464
  and this issue take either order: whichever merges second generates the pages again.
- A fourth standing label, if taken, is spelled `judgement`, with no source-form rule of its own.
- #139 is closed and its body is a record: it is not edited for the new label.

## Open decisions

1. **What label should the register give a starting value that rests on professional judgement?** The register labels
   each value by what it rests on: a source (`grounded`), another model (`borrowed`), or nothing better known
   (`placeholder`). The 13.49 % gradient is none of those. No answer changes a map, a pick or the retune.
   - (a) Recommended: add a fourth label, `judgement`. A reader sees it is neither a source's number nor a stopgap.
   - (b) use `placeholder`, with the basis in the note. Readers will take the value for a stopgap.
   - (c) use `grounded`. Readers will take it that a source gives 13.49 %, and none does.
   If not answered: the build adds `judgement`, as (a).

## What each label answer changes in the build

All three keep value 0.1349, version 0.128.0, the note and the prose.

- `judgement`: the vocabulary and header comment in `R/baselines_register.R`; a test that a `judgement` row passes (an
  unknown word is already refused by the `firm` check); the word in the standing definitions of
  `research/habitat_literature.md` (they sit in the chinook section, which the bull trout section points to) and in the
  register sentence of `CLAUDE.md`.
- `placeholder`: no change to `R/`, no `judgement` test, `CLAUDE.md` unchanged; the note says the value is not a
  stopgap.
- `grounded`: no change to `R/`, no `judgement` test, `CLAUDE.md` unchanged; the definition "a source gives it" is false
  for this row, so the note and the research file state the exception.

## Phase 1: The register, its check and the repick script

The bull trout rearing page pins these register rows, so `test-tuning-report.R` is red from this commit until Phase 3
generates the page. That is expected. Do not generate the page early: the block would still say the register proposes
15 %, and no expectation would catch it. (Review: ordering.)

- [ ] Test first, in `tests/testthat/test-baselines-register.R`: a `judgement` row passes the row checks; a row with
      `link_version` `proposed` still passes (after this change no real row is `proposed`); bull trout rearing's gradient
      row names a link version. Red against today's code and register where it should be
- [ ] `R/baselines_register.R`: `judgement` joins the standing vocabulary; the header comment says what each of the four
      labels means
- [ ] `inst/method/baselines.csv`, BT `rear_gradient_max`: value 0.1349, `link_version` 0.128.0, standing `judgement`
      (or the owner's answer). Rewrite the note around 13.49 %, keeping every cited row: it replaced 0.1049, for which
      link records no source; 0.15 (Isaak's cut) was proposed and not adopted; 13.49 % rests on professional judgement
      from field experience with bull trout in British Columbia, taken with link's held-out check. Re-sort the evidence:
      the held-out test now supports the value, and Isaak's cut and the 14.5, 15.6 and 16 % records speak for a steeper
      limit, not for this one. Say the start is not fully independent of the visits the tuning scores, since some records
      in link's test are from them (as the grayling rearing row does for its own). Drop the "Written 0.15" sentence
- [ ] `data-raw/baseline_repick.R`: its header and log line stop calling the register's values "proposed"
- [ ] Verify with `LINK_REPO=../link`: the register's tests pass and the output shows no skip; 0.15 at 0.128.0 is refused

## Phase 2: The pick from the new start

- [ ] Commit Phase 1 first (the log records uncommitted changes under `R/`, `data-raw/` and `inst/`), then run
      `KEY=BT_rear Rscript data-raw/baseline_repick.R` and commit its log pair. The script dates the files in UTC: use
      the names it wrote. Expected, checked in memory on 2026-12-31 on both tables: pick `mad>=0.35|g<=0.1349|none`,
      56.5 behind the best (SE 75.5) on the published network and 69.3 (SE 73.7) on #92's; the start itself 236.6 (SE
      84.8) and 239.8 (SE 83.7) behind, outside the region; at 1.96 SE `mad>=0.1|g<=0.1349|none` and
      `mad>=0.15|g<=0.1349|none`. Report any difference

## Phase 3: The text that says 15 % is proposed, and the page

History stays in every file: what was proposed, when, and what was adopted instead. Changing the number is not enough:
the sentences that argue from it must be rewritten, since a judgement value is not "the literature's". (Review.)

- [ ] `research/habitat_literature.md`, "Bull trout rearing's baselines" (keep the title's first words, which other
      files cite):
      - what link holds (10.49 % before 0.128.0, 13.49 % since); "link records no source for 10.49 %" goes to past tense
      - the table, its evidence sorted around 13.49 %, and the 15 % proposal of 2026-12-28 as not adopted
      - "We propose 15 % because" and "So the case for 15 % is the literature's" rewritten
      - the retune paragraphs with the new pick (the flow floor no longer moves), and #491's start
      - "What this is not": "so it is not a source of the baseline either" is false, since link's test is now part of
        the basis; say what that means for independence
      - header `Verified`, `Issues` (#571) and `Retune logs` (the new log), and the section's "Checked" line
      - revise in place: about 150 words of room under the research-file length limit; put numbers in the table
- [ ] `research/baseline_anchoring.md`, "Bull trout rearing: a steeper start": the adopted start with its table, region
      distances and 1.96 SE picks from the new log, the 15 % reading kept as history. "What 15 % buys" is rewritten. The
      13.49 % reading is the offline repick only; the `tune_anchor_check` logs and the development run belong to 15 %.
      Header `Verified` and `Logs` lines
- [ ] `research/README.md`: the rows for both files
- [ ] `research/habitat_weights.md`: the sentence giving `default` 0.1049 and `default_tuned` 0.1349 names that file's
      link 0.55.0 build, where it was true. Do not write that `default_tuned` changed in 0.128.0: it moved earlier
- [ ] `CLAUDE.md` (with `judgement`): the register sentence names the standing labels
- [ ] `research/tuning/blocks/bull_trout_rearing.yml`:
      - `left_open`: what the register holds and from which link version, and what the tuning picks from it, as
        placeholders (`pct()` of the register row's `value`, its `link_version`, `rule()` of the repick row); a typed
        version or number stops the generator
      - `walk`, `prior` and `not` call 10.49 % link's limit or `default` in the present tense: word them as the build's
        (`{facts$record$link_version}`); "Not a finding that link's gradient limit is right" in particular
      - add #571 to `issues`
      - declare the new repick CSV under `sources` as `repick`, and add expectations that can fail, each one expression,
        with `m` written inline as `facts$src$repick$reading == "minimal" & facts$src$repick$start == "register"`:
        the row's `default[m]` is `width>=<register width>|g<=<register gradient>|none`; the gradient in
        `rule_recommended[m]` is the register's; `rule_recommended[m]` starts with `mad>=<facts$pick$size_min>|`; the
        register's gradient row names a version (as `chinook_rearing.yml` does for its MAD floor). Check that pointing
        `sources` at the 15 % log stops the generator
- [ ] `KEYS=BT_rear Rscript data-raw/tuning_reports.R`; the diff touches only bull trout rearing's page (and
      `research/tuning/README.md` only if the generator rewrites it), and `test-tuning-report.R` passes

## Phase 4: The retune's note and the release note

- [ ] #491's body: rewrite the paragraph "Bull trout rearing's start" and its dated line with the pick from 13.49 %.
      Save the body to a file, change only that paragraph, diff, then write it back. Until this merges,
      `research/baseline_anchoring.md` on main still reads 15 %, so cite the repick script and say the write-up lands
      with this issue's PR
- [ ] `NEWS.md`: a bullet under a development heading, no version change (`Bump: patch` in the PR body)
- [ ] Sweep again for `0.15`, `15 %`, the link proposal's issue number from the issue's search list, and "propose" near
      bull trout; record in `findings.md` what stays and why (past NEWS entries, logs, planning records)

## Validation

- [ ] `devtools::test()` passes; the baselines and tuning-report files show no skip (read the skip count, with
      `LINK_REPO` set)
- [ ] The research-file length check reads OK for the three research files touched (under 3,000 prose words)
- [ ] `python3 data-raw/public_sweep.py tree` and `commits` are clean
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification, by change: the register and check by `test-baselines-register.R` against link at each row's tag, red
before and green after; the pick by the repick script, which first reproduces the table's own picks and stops if it
cannot; the page by the byte-for-byte test and an expectation shown to fail on the old log; the prose by reading each
changed number against the log or the table it comes from.
