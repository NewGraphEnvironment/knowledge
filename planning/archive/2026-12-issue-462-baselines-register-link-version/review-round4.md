# Code-check round 4 (#462, branch review)

**Counts (terminal enumeration, at c4271c29):** 809 lines matched; 145 reduced (lines that attribute one of the three
values, or the rule holding them, to an owner); 140 hold; 2 wrong (one finding); 3 wrong but decided out of scope
(`research/chinook_stream_size.md`, left to PR #461, whose diff rewrites them).

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings, `|` table rows skipped; the section carries
  no evidence blocks); no other heading read.
- code-check-r.md: "Read-back shape must match write-back shape", "CSV whitespace: `trim_ws` and `strip.white` do not do
  what the name suggests", "R's `yaml` returns a mixed int/float sequence as a list, not a numeric vector" (3 read, the
  other headings, about 160, not read: the diff holds no R code, only a csv edited as text, a YAML block of R
  expressions, and prose).
- code-check-shell.md: no heading read (the diff holds no shell; the enumeration's own `git grep` is mine, below).
- code-check-spatial.md: no heading read (nothing spatial in the diff).

## Part 1: round 3's fix (c4271c29, `research/grayling_habitat.md` 74-77)

Reads correctly. The `start` labels "before link 0.107.0" and "baseline" match the lead's "link's `default` before
0.107.0 is outside the region" (68), the section heading (41) and the register table's column heads (50), and the
labels `research/habitat_literature.md` 110 took in round 2 ("pick from the flow start, before link 0.107.0", "...,
baseline"). "the two starts before link 0.107.0" and "the baseline's two starts" agree with 79 ("At 1.96 SE the region
holds each start on the published tables, so the picks there are the starts"); on #92's rows the picks are named by rule,
and the first of them is the baseline's two starts, consistent. The flow-start note (69-70, "link's MAD floor with
`default`'s gradient") holds: the GR rearing MAD floor is 0.021 at every tag read, and "`default`'s gradient" reads per
row against the `default` column. The prose around the table still names the same start "proposed" (66, 68 "the
proposed `default`", 82, 89): a retune passage naming its run, which the decided conventions allow; not a finding.

## Part 2: the enumeration

**Files:** `git ls-files research/` minus `research/tuning/` (59 files with these added back: `research/tuning/chinook_rearing.md`
and `research/tuning/blocks/*`), plus `NEWS.md` lines 1-4.

**Pattern** (`git grep -niE`, one fixed pattern):

```
0\.0349|3\.49|0\.0549|5\.49|(^|[^0-9.])[34] ?m([^a-zA-Z0-9]|$)|0\.28|(^|[^0-9.])0\.5([^0-9]|$)|propos|link's|link’s|`default`|baseline
```

809 lines. Instrument note: a first pass wrote the word boundaries as `\b`; on this machine `git grep -nE` with `\b`
returned no line for those alternations (while `git grep -cE` counted 5 on the chinook page), so it matched 699 lines and
silently missed 110, among them `research/tuning/chinook_rearing.md:29` (the `rear_mad_min | 0.5 | 0.107.0` row) and
`research/grayling_habitat.md:56` (`4 m | 3 m`). The pattern above replaces `\b` with explicit classes; three positive
controls (those two lines and `research/habitat_literature.md:130`, "4 m width floor") each match. The 110 added lines
were read: none attributes a value to an owner that the reduced set below lacks, bar those listed under their files.

**Reduction:** a line stays when it attributes grayling rearing gradient 0.0349/3.49 or 0.0549/5.49, grayling spawning
width 4 m or 3 m, or chinook rearing MAD 0.28 or 0.5 (or the GR rearing / CH rearing rule holding them) to an owner:
link, `default` or `default_tuned`, bcfishpass, a start, the register, a proposal. Lines about other species, other
parameters (CH spawning 4 m and 4.49 %, GR spawning 2.49 %), measured classes, ladder rungs and picks with no owner are
dropped. Labels-only lines outside the GR and CH files were reduced to those naming grayling, GR, chinook, CH, the
register or baselines (29 lines), each read.

**link, read at its tags** (`git -C ../link show <tag>:inst/extdata/configs/<config>/parameters_habitat_thresholds.csv`):

| config | v0.106.0 | v0.107.0 through v0.112.3 (all 12 tags) |
|---|---|---|
| `default` GR | rear gradient 0.0349, spawn width 4 | 0.0549, 3 |
| `default` CH | rear MAD 0.28 | 0.5 |
| `bcfishpass` GR / CH | 0.0349, 4 / 0.28 | the same (unchanged) |
| `default_tuned` CH / GR | 0.09, MAD 0.75 / 0.0549, 0.021 (at 0.78.1: 0.0549, 0.28 / 0.0349, 0.97) | the same as v0.106.0 |

link v0.107.0 is dated 2026-12-06; its NEWS names the three cells.

| file: lines | verdict |
|---|---|
| `grayling_habitat.md` 1, 13, 17-20, 41, 43-45, 50, 52, 56 | holds: each names its version ("before link 0.107.0", "since 0.107.0", "in link 0.107.0") or is the topic title |
| `grayling_habitat.md` 65, 66, 68, 70, 72, 74-77, 82, 87, 89 | holds: round 3's fix (74-77) above; 65 and 87 are the method and the script; 66, 82, 89 name the run's start "proposed" (decided) |
| `grayling_habitat.md` 120, 188, 206, 230, 265 | holds: 120, 206, 230 date 3.49 % / 4 m "before link 0.107.0"; 188, 265 name the proposal |
| `grayling_rearing_tuned.md` 5, 16, 17, 21, 24, 28, 31, 66, 69, 72, 74, 78, 80, 87-89, 92, 93, 96, 100, 102, 106, 118, 119, 149, 194, 195 | holds: #73's run record; 16-17 and 28 define `default` "as this run read it" and say the limit is 5.49 % since 0.107.0; 118-119's `default_tuned` 3.49 % is 0.78.1's |
| `baseline_anchoring.md` 15, 16, 20, 48, 51, 61, 67, 70, 78 | holds: 15-20 the method; the rest inside "What the tables say", which opens on #92's tables and the minimal candidate run and never says link changed |
| `baseline_anchoring.md` 102, 105, 110, 111, 115, 116, 123, 124 | holds: "on both readings" and "Both readings" date 102 and 110 to the two runs; 115 names the proposal by date; 123-124 give the version |
| `baseline_anchoring.md` 128, 130, 131, 137, 138, 140-143, 145, 147 | holds: run-dated flow-start picks, the proposal named as such, and 147 names its version |
| `habitat_literature.md` 48, 65, 67, 68, 80, 84, 89, 91, 102, 103, 110, 112, 113, 117-119, 121, 122, 124, 125, 136 | holds: 48's 0.28 is bcfishpass's at every tag; 65-68 checked at v0.106.0 and v0.107.0; 80, 110, 118 dated (rounds 2's fix); 102-103, 121-122 hold at 0.107.0 (width rule, `rear_river_*` carried, method `cw`) |
| `research/README.md` 15, 44, 45, 57 | holds (44 dated by "#73's run", round 2's fix) |
| `research/tuning/chinook_rearing.md` 1, 9, 11, 21, 23, 29, 31, 58, 107, 117, 118 | holds: 31 dates `default` and `default_tuned` to link 0.78.1, so 58's `default_tuned` MAD 0.28 holds; 29 and 107 name 0.107.0; 9, 11, 21 (width 1.5 m, 5.49 %) hold at 0.107.0 |
| `research/tuning/blocks/chinook_rearing.yml` 8, 34, 50-53, 58, 212, 214, 220 | holds: the block behind the page |
| `habitat_thresholds_tuned.md` 56, 63, 100, 102, 108 | holds: the section opens on run `20261103_0838`, link 0.78.1; the file never says link changed |
| `parameter_sets.md` 13, 17, 33, 58 | holds: 17 true at 0.107.0; 33's `default_tuned` is the dated scoring's (run `20261103_0838`); 58 holds for the width rule |
| `field_gradient.md` 65 | **wrong**, finding 1 |
| `NEWS.md` 3 | **wrong while `field_gradient.md` 65 stands**, finding 1 |
| `chinook_stream_size.md` 150, 184, 185 | wrong (link's `default` 0.28), decided: PR #461's diff rewrites 150 and its review names 184-185 (as 198-199) |

## Findings

- **[severity: bug]** research/field_gradient.md:64-65 — The "Terms" definition of a **step** reads "plus link's default
  limit for the rule where it is not one of them (rearing: 10.49 % for bull trout, 8.49 % for steelhead and westslope
  cutthroat, 3.49 % for grayling)": an untimed present naming 3.49 % as link's grayling rearing limit. link's `default`
  holds 0.0549 for GR `rear_gradient_max` at v0.107.0 and every tag through v0.112.3 (0.0349 at v0.106.0 and before), and
  the file's only date is its header's `Verified: 2026-12-02`, four days before link 0.107.0, with no link version beside
  the sentence. It is round 3's class (an owner label, "link's default limit", with no version) in a file none of the
  three earlier enumerations listed, though round 3's own search terms (`link's`, `3\.49`) reach it. It also makes the
  development NEWS bullet's claim false: `NEWS.md:3` says "the research files that called the three values proposed or
  gave the earlier values as `link`'s say so too", and this one does not. A version beside the value ("3.49 % for
  grayling, its limit before link 0.107.0", the measurement having used link's limit at its build) makes the sentence and
  the NEWS bullet true.
  - **Rule:** code-check.md "Written data outlives the fix"

## Notes (not findings)

- `research/tuning/blocks/chinook_rearing.yml` 50-53: "at that version still sizes rearing by width" is a claim about
  link 0.107.0, and no expectation holds it (the expectation "default reads width and carries no near-a-river allowance"
  reads the 0.78.1 run's `default`). It is true (round 3 read method `cw` in all 188 groups at v0.107.0 and v0.112.3);
  recorded only because a later link release can move it with nothing in this repo failing.

index, diff and changed files read from file
