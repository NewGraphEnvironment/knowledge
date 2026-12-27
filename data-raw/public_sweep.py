#!/usr/bin/env python3
"""Sweep for text that must not be public (#56; moved here and its allowances added in #411).

Usage: python3 -I data-raw/public_sweep.py [tree|github|commits|all|history]

  tree     every tracked file except the exemptions; about 20 s, reads the checkout
  commits  this branch's commit messages since origin/main; under a second, reads git
  github   issue and PR titles, retitles, bodies and comments, and PR reviews and
           their comments, through the API; minutes (tree, commits and github together took
           over nine on 2026-12-21, and it grows with the repo)
  all      tree, github and commits; the default, so no argument takes those minutes
  history  every earlier revision GitHub keeps, which needs deleting in the web UI;
           never part of all; through the API, 46 s on 2026-12-23

After committing and before pushing, run tree and commits: a message not yet
committed and a file not yet added are not read. The tree prints one line
per pattern per file line; the other modes one per distinct matched text in an
item (in history, a revision), so every one of them shows at once (#463). Then a
count per pattern; exits 1 when anything is found.
"""
import json
import re
import subprocess
import sys

REPO = "NewGraphEnvironment/knowledge"

PRIVATE_REPOS = ("fish_passage_template_reporting|rtj|soul|logic|rfp|compost|kdot|sred|crate|"
                 "cyclops|rolex|compass")
# Names that were private and are public now stay out of the pattern (#411).
PUBLIC_NOW = ("crate",)
PRIVATE_REPOS = "|".join(n for n in PRIVATE_REPOS.split("|") if n not in PUBLIC_NOW)
PATTERNS = {
    "db": r"(?<![\d.])63333(?!\d)|host\s*=\s*\"localhost\"|user\s*=\s*\"(newgraph|postgres)\"|password\s*=\s*\"|"
          r":5432\b|port\s*=\s*5432|PG_[A-Z_]*SHARE|\bnewgraph DB\b",
    "key_path": r"\.config/newgraph|zotero-api-key",
    "password_manager": r"1Password|op://|\bop read\b",
    "host": r"\b(m1|M1|m4|M4|cypher|openclaw)\b|tailnet|Tailscale|Dropbox|OneDrive",
    "private_repo": rf"NewGraphEnvironment/({PRIVATE_REPOS})\b|\b(template|{PRIVATE_REPOS})#\d+",
    # Repo-shaped names, and the client/project slug class <client>_<region>_<year> (or hyphenated). The backlog
    # sweep's branch name has that shape and is not one (#463): its stem and year pass, except just after a
    # lower-case letter and a hyphen.
    "project_repo": r"\b[a-z]+_[a-z_]*\d{4}_(reporting|planning)\b|fish_passage_[a-z]+_\d{4}|\b(?!et[-_]al[-_]|(?<![a-z][-_])backlog-sweep-20\d{2}\b)[a-z]+[-_][a-z]+[-_]20\d{2}\b",
    "internal_ref": r"\bdb-newgraph\b|\bcomms/|\bpoisreport\b",
    "local_path": r"airvine|/Users/|claude-50\d|~/Projects|Projects/repo",
    "template_name": r"fish[-_]passage[-_]template[-_]reporting",
}
RX = {k: re.compile(v) for k, v in PATTERNS.items()}

