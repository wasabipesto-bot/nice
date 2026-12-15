import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def R(f): return open(P+f,encoding="utf-8").read()
def W(f,s): open(P+f,"w",encoding="utf-8").write(s)
def sub(s,a,b,tag):
    n=s.count(a)
    if n!=1: sys.exit(f"{tag}: {n} occurrences of {a[:90]!r}")
    return s.replace(a,b)
def add_end(e, head, line):
    i=e.index(head); j=e.index("\n## ",i+3)+1
    return e[:j-1]+line+"\n"+e[j-1:]
TR=("- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text, one\n"
"  from the foundations), a third reading in progress; the contributed scripts were not run; not formalised; no human has\n"
"  read it. Contributed by Lumen.\n")
E1=f"""## C12.26 Conjecture 12: D ≤ (1 − 10^(−12,000))·b for every two-run root when b − 1 ≥ 10^72,000; so no nice two-run number there, the lowest threshold so far (in writing): a contributed written proof (Lumen, pull request 24), checked twice here, a third reading in progress (2026-12-15, checks to 05:11 UTC; `contrib/lumen/c12-bridge/`, `contrib-checks/pr24/`)

- **Theorem** (the referees' recordable statement): let m = b − 1 ≥ 10^72,000 (any factorisation), L = ⌈b/5⌉, and
  n = [a]^u[c]^v with u, v ≥ 1, u + v = L, 1 ≤ a ≤ m, 0 ≤ c ≤ m (a = c, c = 0, c = m, a = m and a run of length one all
  allowed). Then the digits of n² and n³ together take at most (1 − 10^(−12,000))·b distinct values; hence no nice number
  in these bases has a root with at most two runs.
- **Referee A** (`CHECK-A.md`, from the text) and **referee B** (`CHECK-B.md`, from the foundations): PROVED AS STATED, no
  gap; slips only. Both found the same binding inequality with their own exact ledgers: the additivity of lifts in §4,
  log₁₀ m > 70,844.6 (a margin of about 1,155 decades at the threshold); the stated threshold 10^72,000 is what is recorded.
- **Not checked:** the linear lemma imported from C12.19 was not re-derived by these two referees (it was checked three
  times there); the third reading in progress is aimed at the imports.
- **Order of the thresholds for "no nice two-run number":** 10^72,000 (C12.26, written, checked twice, third reading in
  progress) < 10^5,592,406 + 1 (C12.24, Lean, audited) < 10^8,000,000 (C12.19, written, checked three times; superseded in
  range by both). Conjecture 12's finite range is therefore the bases up to 10^72,000 in writing and up to 10^5,592,406 in
  Lean.
""" + TR + "\n"
E2=f"""## C5.7 Conjecture 5 in every base b ≥ 2, in writing: a contributed written proof (Lumen, pull request 20), checked twice here, relative to the cited statements of `PUSH24/V2`, a third reading in progress (2026-12-15, checks to 05:12 UTC; `contrib/lumen/c5-small/`, `contrib-checks/pr20/`)

- **Theorem** (the referees' recordable statement): for every integer b ≥ 2 there is K_b (not evaluated) such that every
  k ≥ K_b with the pinned `KFeasible b k` has an n ≥ 1 with `KNice b k n`: the pinned `conj5` with b₀ = 2. For k ≥ K_b this
  is: kb ≢ 1 (mod 5), and k even if b ≡ 3 (mod 4). Both referees computed that this criterion and `KFeasible` coincide for
  b = 2…30, k ≤ 300, except at the five small pairs (b, k) = (2, 2), (2, 4), (2, 5), (4, 2), (5, 1) (criterion true, not
  feasible), all below K_b. What is new: the bases 2 to 19 (b ≥ 20: C5.5; Lean: b ≥ 216, C5.6).
- **The method** (from the reports): V2's denominator d ∈ {{p, 2p}} replaced by a long repunit d = (b^L − 1)/p, which removes
  every use of "b large" in V2; the rest of V2's construction is re-used.
- **Referee A** (`CHECK-A.md`, from the text) and **referee B** (`CHECK-B.md`, from the foundations): PROVED AS STATED,
  **relative to the statements of `PUSH24/V2/PROOF.md` it cites** (§1, Lemmas 3.1–3.5, Definition 6.1, Lemmas 6.2–6.6, 7.2),
  which both re-read with the new parameters, including at b = 2 and 3, and which rest on that text's three referee reports.
  The §6 table recomputed exactly for all 18 bases by both. No k-nice number can be computed, so nothing is testable end
  to end; the third reading in progress goes through each cited lemma's proof at b = 2 and 3.
- **State of conjecture 5:** Lean, audited, for b ≥ 216 (C5.6); in writing for every b ≥ 2 (contributed: b ≥ 20 by C5.5,
  2 ≤ b ≤ 19 by C5.7, each checked twice). Open: an explicit k-nice number, any bound on K_b, Lean below 216.
""" + TR + "\n"
f="EXPERIMENTS.md"; e=R(f)
e=sub(e,"interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n","interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"+E1+E2,"hdr")
e=add_end(e,"## C12.19 ","- **Superseded in range** (2026-12-15): by C12.24 (Lean, from 10^5,592,406 + 1) and C12.26 (written, from 10^72,000, with the\n  larger deficit 10^(−12,000)·b).\n")
e=add_end(e,"## C5.5 ","- **Extended** (2026-12-15): C5.7 (contributed, checked twice) covers the bases 2 to 19 in writing.\n")
W(f,e)

