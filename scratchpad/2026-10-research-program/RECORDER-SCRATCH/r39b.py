import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def rep(f, old, new, count=1):
    p=P+f; s=open(p,encoding="utf-8").read()
    n=s.count(old)
    if n!=count: sys.exit(f"{f}: {n} occurrences of {old[:90]!r}")
    s=s.replace(old,new); open(p,"w",encoding="utf-8").write(s)
def prepend_after_title(f, note):
    p=P+f; s=open(p,encoding="utf-8").read()
    i=s.index("\n")+1
    s=s[:i]+"\n"+note+"\n"+s[i:]; open(p,"w",encoding="utf-8").write(s)

# ---- PUBLIC README ----
f="PUBLIC/README.md"
s=open(P+f,encoding="utf-8").read()
l6=[l for l in s.split("\n") if l.startswith("| 6 |")][0]
n6=l6.replace("witnesses at k = 3, 5, 6, 7 and (contributed) 9, 10, 18, 21, 22, 23, 25, 26;","witnesses at k = 3, 5, 6, 7 and (contributed) 9, 10, 18, 21, 22, 23, 25, 26 (in Lean for 3, 5, 6, 7, 9, 10, 13);",1)
assert n6!=l6
n6=n6.replace("Lean (existence; constructive for k ≥ 36, audited)","Lean (existence; constructive for k ≥ 36 and witnesses at k = 3, 5, 6, 7, 9, 10, 13, audited)",1)
n6=n6.replace("[`F6A/`](F6A/), ","[`F6A/`](F6A/), [`F6W/`](F6W/), ",1)
assert n6.count("[`F6W/`]")==1 and "witnesses at k = 3, 5, 6, 7, 9, 10, 13, audited" in n6
s=s.replace(l6,n6)
l12=[l for l in s.split("\n") if l.startswith("| 12 |")][0]
n12=l12.replace("written proofs, checked twice (9·prime, 3·prime, the middle theorem) or once (the others;","written proofs, checked twice (9·prime, 3·prime, the middle theorem, M3, MixGF) or once (the others;",1)
assert n12!=l12; s=s.replace(l12,n12)
a="and convergence of every fixed moment: written proof, checked once, not in Lean"
assert s.count(a)==1; s=s.replace(a,"and convergence of every fixed moment: written proof, checked twice, not in Lean")
a="`F5/conj5/` or `F12B/conj12b/` (for its `../` paths see"
assert s.count(a)==1; s=s.replace(a,"`F5/conj5/`, `F6W/conj6w/` (built file by file with its `build.sh`) or `F12B/conj12b/` (for its `../` paths see")
open(P+f,"w",encoding="utf-8").write(s)

# ---- OPEN ----
f="PUBLIC/OPEN.md"
rep(f,"compiles with `sorry`, reduced to one program fact, about 6 legs); kernel-checked witnesses for the small exponents\n  k = 3, 5, 6, 7, 13 against the pinned definitions (k = 9, 10 done, `contrib-checks/pr11/`).\n",
      "compiles with `sorry`, reduced to one program fact, about 6 legs). (Kernel-checked witnesses at k = 3, 5, 6, 7, 9, 10,\n  13 are done: `F6W/`, `contrib-checks/pr11/`.)\n")
rep(f,"- **(a) Third readings of the written proofs.** Checked twice: `C6A/`, `C6M/`, `PUSH24/XII8/`, `PUSH24/XII9/`,\n  `PUSH24/XII10/`, `PUSH24/XII12/`, `PUSH24/XII13/`.",
      "- **(a) Third readings of the written proofs.** Checked three times: `C6M/`. Checked twice: `C6A/`, `PUSH24/XII8/`,\n  `PUSH24/XII9/`, `PUSH24/XII10/`, `PUSH24/XII12/`, `PUSH24/XII13/`, `PUSH24/XII2/` (Theorems M3, MixGF), `PUSH24/CLT/`.")
rep(f,"Checked once: `PUSH24/XII2/` (Theorems M, M2, M3, MixGF), `PUSH24/XII5/`, `PUSH24/XII7/`,\n  `PUSH24/CLT/`.",
      "Checked once: `PUSH24/XII2/` (Theorems M, M2), `PUSH24/XII5/`, `PUSH24/XII7/`.")
s=open(P+f,encoding="utf-8").read()
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
open(P+f,"w",encoding="utf-8").write(s)

# ---- CONTRIBUTING ----
f="PUBLIC/CONTRIBUTING.md"
rep(f,"Requirements, the same for all fourteen packages:","Requirements, the same for all fifteen packages:")
rep(f,"- `F6A/conj6a` (no local path:","- `F6W/conj6w` (no local path: its `lakefile.toml` requires only Mathlib `v4.36.0` and the conjectures repository at\n  `7eb2feab…`, as in `contrib-checks/pr11/`; it has no `lean_lib`: compile the files of `src/` one at a time in the\n  order of its `NOTES.md` with `lake env lean -o build/<m>.olean`, `build/` on `LEAN_PATH`, as its `build.sh` does);\n- `F6A/conj6a` (no local path:")
rep(f,"(statements with `sorry`; not among the fourteen above)","(statements with `sorry`; not among the fifteen above)")

# ---- publish.py ----
f="PUBLIC/publish.py"
rep(f,'"C12.22",','"C12.22", "C6W.3",')
rep(f,'    ("F6R", "F6R"),','    ("F6W", "F6W"),   # conj6w (with AUDIT.md, audit/) and work/\n    ("F6R", "F6R"),')
rep(f,'                         "F12B/conj12b/audit/Audit.lean")','                         "F12B/conj12b/audit/Audit.lean",\n                         "F6W/conj6w/src/", "F6W/conj6w/Check.lean", "F6W/conj6w/lakefile.toml", "F6W/conj6w/lake-manifest.json",\n                         "F6W/conj6w/lean-toolchain", "F6W/conj6w/audit/Audit.lean")')
print("ok", NOW)
