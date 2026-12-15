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
"  from the foundations); the contributed scripts were not run; not formalised (the contributed Lean files compile and\n"
"  prove auxiliary lemmas only); no human has read it. Contributed by Lumen.\n")
E1=f"""## C6E.2 Conjecture 6, existence form, for every θ < 1 − 3/(5e) = 0.779272… in all sufficiently large bases (threshold not evaluated), and a partial result towards conjecture 3: a contributed written proof (Lumen, pull request 30), checked twice here (2026-12-15, checks 04:59–05:10 UTC; `contrib/lumen/middle-alphabet/`, `contrib-checks/pr30/`)

- **(ii) Conjecture 6, existence form** (the referees' recordable statement): for every θ < 1 − 3/(5e) = 0.7792723…, for all
  sufficiently large b with b mod 5 ≠ 1 (the threshold is not evaluated and is very large), at least exp(−1.455·b) of
  each residue class modulo b − 1 in I_b have D ≥ θb. No algorithm; it says nothing about the constructive form.
- **(i) Towards conjecture 3** (the referees' statement): for every sufficiently large b with b mod 5 ≠ 1 (B not
  effective) there is an L-label set M such that at least exp(−0.624·b) of each residue class in I_b have the entire cube
  middle in M, the 2s low digits pairwise distinct and outside M, every exterior digit outside M except at a fixed set
  of at most 4T + 5 positions (T = ⌈b/√ln b⌉), D_ext ≥ 0.5573·b and D ≥ 0.6838·b; the same on the sieve A_b when nonempty.
  **It gives neither clause of conjecture 3 in full:** exterior distinctness only for the 2s low letters (D_ext ≈ 0.557·b
  of 0.8·b), and "middle avoids the exterior" except at up to 4T + 5 = o(b) exterior positions.
- **Dependence:** it uses C6E.1's greedy lemma (G), not as stated but its proof (§§1–5) re-run with changed starting
  conditions (initial available set a fixed label set U of size ⌊ub⌋, 2/5 < u < 1; initial Fourier error ε₂; lower
  density (u − 2/5)/2; the comparison function started at D·b^(−1/3) + ε₂). Both referees of this pull request checked
  every point where the initial state enters G; the second referee of pull request 28 confirmed that G's §§2–5 use the
  initial state only through those conditions (it did not check this pull request's §1).
- **Referee A** (`CHECK-A.md`, from the text; Lean `Grid.lean` compiled) and **referee B** (`CHECK-B.md`, from the
  foundations; derived the optimum 1 − 3/(5e) and the exponents 0.623144, 1.454920 before reading §5): PROVED AS STATED,
  conditional on G in the form above (G itself: C6E.1, checked twice); constants recomputed to 40–60 digits.
""" + TR + "\n"
E2=f"""## C6E.1 Conjecture 6, existence form, for every θ < 1 − (3/5)e^(−3/5) = 0.6707130… in all sufficiently large bases (threshold not evaluated, very large), with a long distinct low prefix; and the greedy lemma (G): a contributed written proof (Lumen, pull request 28), checked twice here (2026-12-15, checks 05:00–05:05 UTC; `contrib/lumen/long-prefix/`, `contrib-checks/pr28/`)

- **(G)** (the referees' statement): for every α ∈ (0, 1/2) and s = s(b) with s/b → α, in every integer base b, the number
  of a < b^s (already inside a ≡ b − 1 mod b²) whose 2s low digits of a² and a³ (zero padded) are pairwise distinct is at
  least b^s·exp(b(∫₀^(2α) ln(1 − x) dx − o(1))): the independent model's exponential rate, from below; the o(1) is not
  evaluated.
- **Theorem:** for every θ < θ* = 1 − (3/5)e^(−3/5) = 0.6707130… and c > c* = 2/5 + (3/5)ln(3/5) = 0.0935046…, for all
  b ≥ B(θ, c) with b mod 5 ≠ 1, every residue class modulo b − 1 has at least an e^(−cb) fraction of its I_b-roots with
  D ≥ θb and the 2s lowest output digits distinct (s = L − 1 − ⌈b/√ln b⌉). **The threshold B is not evaluated and is very
  large** (s > 0 only once ln b > 25; referee B computes that even the leading-order bound exceeds the Lean constant
  0.6405 only for ln b ≳ 3568, and gives 0.41 at b = 2^100): an asymptotic improvement of the constant in the existence
  form of conjecture 6, in writing. The Lean result (θ = 0.6405 for every b ≥ 2^100, `Edge.theta_I`) is not superseded and
  remains the only one with an explicit range.
- It cites two of our estimates (`DAN12/C10U`, Theorem A at d = 2 and Lemma 1.2) in their written forms (both referees
  checked the quotations).
- **Referee A** (`CHECK-A.md`; Lean `Prefix.lean`, `Lines.lean` compiled) and **referee B** (`CHECK-B.md`, from the
  foundations): PROVED AS STATED, both parts; slips presentational.
""" + TR + "\n"
E3=f"""## C12.25 Explicit constants for the bounded-runs theorem and a smaller run-growth bound: a contributed written proof (Lumen, pull request 22), checked twice here (2026-12-15, checks 05:00–05:07 UTC; `contrib/lumen/run-deficit/`, `contrib-checks/pr22/`)

- **Theorem** (the referees' statement): let k ≥ 1, K = k + 1, R = C(K+2, 3), Z = (10^(10K))^(10000^R). For every b ≥ Z + 1,
  every base-b root of length ⌈b/5⌉ whose digits are covered up to a fraction 1/Z by at most k constant intervals (the
  other digits arbitrary) has D ≤ (1 − 1/Z)·b. So C12.20 holds with ε = δ = 1/Z and B = Z + 1.
- **Corollary:** a nice number with at most k runs has b − 1 < Z, with log₁₀log₁₀ Z = 4·C(k+3, 3) + log₁₀(10(k+1)) ≤
  (9/4)(k+1)³ (asymptotic to (2/3)(k+1)³): 17.30, 41.48, 81.60 for k = 1, 2, 3 (C12.21 had 240, 810, 1,920). This
  replaces the constant 30 of C12.21 by 9/4. At k = 2 it is much weaker than the Lean two-run threshold 10^5,592,406 + 1.
- **Referee A** (`CHECK-A.md`; Lean compiled) and **referee B** (`CHECK-B.md`, from the foundations): PROVED AS STATED,
  no gap; slips only. They give slightly different bookkeeping coefficients for the §2 budget (A: 32 + 17R; B: 32 + 21R;
  the text 32 + 20R): unreconciled and harmless, all far below the budget H^(−9990).
""" + TR + "\n"
f="EXPERIMENTS.md"; e=R(f)
e=sub(e,"interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n","interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"+E1+E2+E3,"hdr")
e=add_end(e,"## C12.20 ","- **Made explicit in C12.25** (2026-12-15): ε = δ = 1/Z, B = Z + 1 (contributed, checked twice).\n")
e=add_end(e,"## C12.21 ","- **Superseded by C12.25** (2026-12-15): the constant 30 replaced by 9/4 (contributed, checked twice).\n")
W(f,e)

