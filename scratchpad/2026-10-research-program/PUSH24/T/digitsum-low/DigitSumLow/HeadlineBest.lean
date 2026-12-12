import DigitSumLow.Headline

/-!
# Stage 3 at the best `k`: the least powers of two (runner TH, audit gap H1)

`digit_sum_local_limit_dy` holds for every `k ≥ 2`; the least power of two `2^n` such that its hypotheses
hold for **every** `b ≥ 2^n` (for some `k`) is `2^28`, `2^166`, `2^848` for `d = 2, 3, 4`: these are the
ceilings of the infima `2^27.05`, `2^165.37`, `2^847.08` over `k → ∞`, so `2^27`, `2^165`, `2^847` are out
of reach for every `k`. They are reached at `k = 40`, `332`, `1272` (the least `k` is 40, 328, 1091; 332 and
1272 keep the numerals small). Check: `PUSH24/TH/h1_best.py`, `h1_red.py`. The price is `D` (it grows
linearly in `k`): at `a′ = 0`, `A = 1`, `b = 2^n`, `D = 13399`, `488655`, `6339607` (against 1119, 4383,
17055 at `k = 4`), so `m₀` in the ε-form is much later.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

set_option exponentiation.threshold 4000 in
/-- the hypotheses of stage 3 for every `b ≥ 2^28, 2^166, 2^848` (`d = 2, 3, 4`), at `k = 40, 332, 1272` -/
theorem dy_kbest (d b : ℕ)
    (hdb : (d = 2 ∧ 2 ^ 28 ≤ b) ∨ (d = 3 ∧ 2 ^ 166 ≤ b) ∨ (d = 4 ∧ 2 ^ 848 ≤ b)) :
    2 ≤ d ∧ (∃ k : ℕ, 2 ≤ k ∧ (Real.log b + 4) ^ (k * gD d) ≤ (b : ℝ) ^ (k - 1)) ∧
      5 * 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b := by
  obtain ⟨t2, t3, t4⟩ := WeylLow.lowExpo_table
  have l2 := Real.log_two_lt_d9
  have g2 := Real.log_two_gt_d9
  rcases hdb with ⟨rfl, hb⟩ | ⟨rfl, hb⟩ | ⟨rfl, hb⟩
  · have hg : gD 2 = 6 := by unfold gD WeylLow.lowE WeylLow.lowF; rw [t2]; rfl
    have ha : WeylLow.lowA 2 = 3 := by unfold WeylLow.lowA; rw [t2]
    have hc : WeylLow.lowC 2 = 13 := by unfold WeylLow.lowC; rw [t2]
    rw [hg, ha, hc]
    refine ⟨le_refl _, ⟨40, by norm_num, ?_⟩, le_trans (by norm_num) hb⟩
    have hL : Real.log ((2 ^ 28 : ℕ) : ℝ) = 28 * Real.log 2 := by
      rw [Nat.cast_pow, Real.log_pow]; norm_num
    apply hK_mono 40 6 (2 ^ 28) b (Nat.one_le_two_pow) hb
    · rw [hL]; push_cast; nlinarith
    · rw [hL]
      have hx : 28 * Real.log 2 + 4 ≤ 23.41 := by linarith
      calc (28 * Real.log 2 + 4) ^ (40 * 6) ≤ (23.41 : ℝ) ^ (40 * 6) :=
            pow_le_pow_left₀ (by linarith) hx _
        _ = ((23.41 : ℝ) ^ 20) ^ 12 := by rw [← pow_mul]
        _ ≤ ((2 : ℝ) ^ 91) ^ 12 := pow_le_pow_left₀ (by positivity) (by norm_num) 12
        _ = ((2 ^ 28 : ℕ) : ℝ) ^ (40 - 1) := by
            rw [Nat.cast_pow, Nat.cast_ofNat, ← pow_mul, ← pow_mul]
  · have hg : gD 3 = 24 := by unfold gD WeylLow.lowE WeylLow.lowF; rw [t3]; rfl
    have ha : WeylLow.lowA 3 = 25 := by unfold WeylLow.lowA; rw [t3]
    have hc : WeylLow.lowC 3 = 39 := by unfold WeylLow.lowC; rw [t3]
    rw [hg, ha, hc]
    refine ⟨by norm_num, ⟨332, by norm_num, ?_⟩, le_trans (by norm_num) hb⟩
    have hL : Real.log ((2 ^ 166 : ℕ) : ℝ) = 166 * Real.log 2 := by
      rw [Nat.cast_pow, Real.log_pow]; norm_num
    apply hK_mono 332 24 (2 ^ 166) b (Nat.one_le_two_pow) hb
    · rw [hL]; push_cast; nlinarith
    · rw [hL]
      have hx : 166 * Real.log 2 + 4 ≤ 119.07 := by linarith
      calc (166 * Real.log 2 + 4) ^ (332 * 24) ≤ (119.07 : ℝ) ^ (332 * 24) :=
            pow_le_pow_left₀ (by linarith) hx _
        _ = ((119.07 : ℝ) ^ 48) ^ 166 := by rw [← pow_mul]
        _ ≤ ((2 : ℝ) ^ 331) ^ 166 := pow_le_pow_left₀ (by positivity) (by norm_num) 166
        _ = ((2 ^ 166 : ℕ) : ℝ) ^ (332 - 1) := by
            rw [Nat.cast_pow, Nat.cast_ofNat, ← pow_mul, ← pow_mul]
  · have hg : gD 4 = 92 := by unfold gD WeylLow.lowE WeylLow.lowF; rw [t4]; rfl
    have ha : WeylLow.lowA 4 = 117 := by unfold WeylLow.lowA; rw [t4]
    have hc : WeylLow.lowC 4 = 141 := by unfold WeylLow.lowC; rw [t4]
    rw [hg, ha, hc]
    refine ⟨by norm_num, ⟨1272, by norm_num, ?_⟩, le_trans (by norm_num) hb⟩
    have hL : Real.log ((2 ^ 848 : ℕ) : ℝ) = 848 * Real.log 2 := by
      rw [Nat.cast_pow, Real.log_pow]; norm_num
    apply hK_mono 1272 92 (2 ^ 848) b (Nat.one_le_two_pow) hb
    · rw [hL]; push_cast; nlinarith
    · rw [hL]
      have hx : 848 * Real.log 2 + 4 ≤ 592 := by linarith
      calc (848 * Real.log 2 + 4) ^ (1272 * 92) ≤ (592 : ℝ) ^ (1272 * 92) :=
            pow_le_pow_left₀ (by linarith) hx _
        _ = ((592 : ℝ) ^ 138) ^ 848 := by rw [← pow_mul]
        _ ≤ ((2 : ℝ) ^ 1271) ^ 848 := pow_le_pow_left₀ (by positivity) (by norm_num) 848
        _ = ((2 ^ 848 : ℕ) : ℝ) ^ (1272 - 1) := by
            rw [Nat.cast_pow, Nat.cast_ofNat, ← pow_mul, ← pow_mul]

