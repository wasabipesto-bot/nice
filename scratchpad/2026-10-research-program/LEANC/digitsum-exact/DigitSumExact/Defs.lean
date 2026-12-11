import DigitSumCore.Basic
import DigitSumCore.Exponents
import WeylTop.Expo

/-!
# The definitions of the exact package (BLUEPRINT §2.10; PROOF §0.1, §0.3, §0.4)

`lam` (λ_b), `x0` (x₀(g)), `B0` (B₀(d)), the parameters of §0.3 (`Params`, `params`), `epsU`
(ε_U*(N)), `cen` (c_N), `sig2` (σ_N²), `uB`, `nuP`, `nuM` (u, ν₊, ν₋), `epsB` (ε(b, w, s)), `height`
(H of Theorem C) and the hypotheses of Theorem B (`HypB`). Text of `Scratch/Defs.lean` verbatim;
`gE` is the core's (`DigitSumCore/Exponents.lean`).
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `λ_b = max_{p ∣ b} ln b / (v_p(b) ln p)` (PROOF §0.1) -/
noncomputable def lam (b : ℕ) : ℝ :=
  if h : 1 < b then b.primeFactors.sup' (Nat.nonempty_primeFactors.mpr h)
    fun p => Real.log b / (b.factorization p * Real.log p) else 1

/-- `x₀(g)`: the zero of `x − 3g·ln(x + 4)` on `(3g − 4, ∞)` (characterised by `x0_spec`) -/
noncomputable def x0 (g : ℝ) : ℝ := sInf {x : ℝ | 3 * g - 4 < x ∧ 0 ≤ x - 3 * g * Real.log (x + 4)}

/-- `B₀(d) = max(e^{x₀(g)}, 2^{2a+c+4}, e^{40})` (PROOF §0.3) -/
noncomputable def B0 (d : ℕ) : ℝ :=
  max (Real.exp (x0 (gE d))) (max ((2 : ℝ) ^ (2 * expA d + expC d + 4)) (Real.exp 40))

/-- the parameters of §0.3 -/
structure Params where
  (m₀ K₁ K₂ D Wlow : ℕ) (τ₁ Y cρ : ℝ)

/-- the parameters of §0.3 for `d, b, a', κ₀, A` -/
noncomputable def params (d b a' κ₀ : ℕ) (A : ℝ) : Params :=
  let g := gE d
  let m₀ := ⌈1.8 * A + (2 * a' + κ₀ : ℝ) / (2 * g)⌉₊ + 4
  let K₁ := expE d * m₀ + a' + 1
  let K₂ := expF d * m₀ + κ₀ + 1
  let τ₁ : ℝ := (2 * a' + κ₀ + 2 : ℝ) / (3 * g)
  let Y : ℝ := m₀ / 3 + 1.2 * A + 2 + τ₁
  let cρ : ℝ := 17 * Y
  let D := ⌈lam b * K₁⌉₊ + K₂ + a' + ⌈2.2 * A + (m₀ : ℝ) / 3⌉₊ + 4
  { m₀ := m₀, K₁ := K₁, K₂ := K₂, D := D, τ₁ := τ₁, Y := Y, cρ := cρ,
    Wlow := 2 * D + (K₁ + 2) * ⌈cρ * Real.logb 2 b⌉₊ }

/-- `ε_U*(N)` (PROOF §0.1) -/
noncomputable def epsU (N : ℕ) : ℝ :=
  0.2001 / N + (1 + 0.7237 * Real.sqrt N) * Real.exp (-0.4111 * N)
    + 0.7237 * Real.sqrt N * 2 ^ (1 - (N : ℤ)) / (N - 1)

/-- `c_N = N(b − 1)/2` -/
noncomputable def cen (b N : ℕ) : ℝ := N * ((b : ℝ) - 1) / 2
/-- `σ_N² = N(b² − 1)/12` -/
noncomputable def sig2 (b N : ℕ) : ℝ := N * ((b : ℝ) ^ 2 - 1) / 12

/-- `u = y₀²/(2σ_N²)`, `y₀ = s − c_w`, `N = w − 2D` -/
noncomputable def uB (b w D : ℕ) (s : ℤ) : ℝ := (s - cen b w) ^ 2 / (2 * sig2 b (w - 2 * D))
/-- `ν₊ = |y₀|X/σ_N²`, `X = D(b − 1)` -/
noncomputable def nuP (b w D : ℕ) (s : ℤ) : ℝ :=
  |s - cen b w| * (D * ((b : ℝ) - 1)) / sig2 b (w - 2 * D)
/-- `ν₋ = (2|y₀|X + X²)/(2σ_N²)` -/
noncomputable def nuM (b w D : ℕ) (s : ℤ) : ℝ :=
  (2 * |s - cen b w| * (D * ((b : ℝ) - 1)) + (D * ((b : ℝ) - 1)) ^ 2) / (2 * sig2 b (w - 2 * D))
/-- `ε(b, w, s)` (PROOF §0.3) -/
noncomputable def epsB (b w D : ℕ) (s : ℤ) : ℝ :=
  (Real.exp (nuP b w D s) - Real.exp (-nuM b w D s) + 2 * epsU (w - 2 * D) * Real.exp (uB b w D s))
    / (Real.exp (-nuM b w D s) - epsU (w - 2 * D) * Real.exp (uB b w D s))

/-- `H = max(1, |γ₀|, …, |γ_{d−1}|)` (PROOF §0.4) -/
noncomputable def height (P : ℤ[X]) : ℕ := max 1 ((range P.natDegree).sup fun i => (P.coeff i).natAbs)

/-- what `height` is (F5) -/
theorem height_spec (P : ℤ[X]) :
    1 ≤ height P ∧ ∀ i < P.natDegree, |P.coeff i| ≤ (height P : ℤ) := by
  refine ⟨le_max_left _ _, fun i hi => ?_⟩
  have h1 : (P.coeff i).natAbs ≤ (range P.natDegree).sup fun i => (P.coeff i).natAbs :=
    Finset.le_sup (f := fun i => (P.coeff i).natAbs) (Finset.mem_range.mpr hi)
  have h2 : (P.coeff i).natAbs ≤ height P := h1.trans (le_max_right _ _)
  rw [Int.abs_eq_natAbs]
  exact_mod_cast h2

/-- the hypotheses of Theorem B (PROOF §0.3) -/
structure HypB (d b a' κ₀ w M : ℕ) (A : ℝ) (P : ℤ[X]) (m₁ : ℤ) : Prop where
  hd : 2 ≤ d
  hb : B0 d ≤ b
  PD : PolyData b w d a' κ₀ P m₁ M
  hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d
  hA : 1 ≤ A
  hw : (params d b a' κ₀ A).Wlow ≤ w ∧ (w : ℝ) ≤ (b : ℝ) ^ A

end DigitSum
