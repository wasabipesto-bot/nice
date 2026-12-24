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
    for q in ["W3/TL-2Q-JC.md","W3/tl2q-jc","W3/tl2q-jc-ref","W3/BRIEF-JC.md","Z12/N2-ODD-PRIME-POWERS.md","Z12/N2-REFEREE.md","Z12/n2-ref/A1.out","Z12/n2/check.py","Z12/n2/census-pkg.tsv","Z12/n2/flagged.txt","Z12/n2/uses-pkg.txt","Z12/n2/interface.tsv","Z12/BRIEF-N.md"]: print("  staged?", q, (st/q).exists())
    print("ids", [i for i in ("TL.4","Z12.5") if f"## {i} " in e])
    for f in ["W2/REFEREE-P6B-AB.md","W2/P6-TEMPLATES.md"]:
        t=(st/f).read_text()
        for p in sorted(set(re.findall(r'`([A-Za-z0-9_.~-]+/[A-Za-z0-9_./-]*)`', t))):
            q=p.split(' ')[0]
            if q.startswith(('~','github.com','paper/','conjectures/','src/','txt/')): continue
            if not ((st/q).exists() or (st/f).parent.joinpath(q).exists()): print("  cite-missing", f, p)
