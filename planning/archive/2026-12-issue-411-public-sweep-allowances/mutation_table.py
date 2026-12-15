"""The mutation table for data-raw/public_sweep.py (#411). Usage: python3 -I mutation_table.py <repo root>.

Copies the script and the files its allowances name into a scratch git repository, plants one change at a time
and prints a Markdown table: each run must exit 1 with exactly the planted hit, and exit 0 with it restored."""
import os, re, shutil, subprocess, sys, tempfile
SRC = sys.argv[1]
FILES = ["data-raw/public_sweep.py", "tests/testthat/test-tune_score.R", "tests/testthat/test-parent_read.R",
         "data-raw/segment_flow_resolution_check.R", "data/bull_trout_additions.csv", "data/coho_additions.csv",
         "data/sturgeon_additions.csv", "data/fiss_bcfishobs_class.csv", "data/fiss_bcfishobs_class_20261208.csv", "DESCRIPTION"]
ROOT = tempfile.mkdtemp(prefix="sweep_scratch_")

def fresh():
    shutil.rmtree(ROOT); os.makedirs(ROOT)
    for f in FILES:
        os.makedirs(os.path.join(ROOT, os.path.dirname(f)), exist_ok=True)
        shutil.copy(os.path.join(SRC, f), os.path.join(ROOT, f))
    open(os.path.join(ROOT, "CLAUDE.md"), "w").write("# scratch\n# Agent Operating Rules\n")
    subprocess.run(["git", "init", "-q"], cwd=ROOT, check=True)

def track():
    subprocess.run("git add -A", shell=True, cwd=ROOT, check=True)

def sweep():
    track()
    r = subprocess.run(["python3", "-I", "data-raw/public_sweep.py", "tree"], cwd=ROOT, capture_output=True, text=True)
    hits = [l for l in r.stdout.split("\n") if l and not l.startswith(("generated", "--"))]
    return r.returncode, hits

def edit(path, old, new, count=1):
    p = os.path.join(ROOT, path); t = open(p).read()
    assert t.count(old) >= 1, (path, old)
    open(p, "w").write(t.replace(old, new, count))

rows = []
def case(label, mutate, expect_files, expect_n=None, restore=lambda: None):
    fresh(); mutate()
    rc, hits = sweep()
    files = sorted({h.split()[1].split(":")[0] for h in hits})
    ok = rc == 1 and files == sorted(expect_files) and (expect_n is None or len(hits) == expect_n)
    rc2 = None
    if restore:
        fresh(); restore(); rc2, _ = sweep()
    rows.append((label, rc, len(hits), ",".join(files), "ok" if ok else "FAIL", rc2))

fresh(); rc, hits = sweep(); rows.append(("baseline (allowances as committed)", rc, len(hits), "", "ok" if rc == 0 else "FAIL", None))
S = "data-raw/public_sweep.py"
case("crate put back into PRIVATE_REPOS", lambda: edit(S, 'PUBLIC_NOW = ("crate",)', 'PUBLIC_NOW = ()'), ["DESCRIPTION"], 1)
# each allowance deleted: replace the literal with a sentinel
dele = [
 ("test-tune_score.R m1", '"tests/testthat/test-tune_score.R": {"m1"},', '"tests/testthat/test-tune_score.R": {"x"},', "tests/testthat/test-tune_score.R", 23),
 ("test-parent_read.R m1", '"tests/testthat/test-parent_read.R": {"m1"},', '"tests/testthat/test-parent_read.R": {"x"},', "tests/testthat/test-parent_read.R", 5),
 ("segment_flow_resolution_check.R m1", '"data-raw/segment_flow_resolution_check.R": {"m1"},', '"data-raw/segment_flow_resolution_check.R": {"x"},', "data-raw/segment_flow_resolution_check.R", 5),
 ("bull_trout salmo_scoping_2015", '"data/rag/pdf/bull_trout/salmo_scoping_2015.pdf",', '"x",', "data/bull_trout_additions.csv", 1),
 ("bull_trout kl_workshop_2018", '"data/rag/pdf/bull_trout/kl_workshop_2018.pdf"}', '"x"}', "data/bull_trout_additions.csv", 1),
 ("coho interior-fraser-2026", '"consultation-documents/management-summary-coho-salmon-interior-fraser-2026.html"', '"x"', "data/coho_additions.csv", 1),
 ("sturgeon white-sturgeon-2024", '_CANADA + "action-plans/white-sturgeon-2024.html"', '_CANADA + "x"', "data/sturgeon_additions.csv", 1),
 ("sturgeon white-sturgeon-2014", '_CANADA + "report-progress-recovery-document/white-sturgeon-2014-2020.html"', '_CANADA + "x"', "data/sturgeon_additions.csv", 1),
 ("fiss_bcfishobs_class 63333", '"data/fiss_bcfishobs_class.csv": {_FISS_DB},', '"data/fiss_bcfishobs_class.csv": {"x"},', "data/fiss_bcfishobs_class.csv", 1),
 ("fiss_bcfishobs_class_20261208 63333", '"data/fiss_bcfishobs_class_20261208.csv": {_FISS_DB},', '"data/fiss_bcfishobs_class_20261208.csv": {"x"},', "data/fiss_bcfishobs_class_20261208.csv", 1),
]
for label, old, new, f, n in dele:
    def m(old=old, new=new):
        p = os.path.join(ROOT, S); t = open(p).read(); assert t.count(old) == 1, old; open(p, "w").write(t.replace(old, new))
    case(f"allowance deleted: {label}", m, [f], n)
