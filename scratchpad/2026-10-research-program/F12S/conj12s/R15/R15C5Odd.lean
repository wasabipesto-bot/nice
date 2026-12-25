import R12C5Odd
import R12C0Cube
import R14A0T
import R15C4bGrid
import R15Defs

/-!
# Round 15, leg C5 (`R15C5Odd`): TD §5, "Odd r", first half

Leg C5 of round 15, proved (builder 1); statement frozen (`F12S/DESIGN-ROUND15.md` Part 3). Model module: `R12C5Odd` (constants `.009`, `47`, `200`; at most 47 grid indices, `r ≤ 3`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- `K/d`: `3` for `d = 1, 8` and `1` for `d = 3` -/
def c5_Kd41 (d : ℕ) : ℕ := if d = 3 then 1 else 3

/-- the inversion of (ii) for `r ≤ 3`, `|U| ≥ .009`: `m·θ < 200` -/
lemma c5_theta41 {U θ T M R : ℝ} (hU : 9 / 1000 ≤ U)
    (hb : U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2)) (hθ0 : 0 < θ) (hθ1 : θ ≤ 1 / 2) (hR0 : 0 ≤ R)
    (hR : R ≤ 3) (hT : 4199 / 100000 * M ≤ T) (hM : 3 * 2 ^ 58 ≤ M) : M * θ < 200 := by
  have hM0 : 0 < M := by linarith [show (0 : ℝ) < 3 * 2 ^ 58 by norm_num]
  have hT0 : 0 < T := by nlinarith
  have hs0 : 0 < Real.sin (π * θ) := by
    apply Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos hθ0)
    nlinarith [Real.pi_pos]
  have hsq : √R ≤ 2 := by
    calc √R ≤ √4 := Real.sqrt_le_sqrt (by linarith)
      _ = 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hRsq : R * √R ≤ 3 * 2 := mul_le_mul hR hsq (Real.sqrt_nonneg _) (by norm_num)
  have hmain : 9 / 1000 * (T ^ 2 * Real.sin (π * θ) ^ 2) ≤ 3 * 2 := by
    have h1 := hU.trans hb
    rw [le_div_iff₀ (mul_pos (pow_pos hT0 2) (pow_pos hs0 2))] at h1
    linarith
  have hJ := c5_jordan hθ0.le hθ1
  have hTM : (4199 / 100000 * M) ^ 2 ≤ T ^ 2 := pow_le_pow_left₀ (by positivity) hT 2
  have hst : (4199 / 100000 * M) ^ 2 * (2 * θ) ^ 2 ≤ T ^ 2 * Real.sin (π * θ) ^ 2 :=
    mul_le_mul hTM (pow_le_pow_left₀ (by positivity) hJ 2) (by positivity) (by positivity)
  have hθ3 : θ ≤ 1 / 1000 := by
    by_contra hc
    push Not at hc
    have h1 : M / 1000 ≤ M * θ := by nlinarith
    have h2 : (M / 1000) ^ 2 ≤ (M * θ) ^ 2 := pow_le_pow_left₀ (by positivity) h1 2
    have h3 : ((3 * 2 ^ 58 : ℝ) / 1000) ^ 2 ≤ (M / 1000) ^ 2 :=
      pow_le_pow_left₀ (by positivity) (by linarith) 2
    nlinarith [hst, hmain, h2, h3]
  have h314 := c5_sin314 hθ0 hθ3
  have hst2 : (4199 / 100000 * M) ^ 2 * (314 / 100 * θ) ^ 2 ≤ T ^ 2 * Real.sin (π * θ) ^ 2 :=
    mul_le_mul hTM (pow_le_pow_left₀ (by positivity) h314 2) (by positivity) (by positivity)
  have hfin : (M * θ) ^ 2 < 200 ^ 2 := by nlinarith [hst2, hmain]
  by_contra hc
  push Not at hc
  have := pow_le_pow_left₀ (by norm_num) hc 2
  linarith

