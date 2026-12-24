## Checklist read

- `code-check-python.md`: in full (9 headings).
- `code-check.md`: the prose of all 14 mechanisms, plus "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present" and ""Public bucket" ≠ listable: GetObject vs ListBucket"; 22 of 39 headings not read.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`", "A failed `git fetch` leaves the comparison you make next reading stale refs", "A skill's bash blocks run as separate calls, and its `$` + digits are replaced by its arguments", "A sed/awk range can run to EOF", "`grep -c` prints the count AND exits 1 when it is zero", "A `git push` can land and still report failure, so confirm the ref rather than the exit code"; 70 of 77 not read.
- `code-check-r.md`: "`load_all()` refuses an installed dependency below the `Imports:` floor, so measure old-against-new from a frozen worktree", "Two repos pinning the same remote at different tags is an unsolvable install"; 135 of 137 not read.
- `code-check-spatial.md`: "FWA lookup area follows watershed codes, so side channels get the river's"; 102 of 103 not read.
- index, diff and changed files read from file.

## Findings

- **[severity: fragile]** planning/backlog.md:2099 (the same text at planning/active/backlog_pass.py:75): batch 91's proof says both published trees "are still the ones the last run read (their manifests' dates, 2026-12-24)". That is the day the manifests were read, not their dates: they were built 2026-12-04T22:59:28Z (catchment) and 2026-12-05T01:46:19Z (discharge), as this pass's own Verified paragraph and `data/segment_low_flow_run.csv` say. The batch's next step turns on whether wet has republished ("If wet has republished by then, compare ... and leave the three tracked tables as they are"), so a session that compares the live manifests' dates with the one given here finds a mismatch, concludes wet has republished, and drops the exact rerun proof. State the two build dates, and 2026-12-24 as the day they were read.
  - **Rule:** none

## Checked and holding

- `backlog_pass.py` run on `origin/main`'s file gives the branch's `planning/backlog.md` byte for byte.
- The closed-list pull requests and issues, the open state of #162, #239, #429, #509 and #512, the 73-issue frozen list, and the placed-count total (the split of 13 singles and 27 on tracks was not recounted).
- The five internal calls; wet 0.14.0's release date, its two new exports and `wet_catalog(tree = "catchment")`; wet's two searches and its two open issues; the three public manifests.
- The five claimed branches: none names #509 or changes a file batch 91 touches. PR #514 rewrites the four older places.
- The database holding the published build has no `discharge.wet_load`.
- Private text: the added lines were searched for home paths, host names, ports and private repository names. Nothing new: the resume block's mention of a sibling repository is already in archived plans on `main`.
- Not checked: the research-file check, the lanes and model checks, and a rerun of the low-flow script.
