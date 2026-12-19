# Code-check round 1 (#462, branch review)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings, `|` table rows skipped); no other heading read.
- code-check-r.md: "Read-back shape must match write-back shape", "`glue()` trims common leading whitespace",
  "A `glue()` named argument shadows caller variables in the arguments after it", "CSV whitespace: `trim_ws` and
  `strip.white` do not do what the name suggests", "readr crashes R on a byte its declared encoding does not define"
  (5 read; the other headings not read, none names a tool or shape this diff uses beyond these).
- code-check-shell.md: no heading read (the diff has no shell).
- code-check-spatial.md: no heading read (the diff has no spatial code).
- index, diff and changed files read from file.

## What was checked

- The three register rows against link's `default` thresholds at tags v0.100.0, v0.103.0–v0.106.0 and v0.107.0
  (`inst/extdata/configs/default/parameters_habitat_thresholds.csv`): GR rear 0.0349 → 0.0549, GR spawn width 4 → 3,
  CH rear MAD 0.28 → 0.5 at v0.107.0 and not before; GR's other four (0.0249, 0.2, 1.5, 0.021) and CH's other five
  unchanged, so "the other four values unchanged" and the "before link 0.107.0" columns hold.
- bcfishpass's config in link at v0.106.0 and v0.107.0: the same six CH values as `default` at v0.106.0, and at
  v0.107.0 still 0.28 for `rear_mad_min` with the other five equal, so "held the same six at v0.106.0; since 0.107.0
  it holds five of them" and "0.28 is still bcfishpass's" hold.
- "at that version still sizes rearing by width": `default/parameters_habitat_method.csv` at v0.107.0 is `cw` for all
  188 groups.
- "from this proposal (NewGraphEnvironment/link#588)": link's 0.107.0 NEWS names #588 and cites this repo's
  `inst/method/baselines.csv` as the source of the three cells.
- The block: the new placeholder types no digit (version comes from `facts$baselines$link_version`; `#139` is an issue
  reference); both expectations return one logical; the page's pin for the block equals the file's md5
  (`d1df2cd1…`); the page's changed lines match the block.
- Word-level diff of every rewrapped paragraph in `grayling_habitat.md`, `habitat_literature.md` and
  `grayling_rearing_tuned.md`: only the intended words moved; no reflowed line opens with a Markdown block marker.
- Sentences left in the same files (In brief bullets, the class tables, the workbook paragraph, the gradient and
  width sections, the retune tables) read against the new ones: none contradicts them; remaining "proposed" and
  3.49 % / 0.28 uses are dated runs, measured classes or another model's value, as decided at the gate.
- Renamed headings: the only citations of "The baseline we propose" are in `planning/archive/`, and the new heading
  keeps those words as its prefix; "Chinook's baselines" (cited by `baseline_anchoring.md`) is kept.

## Clean

No issues found.
