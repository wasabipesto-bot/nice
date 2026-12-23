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
def block(p, start, end_marker):
    t = get(p); a = t.index(start); b_ = t.index(end_marker, a + 5); return a, b_, t[a:b_]

E = "EXPERIMENTS.md"
Z35 = f"""## Z3.5 Coverage on the conjecture-3 family (problem P14): the literal threshold follows from the companion's own constants; the intent needs an open end comparison (ours; written; refereed once, repairs applied; conditional on the outside paper and companion as read) ({DAY} 15:27, referee 15:37, repairs 15:43 UTC; `W2/P14-COVERAGE.md`, `W2/p14/`, `W2/REFEREE-P14.md`, `W2/p14-ref/`)

- **P14 as literally posed** (θ > 0.9492) already follows from the companion with its own constants: its construction gives
  every θ < 0.9492133 (the 0.9492 came from a coarse grid; the referee's value, confirmed).
- **T1** (proved with repair R1; conditional on the paper and companion as read; proof restricted to 0.3 ≤ λ < 1/3): for all
  sufficiently large admissible prime powers, every θ < 0.9492494874 at e^(−0.85b) and every θ < 0.9509494078 at e^(−0.867b)
  (50 digits, both readers). A gain of at most about 4·10⁻⁵: it meets the letter of the problem and not its intent, which is
  to approach the model optimum 0.9687.
- **Where the mean-value route stops (N1–N4):** the fourth moment (box norm) is forced for the end comparison (N1);
  Appendix A's diagonal B⁶/N is a true lower bound for the mean square it estimates (N2); so arguments that use only the ℓ²
  norm of the four-corner coefficients cannot pass L/6 (N3); the end comparison is false past L/2, near-trivially, because the
  ends overlap (N4).
- **The occupancy route (P1, Lemma M):** the projection step survives any non-product test confined to a block when a long
  block of Fourier-flat masks remains (P1, proved), which refutes the per-mask loss clause of the old kill criterion; the route
  needs the sparse comparison with a non-product interior test, SC(J); the outside paper's own proof of its cost bound cannot
  give it with uncentred memberships (Lemma M, a statement about that method); with centred memberships it is open.
- **T2** (proved with repair R8, conditional on EC(λ̄), the end comparison for windows of total length λ̄L, λ̄ ∈ (1/3, 1)):
  coverage with injective ends to 0.9520910 at λ̄ = 0.4, 0.9550801 at 0.5, saturating at 0.9555150 from λ̄ = 0.5418693.
- **T3 withdrawn as a theorem:** under SC(J), or EC for every λ̄ < 1, general-ends constructions should reach the model
  optimum 0.968702 (0.974755 at rate 0.867); a judgement, with five missing pieces listed in the report.
- **Checked by:** one referee (T1 with a repair; N1–N4, P1, Lemma M proved, wordings narrowed; T2 with a repair; T3 a gap);
  all repairs applied by the author.

"""
EX9 = f"""## EX.9 The five estimates that the readings of §8 and §10 called without re-deriving: each correct as written (hypothesis H3; one reader per item, by re-derivation) ({DAY} 15:39 UTC; `EX/H3-CALLED.md`, `EX/h27/`)

| item | place in the outside paper | verdict | worst ratio in the small-base sanity test |
|---|---|---|---|
| §2's real mixing estimate and its use in the transfer | lines 77–125 | correct as written | 1.046 (mean against √(l/N)) |
| §3's offset energy bound | lines 140–158, reused at line 238 | correct as written | 0.406 (energy against the intermediate bound) |
| §7's smoothing cost O(E^(−2)) | line 464, with §7.4 | correct as written for E = e^(Db), D fixed | 0.667 (probability against the majorant) |
| §4.2's use of §2 beyond its stated range | line 248 | correct; repair R4 writes the extended statement out | no test (not reachable at small b) |
| §6's equidistribution step | line 386 | correct as written | 1.0000 (complete sums; the bound is attained) |

- **Item 4:** the depth restriction in §2 serves only the conversion to integers; the continuous transfer needs only a free
  fraction ≥ ε, and §4 does its own conversion. R4 is an expository repair. H3 need not be narrowed.
- **The small-base tests** are sanity checks only; they cannot reach the asymptotic regime.
- **Standing of H3 after this reading** (the report's closing paragraph): H3 consists of four statements of the outside paper,
  §8 (1), §8 (3a), §10 (2e) and §10 (3e). For prime powers they rest on a written proof, not checked in Lean (the authors'
  Lean development covers 2^k only). Each statement, and each estimate from §§2–7 on which they depend, has now had one
  line-by-line reading here (parts of §§2–7 two or three). No error or gap was found; the repairs are of exposition only.
  No reader has looked at §§9 or 11–16, or at §17 beyond the quoted statement. H3 is a carefully read written proof, not a
  verified one.

"""
TB3 = f"""## TB.3 The tree bound for every base: the first factor exactly, and an explicit constant (ours; written; refereed once, repairs applied; not in Lean) ({DAY} 15:00–15:23, referee 15:35, repairs 15:37 UTC; `W2/P1-COMPOSITE.md`, `W2/p1c/`, `W2/REFEREE-P1C.md`, `W2/p1c-ref/`)

- **Proposition 2 (proved):** for every base b ≥ 2, T_1(b) = b − ∏_{{p^a∥b}}(p^⌊a/2⌋ + 1); b − 2 exactly for primes,
  b − p^⌊a/2⌋ − 1 for prime powers (TB.1, TB.2), smaller for every other base. Equal to direct counts for every 3 ≤ b ≤ 1450
  (the referee).
- **Theorem 5 (proved):** T_k ≤ U_k, an explicit finite valuation sum, for every b ≥ 3 and 2 ≤ k ≤ ⌊b/2⌋; U_k ≥ T_k in exact
  arithmetic at all 94 pairs the referee counted and at every pair the author counted; U_2 ≥ T_2 for every b ≤ 1450.
- **Corollary 6:** T_k ≤ 2.55·T_1(b)·∏_{{1≤i<k}}(b − 2i) for every b ≥ 7 and 2 ≤ k ≤ L; the factor 1.871 and the exponent
  −cb + 1.25 from b = 400; the number of nice numbers is at most b^L·e^(−cb + 1.55) for every b ≥ 7 (c = 0.0467523…). The range
  7 ≤ b ≤ 400 rests on an exact rational computation (maximum 8738303833/3439820800 = 2.5403… at b = 42, k = 9); the rest is
  proved.
- **The exact obstacle (§4, proved, with the referee's corrected residues):** at every composite base that is not a prime
  power some depth-1 survivors have both coefficients 2r₀ and 3r₀² non-invertible mod b and can keep all b children (b = 12,
  r₀ = 3; b = 15, r₀ = 5; b = 20, r₀ = 15); the class-wise inequality fails (35 classes at i = 1 among composite b ≤ 63; at
  i = 2 for (b, g) = (42, 7), (78, 13), (114, 19), (150, 25)), also for the valuation classes. That no class-by-class proof
  can give the exact product is a judgement.
- **Conjecture T (verified, not proved):** T_{{i+1}}(b) ≤ (b − 2i)·T_i(b) for every b ≥ 3 and i ≥ 1. No counterexample at i = 1
  for b ≤ 1450, at i = 2 for b ≤ 200, and deeper at the bases of the report's table; the ratio at i = 1 tends to 1 (0.99817
  at b = 1450).
- **Checked by:** one referee, with his own programs (all items proved or verified; four repairs, applied). Not checked by
  him: the deeper rows of the table; the step from nice numbers to the tree (read only).

"""
EX8 = f"""## EX.8 The model problem, the quadratic lemma for squares: both one-sided halves proved (ours; written; refereed once, repairs applied) ({DAY} 15:12, referee 15:28, repairs 15:34 UTC; `EX/Q-SQUARES.md`, `EX/q3/`, `EX/REFEREE-Q3.md`, `EX/q3-ref/`)

- **Theorem A (free factors above) and A′:** arbitrary bounded factors at every position ≥ p of n² (optionally also below a
  level k₀), S anywhere in [p, 2L), p = L + O(b/log b); for n over a progression in any subinterval J of [b^(L−1), b^L),
  |E| ≤ (b^L/|J|)(4b(√b + 1)γ^|S| + 4b^(p+1−2L)) + 2q₀b^(L−p) + 6q₀/|J|, γ a bound on the means of the flat factors.
- **Theorem B (free factors below), B1, B2:** arbitrary factors at every position < P and factor 1 above, S ⊂ [⌈P/2⌉, P),
  useful for P < 4L/3; the sparse form B2 reaches S anywhere below (2 − ε)L when the factors are free only on a lower range.
- **Corollary I** carries both to I_b and A_b with b^L/|I_b| ≤ 2b^(2/3) (from b = 8: the author's constant, not re-checked by
  the referee, whose report had b ≥ 64).
- **Size:** e^(−Kb) once |S| ≥ (2K + o(1))·b/ln b, but only for large bases: ln b ≥ 10K + o(1) on route A (about 10¹¹ for
  K = 2.53), ln b ≥ 20K/(1 − 3x) on route B1 when S reaches up to (1 + x)L.
- **Not proved:** the two-sided lemma (free factors on both sides), and anything about cubes.
- **An open statement (route 1's first lemma, restated after the referee found the diagonal terms missing):** for absolute
  C, c > 0 and ω(b) → ∞, every prime b ≥ 3, b/6 ≤ L ≤ b/4, ρ, σ, κ ≥ 1 with σ ≤ L − 1 and L − ρ − κ ≥ ω(b)·b/ln b, and every
  unimodular digit product F on ℤ/b^w (w = λ − μ, μ = L − σ, λ = L + ρ + 1 + κ), the Fejér-weighted four-fold window average
  over 1 ≤ r < b^ρ, 1 ≤ |s| < b^σ (the slices r = 0, s = 0 excluded) is at most b^C·max over cyclic intervals J of length b^κ of
  Σ_(h∈J)|F̂(h)|² + b^(−cL). Whether it holds is being tested; no outcome is recorded here. That it would give the two-sided
  lemma is a judgement.
- **Computation:** an exact adversarial search at b = 7, 11, 13 (27 squares configurations, 27 noise runs) finds no
  resonance (largest squares/noise ratio 1.07); the referee reproduced the b = 7 table to six digits with an independent
  optimiser; b = 11, 13 and the |S| = 3 rows were not re-checked.
- **Checked by:** one referee (Theorems A, B and corollaries proved; the A_b coverage repaired; the open lemma's statement
  repaired; three judgements relabelled); all repairs applied.

"""
t = get(E); a = t.index("## EX.7 ")
files[E] = t[:a] + Z35 + EX9 + TB3 + EX8 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "Z3.5, EX.9, TB.3, EX.8 added above EX.7 (text in the file)", "times": 1, "mech": False})

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
rep(O, "§§8 and 10 read line by line by one reader each (EX.4; one repair of substance in §10, R1, which the paper's own method supplies); five estimates they call (§2's real mixing estimate, §3's offset energy bound, §4.2's use of §2 beyond its stated range, §6's equidistribution step, §7's smoothing cost) read but not re-derived",
       "§§8 and 10, and every estimate of §§2–7 on which they depend, read line by line here, one reader per item (EX.4, EX.9; one repair of substance in §10, R1, which the paper's own method supplies, the others expository); §§9, 11–16 and §17 beyond the quoted statements unread")
