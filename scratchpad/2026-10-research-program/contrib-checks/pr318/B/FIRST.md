# PR 318, referee B: FIRST.md (written before reading the contributed argument beyond its statements)

Read so far: `TRANSFER.md` §§1-4, C4.37 in EXPERIMENTS.md, the definitions (`InSquare`, `Flat`, `test`,
`UnitTest`, `child`, `average`, `residual`, `differenceTest`, `address`, `combine`, `point`, `nodes`,
`empirical`, `window`, `sample`, `level`, `splitIndex`, `cutoff`, `Shift.digits`, `Shift.bounded`, `Shift.W`,
`meanShift`, `Regular`, `Small`), the statements (only) of `root_loss`, `combine`, `paired`, `prepared_test`,
`split_gap`, `Shift.translation`, `Shift.compare`, `translated_test`, `translated_square`, `record_params`,
`step_size`, `steps`, `Params`. Not yet read: NOTES.md, proofs, check.py, issue 317.

## 1. Display (5), word for word (§3, first paragraph)

"Let G(t) be any complex test bounded by one depending only on the first r digits in the two slots. Let φ(z)
be bounded by one and constant on the half-open squares of side b^(−m). Let Πφ be its average on each parent
square of side b^(1−m). With f = φ − Πφ we prove |E_t G(t) f(z(t))| ≪ b^(−γi/2)."  (5)

## 2. In my own symbols

- Parameters (§1): integer b; 0 < c < 1/4, γ > 0, 100γ < min(c, 1 − 4c); T ≤ i ≤ d ≤ b/10 with T = ⌈100/γ⌉;
  N ≥ b^((1−c+6γ)d); 0 ≤ ξ < 1; "b sufficiently large"; m = ⌊ci⌋, r = i − m, R = b^r.
- Sample: W = {j ∈ ℤ : t_j = (j+ξ)/N ∈ [1/2, 3/4)}, uniform (count) measure; E_t = (1/#W)Σ_{j∈W}.
- z(t) = (R t² mod 1, R t³ mod 1) ∈ [0,1)².
- Multiplier: G(t) = U(k(t)), k(t) = (⌊R t²⌋, ⌊R t³⌋). Since t ∈ [1/2,3/4) gives t², t³ ∈ [1/8, 9/16),
  ⌊R t²⌋ ∈ [0, R) is exactly the integer formed by the first r fractional base-b digits of t² (floor at
  terminating expansions, as §1 says). So "depends only on the first r digits in the two slots" = "is a
  function of k(t)". |G| ≤ 1 is needed only at the realized k(t_j), j ∈ W (wider hypothesis, same statement).
  U complex. No other dependence on t.
- Test: φ : [0,1)² → ℂ, |φ| ≤ 1, constant on each half-open child Q_a = [a₁b^(−m), (a₁+1)b^(−m)) ×
  [a₂b^(−m), (a₂+1)b^(−m)), 0 ≤ a_l < b^m (the floor convention: φ(z) depends only on ⌊b^m z⌋).
- Parent: P_u of side b^(1−m), u = ⌊b^(m−1) z⌋; it is the union of the b² children a = b·u + e, e ∈ [0,b)².
  Πφ(z) = (area of P_u)^(−1) ∫_{P_u} φ = b^(−2) Σ_e φ|_{Q_{bu+e}} for flat φ.
- Difference taken: f(z) = φ(z) − Πφ(z) (the test minus its parent AREA average). f has area mean zero on
  each parent, |f| ≤ 2, f constant on children.
- Claim: |E_t U(k(t)) f(z(t))| ≤ C b^(−γi/2), C depending at most on c, γ ("constants may depend on c, γ"),
  for b ≥ b₀(c, γ), uniformly in ξ, N, d, i in range, U, φ (§1: "uniformly in all other parameters").
- Lean's `paired` (statement): the same left side with Πφ replaced by the equal-weight mean over the b² child
  LOWER-LEFT CORNERS φ((b u₁ + e₁)/b^m, (b u₂ + e₂)/b^m), u = address(b^(m−1), z); constant
  C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837) (absolute: wider than the record), for EVERY b ≥ 2 meeting the
  range hypotheses (no "b sufficiently large"), any real ξ (wider: record 0 ≤ ξ < 1), U bounded only on
  realized pairs. C₀ numerically ≈ 96 + 125.66 + 710.6 + √(157.9 + 3217 + 837) ≈ 997.2 (to be recomputed).

## 3. How the record derives (5) (three ingredients)

(a) Smoothing error: replace f by F = f * (F_D ⊗ F_D); change of E_t G·f at most O(b^(−γi/2)), from the
    strip estimate of §2.4 (ρ = b^(−m−γi/2); away from b^(−m)-lines a move ≤ ρ leaves f unchanged) and the
    kernel tail O(1/(Dρ)). This is the term that sets the exponent γi/2. ‖F‖∞ ≤ 2, ‖∇F‖ ≪ D.
(b) Translation of the sample: average over shifts j → j+h, 0 ≤ h < H = ⌊b^(−γi)/β⌋: end loss O(H/N), the
    change of G (prefix digits change only near strips of width 4b^(−γi): probability O(b^(−γi))), the
    Taylor error O(D b^(−2γi)/R); so E_t G F(z) = E_t G A(t, z(t)) + O(b^(−γi)).
(c) Bound for the translated average: Cauchy-Schwarz, |E_t G A|² ≤ E_t|A|², then freeze/(4)/unfreeze, (6),
    low modes O(b^(2−2m/3)), high modes O(b^(−γi)); square root: O(b^(−γi/2)).
