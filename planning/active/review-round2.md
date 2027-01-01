## Checklist read

- code-check-python.md: in full.
- code-check-r.md: read by heading. Read: "A URL handed to a reader goes through R's 60 s connection timeout", "A `data-raw/` script must load the source tree, not the installed package", "Regenerated binaries churn git even when nothing changed", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising". 138 of 142 headings not read.
- code-check-shell.md: read by heading. Read: "A `git push` can land and still report failure", "A `curl` in a parallel fan-out needs `--max-time`", "`curl -o` without `-L` saves the redirect page as the download", "A failed `git fetch` leaves the comparison you make next reading stale refs", "A heredoc whose body contains its own delimiter ends early", "A `pgrep -f` waiter matches a waiter's command line". 75 of 81 headings not read.
- code-check-spatial.md: no heading names a tool or shape this diff uses. 103 of 103 headings not read.
- code-check.md: read by heading. Read: the prose of all 14 headings under Mechanisms, "Percent-encode a URL at construction", "Documentation Staleness", "A link to a repo-hosted artifact must be tracked", "\"Public bucket\" != listable", "Do not edit files a long test run is reading". 20 of 39 headings not read.

index, diff and changed files read from file.

## Clean

No issues found.

What was checked (read-only probes):

- HEAD at both addresses: same ETag and length for `fdis/README.md`, the NuSEDS v1 README, manifest and records file, and the FDIS v2 and v3 manifests. The review-grade manifest and receipt and two keys under the private `rag/` prefix answer 403 at both.
- Repeated GETs at the new address were cache misses each time, with no `age` or `cache-control` header, so I found no sign that a republished file is served stale to `nuseds_read()`.
- `method.rds` against the `b4997a01` copy: only `svg$flow` (equal once the old address is replaced), `meta$written` and `meta$commit` differ.
- No tracked file pins the old md5 of any changed file.
- Old-address search of tracked code, configuration and documents: only the accepted records and the S3 line of `review_grade_check.R`.
- `data-raw/public_sweep.py` in `commits` and `tree` modes: no hits. `planning/active/` was also searched for home paths, host names and private repository names: nothing found.
