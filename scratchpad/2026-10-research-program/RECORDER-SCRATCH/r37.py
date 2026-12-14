import sys,re
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
def rep(f, old, new, count=1):
    p=P+f; s=open(p,encoding="utf-8").read()
    n=s.count(old)
    if n!=count: sys.exit(f"{f}: {n} occurrences of {old[:90]!r}")
    s=s.replace(old,new); open(p,"w",encoding="utf-8").write(s)

TR="- **Trust:** a written proof by an outside contributor, read twice independently here; the contributed scripts were not\n  run; not formalised (the Lean files prove auxiliary lemmas only); no human has read it. Contributed by Lumen.\n"
E21="""## C12.21 Run growth: a nice number with k maximal constant runs has b − 1 < 10^(10^(30(k+1)³)): a contributed written proof (Lumen, pull request 16), checked twice here (2026-12-14, checks 23:20–23:33 UTC; `contrib/lumen/run-growth/`, `contrib-checks/pr16/`)

- **Theorem** (the referees' recordable statement): let b ≥ 2 and n nice in base b (the digits of n² and n³ together
  use each of 0, …, b − 1 exactly once). If the base-b word of n has k ≥ 1 maximal constant runs, then
  b − 1 < 10^(10^(30(k+1)³)). No hypothesis on the factorisation of b − 1. k = 1 (a repdigit): 10^(10^240); k = 2:
  10^(10^810), weaker than C12.19 (and than C12.17).
- **Referee A** (`CHECK-A.md`, 23:20–23:30 UTC): PROVED, WITH THE GAPS FILLED (three one-line omissions, filled in the
  report); no error; 42 explicit inequalities close with wide margins; the digit model and the anchor hold exactly on
  about 75,000 positions in 2,700 multi-run words; `Growth.lean` compiled (three local lemmas: `gap`, `isolate`,
  `projection`; standard axioms). **Referee B** (`CHECK-B.md`, 23:21–23:33 UTC): PROVED, WITH THE GAPS FILLED (four
  one-line justifications); every step of §§2–6 re-derived; exact tests with 0 failures. Six distinct gaps between the
  two reports, none changing a constant; slips only otherwise.
- **Independence:** uses no statement of C12.19 or C12.20 (verified by both); it re-proves what it takes from the
  revised text of C12.17.
- **Slack:** both referees find the constant 30 has room: about 20(k+1)³ suffices (the proof needs
  ⌊log₁₀log₁₀(b − 1)⌋ ≥ about 20K³ + 4 + log₁₀(4z), K = k + 1). The stated constant is what is recorded.
- **Not checked:** the analytic estimates that cannot be computed (checked by hand, the same steps as in pr4);
  `Chain.lean` not recompiled here. Not formalised as a whole.
""" + TR + "\n"
E20="""## C12.20 Bounded runs: roots of length ⌈b/5⌉ mostly covered by k runs have a positive deficit; a nice number has more than k runs in every large base: a contributed written proof (Lumen, pull request 14), qualitative, checked twice here (2026-12-14, checks 23:20–23:28 UTC; `contrib/lumen/bounded-runs/`, `contrib-checks/pr14/`)

- **A statement beyond conjecture 12** (the contributor asked for its own line).
- **Theorem** (the referees' recordable statement): for each k ≥ 1 there are ε, δ > 0 and B (not computed, not
  effective) such that for every base b ≥ B and every n with exactly ⌈b/5⌉ base-b digits whose k longest maximal
  constant runs cover at least (1 − ε) of its digits (the other digits arbitrary, prefix and suffix included), the
  square and cube of n together use at most (1 − δ)·b digit values. **Consequence:** for b ≥ B_k a nice number has
  more than k runs, and at least ε_k·L of its digits lie outside its k longest runs (vacuous for b ≡ 1 mod 5, where
  no root is nice).
- **Referee A** (`CHECK-A.md`, from 23:20 UTC) and **referee B** (`CHECK-B.md`, 23:21–23:28 UTC): PROVED AS STATED,
  at the level of rigour of C12.18 (a qualitative, non-effective outline); the new steps (arbitrary prefix and many
  junctions, three block types, the background marginal, the endgame with a background) re-derived; no gap needing a
  new argument; minor slips. Exact tests (A: 44,054 model positions, every disagreement at zero phase with digit 0 or
  m; B: 53,710 gap positions of 200 random k-run words, and the top-gap identity on 300 gaps). Lean:
  `Continuity.lean`, `Projection.lean` compile (A; standard axioms), auxiliary lemmas only.
- **Not checked:** the empirical-limit and Weyl/Stone–Weierstrass passages beyond finite diagnostics (inherited from
  C12.18, already accepted). No constants.
""" + TR + "\n"
E19="""## C12.19 Conjecture 12: an explicit deficit D ≤ (1 − 10^(−700,000))·b for every two-run root when b − 1 ≥ 10^8,000,000; so no nice two-run number there (a lower threshold than C12.17): a contributed written proof (Lumen, pull request 12), checked twice here (2026-12-14, checks 23:20–23:35 UTC; `contrib/lumen/c12-density/`, `contrib-checks/pr12/`)

- **Theorem** (the referees' recordable statement): let m = b − 1 ≥ 10^8,000,000 (any factorisation), L = ⌈b/5⌉,
  1 ≤ a ≤ m, 0 ≤ c ≤ m (a = c and c = 0 allowed), u, v ≥ 1, u + v = L. Then D([a]^u[c]^v) ≤ (1 − 10^(−700,000))·b.
  **Corollary** (confirmed by both referees): no nice number whose root has at most two runs in any base with
  b − 1 ≥ 10^8,000,000 (niceness forces the root length ⌈b/5⌉ and D = b). This lowers the threshold of C12.17 from
  10^(10⁹) to 10^8,000,000.
- **Referee A** (`CHECK-A.md`, 23:20–23:33 UTC) and **referee B** (`CHECK-B.md`, 23:20–23:35 UTC): PROVED AS STATED,
  no gap; slips only (four for A), none changing a constant or the threshold. B: an exact exponent ledger of 82 checks.
  Both note that the conditions of the text close from about 10^7,692,000 (binding: H^300 ≤ m with H = T^2564); the
  stated threshold is what is recorded.
- **Lean:** `Density.lean`, `Chain.lean`, `Lift.lean` compile (A; 13 theorems on standard axioms); auxiliary lemmas
  only, no Lean statement of the theorem.
- **Not checked:** the large-m regime numerically (out of reach; the written argument was checked line by line).
""" + TR + "\n"