/-- **The local limit theorem for squares, cubes and quartics in every base `b ≥ 2^28, 2^166, 2^848`**
(stage 3 at `k = 40, 332, 1272`; the least powers of two reachable by stage 3 for any `k`) -/
theorem digit_sum_local_limit_pow2_best (d b : ℕ)
    (hdb : (d = 2 ∧ 2 ^ 28 ≤ b) ∨ (d = 3 ∧ 2 ^ 166 ≤ b) ∨ (d = 4 ∧ 2 ^ 848 ≤ b))
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s * U b w s| ≤ ε * (m * RP b P s * U b w s) := by
  obtain ⟨hd, ⟨k, hk, hK⟩, hb3⟩ := dy_kbest d b hdb
  exact digit_sum_local_limit_dy d hd k hk b hK hb3 P hdeg hlead hpos C hC

/-- **The same with the Gaussian main term** -/
theorem digit_sum_local_limit_gaussian_pow2_best (d b : ℕ)
    (hdb : (d = 2 ∧ 2 ^ 28 ≤ b) ∨ (d = 3 ∧ 2 ^ 166 ≤ b) ∨ (d = 4 ∧ 2 ^ 848 ≤ b))
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))|
          ≤ ε * (m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))) := by
  obtain ⟨hd, ⟨k, hk, hK⟩, hb3⟩ := dy_kbest d b hdb
  exact digit_sum_local_limit_gaussian_dy d hd k hk b hK hb3 P hdeg hlead hpos C hC

end DigitSum
