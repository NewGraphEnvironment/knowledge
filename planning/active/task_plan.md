# Task: segment_low_flow_flag.R: use wet's exported catalogue functions in place of wet::: (#509)

**If done:** `data-raw/segment_low_flow_flag.R` reads and checks wet's published trees through exported functions, so a
rename inside wet cannot stop it. **If never:** it keeps working on `wet:::` for now, and a later change to those
internals breaks it, or changes the digest it records, with no deprecation.

## Decided at the gate

No gate in this pane. These were decided by the planning session on 2026-12-24; each is mechanism.

- **wet version.** The script refuses a wet older than 0.14.0, the first that has the replacements. The build installs
  the newest release, v0.14.1, by its tag (no function changed after 0.14.0), so the run record names a released commit.
- **`DESCRIPTION` stays at `wet (>= 0.4.39)`.** That floor is the package's. Only this script needs 0.14.0, and it
  refuses for itself.
- **If wet has rebuilt either published tree** before the rerun, the three tracked tables stay as they are (the
  issue's rule). The script is then not run: the old and new calls' digests are compared on one tree instead, the
  research file's header stays, its new sentence and the moved figures go to an issue (Plan review: a run would
  overwrite the tables, and Phase 3 would have no run to read).
- **The reach's segments are counted by wet's rule, not taken from the issue's five** (Plan review, checked: 24 on the
  reach, 7.66 km, five of them in another size class). The count is printed by the script itself, so it has a committed
  producer and its log.
- **Release.** A `NEWS.md` bullet, and `Bump: patch` in the PR body.

## Phase 1: the script on wet's exported functions

- [x] In `data-raw/segment_low_flow_flag.R`, replace the five calls: `wet::wet_catalog(tree = "catchment")` for the
      traits catalogue, and `wet::wet_catalog_verify()` (twice) and `wet::wet_catalog_digest()` (twice). Rewrite the
      comment that says the traits address is not exported.
- [x] Refuse a wet older than 0.14.0 by name, where the script reads wet's version, before any read of wet or the
      database. Compare `utils::packageVersion("wet") < "0.14.0"`, not the version string (Plan review).
- [x] The script prints the reach's segments wet's later builds will change (Plan review): those on their polygon's own
      line (`blue_line_key = watershed_key`, watershed codes equal) whose lookup polygon's local code is below their
      own. Read before the database connection closes, with the main-flow tree's area (`fwapg.mainflow_tree_area`). Log
      their count and km, each one's published and tree area and size class, and the km that change class in each
      reading when the size class takes the tree's area. It adds no column to any table the script writes.
- [x] `scripts/README.md`'s bullet for the script names the wet it needs.
- [x] No `wet:::` is left in `R/`, `scripts/`, `data-raw/` or `tests/`.
- [x] `/code-check` on this phase's diff before anything in Phase 2 runs (Plan review: a later fix to the script makes
      the run record's commit stale, and the refusal cannot be shown again once wet is upgraded).

## Phase 2: prove it on a rerun

- [x] Show the refusal fires: with the script committed and the older wet still installed (0.13.7), run it with `HYDAT=`
      and no `LOG=`. It stops naming wet 0.14.0, and no tracked file changes.
- [x] Before upgrading, record the two digests the old calls give on the current trees (the monthly parts and the BULK
      traits part), and both manifests' build dates. They should match `data/segment_low_flow_run.csv`; if a build date
      has moved, take the fallback under "Decided at the gate".
- [x] Install wet v0.14.1 with `pak::pak("NewGraphEnvironment/wet@v0.14.1", upgrade = FALSE)`, confirming its plan
      holds wet alone. First wait for any batch R job that has wet loaded (`lsof`); an idle session without it does not
      count (Plan review). Report the install.
- [x] Run the script with `LOG=scripts/logs/flow_window/<yyyymmdd>_segment_low_flow_flag.txt` and `HYDAT=` naming the
      release the run record names.
- [x] `data/segment_low_flow_gauges.csv` and `data/segment_low_flow_reach.csv` are byte-identical to the tracked ones.
      If a table differs while both digests match, commit neither: find the cause first, by running the unchanged script
      from `origin/main` in the same setup (Plan review: fwapg and other R packages are inputs too). The gauge table
      reads neither catalogue, so the proof of the new calls is the digests, the reach table and the unchanged
      `wet_traits_catalog`.
- [x] `data/segment_low_flow_run.csv` differs only in `knowledge_commit`, `wet_version` and `wet_commit`; both digests
      are the recorded ones.
- [x] The new log reads as `20261221_segment_low_flow_flag.txt` does apart from times, the knowledge commit, the wet
      line and the new block, and holds no home path or host name (the public sweep does not read `scripts/logs/`).

## Phase 3: the research file

- [ ] Add to `research/segment_low_flow.md`, from the new log's block: how many of the reach's segments read an area
      from further down the river, and how far in km; the five the issue names, at 1,103 km² where the main-flow tree has
      1,056 at one and 882 at four; how many change size class in all; that the wrong size class moves the km the block
      gives (0 expected) of the published figures; that the balance's flow on these segments is the downstream polygon's,
      which "0 km" does not cover, since what it does to the balance's km is not measured (routed flow does not rest on
      it); and that wet will mend both in later builds, when the size classes and the balance's flow there can move. Call
      the second area the main-flow tree's (wet calls it an estimate with limits), and cite wet's
      `research/catchment_traits_segments.md` at its v0.14.1 tag and wet's two open issues for the mend (Plan review).
- [ ] Update that file's header to the rerun: date, knowledge commit, wet version and commit, log name. Replace its
      "a second run gave byte-identical data tables" clause with what this run shows (Plan review).
- [ ] Its quotes still pass: `ONLY=research QUOTED=research/segment_low_flow.md LOG=<scratch file> Rscript
      scripts/0280-literature-verify.R`.
- [ ] `NEWS.md` bullet under a development heading, with no version change.

## Validation

- [ ] Tests pass (`devtools::test()`, on the upgraded wet)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] `python3 -I data-raw/public_sweep.py tree` and `commits` find nothing new
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the refusal by running the script on the older wet (Phase 2, first box); the three calls by
the recorded digests and the byte-identical reach table; the research sentence by the script's own count and reclassing,
not by the issue's figures.
