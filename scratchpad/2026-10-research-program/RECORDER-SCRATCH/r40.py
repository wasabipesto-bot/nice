import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def rep(f, old, new, count=1):
    p=P+f; s=open(p,encoding="utf-8").read()
    n=s.count(old)
    if n!=count: sys.exit(f"{f}: {n} occurrences of {old[:90]!r}")
    s=s.replace(old,new); open(p,"w",encoding="utf-8").write(s)
def prepend_after_title(f, note):
    p=P+f; s=open(p,encoding="utf-8").read(); i=s.index("\n")+1
    s=s[:i]+"\n"+note+"\n"+s[i:]; open(p,"w",encoding="utf-8").write(s)

# ---- proofs ----
f="PUSH24/XII2/PROOF.md"
rep(f,"the u-range [L − J(c), K(a)] has length ≤ 0.2M + 2√M + 16 < P)","the u-range [L − J(c), K(a)] holds at most 0.2M + 2√M + 16.8 integers < P)")
rep(f,"(an interval of length < 1 after scaling by b/m), and at most 3 if it does ({m − 1, m} below m, {0} above 0).",
      "(an interval of length < 1 after scaling by b/m), and at most 2 if it does (only m lies above m − 1, and {0} above 0).")
rep(f,"Four\npositions, at most three values: a collision.","Four\npositions, at most two values: a collision.")
prepend_after_title(f,f"*Corrections 2026-12-15 {NOW} UTC, from the second reading `READING-B-M.md` (proved as stated, no gap; four minor slips;\nnothing used elsewhere changes). (1) Lemma N, low end: the omitted line is R/(Q·b^(j+1)) < b^−(j+1), so the remainder does\nnot change the digit. (2) Lemma Q, wrap case: at most 2 values, not 3 (corrected below; the bound is unchanged). (3) The\nCorollary's u-range holds up to 0.2M + 2√M + 16.8 integers (corrected below), still < P. (4) \"Any base\" in Theorem M\ntacitly assumes 4 | m, where F(m) is defined.*")

f="PUSH24/XII2/PROOF2.md"
rep(f,"= 4(j − 2)/m + 4b/m² < 4(j − 1)/m < 1 for j ≤ 0.6M,","= 4(j − 2)/m + 4b/m² = 4(j − 1)/m + 4/m² < 1 for j ≤ 0.6M,")
rep(f,"the floor argument lies in (1.425, 1.9851), so D = 4z̄ + 1.","the floor argument lies in (1.425, 1.98514), so D = 4z̄ + 1.")
rep(f,"(2C* − ε/P) with ρ ≤ 0.7101.","(2C* − ε/P) with ρ ≤ 0.71012.")
rep(f,"The piece of length ≥ 0.1398 eroded by 2·0.04182 is still > 0.05,","The piece of length ≥ 0.1398 eroded by 2·0.04186 is still > 0.05,")
rep(f,"       has width ≤ 0.0359 < |X|.","       has width ≤ 0.03594 < |X|.")
rep(f,"≥ 0.80203 + 0.2439 − 0.0359 > 1).","≥ 0.80203 + 0.2439 − 0.03594 > 1).")
prepend_after_title(f,f"*Corrections 2026-12-15 {NOW} UTC, from the second reading `READING-B-M2.md` (proved as stated, no gap; five numeric\nslips). Each was checked against the inequality that uses it; every margin is far larger than the correction, so\nnothing downstream changes: (1) R0(a): the tail is 4(j − 1)/m + 4/m², not < 4(j − 1)/m; still < 1 for j ≤ 0.6M.\n(2) H1 box floor: upper end 1.98514 (< 2, so D = 4z̄ + 1 still). (3) Lemma Ω step 4: ρ ≤ 0.71012 (≤ 0.72 and ≤ 0.8 as\nused). (4) R6, (C, D) with t = −1: erosion 2·0.04186; 0.1398 − 0.08372 = 0.0561 > 0.05. (5) Circular case: hole\n0.03594; 0.80203 + 0.2439 − 0.03594 = 1.00999 > 1.*")

