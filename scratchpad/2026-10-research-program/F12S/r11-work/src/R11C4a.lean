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
    exact l23_core hPr (Real.sqrt_nonneg _) (Real.sq_sqrt (Nat.cast_nonneg _)) hHr hSr hRr hSRr

/-! ## Integer tools for C4: the cube argument, the two separations, the choice of `k₀`, `C₀` -/

/-- `ν³ = 9r³` forces `r = 0` (descent on `|r|`; `9` is not a cube) -/
lemma l23_cube9 : ∀ (n : ℕ) (r ν : ℤ), r.natAbs = n → ν ^ 3 = 9 * r ^ 3 → r = 0 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro r ν hn hνr
    by_contra hr0
    have h3 : Prime (3 : ℤ) := Int.prime_three
    have hν3 : (3 : ℤ) ∣ ν := h3.dvd_of_dvd_pow (n := 3) ⟨3 * r ^ 3, by rw [hνr]; ring⟩
    obtain ⟨a, ha⟩ := hν3
    have hr3 : (3 : ℤ) ∣ r := by
      have e : 9 * r ^ 3 = 9 * (3 * a ^ 3) := by rw [← hνr, ha]; ring
      exact h3.dvd_of_dvd_pow (n := 3) ⟨a ^ 3, mul_left_cancel₀ (by norm_num) e⟩
    obtain ⟨b, hb⟩ := hr3
    have hab : a ^ 3 = 9 * b ^ 3 := by
      have e := hνr
      rw [ha, hb] at e
      ring_nf at e
      linarith
    have hb0 : b ≠ 0 := by
      intro hb0
      exact hr0 (by rw [hb, hb0]; ring)
    have hlt : b.natAbs < n := by
      rw [← hn, hb, Int.natAbs_mul]
      have h3' : (3 : ℤ).natAbs = 3 := rfl
      have : 0 < b.natAbs := Int.natAbs_pos.mpr hb0
      rw [h3']
      omega
    exact hb0 (ih b.natAbs hlt b a rfl hab)

/-- the separation of row `(2, 6)`: `(ys²)³ ≡ 9` -/
lemma l23_sep26 {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) {ys : ℤ} (h9 : (P : ℤ) ∣ ys ^ 6 - 9) :
    ∀ r n : ℤ, r ≠ 0 → |r| ≤ 55 → (55 : ℤ) ≤ |r * ys ^ 2 - n * P| := by
  intro r n hr0 hr
  by_contra hlt
  push_neg at hlt
  set ν := r * ys ^ 2 - n * P with hν
  have hd : (P : ℤ) ∣ ν ^ 3 - 9 * r ^ 3 := by
    have e : ν ^ 3 - 9 * r ^ 3 = r ^ 3 * (ys ^ 6 - 9) +
        (P : ℤ) * (-(3 * r ^ 2 * ys ^ 4 * n) + 3 * r * ys ^ 2 * n ^ 2 * P - n ^ 3 * P ^ 2) := by
      rw [hν]; ring
    rw [e]
    exact dvd_add (dvd_mul_of_dvd_right h9 _) (dvd_mul_right _ _)
  have hν1 : |ν| ≤ 54 := by omega
  have hb1 : |ν ^ 3| ≤ 54 ^ 3 := by
    rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hν1 3
  have hb2 : |9 * r ^ 3| ≤ 9 * 55 ^ 3 := by
    rw [abs_mul, abs_pow]
    have := pow_le_pow_left₀ (abs_nonneg r) hr 3
    norm_num
    linarith
  have hsmall : |ν ^ 3 - 9 * r ^ 3| < (P : ℤ) := by
    have := abs_sub (ν ^ 3) (9 * r ^ 3)
    have hP' : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
    linarith
  have hz : ν ^ 3 - 9 * r ^ 3 = 0 := Int.eq_zero_of_abs_lt_dvd hd hsmall
  exact hr0 (l23_cube9 r.natAbs r ν rfl (by linarith))

/-- the separation of row `(2, 2)`: `ys⁶ ≡ 1`, `ys² ≢ 1`, so `ys⁴ + ys² + 1 ≡ 0` -/
lemma l23_sep22 {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) {ys : ℤ} (h1 : (P : ℤ) ∣ ys ^ 6 - 1)
    (hn1 : ¬ (P : ℤ) ∣ ys ^ 2 - 1) :
    ∀ r n : ℤ, r ≠ 0 → |r| ≤ 700 → (700 : ℤ) ≤ |r * ys ^ 2 - n * P| := by
  intro r n hr0 hr
  by_contra hlt
  push_neg at hlt
  have hPr : Prime (P : ℤ) := Nat.prime_iff_prime_int.mp hP
  have hq : (P : ℤ) ∣ ys ^ 4 + ys ^ 2 + 1 := by
    have e : ys ^ 6 - 1 = (ys ^ 2 - 1) * (ys ^ 4 + ys ^ 2 + 1) := by ring
    rw [e] at h1
    rcases hPr.dvd_or_dvd h1 with h | h
    · exact absurd h hn1
    · exact h
  set ν := r * ys ^ 2 - n * P with hν
  have hd : (P : ℤ) ∣ ν ^ 2 + ν * r + r ^ 2 := by
    have e : ν ^ 2 + ν * r + r ^ 2 = r ^ 2 * (ys ^ 4 + ys ^ 2 + 1) +
        (P : ℤ) * (-(2 * r * ys ^ 2 * n) + n ^ 2 * P - n * r) := by
      rw [hν]; ring
    rw [e]
    exact dvd_add (dvd_mul_of_dvd_right hq _) (dvd_mul_right _ _)
  have hν1 : |ν| ≤ 699 := by omega
  have hpos : 0 < ν ^ 2 + ν * r + r ^ 2 := by
    have : 0 < r ^ 2 := by positivity
    nlinarith [sq_nonneg (2 * ν + r)]
  have hbound : ν ^ 2 + ν * r + r ^ 2 < (P : ℤ) := by
    have hP' : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
    have a1 : ν ^ 2 ≤ 699 ^ 2 := by
      have := abs_le.mp hν1
      nlinarith
    have a2 : r ^ 2 ≤ 700 ^ 2 := by
      have := abs_le.mp hr
      nlinarith
    have a3 : ν * r ≤ 699 * 700 := by
      have h1 := abs_le.mp hν1
      have h2 := abs_le.mp hr
      have : |ν * r| ≤ 699 * 700 := by
        rw [abs_mul]; exact mul_le_mul hν1 hr (abs_nonneg _) (by norm_num)
      linarith [le_abs_self (ν * r)]
    linarith
  obtain ⟨k, hk⟩ := hd
  have hk1 : 0 < k := by
    by_contra hk0
    push_neg at hk0
    have : (P : ℤ) * k ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) hk0
    linarith
  have : (P : ℤ) * 1 ≤ (P : ℤ) * k := mul_le_mul_of_nonneg_left hk1 (by positivity)
  linarith

