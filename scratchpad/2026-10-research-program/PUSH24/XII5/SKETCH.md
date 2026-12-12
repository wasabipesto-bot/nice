# XII-5 sketch: an effective classification lemma for long ends (2026-12-12 19:46 UTC)

Status: plan, not a proof. Sources: `ADVISOR/2026-12-12-c12-round3.*` (leads), `PUSH24/XII2/PROOF.md` §0 (definitions),
`DAN12/C12/SKETCH.md` (reduction).

## Objects

- b ≥ 3, m = b − 1, x a digit, s = x² mod m, X = x³, g = gcd(x², m), d = gcd(X, m), e(z) = exp(2πiz).
- **End.** J(x) (low end) and K(x) (high end) as in C12 / XII2 §0. An end of length E gives, after discarding the
  exceptional low position 0 resp. the leading zeros and the last unforced digits, at least E − 6 consecutive
  square positions and E − 6 consecutive cube positions whose digits are 2(E − 6) distinct values. Put
  T = ⌊(E − 5)/2⌋, so 2T − 1 ≤ E − 6.
- **Square progression.** On those positions the square digit is y_k ≡ A + l_k (mod b) with l_k = [l + k s]_m ∈ [0, m)
  (an AP mod m embedded in ℤ/b; to be re-derived for both ends and checked against long division).
- **Cube progression.** The cube digit is ⌊b{φ(j)}⌋ with φ(j) ≡ X·C(j,2)/m + X·j/m² + const (mod 1) on consecutive
  integers j (negative j at the low end).
- **Minorant.** f(z) = sinc²(2z)/(1 − 4z²): f ≤ 0 for |z| ≥ 1/2, f(0) = 1, f(n) = 0 (n ≠ 0); F = f̂ ≥ 0,
  supp F = [−2, 2], F(t) = (2 − |t| + sin(π|t|)/π)/4, F(0) = 1/2. Re-derive by convolution.
- **Median split.** i, j ∈ [0, T): a_i = [l + is]_m, b_j = [js]_m; choose I, J of size ⌈T/2⌉ on which a_i − b_j has a
  fixed sign; square weights = law of the position i − j with (i, j) uniform on I × J; V(h) its digit transform.
  Then |V| = |P||Q| and Σ_h F(h/b)|V(h)| ≤ b/⌈T/2⌉.
- **Cube sum.** U(h) = Σ_κ w_T(κ) e(h φ(j₀ + κ)), w_T(κ) = (T − |κ|)₊/T² (Fejér).
- **Certificate.** No square–cube coincidence ⇒ 1/2 − ε_b ≤ Σ_{0<|h|<2m} F(h/b)|V(h)||U(h)|, hence some
  1 ≤ h < 2m has |U(h)| ≥ δ_T := (1/2 − ε_b)/(b/⌈T/2⌉ − 1/2) ≈ T/(4m − T).
- **Inversion.** h/m = p/ℓ reduced, e₀ = gcd(ℓ, X), r = ℓ/e₀ (so r | m/d), a = pX/e₀. Expansion of e(aC(j,2)/r) into r
  characters of modulus 1/√r (shift 1/(2r) when r is even), proved by differencing (no Gauss-sum sign needed).
  Gives |U(h)| ≤ A_T(r) := √r·Σ_{r|k} w_T(k) ≤ (1 + r²/4T²)/√r (= √r/T for r ≥ T), and
  |U(h)| ≤ r^{3/2}/(T² sin²(π‖pX/(e₀m) + η‖)), η ∈ {0, 1/2}.
- **Conclusion.** r < R, and pX ≡ τ (mod e₀m) (or 2pX ≡ τ, r even) with |τ| ≤ H e₀ r^{3/4}, H ≈ Y/(π√δ), Y = m/T
  (my sin bound should improve the advisor's Y/(2√δ) by π/2).

## Lemma to prove

**Classification lemma.** For α ∈ {3/40, 1/10, 1/8, 1/30} and m ≥ B₁(α) (explicit, ≈ [(2/α)(8/α − 1)]²): if
J(x) ≥ αm or K(x) ≥ αm then (r, e₀, p) as above exist with r | m/d, r < R(α), and the congruence. For m/g prime this
is q < 2g, |τ| ≤ H g (q = p, r = 1). Composite: the same list (absolute bounds on q and τ, huge), plus the divisor-
cover criterion as a per-m sieve; quantify how large the list is.

Also: a large-m refinement for prime m (|U(m)| ≥ 1 − λ(m)), and the conjecture dichotomy: an end-passing pair has
both digits in 𝒞(α₂), or one digit has an end ≥ (1/5 − α₂)m (so lies in 𝒞(1/5 − α₂)); no upper bound on ends of
general slow classes is assumed.

## Dependency graph

digit formulas (y_k, φ) → minorant (F, Poisson) → certificate (needs square–cube distinctness only) ← median split +
mass bound (needs square–square distinctness) → |U(h)| ≥ δ → expansion lemma (|c_t| = 1/√r) → A_T bound (r < R) and
cosecant bound (τ) → class list. Subgroup mass (Poisson on nℤ) → cover criterion (composite only).

## Kill criteria

- any digit formula failing against long division / b-adic expansion;
- any counterexample to the mass bound, the subgroup bound, the expansion |c_t| = 1/√r, or the certificate
  (max_h |U(h)| < δ_T on a real collision-free end);
- the conclusion failing on a real digit with end ≥ αm for some m ≥ B₁ (cannot be tested there directly; tested
  below B₁ as "where it first holds empirically").

## Checks planned (check.py)

Exact/high-precision: F formula vs numerical integral; Poisson Σ_j F(z+j) = 1; digit formulas vs long division;
median split sign and mass bound on real digits (and adversarial APs); subgroup bound; expansion coefficients; A_T and
cosecant bounds vs exact U(h); certificate on real long ends; B₁/R/H arithmetic; composite example. Enumeration: every
base to ≥ 30,000 with a probe sieve (first square–cube collision inside the window costs ≈ 1/α steps per digit), every
digit with an end ≥ αm tested for membership.
