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
f="EXPERIMENTS.md"; e=R(f)
hdr="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
assert e.count(hdr)==1; e=e.replace(hdr,hdr+C56)
RV="`REVERIFY/2026-12-15-conj6-witnesses.md`"
e=add_end(e,"## C6A.1 ",f"- **Third reading** (2026-12-15, `C6A/CHECK-C.md`): proved as stated, no new gap; exact G reproduced at k = 27 by an\n  independent route (101,276,666), and exact G ≥ 3b/4 at k = 29, 30, 31, 33 (0.7735, 0.7932, 0.8024, 0.7744 of b; 31 and\n  33 new). Its assessment: k = 27 very solid; 29–33 solid; **k = 34 and 35 the weakest: they rest only on the\n  hand-proved Lemmas 4.2–5.4 plus the lane bound, computed three times independently (margins 0.040b, 0.050b); the\n  Lean package covers none of k = 27–35.** Label: checked three times.\n- **Re-verification** (2026-12-15, {RV}): the k = 27 root rebuilt from the text by separate code, D = 101,716,160\n  and the lengths reproduced (one code path at k = 27); k = 29, 30 not reached.\n")
e=add_end(e,"## C6M.1 ",f"- **Re-verification** (2026-12-15, {RV}): the roots at k = 13, 17, 19 rebuilt from the formula by separate code; D =\n  6,152, 98,670, 394,647 reproduced exactly, by two code paths.\n")
e=add_end(e,"## C6W.1 ",f"- **Re-verification** (2026-12-15, {RV}): all six roots rebuilt from the certificate display by separate code; D,\n  lengths and both residues of n reproduced; k = 18–23 by two code paths, k = 25, 26 by one (a self-written transform\n  with residue checks, independent of GMP).\n")
e=add_end(e,"## C6W.2 ",f"- **Re-verification** (2026-12-15, {RV}): both k = 9 roots, the k = 10 root and the three lower-bound roots (k = 11,\n  14, 15) rebuilt from the published formulas by separate code; every D and length reproduced, by two code paths.\n")
e=add_end(e,"## C12.20 ","- **Third reading** (2026-12-15, `contrib-checks/pr14/CHECK-C.md`): proved as stated; the quantifier order sound; every\n  convergence mode justified; three presentational slips. Label: checked three times.\n")
e=add_end(e,"## C12.21 ","- **Third reading** (2026-12-15, `contrib-checks/pr16/CHECK-C.md`): proved, with the gaps filled (one new one-line gap:\n  c ≥ Â(0) needs A and B disjoint); its own count of entries is about K³/2 against 5K³ + 1 scale intervals; the constant\n  could fall to about 11K³ at k = 1 (K = k + 1) and tends to 2K³. Label: checked three times.\n")
W(f,e)

# FOR-DAN
f="DAN12/FOR-DAN.md"; s=R(f)
pairs=[
("b₀ = 4096, audited (`F5/conj5/`), and (added 2026-12-15)","b₀ = 4096, audited (`F5/conj5/`; since 2026-12-15 with b₀ = 216, audited, `F5B/conj5b/`), and (added 2026-12-15)"),
("## Conjecture 5 is proved in Lean (b₀ = 4096) and in writing (b₀ = 216) by a construction;","## Conjecture 5 is proved in Lean (b₀ = 216; first 4096) and in writing (b₀ = 216; contributed, 20) by a construction;"),
("Lean does not cover the bases 216–4095 (there the\nwritten proof alone stands), Theorems B and C below 4096, or any explicit k-nice number.",
 "Lean did not cover the bases 216–4095 (since 2026-12-15 they are covered, next paragraph), Theorems B and C below\n4096, or any explicit k-nice number.\n\n"
 "**In Lean from 216 (`F5B/conj5b/`, 2026-12-15; proved in Lean and audited).** `F5B.conj5_holds : Niceness.conj5` with\n"
 "b₀ = 216, and `F5B.theoremA`, `F5B.theoremC` (the explicit K = `Conj5.KK b`) with 216 in place of 4096, on the three\n"
 "standard axioms. A package of about 590 lines beside the audited `F5/conj5/`, which it uses unchanged: two lemmas\n"
 "sharpened (`ic_of_216`, `class_big216`), helper lemmas restated with ratio 2 instead of 3, and `theoremC` the audited\n"
 "proof with three tokens changed. An independent audit (`F5B/conj5b/AUDIT.md`) rebuilt it, found the statements\n"
 "token-identical to the audited ones except the constant, recomputed the margins exactly (tightest 0.50266 ≥ 0.5) and\n"
 "showed that it is not vacuous; 216 is the limit of this proof as written (two steps are equalities there). It did\n"
 "not compute `KK 216`. Below 216 only the written proofs stand (from 20, the contributed one)."),
("**The written proof, b₀ = 216 (2026-12-12; the only proof for the bases 216–4095, and the source of the construction;\nformalised since then for b ≥ 4096, above;",
 "**The written proof, b₀ = 216 (2026-12-12; the source of the construction; formalised since then for b ≥ 4096 and,\nsince 2026-12-15, for b ≥ 216, above;"),
("- **`conj5`** is proved in Lean since 2026-12-12 (`Conj5.conj5_holds`, b₀ = 4096; section above);",
 "- **`conj5`** is proved in Lean since 2026-12-12 (`Conj5.conj5_holds`, b₀ = 4096; section above), and with b₀ = 216\n  since 2026-12-15 (`F5B.conj5_holds`, audited);"),
("**Theorem 3, the middle theorem","**Theorem 3, the middle theorem"),
]
for a,b in pairs:
    if s.count(a)!=1: sys.exit(f"FOR-DAN {s.count(a)}: {a[:80]}")
    s=s.replace(a,b)
