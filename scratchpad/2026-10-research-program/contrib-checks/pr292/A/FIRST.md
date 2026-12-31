# Pull request 292, referee A: FIRST (written before reading any contributed proof)

Source: `paired-heads/TRANSFER.md` §1, §2, §2.3 (last paragraph), §2.4; the entries C4.37, C4.78, C4.79; the
statements of `mass`, `Grid`, `frequencies`, `weight`, `average`, `window`, `term` as printed in the compile reports
of 2026-12-30c and 2026-12-30d.

## What display (4) says

Setting (§1): integer base b; I = [1/2, 3/4); grid t_j = (j + ξ)/N, real N > 0, 0 ≤ ξ < 1; "a uniform point t ∈ I"
means t uniform over the (finitely many) grid points in I. Fixed 0 < c < 1/4, γ > 0, 100γ < min(c, 1 − 4c); a step
i with T ≤ i ≤ d ≤ b/10, T = ⌈100/γ⌉ (example), N ≥ b^((1−c+6γ)d). Step parameters: m = ⌊ci⌋, r = i − m, R_* = b^r,
β = R_*/N, D = ⌈b^(m+γi)⌉; I cut into M = ⌈|I|·b^(m+3γi)⌉ equal half-open intervals J of length w = |I|/M.
z(t) = R_*·(t², t³) mod 1 on the two-torus. S_J(k) = E_{t∈J} e(k·z(t)) (mean over the grid points of J).
Pr(J) = (grid points in J)/(grid points in I).

(4): for b ≥ b₀(c, γ) and every such i, d, N, ξ, and for EVERY family (g_J), one g_J per interval J, of
trigonometric polynomials on R²/Z² of coordinate degree ≤ 2D (g_J(z) = Σ_{|k|∞ ≤ 2D} a_J(k)e(k·z), complex
coefficients, k ∈ Z²) with sup_z |g_J(z)| ≤ 1:

  | (1/#{t ∈ I}) Σ_{t ∈ I} g_{J(t)}(z(t)) − Σ_J Pr(J)·∫_{[0,1)²} g_J(z) dz | ≤ C(c, γ)·b^(−5γi),

J(t) the interval of the partition containing t. Two averages: the left one over ALL grid points of I with one
denominator; the right one a Pr(J)-weighted sum of normalised Lebesgue integrals (= a_J(0)). Implied constant: may
depend on c and γ only; asserted for b sufficiently large (in terms of c, γ), uniformly in i, d, N, ξ and the family.

The one-sentence proof as I read it: ∫g_J = a_J(0); E_t g_{J(t)}(z(t)) = Σ_J Pr(J)·E_{t∈J} g_J(z(t)) (partition
of the grid points); E_{t∈J} g_J(z(t)) − a_J(0) = Σ_{0<|k|∞≤2D} a_J(k)S_J(k) (for integer k, e(k·(x mod 1)) =
e(k·x), so the reduction mod 1 is invisible); Parseval Σ_k |a_J(k)|² = ∫|g_J|² ≤ 1; Cauchy–Schwarz within J:
|·|² ≤ Σ_{k≠0}|S_J(k)|²; across J (weights summing to 1): |Σ Pr(J)x_J|² ≤ Σ Pr(J)|x_J|²; so the square of the
left side of (4) is at most the left side of (2) ≪ b^(−10γi); take the square root. No factor in #J or #k.

## What a Lean statement must contain to be (4)

1. A universal quantifier over families indexed by the M intervals (a different polynomial on each), complex
   coefficients on the full closed box |k|∞ ≤ 2D (both signs, both axes, the origin included).
2. Sup bound for every interval's polynomial over every point of the torus (equivalently every real point), and NO
   further hypothesis on the coefficients.
3. `observed` = mean over all grid samples of I (one denominator), the polynomial selected by the index of the
   half-open interval that contains the sample (left endpoints in, right endpoints out), the point z(t) (fractional
   parts or not: must agree for integer frequencies).
4. `target` = Σ_J Pr(J)·(the mean of g_J); Pr(J) the share of J's samples in I's samples (as C4.77's `weight`).
   The "mean" must be the normalised torus integral, or something proved equal to a_J(0) for these polynomials.
5. Right side b^(−5γi) with an explicit constant (one is stronger than "≪", if proved), with the parameters m, D, M,
   w of §1 built from b, c, γ, i, and the hypotheses of the range (c, γ, i, d, N, ξ) at least as weak as §1's for
   large b.

## Where a formal statement could fall short

- The mean defined not as the integral (e.g. a limit of Riemann sums with `limUnder`, which is junk where the limit
  does not exist): then the statement says "a(0)" only if convergence is proved for every polynomial it is applied
  to; the identification with ∫ would be outside Lean.
- Orthogonality on a q×q grid needs q > 2·(degree) (differences up to 4D per coordinate for the box radius 2D);
  q = 2L aliases (L, L) with (−L, −L).
- Coefficient bound: should come from the sup bound by Parseval; an extra hypothesis (Σ|a| ≤ 1, or bounds at grid
  points only) would be narrower.
- The selector: a floor ⌊(t − 1/2)/w⌋ of a real can be off by one at a left boundary if computed differently from the
  windows ⌈N·x − ξ⌉; a natural floor of a negative is 0; must stay < M for t < 3/4.
- Weights normalised per interval instead of over I; target with 1/M weights.
- The square root: from |·|² ≤ b^(−10γi), |·| ≤ b^(−5γi) needs (b^(−5γi))² = b^(−10γi) with real powers.
- Hypotheses not derivable from the record for large b (e.g. Grid's R ≤ N, 48Dw ≤ 1 at the record's parameters), or
  a range of i, d different from §1; the shift range (any real is wider: fine).
- The whole bound rests on display (2) (pull request 290), which is not mine to referee: (4) as a theorem is only
  as good as `equation_two`; the reduction (4) ⇐ (2) should stand alone (`discrepancy`).