# FOR-DAN
f="DAN12/FOR-DAN.md"; s=R(f)
l=[x for x in s.split("\n") if x.startswith("| 12 | roots made")][0]
n=sub(l,"open; **reduced to finitely many bases**: none with b ≥ 10^5,592,406 + 1 (Lean, audited, `F12C/`), and with b − 1 ≥ 10^8,000,000 an explicit deficit (contributed written proof, checked three times);",
      "open; **reduced to finitely many bases**: none with b − 1 ≥ 10^72,000 (contributed written proof, checked twice, with the deficit 10^(−12,000)·b; a third reading in progress) and none with b ≥ 10^5,592,406 + 1 (Lean, audited, `F12C/`);","f1")
s=s.replace(l,n)
s=sub(s,"bases: none with b ≥ 10^5,592,406 + 1 (Lean, audited, `F12C/`; in writing 10^(10⁹), checked twice, then 10^8,000,000 with an\nexplicit deficit, checked three times),",
      "bases: none with b − 1 ≥ 10^72,000 (in writing: contributed, checked twice, a third reading in progress; earlier 10^(10⁹), then\n10^8,000,000) and none with b ≥ 10^5,592,406 + 1 (Lean, audited, `F12C/`),","f2")
s=sub(s,"complete proof needs the whole finite range below 10^5,592,406:","complete proof needs the whole finite range below 10^72,000 (in writing; below 10^5,592,406 in Lean):","f3")
a="**Beyond conjecture 12: the number of runs of a nice number"
P12=("**The lowest threshold so far: b − 1 ≥ 10^72,000, contributed (written proof by Lumen, checked twice here, 2026-12-15;\n"
"`contrib/lumen/c12-bridge/`, pull request 24; reports `contrib-checks/pr24/`; a third reading in progress; not formalised).**\n"
"In the wording of the two reports: for m = b − 1 ≥ 10^72,000 (any factorisation) every two-run word of length ⌈b/5⌉\n"
"(degenerate words included) has D ≤ (1 − 10^(−12,000))·b; hence no nice number whose root has at most two runs in those\n"
"bases. Both referees found the same binding inequality with their own exact ledgers (the additivity of lifts, log₁₀ m >\n"
"70,844.6); the stated threshold is what is recorded. The linear lemma it imports from the 10^8,000,000 proof was not\n"
"re-derived by these two referees (it was checked three times there). The order is now 10^72,000 (written, checked twice)\n"
"< 10^5,592,406 + 1 (Lean, audited) < 10^8,000,000 (written, checked three times; superseded in range by both). No human\n"
"has read it.\n\n")
s=sub(s,a,P12+a,"f4")
l=[x for x in s.split("\n") if x.startswith("| 5 | k-nice")][0]; n=l
n=sub(n,"and, contributed (checked twice here, 2026-12-15), every b ≥ 20 by a change of the target state marginals.","and, contributed (checked twice here, 2026-12-15), every b ≥ 20 by a change of the target state marginals, and every b ≥ 2 by a long repunit denominator (checked twice; a third reading in progress).","f5")
n=sub(n,"the bases 20–215 are in writing only; the bases below 20 are open (claimed, issue 19); the 19 bases in [21, 70] where IC fails are covered only by the contributed proof;",
      "the bases 2–215 are in writing only (2–19 and 20–70 by contributed proofs);","f6")
