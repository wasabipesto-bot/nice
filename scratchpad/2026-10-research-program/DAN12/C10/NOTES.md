# C10 prover notes

## Outcome

`PROOF.md` proves the target theorem (= `conj10`) with c = 0.79 (any c < √(2/π) with a larger B) and
B = 2^{36369}, effective. The route from the outside reader survives; every step is written out, and its one deep
input — the inverse theorem for cubic Weyl sums — is **proved in §4 with explicit constants** instead of cited.
`check.py` (run `nice -n 19 python3 -I -u check.py`, ~17 s) exits 0; output in `check_out.txt`.

## What I changed from the route, and why

1. **Inverse theorem proved, not cited.** The route cites Green–Tao (Ann. Math. 2012, Prop. 4.3) with O_d(1)
   exponents. To make B effective and the hypotheses checkable I proved the degree-3 case directly (Prop. 4.5):
   van der Corput twice, a Vinogradov-type recurrence lemma (Lemma 4.1) instead of the classical
   divisor-function grouping (whose M^ε loss would be fatal: T is only b³ while M ≈ b^{b/5}), pigeonhole on the
   moduli, and Abel summation to strip the cubic term on progressions. Result: Q ≤ 2²⁴⁰δ^{−78},
   ‖Qγ_j‖ ≤ 2⁷¹¹δ^{−232}M^{−j} for j = 2, 3, any δ ∈ (0,1], any M, monomial basis, interval [0, M).
2. **The congruence.** The route dropped it ("without the optional congruence"). A_b is a union of classes mod
   b − 1 (b(b−1)/2 ≡ 0, so the condition is (b−1) | n²(n+1)). Lemma 6.1: pigeonhole to one class, write
   n = n₁ + (b−1)m, apply Prop. 4.5 in m; the approximating denominators pick up a factor (b−1)³ and the widths a
   factor b⁴ (Lemma 1.2: M_r ≥ β_{t+1}/(4b), n₁ < 4bM_r). This is where non-dyadic denominators genuinely occur.
   The model χ_mod keeps the same A_b average, so nothing is waved at.
3. **Translation.** No binomial-basis conversion: the interval starts at 0 after substituting n = n₁ + (b−1)m, and
   the shift n₁ is undone exactly (Q′α₂ = (b−1)Qγ₂ − 3n₁Qγ₃).
4. **No separate "T beyond X^c" regime.** The arc-mass Lemma 5.1(b) falls back on the full L¹ bound G^w whenever the
   arcs are uninformative, and the dyadic layer sum converges for all T once κ = 776 ln G/ln b ≤ 1/3.
5. **Prefix/suffix made precise.** The factor at digit position i of N is governed by fractional digit a_{i+1} of
   α = h/b^w; the prefix (first p digits of α) belongs to the low positions, the suffix to the top positions. The
   edge envelope therefore dominates prefix×suffix as soon as p, s ≤ D.
6. **Constants.** ρ = 0.96 proved (sup is 3/π = 0.9549 in the limit, 0.95497 at b = 64); K₁ = 238 (denominator
   exponent at T = b³), K₂ = 701 (width exponent), D = 705 = K₂ + 4; error
   E_tot ≤ 174G²⁸b^{−2} + 32G²³⁵⁸max(2πb^{−3}, 2·0.96^{N_ρ}), G ≤ 2 ln b + 4.
7. **Inversion.** Explicit lower bound via Wallis (c_m > 1/√(π(m+½))) and C(M′, m+x) ≥ C(M′, m)(1 − 4x²/M′); the
   4D = 2820 edge digits keep their arbitrary joint law and only shift the target by ≤ 2D. Matching upper bound in a
   remark, so P(S = b/2) ~ √(2/(πb)).
8. **Not used:** the exact-coin lemma of `SKETCH.md` and the director's recursion over scales.

## The three weakest steps (what a hostile referee would attack)

1. **Proposition 4.5 (W3).** Long chain of explicit constants. Attack points: Step 1 applies W2 to the differenced
   sum with its own length M_h and density δ_h (normalisation |S_h|/M_h, with M_h ≥ δ²M/8 forced by
   |S_h| ≤ M_h); the pigeonhole over q_h; Lemma 4.1's counting (my Dirichlet step was first written with a wrong
   pigeonhole count and fixed — Q₁ + 2 points, closed intervals). The constants cannot be tested at reachable M;
   `check.py` tests Lemma 4.1, van der Corput, Abel, the class identities (exact), the W2 main case with its sharp
   intermediate constants at M = 20000, and recomputes the exponent arithmetic.
2. **Lemma 5.1 and its two uses.** The "≤ 2 rationals per widened prefix cell" (spacing 1/Q² on the circle) and
   "≤ 2 depth-(w−s) cells per arc" give ≤ 4 strings per prefix; the bound ignores any link between the rationals
   of the two coordinates (harmless, only loses). In 7.2 it is applied to the edge envelope, which needs p ≤ D,
   s ≤ D and the position↔digit correspondence of §2. Brute-force checks (11 cases) are far from tight, so they
   test the logic, not the constant.
3. **§9 numerics.** (B2)/(B3) are evaluated in floating-point logarithms, not interval arithmetic; monotonicity
   beyond 400000 is argued in one line. (B2) is the binding condition (κ ≤ 1/3 first holds at k = 36369). The value
   of B is irrelevant to `conj10` as long as it is finite and effective, but the number itself is not certified.

Also worth a look: Lemma 6.1's bound 3n₁/M ≤ 12b and the w-lengths b^{w_e} ≤ bβ_{t+1}^e (exact-integer checks at
k = 6…11 only).

## What I could not or did not do

- No independent referee has read the proof (the brief plans one).
- The constants of Prop. 4.5 are verified by hand and by recomputing the exponent arithmetic only.
- Nothing is proved for 6 ≤ k < 36369; the sampled ratios P(S = b/2)/√(2/(πb)) at b = 32, 64, 128, 512 are
  0.94, 0.97, 0.98, 1.00 (and match the D = 2 edge model within sampling error).
- Cited, not proved: Wallis' product (Lemma 8.1). Green–Tao is mentioned only for orientation.
- No web search was made.

## Time line (UTC, from `date -u`)

- 06:00 start; read the brief, `SKETCH.md`, `coins.*`, the advisor reply and reading, the Lean files, C6 `PROOF.md`.
- ~06:10 route checked on paper: arcs, envelope, dyadic/non-dyadic middle, inversion; inverse theorem needed with
  explicit constants and no divisor bound → Lemma 4.1 route.
- 06:11 first `check.py` run (too slow: exact sixth roots at k up to 19; killed, ranges cut to k ≤ 11).
- 06:23–06:28 check runs; §9 overflow fixed (log domain), binomial check made exact; all checks pass.
- 06:15–06:30 `PROOF.md`, `NOTES.md` written; Dirichlet step corrected.
