# Findings — public_sweep.py tree fails on main: three false positives in .gitleaks.toml (#537)

## Issue context

**If we do it:** `data-raw/public_sweep.py tree` exits 0 on `main` again, so a real hit is seen. **If we never do:** every branch's sweep exits 1 on three lines that are not leaks, and people learn to read past it.

Move 75 of `planning/backlog.md` (batch 94), its own umbrella. Start it with `/planning-init <this issue>`.

## Problem

`python3 -I data-raw/public_sweep.py tree` exits 1 on `main` since #536, with three `password_manager` hits, all in `.gitleaks.toml` (lines 28, 46 and 64). Each is the scanner's own allow pattern, which spells the shape of a secret reference so that gitleaks passes over one. No secret is there. Found while merging #535 (2026-12-26), whose diff adds none of them.

## Proposed solution

Add `.gitleaks.toml` to `ALLOWED` in `data-raw/public_sweep.py`, a (file, text) pair as `CLAUDE.md` asks. The text is the whole run of characters the script's `token()` reads around the match, up to the first space, which is the same on all three lines (read 2026-12-27). The matched scheme alone would also pass a real reference anywhere in that file.

- [ ] The mode exits 0 on the tree.
- [ ] A made-up reference added to another line of that file, at its own path in a scratch clone, still shows. The allowance is keyed on the path, so a copy under another name would show it whatever the allowed text.
- [ ] The file is generated from a template our repositories share, so check that the template's current copy holds the same run of characters.

## Exploration, 2026-12-27 (at `cd5d9032`)

- Reproduced: the `tree` mode exits 1 with exactly three `password_manager` hits, `.gitleaks.toml` lines 28, 46 and 64.
- `token()` stops at a space, a quote or a comma. The run therefore starts at the pattern's opening `(?i)` and ends at
  `your[_`, where the class `[_ -]` holds a space.
- `allowed()` passes a match when the matched text or that run is one of the file's allowed strings, and a line is
  reported unless every one of its matches is allowed. So an appended reference has its own run and still reports.
- Only the `tree` mode reads `ALLOWED`. The script skips itself in that mode (`SELF`), so the new entry is not a hit.
- The shared template: of our repositories flagged as templates, two hold a `.gitleaks.toml`; both are byte-identical
  to this repo's copy (md5 `6c366740b703e10a063d11ddf218867c`) and hold the run on three lines (read from GitHub,
  2026-12-27). The last backlog pass had not found the template. Whether either one generates this file was not
  established.
- No test under `tests/` and no workflow runs the sweep.
- If the template's pattern changes later, the allowance stops matching and the mode reports the lines again, which
  is the safe direction.
