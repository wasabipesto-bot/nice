import runpy, tempfile, os, re
from pathlib import Path
g = runpy.run_path('PUBLIC/publish.py', run_name='notmain')
with tempfile.TemporaryDirectory(prefix="nc-lint-", dir=os.path.expanduser("~/.cache/nc-stage")) as tmp:
    st=Path(tmp); sk=g['copy_tree'](st); g['chunks_archive'](st); g['experiments'](st); g['findings'](st); g['handwritten'](st,"2026-12-23")
    bad,watch=g['lint'](st); miss=g['dangling'](st)
    print("BAD",len(bad),bad[:8]); print("WATCH",len(watch),watch[:8]); print("dangling",len(miss))
    print("skipped", [s for s in (sk or []) if any(k in str(s) for k in ("EX","W2"))])
    print("q1 staged?", (st/"EX/q1").exists(), "W2?", (st/"W2").exists())
    e=(st/"EXPERIMENTS.md").read_text()
    print("ids", [i for i in ("EX.10","EX.11","C6B.3","EX.12","EX.13","C6B.4","BX.6") if f"## {i} " in e])
    for f in ["W2/P6-CONGRUENCE.md","W2/REFEREE-P6.md","EX/Q-DEGREE-LOWERING.md","EX/REFEREE-Q6.md","EX/Q-WEYL.md","EX/REFEREE-Q9.md","W2/P11-CEILING.md","W2/REFEREE-P11.md","EX/Q-FOURFOLD.md","EX/REFEREE-Q7.md","EX/Q-ADVERSARY.md","EX/REFEREE-Q5.md","W2/P9-EVEN.md","W2/REFEREE-P9.md"]:
        t=(st/f).read_text()
        for p in sorted(set(re.findall(r'`([A-Za-z0-9_.~-]+/[A-Za-z0-9_./-]*)`', t))):
            q=p.split(' ')[0]
            if q.startswith(('~','github.com','paper/','conjectures/','src/','txt/')): continue
            if not ((st/q).exists() or (st/f).parent.joinpath(q).exists()): print("  cite-missing", f, p)
