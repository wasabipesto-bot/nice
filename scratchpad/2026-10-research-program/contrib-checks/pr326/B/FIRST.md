# Pull request 326 (claim 325), referee B: first reading, before the contributed proofs

Written from the recorded text alone (`contrib/lumen/paired-heads/TRANSFER.md` §1, §2, §2.4; entries C4.37 and
C4.81 of `EXPERIMENTS.md`) and from the Lean definitions of C4.81 (`PTOrtho`, `PTParseval`, `PTGrid`, `PTWeights`,
`PTTest`) and of C4.78 (`box`, `height` in `shell-energy/SEShell.lean`), C4.77 (`weight` in
`far-intervals/FIPartition.lean`), C4.72 (`wave` in `first-derivative/KLCoefficient.lean`). Of 326 only the
statement lines (theorem heads and definitions) were read at this point.

## 1. The mean in the record's display (4)

(4): |E_t g_{J(t)}(z(t)) − Σ_J Pr(J) ∫ g_J(z) dz| ≪ b^(−5γi), for trigonometric polynomials g_J "on the
two-torus", coordinate degree ≤ 2D, sup norm ≤ 1. The integral is over the two-torus R²/Z² with its normalised Haar
measure (total mass one); identified with Lebesgue measure on any fundamental domain, e.g. [0,1)², area one. For a
polynomial g = Σ a_k e(k·z) it is a_(0,0) (the sentence "remove the constant coefficient" after (4) uses exactly
this). The first average E_t is over all grid points t = (j+ξ)/N in I = [1/2, 3/4) (one denominator, #I), J(t) the
partition interval containing t, Pr(J) = #J/#I ("Averages are over grid points unless specified").

## 2. `torusMean` as defined (C4.81)

`quadrature q f` = (Σ_{j ∈ {0..q−1}²} f(j₁/q, j₂/q)) / q² (as a complex number; at q = 0 the empty sum over 0 is 0
by Lean's convention). `torusMean f` = `limUnder atTop (q ↦ quadrature q f)`: the limit of the lower-left q × q
Riemann sums as q → ∞ through ALL naturals (not a subsequence). When that limit does not exist, `limUnder` still
returns an element of ℂ (Classical choice: `lim` is `Classical.epsilon` of "the filter is ≤ 𝓝 x"); nothing can be
proved about which element. So `torusMean f` carries meaning only for f whose Riemann sums converge, and it is the
integral only for f for which the lower-left Riemann sums converge to the integral. C4.81 proves convergence for
polynomials (`mean_limit`, `mean_poly`: torusMean(poly L a) = a(0,0)).

## 3. One mode: integral and grid mean (own derivation)

Integral. For integer k, ∫₀¹ e(kx) dx = [e(kx)/(2πik)]₀¹ = (e(k) − 1)/(2πik) = 0 if k ≠ 0 (e(k) = 1), and = 1 if
k = 0. On [0,1)² Fubini (bounded continuous integrand, finite measure) gives ∫ e(k₁x + k₂y) = I(k₁)·I(k₂) =
[k = (0,0)]. The half-open and the closed square differ by a null set: the same value. Negative k: the same formula.
A mode with one zero coordinate (k₁ ≠ 0, k₂ = 0): I(k₁)·1 = 0.

Grid mean. Σ_{j<q} e(kj/q) is a geometric sum in ζ = e(k/q): = q if q | k (ζ = 1), else (ζ^q − 1)/(ζ − 1) = 0
since ζ^q = e(k) = 1 and ζ ≠ 1. The q × q grid factors: Σ_{j₁,j₂} e((k₁j₁ + k₂j₂)/q) = S(k₁)S(k₂), so the grid mean
of mode k is 1 if q | k₁ and q | k₂, else 0. (q | 0 always; negative k the same.)

So grid mean = integral for mode k iff [q | k₁ ∧ q | k₂] = [k = 0], i.e. iff k = 0 or k is not in qZ².

Cutoff. By linearity, the grid mean equals the integral for EVERY g = Σ_{k ∈ [−L,L]²} a_k e(k·z) iff it does for
each mode of the box (take a = the indicator of k), iff the box contains no non-zero point of qZ², iff q > L (for
q ≥ 1): if q ≤ L then (q, 0) (also (−q,0), (0,q), (q,q), …) is in the box, its grid mean is 1 and its integral 0 —
the counterexample below the cutoff; if q > L every non-zero k in the box has some coordinate with 0 < |k_i| ≤ L < q,
not divisible by q. The exact set is {q ∈ ℕ : q > L} (q ≥ 1 understood).
Edges: L = 0: box {(0,0)}, every q ≥ 1 is exact. q = 1: one node (0,0), grid mean of g is g(0,0) = Σ a_k; exact for
every g iff L = 0. q = L: fails (mode (L,0)), so "q ≥ L" is false for L ≥ 1. q = 0: `quadrature 0 g` = 0 while the
integral is a(0,0): the equality "for every a" is false, and L < 0 is false, so an "iff" stated with q = 0 allowed
would still hold (the hypothesis 0 < q in such an iff would be room, not needed).
"For every g" must quantify over all coefficient families a : ℤ² → ℂ (a statement about the class); for one g the
equality can hold below the cutoff (e.g. a(q,0) = 0, or a = 0).

## 4. What replacing the limit by the integral in (4) needs

`equation_four` (C4.81): under hb, hc, hγ, hgap, hi, hid, hdb, hN, hA : Bounded (cells) (2·cutoff) A, any real ξ,
‖observed(level, N, ξ, width)(j ↦ poly (2·cutoff)(A j)) − target(cells, N, ξ, width)(j ↦ torusMean(poly ...(A j)))‖
≤ b^(−5γi). To replace torusMean(poly L (A j)) by ∫_{[0,1)²} poly L (A j) with nothing else changed it suffices to
prove, for every L and every a, torusMean(poly L a) = ∫_{[0,1)²} poly L a (Bochner, Lebesgue measure restricted),
and rewrite under the `target` sum: the same hypotheses, the same `observed`, the same weights `weight ξ N w i` =
#J_i/#I, the same right side. Given `mean_poly` it is enough to show ∫_{[0,1)²} poly L a = a(0,0): linearity of the
integral over the finite box (needs integrability of each term: continuous on a finite-measure set), plus §3.
Integrability must be proved (a Bochner integral of a non-integrable function is 0 in Lean, so an unproved
integrability would silently break linearity). The "area one" must come from volume([0,1)²) = 1 for the product
Lebesgue measure on ℝ × ℝ.

## 5. Where a formal statement could fall short (points to check)

- `mean` over a set other than [0,1)², or with a different measure (not area one), or integrability assumed.
- `sharp`: the quantifier ("∀ a" inside the iff, not ∃ or one fixed a); the edge q = L; the hypothesis 0 < q;
  the box convention `box (L+1)` = [−L, L]² (C4.78: Icc (−(K−1)) (K−1) squared, K = L + 1).
- `grid_sum` without the hypothesis p ∈ box (L+1) would be false (p = (q,0)).
- `integral_four`: any change of hypotheses, of `observed`, of the weights, of the degree 2·cutoff, or of the error.
- `identification` is a statement about polynomials only; for a general f, `torusMean` may not be the integral
  (grid means converging to another value, e.g. the indicator of rational x: grid means 1, integral 0) or not exist.
- Lean's q = 0, L = 0 conventions.