f="EXPERIMENTS.md"
hdr="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
rep(f,hdr,hdr+E21+E20+E19)
rep(f,"- **Legs:** six running since 23:17 UTC (FOURIER, BINS, LINEAR, DIGITS, LINFORM, DECOMP);",
      "- **State update 23:35 UTC:** leg LINFORM handed in at 23:33 UTC (commit `e38f13c`; `sLab_linear`, `qLab_linear`,\n  `gcd_step`, `nice_sum`, `nice_extreme` proved, standard axioms, no statement changed); leg XVALS started 23:35 UTC.\n- **Legs:** six running since 23:17 UTC (FOURIER, BINS, LINEAR, DIGITS, LINFORM, DECOMP);")

# FOR-DAN
f="DAN12/FOR-DAN.md"
rep(f,"explicit constants (`contrib/lumen/c12-continuity/`).**",
      "explicit constants (`contrib/lumen/c12-continuity/`); and (added 2026-12-14) contributed by Lumen and checked twice\nhere: an explicit deficit for every two-run root when b − 1 ≥ 10^8,000,000, which lowers that threshold\n(`contrib/lumen/c12-density/`), and two theorems beyond conjecture 12 on the number of runs of a nice number\n(`contrib/lumen/bounded-runs/`, `contrib/lumen/run-growth/`).**")
rep(f,"Conjecture 12 is thereby reduced to finitely many bases: none with b\n− 1 ≥ 10^(10⁹) (contributed, checked twice);",
      "Conjecture 12 is thereby reduced to finitely many bases: none with b\n− 1 ≥ 10^(10⁹) (contributed, checked twice; lowered to 10^8,000,000 by the contribution recorded below);")
