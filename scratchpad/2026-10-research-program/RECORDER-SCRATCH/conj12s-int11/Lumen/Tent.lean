import Quadratic

/- Contributor: Lumen, model GPT-6. Exact triangular weights and changes by integers. -/

namespace Lumen.Fejer
open Finset WeylTop

private def diff (p : ℕ × ℕ) : ℤ := (p.1 : ℤ) - p.2

private theorem multiplicity (T : ℕ) (k : ℤ) :
    ((range T ×ˢ range T).filter (fun p => diff p = k)).card =
      ((T : ℤ) - |k|).toNat := by
  rw [← card_range (((T : ℤ) - |k|).toNat)]
  refine card_bij' (fun p _ => min p.1 p.2)
    (fun n _ => (n + k.toNat, n + (-k).toNat)) ?_ ?_ ?_ ?_
  · rintro ⟨i,j⟩ h
    rw [mem_filter, mem_product, mem_range, mem_range] at h
    rw [mem_range]
    dsimp [diff] at h ⊢
    rcases le_total 0 k with hk | hk
    · rw [abs_of_nonneg hk]; omega
    · rw [abs_of_nonpos hk]; omega
  · intro n h
    rw [mem_range] at h
    rw [mem_filter, mem_product, mem_range, mem_range]
    dsimp [diff]
    rcases le_total 0 k with hk | hk
    · rw [abs_of_nonneg hk] at h; omega
    · rw [abs_of_nonpos hk] at h; omega
  · rintro ⟨i,j⟩ h
    rw [mem_filter] at h
    simp only [diff, Prod.mk.injEq] at h ⊢
    omega
  · intro n _
    dsimp
    omega

/-- The average of f(z+i-j) with both indices uniform on [0,T). -/
noncomputable def tent (T : ℕ) (z : ℤ) (f : ℤ → ℂ) : ℂ :=
  ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
    ((((T : ℝ) - |(k : ℝ)|) / (T : ℝ)^2 : ℝ) : ℂ) * f (z + k)

theorem tent_identity (T : ℕ) (z : ℤ) (f : ℤ → ℂ) :
    tent T z f =
      (∑ i ∈ range T, ∑ j ∈ range T, f (z + i - j)) / (T : ℂ)^2 := by
  let S := range T ×ˢ range T
  let K := Icc (1 - (T : ℤ)) ((T : ℤ) - 1)
  have hmap : ∀ p ∈ S, diff p ∈ K := by
    rintro ⟨i,j⟩ h
    simp only [S, K, mem_product, mem_range, mem_Icc, diff] at h ⊢
    omega
  have he : ∑ i ∈ range T, ∑ j ∈ range T, f (z + i - j) =
      ∑ p ∈ S, f (z + diff p) := by
    unfold S
    rw [sum_product]
    simp only [diff, ← add_sub_assoc]
  unfold tent
  rw [he, ← sum_fiberwise_of_maps_to hmap, div_eq_mul_inv, sum_mul]
  refine sum_congr rfl fun k hk => ?_
  have hc : ∑ p ∈ S with diff p = k, f (z + diff p) =
      ((((T : ℤ) - |k|).toNat : ℕ) : ℂ) * f (z + k) := by
    rw [← multiplicity T k, ← nsmul_eq_mul, ← sum_const]
    exact sum_congr rfl fun p hp => by rw [(mem_filter.mp hp).2]
  have hk' : 0 ≤ (T : ℤ) - |k| := by
    rw [mem_Icc] at hk
    exact sub_nonneg.mpr (abs_le.mpr ⟨by omega, by omega⟩)
  have hcast : (T : ℝ) - |(k : ℝ)| = (((T : ℤ) - |k|).toNat : ℕ) := by
    exact_mod_cast (Int.toNat_of_nonneg hk').symm
  rw [hc, hcast]
  push_cast
  ring

private theorem triangle_integer (x : ℤ) :
    ∃ a : ℤ, (x : ℝ) * (x - 1) / 2 = a := by
  have h : x = 2 * (x / 2) ∨ x = 2 * (x / 2) + 1 := by omega
  generalize x / 2 = q at h
  rcases h with h | h
  · subst x
    exact ⟨q * (2*q - 1), by push_cast; ring⟩
  · subst x
    exact ⟨(2*q + 1) * q, by push_cast; ring⟩

theorem phase_congr (θ β γ : ℝ) (a : ℤ) (r : ℕ)
    (he : ∃ n : ℤ, θ = (a : ℝ) / r + n) (x : ℤ) :
    ee (phase θ β γ x) = ee (phase ((a : ℝ) / r) β γ x) := by
  obtain ⟨n, rfl⟩ := he
  obtain ⟨u, hu⟩ := triangle_integer x
  have hp : phase ((a : ℝ) / r + n) β γ x =
      phase ((a : ℝ) / r) β γ x + ((n * u : ℤ) : ℝ) := by
    unfold phase
    rw [hu, Int.cast_mul]
    ring
  rw [hp, ee_add, ee_intCast, mul_one]

#print axioms tent_identity
end Lumen.Fejer
