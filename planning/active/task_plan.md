# Task: public_sweep.py tree fails on main: three false positives in .gitleaks.toml (#537)

`python3 -I data-raw/public_sweep.py tree` exits 1 on `main` since #536, with three `password_manager` hits, all in
`.gitleaks.toml` (lines 28, 46 and 64). Each is the scanner's own allow pattern, which spells the shape of a secret
reference so that gitleaks passes over one. No secret is there.

## Decided at the gate

No plan gate in this pane: the park is for the coordinator's plan gate. These are mechanism choices, made by the
agent on 2026-12-27.

- The allowance is one `ALLOWED` entry, keyed on `.gitleaks.toml`, whose text is the whole run of characters
  `token()` reads around the match. Not the bare matched scheme, and not the whole file: either would pass a real
  reference elsewhere in it. This is what the issue asks and what the repo's `CLAUDE.md` says.
- The proof is run by hand in a scratch clone. No test file is added: no test or workflow runs the sweep, and the
  issue asks for none.
- No `NEWS.md` entry and `Bump: none`: `data-raw/` is outside the built package, as for the last change to the sweep.
- `data-raw/README.md` and `CLAUDE.md` stay as they are: a (file, text) pair is what they already describe.

## Phase 1: the allowance, and its proof

- [x] Add the `.gitleaks.toml` entry to `ALLOWED` in `data-raw/public_sweep.py`: the run as a raw string, split so the
      line keeps the file's width, with a comment saying what it is.
- [x] `python3 -I data-raw/public_sweep.py tree` exits 0 on the tree.
- [x] In a scratch clone carrying the edited script (commit first, or copy it in), `tree` first exits 0. Review: without
      this, and without the next line's one-hit rule, every case below passes with no allowance at all.
- [x] Then each case, made-up values only, starting each time from the untouched `.gitleaks.toml`, reports exactly one
      line, the planted one, and exits 1: a secret reference on a new line; one appended after a space to an allowed
      line; one spliced into the allowed run itself; the matched scheme alone on a line; each of the class's other two
      spellings.
- [x] In the same clone with the new entry removed and the file untouched, the three lines report again.
- [x] The current copy of the shared template holds the run. Read it from GitHub: list our repositories with
      `gh repo list --json name,isTemplate`, take each flagged one that has a `.gitleaks.toml`, and count the run
      `token()` returns with `grep -cF` (three lines in each when planned, 2026-12-27). Keep their names out of this
      repository.
- [ ] After committing, `python3 -I data-raw/public_sweep.py tree` exits 0 again (it reads tracked files only).
- [ ] After the last commit, the archive commit included, `python3 -I data-raw/public_sweep.py commits` exits 0. The
      other modes read no `ALLOWED`, so commit messages and pull request text describe the match in words.
- [ ] Before opening the pull request, the script's `RX` patterns run over the drafted title and body match nothing
      beyond what its `exempt()` passes.

## Validation

- [ ] Tests pass (the proofs above; no R code changes)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: the `tree` mode's exit status and hit lines, before (three hits) and after (none), and the scratch-clone
cases above, each read from the script's own output.
