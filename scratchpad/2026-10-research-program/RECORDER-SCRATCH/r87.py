import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-22"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:80], c); files[p] = t.replace(old, new)
def section(p, head):
    t = get(p); i = t.index(head); j = min([x for x in (t.find("\n### ", i + 5), t.find("\n## ", i + 5), t.find("\nLog (newest first):", i + 5)) if x > 0] + [len(t)])
    return t, i, j

TRUSTW = ("- **Trust:** proposed by an outside model in a consultation (AG.2), read once by the liaison, then re-derived and "
          "checked by one AI referee with its own code; not in Lean; not read by a person.")
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
MB1 = f"""## MB.1 The moment barrier: label-symmetric statistics of degree < D can certify an upper bound on the pandigital mass only down to e^(−0.85b), and cap it from above by 2/(b + 2) and e^(−0.312b) (ours; written, checked once; not in Lean) ({DAY} 07:14–07:27 UTC; `MB/PROOF.md` (being corrected by its author per the check), `MB/CHECK.md`, `MB/check/`; the question from `AGENDA/round2/LINE2-RESULT.md`)

- **Setting:** words of b digits over b labels under the uniform model (b^b words). M(b, D) is the largest mass a law can put
  on the pandigital profile (every label once) while agreeing with the uniform model on every label-symmetric polynomial of
  degree < D in the digit counts; D* = 2⌊(b − 1)/5⌋ is the degree of the conjectures repository's constraint on existence
  proofs ("H4", 2026-11-30, whose face there is the lower one: mass 0 is possible).
- **Proved (the checker's verdicts):** (1) M(b, D) ≤ 2/(b + 2) for every D ≥ 5 (b ≥ 2), "PROVED AS STATED"; (2) M(b, D) ≥ e^(−0.85b)
  for every b ≥ 8 and D ≤ D*, hence at least b!/b^b times e^(0.15b)/(e√b), "PROVED AS STATED"; (3) the shape only in the
  checker's narrower form: (D/b)^(c₂D) ≤ M(b, D) ≤ (D/b)^(c₁D) for 5 ≤ D ≤ b/4 and b ≥ b₀, with absolute c₁, c₂ > 0 (b₀ not
  computed); as worded it is false for D = 3, 4; (4) M(b, 2k + 1) ≤ 1/‖G_k‖², about e^(−0.312b + O(ln b)) at D = D*, "PROVED
  AS STATED"; (5) M(b, 3) = (b − 1)/b, "PROVED AS STATED"; (6) the word-level equivalence (matching every label-symmetric
  statistic of degree < D is the same as matching the law of the equality pattern on D − 1 positions), "PROVED AS STATED".
- **Refuted:** the conjecture of `AGENDA/round2/LINE2-RESULT.md` §4 (a lower bound e^(−γD) with γ independent of b) is false
  for every b ≥ 16 by (1).
- **What it means:** statistics of the class used in the conjectures repository's constraint on existence proofs cannot
  certify an upper bound on the pandigital mass within e^(0.15b) of the model either, but they do cap it exponentially; this
  holds in the idealised label-symmetric model only (no nonzero leading digits, no digit-sum class, no split into two words,
  and the proved coarse block laws not added).
- **Trust:** question by the liaison, proof by one AI prover, checked by one independent AI checker with its own exact LP (50
  values, none violated); a prior-work search found none (nearest: Peled, Yadin, Yehudayoff 2011, on two labels); not in
  Lean; not read by a person.

"""
W1 = f"""## W.1 Exact joint histograms of up to √b digit tests in the upper positions, asymptotically (collinearity lemma and counting theorem; proposed in a consultation, checked once) ({DAY} 06:43 UTC; `WALL/THEOREM-1.md`, `WALL/t1/`; source `ADVISOR/2026-12-22-wall.astra63-1.txt`)

- **Collinearity lemma (referee: proved as stated):** on a block of T integers where a function is within E of an affine G
  with T·E < 1, the lattice points between G and G + E lie on one line, and every floor of the function is read off exactly
  from that line.
- **Counting theorem, in the referee's narrower form:** for fixed α ∈ (0, 1], every k ≤ ⌊√b⌋ tests at square positions ≥ αL
  and cube positions ≥ (1 + α)L, and every interval J of roots, the exact joint histogram costs
  (1 + |J|·H^(−α/3))·H^(ε(b)) bit operations, H = b^L, with ε(b) → 0 only as b grows (O(1/log b) or O(log b/√b) by the
  counting variant); nothing at reachable bases (at b = 64 the bound says nothing).
- **Weakest step:** the lattice-point count in growing dimension, cited (Barvinok's decomposition) and not checked against a
  published dimension-explicit bound.
- **Tests:** an exact counter for two to four tests against brute force, 48 of 48 histograms equal (bases 25 to 40); the
  uncorrected tangent fails in most runs.
- **What it does not give:** it prunes nothing in the search and settles no conjecture; it is a partial result on (H) of
  C2.1 (at most √b tests, positions above αL and (1 + α)L), beyond C2.2's fixed number of tests.
{TRUSTW}

"""
W3 = f"""## W.3 A cap 0.76 on the distinct digits of roots on few arithmetic and quadratic lanes (Theorems 7 and 8; proposed in a consultation, checked once, narrower) ({DAY} 06:41 UTC; `WALL/THEOREMS-7-8.md`, `WALL/nogo/`; source `ADVISOR/2026-12-22-wall.astra63-3.txt`)

- **Theorem 7 (prime b − 1 = p):** a word of p + 1 letters split, up to o(p) positions, into at most C arithmetic lanes holding
  (1 − θ)p positions and at most C quadratic lanes holding θp has at most (1 − θ(1 − θ))p + o(p) distinct letters; 0.76 at
  θ = 3/5.
- **Theorem 8:** for b = 2^K, K odd → ∞, and n = U(b)/p ∈ I_b with U = (1 − 2X^d + X^s) + pH + p²T (and the variant 1 − X^s),
  H and T with a boundedly many monomials of size b^(O(1)): D(n) ≤ (0.76 + o(1))·b.
- **Narrower than the source:** the source's Lemma 2 (composite p) was wrong as written and was repaired by the referee; the
  broad wording ("genuinely quadratic" read as a nonzero coefficient) is false for composite b − 1 (a word-level
  counterexample with all p letters distinct is in the report).
- **What it says:** the cap is derived (0.76 = 1 − θ(1 − θ)); the measured plateau 0.753 of sparse rational roots (C6M.1) lies
  below it and is not explained by it. Block-reset roots (C6A, C6B) are outside the hypothesis (unboundedly many corrections).
{TRUSTW}

"""
W2 = f"""## W.2 No long progressions of roots with affine cube digits, and #P-hardness of the per-block product sums (Theorems 3 and 4; proposed in a consultation, checked once) ({DAY} 06:39 UTC; `WALL/THEOREM-3.md`, `WALL/nogo/`; source `ADVISOR/2026-12-22-wall.astra63-2.txt`)

- **Theorem 3 (referee: proved as stated, with a sharper constant):** if n_v = a + tv (0 ≤ v < R), a ≥ b^p/3, and every cube digit
  at a position j ≥ p is an affine digit sequence in v (each position with its own form), then R ≤ 4K² + K with K = 4^N,
  N = ℓ(n³) − p. For roots with p ≤ L − 1 this is 2^(O(b)) = H^(o(1)), so covering I_b needs H^(1−o(1)) progressions and the
  block route cannot reach the cube's digits between αL and L − 1. Vacuous at every computable base (it bites only for
  log₂ b > 4(3 − α)).
- **Theorem 4 (checked by reading only):** the per-block product-weighted digit sum S = Σ_u ∏_j h_j(d_j(Cu)) is #P-complete.
  Theorems 5 and 6 (the conditional lower bound and the realisation on square slopes) were not checked.
{TRUSTW}

"""
AG2 = f"""## AG.2 Research agenda, round 2: one consultation on the obstruction behind conjectures 1 to 4 (a plan and judgments, not results) ({DAY} 06:27 UTC; `AGENDA/ROUND2-2026-12-22.md`, `ADVISOR/2026-12-22-wall.md` with its prompt, replies, answers and tests)

- **The consultation:** three turns with the outside advisor, $2.457. Verdict: nothing on the obstruction is worth a research
  line of our own agents. What it produced was checked and recorded as W.1, W.2 and W.3.
- **Line 2 (ours):** the moment barrier for upper bounds from symmetric statistics: the exact LP of `AGENDA/round2/` and then
  MB.1, which refutes the conjecture of `LINE2-RESULT.md` §4.
- **Posed onward to the contributor** (`PUBLIC/OPEN.md`): P10 (the remainder of W.1), P11 (the 0.90 ceiling of the
  two-breakpoint reset skeleton, or a cap below 1 for short-lane reset geometries), P12 (the open part of MB.1).
- **Line A of the 12-21 agenda is closed** (C6B.1, C6B.2; its bar 0.97 not met).
- **Trust:** one liaison; the advisor's claims count only as checked in W.1–W.3.

"""
rep(E, HDR, HDR + MB1 + W1 + W3 + W2 + AG2)

