import F12S.C57.Engines

/-!
# F12S.C57.Cases37 (DESIGN-C57.md §1(c)): the valuations and cases for g = 3 and g = 7 (leg 2).
Statements as in the skeleton; the helpers `c37_*` are new and local to this file.
-/

namespace F12S.C57
open F12S F12S.C70 F12S.Next Lumen.Wall

/-! ## helpers -/

/-- gcd(m, x²) = G prime: G ∣ m and G² ∤ m (G ∣ x, so G² ∣ x²) -/
theorem c37_valP {m x G : ℕ} (hG : G.Prime) (hg : gN m x = G) : G ∣ m ∧ ¬ G * G ∣ m := by
  have hgd : Nat.gcd m (x ^ 2) = G := hg
  have hGm : G ∣ m := by rw [← hgd]; exact Nat.gcd_dvd_left _ _
  have hGx2 : G ∣ x ^ 2 := by rw [← hgd]; exact Nat.gcd_dvd_right _ _
  obtain ⟨y, hy⟩ := hG.dvd_of_dvd_pow hGx2
  refine ⟨hGm, fun h => ?_⟩
  have h2 := Nat.dvd_gcd h (⟨y ^ 2, by rw [hy]; ring⟩ : G * G ∣ x ^ 2)
  rw [hgd] at h2
  have h3 := Nat.le_of_dvd hG.pos h2
  have h4 := hG.two_le
  nlinarith

/-- G prime, G ∤ H, e = ±1: G·e is prime to H -/
theorem c37_cop (G H : ℕ) (e : ℤ) (hG : G.Prime) (hH : ¬ G ∣ H) (he : e = 1 ∨ e = -1) :
    IsCoprime ((G : ℤ) * e) (H : ℤ) := by
  have h : IsCoprime (G : ℤ) (H : ℤ) :=
    Nat.isCoprime_iff_coprime.mpr ((Nat.Prime.coprime_iff_not_dvd hG).2 hH)
  rcases he with rfl | rfl
  · simpa using h
  · simpa using h.neg_left

/-- the Bézout pair for t = G·e -/
theorem c37_bez (G H : ℕ) (e : ℤ) (hG : G.Prime) (hH : ¬ G ∣ H) (he : e = 1 ∨ e = -1) :
    ∃ z w : ℤ, (G : ℤ) * e * z = 1 + H * w := by
  obtain ⟨u, v, huv⟩ := c37_cop G H e hG hH he
  exact ⟨u, -v, by linear_combination huv⟩

theorem c37_two (U : ℕ) (h : U % 2 = 1) : IsCoprime (2 : ℤ) (U : ℤ) :=
  ⟨-((U : ℤ) / 2), 1, by omega⟩

/-- v_p(m) = v_p(g) for g = 3, 7, 8 (v_p(x²) is even) -/
theorem val3 {m x : ℕ} (hg : gN m x = 3) : 3 ∣ m ∧ ¬ 9 ∣ m := by
  obtain ⟨h1, h2⟩ := c37_valP Nat.prime_three hg
  exact ⟨h1, h2⟩

theorem val7 {m x : ℕ} (hg : gN m x = 7) : 7 ∣ m ∧ ¬ 49 ∣ m := by
  obtain ⟨h1, h2⟩ := c37_valP (by norm_num : Nat.Prime 7) hg
  exact ⟨h1, h2⟩

/-! ## 3. The cases (standing: 16·10⁶ < m, `Adm m`, 1 ≤ x < m, X = x³, e = ±1) -/

