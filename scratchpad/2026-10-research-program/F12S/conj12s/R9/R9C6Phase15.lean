import R9C6Phase5

/-!
# Round 9, leg L11, part 15: summing an even sequence over `ℤ` with a cubic tail (`R9C6Phase15`)
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

theorem l11_cube_summable (c : ℝ) : Summable (fun n : ℕ => c / ((n + 33 : ℕ) : ℝ) ^ 3) := by
  have h := (Real.summable_one_div_nat_pow (p := 3)).mpr (by norm_num)
  have h2 := (summable_nat_add_iff 33).mpr h
  have h3 := h2.mul_left c
  convert h3 using 1
  funext n; push_cast; ring

theorem l11_kseries {f : ℤ → ℝ} {c : ℝ} (hc : 0 ≤ c) (h0 : f 0 = 0) (hev : ∀ k, f (-k) = f k)
    (hnn : ∀ k, 0 ≤ f k) (htail : ∀ k : ℕ, 33 ≤ k → f k ≤ c / (k : ℝ) ^ 3) :
    Summable f ∧ ∑' k, f k ≤ 2 * ∑ n ∈ range 32, f ((n : ℤ) + 1) + 2 * (c / 2048) := by
  set g : ℕ → ℝ := fun n => f n with hg
  have hgt : Summable (fun n : ℕ => g (n + 33)) := by
    refine Summable.of_nonneg_of_le (fun n => hnn _) (fun n => ?_) (l11_cube_summable c)
    have := htail (n + 33) (by omega)
    simpa [hg] using this
  have hgs : Summable g := (summable_nat_add_iff 33).mp hgt
  have hneg : (fun n : ℕ => f (-(n + 1 : ℤ))) = fun n => g (n + 1) := by
    funext n; simp only [hg]; rw [hev]; push_cast; ring_nf
  have hg1 : Summable (fun n : ℕ => g (n + 1)) := (summable_nat_add_iff 1).mpr hgs
  have hfs : Summable f := by
    apply Summable.of_nat_of_neg_add_one hgs
    rw [hneg]; exact hg1
  refine ⟨hfs, ?_⟩
  rw [tsum_of_nat_of_neg_add_one hgs (by rw [hneg]; exact hg1), hneg]
  have e1 : ∑' n : ℕ, g n = ∑' n : ℕ, g (n + 1) := by
    rw [hgs.tsum_eq_zero_add]; simp [hg, h0]
  rw [← e1]
  have e2 := hgs.sum_add_tsum_nat_add 33
  -- Σ_{n<33} g n = Σ_{n<32} f (n + 1)
  have e3 : ∑ n ∈ range 33, g n = ∑ n ∈ range 32, f ((n : ℤ) + 1) := by
    rw [sum_range_succ']; simp [hg, h0]
  have htl : ∑' n : ℕ, g (n + 33) ≤ c / 2048 := by
    set q : ℕ → ℝ := fun k => if 33 ≤ k then g k else 0 with hq
    have hqs : Summable q := Summable.of_nonneg_of_le
      (fun k => by simp only [hq]; split_ifs; exact hnn _; exact le_rfl)
      (fun k => by simp only [hq]; split_ifs; exact le_rfl; exact hnn _) hgs
    have e4 := hqs.sum_add_tsum_nat_add 33
    have e5 : ∑ n ∈ range 33, q n = 0 :=
      sum_eq_zero (fun n hn => by simp only [hq]; rw [if_neg (by simp at hn; omega)])
    have e6 : (fun n : ℕ => q (n + 33)) = fun n => g (n + 33) := by
      funext n; simp only [hq]; rw [if_pos (by omega)]
    rw [e5, zero_add, e6] at e4
    rw [e4]
    exact l11_tail3 (f := g) hc (fun k => hnn _) (fun k hk => by simpa [hg] using htail k hk)
  linarith

end F12S.R9
