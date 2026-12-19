# Code-check round 5 (#462, branch review)

**Counts (at HEAD 4b0d36ad):** matched 810 (809 research lines + `NEWS.md` line 3); reduced 145 (as round 4: 144
research lines + `NEWS.md` 3; 3 of them, `habitat_literature.md` 67, 68 and 125, carry no pattern match and were kept
as context); holds 142; wrong 3 (`chinook_stream_size.md` 150, 184, 185, decided out of scope, PR #461); dropped
spot-checked 33 (every 20th of the 668 dropped, plus a targeted 20 below); dropped wrongly 0.

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings; `|` table rows and evidence blocks
  skipped); no other heading read.
- code-check-r.md: "Read-back shape must match write-back shape", "CSV whitespace: `trim_ws` and `strip.white` do not
  do what the name suggests", "R's `yaml` returns a mixed int/float sequence as a list, not a numeric vector" (3 read;
  about 160 not read: the diff holds no R code, only a csv edited as text, a YAML block of R expressions, and prose).
- code-check-shell.md: "`grep -c` prints the count AND exits 1 when it is zero" (1 read, for my own enumeration's
  counts; about 110 not read: the diff holds no shell).
- code-check-spatial.md: no heading read (nothing spatial in the diff; about 100 not read).

## Part 1: round 4's two fixes (4b0d36ad)

- `research/field_gradient.md` 64-67 (the step definition). Reads correctly and is true. The ladder a step is read on
  is `data/tune/<key>_tune.csv`'s `grad_max` (`data-raw/pscis_gradient_check.R` 621), and `GR_rear_tune.csv` holds
  0.0349 beside 0.0549, so the measurement did use 3.49 %; link's `default` GR `rear_gradient_max` is 0.0349 at
  v0.106.0 and before and 0.0549 at v0.107.0 through v0.112.3, so "its limit before link 0.107.0" is right. The other
  values in the sentence hold at every tag read (BT 0.1049, ST and WCT 0.0849 in `default`). "13.49 % of link's tuned
  variant" (now line 67, re-wrapped, not reworded) was link's `default_tuned` BT value until v0.106.0 (2026-12-05),
  after the file's `Verified` date (2026-12-02), and is BT, outside #462's three values: not a finding.
- `research/field_gradient.md` header (3-5). Still the one-line provenance form: `**Verified:** <date> ... · **Issues:**
  ... · **Produced by:** ...`. soul's `research_check.sh` takes the first ISO date after `**Verified:**` on the line
  carrying it, which is still 2026-12-02; the parenthetical dates only the grayling limit's link version and adds #462
  to Issues, consistent with `baseline_anchoring.md`'s and `grayling_rearing_tuned.md`'s headers.
- `NEWS.md` 3. Every claim holds: the three register rows read `0.107.0` (`git diff origin/main...HEAD --
  inst/method/baselines.csv`); link's `default` holds GR 0.0549 / 3 and CH 0.5 at v0.107.0 and every later tag;
  `test-baselines-register.R` holds them (run in a detached worktree, `LINK_REPO` at the link checkout: 9 tests, 0
  failed, 0 skipped, 0 errors; the test file itself is unchanged, the register change brings the rows in, which "now
  holds them" says); `research/tuning/chinook_rearing.md` 107 says link holds the floor from 0.107.0 and still sizes
  rearing by width; the "bar `research/chinook_stream_size.md`" carve-out matches the enumeration's only wrong lines.

## Part 2: closing the enumeration

**Same pattern, same population** (`git ls-tree -r` of `research/` minus `research/tuning/`, plus
`research/tuning/chinook_rearing.md` and `research/tuning/blocks/*`: 59 files; plus `NEWS.md` 1-4). At c4271c29 the
pattern gives 808 + 1 = 809 lines, reproducing round 4; at HEAD 809 + 1 = 810. Per-file counts are identical but
`field_gradient.md` (32 to 33): the fix re-wrapped 64-67, so the old 65 is now 66 and line 67 ("also the 13.49 % of
link's tuned variant.") is new; the header grew a line, so every later line moved down one. No other file changed
since c4271c29.

**The 145 reduced lines, re-read at HEAD** (line numbers unchanged bar `field_gradient.md` 65 → 66): each of round 4's
"holds" still holds; `field_gradient.md` 66 and `NEWS.md` 3 now hold (Part 1); `chinook_stream_size.md` 150, 184, 185
stay wrong, decided. Re-checked against link at its tags rather than taken from round 4: `habitat_literature.md` 65-68
(bcfishpass's config holds CH 0.0449 / 4 / 0.46 / 0.0549 / 1.5 / 0.28 at v0.106.0, v0.107.0 and v0.112.3, so five of
`default`'s six since 0.107.0); `grayling_habitat.md` 17-20 and 43 (GR's other four values 1.5, 0.021, 0.0249, 0.2
unchanged at v0.107.0); `chinook_rearing.md` 58 (`default_tuned` CH at v0.78.1 is MAD 0.28 at 5.49 %, which line 31
dates the page to). New owner-attributing line: only `field_gradient.md` 67, BT, dropped by the reduction rule.

**Coverage of the reduction.** 668 dropped at HEAD (809 research lines less the 141 reduced lines that match). Rule
1: every 20th line of the dropped list in `git grep` order (33 lines: `access_gradients.md` 91 through
`westslope_cutthroat_rearing_tuned.md` 155). None attributes a grayling rearing gradient, grayling spawning width or
chinook rearing MAD (or their rule) to an owner; the nearest, read in context: `grayling_rearing_tuned.md` 107
(bootstrap shares of 3.49 %, no owner), `grayling_habitat.md` 60 (says what "In link" means, no value),
`field_gradient.md` 267 (the published, tuned limits), `habitat_literature.md` 45 (CH spawning width),
`parameter_sets.md` 187 (link's method file, no value), `minimal_network_tuning.md` 39 (a run's verdict, no value).
Rule 2, a targeted sweep: every dropped line carrying one of the old values or a 3/4 m width or 0.5 together with an
owner word (`link|default|bcfishpass|baseline|register|propos`), 20 lines. Each is another species or parameter
(RB, ST, CO, CH spawning 4 m, BT), a run's fold picks under `grayling_rearing_tuned.md`'s run-dated `default` (98, 99,
101), the GAM curve's values (159), bcfishpass's example sets' CH 0.28 (`parameter_sets.md` 51, true of the sets), or a
catch rate under 0.5 m³/s with no owner (`habitat_literature.md` 95). Dropped wrongly: 0.

## Findings

None.

## Notes (not findings)

- Round 4's link table says `default_tuned` at v0.107.0 through v0.112.3 is "the same as v0.106.0"; GR's
  `default_tuned` spawning width also moved 4 to 3 at v0.107.0. No research line in the population attributes a
  `default_tuned` grayling spawning width, so nothing in the repo is wrong by it; only round 4's record is imprecise.

index, diff and changed files read from file