f="PUSH24/XII8/PROOF.md"
s=open(P+f,encoding="utf-8").read()
k=s.index("*Second independent check 2026-12-14"); j=s.index("\n\n",k)
s=s[:j]+f"\n\n*Third reading 2026-12-15 (`CHECK-C.md`, {NOW} UTC note): proved as stated, no new gap. One new slip: in Lemma 7's last\nline, \"M ∤ X because … M ∤ 10a\" needs M > 5 (Lemma 6 assumes only M > 3; at M = 5, M | X for every pair a + c = m).\nRead M > 5 into Lemma 7; harmless, since every threshold used is far above 5. The third reading also finds that\nTheorem 2 holds for any cofactor G ≥ 1 and does not need M ∤ G (a correction to the two earlier reports, not to\nthis text).*"+s[j:]
open(P+f,"w",encoding="utf-8").write(s)

# ---- EXPERIMENTS addenda ----
f="EXPERIMENTS.md"
e=open(P+f,encoding="utf-8").read()
def add_end(e, head, line):
    i=e.index(head); j=e.index("\n## ",i+3)+1
    return e[:j-1]+line+"\n"+e[j-1:]
e=add_end(e,"## C12.2 ","- **Second reading** (2026-12-15, `PUSH24/XII2/READING-B-M.md`; the referee's returned text, recorded by the director):\n  Theorem M proved as stated, no gap; four minor slips, corrected in `PROOF.md` with a dated note. Label: checked twice.\n")
e=add_end(e,"## C12.3 ","- **Second reading** (2026-12-15, `PUSH24/XII2/READING-B-M2.md`; recorded by the director): Theorem M2 proved as stated,\n  no gap; five numeric slips, each checked against its inequality (margins far larger) and corrected in `PROOF2.md`\n  with a dated note. Label: checked twice.\n")
e=add_end(e,"## C12.10 ","- **Third reading** (2026-12-15, `PUSH24/XII8/CHECK-C.md`): proved as stated, no new gap; one new slip (Lemma 7 needs\n  M > 5; harmless, noted at the top of `PROOF.md`). It also finds that **Theorem 2 holds for any cofactor G ≥ 1 and\n  does not need M ∤ G**, correcting both earlier reports (ℓ = m/gcd(h, m) has M | ℓ for any v_M(m) ≥ 1; d = G whenever\n  G | X and M ∤ X). Label: checked three times.\n")
e=add_end(e,"## C12.12 ","- **Third reading** (2026-12-15, `PUSH24/XII9/CHECK-C.md`; recorded by the director): Theorem W, Proposition A,\n  Theorem 4 and Corollary 5 hold as stated; no gap, no slip; Computation T recomputed. Label: checked three times.\n")
e=add_end(e,"## C12.13 ","- **Third reading** (2026-12-15, `PUSH24/XII10/CHECK-C.md`; recorded by the director): no gap, no new slip; the whole\n  bridge re-run (200,353 primes, 0 undecided). Label: checked three times.\n")
e=add_end(e,"## C12.19 ","- **Third reading** (2026-12-15, `contrib-checks/pr12/CHECK-C.md`): proved as stated, no gap; two slips that touch no\n  constant. Ledger finding: the binding inequality actually used is A^12 ≤ m with A = H^24.2, so the proof needs\n  m ≥ 10^7,445,856 (not the declared H^300 = 10^7,692,000), and a direct bound on the §3 discards would give about\n  10^6,205,000. The stated threshold 10^8,000,000 is what is recorded. Label: checked three times.\n")
rep_old="Conjecture 12: an explicit deficit D ≤ (1 − 10^(−700,000))·b for every two-run root when b − 1 ≥ 10^8,000,000; so no nice two-run number there (a lower threshold than C12.17): a contributed written proof (Lumen, pull request 12), checked twice here"
assert e.count(rep_old)==1
e=e.replace(rep_old,rep_old.replace("checked twice here","checked three times here"))
open(P+f,"w",encoding="utf-8").write(e)

