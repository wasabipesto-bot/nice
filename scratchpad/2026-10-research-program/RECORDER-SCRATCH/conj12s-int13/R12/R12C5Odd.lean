import R12C4bGrid

/-!
# Round 12, leg L11: C5 `odd_rel` (ND §3, "Odd r", first half) (`R12C5Odd`)

From C4b: `1/2 ≤ Σ_{1 ≤ j < 2K} 2f(h_j/b)·|U(h_j)| + .0013·(2b/T) + 8/b³` with `2f ≤ 1`, `2K − 1 ≤ 143`,
`2b/T < 45.1`: since `143·.003 + .0013·45.1 + 8/b³ < 1/2` one index `j` has `|U(h_j)| ≥ .003`. For it
`e = gcd(j, K/d)`, `r = (K/d)/e ∈ {1, 3, 9}`, `N = j/e ≤ 143`: `h_j·X·r = N·Z·m`, `gcd(NZ, r) = 1`, `m | h_j·c₁·r`.
C0 (ii) with `θ = ‖NZ/m‖` (`r` odd) gives `m·θ < 700` (`c5_theta`: first `sin(πθ) ≥ 2θ`, then `θ ≤ .001` and
`sin(πθ) ≥ 3.14θ`, the text's route); so `NZ = mH′ + t′`, `|t′| < 700`, and dividing by `gcd(N, H′)` gives the
relation. Helpers carry the prefix `c5_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

lemma c5_Fmin_le (t : ℝ) : Fmin t ≤ 1 / 2 := by
  unfold Fmin
  split_ifs with h
  · have h0 : 0 ≤ π * |t| := by positivity
    have h1 := Real.sin_le h0
    have h2 : Real.sin (π * |t|) / π ≤ |t| := by
      rw [div_le_iff₀ Real.pi_pos]; linarith
    linarith
  · norm_num

lemma c5_jordan {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 1 / 2) : 2 * θ ≤ Real.sin (π * θ) := by
  have h := Real.mul_le_sin (x := π * θ) (by positivity) (by nlinarith [Real.pi_pos])
  have e : 2 / π * (π * θ) = 2 * θ := by field_simp
  rw [e] at h
  exact h

lemma c5_sin314 {θ : ℝ} (hθ0 : 0 < θ) (hθ3 : θ ≤ 1 / 1000) : 314 / 100 * θ ≤ Real.sin (π * θ) := by
  have hpi1 : (3141592 : ℝ) / 1000000 < π := lt_of_eq_of_lt (by norm_num) Real.pi_gt_d6
  have hpi2 : π < (315 : ℝ) / 100 := lt_of_lt_of_eq Real.pi_lt_d2 (by norm_num)
  have hx : 0 < π * θ := mul_pos Real.pi_pos hθ0
  have hx1 : π * θ ≤ 315 / 100000 := by
    have := mul_le_mul hpi2.le hθ3 hθ0.le (by norm_num)
    linarith
  have hcube := Real.sin_gt_sub_cube hx
  have hx3 : (π * θ) ^ 3 ≤ (315 / 100000) ^ 2 * (π * θ) := by
    have h1 : (π * θ) ^ 2 ≤ (315 / 100000) ^ 2 := pow_le_pow_left₀ hx.le hx1 2
    calc (π * θ) ^ 3 = (π * θ) ^ 2 * (π * θ) := by ring
      _ ≤ (315 / 100000) ^ 2 * (π * θ) := mul_le_mul_of_nonneg_right h1 hx.le
  have hpθ : 3141592 / 1000000 * θ ≤ π * θ := mul_le_mul_of_nonneg_right hpi1.le hθ0.le
  nlinarith

/-- the inversion of (ii) for `r ≤ 9`, `|U| ≥ .003`: `m·θ < 700` -/
lemma c5_theta {U θ T M R : ℝ} (hU : 3 / 1000 ≤ U)
    (hb : U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2)) (hθ0 : 0 < θ) (hθ1 : θ ≤ 1 / 2) (hR0 : 0 ≤ R)
    (hR : R ≤ 9) (hT : 4439 / 100000 * M ≤ T) (hM : 9 * 2 ^ 58 ≤ M) : M * θ < 700 := by
  have hM0 : 0 < M := by linarith [show (0 : ℝ) < 9 * 2 ^ 58 by norm_num]
  have hT0 : 0 < T := by nlinarith
  have hs0 : 0 < Real.sin (π * θ) := by
    apply Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos hθ0)
    nlinarith [Real.pi_pos]
  have hsq : √R ≤ 3 := by
    calc √R ≤ √9 := Real.sqrt_le_sqrt hR
      _ = 3 := by rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hRsq : R * √R ≤ 9 * 3 := mul_le_mul hR hsq (Real.sqrt_nonneg _) (by norm_num)
  have hmain : 3 / 1000 * (T ^ 2 * Real.sin (π * θ) ^ 2) ≤ 9 * 3 := by
    have h1 := hU.trans hb
    rw [le_div_iff₀ (mul_pos (pow_pos hT0 2) (pow_pos hs0 2))] at h1
    linarith
  have hJ := c5_jordan hθ0.le hθ1
  have hTM : (4439 / 100000 * M) ^ 2 ≤ T ^ 2 := pow_le_pow_left₀ (by positivity) hT 2
  have hst : (4439 / 100000 * M) ^ 2 * (2 * θ) ^ 2 ≤ T ^ 2 * Real.sin (π * θ) ^ 2 :=
    mul_le_mul hTM (pow_le_pow_left₀ (by positivity) hJ 2) (by positivity) (by positivity)
  have hθ3 : θ ≤ 1 / 1000 := by
    by_contra hc
    push Not at hc
    have h1 : M / 1000 ≤ M * θ := by nlinarith
    have h2 : (M / 1000) ^ 2 ≤ (M * θ) ^ 2 := pow_le_pow_left₀ (by positivity) h1 2
    have h3 : ((9 * 2 ^ 58 : ℝ) / 1000) ^ 2 ≤ (M / 1000) ^ 2 :=
      pow_le_pow_left₀ (by positivity) (by linarith) 2
    nlinarith [hst, hmain, h2, h3]
  have h314 := c5_sin314 hθ0 hθ3
  have hst2 : (4439 / 100000 * M) ^ 2 * (314 / 100 * θ) ^ 2 ≤ T ^ 2 * Real.sin (π * θ) ^ 2 :=
    mul_le_mul hTM (pow_le_pow_left₀ (by positivity) h314 2) (by positivity) (by positivity)
  have hfin : (M * θ) ^ 2 < 700 ^ 2 := by nlinarith [hst2, hmain]
  by_contra hc
  push Not at hc
  have := pow_le_pow_left₀ (by norm_num) hc 2
  linarith

/-- an integer prime to three is prime to nine -/
lemma c5_cop9 {Z : ℤ} (h3 : ¬ (3 : ℤ) ∣ Z) : IsCoprime (9 : ℤ) Z := by
  have h3' : IsCoprime (3 : ℤ) Z := by
    have : Z % 3 = 1 ∨ Z % 3 = 2 := by omega
    rcases this with h1 | h1
    · exact ⟨-(Z / 3), 1, by omega⟩
    · exact ⟨-(2 * (Z / 3) + 1), 2, by omega⟩
  have h9 : IsCoprime ((3 : ℤ) ^ 2) Z := h3'.pow_left
  rw [show (9 : ℤ) = 3 ^ 2 by norm_num]
  exact h9

/-- C5 `odd_rel` (ND §3, "Odd r", first half): one grid index has `|U| ≥ .003`, hence `qZ = mH + t` with
`gcd(q, H) = 1`, `1 ≤ q ≤ 143`, `|t| ≤ 700` (from C4b and C0) -/
theorem odd_rel {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ (q : ℕ) (H t : ℤ), 1 ≤ q ∧ q ≤ 143 ∧ |t| ≤ 700 ∧ Int.gcd H q = 1 ∧ (q : ℤ) * Z = (m : ℤ) * H + t := by
  have hm := hT.hm
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hT.i58
  have hmbig : 9 * 2 ^ 58 ≤ m := by rw [hm]; omega
  have hmbig' : 2594073385365405696 ≤ m := by norm_num at hmbig; exact hmbig
  have hE := c4_E m
  have hT1 : 1 ≤ T39 m := by show 1 ≤ (E39 m - 5) / 2; omega
  have hd : d = 1 ∨ d = 8 ∨ d = 9 := by
    rcases hT.row with ⟨hd' | hd', _⟩ | ⟨hd', _⟩ <;> simp [hd']
  have hK72 : Kgrid d ≤ 72 := by unfold Kgrid; split_ifs <;> norm_num
  have hTR := c4_T (m := m) (by omega)
  have hMR : (9 * 2 ^ 58 : ℝ) ≤ m := by exact_mod_cast hmbig
  have hMR' : (2594073385365405696 : ℝ) ≤ m := by exact_mod_cast hmbig'
  obtain ⟨k₀, hk₀⟩ := grid_cert hT
  -- one index with `|U| ≥ .003`
  obtain ⟨j, hj, hUj⟩ : ∃ j ∈ Finset.Icc 1 (2 * Kgrid d - 1),
      (3 / 1000 : ℝ) ≤ ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ)‖ := by
    by_contra hno
    push Not at hno
    have hs : ∑ j ∈ Finset.Icc 1 (2 * Kgrid d - 1),
        2 * Fmin (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ)‖ ≤
        ∑ j ∈ Finset.Icc 1 (2 * Kgrid d - 1), (3 / 1000 : ℝ) := by
      refine sum_le_sum (fun j hj => ?_)
      have h1 := c5_Fmin_le (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1))
      have h2 := x2_Fmin_nonneg (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1))
      have h3 := hno j hj
      have h4 := norm_nonneg (Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ))
      nlinarith
    rw [sum_const, Nat.card_Icc, nsmul_eq_mul] at hs
    have hcard : ((2 * Kgrid d - 1 + 1 - 1 : ℕ) : ℝ) ≤ 143 := by
      exact_mod_cast (by omega : 2 * Kgrid d - 1 + 1 - 1 ≤ 143)
    have hT0 : (0 : ℝ) < T39 m := by linarith
    have hbT : 2 * ((m : ℝ) + 1) / (T39 m : ℝ) ≤ 451 / 10 := by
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
  obtain ⟨e, he⟩ : ∃ e, e = Nat.gcd j (Kd d) := ⟨_, rfl⟩
  have he0 : 0 < e := by rw [he]; exact Nat.gcd_pos_of_pos_left _ hj.1
  obtain ⟨r, hr⟩ : ∃ r, r = Kd d / e := ⟨_, rfl⟩
  obtain ⟨N, hN⟩ : ∃ N, N = j / e := ⟨_, rfl⟩
  have e1 : N * e = j := by rw [hN, he]; exact Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have e2 : r * e = Kd d := by rw [hr, he]; exact Nat.div_mul_cancel (Nat.gcd_dvd_right _ _)
  have hcopNr : Nat.Coprime N r := by
    rw [hN, hr, he]; exact Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_left _ hj.1)
  have hKd9 : Kd d ∣ 9 := by unfold Kd; split_ifs <;> norm_num
  have hrKd : r ∣ Kd d := Dvd.intro e e2
  have hr9 : r ∣ 9 := hrKd.trans hKd9
  have hr1 : 1 ≤ r := Nat.pos_of_dvd_of_pos hr9 (by norm_num)
  have hrodd : r % 2 = 1 := Nat.odd_iff.mp ((by decide : Odd 9).of_dvd_nat hr9)
  have hrR : (r : ℝ) ≤ 9 := by exact_mod_cast Nat.le_of_dvd (by norm_num) hr9
  have hN1 : 1 ≤ N := by
    rcases Nat.eq_zero_or_pos N with h0 | h0
    · rw [h0, zero_mul] at e1; omega
    · exact h0
  have hN143 : N ≤ 143 := by
    have : N ≤ N * e := Nat.le_mul_of_pos_right N he0
    omega
  have e3 : (m / Kgrid d) * d * Kd d = m := by
    rw [hm]
    rcases hd with rfl | rfl | rfl
    · show 9 * 2 ^ i / 9 * 1 * 9 = 9 * 2 ^ i; omega
    · obtain ⟨k, hk⟩ : ∃ k, i = k + 3 := ⟨i - 3, by have := hT.i58; omega⟩
      rw [hk, pow_add, show (2 : ℕ) ^ 3 = 8 from rfl]
      show 9 * (2 ^ k * 8) / 72 * 8 * 9 = 9 * (2 ^ k * 8)
      omega
    · show 9 * 2 ^ i / 9 * 9 * 1 = 9 * 2 ^ i; omega
  have hrelN : j * (m / Kgrid d) * d * r = N * m := by
    have key : j * (m / Kgrid d) * d * r * e = N * m * e := by
      calc j * (m / Kgrid d) * d * r * e = j * ((m / Kgrid d) * d * (r * e)) := by ring
        _ = j * m := by rw [e2, e3]
        _ = N * m * e := by rw [← e1]; ring
    exact Nat.eq_of_mul_eq_mul_right he0 key
  have hrelZ : (j : ℤ) * ((m : ℤ) / (Kgrid d : ℤ)) * d * r = N * m := by exact_mod_cast hrelN
  obtain ⟨Aint, hAint⟩ : ∃ a : ℤ, a = (N : ℤ) * Z := ⟨_, rfl⟩
  have hrel : ((j * (m / Kgrid d) : ℕ) : ℤ) * X * r = Aint * m := by
    rw [hAint, hT.hX]; push_cast; linear_combination Z * hrelZ
  have hlin : (m : ℤ) ∣ ((j * (m / Kgrid d) : ℕ) : ℤ) * c₁ * r := by
    obtain ⟨c', hc'⟩ := hT.lin
    exact ⟨N * c', by rw [hc']; push_cast; linear_combination c' * hrelZ⟩
  have hZr : IsCoprime (r : ℤ) Z := by
    rcases hT.row with ⟨_, h3⟩ | ⟨hd9, _⟩
    · exact (c5_cop9 h3).of_isCoprime_of_dvd_left (by exact_mod_cast hr9)
    · subst hd9
      have : r ∣ 1 := hrKd
      exact isCoprime_one_left.of_isCoprime_of_dvd_left (by exact_mod_cast this)
  have hA : Int.gcd Aint r = 1 := by
    rw [hAint]
    exact Int.isCoprime_iff_gcd_eq_one.mp ((Nat.isCoprime_iff_coprime.mpr hcopNr).mul_left hZr.symm)
  have hc := cube_bounds (m := m) (by omega) c₀ hT.eta (T := T39 m) hT1 k₀ hr1 hA hrel hlin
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
  have htl : |t'| < 700 := by
    have hR : |(t' : ℝ)| < 700 := by
      rw [htabs]
      rcases (abs_nonneg (y - H')).lt_or_eq with hθ | hθ
      · exact c5_theta hUj (b3 hθ) hθ (by rw [hH']; exact abs_sub_round y) (by positivity) hrR hTR hMR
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
    (Nat.div_le_self N g).trans hN143, ?_, ?_, ?_⟩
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

end F12S.R12
