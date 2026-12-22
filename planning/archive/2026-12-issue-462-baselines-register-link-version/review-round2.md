## Checklist read

- code-check-python.md: in full.
- code-check-r.md: read by heading: "Read-back shape must match write-back shape", "`$` on a list partial-matches, so a longer sibling key answers for a missing one", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests"; the other headings (about 160) not read, since the diff touches no R code, only a csv edited as text, a YAML block of R expressions and prose.
- code-check-shell.md: no heading read (the diff holds no shell); all headings unread.
- code-check-spatial.md: no heading read (nothing spatial in the diff); all headings unread.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped); no other heading read.

## Findings

- **[severity: bug]** research/habitat_literature.md:110 (and 117-118) — In "Chinook's baselines", the diff renamed the first table's "link now" column to "before link 0.107.0" and wrote that link's `default` holds 0.5 m³/s since 0.107.0 (lines 48, 68, 89, 135), but the "What it shows" table two paragraphs later still heads its MAD 0.28 column "pick from the flow start, now", against "pick from the flow start, proposed" for 0.5. After #462 the flow start of link's `default` now is the 0.5 one, so the header states the opposite of the section's own new sentences. The reflowed paragraph under it (117-118, which the diff touched) likewise sets "link's ... flow start 199" (0.28) against "ours 213" (0.5) in the present tense, while its last sentence was changed to "as the run read it, before 0.107.0". The plan's validation search covered `today` but not `now`, which is how it was missed. A time qualifier like the one added elsewhere ("before link 0.107.0", "as the run read it") fixes both.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: bug]** research/README.md:44 — The `grayling_rearing_tuned.md` row still says "on the published tables `default` is outside the region ... and the evidence for a new baseline is `grayling_habitat.md`". That is true only of link's `default` before 0.107.0 (`g<=0.0349`). The diff added "link's `default` holds it since 0.107.0" to the next row (line 45). It also edited `grayling_rearing_tuned.md` itself to say the limit is 5.49 % since 0.107.0. And `grayling_habitat.md:68` says the proposed `default`, now link's, "is itself the pick" on the published tables. So two adjacent README rows now disagree: one says `default` is outside the region on the published tables, the other that link's `default` is the baseline that is the pick there. The row is outside the diff, but it is the only README row describing these files that was left unchanged.
  - **Rule:** code-check.md "Written data outlives the fix"

Checked and holding: the In brief's "the other four values unchanged" and "before 0.107.0" values (GR at link v0.78.1 through v0.106.0, then v0.107.0); CH's other five values unchanged between v0.106.0 and v0.107.0 and at v0.109.0; bcfishpass's CH row still 0.28 at v0.107.0; every register row is checked at its own tag (`R/baselines_register.R:108-125`), so mixing 0.106.0 and 0.107.0 CH rows breaks no test; `.knw_report_csv()`'s `type.convert` keeps "0.107.0" as character, so the block's regex expectation sees a string, and `grepl()` on a missing row gives `logical(0)`, which the generator refuses; no vignette, `inst/method/` file, test or `R/` comment quotes the three values as proposed or the old values as link's; the renamed headings keep the words the archives cite ("The baseline we propose", "Chinook's baselines").

Not a finding: `planning/active/progress.md` (the Resume block) carries a `~/Projects/...` checkout path that `data-raw/public_sweep.py`'s `local_path` pattern matches in `planning/active/`. It is the coordinator's park template, which earlier archives carry too, and `/planning-archive` moves it out of the swept path before the PR.

index, diff and changed files read from file