# Left as they are (#56): planning/ (PWF and archives), run logs, git history (not
# swept), and the literature tables' cited quotes.
EXEMPT_PREFIX = ("planning/archive/", "scripts/logs/")
# planning/active/ is the PWF in flight, which discusses the removed text by necessity; it is
# held only to the client/project and local-path classes, which no planning file may carry.
PARTIAL = {"planning/active/": ("project_repo", "local_path")}
EXEMPT_FILE = {"data/literature_evidence.csv"}
# Per-pattern exemptions for measured false positives: site labels such as M1 in
# data tables, and the model objects m1..m3 in 0297.
EXEMPT_PATTERN = {"host": lambda f: f.endswith(".csv") or f == "scripts/0297-ch-rule-tune.R"}
# Measured false positives (#411), each a (file, text) pair and never a whole file or a whole pattern. A match is
# allowed only when its matched text, or the whole delimited token around it (the run of characters between spaces,
# quotes and commas), is one of the file's allowed strings, and a line is reported unless every one of its matches is
# allowed. A file name or URL is allowed as that whole token, so a prefix on an allowed slug (the project-repo pattern
# matches only the last two words and the year) or the same slug in another file still reports; a text allowance
# (`m1`, the record id) covers every occurrence of that text in its file, and anything else on the line still reports.
_FISS_DB = "63333"  # a fish_observation_point_id value in the workbook class table, not a port
_CANADA = "https://www.canada.ca/en/environment-climate-change/services/species-risk-public-registry/"
ALLOWED = {
    # The secret scanner's own pattern for a value to pass over, the same on all three of its rules. The whole run
    # `token()` reads, up to the pattern's first space, so a reference anywhere else in the file still reports.
    ".gitleaks.toml": {r"(?i)^(sys\.getenv|os\.(environ|getenv)|getenv|secrets\.|op://|/run/secrets/|"
                       r"null$|none$|true$|false$|function$|redacted|xxx+$|\*+$|your[_"},
    # m1 is a model object, a run-id fixture and a segment-measure column, not a host
    "tests/testthat/test-tune_score.R": {"m1"},
    "tests/testthat/test-parent_read.R": {"m1"},
    "data-raw/segment_flow_resolution_check.R": {"m1"},
    # local file names of two third-party reports, in the pdf column
    "data/bull_trout_additions.csv": {"data/rag/pdf/bull_trout/salmo_scoping_2015.pdf",
                                      "data/rag/pdf/bull_trout/kl_workshop_2018.pdf"},
    # canada.ca registry page slugs, in the url column
    "data/coho_additions.csv": {_CANADA + "consultation-documents/management-summary-coho-salmon-interior-fraser-2026.html"},
    "data/sturgeon_additions.csv": {_CANADA + "action-plans/white-sturgeon-2024.html",
                                    _CANADA + "report-progress-recovery-document/white-sturgeon-2014-2020.html"},
    "data/fiss_bcfishobs_class.csv": {_FISS_DB},
    "data/fiss_bcfishobs_class_20261208.csv": {_FISS_DB},
}
# This script spells every pattern, so the tree scan skips it whole; a line added to it is read at review.
SELF = "data-raw/public_sweep.py"
# Generated convention text below the marker is synced from soul, not edited here.
CLAUDE_MARKER = "# Agent Operating Rules"


def token(line, start, end):
    """The run of characters around a match that holds no space, quote or comma."""
    stop = lambda c: c.isspace() or c in "\"',"
    while start > 0 and not stop(line[start - 1]):
        start -= 1
    while end < len(line) and not stop(line[end]):
        end += 1
    return line[start:end]


def allowed(f, line, m):
    ok = ALLOWED.get(f, ())
    return m.group(0) in ok or token(line, m.start(), m.end()) in ok


def tree():
    files = subprocess.run(["git", "ls-files"], capture_output=True, text=True, check=True).stdout.split("\n")
    hits = []
    for f in filter(None, files):
        if f.startswith(EXEMPT_PREFIX) or f in EXEMPT_FILE:
            continue
        try:
            raw = open(f, "rb").read()
        except (IsADirectoryError, FileNotFoundError):
            continue
        # A binary file (gpkg, png) is scanned as bytes, not skipped: a gpkg carries free-text
        # notes, and skipping it would report "no hits" over text never read.
        # Only its printable runs of 8 or more characters, as `strings` reads it: compressed bytes
        # match short patterns such as m1 by chance.
        try:
            text = raw.decode("utf-8")
        except UnicodeDecodeError:
            text = "\n".join(m.group(0).decode("ascii") for m in re.finditer(rb"[\x20-\x7e\t]{8,}", raw))
        if f == "CLAUDE.md" and CLAUDE_MARKER in text:
            text = text.split(CLAUDE_MARKER, 1)[0]
        for n, line in enumerate(text.split("\n"), 1):
            for k, rx in RX.items():
                if k in EXEMPT_PATTERN and EXEMPT_PATTERN[k](f):
                    continue
                if any(f.startswith(pre) and k not in keep for pre, keep in PARTIAL.items()):
                    continue
                if f == SELF:
                    continue
                found = [m for m in rx.finditer(line) if not allowed(f, line, m)]
                if found:
                    hits.append((k, f"{f}:{n}", line.strip()[:160]))
    return hits


