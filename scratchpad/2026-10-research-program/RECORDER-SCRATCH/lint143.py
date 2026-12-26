import runpy, tempfile, os, re
from pathlib import Path
g = runpy.run_path('PUBLIC/publish.py', run_name='notmain')
with tempfile.TemporaryDirectory(prefix="nc-lint-", dir=os.path.expanduser("~/.cache/nc-stage")) as tmp:
    st=Path(tmp); sk=g['copy_tree'](st); g['chunks_archive'](st); g['experiments'](st); g['findings'](st); g['handwritten'](st,"2026-12-23")
    bad,watch=g['lint'](st); miss=g['dangling'](st)
    print("BAD",len(bad),bad[:8]); print("WATCH",len(watch),watch[:8]); print("dangling",len(miss))
    print("skipped", [s for s in (sk or []) if any(k in str(s) for k in ("W3",))])
    print("q1 staged?", (st/"EX/q1").exists(), "W2?", (st/"W2").exists())
    e=(st/"EXPERIMENTS.md").read_text()
    for q in ["Z12/AUDIT-N5.md","Z12/audit-n5","Z12/audit-n5/eventeo-logs/nanoda.json","Z12/audit-n5/eventeo-logs/build.log","Z12/BRIEF-N5-AUDIT.md","Z12/N5-PORT-LOG.md","Z12/N5-PORT-DESIGN.md","Z12/n5"]: print("  staged?", q, (st/q).exists())
    print("ids", [i for i in ("Z12.7","C4.27") if f"## {i} " in e])
    for f in ["W2/REFEREE-P6B-AB.md","W2/P6-TEMPLATES.md"]:
        t=(st/f).read_text()
        for p in sorted(set(re.findall(r'`([A-Za-z0-9_.~-]+/[A-Za-z0-9_./-]*)`', t))):
            q=p.split(' ')[0]
            if q.startswith(('~','github.com','paper/','conjectures/','src/','txt/')): continue
            if not ((st/q).exists() or (st/f).parent.joinpath(q).exists()): print("  cite-missing", f, p)