rep(O, "Also open: a re-derivation of the five estimates above and second readers for §§8 and 10; effective thresholds.",
       "Also open: second readers for §§2–8 and 10; effective thresholds.")
rep(O, "  - *Relative single-digit decoupling is false on A_b,*",
       "  - *The model problem for squares (EX.8; written, refereed once):* the quadratic lemma for squares is proved with free\n"
       "    factors on one side only (above position L + O(b/log b), or below 4L/3), for b with ln b ≥ 10K + o(1) (route A); the\n"
       "    two-sided case is open. Its intended first step, open and under test: for absolute C, c > 0 and ω(b) → ∞, the\n"
       "    Fejér-weighted four-fold window average of a unimodular digit product F on ℤ/b^w over 1 ≤ r < b^ρ, 1 ≤ |s| < b^σ (slices\n"
       "    r = 0, s = 0 excluded; σ ≤ L − 1, L − ρ − κ ≥ ω(b)·b/ln b) is at most b^C·max over cyclic intervals J of length b^κ of\n"
       "    Σ_(h∈J)|F̂(h)|² + b^(−cL) (`EX/Q-SQUARES.md` §5); that it gives the two-sided case is a judgement.\n"
       "  - *Relative single-digit decoupling is false on A_b,*")
a, b_, old = block(O, "- **(P1) The tree bound:", "\n- **(P2)")
newP1 = ("- **(P1) The tree bound: done for primes (in Lean) and prime powers (in writing); every base with an explicit constant (in\n"
         "  writing).** TB.1 (ours, in writing) and TB.2 (contributed, pull request 158): for prime b the bound T_k(b) ≤\n"
         "  (b − 2)·∏_{i=1}^{k−1}(b − 2i) and #{n ∈ I b : n nice} ≤ (b − 2)·∏_{i=1}^{L−1}(b − 2i) are proved in Lean on the pinned\n"
         "  definitions; for every prime power b = p^a, T_k ≤ (b − p^⌊a/2⌋ − 1)·∏_{1≤i<k}(b − 2i) in writing. TB.3 (ours; written,\n"
         "  refereed once): for every base T_1(b) = b − ∏_{p^a∥b}(p^⌊a/2⌋ + 1), and T_k(b) ≤ 2.55·T_1(b)·∏_{1≤i<k}(b − 2i) for every\n"
         "  b ≥ 7 and 2 ≤ k ≤ L (1.871 from b = 400; 7 ≤ b ≤ 400 by exact rational computation), so #nice ≤ b^L·e^(−c·b + 1.55) for every\n"
         "  b ≥ 7. *Open:* **Conjecture T:** T_{i+1}(b) ≤ (b − 2i)·T_i(b) for every b ≥ 3 and every i ≥ 1 (hence the exact product with\n"
         "  first factor T_1(b)); verified with no counterexample at i = 1 for every b ≤ 1450, at i = 2 for every b ≤ 200, and deeper at\n"
         "  the bases of TB.3's table; not proved for any composite base that is not a prime power. The family b = 2q (q prime) at\n"
         "  level i = 1 looks the most promising first case (a judgement). Also open: the prime-power bound in Lean.")