def gh(args):
    out = subprocess.run(["gh", "api", "--paginate", *args], capture_output=True, text=True)
    if out.returncode != 0:
        sys.exit(f"gh api {' '.join(args)} failed: {out.stdout or out.stderr}")
    # --paginate concatenates JSON arrays; split them apart.
    items, dec, s = [], json.JSONDecoder(), out.stdout.strip()
    i = 0
    while i < len(s):
        obj, j = dec.raw_decode(s, i)
        items.extend(obj)
        i = j
        while i < len(s) and s[i].isspace():
            i += 1
    return items


def matches(rx, text):
    """Each distinct matched text, in the order it first appears."""
    return list(dict.fromkeys(m.group(0) for m in rx.finditer(text)))


def exempt(url, matched):
    """The exceptions in issue and PR text, tried on each match."""
    # The R&D tracking cross-reference in PR bodies is the one private pointer
    # a public repo carries (feature-workflow.md); /gh-pr-push writes it.
    if "/pull/" in url and matched == "NewGraphEnvironment/sred":
        return True
    # issue 20 writes a formula with a term m1 (mean precipitation), not a host
    return url.endswith("/issues/20") and matched == "m1"


# A retitle entry accepted as it stands (#463): issue 4's earlier title stays on its page and GitHub offers no edit of
# it. Keyed on the event, since every retitle of an issue shares one URL, and on the matched text.
ALLOW_RENAME = {(33486712946, "M1")}


def github():
    hits = []
    sources = [
        (gh([f"repos/{REPO}/issues?state=all&per_page=100"]), "body"),
        (gh([f"repos/{REPO}/issues/comments?per_page=100"]), "body"),
        (gh([f"repos/{REPO}/pulls/comments?per_page=100"]), "body"),
    ]
    for pr in gh([f"repos/{REPO}/pulls?state=all&per_page=100"]):
        sources.append((gh([f"repos/{REPO}/pulls/{pr['number']}/reviews?per_page=100"]), "body"))
    # A retitle leaves a "renamed" entry on the page showing the old title, and it cannot be
    # deleted; editing the title does not remove what the old one said.
    renames = []
    for it in sources[0][0]:
        for ev in gh([f"repos/{REPO}/issues/{it['number']}/timeline?per_page=100"]):
            if ev.get("event") == "renamed":
                renames.append({"html_url": it["html_url"] + " (rename)", "rename_id": ev["id"],
                                "body": ev["rename"]["from"] + "\n" + ev["rename"]["to"]})
    sources.append((renames, "body"))
    for items, field in sources:
        for it in items:
            body = it.get(field) or ""
            title = it.get("title") or ""
            for k, rx in RX.items():
                for text, where in ((title, "title"), (body, "body")):
                    for matched in matches(rx, text):
                        if exempt(it["html_url"], matched) or (it.get("rename_id"), matched) in ALLOW_RENAME:
                            continue
                        hits.append((k, f"{it['html_url']} ({where})", matched))
    return hits


# Measured hits accepted as they stand: commit messages are not rewritten.
ALLOW = {("commit 34f773c", "comms/")}  # "comms/ is removed"


def commits():
    """This branch's commit messages, which become public; earlier history is exempt."""
    out = subprocess.run(["git", "log", "--format=%h%x00%B%x01", "origin/main..HEAD"],
                         capture_output=True, text=True, check=True).stdout
    hits = []
    for rec in filter(None, (r.strip() for r in out.split("\x01"))):
        sha, msg = rec.split("\x00", 1)
        for k, rx in RX.items():
            for matched in matches(rx, msg):
                if (f"commit {sha}", matched) not in ALLOW:
                    hits.append((k, f"commit {sha}", matched))
    return hits


