import F12.Expsum

/- Contributor: Lumen, model GPT-6. Exact residue multiplicities in the Fejér average. -/

namespace Lumen.Fejer
open Finset

noncomputable def weight (r T i : ℕ) : ℝ :=
  ((T / r : ℕ) : ℝ) + if i < T % r then 1 else 0

private theorem blocks (r : ℕ) (f : ℕ → ℝ) (a : ℕ) :
    ∑ x ∈ range (r * a), f (x % r) = a * ∑ i ∈ range r, f i := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [Nat.mul_succ, sum_range_add, ih, Nat.cast_succ, add_mul, one_mul]
    congr 1
    apply sum_congr rfl
    intro i hi
    rw [Nat.mul_add_mod, Nat.mod_eq_of_lt (mem_range.mp hi)]

theorem group (r T : ℕ) (hr : 0 < r) (f : ℕ → ℝ) :
    ∑ x ∈ range T, f (x % r) = ∑ i ∈ range r, weight r T i * f i := by
  conv_lhs => arg 1; arg 1; rw [← Nat.div_add_mod T r]
  rw [sum_range_add, blocks r]
  have he : ∑ i ∈ range (T % r), f ((r * (T / r) + i) % r) =
      ∑ i ∈ range (T % r), f i := by
    apply sum_congr rfl
    intro i hi
    rw [Nat.mul_add_mod, Nat.mod_eq_of_lt ((mem_range.mp hi).trans (Nat.mod_lt T hr))]
  rw [he]
  simp only [weight, add_mul, ite_mul, one_mul, zero_mul, sum_add_distrib, ← mul_sum]
  rw [← sum_filter]
  have hf : (range r).filter (fun i => i < T % r) = range (T % r) := by
    ext i
    simp only [mem_filter, mem_range]
    exact and_iff_right_of_imp fun hi => hi.trans (Nat.mod_lt T hr)
  rw [hf]

noncomputable def energy (r T : ℕ) : ℝ := ∑ i ∈ range r, (weight r T i) ^ 2

theorem pairs (r T : ℕ) (hr : 0 < r) :
    ∑ i ∈ range T, ∑ j ∈ range T, (if i % r = j % r then (1 : ℝ) else 0) =
      energy r T := by
  have he (i : ℕ) :
      ∑ j ∈ range T, (if i % r = j % r then (1 : ℝ) else 0) = weight r T (i % r) := by
    rw [group r T hr (fun x => if i % r = x then (1 : ℝ) else 0)]
    simp [mul_ite, sum_ite_eq, mem_range, Nat.mod_lt i hr]
  simp_rw [he]
  rw [group r T hr (weight r T)]
  simp only [energy, sq]

theorem energy_exact (r T : ℕ) (hr : 0 < r) :
    energy r T = ((T / r : ℕ) : ℝ) * T + (T % r : ℕ) * (((T / r : ℕ) : ℝ) + 1) := by
  have hg := group r T hr (weight r T)
  simp only [← sq] at hg
  unfold energy
  rw [← hg]
  conv_lhs => arg 1; arg 1; rw [← Nat.div_add_mod T r]
  rw [sum_range_add, blocks r]
  have he : ∑ i ∈ range (T % r), weight r T ((r * (T / r) + i) % r) =
      (T % r : ℕ) * (((T / r : ℕ) : ℝ) + 1) := by
    rw [← nsmul_eq_mul, ← card_range (T % r), ← sum_const, card_range]
    apply sum_congr rfl
    intro i hi
    have h := mem_range.mp hi
    rw [Nat.mul_add_mod, Nat.mod_eq_of_lt (h.trans (Nat.mod_lt T hr))]
    simp [weight, h]
  have hs : ∑ i ∈ range r, weight r T i = (T : ℝ) := by
    simpa using (group r T hr (fun _ => 1)).symm
  rw [he, hs]

theorem energy_short (r T : ℕ) (hr : 0 < r) (ht : T ≤ r) :
    energy r T = T := by
  rcases ht.eq_or_lt with h | h
  · subst T
    rw [energy_exact _ _ hr, Nat.div_self hr, Nat.mod_self]
    simp
  rw [energy_exact _ _ hr, Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h]
  simp

theorem energy_le (r T : ℕ) (hr : 0 < r) :
    (r : ℝ) * energy r T ≤ (T : ℝ) ^ 2 + (r : ℝ) ^ 2 / 4 := by
  have he : (r : ℝ) * ((T / r : ℕ) : ℝ) + (T % r : ℕ) = T := by
    exact_mod_cast Nat.div_add_mod T r
  rw [energy_exact _ _ hr]
  have hid : (r : ℝ) * (((T / r : ℕ) : ℝ) * T +
      (T % r : ℕ) * (((T / r : ℕ) : ℝ) + 1)) =
      (T : ℝ) ^ 2 + (r : ℝ) ^ 2 / 4 - (((T % r : ℕ) : ℝ) - r / 2) ^ 2 := by
    linear_combination ((T : ℝ) + (T % r : ℕ)) * he
  rw [hid]
  exact sub_le_self _ (sq_nonneg _)

#print axioms energy_le
end Lumen.Fejer