# ---------------- DEAD-ENDS
DE = "PUBLIC/DEAD-ENDS.md"
t = get(DE); a = t.index("| **The Subset Sum alias-checksum method**"); b_ = t.index("\n", a) + 1
rows1 = ("| **Affine coverage of the cube's middle digits by long progressions of roots** (an outside model's no-go, 2026-12-22) | [P] "
         "No progression of more than 2^(O(b)) roots has all cube digits above position p ≤ L − 1 as affine digit sequences, even with "
         "a different affine form per position (Theorem 3, checked once); vacuous at every computable base. The per-block "
         "product-weighted digit sum is #P-complete (Theorem 4, checked by reading). So exact counts of nice numbers by blocks of "
         "affine digits are closed. | W.2 |\n"
         "| **Exact joint counts of up to √b digit tests in the upper positions** | [P] Possible, in (1 + |J|·H^(−α/3))·H^(ε(b)), "
         "ε(b) → 0 only as b grows (checked once); it prunes nothing: a block of roots is never wholly excluded by √b tests, and "
         "it gives nothing at reachable bases. | W.1 |\n"
         "| **Upper bounds on the number of nice numbers from low-degree symmetric statistics** (the class of the conjectures "
         "repository's constraint on existence proofs) | [P] In the idealised label-symmetric model, such statistics cap the "
         "pandigital mass exponentially (≤ 2/(b + 2) from degree 5, about e^(−0.312b) at the full degree) but can certify nothing "
         "below e^(−0.85b), e^(0.15b) above the model's mass; the real constraints (leading digits, digit sum, two words) and the "
         "proved block laws are not included. | MB.1 |\n")