# FOR-DAN
f="DAN12/FOR-DAN.md"; s=R(f)
l=[x for x in s.split("\n") if x.startswith("| 6 | atypically diverse roots")][0]
n=sub(l,"and in writing with θ = 0.635 for every b ≥ B with b mod 5 ≠ 1 |","and in writing with θ = 0.635 for every b ≥ B with b mod 5 ≠ 1; contributed (checked twice, 2026-12-15): every θ < 0.6707 and then every θ < 1 − 3/(5e) = 0.7793 for all sufficiently large b (thresholds not evaluated, very large) |","fr6")
s=s.replace(l,n)
a="\n## The uniform-digit model for the middle digits, as theorems"
C6P=("**Larger constants for the existence form, contributed (written proofs by Lumen, each checked twice here, 2026-12-15;\n"
"`contrib/lumen/long-prefix/`, `contrib/lumen/middle-alphabet/`, reports `contrib-checks/pr28/`, `pr30/`; not formalised).**\n"
"(1) A greedy lemma: the number of a < b^s whose 2s low digits of a² and a³ are distinct is at least the independent\n"
"model's exponential rate, for s/b → α < 1/2, in every integer base; with it, for every θ < 1 − (3/5)e^(−3/5) = 0.6707…\n"
"and all b ≥ B(θ) with b mod 5 ≠ 1, every residue class has an e^(−cb) fraction (c > 0.0935…) of roots with D ≥ θb. (2) Re-run\n"
"with a reserved alphabet: every θ < 1 − 3/(5e) = 0.7793…, at least exp(−1.455·b) of each class. **In both, the threshold is not\n"
"evaluated and is very large** (one referee computes that the leading-order bound of (1) passes the Lean constant 0.6405\n"
"only for ln b ≳ 3568, and gives 0.41 at b = 2^100): these improve the constant asymptotically, in writing. The Lean\n"
"result θ = 0.6405 for every b ≥ 2^100 is not superseded and remains the only one with an explicit range. Neither says\n"
"anything about the constructive form. No human has read them.\n")
s=sub(s,a,"\n"+C6P+a,"fc6")
a="\n## Conjecture 2: what the statement can mean"
C3P=("## Conjecture 3: a contributed partial result, not the conjecture\n\n"
"**Contributed (written proof by Lumen, checked twice here, 2026-12-15; `contrib/lumen/middle-alphabet/`, reports\n"
"`contrib-checks/pr30/`; it uses the greedy lemma of the paragraph on conjecture 6's constants above, re-run with\n"
"changed starting conditions).** For every sufficiently large b with b mod 5 ≠ 1 (threshold not effective) there is a\n"
"set M of L labels such that at least exp(−0.624·b) of each residue class in I_b have the entire middle third of the cube\n"
"in M, the 2s low digits pairwise distinct and outside M, every exterior digit outside M except at no more than 4T + 5\n"
"positions (T = ⌈b/√ln b⌉), D_ext ≥ 0.5573·b and D ≥ 0.6838·b; the same on the sieve. **It gives neither clause of\n"
"conjecture 3 in full**: the exterior letters are distinct only for the 2s low ones (about 0.557·b of the 0.8·b exterior\n"
"letters are distinct values), and the middle avoids the exterior except at o(b) positions. Conjecture 3 stays open. No\n"
"human has read it.\n")
s=sub(s,a,"\n"+C3P+a,"fc3")
a="Third readings of both\n(2026-12-15) found them proved, with one more one-line gap filled in (2)."
s=sub(s,a,a+" Both are now made explicit, in a contributed proof\nchecked twice (2026-12-15, `contrib/lumen/run-deficit/`, `contrib-checks/pr22/`): (1) holds with ε = δ = 1/Z and B = Z + 1,\nZ = (10^(10K))^(10000^R), K = k + 1, R = C(K+2, 3); and in (2) the constant 30 becomes 9/4: log₁₀log₁₀ of the bound is\n4·C(k+3, 3) + log₁₀(10(k+1)) ≤ (9/4)(k+1)³ (17.30, 41.48, 81.60 for k = 1, 2, 3).","fc12")
s=s.replace("C6W.4, C6W.5,","C6W.4, C6W.5, C12.25, C6E.1, C6E.2,",1)
W(f,s)

