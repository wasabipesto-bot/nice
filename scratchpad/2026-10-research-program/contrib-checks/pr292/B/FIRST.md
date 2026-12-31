# FIRST (referee B, pull request 292), written before reading the contributed proof

Sources: TRANSFER.md §§1–2.4 (C4.37), EXPERIMENTS.md C4.37, C4.77–C4.79 as the compile reports
2026-12-30c/d print them. Nothing of `polynomial-tests/` read yet beyond the statement names in the assignment.

## 1. What display (4) states

Fixed: integer b, 0 < c < 1/4, γ > 0 with 100γ < min(c, 1 − 4c); a step i with T ≤ i ≤ d ≤ b/10 (T = ⌈100/γ⌉ for
example); N real with N ≥ b^((1−c+6γ)d); shift 0 ≤ ξ < 1. Step parameters: m = ⌊ci⌋, r = i − m, R_* = b^r,
D = ⌈b^(m+γi)⌉, I = [1/2, 3/4) cut into M = ⌈|I|·b^(m+3γi)⌉ equal half-open intervals J_0, …, J_{M−1} of length
w = |I|/M (so J_i = [1/2 + iw, 1/2 + (i+1)w)). Grid: the samples t_j = (j + ξ)/N lying in I (j integer); n_I their
number, n_J the number in J. z(t) = R_*·(t², t³) mod 1 in T².

- **The tests.** For each J an arbitrary trigonometric polynomial g_J(z) = Σ_{|k|∞ ≤ 2D} a_J(k) e(k·z), k ∈ Z²,
  a_J(k) ∈ C, with sup_{z∈T²} |g_J(z)| ≤ 1. "Coordinate degree ≤ 2D" = the closed box max(|k₁|,|k₂|) ≤ 2D (every
  trigonometric polynomial of coordinate degree ≤ 2D is of this form, and conversely). One polynomial per interval.
- **First average.** E_t g_{J(t)}(z(t)) = (1/n_I) Σ_{t_j ∈ I} g_{J(t_j)}(z(t_j)), J(t) the unique J containing t
  (left endpoints belong to their own J). One denominator: n_I.
- **Second average.** Σ_J Pr(J)·∫_{T²} g_J = Σ_J (n_J/n_I)·a_J(0). Pr(J) is the grid share, NOT w/|I|.
- **The claim.** |first − second| ≪ b^(−5γi). The constant may depend on c, γ only; uniform in ξ, N, i in range,
  the family g; asserted for b sufficiently large (depending on c, γ), as (2) is. The record's proof gives the
  constant (C₂)^(1/2), C₂ the constant of (2).

What a Lean statement must contain to be (4): an arbitrary family indexed by the M intervals, complex
coefficients on the closed box of radius 2D, the sup bound over the whole torus (or all of R², the same by
periodicity), the floor selector of the half-open partition, the reduction mod 1 (irrelevant for integer k), the
grid mean over I with denominator n_I, weights n_J/n_I, the torus mean = a_J(0), the record's m, R_*, D, M, w,
N, ξ, and the conclusion with exponent −5γi; a constant 1 and "every b in the range" would be STRONGER than (4)
and then must come entirely from an explicit (2) with constant 1.

## 2. My proof of |Δ|² ≤ Σ_J Pr(J) Σ_{0<|k|∞≤2D} |S_J(k)|² (the left side of (2))