/-- g = 7, m odd: D = 1, H = m/7 odd, both types; |t| = 7, c₂ = 29; H > 2,285,714 -/
theorem g7_odd (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hg : gN m x = 7) (hodd : m % 2 = 1)
    (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = m * (7 * A) + 7 * (7 * e)) : Window m ((x : ℤ) ^ 3) := by
  obtain ⟨⟨H, hmH⟩, h49⟩ := val7 hg
  have hHo : H % 2 = 1 := by omega
  have h7H : ¬ 7 ∣ H := by
    rintro ⟨k, hk⟩; exact h49 ⟨k, by rw [hmH, hk]; ring⟩
  obtain ⟨z, w, hz⟩ := c37_bez 7 H e (by norm_num) h7H he
  push_cast at hz
  intro a
  refine placed_both (m : ℤ) ((x : ℤ) ^ 3) 7 H (7 * A) (7 * e) z w a (by rw [hmH]; push_cast; ring)
    (by omega) (by norm_num) (by omega) hX ⟨A, by ring⟩ hz ?_ ?_ ?_ ?_
  · rcases he with rfl | rfl <;> norm_num
  · -- 2·31² = 1,922 ≤ H
    rcases he with rfl | rfl <;> norm_num <;> omega
  · -- 28(m+1) ≤ 29m
    rcases he with rfl | rfl <;> norm_num <;> omega
  · -- 175,000 + 500H < 686H
    rcases he with rfl | rfl <;> norm_num <;> omega

