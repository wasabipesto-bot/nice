import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def R(f): return open(P+f,encoding="utf-8").read()
def W(f,s): open(P+f,"w",encoding="utf-8").write(s)
def rep(f, old, new):
    s=R(f); n=s.count(old)
    if n!=1: sys.exit(f"{f}: {n} occurrences of {old[:90]!r}")
    W(f,s.replace(old,new))

E=f"""## C5.5 Conjecture 5 for every base b ≥ 20 in writing: a contributed change of the target state marginals of `PUSH24/V2` removes the interior condition; checked twice here (2026-12-15, checks 03:10–03:29 UTC; `contrib/lumen/c5-interior/`, `contrib-checks/pr18/`)

- **Theorem** (the referees' recordable statement): for every integer b ≥ 20 there is K(b) such that every k ≥ K(b)
  with `KFeasible b k` has an n ≥ 1 with N(n) = k·**1** (`KNice b k n`). It is `PUSH24/V2`'s Theorem A with 216
  replaced by 20: the same `KNice`, the same `KFeasible`, every feasible k ≥ K(b); K(b) not evaluated (it differs from
  V2's). So the 19 bases in [21, 70] where V2's interior condition IC(b) fails are covered; the bases below 20 stay open
  (claimed, issue 19).
- **What changed:** only the p − 1 nonzero coordinates of the target state marginals (V2's Definition 5.2); Q, Ā, X, ε, w,
  the offsets, the box and the rest of V2's construction are V2's own. The new marginals satisfy every property V2's
  argument asks of its marginals at every b ≥ 20 by a uniform hand argument (no finite check needed).
- **Referee A** (`CHECK-A.md`, from the contribution): PROVED AS STATED (relative to V2); the complete table of V2's uses of
  Definition 5.2 checked section by section; every size condition of V2 other than IC, with the smallest base at which it
  holds (exact, `A/thresholds.py`): b ≥ 216 is used nowhere in V2 except Proposition IC, and 20 is binding (Lemma 8.1's
  written line and the contribution's (p − 1)Q ≥ 3/2); exact rationals at every b ∈ [20, 215] (and light mode above):
  every claim holds, smallest (p − 1)·entry ≈ 0.5554 at b = 22. `Interior.lean` compiled (by the first agent in the role;
  exit 0, standard axioms): it proves the interior inequalities only. **Referee B** (`CHECK-B.md`, from V2): PROVED AS
  STATED (relative to V2's written proof); the complete list of what V2 needs from the marginals (P1–P7) and of every
  "b large" step of V2 with its smallest valid base (`B/v2facts.py`); exact checks at every b ∈ [20, 215], no failure.
  Neither found a gap; neither ran a contributed script.
- **The two lists of smallest bases differ on two lemmas**, both far below 20 either way, so harmless: Lemmas 2.7, 2.9:
  A records the stated hypothesis b ≥ 7 (digit b − 6 ≥ 1); B the smallest base at which the conclusion holds, b ≥ 6.
  Lemma 5.1: A gives p ≥ 8 for (a) and every p ≥ 2 for (b), reading (b) as the inequalities used (1 − 3z ≥ ε₀,
  z < 2t₁, the separation); B gives (a) from p ≥ 8 and, for (b), p ≥ 16 for the written intermediate step "3z ≤ 0.82"
  (the separation for every p). The difference is between a stated or written step and its conclusion, not a
  disagreement about the mathematics.
- **Each referee role was restarted once:** the reports are by the second agents, who could use their predecessors'
  partial notes in the same role (each re-verified what it kept).
- **Trust:** a written proof by an outside contributor that modifies one choice (the target state marginals) of the
  written construction `PUSH24/V2/PROOF.md` and depends on the rest of it (V2: three AI referee reports, not
  formalised); read twice independently here (one referee from the contribution, one from V2: the complete list of
  what V2 needs from the marginals, and the smallest base at which each "b large" step of V2 holds; the only use of 216
  was the interior condition); exact rationals at every base 20–215; `Interior.lean` compiles and proves the interior
  inequalities only; the contributed scripts were not run; not formalised (Lean: b ≥ 4096, audited, C5.4; a Lean
  package from 216, `F5B/`, compiles, audit in progress); no human has read it. Contributed by Lumen.

"""
f="EXPERIMENTS.md"; s=R(f)
hdr="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
assert s.count(hdr)==1; W(f,s.replace(hdr,hdr+E))

# FOR-DAN
f="DAN12/FOR-DAN.md"
rep(f,"b₀ = 4096, audited (`F5/conj5/`); and","b₀ = 4096, audited (`F5/conj5/`), and (added 2026-12-15) contributed by Lumen and checked twice here, the written\nthreshold lowered to 20 (`contrib/lumen/c5-interior/`); and")
s=R(f)
l=[x for x in s.split("\n") if x.startswith("| 5 | k-nice numbers in a fixed base")][0]; n=l
for a,b in [("also every b ≥ 20 that satisfies the interior condition IC(b).","also every b ≥ 20 that satisfies the interior condition IC(b); and, contributed (checked twice here, 2026-12-15), every b ≥ 20 by a change of the target state marginals."),
            ("bases below 20 and the 19 bases in [21, 70] where IC fails are open;","the bases below 20 are open (claimed, issue 19); the 19 bases in [21, 70] where IC fails are covered only by the contributed proof;")]:
    assert n.count(a)==1, a; n=n.replace(a,b)