LOG.append({"file": O, "line": get(O)[:a].count("\n")+1, "old": old, "new": newP1, "times": 1, "mech": False})
files[O] = get(O)[:a] + newP1 + get(O)[b_:]
a, b_, old = block(O, "- **(P14) ", "\n- **(P15)")
newP14 = ("- **(P14) Coverage on the conjecture-3 family up to the model optimum.** For large admissible prime powers, Pr(X ∩ Y,\n"
          "  D(n) ≥ θb) ≥ e^(−0.85b) for θ as large as possible; the uniform model allows every θ < 0.9687 (0.9748 at rate 0.867). *The\n"
          "  literal threshold θ > 0.9492 is met:* the outside companion's construction with its own constants gives every θ < 0.9492133,\n"
          "  and re-chosen constants every θ < 0.9492494874 (0.9509494078 at rate 0.867), conditional on the outside paper and companion\n"
          "  as read (Z3.5, T1): a gain of at most about 4·10⁻⁵, which meets the letter of the problem and not its intent. *Open (the\n"
          "  intent):* coverage toward 0.9687 needs an open statement: EC(λ̄), the end comparison (the paper's §10 (2e), (3e)) for end\n"
          "  windows of total length λ̄L, λ̄ ∈ (1/3, 1), which with injective ends gives 0.9520910 at λ̄ = 0.4 and 0.9550801 at 0.5 and\n"
          "  saturates at 0.9555150 (Z3.5, T2); beyond that the ends must collide, and under SC(J), the sparse comparison with a\n"
          "  non-product interior test, or EC for every λ̄ < 1, general-ends constructions should reach 0.968702 (a judgement; five\n"
          "  pieces missing). *Kill criterion:* route (2), a mean-value argument that uses only the ℓ² norm of the four-corner\n"
          "  coefficients, cannot pass windows of L/6 (proved); route (3), the occupancy large deviation in the projected core, stops\n"
          "  unless SC(J) (both parts) is proved; the projection step is not the obstruction (proved); where the route stops is a\n"
          "  judgement for centred memberships (`W2/P14-COVERAGE.md`).")