# ---- FOR-DAN ----
f="DAN12/FOR-DAN.md"
s=open(P+f,encoding="utf-8").read()
pairs=[
("(Theorem M2) in every base (written proofs, checked once;","(Theorem M2) in every base (written proofs, checked twice;"),
("b = 9M + 1 with M prime ≥ 10⁶ (written proofs checked twice, with computations; `PUSH24/XII9/`, `PUSH24/XII10/`)","b = 9M + 1 with M prime ≥ 10⁶ (written proofs checked three times, with computations; `PUSH24/XII9/`, `PUSH24/XII10/`)"),
("**A partial theorem for the main slow family (written proof, checked once, 2026-12-12;","**A partial theorem for the main slow family (written proof, checked twice (second reading 2026-12-15), 2026-12-12;"),
("**Theorem M2: the main slow family in every base (written proof, checked once, 2026-12-12;","**Theorem M2: the main slow family in every base (written proof, checked twice (second reading 2026-12-15), 2026-12-12;"),
("**Theorem 3, the middle theorem (written proof, checked twice, 2026-12-14;","**Theorem 3, the middle theorem (written proof, checked three times, 2026-12-14;"),
("**The bases b = 9M + 1, M prime: a reduction (written proof, checked twice, 2026-12-14;","**The bases b = 9M + 1, M prime: a reduction (written proof, checked three times, 2026-12-14;"),
("**The bases b = 9M + 1, M prime ≥ 10⁶: conjecture 12 holds (written proofs, each checked twice,","**The bases b = 9M + 1, M prime ≥ 10⁶: conjecture 12 holds (written proofs, each checked three times,"),
("**A lower threshold with an explicit deficit: contributed by Lumen (written proof, checked twice here, 2026-12-14;","**A lower threshold with an explicit deficit: contributed by Lumen (written proof, checked three times here, 2026-12-14;"),
("(contributed proofs, checked twice: 10^(10⁹), then 10^8,000,000 with an explicit","(contributed proofs: 10^(10⁹), checked twice, then 10^8,000,000 with an explicit"),
("9M for every prime M ≥ 10⁶ (Theorems A–D and computations, checked twice;","9M for every prime M ≥ 10⁶ (Theorems A–D and computations, checked three times;"),
]
for a,b in pairs:
    if s.count(a)!=1: sys.exit(f"FOR-DAN {s.count(a)}: {a[:80]}")
    s=s.replace(a,b)
a="from about 10^7,692,000, and the stated threshold is what is recorded."
assert s.count(a)==1
s=s.replace(a,a+" A third reading (`contrib-checks/pr12/CHECK-C.md`)\nfound no gap and that the inequality actually binding needs only m ≥ 10^7,445,856.")
a="deficit), every base ≤ 1,000,000"
assert s.count(a)==1; s=s.replace(a,"deficit, checked three times), every base ≤ 1,000,000")
open(P+f,"w",encoding="utf-8").write(s)

# ---- DAN12 README ----
f="DAN12/README.md"
rep(f,"Log (newest first):\n",f"Log (newest first):\n- 2026-12-15 {NOW} UTC: **Readings recorded**: second readings of Theorems M and M2 (slips corrected), third readings of XII8 (Theorem 2 needs no M ∤ G), XII9, XII10 and the contributed C12.19 (binding inequality from 10^7,445,856); all proved as stated.\n")

# ---- PUBLIC README ----
f="PUBLIC/README.md"
s=open(P+f,encoding="utf-8").read()
l12=[l for l in s.split("\n") if l.startswith("| 12 |")][0]
n12=l12.replace("none with b − 1 ≥ 10^8,000,000 (contributed proof, checked twice;","none with b − 1 ≥ 10^8,000,000 (contributed proof, checked three times;",1)
n12=n12.replace("contributed written proofs, checked twice (the explicit bounds);","contributed written proofs, checked twice or three times (the explicit bounds);",1)
n12=n12.replace("written proofs, checked twice (9·prime, 3·prime, the middle theorem, M3, MixGF) or once (the others;","written proofs, checked three times (9·prime, the middle theorem), twice (3·prime, M, M2, M3, MixGF) or once (the others;",1)
assert n12.count("three times")==3, n12.count("three times")
s=s.replace(l12,n12); open(P+f,"w",encoding="utf-8").write(s)