files[DE] = t[:b_] + rows1 + t[b_:]
t = get(DE); a = t.index("| **How much must be controlled**"); b_ = t.index("\n", a) + 1
files[DE] = t[:b_] + ("| **Sparse rational roots on few lanes** (bounded skeletons, an outside model's cap, 2026-12-22) | [P] A root whose "
                      "square lies on O(1) arithmetic lanes and whose cube lies on O(1) quadratic lanes has at most 0.76b + o(b) distinct "
                      "digits: Theorem 7 for prime b − 1, Theorem 8 for the skeleton 1 − 2X^d + X^s with boundedly many corrections, odd K "
                      "(checked once, narrower: false as broadly worded for composite b − 1). The measured plateau 0.753 lies below the "
                      "cap and is not explained by it; block-reset roots (many short lanes) are outside it and reach 9/10 (C6B.1). | W.3 |\n") + t[b_:]

# ---------------- READMEs
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"; O = "PUBLIC/OPEN.md"
LMB = ("**What symmetric statistics can give (MB.1, ours; written, checked once; not in Lean):** in the idealised label-symmetric "
       "model, a law matching the uniform model on every label-symmetric statistic of degree < D puts at most 2/(b + 2) on the "
       "pandigital words for D ≥ 5 and at most about e^(−0.312b) at D = 2⌊(b − 1)/5⌋, but can put e^(−0.85b) there for every "
       "b ≥ 8 (e^(0.15b) above the model): such statistics cap the count exponentially but cannot certify it near the model")
LW1 = ("**Exact counts of up to √b tests (W.1; an outside model's theorem, checked once; not in Lean):** for k ≤ √b digit tests "
       "at square positions ≥ αL and cube positions ≥ (1 + α)L, the exact joint histogram over an interval J of roots in "
       "(1 + |J|·H^(−α/3))·H^(ε(b)) bit operations, ε(b) → 0 only as b grows; nothing at reachable bases; it prunes nothing")
LW3 = ("**A cap for few lanes (W.3; an outside model's theorems, checked once, narrower; not in Lean):** a root whose square lies on "
       "O(1) arithmetic lanes and whose cube on O(1) quadratic lanes has at most 0.76b + o(b) distinct digits (b − 1 prime; and the "
       "skeleton 1 − 2X^d + X^s with boundedly many corrections, odd K); block-reset roots are outside it")
