import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def R(f): return open(P+f,encoding="utf-8").read()
def W(f,s): open(P+f,"w",encoding="utf-8").write(s)
def rep(f, old, new, cnt=1):
    s=R(f); n=s.count(old)
    if n!=cnt: sys.exit(f"{f}: {n} occurrences of {old[:90]!r}")
    W(f,s.replace(old,new))
def add_end(e, head, line):
    i=e.index(head); j=e.index("\n## ",i+3)+1
    return e[:j-1]+line+"\n"+e[j-1:]

C56=f"""## C5.6 Conjecture 5 in Lean with the explicit threshold 216 (was 4096): `F5B.conj5_holds : Niceness.conj5`, audited (2026-12-15, audit passed 03:37 UTC; ivory and eventeo; `F5B/conj5b/`)

- **Statements** (`F5B/conj5b/NOTES.md`): `F5B.theoremA : ∀ b, 216 ≤ b → ∃ K, ∀ k, K ≤ k → KFeasible b k → ∃ n, KNice b k n`;
  `F5B.theoremC` (the explicit K: `216 ≤ b → Conj5.KK b ≤ k → KFeasible b k → ∃ n, KNice b k n`);
  `F5B.conj5_holds : Niceness.conj5` (with b₀ = 216). Axioms `propext`, `Classical.choice`, `Quot.sound` only.
- **The package:** `F5B/conj5b/`, about 590 lines, beside the audited `F5/conj5/`, which is untouched (a path
  dependency, byte-identical to the audited mirror). Two lemmas sharpened (`ic_of_216`, `class_big216`); helper
  lemmas restated with ratio 2 instead of 3; `theoremC` is the audited proof with three tokens changed.
- **Audit** (`F5B/conj5b/AUDIT.md`, passed): rebuilt on a separate checkout; the pinned statement files and the path
  dependencies hash-identical to the references and the audited mirrors; the statements token-identical to the
  audited ones except the constant (and the new statement implies the old, compiled); not vacuous (`KFeasible 216 k`
  for every k ≢ 1 mod 5); the margins recomputed exactly (tightest 0.50266 ≥ 0.5). 216 is the limit of this proof as
  written (two steps are equalities at 216). **Observation only, not claimed:** the auditor notes that the chain would
  close from about 206 with constants chosen per base. **Not checked by the auditor:** `KK 216` not computed; `conj5f`
  and `knice` not re-audited (their sources are byte-identical to the audited mirrors).
- **State of conjecture 5:** Lean, audited, for every b ≥ 216 (C5.6; C5.4 had 4096); in writing for every b ≥ 20 (C5.5,
  contributed, checked twice); open below 20 (claimed, issue 19). No explicit k-nice number.
- **Trust:** Lean, audited once.

"""
pass
# PUBLIC README
s=R("PUBLIC/README.md")
l=[x for x in s.split("\n") if x.startswith("| 5 |")][0]; n=l
for a,b in [("imported unchanged (`Conj5.conj5_holds`): for every base b ≥ 4096 there is K(b)","imported unchanged (`F5B.conj5_holds`; first `Conj5.conj5_holds` from 4096): for every base b ≥ 216 there is K(b)"),
            ("**In writing from b = 216** (three independent AI referee reports, no error; not read by a human), which covers the bases 216–4095 that Lean does not;",
             "**In writing from b = 216** (three independent AI referee reports, no error; not read by a human), the construction that the Lean proof formalises;"),
            ("| Lean, audited (b ≥ 4096); written proof,","| Lean, audited (b ≥ 216); written proof,"),
            ("[`F5/conj5/`](F5/conj5/), ","[`F5B/conj5b/`](F5B/conj5b/), [`F5/conj5/`](F5/conj5/), ")]:
    if n.count(a)!=1: sys.exit(f"README row5 {n.count(a)}: {a[:70]}")
    n=n.replace(a,b)