/-- a progression `α + βj`, `0 ≤ j ≤ L`, `β > 0`, comes within `max(β, (Mod − βL)/2)` of `Mod·ℤ` -/
lemma l23_prog_pos (α β Mod L : ℤ) (hMod : 0 < Mod) (hβ : 0 < β) (hL : 0 ≤ L) :
    ∃ j q : ℤ, 0 ≤ j ∧ j ≤ L ∧ 2 * |α + β * j - Mod * q| ≤ max (2 * β) (Mod - β * L) := by
  have hr0 : 0 ≤ α % Mod := Int.emod_nonneg _ hMod.ne'
  have hr1 : α % Mod < Mod := Int.emod_lt_of_pos _ hMod
  have hα := Int.emod_add_mul_ediv α Mod
  set r := α % Mod with hr
  by_cases hcase : Mod ≤ r + β * L
  · set x := Mod - r + β - 1 with hxdef
    have hx0 : 0 ≤ x := by omega
    have hj1 := Int.emod_add_mul_ediv x β
    have hj2 : 0 ≤ x % β := Int.emod_nonneg _ hβ.ne'
    have hj3 : x % β < β := Int.emod_lt_of_pos _ hβ
    refine ⟨x / β, α / Mod + 1, Int.ediv_nonneg hx0 hβ.le, ?_, ?_⟩
    · by_contra hjL
      push_neg at hjL
      have : β * (L + 1) ≤ β * (x / β) := mul_le_mul_of_nonneg_left (by omega) hβ.le
      nlinarith
    · have hv : α + β * (x / β) - Mod * (α / Mod + 1) = r + β * (x / β) - Mod := by
        linear_combination (-1 : ℤ) * hα
      rw [hv]
      have h1 : 0 ≤ r + β * (x / β) - Mod := by linarith
      have h2 : r + β * (x / β) - Mod < β := by linarith
      rw [abs_of_nonneg h1]
      exact le_max_of_le_left (by linarith)
  · push_neg at hcase
    by_cases h2 : 2 * r ≤ Mod - β * L
    · refine ⟨0, α / Mod, le_rfl, hL, ?_⟩
      have hv : α + β * 0 - Mod * (α / Mod) = r := by linear_combination (-1 : ℤ) * hα
      rw [hv, abs_of_nonneg hr0]
      exact le_max_of_le_right h2
    · push_neg at h2
      refine ⟨L, α / Mod + 1, hL, le_rfl, ?_⟩
      have hv : α + β * L - Mod * (α / Mod + 1) = r + β * L - Mod := by linear_combination (-1 : ℤ) * hα
      rw [hv, abs_of_neg (by linarith)]
      exact le_max_of_le_right (by linarith)

