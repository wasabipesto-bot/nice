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
    print("in published EXPERIMENTS:", [i for i in ["C12.82","C12.83","C12.84","C12.85","C2.2","C1.2","C3.2","C4.1","F12S.14","CMP.1","TB.1","AG.1","Z3.1","Z3.2","Z3.3","Z3.4"] if f"## {i} " in ex])
    r = (st/"RESULTS.md"); print("RESULTS.md staged", r.exists())
    links = sorted(set(re.findall(r"\]\(([^)#]+)", r.read_text())))
    bad_links=[l for l in links if not l.startswith("http") and not (st/l).exists()]
    print("RESULTS links", len(links), "unresolved", bad_links)
    for q in ["Z3/AUDIT-LEAN.md","Z3/audit-lean/AuditZA.lean","Z3/READING-PAPER.md","Z3/b1/legal.py","Z3/READING-EXTENSIONS.md","Z3/b2/rates.py","Z3/REFEREE-P2.md","Z3/c/tk.c","Z3/c/tk","Z3/BRIEF.md"]:
        print(" ", q, (st/q).exists())
    tot = sum(p.stat().st_size for d in ["contrib-checks/pr138","contrib-checks/pr140","contrib-checks/pr142","contrib-checks/pr144","contrib-checks/pr146","contrib-checks/pr148","contrib-checks/pr150","contrib-checks/pr152"] for p in (st/d).rglob("*") if p.is_file())
    print("pr138-152 staged bytes", tot)
