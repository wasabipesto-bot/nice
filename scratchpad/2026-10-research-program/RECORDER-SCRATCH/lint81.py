import runpy, tempfile, os, subprocess, re
from pathlib import Path
g = runpy.run_path('PUBLIC/publish.py', run_name='notmain')
date = subprocess.run(["date","-u","+%Y-%m-%d"],capture_output=True,text=True).stdout.strip()
with tempfile.TemporaryDirectory(prefix="nc-lint-", dir=os.path.expanduser("~/.cache/nc-stage")) as tmp:
    st=Path(tmp)
    sk = g['copy_tree'](st); g['chunks_archive'](st); ids=g['experiments'](st); g['findings'](st); g['handwritten'](st,date)
    bad,watch=g['lint'](st); miss=g['dangling'](st)
    print("BAD", len(bad)); [print(" ",b) for b in bad[:40]]
    print("WATCH", len(watch)); [print(" ",w) for w in watch[:15]]
    print("DANGLING", len(miss))
    print("SKIPPED run2:", [s for s in (sk or []) if "XII6/run2" in s])
    r2 = st/"PUSH24/XII6/run2"
    fl = [p for p in r2.rglob("*") if p.is_file()]
    print("run2 staged files", len(fl), sum(p.stat().st_size for p in fl))
    print("dirs", sorted({str(p.parent.relative_to(r2)) for p in fl}))
    hits=[]
    for p in st.rglob("*"):
        if p.is_file() and p.stat().st_size < 20_000_000:
            try: t=p.read_text(errors="ignore")
            except Exception: continue
            if "2026-12-anvil" in t: hits.append(("anvil-dir", str(p.relative_to(st))))
            for m in re.finditer(r"SBATCH\s+(-A|--account)[ =]?(\S+)", t):
                if m.group(2)!="CHANGE_ME_ALLOCATION": hits.append((m.group(0), str(p.relative_to(st))))
            if re.search(r"(?i)allocation\s*(name|id)?\s*[:=]\s*[A-Za-z]{2,}\d", t): hits.append(("alloc-like", str(p.relative_to(st))))
    print("ALLOC/ANVIL-DIR HITS", hits[:20])
