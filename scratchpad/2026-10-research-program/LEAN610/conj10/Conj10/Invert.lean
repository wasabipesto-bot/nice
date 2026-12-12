import Conj10.Expand

/-!
# `Conj10.Invert`: from the characteristic functions to the point count
(BLUEPRINT-10 §6.8; PROOF §8, first half; D7)

Milestone T4. Proved by runner T4.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- the model's count at `v`: `Σ_{n∈A_b} P(Bin(b − 4D, 1/2) = v − S_edge(n))` -/
noncomputable def qmod10 (b w₂ w₃ D N₁ M v : ℕ) : ℝ :=
  ∑ t ∈ (range M).filter (Cong b N₁),
    if Sedge b w₂ w₃ D N₁ t ≤ v then
      ((b - 4 * D).choose (v - Sedge b w₂ w₃ D N₁ t) : ℝ) / 2 ^ (b - 4 * D) else 0

/-- `e(x)^k = e(kx)` (restated: private in the core's `Fourier`) -/
private theorem ee_pow_nat (x : ℝ) (k : ℕ) : ee x ^ k = ee ((k : ℝ) * x) := by
  induction k with
  | zero => simp [ee]
  | succ k ih => rw [pow_succ, ih, ← ee_add]; congr 1; push_cast; ring

theorem chi10_coeff {b w₂ w₃ N₁ M : ℕ} (hw : w₂ + w₃ = b) (θ : ℝ) :
    chi10 b w₂ w₃ N₁ M θ = ∑ v ∈ range (b + 1),
      ((((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = v)).card : ℝ) : ℂ)
        * ee (θ * v) := by
  have hmaps : ∀ t ∈ (range M).filter (Cong b N₁), Scnt b w₂ w₃ N₁ t ∈ range (b + 1) :=
    fun t _ => mem_range.2 (Nat.lt_succ_of_le (Scnt_le hw t))
  have hf := sum_fiberwise_of_maps_to' hmaps (fun v : ℕ => ee (θ * (v : ℝ)))
  unfold chi10
  rw [← hf]
  refine sum_congr rfl fun v _ => ?_
  rw [sum_const, nsmul_eq_mul, filter_filter]
  push_cast
  ring

theorem mu_pow (θ : ℝ) (N : ℕ) :
    mu θ ^ N = ∑ y ∈ range (N + 1), (((N.choose y : ℝ) / 2 ^ N : ℝ) : ℂ) * ee (θ * y) := by
  unfold mu
  rw [div_pow, add_comm, add_pow, sum_div]
  refine sum_congr rfl fun y _ => ?_
  rw [one_pow, mul_one, ee_pow_nat]
  push_cast
  rw [mul_comm θ]
  ring

/-- the shift `v = e + y` of a coefficient sequence supported on `[0, N]` inside `range (b + 1)` -/
theorem sum_shift_coeff {N e b : ℕ} (he : e + N ≤ b) (F : ℕ → ℝ) (hF : ∀ y, N < y → F y = 0)
    (g : ℕ → ℂ) :
    ∑ y ∈ range (N + 1), (F y : ℂ) * g (e + y)
      = ∑ v ∈ range (b + 1), ((if e ≤ v then F (v - e) else 0 : ℝ) : ℂ) * g v := by
  obtain ⟨K, hK⟩ : ∃ K, b + 1 = e + ((N + 1) + K) := ⟨b - e - N, by omega⟩
  rw [hK, sum_range_add _ e, sum_range_add _ (N + 1) K]
  have h0 : ∑ x ∈ range e, ((if e ≤ x then F (x - e) else 0 : ℝ) : ℂ) * g x = 0 := by
    refine sum_eq_zero fun x hx => ?_
    have : ¬ e ≤ x := by have := mem_range.1 hx; omega
    simp [this]
  have h1 : ∑ x ∈ range K, ((if e ≤ e + (N + 1 + x) then F (e + (N + 1 + x) - e) else 0 : ℝ) : ℂ)
      * g (e + (N + 1 + x)) = 0 := by
    refine sum_eq_zero fun x _ => ?_
    simp only [show e ≤ e + (N + 1 + x) by omega, ↓reduceIte, Nat.add_sub_cancel_left,
      hF (N + 1 + x) (by omega), Complex.ofReal_zero, zero_mul]
  rw [h0, h1, zero_add, add_zero]
  refine sum_congr rfl fun y _ => ?_
  have : e ≤ e + y := by omega
  simp only [this, ↓reduceIte, Nat.add_sub_cancel_left]

theorem chiM10_coeff {b w₂ w₃ D N₁ M : ℕ} (hD : 4 * D ≤ b) (θ : ℝ) :
    chiM10 b w₂ w₃ D N₁ M θ
      = ∑ v ∈ range (b + 1), (qmod10 b w₂ w₃ D N₁ M v : ℂ) * ee (θ * v) := by
  unfold chiM10 qmod10
  simp_rw [Complex.ofReal_sum, sum_mul]
  rw [sum_comm]
  refine sum_congr rfl fun t _ => ?_
  set e := Sedge b w₂ w₃ D N₁ t with he
  have hle : e + (b - 4 * D) ≤ b := by have := Sedge_le b w₂ w₃ D N₁ t; omega
  have key := sum_shift_coeff hle (fun y => ((b - 4 * D).choose y : ℝ) / 2 ^ (b - 4 * D))
    (fun y hy => by simp [Nat.choose_eq_zero_of_lt hy]) (fun v => ee (θ * v))
  rw [← key, mu_pow, sum_mul]
  refine sum_congr rfl fun y _ => ?_
  rw [mul_assoc, ← ee_add]
  congr 2
  push_cast
  ring

theorem inversion10 {b w₂ w₃ D N₁ M : ℕ} (hw : w₂ + w₃ = b) (hD : 4 * D ≤ b) (E : ℝ)
    (hE : ∀ θ : ℝ, ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ D N₁ M θ‖ ≤ E) (s : ℕ) (hs : s ≤ b) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = s)).card : ℝ)
      - qmod10 b w₂ w₃ D N₁ M s| ≤ E := by
  have hcs := coeff_extract (b + 1)
    (fun v => (((((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = v)).card : ℝ)
      - qmod10 b w₂ w₃ D N₁ M v : ℝ) : ℂ)) E (by omega) ?_ s (by omega)
  · simpa only [Complex.norm_real, Real.norm_eq_abs] using hcs
  · intro k _
    have h1 := chi10_coeff (N₁ := N₁) (M := M) hw ((k : ℝ) / ((b + 1 : ℕ) : ℝ))
    have h2 := chiM10_coeff (w₂ := w₂) (w₃ := w₃) (N₁ := N₁) (M := M) hD
      ((k : ℝ) / ((b + 1 : ℕ) : ℝ))
    have harg : ∀ v : ℕ, (k : ℝ) / ((b + 1 : ℕ) : ℝ) * (v : ℝ)
        = (k : ℝ) * (v : ℝ) / ((b + 1 : ℕ) : ℝ) := fun v => by ring
    simp only [harg] at h1 h2
    have : ∑ v ∈ range (b + 1),
        (((((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = v)).card : ℝ)
          - qmod10 b w₂ w₃ D N₁ M v : ℝ) : ℂ) * ee ((k : ℝ) * v / ((b + 1 : ℕ) : ℝ))
        = chi10 b w₂ w₃ N₁ M ((k : ℝ) / ((b + 1 : ℕ) : ℝ))
          - chiM10 b w₂ w₃ D N₁ M ((k : ℝ) / ((b + 1 : ℕ) : ℝ)) := by
      rw [h1, h2, ← sum_sub_distrib]
      refine sum_congr rfl fun v _ => ?_
      rw [Complex.ofReal_sub, sub_mul]
    rw [this]
    exact hE _

end Conj10