Let Δ = first − second, L = 2D, F = {k : 0 < |k|∞ ≤ L}.
1. Regrouping (exact): since the J partition I and every sample of I lies in exactly one J,
   (1/n_I) Σ_{t∈I} g_{J(t)}(z(t)) = Σ_J (n_J/n_I)·(1/n_J) Σ_{t∈J} g_J(z(t)) (terms with n_J = 0 omitted; on the
   record's grid Nw ≫ 1 so none is empty). Uses: partition is exact, selector agrees with membership.
2. Local identity (exact): e(k·(R_*P(t) mod 1)) = e(k·R_*P(t)) for k ∈ Z², so
   (1/n_J)Σ_{t∈J} g_J(z(t)) = Σ_{|k|≤L} a_J(k) S_J(k), S_J(0) = 1. Hence local mean − a_J(0) = Σ_{k∈F} a_J(k)S_J(k).
3. Global: Δ = Σ_J Pr(J)·X_J, X_J = Σ_{k∈F} a_J(k)S_J(k), using Σ_J Pr(J) = 1 to pull a_J(0) out
   (second average is Σ_J Pr(J) a_J(0) by definition, no Σ Pr = 1 needed there; it is needed in step 5).
4. Within J (Cauchy–Schwarz in C^F): |X_J|² ≤ (Σ_{k∈F}|a_J(k)|²)(Σ_{k∈F}|S_J(k)|²). Parseval:
   Σ_{|k|≤L}|a_J(k)|² = ∫|g_J|² ≤ sup|g_J|² ≤ 1. **The sup bound enters only here**, through the ℓ² norm of the
   coefficients; the ℓ¹ norm can exceed 1 (e.g. g = (1 + e(z₁) + e(z₂) − e(z₁+z₂))/2 has |g| ≤ 1? to be checked;
   simpler: the 1-D (e(x)+e(−x))/2·… I test a family numerically). Dropping the origin only lowers Σ|a|².
5. Across J (Cauchy–Schwarz with weights): |Σ Pr(J) X_J|² ≤ (Σ Pr(J))(Σ Pr(J)|X_J|²) = Σ Pr(J)|X_J|², Pr ≥ 0,
   Σ Pr = 1. No factor M or #F appears.
6. So |Δ|² ≤ Σ_J Pr(J) Σ_{k∈F}|S_J(k)|² = left side of (2) (same F, same weights, same means S_J(k) over the J's
   own count, same phase R_*(ut² + vt³)). With (2) ≤ C₂ b^(−10γi): |Δ| ≤ √C₂ · b^(−5γi).

## 3. The grid size for orthogonality, and why

Replacing ∫ by a mean over the q×q grid {(a/q, b'/q)}: (1/q²)Σ e(h·x) = 1 if q | h₁ and q | h₂, else 0. For
k, k' in the box of radius L, h = k − k' has |h_i| ≤ 2L, so h ≡ 0 mod q forces h = 0 iff q > 2L, i.e. q ≥ 2L + 1.
At q = 2L the pair k = (L, L), k' = (−L, −L) (and (L, −L) vs (−L, L), and (L, y) vs (−L, y)) alias: the grid
mean of e((k − k')·x) is 1 although k ≠ k'. Then the grid mean of |g|² is not Σ|a|² (e.g. g = (e(L,L)+e(−L,−L))/2
= cos(2πL(x₁+x₂)): grid mean of |g|² at q = 2L is 1, Σ|a|² = 1/2; for (e(L,0)·α + e(−L,0)·β) at q = 2L the grid
sees |α+β|²). With a grid of size q > 2L and the sup bound at all real points, grid mean of |g|² ≤ 1 gives Σ|a|² ≤ 1.
If the sup bound were assumed only at the grid points of size q > 2L, the same conclusion holds (the grid mean
only sees grid points): so a mutant "sup at grid points only" cannot fail for q > 2L — room, not a pass.
L = 0: any q ≥ 1 works.

## 4. Where it must fail if a hypothesis is dropped

- Sup norm > 1: scale g by λ > 1: |Δ| scales by λ; the bound can fail (take a pure phase with |S| near 1).
- Degree > 2D: a frequency outside F is not in the mass; choose k with large |S_J(k)| outside the box: the
  inequality with mass over F fails.
- Origin kept in the "error" (constant coefficient not removed): constant g ≡ 1 gives X_J = 1 but mass over F may be
  tiny: |Δ'|² = 1 > mass. (Equivalently the mass with the origin added is ≥ 1, harmless but useless.)
- Weights 1/M in place of n_J/n_I: with unequal counts and different constants a_J(0) the "target" changes and Δ
  for constant tests becomes nonzero, violating the bound (mass may be ~0 if F is small... mass is ≥ 0, Δ ≠ 0
  for constant tests: if mass is smaller than the change, fails).
- Per-interval means over n_J but whole denominator mis-set (mean over each interval's own count summed without
  weights): the same failure as unequal weights.
- Selector off by one (ceiling): a sample on a left boundary goes to the wrong J; with different g_J on the two
  intervals observed changes.
- Square root at exponent −10γi: |Δ| ≤ b^(−10γi) does not follow from |Δ|² ≤ b^(−10γi).

## 5. Degenerate cases (all must hold with the same proof)

- Degree 0 (L = 0, D = 0 impossible in the record since D ≥ 1; in Lean L may be 0): F empty, mass 0, and Δ = 0
  exactly: equality 0 ≤ 0.
- Zero polynomial and constants (|a(0)| ≤ 1): Δ = 0 exactly, for every grid and weights.
- Pure phase e(k·z) at a corner k = (±L, ±L): Δ = Σ Pr(J)S_J(k); |Δ|² ≤ Σ Pr|S_J(k)|² ≤ mass. Equality in
  step 5 iff S_J(k) is the same for every J; equality in step 4 iff |S_J| is concentrated on k. A test with
  |g| ≤ 1 and Σ|a|² = 1 has |g| ≡ 1 a.e., hence is a single monomial times a unimodular constant; so the ratio
  |Δ|²/mass can approach 1 only when the mass is concentrated on one k with S_J(k) equal across J.
- Unequal counts n_J: the identity is with the actual n_J/n_I (Pr(J) ≈ w/|I| only up to O(1/(Nw))).
- A sample on a left boundary t = 1/2 + iw exactly: belongs to J_i; the floor ⌊(t − 1/2)/w⌋ = i exactly in exact
  arithmetic. The right end 3/4 is excluded from I. Samples just below 1/2 excluded.
- Complex coefficients: Cauchy–Schwarz in complex form (|Σ a s|² ≤ Σ|a|²Σ|s|²); nothing requires real g.
- Empty interval: S_J undefined; a convention (mean 0) makes both sides lose that term consistently since Pr = 0.

## 6. Where I expect a formal statement to fall short

(i) The torus mean defined as a limit (any limit construction returning junk where no limit exists); (ii) the
selector at left boundaries and its range (< M) for t near 3/4 when Mw = 1/4 exactly; (iii) N or ξ ranges
(ξ any real vs [0,1)); (iv) the constant: (4) has ≪ with "b large", a Lean constant 1 needs an explicit (2) with
constant 1 (from 290, not refereed by me); (v) whether `observed` divides by n_I or by something else; (vi) the
square root passage with real powers; (vii) whether `Bounded` quantifies over all real z or only some points.
