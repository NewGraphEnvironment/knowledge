## Checklist read

- code-check-python.md: in full.
- code-check-r.md: read by heading. Read: "Read-back shape must match write-back shape", "Moving prose into a code chunk hides it from tools that scan the document", "A URL handed to a reader goes through R's 60 s connection timeout", "A `data-raw/` script must load the source tree, not the installed package", "Regenerated binaries churn git even when nothing changed", "R's default curl user-agent fails on canada.ca". 136 of 142 headings not read.
- code-check-shell.md: read by heading. Read: "`curl -o` without `-L` saves the redirect page as the download", "An S3 multipart ETag depends on the uploader's part size", "A `curl` in a parallel fan-out needs `--max-time`". 78 of 81 headings not read.
- code-check-spatial.md: read by heading. Read: "Test HTTP range support by a 206, not by `Accept-Ranges`". 102 of 103 headings not read.
- code-check.md: read by heading. Read: the prose of all 14 headings under Mechanisms, "\"Public bucket\" != listable", "Documentation Staleness", "Percent-encode a URL at construction", "A link to a repo-hosted artifact must be tracked". 21 of 39 headings not read.

index, diff and changed files read from file.

## Clean

No issues found.

What was checked (read-only probes):

- Both addresses, HEAD: same ETag and length for `fdis/README.md`, the NuSEDS v1 README, manifest and records file, and the FDIS v2 and v3 manifests. `habitat/review_grade/manifest.json` answers 403 at both.
- R's `curl` with its default user agent gets 200 at the new address, and a range request gets 206.
- The new address showed no edge caching (every repeated GET was a miss, no `age` header), so I found no stale manifest/Parquet pairing risk for `nuseds_read()` after a republish.
- `method.rds` against the `b4997a01` copy: only `svg$flow` (equal once the URL is replaced), `meta$written` and `meta$commit` differ.
- Old-address search of tracked files outside `planning/` and `scripts/logs/`: only the accepted records and the S3 line of `review_grade_check.R`.
- `planning/active/`, `NEWS.md` and the branch's commit messages, searched for home paths, host names and private repository names: nothing found.
