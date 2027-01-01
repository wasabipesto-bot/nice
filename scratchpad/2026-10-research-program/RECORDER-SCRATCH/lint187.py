import runpy, tempfile, os, re
from pathlib import Path
g = runpy.run_path('PUBLIC/publish.py', run_name='notmain')
with tempfile.TemporaryDirectory(prefix="nc-lint-", dir=os.path.expanduser("~/.cache/nc-stage")) as tmp:
    st=Path(tmp); sk=g['copy_tree'](st); g['chunks_archive'](st); g['experiments'](st); g['findings'](st); g['handwritten'](st,"2026-12-23")
    bad,watch=g['lint'](st); miss=g['dangling'](st)
    print("BAD",len(bad),bad[:8]); print("WATCH",len(watch),watch[:8]); print("dangling",len(miss)); [print("  D",x) for x in miss]; [print("  D",x) for x in miss]
    print("skipped", [s for s in (sk or []) if any(k in str(s) for k in ("W3",))])
    print("q1 staged?", (st/"EX/q1").exists(), "W2?", (st/"W2").exists())
    e=(st/"EXPERIMENTS.md").read_text()
    for q in ["Z12/AUDIT-E2L.md","Z12/audit-e2l/AuditE2L.lean","Z12/audit-e2l/eventeo-logs/nanoda.log","Z12/S2L-E1-EXISTENCE.md","Z12/s2l-e1/checks.out","Z12/n8-ref2/sizes.out","Z12/s2l-a1-ref2/t4b.out","Z12/s2l-e1/S2L-E1-EXISTENCE.before-repairs.md","Z12/s2l-a1/S2L-A1-MAJOR.before-repairs-3.md","Z12/E2L-LEAN-LOG.md","Z12/S2L-C1-CHAIN.md","Z12/e2l","Z12/BRIEF-E2L-AUDIT.md"]: print("  staged?", q, (st/q).exists())
    print("ids", [i for i in ("Z12.22",) if f"## {i} " in e])
    for f in ["W2/REFEREE-P6B-AB.md","W2/P6-TEMPLATES.md"]:
        t=(st/f).read_text()
        for p in sorted(set(re.findall(r'`([A-Za-z0-9_.~-]+/[A-Za-z0-9_./-]*)`', t))):
            q=p.split(' ')[0]
            if q.startswith(('~','github.com','paper/','conjectures/','src/','txt/')): continue
            if not ((st/q).exists() or (st/f).parent.joinpath(q).exists()): print("  cite-missing", f, p)
