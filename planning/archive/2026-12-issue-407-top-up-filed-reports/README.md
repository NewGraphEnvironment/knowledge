## Outcome

`0153-reports-to-zotero.py --top-up` visits the reports already filed in the group library, which a normal run skips, and attaches the data files their EcoCat page lists and their parent lacks (never a PDF; `.xlsm` now read as a data file). The rules that keep it from doing harm to a shared library: a name held by a live attachment with a file (filename or title), bytes held under another name, a name whose trashed copy held a file, and a file a `bytes=0-0` Range probe says is over `MAX_MB`, under 512 bytes or not served are all left alone and named in the log. The count then the live pass ran in this move (the owner's answer 1a): 60 files attached to the existing parents of 45 reports. The gap was mostly `.zip` shapefiles and `.xls` an earlier run left, not only the `.xlsx` that #399 freed. A same-size mutant restored within a second leaves a stale `.pyc` that a later run loads, which briefly read as a failing case.

## Measurement

247 filed reports across nine collections, 54 with a data file missing, 75 files as rows and 72 distinct (three parents sit in two collections). 60 attachable files (about 180 MB, largest 21 MB), 11 over the 25 MB cap (782 MB) and 1 dead link. The count takes about 4 minutes against the live library, not hours. After the live pass a second dry run's missing set equals the 12 files the log names as not attached. `includeTrashed=1` on a parent's children returns trashed children on the real API (3 of 3 probed).

## Evidence

`scripts/logs/zotero/20261214_0153_top_up_*` (count, live, check).

Closed by: the pull request for branch 407-0153-attach-the-xlsx-and-docx-files-that