s=s.replace(l,n)
l=[x for x in s.split("\n") if x.startswith("| 6 |")][0]
n=l.replace("written proofs, checked twice (k ≥ 27) and three times (2ᵏ − 1 prime);","written proofs, checked three times;",1)
assert n!=l; s=s.replace(l,n)
a="`contrib/lumen/run-growth/`, each checked twice here). conjecture 5 in writing"
assert s.count(a)==1; s=s.replace(a,"`contrib/lumen/run-growth/`, each checked three times here); conjecture 5 in writing")
a="`PUSH24/V/knice`, `F5/conj5`,\n  `F6A/conj6a`"
assert s.count(a)==1, "repro"
s=s.replace(a,"`PUSH24/V/knice`, `F5/conj5`,\n  `F5B/conj5b`, `F6A/conj6a`")
s=s.replace("- **Lean:** fifteen packages (","- **Lean:** sixteen packages (",1)
s=s.replace("each package's needs are in [`CONTRIBUTING.md`](CONTRIBUTING.md).","each package's needs are in [`CONTRIBUTING.md`](CONTRIBUTING.md).",1)
W("PUBLIC/README.md",s)

# OPEN
s=R("PUBLIC/OPEN.md")
i=s.index("- **(d) Conjecture 5 in Lean from 216.**"); j=s.index("- **(e) Three Lean designs")
s=s[:i]+s[j:]
a=re.search(r"- \*\*\(a\) Third readings of the written proofs\.\*\*.*?(?=\n- \*\*\(b\))",s,flags=re.S).group(0)
tail=a[a.index("Three referee reports"):]
new=("- **(a) Third readings of the written proofs.** Checked three times: `C6A/`, `C6M/`, `PUSH24/XII8/`, `PUSH24/XII9/`,\n"
"  `PUSH24/XII10/`, `PUSH24/XII12/`. Checked twice: `PUSH24/XII13/`, `PUSH24/XII2/` (Theorems M, M2, M3, MixGF),\n"
"  `PUSH24/XII5/`, `PUSH24/CLT/`. Contributed, checked here: `contrib/lumen/c12-density/`, `contrib/lumen/bounded-runs/`,\n"
"  `contrib/lumen/run-growth/` three times; `contrib/lumen/c12-effective/` twice (its §3.1–§3.2 and their use in §4\n"
"  three times), `contrib/lumen/c12-continuity/`, `contrib/lumen/c5-interior/` twice. Checked once: `PUSH24/XII7/`.\n"
"  Readings under way here (ask first): a third of `PUSH24/XII13/`, a second of `PUSH24/XII7/`. "+tail)
s=s.replace(a,new)
for a,b in [("(contributed by Lumen, pull request 14, checked twice here: `contrib-checks/pr14/`)","(contributed by Lumen, pull request 14, checked three times here: `contrib-checks/pr14/`)"),
            ("(contributed by Lumen, pull request 16, checked twice here: `contrib-checks/pr16/`)","(contributed by Lumen, pull request 16, checked three times here: `contrib-checks/pr16/`)"),
            ("both referees found slack in\n  the constant 30; about 20(k+1)³ suffices (`contrib-checks/pr16/`).","the referees found slack in\n  the constant 30: about 20(k+1)³ suffices (two readings), and a third finds about 11(k+1)³ at k = 1, tending to\n  2(k+1)³ (`contrib-checks/pr16/`)."),
            ("- **(e) Re-verification of published witnesses and certificates by separate code.**",
             "- **(e) Re-verification of published witnesses and certificates by separate code.** Done here for every published\n  conjecture 6 witness up to k = 27 and the three lower bounds (`REVERIFY/2026-12-15-conj6-witnesses.md`). Remaining:\n  k = 29, 30 (C6A members, beyond the memory of that run), a second code path at k = 25–27, and the witnesses and\n  certificates of the other conjectures.")]:
    if s.count(a)!=1: sys.exit(f"OPEN {s.count(a)}: {a[:70]}")
    s=s.replace(a,b)