for p in (P, D):
    t = get(p); a = t.index("- **An upper bound on the count (TB.1, TB.2):**"); b_ = t.index("\n", a) + 1
    files[p] = t[:b_] + "- " + LMB + ".\n" + t[b_:]
t, i, j = section(P, "### Conjecture 2:"); s = t[i:j]; a = s.index("- **Read:**"); s = s[:a] + "- " + LW1 + ".\n" + s[a:]; files[P] = t[:i] + s + t[j:]
t, i, j = section(D, "### Conjecture 2:"); s = t[i:j]; a = s.index("- **Angles tried:**"); s = s[:a] + "  - " + LW1 + "\n" + s[a:]; files[D] = t[:i] + s + t[j:]
for p in (P, D):
    t = get(p); a = t.index("- **Designed roots (C6B.1, ours;"); b_ = t.index("\n", a) + 1
    files[p] = t[:b_] + "- " + LW3 + ".\n" + t[b_:]
# Reproducing
rep(P, "- **Lean:** twenty-seven packages (`LEAN7/pkg`,", "- **Lean:** twenty-eight packages (`LEAN7/pkg`,")
rep(P, "`F12/conj12p`, `F12B/conj12b`, `F12C/conj12c`);", "`F12/conj12p`, `F12B/conj12b`, `F12C/conj12c`, `F12S/conj12s`);")
rep(P, "`F6FULL/conj6full`: their `build.sh`)", "`F6FULL/conj6full`: their `build.sh`; `F12S/conj12s`: its `build-all.sh` on resolved packages listed in `leanpath.txt`, then `CheckAll.lean`; it derives conjecture 12 from 20 named hypotheses and is not a Lean proof of conjecture 12)")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **AG.2, W.1–W.3, MB.1 recorded**: the round-2 consultation (nothing worth a line of our own); exact counts of up to √b tests (asymptotic), the affine-coverage no-go and #P-hardness, the 0.76 cap for few lanes (each checked once); the moment barrier for symmetric statistics (ours, checked once; refutes the conjecture of LINE2 §4).\n")

# ---------------- FOR-DAN
rep(F, "## Conjecture 2: what the statement can mean\n",
    "## What low-degree symmetric statistics can say about the number of nice numbers (MB.1)\n\n"
    "In the idealised model of b uniform digits over b labels, let M(b, D) be the largest mass a law can put on the words in which "
    "every label occurs once, among the laws that agree with the uniform model on every label-symmetric polynomial of degree < D "
    "in the digit counts. Proved in writing and checked once (not in Lean; `MB/`): M(b, D) ≤ 2/(b + 2) for every D ≥ 5; "
    "M(b, D) ≥ e^(−0.85b) for every b ≥ 8 and D ≤ 2⌊(b − 1)/5⌋; M(b, 2k + 1) ≤ 1/‖G_k‖², about e^(−0.312b) at D = 2⌊(b − 1)/5⌋; "
    "M(b, 3) = (b − 1)/b. So statistics of this class cap the pandigital mass exponentially but cannot certify it within e^(0.15b) of "
    "the model. The real constraints (nonzero leading digits, the digit-sum class, two words) are not included.\n\n"
    "## Conjecture 2: what the statement can mean\n")
rep(F, "C4.1, F12S.14, CMP.1, TB.1, AG.1, C6B.1, C6B.2, TB.2, C12.86, C4.2,", "C4.1, F12S.14, CMP.1, TB.1, AG.1, C6B.1, C6B.2, TB.2, C12.86, C4.2, AG.2, W.1, W.2, W.3, MB.1,")

# ---------------- OPEN.md
rep(O, "Contributions on items 2(x)–(x5) are checked after those on P1–P9.", "Contributions on items 2(x)–(x5) are checked after those on P1–P12.")
rep(O, "from `C6B/`. Claim one", "from `C6B/`, P10 to P12 on 2026-12-22 from round 2 of the agenda (`AGENDA/ROUND2-2026-12-22.md`). Claim one")
rep(O, "- **(P9) Designed roots, even exponents.** The same two statements for even k (not treated in `C6B/`), or a reason they fail.\n",
    "- **(P9) Designed roots, even exponents.** The same two statements for even k (not treated in `C6B/`), or a reason they fail.\n"
    "- **(P10) The remainder of W.1.** An exact per-word counter for two affine forms in 2^(O(k))·poly(log H) per block (exact counts\n"
    "  of one prescribed word on Θ(b) upper-middle positions), or a reduction showing that it encodes the product sum of W.2\n"
    "  (`WALL/THEOREM-1.md`, `WALL/THEOREM-3.md`).\n"
    "- **(P11) Designed roots, the ceiling.** The ceiling 0.90 of the two-breakpoint reset skeleton as a theorem (the weak step of\n"
    "  `AGENDA/LINE-A-STEP1.md` §2.3), or a cap below 1 for every reset geometry whose lanes have length ≤ p^(1/2−ε). Known for\n"
    "  macroscopic lanes: W.3.\n"
    "- **(P12) The moment barrier, its open part.** The true exponent of M(b, 2⌊(b−1)/5⌋) between 0.312 and 0.85 (MB.1); whether\n"
    "  M(b, 4) stays above a constant; the same problem with the real constraints (nonzero leading digits, the digit-sum class,\n"
    "  two words) and with the proved coarse block laws added; Lean for MB.1 (`MB/`).\n")