# DAN12 README
f="DAN12/README.md"; s=R(f)
s=sub(s,"weaker statement proved in the notes, not independently checked: for b ≥ 16, b mod 5 ≠ 1, e^(−0.1b − O(log b))·\\|A_b\\| roots with the low ⌊b/10⌋ digits of both powers distinct",
      "weaker statement proved in the notes, not independently checked: for b ≥ 16, b mod 5 ≠ 1, e^(−0.1b − O(log b))·\\|A_b\\| roots with the low ⌊b/10⌋ digits of both powers distinct; **C6E.2(i) (2026-12-15, contributed by Lumen, checked twice): a partial result (cube middle in a fixed L-set M, 2s low digits distinct, exterior outside M but for 4T + 5 positions; exp(−0.624·b) per class, large b); neither clause of #3 in full**","d3")
l=[x for x in s.split("\n") if x.startswith("| 6 |")][0]
n=sub(l,"**existence form PROVED IN LEAN 2026-12-12","**C6E.1, C6E.2 (2026-12-15, contributed by Lumen, checked twice): existence for every θ < 0.6707, then every θ < 1 − 3/(5e) = 0.7793, for all sufficiently large b (thresholds not evaluated, very large; Lean's 0.6405 from 2^100 not superseded)**; **existence form PROVED IN LEAN 2026-12-12","d6")
s=s.replace(l,n)
s=sub(s,"C12.20, C12.21 (contributed, checked twice; beyond #12):","C12.20, C12.21 (contributed, checked three times; beyond #12; constants made explicit and 30 → 9/4 in C12.25, contributed, checked twice):","d12")
s=sub(s,"Log (newest first):\n",f"Log (newest first):\n- 2026-12-15 {NOW} UTC: **C12.25, C6E.1, C6E.2 recorded** (Lumen, PRs 22, 28, 30; each checked twice): explicit run constants; #6 existence constants 0.6707 and 0.7793 asymptotically (thresholds not evaluated); a partial result towards #3 (neither clause in full).\n","dlog")
W(f,s)

