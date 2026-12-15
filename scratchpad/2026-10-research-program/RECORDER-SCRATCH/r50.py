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
E=f"""## CLT.2 The central limit theorem for the number of distinct digits with rate (ln b)^(3/4)·b^(−1/4): a contributed written proof (Lumen, pull request 26), checked twice here (2026-12-15, checks to 05:19 UTC; `contrib/lumen/clt-rate/`, `contrib-checks/pr26/`)

- **Theorem** (the referees' recordable statement): for every b ≥ 2^100 with b mod 5 ≠ 1, n uniform on I_b and D the number
  of distinct digits of n² and n³, with the same centring μ_b = b(1 − (1 − 1/b)^b) and scale σ_b (the (b, b) occupancy
  variance) as CLT.1's Corollary A: sup_x |P(D ≤ μ_b + xσ_b) − Φ(x)| ≤ 100·(ln b)^(3/4)·b^(−1/4) (7.159·10⁻⁵ at
  b = 2^100 + 1). CLT.1 had 180·(ln b)^(2/3)·b^(−1/6). With (1 − 1/e)b and c₀b in place of μ_b, σ_b: add 1.3/√b.
- It cites CLT.1's §2 and Lemmas 3, 8–12 (checked twice) and the Lean statement `Edge.E1` at two parameter sets (every
  hypothesis checked against the Lean statement). No local limit theorem and no rare-event conclusion.
- **Referee A** (`CHECK-A.md`, from the text; `Transfer.lean` compiled: it proves the one expansion step (5) ⇒ (6)) and
  **referee B** (`CHECK-B.md`, from the foundations; the proof's own terms total 85.3·u at b = 2^100 + 1, a 15 % margin):
  PROVED AS STATED.
- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text, one
  from the foundations); the contributed scripts were not run; not formalised (the contributed `Transfer.lean` compiles
  and proves one step); no human has read it. Contributed by Lumen.

"""
f="EXPERIMENTS.md"; e=R(f)
e=sub(e,"interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n","interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"+E,"hdr")
e=add_end(e,"## CLT.1 ","- **Rate improved by CLT.2** (2026-12-15, contributed, checked twice): 100·(ln b)^(3/4)·b^(−1/4) for the same statement.\n")
W(f,e)

f="DAN12/FOR-DAN.md"; s=R(f)
a="comes from the edge digits, whose number grows with the order of the moments used; the model alone has rate of\n  order b^(−1/2)."
s=sub(s,a,a+" **Improved rate, contributed** (written proof by Lumen, checked twice here, 2026-12-15;\n  `contrib/lumen/clt-rate/`, `contrib-checks/pr26/`): for the same count, centring and scale, the bound\n  100·(ln b)^(3/4)·b^(−1/4) for every b ≥ 2^100 with b mod 5 ≠ 1 (7.159·10⁻⁵ at b = 2^100 + 1), by a concentration estimate\n  for the edge increment in place of its deterministic cost; it cites §2 and Lemmas 3, 8–12 of this proof and the Lean\n  statement `Edge.E1` at two parameter sets. No local limit theorem; not formalised.","f1")
s=s.replace("C12.26, C5.7,","C12.26, C5.7, CLT.2,",1)
W(f,s)

f="DAN12/README.md"; s=R(f)
s=sub(s,"Log (newest first):\n",f"Log (newest first):\n- 2026-12-15 {NOW} UTC: **CLT.2 recorded** (Lumen, PR 26, checked twice): the distinct-digit CLT with rate 100·(ln b)^(3/4)·b^(−1/4); all six PRs of 04:57 now recorded.\n","d1")
W(f,s)

f="PUBLIC/README.md"; s=R(f)
l=[x for x in s.split("\n") if "PUSH24/CLT/PROOF.md" in x and x.startswith("|")][0]; n=l
n=sub(n,"≤ 180·(ln b)^(2/3)·b^(−1/6) for every b ≥ 2^100 with b mod 5 ≠ 1 (μ_b, σ_b² the occupancy mean and variance), and convergence of every fixed moment: written proof, checked twice, not in Lean",
      "≤ 180·(ln b)^(2/3)·b^(−1/6) for every b ≥ 2^100 with b mod 5 ≠ 1 (μ_b, σ_b² the occupancy mean and variance), and convergence of every fixed moment: written proof, checked twice, not in Lean; the rate improved to 100·(ln b)^(3/4)·b^(−1/4) by a contributed proof (checked twice)","r1")
n=sub(n,"[`PUSH24/CLT/PROOF.md`](PUSH24/CLT/PROOF.md)","[`PUSH24/CLT/PROOF.md`](PUSH24/CLT/PROOF.md), [`contrib/lumen/clt-rate/`](contrib/lumen/clt-rate/)","r2")
s=s.replace(l,n)
s=sub(s,"the latter with a partial result towards conjecture 3. All thirteen\ncontributed by Lumen.",
      "the latter with a partial result towards conjecture 3; the distinct-digit central limit theorem with rate\n(ln b)^(3/4)·b^(−1/4) (`contrib/lumen/clt-rate/`, checked twice here). All fourteen contributed by Lumen.","r3")
W(f,s)

f="PUBLIC/OPEN.md"; s=R(f)
i=s.index("### Submitted, under check (not established)"); j=s.index("### Contributed results")
s=s[:i]+s[j:]
a="- **Revised texts of the two contributed conjecture 12 proofs**"
s=sub(s,a,"- **The distinct-digit central limit theorem, rate b^(−1/4) up to logarithms** (contributed by Lumen, pull request 26,\n  checked twice here: `contrib-checks/pr26/`): 100·(ln b)^(3/4)·b^(−1/4) for every b ≥ 2^100 with b mod 5 ≠ 1\n  (`contrib/lumen/clt-rate/`; `EXPERIMENTS.md` CLT.2).\n"+a,"o1")
s=sub(s,"A better rate than b^(−1/6) in that theorem: claimed; submission under check (pull request 26).",
      "Its rate: b^(−1/4) up to logarithms, done (contributed, CLT.2). Open: the optimal rate, a local limit theorem, Lean\n  for either central limit theorem.","o2")
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
W(f,s)

f="PUBLIC/publish.py"; s=R(f)
s=sub(s,'"C12.26", "C5.7",','"C12.26", "C5.7", "CLT.2",',"p1")
W(f,s)
print("ok",NOW)
