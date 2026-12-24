import runpy, tempfile, os, re
from pathlib import Path
g = runpy.run_path('PUBLIC/publish.py', run_name='notmain')
with tempfile.TemporaryDirectory(prefix="nc-lint-", dir=os.path.expanduser("~/.cache/nc-stage")) as tmp:
    st=Path(tmp); sk=g['copy_tree'](st); g['chunks_archive'](st); g['experiments'](st); g['findings'](st); g['handwritten'](st,"2026-12-23")
    bad,watch=g['lint'](st); miss=g['dangling'](st)
    print("BAD",len(bad),bad[:8]); print("WATCH",len(watch),watch[:8]); print("dangling",len(miss))
    print("skipped", [s for s in (sk or []) if any(k in str(s) for k in ("p4t2","p1t-even","r6-work","r7-work","r8-work","r9-work","r10-work"))])
    print("q1 staged?", (st/"EX/q1").exists(), "W2?", (st/"W2").exists())
    e=(st/"EXPERIMENTS.md").read_text()
    for q in ["W2/p1t-even/gap/out_61.txt","W2/p1t-even/RUNNING.md","W2/p1t-even/run_gap_m4.sh","W2/p1t-even/tree5.c","F12S/r9-work/AUDIT-R9.md","F12S/r9-work/NOTES-B.md","F12S/audit15-work","F12S/BRIEF-INT11.md","W3","W2/p4t2/PROTOCOL.md","W2/p4t2-ref/u3ref.py","W2/p4t2-ref/__pycache__"]: print("  staged?", q, (st/q).exists())
    print("ids", [i for i in ("F12S.15","SL.3","TB.10") if f"## {i} " in e])
    for f in ["W2/P4T2-BAND-JOINT.md","W2/REFEREE-P4T2.md","F12S/r6-work/AUDIT-R6.md","F12S/r10-work/AUDIT-R10.md"]:
        t=(st/f).read_text()
        for p in sorted(set(re.findall(r'`([A-Za-z0-9_.~-]+/[A-Za-z0-9_./-]*)`', t))):
            q=p.split(' ')[0]
            if q.startswith(('~','github.com','paper/','conjectures/','src/','txt/')): continue
            if not ((st/q).exists() or (st/f).parent.joinpath(q).exists()): print("  cite-missing", f, p)
