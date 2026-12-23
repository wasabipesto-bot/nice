import runpy, tempfile, os, re
from pathlib import Path
g = runpy.run_path('PUBLIC/publish.py', run_name='notmain')
with tempfile.TemporaryDirectory(prefix="nc-lint-", dir=os.path.expanduser("~/.cache/nc-stage")) as tmp:
    st=Path(tmp); sk=g['copy_tree'](st); g['chunks_archive'](st); g['experiments'](st); g['findings'](st); g['handwritten'](st,"2026-12-23")
    bad,watch=g['lint'](st); miss=g['dangling'](st)
    print("BAD",len(bad),bad[:8]); print("WATCH",len(watch),watch[:8]); print("dangling",len(miss))
    print("skipped", [s for s in (sk or []) if any(k in str(s) for k in ("p6b","p4t"))])
    print("q1 staged?", (st/"EX/q1").exists(), "W2?", (st/"W2").exists())
    e=(st/"EXPERIMENTS.md").read_text()
    for q in ["W2/p6b/cert_810_3201_a.txt","W2/p6b/cert_810_3201_b.txt","W2/p6b/cert_810_3201_a.txt.summary","W2/p6b/cert_810_3201_b.txt.summary","W2/p6b/parta.py","W2/p6b/count_classes.txt","W2/p6b-ref/ab/verify_a.py","W2/p6b-ref/ab/common.py","W2/p6b-ref/ab/verA_a.log","W2/p6b-ref/ab/verA_b.log","W2/REFEREE-P6B-AB.md","W2/p6b-ref/ab/RUNNING.md","W2/p6b/RUNNING.md","W2/p6b/runB.sh","W2/p4t/PROTOCOL.md","W2/p4t/RUNNING.md","F12S/audit14-work","W2/p6b/parta_test_522_crashed.txt"]: print("  staged?", q, (st/q).exists())
    print("ids", [i for i in ("BX.9","SL.2") if f"## {i} " in e])
    for f in ["W2/P4T-TOP-BAND.md","W2/REFEREE-P4T.md","W2/P6-TEMPLATES.md"]:
        t=(st/f).read_text()
        for p in sorted(set(re.findall(r'`([A-Za-z0-9_.~-]+/[A-Za-z0-9_./-]*)`', t))):
            q=p.split(' ')[0]
            if q.startswith(('~','github.com','paper/','conjectures/','src/','txt/')): continue
            if not ((st/q).exists() or (st/f).parent.joinpath(q).exists()): print("  cite-missing", f, p)
