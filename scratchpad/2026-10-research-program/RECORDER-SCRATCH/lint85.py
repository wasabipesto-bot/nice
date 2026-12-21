import runpy, tempfile, os, subprocess, re
from pathlib import Path
g = runpy.run_path('PUBLIC/publish.py', run_name='notmain')
date = subprocess.run(["date","-u","+%Y-%m-%d"],capture_output=True,text=True).stdout.strip()
with tempfile.TemporaryDirectory(prefix="nc-lint-", dir=os.path.expanduser("~/.cache/nc-stage")) as tmp:
    st=Path(tmp)
    sk = g['copy_tree'](st); g['chunks_archive'](st); ids=g['experiments'](st); g['findings'](st); g['handwritten'](st,date)
    bad,watch=g['lint'](st); miss=g['dangling'](st)
    print("BAD", len(bad)); [print(" ",b) for b in bad[:40]]
    print("WATCH", len(watch)); [print(" ",w) for w in watch[:15]]
    print("DANGLING", len(miss)); [print(" ",m) for m in list(miss)]
    print("IDs present:", [i for i in ["C12.82","C12.83","C12.84","C12.85","C2.2","C1.2","C3.2","C4.1","C2.1"] if i in (ids or [])] if ids else "n/a")
    ex = (st/"EXPERIMENTS.md").read_text()
    print("in published EXPERIMENTS:", [i for i in ["C12.82","C12.83","C12.84","C12.85","C2.2","C1.2","C3.2","C4.1","F12S.14","CMP.1","TB.1","AG.1","C6B.1","C6B.2","TB.2","C12.86","C4.2"] if f"## {i} " in ex])
    r = (st/"RESULTS.md"); print("RESULTS.md staged", r.exists())
    links = sorted(set(re.findall(r"\]\(([^)#]+)", r.read_text())))
    bad_links=[l for l in links if not l.startswith("http") and not (st/l).exists()]
    print("RESULTS links", len(links), "unresolved", bad_links)
    for q in ["C6B/PROOF-PART1.md","C6B/check-B/member.py","AGENDA/line-a-test/RESULT.md","PUSH24/XII6/run2/sample1pct/RESULT.md","PUSH24/XII6/run2/sample1pct/run1_lines.txt.gz","contrib-checks/pr158/CHECK-A.md","contrib-checks/pr157/B/keys_rows_bits.txt","contrib-checks/compile-2026-12-21/REPORT.md","AGENDA/LINE-A-STEP1.md","TOOLS/CMP/REPORT-2.md","AGENDA/AGENDA-2026-12-21.md","AGENDA/CHECK-B.md","AGENDA/check-B/tree.c","AGENDA/LINE-A-STEP1.md","AGENDA/lanepack.c","TOOLS/CMP/REPORT.md","TOOLS/CMP/judge","TOOLS/CMP/export.sh","F12S/audit10-work","AGENDA","PUSH24/XII6/run2/sample1pct","F12S/conj12s/AUDIT-INT10.md","F12S/conj12s/Generated/MixedLedger.lean","RESULTS-CHECK.md","RESULTS-SOURCES.md","results-check","L7/PLATFORMS-2026-12-21.md","L7/platforms-2026-12-21",
              "contrib-checks/pr138/CHECK-A.md","contrib-checks/pr152/CHECK-B.md","contrib-checks/pr138/B/upper.out","contrib-checks/pr144/B/out/keyw.txt",
              "F12S/conj12s/F12S/Remaining11.lean","F12S/conj12s/Generated","F12S/conj12s/NOTES-INT10.md","F12S/conj12s/F12S/C38C45C46.lean"]:
        print(" ", q, (st/q).exists())
    tot = sum(p.stat().st_size for d in ["contrib-checks/pr138","contrib-checks/pr140","contrib-checks/pr142","contrib-checks/pr144","contrib-checks/pr146","contrib-checks/pr148","contrib-checks/pr150","contrib-checks/pr152"] for p in (st/d).rglob("*") if p.is_file())
    print("pr138-152 staged bytes", tot)
