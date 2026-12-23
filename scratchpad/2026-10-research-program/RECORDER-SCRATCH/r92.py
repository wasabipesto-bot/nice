import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-23"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True, mech=False):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n, "mech": mech})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
C23 = f"""## C2.3 The pinned conjecture 2 against the conditional existence theorem: false if H1, H2, H3 hold (ours; written; refereed once, repairs applied; conditional) ({DAY} 15:11, referee 15:17, repairs 15:25 UTC; `W2/C24-ASSESSMENT.md`, `W2/c24/`, `W2/REFEREE-C24.md`, `W2/c24-ref/`)

- **The pinned statements:** the quoted Lean statements of conjectures 2 and 4 agree by `diff` with the outside repository's
  file in two clones (heads `2c578d2` and `7eb2feab`). Conjecture 2: one fixed program on a logarithmic-cost RAM, for every
  b ≥ 2 (admissible or not), writes the sorted list of nice numbers within b^((1/2−ε)L + g(b)), g = o(L), one ε; the bound
  has no output term. Conjecture 4: the bound C·b^k·(1 + M^(2−δ) + Z) contains the output size Z.
- **Lemma 1:** a run's cost is at least the number of outputs. **Lemma 3:** for admissible b the interval I_b has exactly
  L-digit roots and |A_b| ≥ b^(L−2) for admissible b ≥ 128; verified by two programs for every admissible b from 6 to 400.
- **Corollary 2:** under H1, H2, H3 (EX.3) the pinned conjecture 2 is false: along admissible prime powers
  ln Z_b/(L·ln b) → 1, while conjecture 2 forces at most 1/2 − ε. **Corollary 2′** (the referee's upgrade, proved): H1
  restricted to any infinite set of admissible prime powers suffices, with H2 and H3.
- **Nothing unconditional follows:** the routes in the record give no lower bound on the number of nice numbers in large
  bases, not even one.
- **The three readings** (with their quantifier prefixes, as repaired): the literal one is false under H1–H3; the
  output-sensitive reading with slack b^(o(L)) on the output is met by exhaustive search after an admissibility test at
  large admissible prime powers (Proposition 5); the reading with slack b^(O(1)) on the output is there equivalent to
  listing in b^(O(1)) operations per nice number, ε playing no role (Proposition 6), which needs a saving of at least
  e^((0.478+o(1))b) over exhaustive search.
- **Reopening conditions R1 to R6 of C2.1:** none met; R4's existence clause met only conditionally on H1–H3.
- **Conjecture 4** is untouched (its bound contains the output size).
- **Checked by:** one referee: Lemmas 1, 3, Corollary 2, Propositions 5, 6 proved; Lemma 4 proved, its wording for
  DEAD-ENDS narrowed; the "Scale" paragraph and R6's parenthetical wrong as worded; five labels changed; all repairs
  applied by the author. Conditional on H1 to H3 (H3 an outside written proof, read as EX.4 says). Conjecture 2 stays open
  and parked.

"""
EX6 = f"""## EX.6 The pure quadratic lemma for cubes below half the band: proved, in astronomically large bases (ours; written; refereed once, repairs applied) ({DAY} 15:10, referee 15:23, repairs 15:27 UTC; `EX/Q-CUBES.md`, `EX/q2/`, `EX/REFEREE-Q2.md`, `EX/q2-ref/`)

- **Theorem A (band equidistribution with a weight budget):** for every prime power b ≥ 8 with b mod 5 ≠ 1 and n uniform on
  A_b (or any class mod b − 1 of I_b): with arbitrary factors at the low and top positions, Fourier-weighted factors on a
  cube band and a square band and trivial factors elsewhere, the average equals the product of the band means times the
  low-top average, up to b^(−ΔL/4 + εL/2 + o(L))·∏_band W(φ_j) + 12b^(4−ρL), Δ ≤ 1 − κ − 2ρ an explicit Weyl exponent.
- **Corollary C1 (pure Lemma Q for cubes):** for fixed ε ∈ (0, 1/8], K > 0 and b ≥ b₀(ε, K): for every S ⊆ [0, L) with
  2(Kb + 1)/ln(b/2) ≤ |S| ≤ (1/2 − 2ε)L and all unit multipliers c_i, |E_(A_b) ∏_(i∈S) e(c_i d_(L+i)(n³)²/b)| ≤ e^(−Kb).
- **Corollary C2:** arbitrary factors at the low and top positions, trivial gaps, and h heavy band factors with
  h < (Δ/2 − ε)L (for example (0.25 − ε)L at κ = ρ = 0.05, Δ = 0.5; up to ((1 − κ − 2ρ)/2 − ε)L in general).
  **Corollary C3** (as repaired): a single flat position p with |E ψ(z_p)·∏_(j≠p) φ_j| ≤ |mean ψ|·|E Π_LT| + 12b^(4−ρL) +
  b^(−εL/3) against every product whose band weight outside p is at most b^((Δ/4 − ε)L).
- **Size:** b₀ from the written chain is about 10^150 for K = 3, |S| ≤ L/4, and about 10^76 for K = 1 (the referee's
  computation). The result is for astronomically large bases; the displayed bound is vacuous (> 1) at every base where A_b
  can be enumerated. The referee therefore tested the inequalities inside the proof: steps 3–4 exactly for
  b ∈ {{4, 7, 8, 9, 13}} (16,128 to 524,880 frequencies per case, 0 violations), and 7,360 cases of Lemmas 3 and 4 against exact
  sums (max ratio .398 and .390); none refuted.
- **Relation (R):** on A_b the product of e(a·d/(b − 1)) over all digits of n² and n³ is (−1)^(ab), checked on A_b for
  b ∈ {{8, 9, 12, 13, 17, 24, 25}}. Consequence: relative single-digit decoupling is false on A_b even for a flat factor
  (discrepancy ≥ b^(−1/2)/2; measured .2001–.2021 at b = 25). This does not contradict H1 (H1 predicts both averages small).
- **Correction to EX.5 (scoped):** an ℓ¹ method does prove the pure case below half the band; what stands of EX.5's claim is a
  judgement about one scheme (ℓ¹ mass times a uniform sup bound) for arbitrary free factors.
- **Open, exactly:** (O1, as repaired) pure Lemma Q for (1/2 − τ′)L < |S| ≤ .98L; it would follow from a uniform cubic Weyl
  saving b^(−θL), θ > |S|/(2L), at moduli in (b^L, b^(2L)]; (O2) arbitrary factors at Θ(L) band positions (the core of H1).
- **Checked by:** one referee: Theorem A, C1, C2 proved as stated, no gap; C3 proved with a repair; (R) and the refutation
  proved (strengthened by the referee to a flat factor); five statements relabelled as judgements; all repairs applied.

"""
EX7 = f"""## EX.7 Routes to existence that avoid or weaken H1 (ours; written; refereed once; four claims withdrawn or corrected, repairs applied) ({DAY} 15:14, referee 15:24, repairs 15:29 UTC; `EX/Q-ROUTES.md`, `EX/q4/`, `EX/REFEREE-Q4.md`, `EX/q4-ref/`)

- **The chain that stands** (the report's §0; H2, H3 as quoted in `EX/CONDITIONAL.md`): (1) H1 with K > 2.3322 and the
  outside paper's §17 (3)–(6) imply pointwise T (Proposition T2); (2) pointwise T implies integrated T; (3) integrated T + H2
  + H3 imply nice numbers at the model rate (Proposition T1); (4) H1 (K > 2.3322) + H2 + H3 imply the same (Proposition K);
  (5) pointwise T implies Q_full (Proposition T3); (6) H1 with K > 2.055 implies Q_full (T3′); (7) Lemma Q_D with K > 2.055
  implies Q_full (T3″); (8) "Lemma Q ⇒ Q_full" withdrawn; (9) Q_full implies nothing shown; (10) S(ε), ε > m/(2L) + η, + H2
  + H3 imply existence without H1 (Proposition S); (11) the L² form R5 implies integrated T; (12) pointwise T with
  κ > 0.3716 implies R5; (13) (E): no implication proved.
- **Route T:** a bound on the comparison error of the full middle product, which depends only on the middle histogram (the
  characteristic function), at relative precision e^(−κL), κ > κ_T = 0.08958, for typical D; implied by H1, converse not
  proved, not claimed weakest.
- **Proposition K** (found by the referee, proof written by the author, constants recomputed by both): counting the sets D
  by C(b, L) instead of 2^b lowers the threshold of the conditional theorem EX.3 from K > 2.525 to K > 1 + H(1/5) + 1.2·ln 2
  = 2.3322.
- **Proposition S:** an H1-free route on a named exponent hypothesis S(ε) (a single-character comparison for the core
  integer with saving N^(−ε)); the ingredients available give no more than e^(−100b) per character.
- **Q_full and Lemma Q_D:** Q_full = one unit c, the mask 1_D at every middle position, relative saving e^(−(1+δ′)L). Lemma
  Q_D = Lemma Q with the factor 1_E(d)·e(c_i d²/b) allowed at each i ∈ S; it implies Q_full. Whether Lemma Q implies Lemma
  Q_D is open. Q_full is not shown sufficient for anything.
- **Withdrawn or corrected after the referee:** "Lemma Q ⇒ Q_full" (the mask cannot be expanded away); "(E) proved to
  suffice" (a sketch, no proof); the first version of R5 (threshold, collision mass, the "only if"); "exactly 2L − 2r"
  output positions fixed (a weaker window statement is proved: positions outside both windows number 2L − 2r − 2, up to
  carries).
- **Judgements** (labelled so): the ranking of the routes; Q_full as the first lemma; that the methods examined do not give
  Q_full.
- **Checked by:** one referee (Lemma 1, T1, T2, T3, Proposition S, Lemmas 2 to 4 hold; 14 labels changed); the author
  disputed none and applied all.

"""
t = get(E); a = t.index("## S23.1 ")
files[E] = t[:a] + EX7 + EX6 + C23 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "EX.7, EX.6, C2.3 added above S23.1 (text in the file)", "times": 1, "mech": False})