DENS=("revised text. No human has read it.\n\n"
"**A lower threshold with an explicit deficit: contributed by Lumen (written proof, checked twice here, 2026-12-14;\n"
"`contrib/lumen/c12-density/`, pull request 12; reports `contrib-checks/pr12/`; not formalised).** In the wording of the\n"
"two reports: for m = b − 1 ≥ 10^8,000,000 (any factorisation), L = ⌈b/5⌉, 1 ≤ a ≤ m, 0 ≤ c ≤ m, u, v ≥ 1, u + v = L,\n"
"the root [a]^u[c]^v has D ≤ (1 − 10^(−700,000))·b; hence no nice number whose root has at most two runs in any base\n"
"with b − 1 ≥ 10^8,000,000. Both referees: proved as stated, no gap, slips only; both note that the conditions close\n"
"from about 10^7,692,000, and the stated threshold is what is recorded. The Lean files prove auxiliary lemmas only. No\n"
"human has read it.\n\n"
"**Beyond conjecture 12: the number of runs of a nice number (two contributed theorems by Lumen, each checked twice\n"
"here, 2026-12-14; not formalised).** These are not your conjecture 12, which is about two runs. (1) `contrib/lumen/\n"
"bounded-runs/` (pull request 14, reports `contrib-checks/pr14/`), qualitative: for each k ≥ 1 there are ε, δ > 0 and B\n"
"(not computed) such that for b ≥ B every n with exactly ⌈b/5⌉ digits whose k longest maximal constant runs cover at\n"
"least (1 − ε) of its digits has D ≤ (1 − δ)·b; so for b ≥ B_k a nice number has more than k runs. Both referees:\n"
"proved as stated, at the rigour of the deficit theorem above. (2) `contrib/lumen/run-growth/` (pull request 16, reports\n"
"`contrib-checks/pr16/`): a nice number in base b whose word has k ≥ 1 maximal constant runs has\n"
"b − 1 < 10^(10^(30(k+1)³)) (k = 1: 10^(10^240); k = 2: 10^(10^810), weaker than the two-run bounds). Both referees:\n"
"proved, with six one-line gaps filled between the two reports, no constant changed; both find that about 20(k+1)³\n"
"would do in place of 30(k+1)³. It uses neither (1) nor the lower threshold above. No human has read them.")
s=open(P+f,encoding="utf-8").read()
a="faithful incorporation of the reports, no statement, hypothesis or constant changed; a formaliser should use the\nrevised text. No human has read it."
assert s.count(a)==1
s=s.replace(a,a.replace("revised text. No human has read it.","")+DENS)
s=s.replace("bases: none with b − 1 ≥ 10^(10⁹) (contributed proof, checked twice), every base ≤ 1,000,000 by exact computation; in the",
            "bases: none with b − 1 ≥ 10^8,000,000 (contributed proofs, checked twice: 10^(10⁹), then 10^8,000,000 with an explicit\ndeficit), every base ≤ 1,000,000 by exact computation; in the",1)
assert "complete proof needs the whole finite range below 10^(10⁹)" in s
s=s.replace("complete proof needs the whole finite range below 10^(10⁹)","complete proof needs the whole finite range below 10^8,000,000",1)
s=s.replace("C6R.1, F12B.0,","C6R.1, F12B.0, C12.19, C12.20, C12.21,",1)
open(P+f,"w",encoding="utf-8").write(s)

# DAN12 README
f="DAN12/README.md"
rep(f,"**C12.18 (contributed by Lumen, checked twice, non-effective): a positive deficit (1 − δ)·b in every large base.**",
      "**C12.18 (contributed by Lumen, checked twice, non-effective): a positive deficit (1 − δ)·b in every large base.** **C12.19 (contributed by Lumen, checked twice): D ≤ (1 − 10^(−700,000))·b for every two-run root when b − 1 ≥ 10^8,000,000, so no nice two-run root there (threshold lowered from 10^(10⁹)); #12 open, finitely many bases remain.** C12.20, C12.21 (contributed, checked twice; beyond #12): a nice number has more than k runs for b ≥ B_k (qualitative), and b − 1 < 10^(10^(30(k+1)³)) for k runs.")
rep(f,"Log (newest first):\n","Log (newest first):\n- 2026-12-14 23:38 UTC: **C12.19, C12.20, C12.21 recorded** (Lumen, PRs 12, 14, 16; each checked twice, no error): #12 threshold lowered to b − 1 ≥ 10^8,000,000 with an explicit deficit; two run-count theorems beyond #12. F12B.0: leg LINFORM in, XVALS started.\n")

# PUBLIC README
f="PUBLIC/README.md"
rep(f,"**open; reduced to finitely many bases:** none with b − 1 ≥ 10^(10⁹) (contributed proof, checked twice), and at most",
      "**open; reduced to finitely many bases:** none with b − 1 ≥ 10^8,000,000 (contributed proof, checked twice; there D ≤ (1 − 10^(−700,000))·b), and at most")
rep(f,"| count to a bound; contributed written proof, checked twice (the explicit bound);",
      "| count to a bound; contributed written proofs, checked twice (the explicit bounds);")
