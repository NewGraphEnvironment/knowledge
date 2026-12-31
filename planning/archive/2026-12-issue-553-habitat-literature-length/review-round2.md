## Checklist read

`code-check-python.md`: in full (11 headings). `code-check.md`: the prose of the 14 H3 under `## Mechanisms` and "Documentation Staleness"; 24 of its 39 headings not read. `code-check-r.md`: index entries only, no full section read (142 headings). `code-check-shell.md`: index entries only, no full section read (79 headings). `code-check-spatial.md`: index entries only, no full section read (103 headings). Index, diff and changed files read from file.

## Findings

- **[severity: bug]** `research/habitat_literature.md:13-14` — "The evidence table has grown to 17 species codes and many more variables, each read in its own file (`README.md` lists them)" is not true. There is no file of its own for pink, chum, Dolly Varden or Colorado River cutthroat, all among the 17 codes, nor for variables such as elevation, valley width, lake area or wetland area. The old text made no per-species claim: it said what the listed variables say is in the files it named. A reader will look for reviews that do not exist. Saying that the other species and variables are read in other research files, listed in `README.md`, without "each ... its own", holds.
  - **Rule:** none

- **[severity: fragile]** `research/habitat_literature.md:14-15` — "The intrinsic-potential models behind several of these sources are in `ip_models.md`": the fold removed the names that followed "these sources" (Rebellato, Cooney & Holzer, Busch, Agrawal, Woll) and the list of files before them. No source is now named anywhere above the phrase, so it points at nothing, or reads as the files in `README.md`. "behind several sources cited here" would hold.
  - **Rule:** none

- **[severity: fragile]** `research/habitat_literature.md:145-147` (and the table cell at line 136) — a qualifier is gone. The old "Rearing gradient" bullet said "Isaak 2015 trimmed **natal habitat** at 15 %". No sentence of the new file says the 15 % cut was made on Isaak et al.'s bull trout and cutthroat natal (spawning and rearing) habitat network; it now reads only as a cut of "their stream network". The ledger (`planning/active/findings.md:353-354`) says the qualifier "reads there as the line being not ... a test of where young bull trout stop". That sentence says what the line does not test, not what habitat was cut, so the ledger entry is not right either. `tuning/bull_trout_rearing.md` still says "natal habitat", but the new file points there only for picks and distances.
  - **Rule:** none

- **[severity: fragile]** `planning/active/findings.md:229-230` — false ledger entry. It gives the new wording of "Neither study states a limit." as "neither study states one". The file says "neither study states a limit" (`research/habitat_literature.md:141`), as the entry just above it (line 228) also quotes.
  - **Rule:** none

Checked and holding: the gate log's counts (1,346 rows; 814, 340, 123, 9, 60); the six unsourced timing windows; the coho key note; the four moved rearing-gradient statements; the other citers of the file (the four bull trout files, `bt_spawning.md`, `access_gradients.md`, `ip_models.md`, `baseline_anchoring.md`, the tuning block, `baselines.csv` line 12, the README row). The public sweep's `tree` and `commits` modes report no hits.