# PUBLIC README
f="PUBLIC/README.md"; s=R(f)
l=[x for x in s.split("\n") if x.startswith("| 3 |")][0]; n=l
n=sub(n,"roots have the low ⌊b/10⌋ digits of n² and of n³ pairwise distinct (`PUSH24/III/NOTES.md`, W1) |",
      "roots have the low ⌊b/10⌋ digits of n² and of n³ pairwise distinct (`PUSH24/III/NOTES.md`, W1). A contributed partial result (checked twice): for all sufficiently large b, exp(−0.624·b) of each class have the cube middle in a fixed set of L labels, 2s low digits distinct and the exterior outside it but for o(b) positions; neither clause of the conjecture in full |","r3a")
n=sub(n,"| open; judged (out of reach); the weaker statement proved in the notes only |","| open; judged (out of reach); the weaker statement proved in the notes only; contributed partial result, checked twice |","r3b")
n=sub(n,"| [`DEAD-ENDS.md`](DEAD-ENDS.md), `PUSH24/III/` |","| [`DEAD-ENDS.md`](DEAD-ENDS.md), `PUSH24/III/`, [`contrib/lumen/middle-alphabet/`](contrib/lumen/middle-alphabet/) |","r3c")
s=s.replace(l,n)
l=[x for x in s.split("\n") if x.startswith("| 6 |")][0]; n=l
n=sub(n,"best constant in Lean: θ = 0.6405 for every b ≥ 2^100 with b mod 5 ≠ 1 (`Edge.theta_I`).",
      "best constant in Lean: θ = 0.6405 for every b ≥ 2^100 with b mod 5 ≠ 1 (`Edge.theta_I`); contributed, in writing: every θ < 0.6707 and every θ < 1 − 3/(5e) = 0.7793 for all sufficiently large b (not evaluated).","r6a")
n=sub(n,"; computed witnesses (k = 11, 14, 15), checked twice |","; computed witnesses (k = 11, 14, 15), checked twice; contributed existence constants, checked twice |","r6b")
n=sub(n,"[`contrib/lumen/c6-perturb/`](contrib/lumen/c6-perturb/) |","[`contrib/lumen/c6-perturb/`](contrib/lumen/c6-perturb/), [`contrib/lumen/long-prefix/`](contrib/lumen/long-prefix/), [`contrib/lumen/middle-alphabet/`](contrib/lumen/middle-alphabet/) |","r6c")
s=s.replace(l,n)
a="`contrib/lumen/run-growth/`, each checked three times here);"
s=sub(s,a,"`contrib/lumen/run-growth/`, each checked three times here), made explicit (`contrib/lumen/run-deficit/`, checked twice here);","rc1")
s=sub(s,"All eight\ncontributed by Lumen.","conjecture 6, larger existence constants for all large bases (`contrib/lumen/long-prefix/`,\n`contrib/lumen/middle-alphabet/`, checked twice here), the latter with a partial result towards conjecture 3. All eleven\ncontributed by Lumen.","rc2")
W(f,s)

# OPEN
f="PUBLIC/OPEN.md"; s=R(f)
for pr in (22,28,30):
    i=s.index(f"- **Pull request {pr}**"); j=s.index("\n- **",i+5) if s.find("\n- **",i+5)!=-1 else len(s)
    # stop at end of item (next bullet or blank line)
    k=s.find("\n\n",i); j=min(j,k) if k!=-1 else j
    s=s[:i]+s[j+1:]