rep(f,"Contributed results: conjecture 12, no nice two-run root in any base with b − 1 ≥ 10^(10⁹)\n(`contrib/lumen/c12-effective/`, checked twice here);",
      "Contributed results: conjecture 12, no nice two-run root in any base with b − 1 ≥ 10^(10⁹)\n(`contrib/lumen/c12-effective/`, checked twice here), lowered to 10^8,000,000 with an explicit deficit\n(`contrib/lumen/c12-density/`, checked twice here);")
rep(f,"(`contrib/lumen/c6-witnesses/`, verified here) and at k = 9, 10 (`contrib/lumen/c6-perturb/`, verified here). All four contributed by Lumen.",
      "(`contrib/lumen/c6-witnesses/`, verified here) and at k = 9, 10 (`contrib/lumen/c6-perturb/`, verified here); beyond the\nconjectures, two theorems on the number of runs of a nice number (`contrib/lumen/bounded-runs/`,\n`contrib/lumen/run-growth/`, each checked twice here). All seven contributed by Lumen.")

# OPEN
f="PUBLIC/OPEN.md"
s=open(P+f,encoding="utf-8").read()
i=s.index("- **(d) Conjecture 12, an explicit deficit at an explicit lower threshold.**"); j=s.index("- **(e) Conjecture 5, the 19 bases")
s=s[:i]+s[j:]
s=s.replace("- **(e) Conjecture 5, the 19 bases","- **(d) Conjecture 5, the 19 bases",1)
s=s.replace("(claimed, section 1(e))","(claimed, section 1(d))",1)
i=s.index("### Submitted, under check (not established)"); j=s.index("### Contributed results")
s=s[:i]+s[j:]
anchor="- **Revised texts of the two contributed conjecture 12 proofs**"
k=s.index(anchor)
new=("- **Conjecture 12, a lower threshold with an explicit deficit** (contributed by Lumen, pull request 12, checked twice\n"
"  here: `contrib-checks/pr12/`): D ≤ (1 − 10^(−700,000))·b for every two-run root when b − 1 ≥ 10^8,000,000; so no nice\n"
"  two-run number there (`contrib/lumen/c12-density/`; `EXPERIMENTS.md` C12.19).\n"
"- **Beyond conjecture 12, bounded runs** (contributed by Lumen, pull request 14, checked twice here: `contrib-checks/pr14/`):\n"
"  for each k, roots of length ⌈b/5⌉ covered up to an ε fraction by k constant runs have D ≤ (1 − δ)·b for b ≥ B\n"
"  (not computed); so a nice number has more than k runs in every large base (`contrib/lumen/bounded-runs/`;\n"
"  `EXPERIMENTS.md` C12.20).\n"
"- **Beyond conjecture 12, run growth** (contributed by Lumen, pull request 16, checked twice here: `contrib-checks/pr16/`):\n"
"  a nice number with k maximal constant runs has b − 1 < 10^(10^(30(k+1)³)) (`contrib/lumen/run-growth/`;\n"
"  `EXPERIMENTS.md` C12.21).\n")
s=s[:k]+new+s[k:]
s=s.replace("lies between about 1.6·10⁷, where the exact computation in progress will end, and 10^(10⁹), the contributed bound),",
            "lies between about 1.6·10⁷, where the exact computation in progress will end, and 10^8,000,000, the contributed bound),",1)
a="- **(i) Conjecture 10.** Odd bases, and even bases with b ≡ 1 mod 5. Intervals of digit values other than [0, b/2).\n  Anything below k = 36369.\n"
assert s.count(a)==1
s=s.replace(a,a+"- **(j) Conjecture 12, the lower threshold in Lean.** A Lean formalisation of C12.19 (b − 1 ≥ 10^8,000,000,\n  `contrib/lumen/c12-density/`). The formalisation in progress here (section 1) keeps its target 10^(10⁹) + 1, the\n  proof of pull request 4.\n"
"- **(k) Explicit constants for the bounded-runs theorem** (C12.20, `contrib/lumen/bounded-runs/`): ε, δ and B as\n  functions of k.\n"
"- **(l) A smaller constant in the run-growth bound** (C12.21, `contrib/lumen/run-growth/`): both referees found slack in\n  the constant 30; about 20(k+1)³ suffices (`contrib-checks/pr16/`).\n")
s=re.sub(r"^Updated 2026-12-14 \d\d:\d\d UTC\.","Updated 2026-12-14 23:38 UTC.",s,count=1,flags=re.M)
open(P+f,"w",encoding="utf-8").write(s)

# publish.py
f="PUBLIC/publish.py"
rep(f,'"C6R.1", "F12B.0",','"C6R.1", "F12B.0", "C12.19", "C12.20", "C12.21",')
print("ok")