LOG.append({"file": O, "line": get(O)[:a].count("\n")+1, "old": old, "new": newP14, "times": 1, "mech": False})
files[O] = get(O)[:a] + newP14 + get(O)[b_:]
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- README ----------
RD = "PUBLIC/README.md"
rep(RD, "resting on an outside written proof whose Sections 8 and 10 were read line by line here, one reader each)",
        "resting on an outside written proof whose Sections 8 and 10, and the estimates they call, were read line by line here, one reader per item)")
rep(RD, "whose pure quadratic case for cubes below half the band is proved, in astronomically large bases (EX.6); nothing is proved about existence)",
        "whose pure quadratic case for cubes below half the band is proved, in astronomically large bases (EX.6); the model problem for squares is proved with free factors on one side, the two-sided case open (EX.8); nothing is proved about existence)")
rep(RD, "and for every base b^L·e^(−c·b + O(1)) asymptotically (contributed, in writing, checked twice; the constant not given); the exact product bound for other composite bases is open.",
        "and for every base b^L·e^(−c·b + O(1)) asymptotically (contributed, in writing, checked twice), with the explicit form b^L·e^(−c·b + 1.55) for every b ≥ 7 and the first factor b − ∏_{p^a∥b}(p^⌊a/2⌋ + 1) (TB.3, ours; written, refereed once); the exact product bound for other composite bases (Conjecture T) holds in every count made and is open.")