lemma l23_prog (α β Mod L : ℤ) (hMod : 0 < Mod) (hβ : β ≠ 0) (hL : 0 ≤ L) :
    ∃ j q : ℤ, 0 ≤ j ∧ j ≤ L ∧ 2 * |α + β * j - Mod * q| ≤ max (2 * |β|) (Mod - |β| * L) := by
  rcases lt_or_gt_of_ne hβ with hneg | hpos
  · obtain ⟨j, q, hj0, hjL, hv⟩ := l23_prog_pos (α + β * L) (-β) Mod L hMod (by omega) hL
    refine ⟨L - j, q, by omega, by omega, ?_⟩
    rw [abs_of_neg hneg]
    have e : α + β * (L - j) - Mod * q = α + β * L + -β * j - Mod * q := by ring
    rw [e]
    exact hv
  · obtain ⟨j, q, hj0, hjL, hv⟩ := l23_prog_pos α β Mod L hMod hpos hL
    refine ⟨j, q, hj0, hjL, ?_⟩
    rw [abs_of_pos hpos]
    exact hv

/-- EB §4, the choice of the centre `k₀` and of `C₀`: `δ₀ = 8PYk₀ + κ₁ − 32P²C₀` within the bound -/
lemma l23_k0 {P Y h v₀ κ₁ K1 Lk : ℤ} (hP : 0 < P) (hrel : 2 * Y = 4 * P * h + v₀) (hh : Odd h)
    (hv : v₀ ≠ 0) (hL : 0 ≤ Lk) :
    ∃ k₀ C₀ : ℤ, K1 ≤ k₀ ∧ k₀ ≤ K1 + Lk + 1 ∧
      2 * |8 * P * Y * k₀ + κ₁ - 32 * P ^ 2 * C₀| ≤
        max (2 * |4 * P * v₀|) (16 * P ^ 2 - |4 * P * v₀| * Lk) + 8 * P * |v₀| := by
  have hβ : 4 * P * v₀ ≠ 0 := mul_ne_zero (by positivity) hv
  obtain ⟨j, q, hj0, hjL, hv'⟩ := l23_prog (4 * P * v₀ * K1 + κ₁) (4 * P * v₀) (16 * P ^ 2) Lk
    (by positivity) hβ hL
  obtain ⟨t, ht⟩ := hh
  have habs : |4 * P * v₀| = 4 * P * |v₀| := by
    rw [abs_mul, abs_of_pos (by positivity : (0 : ℤ) < 4 * P)]
  rcases Int.even_or_odd (K1 + j + q) with ⟨u, hu⟩ | ⟨u, hu⟩
  · refine ⟨K1 + j, t * (K1 + j) + u, by omega, by omega, ?_⟩
    have e : 8 * P * Y * (K1 + j) + κ₁ - 32 * P ^ 2 * (t * (K1 + j) + u) =
        4 * P * v₀ * K1 + κ₁ + 4 * P * v₀ * j - 16 * P ^ 2 * q := by
      linear_combination (4 * P * (K1 + j)) * hrel + (16 * P ^ 2 * (K1 + j)) * ht + (16 * P ^ 2) * hu
    rw [e]
    have h0 : 0 ≤ 8 * P * |v₀| := by positivity
    linarith
  · refine ⟨K1 + j + 1, t * (K1 + j + 1) + u + 1, by omega, by omega, ?_⟩
    have e : 8 * P * Y * (K1 + j + 1) + κ₁ - 32 * P ^ 2 * (t * (K1 + j + 1) + u + 1) =
        (4 * P * v₀ * K1 + κ₁ + 4 * P * v₀ * j - 16 * P ^ 2 * q) + 4 * P * v₀ := by
      linear_combination (4 * P * (K1 + j + 1)) * hrel + (16 * P ^ 2 * (K1 + j + 1)) * ht +
        (16 * P ^ 2) * hu
    rw [e]
    have h1 := abs_add_le (4 * P * v₀ * K1 + κ₁ + 4 * P * v₀ * j - 16 * P ^ 2 * q) (4 * P * v₀)
    rw [habs] at h1
    linarith


end F12S.R11