/-- g = 7 or g = 3, least prime p of the odd part U of m/g with p ≤ 2000: D = p, H = m/(gp) (possibly even),
half-integral centres; c = 2|t| + 1 (7 or 15), H > 16·10⁶/(7·2000) > 1142 ≥ 2(c+2)² -/
theorem small_p (m x : ℕ) (A e : ℤ) (G tt : ℕ) (hG : (G = 3 ∧ tt = 3) ∨ (G = 7 ∧ tt = 7))
    (hm : 16000000 < m) (hA : Adm m) (hg : gN m x = G) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = m * (G * A) + G * (tt * e)) (j U : ℕ) (hU : m / G = 2 ^ j * U) (hUo : U % 2 = 1)
    (hU1 : U ≠ 1) (hp : U.minFac ≤ 2000) : Window m ((x : ℤ) ^ 3) := by
  obtain ⟨hG37, rfl⟩ : (G = 3 ∨ G = 7) ∧ G = tt := by omega
  have hGp : G.Prime := by rcases hG37 with rfl | rfl <;> norm_num
  obtain ⟨hGm, hGG⟩ := c37_valP hGp hg
  have hmU : m = G * (2 ^ j * U) := by rw [← hU]; exact (Nat.mul_div_cancel' hGm).symm
  have hpp : U.minFac.Prime := Nat.minFac_prime hU1
  obtain ⟨V, hV⟩ := Nat.minFac_dvd U
  generalize U.minFac = p at hpp hp hV
  have hGU : ¬ G ∣ U := by
    rintro ⟨k, hk⟩; exact hGG ⟨2 ^ j * k, by rw [hmU, hk]; ring⟩
  have hpG : p ≠ G := by rintro rfl; exact hGU ⟨V, hV⟩
  have hpo : p % 2 = 1 := by
    by_contra h
    have h2 : 2 ∣ U := dvd_trans (by omega : 2 ∣ p) ⟨V, hV⟩
    omega
  have hp2 := hpp.two_le
  have hmH : m = G * p * (2 ^ j * V) := by rw [hmU, hV]; ring
  have hGH : ¬ G ∣ 2 ^ j * V := by
    rintro ⟨k, hk⟩; exact hGG ⟨p * k, by rw [hmH, hk]; ring⟩
  generalize 2 ^ j * V = H at hmH hGH
  obtain ⟨z, w, hz⟩ := c37_bez G H e hGp hGH he
  have hm' : (m : ℤ) = G * p * H := by rw [hmH]; push_cast; ring
  have hH0 : (0 : ℤ) ≤ H := by positivity
  have hp' : (p : ℤ) ≤ 2000 := by exact_mod_cast hp
  have hmz : (16000000 : ℤ) < m := by exact_mod_cast hm
  intro a
  refine placed_half (m : ℤ) ((x : ℤ) ^ 3) p G H (G * A) (G * e) z w (2 * G + 1) a hm' (by omega)
    (by omega) (by omega) (by omega) hX (dvd_mul_right _ _) hz (by omega) (by omega) ?_ ?_ ?_
  · rcases hG37 with rfl | rfl
    · -- H ≥ 2,667 ≥ 162
      have hH : (2667 : ℤ) ≤ H := by
        by_contra h
        replace h := not_le.mp h
        push_cast at hm'
        nlinarith [mul_nonneg (sub_nonneg.2 hp') hH0]
      push_cast; nlinarith
    · -- H ≥ 1,143 ≥ 578
      have hH : (1143 : ℤ) ≤ H := by
        by_contra h
        replace h := not_le.mp h
        push_cast at hm'
        nlinarith [mul_nonneg (sub_nonneg.2 hp') hH0]
      push_cast; nlinarith
  · rcases hG37 with rfl | rfl <;> rcases he with rfl | rfl <;> norm_num <;> omega
  · rcases hG37 with rfl | rfl
    · -- 500(H + 21p + 1) < 147pH, p ≥ 5, H ≥ 2,667
      have hp5 : (5 : ℤ) ≤ p := by exact_mod_cast (show 5 ≤ p by omega)
      have hH : (2667 : ℤ) ≤ H := by
        by_contra h
        replace h := not_le.mp h
        push_cast at hm'
        nlinarith [mul_nonneg (sub_nonneg.2 hp') hH0]
      rw [hm']; push_cast
      nlinarith [mul_nonneg (sub_nonneg.2 hp5) (sub_nonneg.2 hH)]
    · -- 500(H + 45p + 1) < 343pH, p ≥ 3, H ≥ 1,143
      have hp3 : (3 : ℤ) ≤ p := by exact_mod_cast (show 3 ≤ p by omega)
      have hH : (1143 : ℤ) ≤ H := by
        by_contra h
        replace h := not_le.mp h
        push_cast at hm'
        nlinarith [mul_nonneg (sub_nonneg.2 hp') hH0]
      rw [hm']; push_cast
      nlinarith [mul_nonneg (sub_nonneg.2 hp3) (sub_nonneg.2 hH)]

/-- g = 3 or 7, p > 2000, R = 2^j > 1: D = R ≥ 4, H = U > 2000 odd, integral (`window_placed`), c = 4|t| + 1;
1/4 + 6c/2001 < 49g/500 (g = 3: .28898 < .294, the tightest line of the whole design) -/
theorem large_p_even (m x : ℕ) (A e : ℤ) (G tt : ℕ) (hG : (G = 3 ∧ tt = 3) ∨ (G = 7 ∧ tt = 7))
    (hm : 16000000 < m) (hA : Adm m) (hg : gN m x = G) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = m * (G * A) + G * (tt * e)) (j U : ℕ) (hU : m / G = 2 ^ j * U) (hUo : U % 2 = 1)
    (hj : 1 ≤ j) (hp : 2000 < U.minFac) (hU1 : U ≠ 1) : Window m ((x : ℤ) ^ 3) := by
  obtain ⟨hG37, rfl⟩ : (G = 3 ∨ G = 7) ∧ G = tt := by omega
  have hGp : G.Prime := by rcases hG37 with rfl | rfl <;> norm_num
  obtain ⟨hGm, hGG⟩ := c37_valP hGp hg
  have hmU : m = G * (2 ^ j * U) := by rw [← hU]; exact (Nat.mul_div_cancel' hGm).symm
  -- R = 2 would give m ≡ 2 (mod 4)
  have hj2 : 2 ≤ j := by
    by_contra h
    obtain rfl : j = 1 := by omega
    simp only [pow_one] at hmU
    apply hA.2
    rcases hG37 with rfl | rfl <;> omega
  have hUp : 2001 ≤ U := le_trans hp (Nat.minFac_le (by omega))
  have hGU : ¬ G ∣ U := by
    rintro ⟨k, hk⟩; exact hGG ⟨2 ^ j * k, by rw [hmU, hk]; ring⟩
  have h4 : 4 ≤ 2 ^ j := le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) hj2)
  have hm' : (m : ℤ) = G * ((2 ^ j : ℕ) : ℤ) * U := by rw [hmU]; push_cast; ring
  generalize 2 ^ j = R at hm' h4
  have hcop : IsCoprime (2 * ((G : ℤ) * e)) (U : ℤ) :=
    (c37_two U hUo).mul_left (c37_cop G U e hGp hGU he)
  have hU' : (2001 : ℤ) ≤ U := by exact_mod_cast hUp
  have hR' : (4 : ℤ) ≤ R := by exact_mod_cast h4
  refine window_placed (m : ℤ) ((x : ℤ) ^ 3) 1 R G U (G * A) (G * e) (4 * G + 1) hm' (by omega)
    (by omega) (by omega) (by norm_num) (by rw [one_mul]; exact hX) ⟨2 * A, by ring⟩ hcop (by omega)
    (by omega) ?_ ?_ ?_
  · rcases hG37 with rfl | rfl <;> norm_num <;> omega
  · rcases hG37 with rfl | rfl <;> rcases he with rfl | rfl <;> norm_num <;> omega
  · rw [hm']
    rcases hG37 with rfl | rfl
    · -- 500(U + 78R) < 147RU: at R = 4, U = 2,001: 1,156,500 < 1,176,588 (1.7 %)
      push_cast
      nlinarith [mul_nonneg (sub_nonneg.2 hR') (sub_nonneg.2 hU')]
    · -- 500(U + 174R) < 343RU
      push_cast
      nlinarith [mul_nonneg (sub_nonneg.2 hR') (sub_nonneg.2 hU')]

/-- g = 3, m odd, U = m/3 composite, p > 2000: D = p, H = U/p ≥ p, integral, c = 13 -/
theorem g3_large_p_odd (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hg : gN m x = 3) (hodd : m % 2 = 1)
    (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = m * (3 * A) + 3 * (3 * e))
    (hnp : ¬ (m / 3).Prime) (hp : 2000 < (m / 3).minFac) : Window m ((x : ℤ) ^ 3) := by
  obtain ⟨⟨U, hmU⟩, h9m⟩ := val3 hg
  have hU : m / 3 = U := by omega
  rw [hU] at hnp hp
  have hUo : U % 2 = 1 := by omega
  have hsq := Nat.minFac_sq_le_self (show 0 < U by omega) hnp
  have hpp := Nat.minFac_prime (show U ≠ 1 by omega)
  obtain ⟨H, hH⟩ := Nat.minFac_dvd U
  generalize U.minFac = p at hpp hsq hH hp
  have hpH : p ≤ H := by
    rw [pow_two] at hsq
    exact Nat.le_of_mul_le_mul_left (by rw [← hH]; exact hsq) hpp.pos
  have hHo : H % 2 = 1 := by
    by_contra h
    have h2 : 2 ∣ U := by rw [hH]; exact dvd_mul_of_dvd_right (by omega) p
    omega
  have h3H : ¬ 3 ∣ H := by
    rintro ⟨k, hk⟩; exact h9m ⟨p * k, by rw [hmU, hH, hk]; ring⟩
  have hcop : IsCoprime (2 * (3 * e)) (H : ℤ) := by
    have := (c37_two H hHo).mul_left (c37_cop 3 H e Nat.prime_three h3H he)
    push_cast at this; exact this
  have hm' : (m : ℤ) = 3 * p * H := by rw [hmU, hH]; push_cast; ring
  have hp' : (2001 : ℤ) ≤ p := by exact_mod_cast hp
  have hH' : (2001 : ℤ) ≤ H := by exact_mod_cast (show 2001 ≤ H by omega)
  refine window_placed (m : ℤ) ((x : ℤ) ^ 3) 1 p 3 H (3 * A) (3 * e) 13 hm' (by omega) (by norm_num)
    (by omega) (by norm_num) (by rw [one_mul]; exact hX) ⟨2 * A, by ring⟩ hcop (by norm_num) (by norm_num)
    (by norm_num; omega) ?_ ?_
  · rcases he with rfl | rfl <;> norm_num <;> omega
  · -- 500(H + 78p) < 147pH, p, H ≥ 2,001
    rw [hm']
    nlinarith [mul_nonneg (sub_nonneg.2 hp') (sub_nonneg.2 hH')]

/-! ## 4. Dispatch per class with the exception list of `Exc57` -/

theorem row3 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hA : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 3) (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = m * (3 * A) + 3 * (3 * e))
    (hexc : ¬ (IsGP 3 m ∨ IsGPow2 3 m)) : Window m ((x : ℤ) ^ 3) := by
  obtain ⟨h3m, -⟩ := val3 hg
  obtain ⟨j, U, hU, hUo⟩ := split2 (m / 3) (Nat.div_pos (by omega) (by norm_num))
  have hmU : m = 3 * (2 ^ j * U) := by rw [← hU]; exact (Nat.mul_div_cancel' h3m).symm
  have hX' : (x : ℤ) ^ 3 = m * (((3 : ℕ) : ℤ) * A) + ((3 : ℕ) : ℤ) * (((3 : ℕ) : ℤ) * e) := by
    push_cast; exact hX
  by_cases hU1 : U = 1
  · exact absurd (Or.inr ⟨j, by rw [hmU, hU1]; ring⟩) hexc
  rcases Nat.lt_or_ge 2000 U.minFac with hp | hp
  · rcases Nat.eq_zero_or_pos j with hj | hj
    · subst hj
      simp only [pow_zero, one_mul] at hU hmU
      have hodd : m % 2 = 1 := by omega
      by_cases hpr : U.Prime
      · exact absurd (Or.inl ⟨U, hpr, hmU⟩) hexc
      · exact g3_large_p_odd m x A e hm hg hodd he hX (by rwa [hU]) (by rwa [hU])
    · exact large_p_even m x A e 3 3 (Or.inl ⟨rfl, rfl⟩) hm hA hg he hX' j U hU hUo hj hp hU1
  · exact small_p m x A e 3 3 (Or.inl ⟨rfl, rfl⟩) hm hA hg he hX' j U hU hUo hU1 hp

theorem row7 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hA : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 7) (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = m * (7 * A) + 7 * (7 * e))
    (hexc : ¬ IsGPow2 7 m) : Window m ((x : ℤ) ^ 3) := by
  by_cases hodd : m % 2 = 1
  · exact g7_odd m x A e hm hg hodd he hX
  obtain ⟨h7m, -⟩ := val7 hg
  obtain ⟨j, U, hU, hUo⟩ := split2 (m / 7) (Nat.div_pos (by omega) (by norm_num))
  have hmU : m = 7 * (2 ^ j * U) := by rw [← hU]; exact (Nat.mul_div_cancel' h7m).symm
  have hX' : (x : ℤ) ^ 3 = m * (((7 : ℕ) : ℤ) * A) + ((7 : ℕ) : ℤ) * (((7 : ℕ) : ℤ) * e) := by
    push_cast; exact hX
  by_cases hU1 : U = 1
  · exact absurd ⟨j, by rw [hmU, hU1]; ring⟩ hexc
  rcases Nat.lt_or_ge 2000 U.minFac with hp | hp
  · have hj : 1 ≤ j := by
      by_contra h
      obtain rfl : j = 0 := by omega
      simp only [pow_zero, one_mul] at hmU
      omega
    exact large_p_even m x A e 7 7 (Or.inr ⟨rfl, rfl⟩) hm hA hg he hX' j U hU hUo hj hp hU1
  · exact small_p m x A e 7 7 (Or.inr ⟨rfl, rfl⟩) hm hA hg he hX' j U hU hUo hU1 hp

end F12S.C57
