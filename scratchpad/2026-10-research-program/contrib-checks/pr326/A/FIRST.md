# PR 326, referee A: first statement (written before the contributed argument was read beyond its statements)

## What §2.4 of C4.37 says about the mean in (4)

Display (4): for any family of trigonometric polynomials g_J on the two-torus, one per partition interval J, of
coordinate degree at most 2D and sup norm at most one,
  | E_t g_{J(t)}(z(t)) − Σ_J Pr(J) ∫ g_J(z) dz | ≪ b^(−5γi),
E_t the grid mean over the sample t = (j + ξ)/N in I = [1/2, 3/4), Pr(J) = share of the sample in J (not |J|/|I|),
z(t) = R_*(t², t³) mod 1. The "∫ g_J(z) dz" is the normalised Haar integral over T² = R²/Z² (area one). For a
trigonometric polynomial g = Σ_k a_k e(k·z) it equals a_0 (∫_T² e(k·z) dz = [k = 0]), which is what the proof uses
("remove the constant coefficient"). The implied constant may depend on c, γ; "b sufficiently large".

C4.81 (`equation_four`) put in place of ∫ g_J the value `torusMean (poly L a_J)`, a `limUnder` of the q × q lower-left
Riemann means, and proved `mean_poly`: torusMean(poly L a) = a(0,0). So for polynomial tests the Lean target already
equals Σ_J Pr(J)·a_J(0,0); only the sentence "a(0,0) is the integral" was on paper.

## What must be shown to close that

1. An integral defined independently of the limit (the claim's own kill rule): Lebesgue/Bochner integral of
   g: R² → C over a unit square, with respect to Lebesgue measure (volume on R × R, area one, so no division needed),
   integrability PROVED (continuity on a compact/finite-measure set). Which square (half-open [0,1)², closed, or
   Ioc) does not matter for the value (boundary has measure zero) but does for the statement's literal form.
2. ∫_[0,1]² e(k·z) dz = 1 if k = (0,0), 0 otherwise, for EVERY integer pair k (negative and mixed signs, one zero
   coordinate: the integral factors as ∫e(k₁x)dx·∫e(k₂y)dy and one factor is zero iff that coordinate ≠ 0).
3. Linearity over the finite box gives ∫ poly L a = a(0,0) for all complex a, all L (no boundedness needed).
4. Then torusMean(poly L a) = ∫ poly L a, by `mean_poly`, for every L and a; equation_four with ∫ in place of
   torusMean follows by rewriting under the same hypotheses, error b^(−5γi) unchanged.
5. The exact-grid statement: quadrature q (e(k·z)) = 1 iff q | k₁ and q | k₂ (q ≥ 1), else 0 (for q = 0 Lean's
   quadrature is 0/0 = 0). So for q ≥ 1, the q-grid mean equals the integral for every poly L a iff no non-zero k in
   the box has q | k₁ and q | k₂, iff q > L (if q ≤ L, k = (q, 0) aliases; if q > L, a non-zero coordinate has
   0 < |k_j| ≤ L < q so q ∤ k_j). C4.81's own `exact_mean` needs only q > 2L; the sharp cutoff q > L is stronger
   and is a statement about the CLASS (∀ a), not one g: for a single g it can hold at smaller q.

## What would refute it / where a proof of this shape is weakest

- A `mean` whose integral is over a non-unit set or a different measure (e.g. a restricted measure written on the
  wrong set; `volume` on ℝ×ℝ is the product measure: fine), or whose integrability is assumed.
- `sharp` stated for one g, or with q = 0 allowed (then "q > L" fails at L = 0? q = 0: grid mean 0, integral a(0,0):
  equality for every a fails, and 0 > L false: consistent), or with L = 0 (only the constant mode: every q ≥ 1 works,
  q > 0 true) — edge cases to check.
- `integral_four` with a hypothesis changed from `equation_four` (e.g. Bounded on a different degree), a different
  `observed`, `target`, weights, or error.
- Nothing of this addresses (1), (5), (6), non-polynomial tests, or conjecture 4 (OPEN).

Small exact tests: quadrature of single modes for q ≤ 8, |k_j| ≤ 8 with divisibility; the cutoff per L ≤ 6 with
mixtures (random integer coefficients, exact rationals over Gaussian integers); (4)'s weighting Pr(J) = #J/#I vs
1/M on a small sample.