a=re.search(r"- \*\*\(e\) Conjecture 5\.\*\*.*?(?=\n- \*\*\(f\))",s,flags=re.S).group(0)
new=("- **(e) Conjecture 5.** Lean for 20 ≤ b < 216 following the contributed marginals (open, unclaimed; Lean has every\n"
"  b ≥ 216, `F5B/conj5b/`; writing has every b ≥ 20: `PUSH24/V2/` from 216 and the contributed `contrib/lumen/c5-interior/`\n"
"  from 20). The bases below 20 (claimed: issue 19, the contributor Lumen, `contrib/lumen/c5-small`). An explicit\n"
"  k-nice number in a large base. The estimate `MinorArcBound` (`PUSH24/V/knice/KNice5/TheoremR.lean`) as an open\n"
"  question in itself.")
s=s.replace(a,new)
# re-letter section 1 after removing (d): (e)->(d), (f)->(e), (g)->(f)
for x,y in [("- **(e) Three Lean designs","- **(d) Three Lean designs"),("- **(f) Conjecture 6, constructive form at k = 11, 14, 15","- **(e) Conjecture 6, constructive form at k = 11, 14, 15"),("- **(g) Conjecture 12, b − 1 = d·prime","- **(f) Conjecture 12, b − 1 = d·prime")]:
    assert s.count(x)==1, x; s=s.replace(x,y)
s=s.replace("(a design is under way, section 1(e))","(a design is under way, section 1(d))")
s=s.replace("claimed here (designs under way, section 1(e))","claimed here (designs under way, section 1(d))")
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
W("PUBLIC/OPEN.md",s)

# CONTRIBUTING
f="PUBLIC/CONTRIBUTING.md"
rep(f,"Requirements, the same for all fifteen packages:","Requirements, the same for all sixteen packages:")
rep(f,"ln -s ../F12/conj12p F12B/conj12p\n```","ln -s ../F12/conj12p F12B/conj12p\nln -s ../LEANC/weyl-top F5B/weyl-top\nln -s ../LEANC/digitsum-crude F5B/digitsum-crude\nln -s ../LEAN610/conj10 F5B/conj10\nln -s ../PUSH24/L/ladder F5B/ladder\nln -s ../PUSH24/V/knice F5B/knice\nln -s ../F5/conj5 F5B/conj5f\n```")
rep(f,"- `F5/conj5`: `weyl-top`, `digitsum-crude`, `conj10`, `ladder`, `knice`.\n","- `F5/conj5`: `weyl-top`, `digitsum-crude`, `conj10`, `ladder`, `knice`.\n- `F5B/conj5b`: `weyl-top`, `digitsum-crude`, `conj10`, `ladder`, `knice` and `conj5f` (the package `F5/conj5`).\n")
rep(f,"(statements with `sorry`; not among the fifteen above)","(statements with `sorry`; not among the sixteen above)")

# publish.py
f="PUBLIC/publish.py"
rep(f,'"C6W.3", "C5.5",','"C6W.3", "C5.5", "C5.6",')
rep(f,'    ("F6W", "F6W"),','    ("F5B", "F5B"),   # conj5b with AUDIT.md and audit/\n    ("REVERIFY/2026-12-15-conj6-witnesses.md", "REVERIFY/2026-12-15-conj6-witnesses.md"), ("REVERIFY/c6w", "REVERIFY/c6w"),   # c12-second/, c89/: not recorded yet\n    ("F6W", "F6W"),')
rep(f,'                         "F6W/conj6w/lean-toolchain", "F6W/conj6w/audit/Audit.lean")','                         "F6W/conj6w/lean-toolchain", "F6W/conj6w/audit/Audit.lean",\n                         "F5B/conj5b/F5B/", "F5B/conj5b/F5B.lean", "F5B/conj5b/Check.lean", "F5B/conj5b/lakefile.toml",\n                         "F5B/conj5b/lake-manifest.json", "F5B/conj5b/lean-toolchain", "F5B/conj5b/audit/Audit.lean")')
rep(f,'    (re.compile(r"\\(" + MODEL + r", "), "("),','    (re.compile(r"\\(" + MODEL + r" \\d+(?:\\.\\d+)?, "), "("),\n    (re.compile(r"\\(" + MODEL + r", "), "("),')
print("ok",NOW)