rep(RD, "paper §8 (1); written, read once here, not refereed, not in Lean)",
        "paper §8 (1); written, read line by line here by one reader with the estimates it calls (EX.4, EX.9), not in Lean)")
rep(RD, "- **Computed:** exhaustive counts at b ≤ 32 cannot calibrate it.\n- **Read:** [`Z3/`](Z3/)",
        "- **Coverage on the family (Z3.5, ours; written, refereed once; conditional on the outside paper and companion as read):** the outside companion's construction gives every θ < 0.9492133 with its own constants and θ < 0.9492494874 with re-chosen ones, the letter of problem P14 and not its intent; coverage toward the model's 0.9687 needs an open end comparison for long windows ([`OPEN.md`](OPEN.md) P14).\n"
        "- **Computed:** exhaustive counts at b ≤ 32 cannot calibrate it.\n- **Read:** [`Z3/`](Z3/)")

# ---------- DEAD-ENDS ----------
D = "PUBLIC/DEAD-ENDS.md"
P1CP = ("- [P/J] **The exact tree bound for composite bases by per-level bijection or by grouping residues (TB.3).** At every\n"
        "  composite b that is not a prime power some depth-1 survivors have both coefficients 2r₀ and 3r₀² non-invertible mod b,\n"
        "  their new square and cube digits move in proper cosets of ℤ/b, and they can keep all b children (b = 12, r₀ = 3). Grouping\n"
        "  by valuation (TB.2's device) repairs this only after a level that grows with the valuation, and in that method it can cost\n"
        "  one letter per level for ever (a judgement about the method's loss, not a proof that no grouping avoids it). The\n"
        "  class-wise inequality is false (b = 12, class r₀ ≡ 3 at the first level), so an exact proof must move slack from the good\n"
        "  classes, which per-node arguments do not provide; that no class-by-class proof can give it is a judgement. What the route\n"
        "  gives is a constant 1.29·(1 + O(1/b)) times the exact product (`W2/P1-COMPOSITE.md`).\n\n")
rep(D, "## 2. Building a nice or nearly nice root instead of searching", P1CP + "## 2. Building a nice or nearly nice root instead of searching", log=False)
P14P = ("- [P/J] **Coverage on the conjecture-3 family past the companion (Z3.5, problem P14).** The companion's construction gives\n"
        "  every θ < 0.9492133 with its own constants and θ < 0.9492495 with re-chosen ones. Past that, both routes tried need a\n"
        "  long-window comparison of the cube's middle digits jointly with an arbitrary exterior test. End comparison past L/6: the\n"
        "  fourth moment is forced and Appendix A's diagonal B⁶/N is a true lower bound for the mean square it estimates, so any\n"
        "  argument using only the ℓ² norm of the four-corner coefficients cannot pass L/6; the comparison is trivially false beyond\n"
        "  L/2, where the ends overlap. Occupancy large deviation in the projected core: the projection is not the obstruction\n"
        "  (proved); the route needs the sparse comparison with a non-product interior test, which the outside paper's own method\n"
        "  cannot give with uncentred memberships, and which is open with centred ones. Our routes fail here; this is not a proof\n"
        "  that the route is impossible. Injective ends saturate at 0.9555 even with unlimited windows; collisions in the ends are\n"
        "  needed to approach the model's 0.9687 (`W2/P14-COVERAGE.md`).\n\n")
