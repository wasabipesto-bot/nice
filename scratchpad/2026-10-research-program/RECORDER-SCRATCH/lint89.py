import runpy, tempfile, os
from pathlib import Path
g = runpy.run_path('PUBLIC/publish.py', run_name='notmain')
with tempfile.TemporaryDirectory(prefix="nc-lint-", dir=os.path.expanduser("~/.cache/nc-stage")) as tmp:
    st=Path(tmp); sk=g['copy_tree'](st); g['chunks_archive'](st); g['experiments'](st); g['findings'](st); g['handwritten'](st,"2026-12-23")
    bad,watch=g['lint'](st); miss=g['dangling'](st)
    print("BAD",len(bad),bad[:5]); print("WATCH",len(watch),watch[:5]); print("dangling",len(miss)); [print(" ",m) for m in miss if any(k in str(m) for k in ("EX","exist","AG.3","P13"))]
    print("skipped", [s for s in (sk or []) if "EX" in str(s) or "exist" in str(s)])
    print(sorted(str(p.relative_to(st)) for p in (st/"EX").rglob("*")))
    print(sorted(p.name for p in (st/"ADVISOR").glob("2026-12-23*")))
    e=(st/"EXPERIMENTS.md").read_text() if (st/"EXPERIMENTS.md").exists() else ""
    print("ids", [i for i in ("AG.3","EX.1","EX.2","EX.3") if f"## {i} " in e])