l=[x for x in s.split("\n") if x.startswith("| 5 | k-nice numbers in a fixed base")][0]; n=l
for a,b in [("(every b ≥ 4096; K(b) explicit but not computable), no `sorry`, standard axioms only;","(every b ≥ 4096; K(b) explicit but not computable), no `sorry`, standard axioms only, and since 2026-12-15 `F5B.conj5_holds` for every b ≥ 216 (audited);"),
            ("the bases 216–4095 are in writing only;","the bases 20–215 are in writing only;")]:
    assert n.count(a)==1, a[:60]; n=n.replace(a,b)
s=s.replace(l,n)
# C6A labels: three times
s=s.replace("checked twice (k ≥ 27) and three times (2ᵏ − 1 prime)","checked three times")
a="**The constructive form for every k ≥ 27: a theorem (written proof, checked twice, 2026-12-14;"
assert s.count(a)==1
s=s.replace(a,"**The constructive form for every k ≥ 27: a theorem (written proof, checked three times, 2026-12-14;")
a="(k, j) = (18, 6) and (21, 7), where a cube third is not injective, does no harm:"
assert s.count(a)==1
i=s.index(a); j=s.index("\n\n",i)
s=s[:j]+("\nA third reading (`C6A/CHECK-C.md`, 2026-12-15) found it proved as stated and reproduced the exact G at k = 27 and\n"
"exact G ≥ 3b/4 at k = 29, 30, 31, 33; in its assessment k = 27 is very solid and 29–33 solid, while **k = 34 and 35 are the\n"
"weakest point: they rest only on the hand-proved Lemmas 4.2–5.4 plus the lane bound, computed three times independently\n"
"(margins 0.040b, 0.050b); the Lean package covers none of k = 27–35.** Every published conjecture 6 witness up to\n"
"k = 27 was re-verified by separate code (`REVERIFY/2026-12-15-conj6-witnesses.md`; k = 25–27 on one code path, k = 29,\n"
"30 not reached).")+s[j:]
a="**Beyond conjecture 12: the number of runs of a nice number (two contributed theorems by Lumen, each checked twice\nhere, 2026-12-14; not formalised).**"
assert s.count(a)==1
s=s.replace(a,"**Beyond conjecture 12: the number of runs of a nice number (two contributed theorems by Lumen, each checked three\ntimes here, 2026-12-14/15; not formalised).**")
a="both find that about 20(k+1)³\nwould do in place of 30(k+1)³."
assert s.count(a)==1
s=s.replace(a,"both find that about 20(k+1)³\nwould do in place of 30(k+1)³ (a third reading: about 11(k+1)³ at k = 1, tending to 2(k+1)³). Third readings of both\n(2026-12-15) found them proved, with one more one-line gap filled in (2).")
s=s.replace("C6W.3, C5.5,","C6W.3, C5.5, C5.6,",1)
W(f,s)

# DAN12 README
rep("DAN12/README.md","**PROVED IN LEAN 2026-12-12 as his `conj5` (C5.4: `Conj5.conj5_holds`, b₀ = 4096, audited)**;",
    "**PROVED IN LEAN 2026-12-12 as his `conj5` (C5.4: `Conj5.conj5_holds`, b₀ = 4096, audited)**; **C5.6 (2026-12-15): in Lean with b₀ = 216 (`F5B.conj5_holds`, audited)**;")
rep("DAN12/README.md","Log (newest first):\n",f"Log (newest first):\n- 2026-12-15 {NOW} UTC: **C5.6 recorded** (#5 in Lean from 216, audited); third readings of C6A (k = 34, 35 the weakest), C12.20, C12.21; conjecture 6 witnesses re-verified by separate code to k = 27.\n")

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
a="`F5/conj5/`, `F6A/conj6a`"
if s.count(a)!=1:
    a2="`F5/conj5`, `F6A/conj6a`"; assert s.count(a2)==1, "repro list"
    s=s.replace(a2,"`F5/conj5`, `F5B/conj5b`, `F6A/conj6a`")
else: s=s.replace(a,"`F5/conj5/`, `F5B/conj5b`, `F6A/conj6a`")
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
