import runpy, tempfile, os, subprocess
from pathlib import Path
g = runpy.run_path('PUBLIC/publish.py', run_name='notmain')
date = subprocess.run(["date","-u","+%Y-%m-%d"],capture_output=True,text=True).stdout.strip()
with tempfile.TemporaryDirectory(prefix="nc-lint-", dir=os.path.expanduser("~/.cache/nc-stage")) as tmp:
    st=Path(tmp)
    g['copy_tree'](st); g['chunks_archive'](st); ids=g['experiments'](st); g['findings'](st); g['handwritten'](st,date)
    bad,watch=g['lint'](st); miss=g['dangling'](st)
    print("BAD", len(bad)); [print(" ",b) for b in bad[:40]]
    print("WATCH", len(watch)); [print(" ",w) for w in watch[:15]]
    print("DANGLING", len(miss)); [print(" ",m) for m in list(miss)[:40]]
    for q in ["C2/ASSESSMENT.md","F12S/DESIGN-LAYER-I.md","contrib-checks/pr132/CHECK-A.md","contrib-checks/pr132/B/elines_hits.txt","F12S/audit9-work","PUSH24/XII6/run2","F12S/sketch"]:
        print(q, (st/q).exists())