rep(D, "## 3b. Existence of a nice number past conjecture 3", P14P + "## 3b. Existence of a nice number past conjecture 3", log=False)
SQP = ("- [P/J] **One-sided localisation for the quadratic lemma on squares (EX.8).** Proved with free factors on one side only:\n"
       "  above position L + O(b/log b), because ⌊n²/b^p⌋ is monotone with steps 0/1; below 4L/3, because n ≡ r mod b^(P/2) makes the\n"
       "  low digits affine. Each gives saving b^(−|S|/2)·poly(b), using only the means of the flat factors; this extends to A_b.\n"
       "  Our combinations of the two need a band of about 2L/3 positions without free factors between the controlled regions,\n"
       "  because in our arguments a digit varying inside a cell costs √b of Fourier ℓ¹, the whole per-digit budget. The lemma with\n"
       "  factors free on both sides is not reached by these routes (`EX/Q-SQUARES.md`).\n\n")
rep(D, "## 4. Conjecture 10: routes left behind on the way to the proof", SQP + "## 4. Conjecture 10: routes left behind on the way to the proof", log=False)
LOG.append({"file": D, "line": 0, "old": "(none)", "new": "TB.3 paragraph in §1, Z3.5 paragraph before §3b, EX.8 paragraph at the end of §3b", "times": 1, "mech": False})

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '    ("EX/Q-ROUTES.md", "EX/Q-ROUTES.md"), ("EX/REFEREE-Q4.md", "EX/REFEREE-Q4.md"), ("EX/q4", "EX/q4"), ("EX/q4-ref", "EX/q4-ref"),',
    '    ("EX/Q-ROUTES.md", "EX/Q-ROUTES.md"), ("EX/REFEREE-Q4.md", "EX/REFEREE-Q4.md"), ("EX/q4", "EX/q4"), ("EX/q4-ref", "EX/q4-ref"),\n'
    '    ("EX/Q-SQUARES.md", "EX/Q-SQUARES.md"), ("EX/REFEREE-Q3.md", "EX/REFEREE-Q3.md"), ("EX/q3", "EX/q3"), ("EX/q3-ref", "EX/q3-ref"),   # binaries adv, thmA skipped\n'
    '    ("EX/H3-CALLED.md", "EX/H3-CALLED.md"), ("EX/h27", "EX/h27"),\n'
    '    ("W2/P1-COMPOSITE.md", "W2/P1-COMPOSITE.md"), ("W2/REFEREE-P1C.md", "W2/REFEREE-P1C.md"), ("W2/p1c", "W2/p1c"), ("W2/p1c-ref", "W2/p1c-ref"),   # binaries skipped; __pycache__ excluded\n'
    '    ("W2/P14-COVERAGE.md", "W2/P14-COVERAGE.md"), ("W2/REFEREE-P14.md", "W2/REFEREE-P14.md"), ("W2/p14", "W2/p14"), ("W2/p14-ref", "W2/p14-ref"),', log=False)
rep(PP, '"C2.3", "EX.6", "EX.7",', '"C2.3", "EX.6", "EX.7", "EX.8", "TB.3", "EX.9", "Z3.5",', log=False)

# ---------- LEDGER, JOURNAL ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: EX.8 (the quadratic lemma for squares, both one-sided halves; two-sided open), TB.3 (tree bound for every base with an explicit constant; Conjecture T verified, not proved), EX.9 (the five called estimates of the outside paper re-derived; H3 a carefully read written proof, not a verified one), Z3.5 (P14's literal threshold met by the companion's constants; its intent needs EC or SC) recorded; P1, P13, P14 rewritten; no status changes. Subagent tokens: not given to the recorder.** |"; hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 93):** round 92 published at 15:38 UTC. The Lean pilot's first measurement: a "
    "4,096-term sum of the ledgers' kind checked by the kernel in 2.0 s, without `native_decide`; soundness proofs in progress; no hypothesis "
    "discharged; the package remains a Lean check of the assembly from 20 hypotheses, not a Lean proof of conjecture 12. Recorded: EX.8 "
    "(squares, one-sided halves), TB.3 (tree bound for every base), EX.9 (H3's called estimates), Z3.5 (P14), each refereed once with repairs "
    "applied (EX.9 is itself a reading). Not recorded: `EX/Q-DEGREE-LOWERING.md` (with its referee).\n\n") + t[j+1:]

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r93_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
