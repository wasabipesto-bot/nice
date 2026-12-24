import R11C4b

/-!
# Round 11, leg L23 (C4 `count_hit`), builder 4: the two rows and the frozen statement

EB §5 with the widths of EB §4 (design Part 3.3, `design11-work/consumer_check.py`, `s7_count`), with
`dP = min(5·Ec, 4P)/5`, `S = ⌊.7998P − dP/2⌋`:
- row `(2, 6)` (`v₀ = ±6`, `ys⁶ ≡ 9`): `H = 4⌊⌊.04P⌋/4⌋`, `R = ⌊.41P⌋`, `J = V = 55`, the ordinary triangle;
  closure `l23_core26` (ratio about 2.3);
- row `(2, 2)` (`v₀ = ±2`, `ys⁶ ≡ 1`, `ys² ≢ 1`): `H = 4⌊⌊.0375P⌋/4⌋`, `R = ⌊dP/2 − .1501P⌋`, `J = V = 700`,
  the perturbed weight; closure `l23_core` (the first action `l23_row22`'s analytic core, ratio 1.0216).
The rest is `l23_main` (C1, C2, C3 and the choice of `k₀`, `C₀`).
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-- the analytic closure of row `(2, 6)`, for real `P, H, S, R` and `s = √P` -/
theorem l23_core26 {P H S R s : ℝ} (hP : 2000000 ≤ P) (hs0 : 0 ≤ s) (hs : s ^ 2 = P)
    (hH : 3999 / 100000 * P ≤ H) (hS : 3997 / 10000 * P ≤ S) (hR : 4099 / 10000 * P ≤ R) :
    s * H * S * R <
      H ^ 2 / (2 * P) * (S ^ 2 * R ^ 2 / (2 * P) - R * (2 * P) ^ 2 / (3.14 ^ 2 * 55 ^ 2)
        - S * (2 * P) ^ 2 / (3.14 ^ 2 * 55 ^ 2)) := by
  have hP0 : 0 < P := by linarith
  have hPne : P ≠ 0 := hP0.ne'
  have hH0 : 0 < H := by linarith
  have hS0 : 0 < S := by linarith
  have hR0 : 0 < R := by linarith
  have hs1 : 1414 ≤ s := by nlinarith
  have hK : (3.14 : ℝ) ^ 2 * 55 ^ 2 = 29825.29 := by norm_num
  rw [hK]
  have hrhs : H ^ 2 / (2 * P) * (S ^ 2 * R ^ 2 / (2 * P) - R * (2 * P) ^ 2 / 29825.29
        - S * (2 * P) ^ 2 / 29825.29)
      = H ^ 2 * (S ^ 2 * R ^ 2 * 29825.29 - 8 * P ^ 3 * (R + S)) / (4 * P ^ 2 * 29825.29) := by
    field_simp
    ring
  have hP2 : 0 < 4 * P ^ 2 * 29825.29 := by
    have : 0 < P ^ 2 := by positivity
    linarith
  rw [hrhs, lt_div_iff₀ hP2]
  have hP2' : (0 : ℝ) ≤ 8 * P ^ 2 := by positivity
  have f1 := mul_le_mul_of_nonneg_right hS (mul_nonneg hP2' hR0.le)
  have f2 := mul_le_mul_of_nonneg_right hR (mul_nonneg hP2' hS0.le)
  have hSR0 : 0 < S * R := mul_pos hS0 hR0
  have hSR : 3997 / 10000 * P * (4099 / 10000 * P) ≤ S * R :=
    mul_le_mul hS hR (by positivity) hS0.le
  have f3 := mul_le_mul_of_nonneg_right hSR (mul_nonneg hSR0.le (by norm_num : (0 : ℝ) ≤ 29825.29))
  have hX : 4800 * (S * R * P ^ 2) ≤ S ^ 2 * R ^ 2 * 29825.29 - 8 * P ^ 3 * (R + S) := by
    nlinarith
  have h' : 1414 * s ≤ s * s := by nlinarith
  have hA : 119302 * s < 4800 * H := by nlinarith
  have hY : 0 < S * R * P ^ 2 := mul_pos hSR0 (by positivity)
  have g1 := mul_lt_mul_of_pos_right hA (mul_pos hH0 hY)
  have g2 := mul_le_mul_of_nonneg_left hX (by positivity : (0 : ℝ) ≤ H ^ 2)
  have q1 : 0 ≤ s * H * (S * R * P ^ 2) := mul_nonneg (mul_nonneg hs0 hH0.le) hY.le
  nlinarith

set_option maxHeartbeats 2000000 in
/-- C4 `count_hit` (EB §§3–5, rows `(q, |v₀|) = (2, 6)` and `(2, 2)` with `s′ ≢ 1`): a cube window (either end,
length `Ec ≥ E8 P`) of a digit `2y` with `2y³ = 4Ph + v₀`, `h` odd, `v₀ = ±2, ±6`, and a square window (either
end, length `Es` with `Es + min(Ec, .8P) ≥ 1.6P`) of a digit `2·ys` with `ys⁶ ≡ (v₀/2)² (mod P)` (and `ys² ≢ 1`
when `v₀ = ±2`) share a digit value -/
theorem count_hit {P y ys Es Ec : ℕ} {h v₀ εs As lo hi : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hy : Odd y) (hy4 : y < 4 * P) (hys : Odd ys) (hys4 : ys < 4 * P)
    (hrel : 2 * (y : ℤ) ^ 3 = 4 * P * h + v₀) (hh : Odd h) (hv : v₀ = 2 ∨ v₀ = -2 ∨ v₀ = 6 ∨ v₀ = -6)
    (hs6 : (P : ℤ) ∣ (ys : ℤ) ^ 6 - (v₀ / 2) ^ 2)
    (hns : (v₀ = 2 ∨ v₀ = -2) → ¬ (P : ℤ) ∣ (ys : ℤ) ^ 2 - 1)
    (hEc : E8 P ≤ Ec) (hcw : (lo = 2 ∧ hi = (Ec : ℤ) - 5) ∨ (lo = -(Ec : ℤ) ∧ hi = -1))
    (hsw : (εs = 1 ∧ As = 1) ∨ (εs = -1 ∧ As = 3))
    (hlen : 8 * P ≤ 5 * Es + min (5 * Ec) (4 * P)) :
    ¬ CrossWin (8 * P) (2 * ys) Es εs As (phase (8 * P) (2 * y)) lo hi := by
  have hPpos : 0 < P := hP.pos
  have hP' : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
  have hPr : Prime (P : ℤ) := Nat.prime_iff_prime_int.mp hP
  have hq19 : 0 < (v₀ / 2) ^ 2 ∧ (v₀ / 2) ^ 2 ≤ 9 := by
    rcases hv with rfl | rfl | rfl | rfl <;> norm_num
  have hv0 : v₀ ≠ 0 := by rcases hv with rfl | rfl | rfl | rfl <;> norm_num
  have hv6 : |v₀| ≤ 6 := by rcases hv with rfl | rfl | rfl | rfl <;> norm_num
  have hPys : ¬ (P : ℤ) ∣ (ys : ℤ) ^ 2 := by
    intro hd
    have h6 : (P : ℤ) ∣ (ys : ℤ) ^ 6 := by
      have e : (ys : ℤ) ^ 6 = (ys : ℤ) ^ 2 * (ys : ℤ) ^ 4 := by ring
      rw [e]; exact dvd_mul_of_dvd_left hd _
    have hq : (P : ℤ) ∣ (v₀ / 2) ^ 2 := by
      have := dvd_sub h6 hs6
      rwa [sub_sub_cancel] at this
    have := Int.le_of_dvd hq19.1 hq
    omega
  have hPy : ¬ (P : ℤ) ∣ (y : ℤ) := by
    intro hd
    have h1 : (P : ℤ) ∣ 2 * (y : ℤ) ^ 3 := dvd_mul_of_dvd_right (dvd_pow hd (by norm_num)) _
    rw [hrel] at h1
    have h2 : (P : ℤ) ∣ 4 * P * h := ⟨4 * h, by ring⟩
    have h3 : (P : ℤ) ∣ v₀ := (dvd_add_right h2).mp h1
    have := Int.eq_zero_of_abs_lt_dvd h3 (by omega)
    exact hv0 this
  have hεs : εs = 1 ∨ εs = -1 := by rcases hsw with ⟨h1, _⟩ | ⟨h1, _⟩ <;> simp [h1]
  -- the run lengths
  have hE8 : 5994 * P ≤ 10000 * E8 P := by simp only [E8, cdiv]; omega
  set dd : ℕ := min (5 * Ec) (4 * P) with hdddef
  have hdd : 5994 * P ≤ 2000 * dd ∧ dd ≤ 4 * P ∧ dd ≤ 5 * Ec := by
    rcases le_total (5 * Ec) (4 * P) with h' | h'
    · rw [hdddef, min_eq_left h']; omega
    · rw [hdddef, min_eq_right h']; omega
  have hhilo : (Ec : ℤ) - 7 ≤ hi - lo := by
    rcases hcw with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1, h2] <;> omega
  have hEc' : 5994 * (P : ℤ) ≤ 10000 * (Ec : ℤ) := by
    have : 5994 * P ≤ 10000 * Ec := by omega
    exact_mod_cast this
  set S : ℕ := (7998 * P - 1000 * dd) / 10000 with hSdef
  have hSn : 10000 * S ≤ 7998 * P - 1000 * dd ∧ 7998 * P - 1000 * dd < 10000 * S + 10000 := by
    rw [hSdef]; omega
  have hsq : 2 * (S : ℤ) + 3 ≤ Es := by
    have : 2 * S + 3 ≤ Es := by omega
    exact_mod_cast this
  have hSr : 3997 / 10000 * (P : ℝ) ≤ S := by
    have : 3997 * P ≤ 10000 * S := by omega
    have h' : (3997 : ℝ) * P ≤ 10000 * S := by exact_mod_cast this
    linarith
  have hPr' : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hsqrt := Real.sq_sqrt (Nat.cast_nonneg P : (0 : ℝ) ≤ P)
  have hsqrt0 := Real.sqrt_nonneg (P : ℝ)
  have hhv : (v₀ = 2 ∨ v₀ = -2) ∨ (v₀ = 6 ∨ v₀ = -6) := by
    rcases hv with h | h | h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr h)
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  rcases hhv with h22 | h26
  · -- row (2, 2): the perturbed weight
    have hav : |v₀| = 2 := by rcases h22 with rfl | rfl <;> norm_num
    have hav4 : |4 * (P : ℤ) * v₀| = 8 * P := by
      rw [abs_mul, hav, abs_of_pos (by positivity : (0 : ℤ) < 4 * P)]; ring
    have h1 : (P : ℤ) ∣ (ys : ℤ) ^ 6 - 1 := by
      have : (v₀ / 2) ^ 2 = 1 := by rcases h22 with rfl | rfl <;> norm_num
      rw [this] at hs6; exact hs6
    set H : ℕ := 4 * (375 * P / 10000 / 4) with hHdef
    set R : ℕ := (1000 * dd - 1501 * P) / 10000 with hRdef
    have hHn : 10000 * H ≤ 375 * P ∧ 375 * P < 10000 * H + 40000 := by rw [hHdef]; omega
    have hRn : 10000 * R ≤ 1000 * dd - 1501 * P ∧ 1000 * dd - 1501 * P < 10000 * R + 10000 := by
      rw [hRdef]; omega
    refine l23_main hP hP2 hys hPy hPys hrel hh hv0 hεs (H := H) (S := S) (R := R) (J := 700) (V := 700)
      true (by omega) (by omega) ⟨2 * (375 * P / 10000 / 4), by rw [hHdef]; ring⟩
      (fun _ => ⟨⟨375 * P / 10000 / 4, by rw [hHdef]⟩, by omega⟩) (by omega) (by omega) (by omega)
      (by omega) (by norm_num) (by omega) (by norm_num) (by omega) ?_ ?_ hsq ?_ ?_
    · intro r n hr0 hr
      have := l23_sep22 hP hP2 h1 (hns h22) r n hr0 (by exact_mod_cast hr)
      exact_mod_cast this
    · show 849 / 1000 * √(P : ℝ) * H * S * R < 7 / 8 * ((H : ℝ) ^ 2 / ((2 * P : ℕ) : ℝ)) *
        ((S : ℝ) ^ 2 * (R : ℝ) ^ 2 / ((2 * P : ℕ) : ℝ) -
          (R : ℝ) * ((2 * P : ℕ) : ℝ) ^ 2 / (3.14 ^ 2 * ((700 : ℕ) : ℝ) ^ 2) -
          (S : ℝ) * ((2 * P : ℕ) : ℝ) ^ 2 / (3.14 ^ 2 * ((700 : ℕ) : ℝ) ^ 2))
      have hHr : 3749 / 100000 * (P : ℝ) ≤ H := by
        have : (375 : ℝ) * P < 10000 * H + 40000 := by exact_mod_cast hHn.2
        linarith
      have hRr : 1495 / 10000 * (P : ℝ) ≤ R := by
        have : 1495 * P ≤ 10000 * R := by omega
        have h' : (1495 : ℝ) * P ≤ 10000 * R := by exact_mod_cast this
        linarith
      have hSRr : 748 / 10000 * (P : ℝ) ^ 2 ≤ (S : ℝ) * R := by
        have hd1 : (5994 : ℝ) * P ≤ 2000 * dd := by exact_mod_cast hdd.1
        have hd2 : (dd : ℝ) ≤ 4 * P := by exact_mod_cast hdd.2.1
        have hs1 : (7998 : ℝ) * P - 1000 * dd < 10000 * S + 10000 := by
          have := hSn.2
          have h' : ((7998 * P - 1000 * dd : ℕ) : ℝ) < ((10000 * S + 10000 : ℕ) : ℝ) := by exact_mod_cast this
          rw [Nat.cast_sub (by omega)] at h'
          push_cast at h'
          linarith
        have hr1 : (1000 : ℝ) * dd - 1501 * P < 10000 * R + 10000 := by
          have := hRn.2
          have h' : ((1000 * dd - 1501 * P : ℕ) : ℝ) < ((10000 * R + 10000 : ℕ) : ℝ) := by exact_mod_cast this
          rw [Nat.cast_sub (by omega)] at h'
          push_cast at h'
          linarith
        have a1 : ((7998 : ℝ) * P - 1000 * dd) / 10000 - 1 ≤ S := by linarith
        have a2 : ((1000 : ℝ) * dd - 1501 * P) / 10000 - 1 ≤ R := by linarith
        have a3 : (0 : ℝ) ≤ ((1000 : ℝ) * dd - 1501 * P) / 10000 - 1 := by linarith
        have a4 : (0 : ℝ) ≤ S := by positivity
        have a5 := mul_le_mul a1 a2 a3 a4
        have b1 : (0 : ℝ) ≤ ((dd : ℝ) - 2997 / 1000 * P) * (6502 / 1000 * P - dd) :=
          mul_nonneg (by linarith) (by linarith)
        have b2 : (0 : ℝ) ≤ (P : ℝ) * (P - 2000000) := mul_nonneg (by positivity) (by linarith)
        nlinarith
      have hN : ((2 * P : ℕ) : ℝ) = 2 * (P : ℝ) := by push_cast; ring
      have h700 : ((700 : ℕ) : ℝ) = 700 := by norm_num
      rw [hN, h700]
      exact l23_core hPr' hsqrt0 hsqrt hHr hSr hRr hSRr
    · omega
    · rw [hav, hav4]
      have hRR : 10000 * R ≤ 1000 * dd - 1501 * P := hRn.1
      have L1 : 8 * ((H : ℤ) - 1) ≤ 2 * P - 8 - 2 * R := by omega
      have L2 : 4 + 4 * ((H : ℤ) - 1) ≤ 2 * P - 8 - 2 * R := by omega
      have L3 : 2 * (R : ℤ) + 4 * H + 6 ≤ hi - lo - 4 * ((H : ℤ) - 1) - 1 := by omega
      have hP8 : (0 : ℤ) ≤ 8 * P := by positivity
      have M1 := mul_le_mul_of_nonneg_left L1 hP8
      have M2 := mul_le_mul_of_nonneg_left L2 hP8
      have M3 := mul_le_mul_of_nonneg_left L3 hP8
      apply max_le
      · linarith
      · have hm : max (2 * (8 * (P : ℤ))) (16 * (P : ℤ) ^ 2 - 8 * P * (hi - lo - 4 * ((H : ℤ) - 1) - 1)) ≤
            8 * P * (2 * P - 8 - 2 * R) - 8 * P * 2 - 16 * P * 2 * ((H : ℤ) - 1) :=
          max_le (by linarith) (by linarith)
        linarith
  · -- row (2, 6): the ordinary triangle
    have hav : |v₀| = 6 := by rcases h26 with rfl | rfl <;> norm_num
    have hav4 : |4 * (P : ℤ) * v₀| = 24 * P := by
      rw [abs_mul, hav, abs_of_pos (by positivity : (0 : ℤ) < 4 * P)]; ring
    have h9 : (P : ℤ) ∣ (ys : ℤ) ^ 6 - 9 := by
      have : (v₀ / 2) ^ 2 = 9 := by rcases h26 with rfl | rfl <;> norm_num
      rw [this] at hs6; exact hs6
    set H : ℕ := 4 * (4 * P / 100 / 4) with hHdef
    set R : ℕ := 41 * P / 100 with hRdef
    have hHn : 100 * H ≤ 4 * P ∧ 4 * P < 100 * H + 400 := by rw [hHdef]; omega
    have hRn : 100 * R ≤ 41 * P ∧ 41 * P < 100 * R + 100 := by rw [hRdef]; omega
    refine l23_main hP hP2 hys hPy hPys hrel hh hv0 hεs (H := H) (S := S) (R := R) (J := 55) (V := 55)
      false (by omega) (by omega) ⟨2 * (4 * P / 100 / 4), by rw [hHdef]; ring⟩
      (fun h' => absurd h' (by decide)) (by omega) (by omega) (by omega)
      (by omega) (by norm_num) (by omega) (by norm_num) (by omega) ?_ ?_ hsq ?_ ?_
    · intro r n hr0 hr
      have := l23_sep26 hP hP2 h9 r n hr0 (by exact_mod_cast hr)
      exact_mod_cast this
    · show 1 * √(P : ℝ) * H * S * R < 1 * ((H : ℝ) ^ 2 / ((2 * P : ℕ) : ℝ)) *
        ((S : ℝ) ^ 2 * (R : ℝ) ^ 2 / ((2 * P : ℕ) : ℝ) -
          (R : ℝ) * ((2 * P : ℕ) : ℝ) ^ 2 / (3.14 ^ 2 * ((55 : ℕ) : ℝ) ^ 2) -
          (S : ℝ) * ((2 * P : ℕ) : ℝ) ^ 2 / (3.14 ^ 2 * ((55 : ℕ) : ℝ) ^ 2))
      have hHr : 3999 / 100000 * (P : ℝ) ≤ H := by
        have : (4 : ℝ) * P < 100 * H + 400 := by exact_mod_cast hHn.2
        linarith
      have hRr : 4099 / 10000 * (P : ℝ) ≤ R := by
        have : (41 : ℝ) * P < 100 * R + 100 := by exact_mod_cast hRn.2
        linarith
      have hN : ((2 * P : ℕ) : ℝ) = 2 * (P : ℝ) := by push_cast; ring
      have h55 : ((55 : ℕ) : ℝ) = 55 := by norm_num
      rw [hN, h55, one_mul, one_mul]
      exact l23_core26 hPr' hsqrt0 hsqrt hHr hSr hRr
    · omega
    · rw [hav, hav4]
      have L1 : 24 * ((H : ℤ) - 1) ≤ 2 * P - 8 - 2 * R := by omega
      have L2 : 12 + 12 * ((H : ℤ) - 1) ≤ 2 * P - 8 - 2 * R := by omega
      have L3 : 2 * (R : ℤ) + 12 * H + 2 ≤ 3 * (hi - lo - 4 * ((H : ℤ) - 1) - 1) := by omega
      have hP8 : (0 : ℤ) ≤ 8 * P := by positivity
      have M1 := mul_le_mul_of_nonneg_left L1 hP8
      have M2 := mul_le_mul_of_nonneg_left L2 hP8
      have M3 := mul_le_mul_of_nonneg_left L3 hP8
      apply max_le
      · linarith
      · have hm : max (2 * (24 * (P : ℤ))) (16 * (P : ℤ) ^ 2 - 24 * P * (hi - lo - 4 * ((H : ℤ) - 1) - 1)) ≤
            8 * P * (2 * P - 8 - 2 * R) - 8 * P * 6 - 16 * P * 6 * ((H : ℤ) - 1) :=
          max_le (by linarith) (by linarith)
        linarith

end F12S.R11