# plants
def plant_m4():
    edit("tests/testthat/test-parent_read.R", "m1", "m1 # m4")
case("an m4 token added on a line of an allowed m1 file", plant_m4, ["tests/testthat/test-parent_read.R"], 1)
def plant_prefix():
    edit("data/sturgeon_additions.csv", "/action-plans/white-sturgeon-2024.html", "/action-plans/acme-white-sturgeon-2024.html")
case("a client-style prefix on an allowed slug (sturgeon)", plant_prefix, ["data/sturgeon_additions.csv"], 1)
def plant_year():
    edit("data/bull_trout_additions.csv", "salmo_scoping_2015.pdf", "salmo_scoping_2016.pdf")
case("an allowed slug with a changed year (bull trout)", plant_year, ["data/bull_trout_additions.csv"], 1)
def plant_other_file():
    os.makedirs(os.path.join(ROOT, "R"), exist_ok=True)
    open(os.path.join(ROOT, "R/other.R"), "w").write("fit <- lm(y ~ x)\nm1 <- fit\n")
case("m1 in a non-csv file not on the list (R/other.R)", plant_other_file, ["R/other.R"], 1)
def plant_slug_elsewhere():
    open(os.path.join(ROOT, "data/other_additions.csv"), "w").write("url\nhttps://www.canada.ca/en/x/white-sturgeon-2024.html\n")
case("an allowed project slug in a file not on the list", plant_slug_elsewhere, ["data/other_additions.csv"], 1)
def plant_63333():
    open(os.path.join(ROOT, "data/other.csv"), "w").write("port,x\n63333,1\n")
case("63333 in a csv not on the list", plant_63333, ["data/other.csv"], 1)
def plant_in_script():
    open(os.path.join(ROOT, S), "a").write("\n# m4 63333\n")
fresh(); r = subprocess.run(["python3", "-I", "data-raw/public_sweep.py", "trees"], cwd=ROOT, capture_output=True, text=True)
rows.append(("a mistyped mode (trees) refuses instead of reading as clean", r.returncode, 0, "", "ok" if r.returncode not in (0, 1) or (r.returncode == 1 and "unknown mode" in r.stderr) else "FAIL", None))
fresh(); plant_in_script(); rc, hits = sweep(); rows.append(("a line added to the script itself (the accepted self-exemption, not a pass)", rc, len(hits), "", "not reported", None))
shutil.rmtree(ROOT)
print("| Case | exit | hits | files | verdict | exit with the allowance restored |\n|---|---|---|---|---|---|")
for l, rc, n, f, v, rc2 in rows:
    print(f"| {l} | {rc} | {n} | {f} | {v} | {'' if rc2 is None else rc2} |")
bad = [r for r in rows if r[4] == "FAIL"]
sys.exit(1 if bad else 0)
