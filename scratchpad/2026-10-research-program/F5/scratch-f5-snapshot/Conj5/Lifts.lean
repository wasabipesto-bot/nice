import Conj5.Compare

/-!
# The choice of lifts (BLUEPRINT-F5 §4.13, module `Lifts`; PROOF Lemma 7.4, via F5-D5)

The lifts are parametrised by their differences `Δ_i ∈ [0, 4p)` (independent coordinates), the second moment is an
exact identity of finite sums, and "some `Δ` has `Σ_τ (X_τ − X̄_τ)² < (ηm)²`" replaces Chebyshev + union bound.
No measure theory.
-/

namespace Conj5

open Finset

variable {b : ℕ}

/-- **the averaging lemma** (finite pigeonhole on a sum of squares) -/
theorem exists_small_of_sum_sq {Ω T : Type*} [Fintype Ω] [Nonempty Ω] (X : T → Ω → ℚ) (s : Finset T)
    (B ε : ℚ) (hε : 0 < ε) (hsum : ∑ ω, ∑ τ ∈ s, X τ ω ^ 2 ≤ Fintype.card Ω * B) (hB : B < ε ^ 2) :
    ∃ ω, ∀ τ ∈ s, |X τ ω| < ε := by
  by_contra hcon
  push_neg at hcon
  have h1 : ∀ ω, ε ^ 2 ≤ ∑ τ ∈ s, X τ ω ^ 2 := by
    intro ω
    obtain ⟨τ, hτ, hle⟩ := hcon ω
    have h2 : ε ^ 2 ≤ |X τ ω| ^ 2 := pow_le_pow_left₀ hε.le hle 2
    rw [sq_abs] at h2
    exact h2.trans (Finset.single_le_sum (f := fun τ => X τ ω ^ 2) (fun i _ => sq_nonneg _) hτ)
  have h3 : ∑ _ω : Ω, ε ^ 2 ≤ ∑ ω, ∑ τ ∈ s, X τ ω ^ 2 := Finset.sum_le_sum (fun ω _ => h1 ω)
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at h3
  have hc : (0 : ℚ) < Fintype.card Ω := by exact_mod_cast Fintype.card_pos
  have : (Fintype.card Ω : ℚ) * ε ^ 2 ≤ Fintype.card Ω * B := h3.trans hsum
  have : ε ^ 2 ≤ B := le_of_mul_le_mul_left this hc
  linarith

/-- **the second moment of a sum of independent coordinates** (exact) -/
theorem sum_sq_indep {N m : ℕ} (hN : 1 ≤ N) (f : ℕ → Fin N → ℚ) (hf : ∀ i < m, ∑ a, f i a = 0) :
    ∑ Δ : Fin m → Fin N, (∑ i : Fin m, f i (Δ i)) ^ 2
      = (N : ℚ) ^ (m - 1) * ∑ i ∈ range m, ∑ a, f i a ^ 2 := by
  sorry

/-- lifts from differences: `L_0 = 0`, `L_i ≡ L_{i−1} − Δ_i (mod 4p)` -/
def liftOf (b : ℕ) (Δ : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | i + 1 => (liftOf b Δ i + 4 * (b - 1) - Δ (i + 1) % (4 * (b - 1))) % (4 * (b - 1))

theorem liftOf_lt {b : ℕ} (hb : 3 ≤ b) (Δ : ℕ → ℕ) (i : ℕ) : liftOf b Δ i < 4 * (b - 1) := by
  cases i with
  | zero => simp [liftOf]; omega
  | succ i => exact Nat.mod_lt _ (by omega)

theorem liftOf_diff {b : ℕ} (hb : 3 ≤ b) (Δ : ℕ → ℕ) {i : ℕ} (hi : 1 ≤ i) :
    (liftOf b Δ (i - 1) + 4 * (b - 1) - liftOf b Δ i) % (4 * (b - 1)) = Δ i % (4 * (b - 1)) := by
  sorry

/-- **Lemma 7.4**: if `m > 3b·C(b+3, 3)/η²` there are lifts satisfying `(Lift_η)` -/
theorem lifts_exist {ns M₀ m : ℕ} (hb : 20 ≤ b) (hm : m = 2 * (b - 2) * M₀) (hm8 : 8 ≤ m) (Hc : ℕ)
    (η : ℚ) (hη : 0 < η) (hmη : 3 * b * ((b + 3).choose 3 : ℚ) < η ^ 2 * m) :
    ∃ L : ℕ → ℕ, (∀ i, L i < 4 * (b - 1)) ∧ LiftOk ns b m (macroOf b (designStrs b M₀) L Hc) η := by
  sorry

/-- Lemma 7.4 for `b − 1` prime: no lifts are needed (orbit identity); not used by `conj5` (b − 1 composite
occurs), kept as the first deliverable's statement -/
theorem lifts_prime {ns M₀ m : ℕ} (hb : 20 ≤ b) (hp : (b - 1).Prime) (hm : m = 2 * (b - 2) * M₀) (hm8 : 8 ≤ m)
    (Hc : ℕ) : LiftOk ns b m (macroOf b (designStrs b M₀) (fun _ => 0) Hc) 0 := by
  sorry

end Conj5
