# Task: 0220's GeoPackage stamp moves with every commit to R/, so committed GeoPackages stop matching a rerun (#449)

`scripts/0220-fiss-xls-parse-nfc.R` dates each group's GeoPackage (`gpkg_contents.last_change`) from the last commit
touching the script, all of `R/`, the codes table, the seen list and the group's fetch log, manifest and reports file.
Any commit under `R/`, a merge included, moves that date, so the committed GeoPackages stop matching a rerun by one
field while their rows are unchanged, and nothing reports it. #402 set out to give the same bytes from two runs.

## Decided at the gate

No plan gate ran in this pane (parked for the coordinator's plan gate). These are mechanism choices made while
planning and after the Plan review, 2026-12-20; the fork that is the owner's is under `## Open decisions`.

- The dirty check is unchanged: it still refuses an uncommitted or untracked change anywhere under `R/` (because
  `load_all()` sources all of it) and to the tracked files the run reads. It guards what builds the rows, not the date.
- `0225` is not edited: its stamp reads no `R/` path.
- The guard is a test in `tests/testthat/`, skipped where there is no source tree, like the other source-tree guards.
  No CI workflow is edited for (a): the test compares one constant with the committed files.
- The PR carries `Bump: patch`; no version changes on the branch.

The review changed the recommendation: the issue names two options (narrow the files that date the output, or keep them
and document it). A third, one fixed date, was measured while planning to match every committed file with no rewrite
(`findings.md`). The phases are written for it, (a). The other options' work is under "If the owner picks otherwise".

## Phase 1: one fixed date for 0220's GeoPackages

- [ ] `tests/testthat/test-fiss_stamp.R`, run red first: the value `0220` gives `OGR_CURRENT_DATE` is a string literal,
      and `gpkg_contents.last_change` of every committed `data/*/fiss_sites_*.gpkg` (at least five, read with RSQLite,
      read-only) equals it. Skips with no source tree or no RSQLite
- [ ] Script: replace the `git log` stamp and `stamp_date` with the literal `2026-12-15T15:14:46.000Z`, the date the five
      committed files carry; keep the dirty check on the same paths
- [ ] Script header ("same bytes" note) and comments: the date is a constant that says nothing about which code built
      the file (git history does); the same bytes come from one sf/GDAL/SQLite build and one database
- [ ] Mutations, each restored after: another date in the constant (red); the `git log` stamp restored (red)
- [ ] Docs: the `0220` bullet in `scripts/README.md`, the sentence in `CLAUDE.md` above the conventions marker; grep
      both and `research/` for every other statement of what the date follows
- [ ] `NEWS.md` bullet under the development heading
- [ ] `lintr` on the new test, `devtools::test()`, `/code-check`

## Phase 2: acceptance on the workbooks

- [ ] With Phase 1 committed, symlink each group's `fiss_xls` from the main checkout and run `0220` once each with
      `WSG_TARGET=` `COTR`, `LNTH`, `PINE`, `UNTH`, `UPCE` (upper case; `PGSERVICE=fresh_local`), output into the ignored
      `scripts/logs/fiss/runs/`: `git status` is clean, so no tracked file moved. Any difference is a finding: stop
- [ ] In a scratch worktree, commit a change to an `R/` file the parser does not reach, run one group, and `git status`
      is clean. The old rule fails this
- [ ] `0225` is not rerun: `git diff origin/main` over its script and inputs is empty

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: the test is red without the constant and under each mutation; a rerun of all five groups changes no
tracked file, before and after an unrelated commit under `R/`.

## If the owner picks otherwise

**(b) or (c), the date follows the parser's four files** (`R/fiss_method.R`, `R/fiss_nfc.R`, `R/fiss_parse.R`,
`R/fiss_visits.R`, traced 2026-12-20). Turn this into checkboxes in place of Phases 1 and 2:

- `parser_files` in the script replaces `"R"` in the date's path list, with a `stopifnot` that each exists; the dirty
  check stays on those paths plus `R`; `pkgload::load_all(quiet = TRUE, helpers = FALSE, attach_testthat = FALSE)`.
- The test follows every name the script uses through `R/`'s definitions (indexing `<-` and `=`, walking default
  arguments, counting strings that name a definition) and expects those files to equal `parser_files`; it also holds
  that the date's path list contains `parser_files` and no other `R/` entry, and that the `git log` call takes that list
  alone. It fails on a second definition of a reached name, a top-level statement or non-name assignment or `.onLoad` in
  an unlisted file, `S3method(` in `NAMESPACE`, and `system.file` in a reached body. Add it to
  `.github/workflows/pkgdown.yaml` beside the navbar test. Mutate each of these.
- (b) only: after the last edit to the script or a listed file, run `0220` for the five groups, check only the five
  GeoPackages differ and only in `last_change`, commit them; run `0225`, check the two layers differ only in
  `knowledge_commit` and `last_change`, commit; run both again. Commit the five `yyyymmdd_fiss_parse_<wsg>.log`. No
  rebase, amend or squash after. Just before merge, `origin/main` must not have moved any of `0220`'s date paths or
  `0225`'s script and inputs since the merge base; if it has, merge it in and redo the rewrite. After the merge, check
  both stamps on the default branch.

**(d), document only:** the `0220` header, `scripts/README.md`, `CLAUDE.md` and `research/fdis_export.md` say the files
match only at the commit that dated them. No code, test or rerun.

## Open decisions

1. **How should the committed site GeoPackages keep matching a rerun of the workbook parser?** Today any package commit
   moves their date field, so they stop matching though no row changed.
   - (a) Recommended: give them one fixed date for good, the one they carry now. A rerun matches at any commit; no stored
     file changes. The date field no longer says which version of the code built a file.
   - (b) date them from the four code files the parser reaches, and rewrite seven stored files once (date and commit
     fields only; reverting the commit undoes it). They go out of step again when one of those files changes, even a
     comment.
   - (c) date them as in (b) but rewrite nothing. The stored files stay a date field apart until a later rerun.
   - (d) keep today's rule and only document it. Nothing stored changes; a match needs the dating commit.
   If not answered: the build follows (a).