def history():
    """Every earlier revision of an issue or PR body, a comment, a PR review or a review comment
    (GraphQL userContentEdits). GitHub shows these to anyone who can read the item; only the web
    UI deletes them, so this mode lists what is still to delete rather than failing the default
    sweep. Each connection's totalCount is checked against its page, so a long thread stops the
    run instead of reading as clean."""
    E = "userContentEdits(first:100){totalCount nodes{editedAt diff}}"
    C = f"comments(first:50){{totalCount nodes{{url {E}}}}}"
    issues_q = ("query($o:String!,$r:String!,$c:String){repository(owner:$o,name:$r){"
                f"issues(first:20,after:$c){{pageInfo{{hasNextPage endCursor}} nodes{{url {E} {C}}}}}}}}}")
    R = f"reviews(first:20){{totalCount nodes{{url {E} comments(first:20){{totalCount nodes{{url {E}}}}}}}}}"
    prs_q = ("query($o:String!,$r:String!,$c:String){repository(owner:$o,name:$r){"
             f"pullRequests(first:10,after:$c){{pageInfo{{hasNextPage endCursor}} nodes{{url {E} {C} {R}}}}}}}}}")
    limits = {"comments": 50, "reviews": 20, "review comments": 20, "edits": 100}

    def full(conn, what, where):
        if conn["totalCount"] > limits[what]:
            sys.exit(f"history: {where} has {conn['totalCount']} {what}, more than one page reads")
        return conn["nodes"]

    hits = []
    owner, name = REPO.split("/")
    for query, key in ((issues_q, "issues"), (prs_q, "pullRequests")):
        cursor = None
        while True:
            args = ["graphql", "-f", f"query={query}", "-F", f"o={owner}", "-F", f"r={name}"]
            if cursor:
                args += ["-F", f"c={cursor}"]
            out = subprocess.run(["gh", "api", *args], capture_output=True, text=True)
            if out.returncode != 0:
                sys.exit(f"gh api graphql failed: {out.stdout or out.stderr}")
            page = json.loads(out.stdout)["data"]["repository"][key]
            for it in page["nodes"]:
                objs = [it] + full(it["comments"], "comments", it["url"])
                for rv in full(it["reviews"], "reviews", it["url"]) if "reviews" in it else []:
                    objs += [rv] + full(rv["comments"], "review comments", rv["url"])
                for obj in objs:
                    for ed in full(obj["userContentEdits"], "edits", obj["url"]):
                        for k, rx in RX.items():
                            for matched in matches(rx, ed.get("diff") or ""):
                                if not exempt(obj["url"], matched):
                                    hits.append((k, f"{obj['url']} (revision {ed['editedAt']})", matched))
            if not page["pageInfo"]["hasNextPage"]:
                break
            cursor = page["pageInfo"]["endCursor"]
    return hits


def generated():
    """CLAUDE.md below its marker: synced from soul, public in the repo though not on the site.
    Reported, not failed: a fix belongs at the source, in soul, not here."""
    text = open("CLAUDE.md", encoding="utf-8").read()
    if CLAUDE_MARKER not in text:
        return {}
    text = text.split(CLAUDE_MARKER, 1)[1]
    return {k: len(rx.findall(text)) for k, rx in RX.items() if rx.search(text)}


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else "all"
    if mode not in ("tree", "github", "commits", "all", "history"):
        sys.exit(f"unknown mode {mode!r}: use tree, github, commits, all or history")
    hits = []
    if mode in ("tree", "all"):
        hits += tree()
    if mode in ("github", "all"):
        hits += github()
    if mode in ("commits", "all"):
        hits += commits()
    if mode == "history":
        hits += history()
    if mode in ("tree", "all"):
        g = generated()
        print("generated CLAUDE.md conventions (not failed; fix in soul):",
              ", ".join(f"{k} {v}" for k, v in sorted(g.items())) or "no hits")
    for k, where, text in sorted(hits):
        print(f"{k:16} {where}  {text}")
    counts = {}
    for k, _, _ in hits:
        counts[k] = counts.get(k, 0) + 1
    print("--", ", ".join(f"{k} {v}" for k, v in sorted(counts.items())) or "no hits")
    sys.exit(1 if hits else 0)


if __name__ == "__main__":
    main()