a="- **Revised texts of the two contributed conjecture 12 proofs**"
s=sub(s,a,"- **Bounded runs, explicit constants** (contributed by Lumen, pull request 22, checked twice here: `contrib-checks/pr22/`):\n  ε = δ = 1/Z and B = Z + 1 in C12.20, and the run-growth constant 30 lowered to 9/4 (`contrib/lumen/run-deficit/`;\n  `EXPERIMENTS.md` C12.25).\n"
"- **Conjecture 6, existence form, larger constants for all large bases** (contributed by Lumen, pull requests 28 and 30, each\n  checked twice here: `contrib-checks/pr28/`, `pr30/`): every θ < 0.6707 (with a greedy lemma for distinct low prefixes),\n  then every θ < 1 − 3/(5e) = 0.7793, for all sufficiently large b (thresholds not evaluated, very large); pull request 30\n  also gives a partial result towards conjecture 3 (neither clause in full) (`contrib/lumen/long-prefix/`,\n  `contrib/lumen/middle-alphabet/`; `EXPERIMENTS.md` C6E.1, C6E.2).\n"+a,"o1")
for a,b in [("- **(g) Conjectures 1–4.** Open. Read `DEAD-ENDS.md` §1 first. Conjecture 3, a partial result: claimed; submission under\n  check (pull request 30).",
             "- **(g) Conjectures 1–4.** Open. Read `DEAD-ENDS.md` §1 first. Conjecture 3: a contributed partial result (C6E.2, pull\n  request 30) gives neither clause in full; both clauses remain open, and the result's threshold is not evaluated."),
            ("- **(h) Conjecture 6, existence form.** A larger θ: claimed; submissions under check (pull requests 28, 30).",
             "- **(h) Conjecture 6, existence form.** Larger θ asymptotically: done (contributed, C6E.1, C6E.2: every θ < 0.7793 for all\n  sufficiently large b). Remaining: an explicit threshold for those constants, any of them in Lean, and constants above\n  0.6405 from an explicit base such as 2^100."),
            ("- **(k) Explicit constants for the bounded-runs theorem** (claimed; submission under check, pull request 22)",
             "- **(k) Explicit constants for the bounded-runs theorem**: done (contributed, C12.25: ε = δ = 1/Z, B = Z + 1). Remaining:\n  practical sizes (the bound is still astronomically large) and Lean. The original item:"),
            ("- **(l) A smaller constant in the run-growth bound** (claimed; submission under check, pull request 22)",
             "- **(l) A smaller constant in the run-growth bound**: done (contributed, C12.25: 9/4 in place of 30). Remaining: practical\n  sizes and Lean. The original item:")]:
    s=sub(s,a,b,"open2 "+a[:30])
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
W(f,s)

# DEAD-ENDS
f="PUBLIC/DEAD-ENDS.md"; s=R(f)
s=sub(s,"## 3a. Conjecture 3: assessed, out of reach of these tools\n","## 3a. Conjecture 3: assessed, out of reach of these tools\n\nA contributed partial result exists since 2026-12-15 (C6E.2, `contrib/lumen/middle-alphabet/`, checked twice): a\nreserved-alphabet construction for all sufficiently large b; it gives neither clause of the conjecture in full.\n","de1")
s=sub(s,"For the **existence form** of conjecture 6: the written proof's method stops at θ < 0.6386; the Lean route of `PUSH24/E/edge/` reaches 0.6405 (its limit is 0.64053).",
      "For the **existence form** of conjecture 6: the written proof's method stops at θ < 0.6386; the Lean route of `PUSH24/E/edge/` reaches 0.6405 (its limit is 0.64053). Contributed written proofs (C6E.1, C6E.2) reach every θ < 0.7793 by other routes, for all sufficiently large b (threshold not evaluated).","de2")
W(f,s)

# publish.py
f="PUBLIC/publish.py"; s=R(f)
s=sub(s,'"C6W.4", "C6W.5",','"C6W.4", "C6W.5", "C12.25", "C6E.1", "C6E.2",',"p1")
W(f,s)
print("ok",NOW)
