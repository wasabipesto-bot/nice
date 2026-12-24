import R11Defs

/-!
# Round 11, leg L23 (C4 `count_hit`), builder 4: part a

First action (design Amendment 1, A.2): `l23_row22`, the stand-alone closure of row (2, 2) of the count, for
every `P ≥ 2·10⁶` and every cube run `Ec ≥ E8 P`, with `N = 2P`, `d = min(5·Ec, 4P)/5`, `J = V = 700` and the
design's choice `H = 4⌊⌊375P/10000⌋/4⌋`, `S = ⌊.7998P − d/2⌋`, `R = ⌊d/2 − .1501P⌋`:
- (a) the arc holds the `2R − 1` residues: `N·(1 − span) − 8 − (2R − 1) ≥ 0`, with `span`, `d0`, `D` as in
  `design11-work/consumer_check.py`, function `s7_count`, at `v₀ = 2`;
- (b) C1's main term with C2's lower bound exceeds C1's error bound:
  `(7/8)·(H²/N)·(S²R²/N − R·N²/(3.14²·V²) − S·N²/(3.14²·J²)) > .849·√P·H·S·R`.
All constants are exact rationals; `√P` enters only through `√P² = P` and `√P ≥ 1414`.
-/

namespace F12S.R11

open Real

/-- the analytic core of (b), for real `P, H, S, R` and `s = √P` -/
theorem l23_core {P H S R s : ℝ} (hP : 2000000 ≤ P) (hs0 : 0 ≤ s) (hs : s ^ 2 = P)
    (hH : 3749 / 100000 * P ≤ H) (hS : 3997 / 10000 * P ≤ S) (hR : 1495 / 10000 * P ≤ R)
    (hSR : 748 / 10000 * P ^ 2 ≤ S * R) :
    849 / 1000 * s * H * S * R <
      7 / 8 * (H ^ 2 / (2 * P)) * (S ^ 2 * R ^ 2 / (2 * P) - R * (2 * P) ^ 2 / (3.14 ^ 2 * 700 ^ 2)
        - S * (2 * P) ^ 2 / (3.14 ^ 2 * 700 ^ 2)) := by
  have hP0 : 0 < P := by linarith
  have hPne : P ≠ 0 := hP0.ne'
  have hH0 : 0 < H := by linarith
  have hS0 : 0 < S := by linarith
  have hR0 : 0 < R := by linarith
  have hs1 : 1414 ≤ s := by nlinarith
  have hK : (3.14 : ℝ) ^ 2 * 700 ^ 2 = 4831204 := by norm_num
  rw [hK]
  have hrhs : 7 / 8 * (H ^ 2 / (2 * P)) * (S ^ 2 * R ^ 2 / (2 * P) - R * (2 * P) ^ 2 / 4831204
        - S * (2 * P) ^ 2 / 4831204)
      = 7 / 8 * H ^ 2 * (S ^ 2 * R ^ 2 * 4831204 - 8 * P ^ 3 * (R + S)) / (4 * P ^ 2 * 4831204) := by
    field_simp
    ring
  have hP2 : 0 < 4 * P ^ 2 * 4831204 := by
    have : 0 < P ^ 2 := by positivity
    linarith
  rw [hrhs, lt_div_iff₀ hP2]
  have hP2' : (0 : ℝ) ≤ 8 * P ^ 2 := by positivity
  have f1 := mul_le_mul_of_nonneg_right hS (mul_nonneg hP2' hR0.le)
  have f2 := mul_le_mul_of_nonneg_right hR (mul_nonneg hP2' hS0.le)
  have hSR0 : 0 < S * R := mul_pos hS0 hR0
  have f3 := mul_le_mul_of_nonneg_right hSR (mul_nonneg hSR0.le (by norm_num : (0 : ℝ) ≤ 4831204))
  have hX : 361300 * (S * R * P ^ 2) ≤ S ^ 2 * R ^ 2 * 4831204 - 8 * P ^ 3 * (R + S) := by
    nlinarith
  have h' : 1414 * s ≤ s * s := by nlinarith
  have hA : 16406769 * s < 316137 * H := by nlinarith
  have hY : 0 < S * R * P ^ 2 := mul_pos hSR0 (by positivity)
  have g1 := mul_lt_mul_of_pos_right hA (mul_pos hH0 hY)
  have g2 := mul_le_mul_of_nonneg_left hX (by positivity : (0 : ℝ) ≤ 7 / 8 * H ^ 2)
  have q1 : 0 ≤ s * H * (S * R * P ^ 2) := mul_nonneg (mul_nonneg hs0 hH0.le) hY.le
  have q2 : 0 ≤ H * H * (S * R * P ^ 2) := mul_nonneg (mul_nonneg hH0.le hH0.le) hY.le
  nlinarith

/-- `l23_row22` (design Amendment 1, A.2): row (2, 2) of the count closes, for one choice of `H`, `S`, `R`:
(a) the arc holds the `2R − 1` residues and (b) the main term exceeds the error bound -/
theorem l23_row22 (P Ec : ℕ) (hP : 2000000 ≤ P) (hEc : E8 P ≤ Ec) :
    let N : ℕ := 2 * P
    let d : ℚ := ((min (5 * Ec) (4 * P) : ℕ) : ℚ) / 5
    let H : ℕ := 4 * (375 * P / 10000 / 4)
    let S : ℤ := ⌊(7998 / 10000 : ℚ) * P - d / 2⌋
    let R : ℤ := ⌊d / 2 - (1501 / 10000 : ℚ) * P⌋
    let J : ℕ := 700
    let V : ℕ := 700
    let D : ℚ := 2 * (H : ℚ) / P
    let half : ℚ := (d - 7 - 4 * (H : ℚ)) / 2
    let d0 : ℚ := max 0 (1 - 2 / (2 * (P : ℚ)) * half) + 2 / P
    let span : ℚ := max (2 * D) (d0 + D)
    0 ≤ (N : ℚ) * (1 - span) - 8 - (2 * (R : ℚ) - 1) ∧
      849 / 1000 * √(P : ℝ) * H * S * R <
        7 / 8 * ((H : ℝ) ^ 2 / N) * ((S : ℝ) ^ 2 * (R : ℝ) ^ 2 / N - (R : ℝ) * (N : ℝ) ^ 2 / (3.14 ^ 2 * (V : ℝ) ^ 2)
          - (S : ℝ) * (N : ℝ) ^ 2 / (3.14 ^ 2 * (J : ℝ) ^ 2)) := by
  intro N d H S R J V D half d0 span
  -- integer facts
  have hE8 : 5994 * P ≤ 10000 * E8 P := by simp only [E8, cdiv]; omega
  have hm : 5994 * P ≤ 2000 * min (5 * Ec) (4 * P) ∧ min (5 * Ec) (4 * P) ≤ 4 * P := by
    rcases le_total (5 * Ec) (4 * P) with h | h
    · rw [min_eq_left h]; omega
    · rw [min_eq_right h]; omega
  have hHn : 10000 * H ≤ 375 * P ∧ 375 * P < 10000 * H + 40000 := by
    show 10000 * (4 * (375 * P / 10000 / 4)) ≤ 375 * P ∧
      375 * P < 10000 * (4 * (375 * P / 10000 / 4)) + 40000
    omega
  -- rational facts
  have hPq : (2000000 : ℚ) ≤ P := by exact_mod_cast hP
  have hp0 : (0 : ℚ) < P := by linarith
  have hPne : (P : ℚ) ≠ 0 := hp0.ne'
  have hHq1 : (10000 : ℚ) * H ≤ 375 * P := by exact_mod_cast hHn.1
  have hHq2 : (375 : ℚ) * P < 10000 * H + 40000 := by exact_mod_cast hHn.2
  have hH0 : (0 : ℚ) ≤ H := Nat.cast_nonneg _
  have hd1 : (5994 / 10000 : ℚ) * P ≤ d := by
    have : (5994 : ℚ) * P ≤ 2000 * ((min (5 * Ec) (4 * P) : ℕ) : ℚ) := by exact_mod_cast hm.1
    show _ ≤ ((min (5 * Ec) (4 * P) : ℕ) : ℚ) / 5
    linarith
  have hd2 : d ≤ (8 / 10 : ℚ) * P := by
    have : ((min (5 * Ec) (4 * P) : ℕ) : ℚ) ≤ 4 * P := by exact_mod_cast hm.2
    show ((min (5 * Ec) (4 * P) : ℕ) : ℚ) / 5 ≤ _
    linarith
  have hS1 : (S : ℚ) ≤ (7998 / 10000 : ℚ) * P - d / 2 := Int.floor_le _
  have hS2 : (7998 / 10000 : ℚ) * P - d / 2 < S + 1 := Int.lt_floor_add_one _
  have hR1 : (R : ℚ) ≤ d / 2 - (1501 / 10000 : ℚ) * P := Int.floor_le _
  have hR2 : d / 2 - (1501 / 10000 : ℚ) * P < R + 1 := Int.lt_floor_add_one _
  refine ⟨?_, ?_⟩
  · -- (a) the arc
    have k1 : 2 * (2 * (H : ℚ) / P) ≤ (2 * (P : ℚ) - 2 * R - 7) / (2 * P) := by
      rw [le_div_iff₀ (by linarith)]
      have e : 2 * (2 * (H : ℚ) / P) * (2 * P) = 8 * H := by
        field_simp
        ring
      rw [e]
      linarith
    have k2 : max 0 (1 - 2 / (2 * (P : ℚ)) * ((d - 7 - 4 * (H : ℚ)) / 2)) ≤
        (2 * (P : ℚ) - 2 * R - 11 - 4 * H) / (2 * P) := by
      apply max_le
      · apply div_nonneg _ (by linarith)
        linarith
      · have e : 1 - 2 / (2 * (P : ℚ)) * ((d - 7 - 4 * (H : ℚ)) / 2) =
            (2 * P - d + 7 + 4 * H) / (2 * P) := by
          field_simp
          ring
        rw [e]
        apply (div_le_div_iff_of_pos_right (by linarith)).mpr
        linarith
    have e2 : (2 * (P : ℚ) - 2 * R - 11 - 4 * H) / (2 * P) + 2 / P + 2 * (H : ℚ) / P =
        (2 * (P : ℚ) - 2 * R - 7) / (2 * P) := by
      field_simp
      ring
    have key : span ≤ (2 * (P : ℚ) - 2 * R - 7) / (2 * P) := by
      show max (2 * (2 * (H : ℚ) / P))
        (max 0 (1 - 2 / (2 * (P : ℚ)) * ((d - 7 - 4 * (H : ℚ)) / 2)) + 2 / P + 2 * (H : ℚ) / P) ≤ _
      apply max_le k1
      linarith
    have e3 : (N : ℚ) * (1 - (2 * (P : ℚ) - 2 * R - 7) / (2 * P)) = 2 * R + 7 := by
      show ((2 * P : ℕ) : ℚ) * (1 - (2 * (P : ℚ) - 2 * R - 7) / (2 * P)) = 2 * R + 7
      push_cast
      field_simp
      ring
    have hN0 : (0 : ℚ) ≤ N := Nat.cast_nonneg _
    have := mul_le_mul_of_nonneg_left (sub_le_sub_left key 1) hN0
    linarith
  · -- (b) the count
    have hSq : (3997 / 10000 : ℚ) * P ≤ S := by linarith
    have hRq : (1495 / 10000 : ℚ) * P ≤ R := by linarith
    have hSRq : (748 / 10000 : ℚ) * (P : ℚ) ^ 2 ≤ (S : ℚ) * R := by
      have a1 : (7998 / 10000 : ℚ) * P - d / 2 - 1 ≤ S := by linarith
      have a2 : d / 2 - (1501 / 10000 : ℚ) * P - 1 ≤ R := by linarith
      have a3 : (0 : ℚ) ≤ d / 2 - (1501 / 10000 : ℚ) * P - 1 := by linarith
      have a4 : (0 : ℚ) ≤ S := by linarith
      have a5 := mul_le_mul a1 a2 a3 a4
      have b1 : (0 : ℚ) ≤ (d - 5994 / 10000 * P) * (13004 / 10000 * P - d) :=
        mul_nonneg (by linarith) (by linarith)
      have b2 : (0 : ℚ) ≤ (P : ℚ) * (P - 2000000) := mul_nonneg hp0.le (by linarith)
      nlinarith
    have hPr : (2000000 : ℝ) ≤ P := by exact_mod_cast hP
    have hHr : 3749 / 100000 * (P : ℝ) ≤ H := by
      have : (375 : ℝ) * P < 10000 * H + 40000 := by exact_mod_cast hHn.2
      linarith
    have hSr : 3997 / 10000 * (P : ℝ) ≤ S := by
      have := (Rat.cast_le (K := ℝ)).mpr hSq
      push_cast at this
      linarith
    have hRr : 1495 / 10000 * (P : ℝ) ≤ R := by
      have := (Rat.cast_le (K := ℝ)).mpr hRq
      push_cast at this
      linarith
    have hSRr : 748 / 10000 * (P : ℝ) ^ 2 ≤ (S : ℝ) * R := by
      have := (Rat.cast_le (K := ℝ)).mpr hSRq
      push_cast at this
      linarith
    have hNr : ((N : ℕ) : ℝ) = 2 * P := by
      show ((2 * P : ℕ) : ℝ) = _
      push_cast
      ring
    have hVr : ((V : ℕ) : ℝ) = 700 := by
      show ((700 : ℕ) : ℝ) = _
      norm_num
    have hJr : ((J : ℕ) : ℝ) = 700 := by
      show ((700 : ℕ) : ℝ) = _
      norm_num
    rw [hNr, hVr]
    try rw [hJr]
    exact l23_core hPr (Real.sqrt_nonneg _) (Real.sq_sqrt (Nat.cast_nonneg _)) hHr hSr hRr hSRr

end F12S.R11
