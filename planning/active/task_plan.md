# Task: Baselines register still reads proposed for three values link ships since 0.107.0 (#462)

`inst/method/baselines.csv` carries `link_version = proposed` on three rows: grayling `rear_gradient_max` 0.0549,
grayling `spawn_channel_width_min` 3 and chinook `rear_mad_min` 0.5. link 0.107.0 moved all three into `default`'s
thresholds, from this register, and link 0.112.3 still holds them. `test-baselines-register.R` holds only rows that
name a version, so these three are unchecked. `research/tuning/chinook_rearing.md` prints the chinook row as
`proposed`.

## Decided at the gate

- The plan was offered to the owner on 2026-12-18 and started, as a park, on 2026-12-19. That covers the baseline only.
- `proposed` stays a valid `link_version`, for future rows, so nothing under `R/` changes (mechanism, decided here). The
  pages' fixed sentence about `proposed` stays true.
- `research/chinook_stream_size.md` is left to open PR #461, and old NEWS entries stay as written.
- Overlap with open PRs: #457 edits `research/tuning/chinook_rearing.md`, `R/tuning_report.R`, `NEWS.md` (it adds the
  same development heading: keep one heading and both bullets) and other rows of `research/README.md`, which #461 edits
  too. Whichever merges second merges main in and reruns `data-raw/tuning_reports.R`; the page is never resolved by hand.
- The retune results in `research/` are dated records of runs from a then-proposed start, and keep that word. So do the
  comments and log line of `data-raw/baseline_repick.R` and `scripts/0320-tune-run.R` (review finding 13).
- Every generated page's status line says nothing on it is applied in link, which is untrue of some values. Fixing it
  changes `R/` and all three pages, so it is its own issue, #464 (review finding 5).

## Phase 1: the register and the chinook page (one commit)

Edit the two sources, run the generator on the uncommitted tree (it hashes the working files and needs no commit), then
commit the three files together, named one by one. Committing the sources first would leave a commit whose page tests
fail (review finding 1).

- [ ] `inst/method/baselines.csv`, edited as text and never through `write.csv()`: `,proposed,` becomes `,0.107.0,` on its
  three lines (GR `rear_gradient_max`, GR `spawn_channel_width_min`, CH `rear_mad_min`). The diff is exactly 3 lines
- [ ] `research/tuning/blocks/chinook_rearing.yml`, `left_open`: the sentence "The baselines register proposes a MAD floor
  of ..." becomes: link's `default` holds a MAD floor of {the existing value placeholder} m³/s from link
  `{facts$baselines$link_version[facts$baselines$link_parameter == "rear_mad_min"]}` (the baselines register, #139),
  below the tuned {existing placeholder}, and at that version still sizes rearing by width; moving `default` to MAD is
  link's decision, taken deliberately. A typed version is refused; the width claim is tied to the version so it cannot
  go stale (review findings 9, 10)
- [ ] Same block, expectations: "the MAD floor in the baselines register is proposed" becomes "the MAD floor in the
  baselines register names a link version", testing
  `grepl("^[0-9]+[.][0-9]+[.][0-9]+$", facts$baselines$link_version[facts$baselines$link_parameter == "rear_mad_min"])`;
  "the proposed MAD floor is below the tuned one" becomes "the register's MAD floor is below the tuned one"
- [ ] `Rscript data-raw/tuning_reports.R`: `research/tuning/chinook_rearing.md` changes on 4 lines (the table row, the
  sentence, the pins of the register's rows and of the block), and `git status` shows no other page moved

## Phase 2: research prose that still says proposed, or gives the old values as link's

Where a table has "link now" and "proposed" columns, head them "before link 0.107.0" and "baseline", so the old values
stay readable. Line numbers are at a09e5268.

- [ ] `research/grayling_habitat.md`: the header's status (13); "In brief" (17-18: rearing to 5.49 %, spawning from 3 m);
  the lead and table of "The baseline we propose" (40-55), both changed rows "in link" 0.107.0; "link's current one" (67)
  becomes link's `default` before 0.107.0; "its rearing limit (3.49 %)" (119); the headings at 205 (rearing) and 229
  (spawning). Leave 27, the retune results (63-88) otherwise and the class tables (review finding 2)
- [ ] `research/habitat_literature.md`: the `rear_mad_min` row of the origins table (48: `default` holds 0.5 since
  0.107.0, 0.28 is still bcfishpass's); "holds the same six" (67: five of the six, the rearing MAD differs); the table
  and "Only the rearing MAD changes" (76-87: past tense); "they are the same numbers" (120-121: true of the `default` the
  run read, before 0.107.0); "link decides the 0.5 m³/s floor" (132-133: link took it in 0.107.0). Keep the heading's
  opening words "Chinook's baselines", which `research/baseline_anchoring.md` cites (review finding 3)
- [ ] `research/grayling_rearing_tuned.md`: "link calls ..." (15-16) and the table head "link's `default` today" (26)
  become `default` as the run read it, with one clause: 5.49 % since 0.107.0 (review finding 4)
- [ ] `research/baseline_anchoring.md`: one clause in each "after" section (114 and 128) that link has held the baseline
  since 0.107.0; the retune results stay
- [ ] `research/README.md`: the rows of `habitat_literature.md` (15), `grayling_habitat.md` (45) and
  `baseline_anchoring.md` (57), a clause each; it has no `Verified` line (review finding 12)
- [ ] The `Verified` (or section-level checked) line of each other file edited says what was re-read and when

## Phase 3: validate and open the PR

- [ ] `LINK_REPO=../link Rscript -e 'devtools::test(filter = "baselines-register|tuning-report")'`: 0 failed and 0 skipped,
  with the counts in the PR body, since CI has no link checkout and skips the link checks (review finding 8); then the
  full suite
- [ ] The link check still refuses a wrong version, in memory, with no scratch file (the tests read the register through
  `system.file()`, so a scratch csv never reaches them): after `pkgload::load_all()`, `r <- .knw_baselines_read()`, set
  `link_version` to `0.106.0` on rows 1, 5 and 9, and `.knw_baselines_check(r, link_repo = "../link")` returns exactly
  three problems, naming 0.0349, 4 and 0.28 (review finding 7)
- [ ] `/code-check branch`
- [ ] `NEWS.md`: a bullet under `# knowledge (development version)`, which must be added above 0.16.0 unless main already
  has it; `Bump: patch` in the PR body

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the register by the link check at tag v0.107.0, run and not skipped, and by its three failures
at v0.106.0; the page by `test-tuning-report.R`, which holds it to a fresh run byte for byte; the prose by two searches,
`git grep -n propos -- research` and
`git grep -nE '3\.49|0\.0349|0\.28|spawning 4 m|4 m and|same six|same numbers|today' -- research`, each remaining hit being
a dated run, a measured class, another model's value, or unrelated to these three values (review finding 6).