# ---------- OPEN P13 ----------
O = "PUBLIC/OPEN.md"
rep(O, "and any fixed K > 1 + 2.2·ln 2 ≈ 2.53 suffices (K = 3 in the text).",
       "and any fixed K > 2.3322 suffices (EX.7, Proposition K; `EX/CONDITIONAL.md` states K > 1 + 2.2·ln 2 ≈ 2.53 and uses K = 3).")
rep(O, "the pure case (all other factors equal to 1) with few flat positions is a separate matter, under check.",
       "the pure case (all other factors equal to 1) below half the band is proved by an ℓ¹ method (EX.6).")
SUB = ("  - *Proved toward it (EX.6; written, refereed once):* pure Lemma Q for cubes, |E_(A_b) ∏_(i∈S) e(c_i d_(L+i)(n³)²/b)| ≤ e^(−Kb)\n"
       "    for every S ⊆ [0, L) with 2(Kb + 1)/ln(b/2) ≤ |S| ≤ (1/2 − 2ε)L and all units c_i, for b ≥ b₀(ε, K); also with arbitrary\n"
       "    factors at the lowest and top positions, trivial gaps and fewer than (Δ/2 − ε)L heavy band factors. b₀ is astronomically\n"
       "    large (about 10^150 for K = 3, |S| ≤ L/4, from the written chain).\n"
       "  - *Open, exactly:* (O1) pure Lemma Q for (1/2 − τ′)L < |S| ≤ .98L (a uniform cubic Weyl saving b^(−θL), θ > |S|/(2L), at\n"
       "    moduli in (b^L, b^(2L)] would give it); (O2) arbitrary factors at Θ(L) band positions, or any factors at the gaps (the\n"
       "    core of H1).\n"
       "  - *Relative single-digit decoupling is false on A_b,* even for a flat factor (discrepancy ≥ b^(−1/2)/2; EX.6): a proof of\n"
       "    H1 has to give absolute bounds.\n"
       "  - *Intermediate targets (EX.7; written, refereed once):* Route T, a bound at relative precision e^(−κL), κ > 0.0896, on the\n"
       "    comparison error of the full middle product (a function of the middle histogram), and Lemma Q_D (Lemma Q with a mask\n"
       "    1_E at each i ∈ S). Chain: H1 (K > 2.3322) + §17 ⇒ pointwise T ⇒ integrated T; integrated T + H2 + H3 ⇒ existence at the\n"
       "    model rate; pointwise T ⇒ Q_full; Lemma Q_D (K > 2.055) ⇒ Q_full; Q_full ⇒ nothing shown; S(ε) + H2 + H3 ⇒ existence\n"
       "    without H1.\n")
