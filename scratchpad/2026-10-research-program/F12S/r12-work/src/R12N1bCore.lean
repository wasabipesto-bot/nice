import R12Defs

/-!
# Round 12, leg L13 (N1b `tab_complete`), part 1: monotonicity in `t` and the case lemma (`R12N1bCore`)

`S5q d q t` is nonincreasing in `t ≥ 1` (`n1b_mono`: each term is `w·C·min(1, (c/t)²)` with `w, C ≥ 0`; at `t = 0`
Lean's division gives `0`, so the lemma starts at `1`). Hence for each pair `(d, q)` one evaluation
`S5q d q t₀ < 44/100` at the least failing `t₀` and a decidable check of `Adm` below `t₀` settle every `t`
(`n1b_case`). Exact rationals only. Helpers carry the prefix `n1b_`.
-/

namespace F12S.R12

open Finset F12S

/-- the entries of the table are nonnegative -/
theorem n1b_w72_nonneg : ∀ i : ℕ, i < 144 → 0 ≤ w72 i := by decide +kernel

/-- `S5q d q t` is nonincreasing in `t ≥ 1` -/
theorem n1b_mono (d q t t' : ℕ) (ht : 1 ≤ t) (htt : t ≤ t') : S5q d q t' ≤ S5q d q t := by
  unfold S5q
  apply Finset.sum_le_sum
  intro j hj
  split_ifs with hq
  · have hK : Kgrid d = 72 ∨ Kgrid d = 9 := by
      unfold Kgrid; split_ifs
      · exact Or.inl rfl
      · exact Or.inr rfl
    have hjr := Finset.mem_Icc.mp hj
    have hw : 0 ≤ w72 (j * (72 / Kgrid d)) := by
      apply n1b_w72_nonneg
      rcases hK with h | h <;> rw [h] at hjr ⊢ <;> omega
    have hC : 0 ≤ Cq (rgrid d j) := by unfold Cq; split_ifs <;> norm_num
    apply mul_le_mul_of_nonneg_left _ (mul_nonneg hw hC)
    apply min_le_min le_rfl
    apply pow_le_pow_left₀ (by positivity) _ 2
    rcases Nat.eq_zero_or_pos (Ngrid d j) with h0 | hpos
    · rw [h0]; simp
    · apply div_le_div_of_nonneg_left (by positivity)
        (Nat.cast_pos.mpr (Nat.mul_pos (Nat.mul_pos (by norm_num) hpos) (by omega)))
      exact_mod_cast Nat.mul_le_mul_left _ htt
  · exact le_rfl

/-- one pair `(d, q)`: the least failing `t₀` and the admissible `t` below it -/
theorem n1b_case {d q : ℕ} (t₀ : ℕ) (ht₀ : 1 ≤ t₀) (h0 : S5q d q t₀ < 44 / 100)
    (hb : ∀ t, t < t₀ → ¬ Adm d q t ∨ (q, t) ∈ Tab d) (t : ℕ) (ha : Adm d q t)
    (h5 : (44 / 100 : ℚ) ≤ S5q d q t) : (q, t) ∈ Tab d := by
  by_cases h : t < t₀
  · rcases hb t h with h' | h'
    · exact absurd ha h'
    · exact h'
  · have := n1b_mono d q t₀ t ht₀ (by omega)
    linarith

end F12S.R12
