# Findings — research/zotero_database.md: re-verify against the Zotero and cred in use (#575)

## Issue context

**If we do it:** store builds rest on a check of how Zotero keeps its database now. **If we never do:** the file describes Zotero as read on 2026-10-31, and a change in how it writes would show first as a store missing papers.

Move 86 of `planning/backlog.md`, batch 105, which holds the detail. It waits on nothing: start it with `/planning-init <this issue>`. When the plan finds that it is more than one pull request's work, it carries the first piece and files each other piece as its own issue naming move 86, and places it nowhere in the backlog file.

The research-file check flags `research/zotero_database.md` for age: it was verified on 2026-10-31, with later readings to 2026-12-19. The cred installed is the version already measured (0.17.0, 2026-12-31), so Zotero is the likelier change: it was 10.0.7 at the first measurement (2026-10-31), the later logs do not name their version, and 10.0.11 is installed (2027-01-02).

- [ ] `data-raw/zotero_copy_check.R` rerun on the Zotero and cred installed, with its log, and the file names the Zotero version this time
- [ ] Each statement read against the scripts and the cred version it names, and against that log
- [ ] The live file's header bytes and a plain read-only open of it read by hand with Zotero open: the check's log does not show the first, and the check does not make the second
- [ ] What the file says of an attachment whose file has not arrived read again in the installed version's own sync code, which the check does not reach. Three scripts act on that reading, `R/zot_check_files.R`, `R/literature_verify.R` and `scripts/0270-habitat-collection-build.py`: if it has changed, the change to the code is filed as an issue of its own
- [ ] A current `**Verified:**` date, and `research/README.md`'s row agrees

Found by the backlog pass of 2026-12-31 (#572) and placed by the pass of 2027-01-02 (#580).