rep(O, "retains a Gowers cube of dimension ≥ 3. Files: `EX/`, `ADVISOR/2026-12-23-exist.md`.\n",
       "retains a Gowers cube of dimension ≥ 3. Files: `EX/`, `ADVISOR/2026-12-23-exist.md`.\n" + SUB)
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- README ----------
RD = "PUBLIC/README.md"
rep(RD, "numbers exceeds b^((1/2−ε)L) once b is above about 2 × 10⁴, so the literal statement cannot hold there.\n",
        "numbers exceeds b^((1/2−ε)L) once b is above about 2 × 10⁴, so the literal statement cannot hold there.\n"
        "- **Against the conditional existence theorem:** **C2.3 (ours; written, refereed once; conditional):** if H1, H2 and H3 of the conditional existence theorem hold (H1 even only on an infinite set of admissible prime powers), the pinned conjecture 2 is false, because the count of nice numbers then exceeds its cost bound. Nothing unconditional follows: the routes in the record give no lower bound on the number of nice numbers in large bases, not even one ([`W2/C24-ASSESSMENT.md`](W2/C24-ASSESSMENT.md)).\n")
rep(RD, "to one open analytic statement, Lemma F′ ([`OPEN.md`](OPEN.md) P13, `EX/`); nothing is proved about existence)",
        "to one open analytic statement, Lemma F′ ([`OPEN.md`](OPEN.md) P13, `EX/`), whose pure quadratic case for cubes below half the band is proved, in astronomically large bases (EX.6); nothing is proved about existence)")