s=s.replace(l,n)
a="**The analytic route (`PUSH24/V/PROOF.md`), a second and incomplete route.**"
assert s.count(a)==1
P5=("**Every base b ≥ 20, contributed (written proof, checked twice here, 2026-12-15; `contrib/lumen/c5-interior/`, pull\n"
"request 18; reports `contrib-checks/pr18/`; not formalised).** In the wording of the two reports: for every b ≥ 20\n"
"there is K(b) such that every k ≥ K(b) with `KFeasible b k` has a k-nice n; this is the theorem above with 216\n"
"replaced by 20, the same notions, K(b) not evaluated. The contribution changes one choice of the construction, the\n"
"target state marginals (the nonzero coordinates of Definition 5.2), and depends on the rest of it; the new marginals\n"
"satisfy everything the construction asks of them at every b ≥ 20 by a uniform argument, so the interior condition\n"
"is no longer needed and the 19 bases in [21, 70] where it failed are covered. One referee read it from the\n"
"contribution, the other from the written construction, listing everything the construction needs from the marginals\n"
"and the smallest base at which each \"b large\" step holds: the only use of 216 was the interior condition; both\n"
"checked exact rationals at every base 20–215. Its Lean file proves the interior inequalities only. Not formalised\n"
"(a Lean package from 216, `F5B/`, compiles; its audit is in progress). The bases below 20 are open (claimed, issue\n"
"19). No human has read it.\n\n")
s=s.replace(a,P5+a)
s=s.replace("C6W.3,","C6W.3, C5.5,",1)
W(f,s)

# DAN12 README
rep("DAN12/README.md","open: b < 20 and the 19 bases ≤ 70 failing IC**;","open: b < 20 and the 19 bases ≤ 70 failing IC**; **C5.5 (2026-12-15, contributed by Lumen, checked twice): every b ≥ 20 in writing (new target marginals; the 19 IC bases covered); b < 20 open (claimed, issue 19)**;")
rep("DAN12/README.md","Log (newest first):\n",f"Log (newest first):\n- 2026-12-15 {NOW} UTC: **C5.5 recorded**: #5 in writing for every b ≥ 20 (contributed, Lumen PR 18, checked twice); b < 20 open, claimed (issue 19).\n")

# PUBLIC README
s=R("PUBLIC/README.md")
l=[x for x in s.split("\n") if x.startswith("| 5 |")][0]; n=l
for a,b in [("which covers the bases 216–4095 that Lean does not.","which covers the bases 216–4095 that Lean does not; **in writing from b = 20** by a contributed change of one choice of that construction (checked twice here)."),
            ("**Open:** the bases below 20 and the 19 bases in [21, 70] where the interior condition fails (the bases 20–215 where it holds are covered by the written proof, computer-assisted); an explicit witness.",
             "**Open:** the bases below 20; an explicit witness."),
            ("| Lean, audited (b ≥ 4096); written proof, three referee reports (b ≥ 216) |","| Lean, audited (b ≥ 4096); written proof, three referee reports (b ≥ 216); contributed written proof, checked twice (b ≥ 20) |"),
            ("[`PUSH24/V/PROOF.md`](PUSH24/V/PROOF.md) |","[`PUSH24/V/PROOF.md`](PUSH24/V/PROOF.md), [`contrib/lumen/c5-interior/`](contrib/lumen/c5-interior/), [`contrib-checks/pr18/`](contrib-checks/pr18/) |")]:
    assert n.count(a)==1, a[:60]; n=n.replace(a,b)
s=s.replace(l,n)
a="All seven contributed by Lumen."
assert s.count(a)==1
s=s.replace(a,"conjecture 5 in writing for every base b ≥ 20 (`contrib/lumen/c5-interior/`, checked twice here). All eight\ncontributed by Lumen.")
W("PUBLIC/README.md",s)

# OPEN
s=R("PUBLIC/OPEN.md")
i=s.index("### Submitted, under check (not established)"); j=s.index("### Contributed results")
s=s[:i]+s[j:]
a="- **Revised texts of the two contributed conjecture 12 proofs**"
assert s.count(a)==1
s=s.replace(a,"- **Conjecture 5, every base b ≥ 20** (contributed by Lumen, pull request 18, checked twice here: `contrib-checks/pr18/`):\n  the written construction of `PUSH24/V2/` with changed target state marginals, so that the interior condition is no\n  longer needed (`contrib/lumen/c5-interior/`; `EXPERIMENTS.md` C5.5). Written proof, not formalised.\n"+a)
a=re.search(r"- \*\*\(e\) Conjecture 5\.\*\*.*?(?=\n- \*\*\(f\))",s,flags=re.S).group(0)
new=("- **(e) Conjecture 5.** The bases 216–4095 in Lean (in progress here, section 1(d); proved in Lean from 4096 in\n"
"  `F5/conj5/`, in writing from 20: `PUSH24/V2/` from 216, and the contributed `contrib/lumen/c5-interior/` from 20,\n"
"  which covers the 19 bases in [21, 70] where the interior condition failed). The bases below 20 (claimed: issue 19,\n"
"  the contributor Lumen, `contrib/lumen/c5-small`). Lean for 20 ≤ b < 216 following the contributed marginals (open,\n"
"  unclaimed). An explicit k-nice number in a large base. The estimate `MinorArcBound`\n"
"  (`PUSH24/V/knice/KNice5/TheoremR.lean`) as an open question in itself.")
s=s.replace(a,new)
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
W("PUBLIC/OPEN.md",s)

# publish.py
rep("PUBLIC/publish.py",'"C12.22", "C6W.3",','"C12.22", "C6W.3", "C5.5",')
print("ok",NOW)