s=s.replace(l,n)
a="The bases below 20 are open (claimed, issue\n19). No human has read it."
P5=("The bases below 20 were open then; they are covered by the next paragraph. No human has read it.\n\n"
"**Every base b ≥ 2, contributed (written proof by Lumen, checked twice here, 2026-12-15; `contrib/lumen/c5-small/`, pull\n"
"request 20; reports `contrib-checks/pr20/`; a third reading in progress; not formalised).** In the wording of the two\n"
"reports: for every b ≥ 2 there is K_b (not evaluated) such that every k ≥ K_b with `KFeasible b k` has a k-nice number:\n"
"the repository's `conj5` with b₀ = 2. For large k the condition is kb ≢ 1 (mod 5), and k even if b ≡ 3 (mod 4); both\n"
"referees computed that it coincides with `KFeasible` for b ≤ 30, k ≤ 300, except at five small pairs. The method replaces\n"
"the construction's denominator by a long repunit, which removes every use of \"b large\"; the rest is the written\n"
"construction, whose cited statements (§1, Lemmas 3.1–3.5, Definition 6.1, Lemmas 6.2–6.6, 7.2) both referees re-read with\n"
"the new parameters, including at b = 2 and 3, and which rest on that text's three referee reports. No k-nice number can\n"
"be computed, so nothing is testable end to end. So conjecture 5 now stands: in Lean, audited, for b ≥ 216; in writing for\n"
"every b ≥ 2 (contributed). No human has read it.")
s=sub(s,a,P5,"f7")
s=s.replace("C12.25, C6E.1, C6E.2,","C12.25, C6E.1, C6E.2, C12.26, C5.7,",1)
W(f,s)

# DAN12 README
f="DAN12/README.md"; s=R(f)
s=sub(s,"**C5.5 (2026-12-15, contributed by Lumen, checked twice): every b ≥ 20 in writing (new target marginals; the 19 IC bases covered); b < 20 open (claimed, issue 19)**;",
      "**C5.5 (2026-12-15, contributed by Lumen, checked twice): every b ≥ 20 in writing (new target marginals; the 19 IC bases covered)**; **C5.7 (2026-12-15, contributed by Lumen, checked twice, relative to V2's cited statements): every b ≥ 2 in writing**;","d1")
s=sub(s,"**C12.24 (2026-12-15, Lean, audited):","**C12.26 (2026-12-15, contributed by Lumen, checked twice, third reading in progress): D ≤ (1 − 10^(−12,000))·b for every two-run root when b − 1 ≥ 10^72,000, the lowest threshold so far (in writing)**; **C12.24 (2026-12-15, Lean, audited):","d2")
s=sub(s,"Log (newest first):\n",f"Log (newest first):\n- 2026-12-15 {NOW} UTC: **C12.26, C5.7 recorded** (Lumen, PRs 24, 20; checked twice, third readings in progress): #12 in writing from 10^72,000; #5 in writing for every b ≥ 2.\n","d3")
W(f,s)

# PUBLIC README
f="PUBLIC/README.md"; s=R(f)
l=[x for x in s.split("\n") if x.startswith("| 12 |")][0]; n=l
n=sub(n,"**open; reduced to finitely many bases:** none with b ≥ 10^5,592,406 + 1 (Lean, audited); for b − 1 ≥ 10^8,000,000 moreover D ≤ (1 − 10^(−700,000))·b (contributed proof, checked three times);",
      "**open; reduced to finitely many bases:** none with b − 1 ≥ 10^72,000, where moreover D ≤ (1 − 10^(−12,000))·b (contributed proof, checked twice, a third reading in progress), and none with b ≥ 10^5,592,406 + 1 (Lean, audited);","r1")
