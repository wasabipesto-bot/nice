import Residues

/- Contributor: Lumen, model GPT-6. Full-period energy of quadratic rows. -/

namespace Lumen.Fejer
open Finset WeylTop

noncomputable def phase (θ β γ : ℝ) (x : ℤ) : ℝ :=
  θ * ((x : ℝ) * ((x : ℝ) - 1) / 2) + β * x + γ

noncomputable def row (θ β γ : ℝ) (z : ℤ) (T i : ℕ) : ℂ :=
  ∑ j ∈ range T, ee (phase θ β γ (z + i - j))

private noncomputable def corr (θ β γ : ℝ) (z : ℤ) (i j k : ℕ) : ℂ :=
  ee (phase θ β γ (z + i - j) - phase θ β γ (z + i - k))

private theorem expand_row (θ β γ : ℝ) (z : ℤ) (T i : ℕ) :
    ((‖row θ β γ z T i‖ ^ 2 : ℝ) : ℂ)
      = ∑ j ∈ range T, ∑ k ∈ range T, corr θ β γ z i j k := by
  rw [← Complex.normSq_eq_norm_sq, ← Complex.mul_conj]
  simp only [row, map_sum, sum_mul_sum, ee_mul_conj, corr]

private theorem corr_linear {r : ℕ} (hr : 0 < r) (a : ℤ) (β γ : ℝ) (z : ℤ)
    (i j k : ℕ) :
    corr ((a : ℝ) / r) β γ z i j k =
      ee (((a * ((k : ℤ) - j) : ℤ) : ℝ) * i / r) *
      ee ((a : ℝ) * ((k : ℝ) - j) * (2 * z - j - k - 1) / (2 * r) + β * ((k : ℝ) - j)) := by
  unfold corr phase
  simp only [div_mul_eq_mul_div]
  rw [F12.quad_diff (by positivity : (r : ℝ) ≠ 0) a β γ z i j k, ee_add]

theorem row_period {r : ℕ} (hr : 0 < r) (a : ℤ) (β γ : ℝ) (z : ℤ) (T i : ℕ) :
    ‖row ((a : ℝ)/r) β γ z T i‖ = ‖row ((a : ℝ)/r) β γ z T (i % r)‖ := by
  apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  apply Complex.ofReal_injective
  rw [expand_row, expand_row]
  refine sum_congr rfl fun j _ => sum_congr rfl fun k _ => ?_
  rw [corr_linear hr, corr_linear hr]
  have hper (n : ℤ) :
      ee ((n : ℝ) * i / r) = ee ((n : ℝ) * (i % r : ℕ) / r) := by
    have hi : (r : ℝ) * ((i / r : ℕ) : ℝ) + (i % r : ℕ) = i := by
      exact_mod_cast Nat.div_add_mod i r
    have he : (n : ℝ) * i / r = (n : ℝ) * (i % r : ℕ) / r +
        ((n * ((i / r : ℕ) : ℤ) : ℤ) : ℝ) := by
      rw [Int.cast_mul, Int.cast_natCast]
      field_simp
      linear_combination -(n : ℝ) * hi
    rw [he, ee_add, ee_intCast, mul_one]
  rw [hper]

private theorem corr_bound {r : ℕ} (hr : 0 < r) (a : ℤ)
    (ha : IsCoprime a (r : ℤ)) (β γ : ℝ) (z : ℤ) (j k : ℕ) :
    ‖∑ i ∈ range r, corr ((a : ℝ)/r) β γ z i j k‖ ≤
      (if j % r = k % r then (1 : ℝ) else 0) * r := by
  simp_rw [corr_linear hr]
  rw [← sum_mul, F12.sum_ee_full_period hr, norm_mul, norm_ee, mul_one]
  have he : (r : ℤ) ∣ a * ((k : ℤ) - j) ↔ j % r = k % r := by
    rw [show j % r = k % r ↔ j ≡ k [MOD r] from Iff.rfl, ← Int.natCast_modEq_iff,
      Int.modEq_iff_dvd]
    exact ⟨ha.symm.dvd_of_dvd_mul_left, fun hd => dvd_mul_of_dvd_right hd _⟩
  simp only [he]
  split <;> simp

theorem row_energy {r : ℕ} (hr : 0 < r) (a : ℤ) (ha : IsCoprime a (r : ℤ))
    (β γ : ℝ) (z : ℤ) (T : ℕ) :
    ∑ i ∈ range r, ‖row ((a : ℝ)/r) β γ z T i‖ ^ 2 ≤ energy r T * r := by
  let R := row ((a : ℝ)/r) β γ z T
  have hn : 0 ≤ ∑ i ∈ range r, ‖R i‖ ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
  change ∑ i ∈ range r, ‖R i‖ ^ 2 ≤ _
  rw [← Real.norm_of_nonneg hn, ← Complex.norm_real, Complex.ofReal_sum]
  unfold R
  simp_rw [expand_row]
  rw [sum_comm]
  rw [sum_congr rfl (fun j _ => sum_comm)]
  rw [← pairs r T hr, sum_mul]
  refine (norm_sum_le _ _).trans (sum_le_sum fun j _ => ?_)
  rw [sum_mul]
  exact (norm_sum_le _ _).trans (sum_le_sum fun k _ => corr_bound hr a ha β γ z j k)

theorem unnormalised {r : ℕ} (hr : 0 < r) (a : ℤ) (ha : IsCoprime a (r : ℤ))
    (β γ : ℝ) (z : ℤ) (T : ℕ) :
    ‖∑ i ∈ range T, row ((a : ℝ)/r) β γ z T i‖ ≤ energy r T * Real.sqrt r := by
  let R := row ((a : ℝ)/r) β γ z T
  have hper (i : ℕ) : ‖R i‖ = ‖R (i % r)‖ := row_period hr a β γ z T i
  have hn : 0 ≤ energy r T := sum_nonneg fun _ _ => sq_nonneg _
  refine (norm_sum_le (range T) R).trans ?_
  rw [sum_congr rfl (fun i _ => hper i), group r T hr (fun i => ‖R i‖)]
  apply (sq_le_sq₀ (by
    apply sum_nonneg
    intro i _
    have h : 0 ≤ weight r T i := by unfold weight; split <;> positivity
    exact mul_nonneg h (norm_nonneg _)) (by positivity)).mp
  refine (sum_mul_sq_le_sq_mul_sq _ (weight r T) (fun i => ‖R i‖)).trans ?_
  rw [mul_pow, Real.sq_sqrt (by positivity)]
  exact (mul_le_mul_of_nonneg_left (row_energy hr a ha β γ z T) hn).trans_eq (by ring)

#print axioms unnormalised
end Lumen.Fejer
