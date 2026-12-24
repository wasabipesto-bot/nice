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
    for q in ["Z12/AUDIT-N4.md","Z12/N4-EXTERIOR.md","Z12/n4/closure.py","Z12/audit-n4/N4Audit.lean","Z12/n4-lean/MANIFEST.txt","Z12/n4-lean/compile.sh","Z12/n4-lean/N4/Check.lean","Z12/n4-lean/N4/Rate.lean","Z12/n4-lean/N4/Final.lean","Z12/N2-ODD-PRIME-POWERS.md","W3/C4-PROVE.md","W3/c4a/count_small.c","W3/c4a/__pycache__","W3/c4b-ref","W3/BRIEF-C4.md","W3/BRIEF-PE.md","W3/TL-2Q.md","W3/tl2q-pe"]: print("  staged?", q, (st/q).exists())
    print("ids", [i for i in ("Z12.4","C4.3","C4.4") if f"## {i} " in e])
    for f in ["W2/REFEREE-P6B-AB.md","W2/P6-TEMPLATES.md"]:
        t=(st/f).read_text()
        for p in sorted(set(re.findall(r'`([A-Za-z0-9_.~-]+/[A-Za-z0-9_./-]*)`', t))):
            q=p.split(' ')[0]
            if q.startswith(('~','github.com','paper/','conjectures/','src/','txt/')): continue
            if not ((st/q).exists() or (st/f).parent.joinpath(q).exists()): print("  cite-missing", f, p)