# ---------- DEAD-ENDS ----------
D = "PUBLIC/DEAD-ENDS.md"
C24P = ("- [P/J] **The outside proof of conjecture 3 as a listing tool (C2.3).** Its estimates are averages over A_b with errors\n"
        "  |A_b|·e^(−Db) or |A_b|^(1−δ), far above 1, and nothing in them gives an estimate on sets of size e^(O(b)), where emptiness\n"
        "  would have to be certified; its comparisons hold uniformly over all bounded tests, and such a bound never proves a\n"
        "  non-empty set free of an event E when E contains a configuration at least as likely under the comparison's model as one\n"
        "  actually attained (automatic for a uniform model) (Lemma 4 of `W2/C24-ASSESSMENT.md`). Its one upper bound on nice\n"
        "  numbers, |A_b|·e^(−0.478b), is e^(0.522b) above the model. None of the reopening conditions R1–R6 of C2.1 is met (R4 only\n"
        "  conditionally on H1).\n\n")
rep(D, "## 2. Building a nice or nearly nice root instead of searching", C24P + "## 2. Building a nice or nearly nice root instead of searching", log=False)
LOG.append({"file": D, "line": 0, "old": "(end of §1)", "new": "C2.3 listing-tool paragraph added", "times": 1, "mech": False})
rep(D, "the condition fails by\n  a constant in the exponent, not by a log. The pure case (all other factors equal to 1) with few flat positions is a separate\n  matter, under check (EX.5).",
       "the condition fails by\n  a constant in the exponent, not by a log. The pure case (all other factors equal to 1) below half the band is proved by an\n  ℓ¹ method (EX.6); what stands is a judgement about the scheme ℓ¹ mass times a uniform sup bound (EX.5, EX.6).")
QR = ("- [P] **Relative single-digit decoupling** (\"for every product test T over the other positions and every flat ψ,\n"
      "  |E[ψ(z_p)T] − mean ψ·E T| ≤ e^(−K′b)\", which would give H1 by telescoping) is false on A_b: on A_b the product of\n"
      "  e(d/(b − 1)) over all digits of n² and n³ is constant, so with ψ(z) = e(cz²/b + z/(b − 1)) (flat) and T the product of\n"
      "  e(d_j/(b − 1)) over the other digits, the discrepancy is ≥ b^(−1/2)/2 (measured .2001–.2021 at b = 25). Not a\n"
      "  contradiction with H1; a proof of H1 must give absolute bounds (EX.6).\n"
      "- [P/J] **Long end windows (E), route R2 of EX.7.** The available routes give no more than a sketch: existence this way would\n"
      "  need the end comparison at windows of almost L/2 with error e^(−(1+δ)b), a singleton comparison on a core of C₁b/ln b\n"
      "  digits, and the permutation lemma for alphabets of size o(b), none of which is available; the outside companion's\n"
      "  second-moment method stops at windows of L/6 (nearest earlier item: P14).\n"
      "- [P/J] **Ryser inclusion–exclusion over sub-alphabets, route R4 of EX.7.** Sufficient in principle, but one structured\n"
      "  mask of size m/2 already has relative weight (e/2)^m, and the precision needed is e^(−1.28m) against Route T's e^(−0.09L)\n"
      "  (nearest earlier item: the inclusion–exclusion budget e^(1.2785L) of AG.3).\n"
      "- [P] **The L² form over the torus, route R5 of EX.7.** It implies integrated Route T, but asks for a count of pairs of\n"
      "  roots with equal middle histograms at relative precision e^(−0.743L), more than Route T itself (nearest earlier item:\n"
      "  the torus budget e^(0.0896L) of AG.3).\n\n")
