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
    for q in ["F12S/conj12s/AUDIT-INT11.md","F12S/conj12s/F12S/Remaining16.lean","F12S/conj12s-audit7/Audit11.lean","F12S/conj12s-audit8","F12S/r11-work/AUDIT-R11.md","F12S/r11-work/src","F12S/audit16-work","F12S/DESIGN-ROUND11.md","W3/TL-2Q.md","W3/tl2q/tlpe.c","W3/tl2q/tlpe","W3/TL-2Q-PE.md","W3/tl2q-pe","W3/tl2q-pe-ref","W3/TL-2Q-PE-REFEREE.md","W3/BRIEF-PE.md"]: print("  staged?", q, (st/q).exists())
    print("ids", [i for i in ("F12S.16","F12S.17","TL.1") if f"## {i} " in e])
    for f in ["W2/REFEREE-P6B-AB.md","W2/P6-TEMPLATES.md"]:
        t=(st/f).read_text()
        for p in sorted(set(re.findall(r'`([A-Za-z0-9_.~-]+/[A-Za-z0-9_./-]*)`', t))):
            q=p.split(' ')[0]
            if q.startswith(('~','github.com','paper/','conjectures/','src/','txt/')): continue
            if not ((st/q).exists() or (st/f).parent.joinpath(q).exists()): print("  cite-missing", f, p)