/-- an integer prime to three is prime to three -/
lemma c5_cop3_41 {Z : ℤ} (h3 : ¬ (3 : ℤ) ∣ Z) : IsCoprime (3 : ℤ) Z := by
  have : Z % 3 = 1 ∨ Z % 3 = 2 := by omega
  rcases this with h1 | h1
  · exact ⟨-(Z / 3), 1, by omega⟩
  · exact ⟨-(2 * (Z / 3) + 1), 2, by omega⟩

/-- C5 `odd_rel41` (TD §5, "Odd r", first half): one grid index has `|U| ≥ .009`, hence `qZ = mH + t` with
`gcd(q, H) = 1`, `1 ≤ q ≤ 47`, `|t| ≤ 200` (from C4b and round 12's `cube_bounds`). Round 12's `odd_rel` with the
constants of TD -/
theorem odd_rel41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ (q : ℕ) (H t : ℤ), 1 ≤ q ∧ q ≤ 47 ∧ |t| ≤ 200 ∧ Int.gcd H q = 1 ∧ (q : ℤ) * Z = (m : ℤ) * H + t := by
  have hm := hT.hm
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hT.i58
  have hmbig : 3 * 2 ^ 58 ≤ m := by rw [hm]; omega
  have hmbig' : 864691128455135232 ≤ m := by norm_num at hmbig; exact hmbig
  have hE := c4_E41 m
  have hT1 : 1 ≤ T41 m := by show 1 ≤ (E41 m - 5) / 2; omega
  have hd : d = 1 ∨ d = 8 ∨ d = 3 := by
    rcases hT.row with ⟨hd' | hd', _⟩ | ⟨hd', _⟩ <;> simp [hd']
  have hK24 : Kg14 d ≤ 24 := by unfold Kg14; split_ifs <;> norm_num
  have hTR := t41_ge (m := m) (by omega)
  have hMR : (3 * 2 ^ 58 : ℝ) ≤ m := by exact_mod_cast hmbig
  have hMR' : (864691128455135232 : ℝ) ≤ m := by exact_mod_cast hmbig'
  obtain ⟨k₀, hk₀⟩ := grid_cert41 hT
  -- one index with `|U| ≥ .009`
  obtain ⟨j, hj, hUj⟩ : ∃ j ∈ Finset.Icc 1 (2 * Kg14 d - 1),
      (9 / 1000 : ℝ) ≤ ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ)‖ := by
    by_contra hno
    push Not at hno
    have hs : ∑ j ∈ Finset.Icc 1 (2 * Kg14 d - 1),
        2 * Fmin (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ)‖ ≤
        ∑ j ∈ Finset.Icc 1 (2 * Kg14 d - 1), (9 / 1000 : ℝ) := by
      refine sum_le_sum (fun j hj => ?_)
      have h1 := c5_Fmin_le (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1))
      have h2 := x2_Fmin_nonneg (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1))
      have h3 := hno j hj
      have h4 := norm_nonneg (Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ))
      nlinarith
    rw [sum_const, Nat.card_Icc, nsmul_eq_mul] at hs
    have hcard : ((2 * Kg14 d - 1 + 1 - 1 : ℕ) : ℝ) ≤ 47 := by
      exact_mod_cast (by omega : 2 * Kg14 d - 1 + 1 - 1 ≤ 47)
    have hT0 : (0 : ℝ) < T41 m := by linarith
    have hbT : 2 * ((m : ℝ) + 1) / (T41 m : ℝ) ≤ 477 / 10 := by
      rw [div_le_iff₀ hT0]; linarith
    have hb3 : 8 / ((m : ℝ) + 1) ^ 3 ≤ 1 / 1000 := by
      have h20 : (20 : ℝ) ≤ m + 1 := by linarith
      have h8 : (8000 : ℝ) ≤ ((m : ℝ) + 1) ^ 3 := by
        calc (8000 : ℝ) = 20 ^ 3 := by norm_num
          _ ≤ ((m : ℝ) + 1) ^ 3 := pow_le_pow_left₀ (by norm_num) h20 3
      rw [div_le_iff₀ (by positivity)]; linarith
    linarith [hk₀, hs, hcard, hbT, hb3]
  rw [Finset.mem_Icc] at hj
  -- the grid data `e`, `r`, `N`
  obtain ⟨e, he⟩ : ∃ e, e = Nat.gcd j (c5_Kd41 d) := ⟨_, rfl⟩
  have he0 : 0 < e := by rw [he]; exact Nat.gcd_pos_of_pos_left _ hj.1
  obtain ⟨r, hr⟩ : ∃ r, r = c5_Kd41 d / e := ⟨_, rfl⟩
  obtain ⟨N, hN⟩ : ∃ N, N = j / e := ⟨_, rfl⟩
  have e1 : N * e = j := by rw [hN, he]; exact Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have e2 : r * e = c5_Kd41 d := by rw [hr, he]; exact Nat.div_mul_cancel (Nat.gcd_dvd_right _ _)
  have hcopNr : Nat.Coprime N r := by
    rw [hN, hr, he]; exact Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_left _ hj.1)
  have hKd3 : c5_Kd41 d ∣ 3 := by unfold c5_Kd41; split_ifs <;> norm_num
  have hrKd : r ∣ c5_Kd41 d := Dvd.intro e e2
  have hr3 : r ∣ 3 := hrKd.trans hKd3
  have hr1 : 1 ≤ r := Nat.pos_of_dvd_of_pos hr3 (by norm_num)
  have hrodd : r % 2 = 1 := Nat.odd_iff.mp ((by decide : Odd 3).of_dvd_nat hr3)
  have hrR : (r : ℝ) ≤ 3 := by exact_mod_cast Nat.le_of_dvd (by norm_num) hr3
  have hN1 : 1 ≤ N := by
    rcases Nat.eq_zero_or_pos N with h0 | h0
    · rw [h0, zero_mul] at e1; omega
    · exact h0
  have hN47 : N ≤ 47 := by
    have : N ≤ N * e := Nat.le_mul_of_pos_right N he0
    omega
  have e3 : (m / Kg14 d) * d * c5_Kd41 d = m := by
    rw [hm]
    rcases hd with rfl | rfl | rfl
    · show 3 * 2 ^ i / 3 * 1 * 3 = 3 * 2 ^ i; omega
    · obtain ⟨k, hk⟩ : ∃ k, i = k + 3 := ⟨i - 3, by have := hT.i58; omega⟩
      rw [hk, pow_add, show (2 : ℕ) ^ 3 = 8 from rfl]
      show 3 * (2 ^ k * 8) / 24 * 8 * 3 = 3 * (2 ^ k * 8)
      omega
    · show 3 * 2 ^ i / 3 * 3 * 1 = 3 * 2 ^ i; omega
  have hrelN : j * (m / Kg14 d) * d * r = N * m := by
    have key : j * (m / Kg14 d) * d * r * e = N * m * e := by
      calc j * (m / Kg14 d) * d * r * e = j * ((m / Kg14 d) * d * (r * e)) := by ring
        _ = j * m := by rw [e2, e3]
        _ = N * m * e := by rw [← e1]; ring
    exact Nat.eq_of_mul_eq_mul_right he0 key
  have hrelZ : (j : ℤ) * ((m : ℤ) / (Kg14 d : ℤ)) * d * r = N * m := by exact_mod_cast hrelN
  obtain ⟨Aint, hAint⟩ : ∃ a : ℤ, a = (N : ℤ) * Z := ⟨_, rfl⟩
  have hrel : ((j * (m / Kg14 d) : ℕ) : ℤ) * X * r = Aint * m := by
    rw [hAint, hT.hX]; push_cast; linear_combination Z * hrelZ
  have hlin : (m : ℤ) ∣ ((j * (m / Kg14 d) : ℕ) : ℤ) * c₁ * r := by
    obtain ⟨c', hc'⟩ := hT.lin
    exact ⟨N * c', by rw [hc']; push_cast; linear_combination c' * hrelZ⟩
  have hZr : IsCoprime (r : ℤ) Z := by
    rcases hT.row with ⟨_, h3⟩ | ⟨hd3, _⟩
    · exact (c5_cop3_41 h3).of_isCoprime_of_dvd_left (by exact_mod_cast hr3)
    · subst hd3
      have : r ∣ 1 := hrKd
      exact isCoprime_one_left.of_isCoprime_of_dvd_left (by exact_mod_cast this)
  have hA : Int.gcd Aint r = 1 := by
    rw [hAint]
    exact Int.isCoprime_iff_gcd_eq_one.mp ((Nat.isCoprime_iff_coprime.mpr hcopNr).mul_left hZr.symm)
  have hc := cube_bounds (m := m) (by omega) c₀ hT.eta (T := T41 m) hT1 k₀ hr1 hA hrel hlin
  dsimp only at hc
  obtain ⟨-, -, b3, -⟩ := hc
  have hr2 : ¬ (r % 2 = 0) := by omega
  rw [if_neg hr2, add_zero, x3_rpow] at b3
  generalize hy : (Aint : ℝ) / m = y at b3
  obtain ⟨H', hH'⟩ : ∃ H' : ℤ, H' = round y := ⟨_, rfl⟩
  rw [← hH'] at b3
  obtain ⟨t', ht'⟩ : ∃ t' : ℤ, t' = Aint - m * H' := ⟨_, rfl⟩
  have hmpos : (0 : ℝ) < m := by linarith
  have htR : (t' : ℝ) = m * (y - H') := by
    rw [ht', ← hy]; push_cast
    field_simp
  have htabs : |(t' : ℝ)| = m * |y - H'| := by rw [htR, abs_mul, abs_of_pos hmpos]
  have htl : |t'| < 200 := by
    have hR : |(t' : ℝ)| < 200 := by
      rw [htabs]
      rcases (abs_nonneg (y - H')).lt_or_eq with hθ | hθ
      · exact c5_theta41 hUj (b3 hθ) hθ (by rw [hH']; exact abs_sub_round y) (by positivity) hrR hTR hMR
      · rw [← hθ]; norm_num
    rw [← Int.cast_abs] at hR
    exact_mod_cast hR
  -- divide by `g = gcd(H', N)`
  obtain ⟨g, hg⟩ : ∃ g, g = Int.gcd H' N := ⟨_, rfl⟩
  have hg0 : 0 < g := by rw [hg]; exact Int.gcd_pos_of_ne_zero_right _ (by exact_mod_cast (show N ≠ 0 by omega))
  have hgZ : (g : ℤ) ≠ 0 := by exact_mod_cast hg0.ne'
  have hgN : (g : ℤ) ∣ (N : ℤ) := by rw [hg]; exact Int.gcd_dvd_right _ _
  have hgH : (g : ℤ) ∣ H' := by rw [hg]; exact Int.gcd_dvd_left _ _
  have hgNn : g ∣ N := by exact_mod_cast hgN
  have hgt : (g : ℤ) ∣ t' := by
    rw [ht', hAint]
    exact dvd_sub (dvd_mul_of_dvd_left hgN Z) (dvd_mul_of_dvd_right hgH _)
  obtain ⟨qq, hqq⟩ := hgN
  obtain ⟨HH, hHH⟩ := hgH
  obtain ⟨tt, htt⟩ := hgt
  have hq : ((N / g : ℕ) : ℤ) = qq := by
    rw [Int.natCast_ediv, hqq, Int.mul_ediv_cancel_left _ hgZ]
  refine ⟨N / g, HH, tt, Nat.div_pos (Nat.le_of_dvd (by omega) hgNn) hg0,
    (Nat.div_le_self N g).trans hN47, ?_, ?_, ?_⟩
  · have h1 : |t'| = (g : ℤ) * |tt| := by rw [htt, abs_mul, abs_of_pos (by exact_mod_cast hg0)]
    have h2 : |tt| ≤ (g : ℤ) * |tt| := le_mul_of_one_le_left (abs_nonneg _) (by exact_mod_cast hg0)
    omega
  · have h1 := Int.gcd_ediv_gcd_ediv_gcd (i := H') (j := (N : ℤ)) (by rw [← hg]; exact_mod_cast hg0)
    rw [← hg, hHH, Int.mul_ediv_cancel_left _ hgZ, hqq, Int.mul_ediv_cancel_left _ hgZ] at h1
    rw [hq]
    exact h1
  · rw [hq]
    apply mul_left_cancel₀ hgZ
    have h1 : (N : ℤ) * Z = m * H' + t' := by rw [ht', hAint]; ring
    rw [hqq, hHH, htt] at h1
    linear_combination h1

end F12S.R15