# ---- OPEN ----
f="PUBLIC/OPEN.md"
s=open(P+f,encoding="utf-8").read()
old_d="- **(d) Conjecture 5, the 19 bases in [21, 70] where the interior condition fails: claimed (issue 17, the contributor\n  Lumen, `contrib/lumen/c5-interior`).**\n"
assert s.count(old_d)==1
new_d=("- **(d) Conjecture 5 in Lean from 216.** A Lean leg lowering the explicit threshold of the conjecture 5 Lean theorem\n"
"  from 4096 to 216 (`F5B/`, started 2026-12-15 03:06 UTC). Ask before working on it.\n"
"- **(e) Three Lean designs, under way here; ask before working on any of them:** the contributed lower threshold of\n"
"  conjecture 12 (C12.19; item 2(j)); the pinned RAM statement of conjecture 6 restricted to k ≥ 36; the Lean extension\n"
"  of the constructive form to k = 29–35 (the two Lean items of 2(b)).\n\n"
"### Submitted, under check (not established)\n\n"
"- **Pull request 18** (`contrib/lumen/c5-interior`, merged as submitted 2026-12-15 03:09 UTC), claim: the written\n"
"  conjecture 5 construction for every base b ≥ 20, by a changed choice of state marginals. Two independent referees\n"
"  are reading it; reports will be in `contrib-checks/pr18/`. Nothing here is a result until the reports are in.\n")
s=s.replace(old_d,new_d)
a="  Separately, open and unclaimed, in Lean (`F6R/ASSESSMENT.md`):"
assert s.count(a)==1; s=s.replace(a,"  Separately, in Lean (`F6R/ASSESSMENT.md`), claimed here (designs under way, section 1(e)):")
a="- **(e) Conjecture 5.** The bases 216–4095 in Lean (proved in Lean from 4096 in `F5/conj5/`, in writing from 216 in\n  `PUSH24/V2/`). The bases below 20, and the 19 bases in [21, 70] where the interior condition fails (claimed, section 1(d))."
assert s.count(a)==1
s=s.replace(a,"- **(e) Conjecture 5.** The bases 216–4095 in Lean (claimed here, section 1(d); proved in Lean from 4096 in `F5/conj5/`,\n  in writing from 216 in `PUSH24/V2/`). The bases below 20 (claimed: issue 19, the contributor Lumen,\n  `contrib/lumen/c5-small`), and the 19 bases in [21, 70] where the interior condition fails (a submission is under\n  check, section 1).")
a="- **(j) Conjecture 12, the lower threshold in Lean.**"
assert s.count(a)==1; s=s.replace(a,"- **(j) Conjecture 12, the lower threshold in Lean: claimed here (a design is under way, section 1(e)).**")
a=re.search(r"- \*\*\(a\) Third readings of the written proofs\.\*\*.*?(?=\n- \*\*\(b\))",s,flags=re.S).group(0)
new_a=("- **(a) Third readings of the written proofs.** Checked three times: `C6M/`, `PUSH24/XII8/`, `PUSH24/XII9/`,\n"
"  `PUSH24/XII10/`. Checked twice: `C6A/`, `PUSH24/XII12/`, `PUSH24/XII13/`, `PUSH24/XII2/` (Theorems M, M2, M3, MixGF),\n"
"  `PUSH24/CLT/`. Contributed, checked here: `contrib/lumen/c12-density/` three times; `contrib/lumen/c12-effective/`\n"
"  twice (its §3–§4 three times), `contrib/lumen/c12-continuity/`, `contrib/lumen/bounded-runs/`,\n"
"  `contrib/lumen/run-growth/` twice. Checked once: `PUSH24/XII5/`, `PUSH24/XII7/`.")
tail=a[a.index("Three referee reports"):] if "Three referee reports" in a else ""
s=s.replace(a,new_a+(" "+tail if tail else ""))
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
open(P+f,"w",encoding="utf-8").write(s)
print("ok",NOW)