rep(D, "## 4. Conjecture 10: routes left behind on the way to the proof", QR + "## 4. Conjecture 10: routes left behind on the way to the proof", log=False)
LOG.append({"file": D, "line": 0, "old": "(end of §3b)", "new": "decoupling paragraph (EX.6) and routes R2/(E), R4, R5 (EX.7) added", "times": 1, "mech": False})

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '    ("S23/DESIGN.md", "S23/DESIGN.md"), ("S23/s1", "S23/s1"),   # new ideas for the search (not BRIEF.md)',
    '    ("S23/DESIGN.md", "S23/DESIGN.md"), ("S23/s1", "S23/s1"),   # new ideas for the search (not BRIEF.md)\n'
    '    ("W2/C24-ASSESSMENT.md", "W2/C24-ASSESSMENT.md"), ("W2/REFEREE-C24.md", "W2/REFEREE-C24.md"), ("W2/c24", "W2/c24"), ("W2/c24-ref", "W2/c24-ref"),   # not W2/BRIEF.md, not other W2 assignments\n'
    '    ("EX/Q-CUBES.md", "EX/Q-CUBES.md"), ("EX/REFEREE-Q2.md", "EX/REFEREE-Q2.md"), ("EX/q2", "EX/q2"), ("EX/q2-ref", "EX/q2-ref"),   # binaries digits, fw skipped\n'
    '    ("EX/Q-ROUTES.md", "EX/Q-ROUTES.md"), ("EX/REFEREE-Q4.md", "EX/REFEREE-Q4.md"), ("EX/q4", "EX/q4"), ("EX/q4-ref", "EX/q4-ref"),', log=False)
rep(PP, '"EX.4", "EX.5", "C1.3", "S23.1",', '"EX.4", "EX.5", "C1.3", "S23.1", "C2.3", "EX.6", "EX.7",', log=False)

# ---------- LEDGER, JOURNAL ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C2.3 (the pinned conjecture 2 is false IF H1, H2, H3 hold; H1 on an infinite set of bases suffices; nothing unconditional), EX.6 (pure Lemma Q for cubes below half the band, astronomically large bases; decoupling false on A_b), EX.7 (Route T, Lemma Q_D, threshold K > 2.3322; four claims withdrawn or corrected) recorded, each refereed once with repairs applied; P13 sub-statements added; no status changes. Subagent tokens: not given to the recorder.** |"; hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 92):** the user asked at about 15:16 UTC for more Lean formalisation steps of "
    "conjecture 12 in this window (verbatim in `DECIDED.md`); the build machine was woken at 15:17 UTC and the Lean line opened (a design of "
    "round 6 and a pilot of a certified numeric evaluator; no result yet; the package remains a Lean check of the assembly from 20 hypotheses, "
    "not a Lean proof of conjecture 12). First run of the patched `sync.sh` at 15:21 UTC (no downloaded paper on the synced tip). Recorded: C2.3 "
    "(conjecture 2 false if H1–H3 hold; nothing unconditional), EX.6 (pure Lemma Q for cubes below half the band), EX.7 (routes around H1; "
    "threshold K > 2.3322), each refereed once with repairs applied. Not recorded (referees or repairs unfinished): `EX/Q-SQUARES.md`, "
    "`W2/P1-COMPOSITE.md`, `W2/P14-COVERAGE.md`.\n\n") + t[j+1:]

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r92_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