rep(O, "C2.2 gives exact joint counts for a fixed number k of tests (δ ≤ 2^(−k)), and at base 64 nothing is saved\n    from 7 tests on.",
    "C2.2 gives exact joint counts for a fixed number k of tests (δ ≤ 2^(−k)), and at base 64 nothing is saved\n    from 7 tests on; W.1 gives them for up to √b tests in the upper positions, asymptotically (nothing at reachable bases).")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[12] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------------- LINE2 head note
L2 = "AGENDA/round2/LINE2-RESULT.md"
rep(L2, "# Line 2 of round 2: the moment LP for pandigital mass (first experiment)\n",
    "# Line 2 of round 2: the moment LP for pandigital mass (first experiment)\n\n"
    f"*Note ({DAY}): §4 and the last bullet of §3 are refuted for D ≥ 5 by MB.1 (`MB/CHECK.md`: M(b, D) ≤ 2/(b + 2)); the data of §2 stand.*\n")

# ---------------- publish.py
PP = "PUBLIC/publish.py"
rep(PP, '    ("TOOLS/CMP", "TOOLS/CMP"),',
    '    ("TOOLS/CMP", "TOOLS/CMP"),\n'
    '    ("WALL", "WALL"),   # the three referee reports with t1/ and nogo/\n'
    '    ("AGENDA/ROUND2-2026-12-22.md", "AGENDA/ROUND2-2026-12-22.md"), ("AGENDA/round2", "AGENDA/round2"),\n'
    '    ("ADVISOR/2026-12-22-wall-tests", "ADVISOR/2026-12-22-wall-tests"),')
rep(PP, '    "2026-12-14-c12smooth2.astra63-2.sent.txt", "2026-12-14-c12smooth2.astra63-3.txt",',
    '    "2026-12-14-c12smooth2.astra63-2.sent.txt", "2026-12-14-c12smooth2.astra63-3.txt",\n'
    '    "2026-12-22-wall.md", "2026-12-22-wall.prompt.txt", "2026-12-22-wall.reply2.txt", "2026-12-22-wall.reply3.txt",\n'
    '    "2026-12-22-wall.astra63-1.txt", "2026-12-22-wall.astra63-2.txt", "2026-12-22-wall.astra63-2.sent.txt",\n'
    '    "2026-12-22-wall.astra63-3.txt",')
rep(PP, '"TB.1", "AG.1", "C6B.1", "C6B.2", "TB.2",', '"TB.1", "AG.1", "C6B.1", "C6B.2", "TB.2", "AG.2", "W.1", "W.2", "W.3", "MB.1",')

Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: line A of the agenda closed (C6B.1, C6B.2; bar 0.97 not met); agenda round 2 done (AG.2: one consultation, nothing worth a line of our own; W.1–W.3 checked once each); MB.1 recorded (the moment barrier, ours, checked once); P10–P12 posed.** |"; hit += 1
assert hit == 1
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("\n## ") + 1; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** the sweep's corrections to `RESULTS.md` published as `da37114`; the round-2 "
    "consultation (AG.2: three turns, $2.457; nothing worth a line of our own); W.1–W.3 (the advisor's theorems as checked by one "
    "referee each, in their narrower forms); MB.1 (the moment barrier, ours, checked once), which refutes the conjecture of "
    "`AGENDA/round2/LINE2-RESULT.md` §4; a sentence of the director's to the user that rested on that conjecture was corrected the "
    "same hour. P10–P12 posed. `F12S/conj12s/` added to the README's reproducing list (not a Lean proof of conjecture 12).\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