Sum: (a) + (b) + √(c²) ≪ b^(−γi/2). In Lean the inputs are (a) `prepared_test` (C4.88, finite node
smoother, bound (64+36π²)b^(−γi/2)), (b) `Shift.translation` (316, (32+40π+36π²)b^(−γi)), (c)
`translated_test` (314, square ≤ (16π²+1024π+837)b^(−3γi)). The combination needs b^(−γi) ≤ b^(−γi/2) and
√(C b^(−3γi)) ≤ √C b^(−γi/2): both need b ≥ 1 and γi ≥ 0.

## 4. Finite statement equivalent to (5) with the corner mean

|(1/#W) Σ_{j∈W} U(k_j) [φ(z_j) − b^(−2) Σ_{e∈[0,b)²} φ(((b u_{j,1}+e₁)/b^m, (b u_{j,2}+e₂)/b^m))]| ≤ C b^(−γi/2),
u_j = ⌊b^(m−1) z_j⌋. Agreement with the area form, pointwise for every z ∈ [0,1)², needs:
- m ≥ 1 (so the parent side b^(1−m) ≤ 1, parents tile [0,1)², and b^(m−1) is an integer; Lean's natural
  subtraction m − 1 would make m = 0 the same as m = 1);
- φ constant on the half-open children in the SAME convention in which the corner is taken: children closed on
  the left and bottom, open on the right and top (floor convention); the lower-left corner (b u + e)/b^m lies in
  Q_{bu+e}, so φ(corner) is the child's value; the b children per side have equal area b^(−2m), so the area
  mean is the equal-weight mean of child values;
- with the opposite convention ((·,·] squares, ceilings) the lower-left corner lies in the neighbouring child
  (or, at e = 0, in the neighbouring parent, or at u = 0 outside [0,1)² on the torus wrap), and the corner mean
  is wrong; corners at the upper right would then be needed;
- φ need only be defined on [0,1)²: all corners lie in [0,1)² (coordinates ≤ (b^m − 1)/b^m).
- For φ NOT constant on children the corner mean and the area mean differ in general (the corner mean reads
  one point per child).

## 5. Hypotheses without which (5) must fail

- Test not flat at b^(−m): φ = indicator of the finite set {z_j : j ∈ W} minus nothing; U ≡ 1. Then the area
  average is 0 (finite set), E_t φ(z(t)) = 1, so the area form fails; for the corner form take the set of z_j
  that are not child corners (all of them generically): corner mean 0, left side 1. Any b, i, N.
- Multiplier reading the child digit (digit r+m of t² and of t³, i.e. the m-th digit of z): for even b take
  φ(z) = (−1)^{(m-th digit of z₁)} (constant on children, Πφ = 0 since b/2 even and b/2 odd digits), and
  G(t) = φ(z(t)): |G| ≤ 1, G f = φ² = 1, left side 1. At m = 1 this G reads exactly ONE digit beyond the
  prefix, so already one extra digit breaks (5) at m = 1. At m ≥ 2 a multiplier reading one digit beyond the
  prefix reads a parent-level digit of z; the record's translation step would survive it (the digit changes on
  a strip of width ~4b^(−γi) around b^(−1)ℤ, probability O(b^(1−γi)) — my expectation, not in the record), but
  neither (5) nor Lean's `paired` covers it (Lean's U sees only `digits R t`).
- U unbounded on realized pairs: U = M·conj(f(z)) is not of prefix form; with prefix form U = M constant and
  φ with E f(z) ≠ 0 on a small sample the left side scales with M. Dropping `bounded` must fail.

## 6. Degenerate cases

m = 1 (parent = whole square, Πφ = global mean, Lean address(1, z) = (0, 0)); m = 0 (Lean: b^(0−1) = 1, the
same as m = 1; outside the range since m ≥ 1 by `split_gap`); a sample point on a child or parent line or at a
corner (floor convention assigns it right/up: must be tested); a coordinate of R t² with a terminating
expansion (R t² ∈ ℤ: z = 0, k = R t²; Lean's floor agrees with §1); b = 2 (4 children; parity obstruction
works); complex φ and U (norms only); constant φ (f ≡ 0, left side 0); negative ξ and ξ ≥ 1 (Lean allows any
real ξ; the window shifts; the record has 0 ≤ ξ < 1); small i, m, N are outside the large-scale hypotheses and
test conventions only. The record's range (b ≥ 500,010, i ≥ 50,001 per the assignment) cannot be enumerated.

## 7. Where I expect a formal statement of this shape to be weakest

The corner identification (off Lean by the notes' own account); whether the multiplier hypothesis of
`prepared_test` (∀ j ∈ W, ‖G j‖ ≤ 1 with G : ℤ → ℂ) is fed G j = U(digits R (sample ξ N j)) and whether
`test W Z G f` with Z = `points R N ξ` equals `empirical N ξ (U∘digits·f∘torus∘curve)` (same W, same division,
same order of sample and torus); whether `translated_test`'s U : ℝ → ℂ is instantiated as t ↦ U(digits R t)
with its hypothesis on `sample ξ N j` (the same points); whether H in 316 is the `steps` H of 314 and its
step hypothesis H·(R/N) ≤ b^(−γi) follows from `step_size` (G⁻¹ with G = b^(γi): b^(γi)⁻¹ = b^(−γi) as reals);
whether the polynomial in 316 (poly D a, Small, Regular) is the F of 314 (smooth q D f) via `prepared_test`'s
equality F = smooth q D f; the sign conventions in `combine` (p − a vs a − p).