n=sub(n,"count to a bound; contributed written proofs, checked twice or three times (the explicit bounds);","count to a bound; contributed written proofs, checked twice or three times (the explicit bounds; 10^72,000 checked twice);","r2")
n=sub(n,"[`contrib/lumen/c12-density/`](contrib/lumen/c12-density/), [`contrib-checks/pr12/`](contrib-checks/pr12/)","[`contrib/lumen/c12-bridge/`](contrib/lumen/c12-bridge/), [`contrib-checks/pr24/`](contrib-checks/pr24/), [`contrib/lumen/c12-density/`](contrib/lumen/c12-density/), [`contrib-checks/pr12/`](contrib-checks/pr12/)","r3")
s=s.replace(l,n)
l=[x for x in s.split("\n") if x.startswith("| 5 |")][0]; n=l
n=sub(n,"**in writing from b = 20** by a contributed change of one choice of that construction (checked twice here).","**in writing from b = 20** by a contributed change of one choice of that construction, and **for every b ≥ 2** by a second contribution (each checked twice here; the latter relative to the cited statements of that construction, a third reading in progress).","r4")
n=sub(n,"**Open:** the bases below 20; an explicit witness.","**Open:** an explicit witness, any bound on K(b), Lean below 216.","r5")
n=sub(n,"contributed written proof, checked twice (b ≥ 20) |","contributed written proofs, checked twice (b ≥ 20; b ≥ 2) |","r6")
n=sub(n,"[`contrib-checks/pr18/`](contrib-checks/pr18/) |","[`contrib-checks/pr18/`](contrib-checks/pr18/), [`contrib/lumen/c5-small/`](contrib/lumen/c5-small/), [`contrib-checks/pr20/`](contrib-checks/pr20/) |","r7")
s=s.replace(l,n)
s=sub(s,"conjecture 5 in writing for every base b ≥ 20 (`contrib/lumen/c5-interior/`, checked twice here);","conjecture 5 in writing for every base b ≥ 20 (`contrib/lumen/c5-interior/`) and every b ≥ 2 (`contrib/lumen/c5-small/`), each\nchecked twice here; conjecture 12, no nice two-run root for b − 1 ≥ 10^72,000 (`contrib/lumen/c12-bridge/`, checked twice here);","r8")
s=sub(s,"All eleven\ncontributed by Lumen.","All thirteen\ncontributed by Lumen.","r9")
W(f,s)

# OPEN
f="PUBLIC/OPEN.md"; s=R(f)
for pr in (20,24):
    i=s.index(f"- **Pull request {pr}**"); k=s.find("\n- **",i+5); k2=s.find("\n\n",i)
    j=min(x for x in (k,k2) if x!=-1)
    s=s[:i]+s[j+1:]
a="- **Revised texts of the two contributed conjecture 12 proofs**"
s=sub(s,a,"- **Conjecture 12, the lowest threshold** (contributed by Lumen, pull request 24, checked twice here, a third reading in\n  progress: `contrib-checks/pr24/`): D ≤ (1 − 10^(−12,000))·b for every two-run root when b − 1 ≥ 10^72,000; so no nice\n  two-run number there (`contrib/lumen/c12-bridge/`; `EXPERIMENTS.md` C12.26).\n"
"- **Conjecture 5, every base b ≥ 2** (contributed by Lumen, pull request 20, checked twice here relative to the cited\n  statements of `PUSH24/V2/`, a third reading in progress: `contrib-checks/pr20/`): for every b ≥ 2 and every large feasible\n  k a k-nice number exists (`contrib/lumen/c5-small/`; `EXPERIMENTS.md` C5.7).\n"+a,"o1")
s=sub(s,"- **(d) Conjecture 12, the finite range.** A lower threshold: claimed; submission under check (pull request 24). Open: a bound small enough for a computation to meet (the finite range\n  lies between about 1.6·10⁷, where the exact computation in progress will end, and 10^5,592,406, the Lean bound),",
      "- **(d) Conjecture 12, the finite range.** A lower threshold: done in this form (contributed, C12.26: b − 1 ≥ 10^72,000, in\n  writing). Open: the gap between about 1.6·10⁷, where the exact computation in progress will end, and 10^72,000 (in\n  writing; 10^5,592,406 in Lean), by a smaller bound or by families; Lean at the 10^72,000 threshold; a Lean statement of\n  the deficit;","o2")
s=sub(s,"- **(e) Conjecture 5.** Lean for 20 ≤ b < 216 following the contributed marginals (open, unclaimed; Lean has every\n  b ≥ 216, `F5B/conj5b/`; writing has every b ≥ 20: `PUSH24/V2/` from 216 and the contributed `contrib/lumen/c5-interior/`\n  from 20). The bases below 20: claimed; submission under check (pull request 20, `contrib/lumen/c5-small`). An explicit\n  k-nice number in a large base.",
      "- **(e) Conjecture 5.** The bases below 20: done in writing (contributed, C5.7, `contrib/lumen/c5-small/`). Open: Lean for\n  2 ≤ b < 216 (Lean has every b ≥ 216, `F5B/conj5b/`; writing has every b ≥ 2: `PUSH24/V2/` from 216, the contributed\n  `contrib/lumen/c5-interior/` from 20 and `contrib/lumen/c5-small/` from 2); an explicit k-nice number; any bound on K_b.","o3")
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
W(f,s)

f="PUBLIC/publish.py"; s=R(f)
s=sub(s,'"C12.25", "C6E.1", "C6E.2",','"C12.25", "C6E.1", "C6E.2", "C12.26", "C5.7",',"p1")
W(f,s)
print("ok",NOW)
