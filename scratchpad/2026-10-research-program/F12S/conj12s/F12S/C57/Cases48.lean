import F12S.C57.Engines

/-!
# F12S.C57.Cases48 (DESIGN-C57.md §1(c)): unpacking the field, the valuations and cases for g = 4 and g = 8 (leg 3).
Statements as in the skeleton; proofs by role C57-G48. Helpers of this role carry the prefix `c48_`.
-/

namespace F12S.C57
open F12S F12S.C70 F12S.Next Lumen.Wall

/-! ## 2. Unpacking the field and the valuations -/

/-- the six rows as X = m·B + g·t (six-classes/NOTES.md: (B, |t|) = (3A,3), (4A,2), (2A,2), (4A,4), (7A,7), (8A,8)) -/
theorem six_rows (m x Q : ℕ) (A T : ℤ) (hS : (gN m x, Q, T.natAbs) ∈ Six)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * m * A + T) :
    ∃ e : ℤ, (e = 1 ∨ e = -1) ∧
      ((gN m x = 3 ∧ Q = 1 ∧ T.natAbs = 9 ∧ (x : ℤ) ^ 3 = m * (3 * A) + 3 * (3 * e)) ∨
       (gN m x = 4 ∧ Q = 1 ∧ T.natAbs = 8 ∧ (x : ℤ) ^ 3 = m * (4 * A) + 4 * (2 * e)) ∨
       (gN m x = 4 ∧ Q = 2 ∧ T.natAbs = 16 ∧ (x : ℤ) ^ 3 = m * (2 * A) + 4 * (2 * e)) ∨
       (gN m x = 4 ∧ Q = 1 ∧ T.natAbs = 16 ∧ (x : ℤ) ^ 3 = m * (4 * A) + 4 * (4 * e)) ∨
       (gN m x = 7 ∧ Q = 1 ∧ T.natAbs = 49 ∧ (x : ℤ) ^ 3 = m * (7 * A) + 7 * (7 * e)) ∨
       (gN m x = 8 ∧ Q = 1 ∧ T.natAbs = 64 ∧ (x : ℤ) ^ 3 = m * (8 * A) + 8 * (8 * e))) := by
  obtain ⟨e, he, hTe⟩ : ∃ e : ℤ, (e = 1 ∨ e = -1) ∧ T = e * (T.natAbs : ℤ) := by
    rcases Int.natAbs_eq T with h | h
    · exact ⟨1, Or.inl rfl, by linarith⟩
    · exact ⟨-1, Or.inr rfl, by linarith⟩
  refine ⟨e, he, ?_⟩
  simp only [Six, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hS
  rcases hS with ⟨hg, hQ, hT⟩ | ⟨hg, hQ, hT⟩ | ⟨hg, hQ, hT⟩ | ⟨hg, hQ, hT⟩ | ⟨hg, hQ, hT⟩ | ⟨hg, hQ, hT⟩ <;>
    rw [hg, hQ] at hR <;> rw [hT] at hTe <;> push_cast at hR hTe
  · exact Or.inl ⟨hg, hQ, hT, by linear_combination hR + hTe⟩
  · exact Or.inr (Or.inl ⟨hg, hQ, hT, by linear_combination hR + hTe⟩)
  · refine Or.inr (Or.inr (Or.inl ⟨hg, hQ, hT, ?_⟩))
    exact mul_left_cancel₀ (two_ne_zero : (2 : ℤ) ≠ 0) (by linear_combination hR + hTe)
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hg, hQ, hT, by linear_combination hR + hTe⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hg, hQ, hT, by linear_combination hR + hTe⟩))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨hg, hQ, hT, by linear_combination hR + hTe⟩))))

theorem val8 {m x : ℕ} (hg : gN m x = 8) : 8 ∣ m ∧ ¬ 16 ∣ m := by
  have hgd : Nat.gcd m (x ^ 2) = 8 := hg
  have h8m : 8 ∣ m := by rw [← hgd]; exact Nat.gcd_dvd_left _ _
  refine ⟨h8m, fun h16 => ?_⟩
  have h8x : 8 ∣ x ^ 2 := by rw [← hgd]; exact Nat.gcd_dvd_right _ _
  have h2x : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow (dvd_trans (by norm_num) h8x)
  obtain ⟨y, rfl⟩ := h2x
  have h2y : 2 ∣ y := by
    have h4 : 8 ∣ 4 * y ^ 2 := by rw [show 4 * y ^ 2 = (2 * y) ^ 2 by ring]; exact h8x
    have : 2 ∣ y ^ 2 := by
      generalize y ^ 2 = Y at h4 ⊢
      omega
    exact Nat.prime_two.dvd_of_dvd_pow this
  obtain ⟨z, rfl⟩ := h2y
  have h := Nat.dvd_gcd h16 (⟨z ^ 2, by ring⟩ : 16 ∣ (2 * (2 * z)) ^ 2)
  rw [hgd] at h
  norm_num at h

/-- (4,1,16): 8 ∣ m would give v₂(x) = 1, v₂(X) = 3, but v₂(4mA ± 16) ≥ 4 -/
theorem four16_odd {m x : ℕ} (A e : ℤ) (hg : gN m x = 4) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = m * (4 * A) + 4 * (4 * e)) : ¬ 8 ∣ m := by
  intro h8
  have hgd : Nat.gcd m (x ^ 2) = 4 := hg
  have h4x : 4 ∣ x ^ 2 := by rw [← hgd]; exact Nat.gcd_dvd_right _ _
  have h2x : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow (dvd_trans (by norm_num) h4x)
  obtain ⟨y, rfl⟩ := h2x
  have hy : ¬ 2 ∣ y := by
    rintro ⟨z, rfl⟩
    have h := Nat.dvd_gcd h8 (⟨2 * z ^ 2, by ring⟩ : 8 ∣ (2 * (2 * z)) ^ 2)
    rw [hgd] at h
    norm_num at h
  obtain ⟨k, rfl⟩ := h8
  obtain ⟨z, rfl⟩ : ∃ z, y = 2 * z + 1 := ⟨y / 2, by omega⟩
  push_cast at hX
  have h : (2 * (4 * (z : ℤ) ^ 3 + 6 * z ^ 2 + 3 * z) + 1) * 8 = 32 * ((k : ℤ) * A) + 16 * e := by
    linear_combination hX
  generalize 4 * (z : ℤ) ^ 3 + 6 * z ^ 2 + 3 * z = u at h
  generalize (k : ℤ) * A = v at h
  rcases he with rfl | rfl <;> omega

/-! ### helpers of role C57-G48 -/

/-- an odd H is prime to every ±2^k -/
theorem c48_cop (H : ℤ) (hHo : H % 2 = 1) (k : ℕ) : IsCoprime ((2 : ℤ) ^ k) H ∧ IsCoprime (-(2 : ℤ) ^ k) H := by
  have h2 : IsCoprime (2 : ℤ) H := ⟨-(H / 2), 1, by omega⟩
  exact ⟨h2.pow_left, h2.pow_left.neg_left⟩

/-- g = 4 at an integral centre (`window_placed`, q = 1, G = 4, B = A′, t = tt·e) for m = 4DH, H odd -/
theorem c48_int (m x : ℕ) (A' e tt : ℤ) (htt : tt = 2 ∨ tt = 4) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = m * A' + 4 * (tt * e)) (hdv : (4 : ℤ) ∣ 2 * A') (D H c : ℕ)
    (hmDH : m = 4 * D * H) (hD : 0 < D) (hHo : H % 2 = 1) (hc : 5 ≤ c) (ho : c % 2 = 1)
    (hct : 4 * tt + 1 ≤ (c : ℤ)) (hb : 2 * (c + 2) ^ 2 ≤ H)
    (hw : 500 * (H + 6 * c * D) < 196 * D * H) : Window m ((x : ℤ) ^ 3) := by
  have hH : 98 ≤ H := le_trans (by nlinarith) hb
  have hM : (0 : ℤ) < m := by rw [hmDH]; push_cast; positivity
  have hm16 : (16 : ℤ) ≤ m := by
    rw [hmDH]; push_cast
    have : (1 : ℤ) ≤ D := by exact_mod_cast hD
    have : (98 : ℤ) ≤ H := by exact_mod_cast hH
    nlinarith
  have hat : |tt * e| = tt := by
    rcases htt with rfl | rfl <;> rcases he with rfl | rfl <;> norm_num
  have hcop : IsCoprime (2 * (tt * e)) (H : ℤ) := by
    have hHo' : (H : ℤ) % 2 = 1 := by omega
    rcases htt with rfl | rfl <;> rcases he with rfl | rfl
    · rw [show (2 : ℤ) * (2 * 1) = 2 ^ 2 by norm_num]; exact (c48_cop _ hHo' 2).1
    · rw [show (2 : ℤ) * (2 * -1) = -2 ^ 2 by norm_num]; exact (c48_cop _ hHo' 2).2
    · rw [show (2 : ℤ) * (4 * 1) = 2 ^ 3 by norm_num]; exact (c48_cop _ hHo' 3).1
    · rw [show (2 : ℤ) * (4 * -1) = -2 ^ 3 by norm_num]; exact (c48_cop _ hHo' 3).2
  have htt4 : tt ≤ 4 := by rcases htt with rfl | rfl <;> norm_num
  have ht : 4 * |tt * e| * ((m : ℤ) + 1) ≤ c * m := by
    rw [hat]
    have h1 : (4 * tt + 1) * (m : ℤ) ≤ c * m := mul_le_mul_of_nonneg_right hct hM.le
    nlinarith
  have hw' : (500 * (H + 6 * c * D) : ℤ) < 196 * D * H := by exact_mod_cast hw
  refine window_placed (m : ℤ) _ 1 D 4 H A' (tt * e) c (by rw [hmDH]; push_cast; ring)
    (by exact_mod_cast hD) (by norm_num) hM (by norm_num) (by rw [one_mul]; exact hX) hdv hcop
    (by exact_mod_cast hc) (by omega) (by exact_mod_cast hb) ht ?_
  rw [hmDH]; push_cast
  linarith

/-! ## 3. The cases (standing: 16·10⁶ < m, `Adm m`, 1 ≤ x < m, X = x³, e = ±1) -/

/-- g = 8: D = 1, H = m/8 odd, both centre types; |t| = 8, c₂ = 33, λ = 198; H > 2·10⁶ -/
theorem g8 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hg : gN m x = 8) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = m * (8 * A) + 8 * (8 * e)) : Window m ((x : ℤ) ^ 3) := by
  obtain ⟨h8, h16⟩ := val8 hg
  obtain ⟨H, rfl⟩ := h8
  have hHo : (H : ℤ) % 2 = 1 := by omega
  have hH : (2000001 : ℤ) ≤ H := by omega
  have hta : |8 * e| = 8 := by rcases he with rfl | rfl <;> norm_num
  obtain ⟨z, w, hz⟩ : ∃ z w : ℤ, 8 * e * z = 1 + H * w := by
    have hc : IsCoprime (8 * e) (H : ℤ) := by
      rcases he with rfl | rfl
      · rw [show (8 : ℤ) * 1 = 2 ^ 3 by norm_num]; exact (c48_cop _ hHo 3).1
      · rw [show (8 : ℤ) * -1 = -2 ^ 3 by norm_num]; exact (c48_cop _ hHo 3).2
    obtain ⟨u, v, huv⟩ := hc
    exact ⟨u, -v, by linear_combination huv⟩
  intro a
  exact placed_both _ _ 8 H (8 * A) (8 * e) z w a (by push_cast; ring) hHo (by norm_num)
    (by push_cast; omega) hX (dvd_mul_right _ _) hz (by rw [hta]; norm_num) (by rw [hta]; omega)
    (by rw [hta]; push_cast; omega) (by rw [hta]; push_cast; omega)

/-- g = 4, R ∈ {1, 2}, U composite: D = R·p, H = U/p (odd, > 1400), integral, c = 4|t| + 1 ≤ 17 -/
theorem g4_R12 (m x : ℕ) (A' e : ℤ) (tt : ℤ) (htt : tt = 2 ∨ tt = 4) (hm : 16000000 < m)
    (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = m * A' + 4 * (tt * e)) (hdv : (4 : ℤ) ∣ 2 * A')
    (R U : ℕ) (hR : R = 1 ∨ R = 2) (hmRU : m = 4 * R * U) (hUo : U % 2 = 1)
    (h5 : ¬ 5 ∣ U) (hnp : ¬ U.Prime) (hU1 : U ≠ 1) : Window m ((x : ℤ) ^ 3) := by
  have hpp : U.minFac.Prime := Nat.minFac_prime hU1
  have hsq := Nat.minFac_sq_le_self (by omega) hnp
  obtain ⟨H, hUH⟩ := Nat.minFac_dvd U
  generalize U.minFac = p at hpp hsq hUH
  subst hUH
  have hp3 : 3 ≤ p := by
    have := hpp.two_le
    by_contra h
    have hp2 : p = 2 := by omega
    subst hp2
    omega
  have hpH : p ≤ H := by
    rw [pow_two] at hsq
    exact Nat.le_of_mul_le_mul_left hsq hpp.pos
  have hHo : H % 2 = 1 := Nat.odd_iff.mp (Nat.odd_mul.mp (Nat.odd_iff.mpr hUo)).2
  have hHH : p * H ≤ H * H := Nat.mul_le_mul_right H hpH
  have htt4 : 4 * tt + 1 ≤ ((17 : ℕ) : ℤ) := by rcases htt with rfl | rfl <;> norm_num
  rcases hR with rfl | rfl
  · -- R = 1: D = p ≥ 3, H ≥ 2001 (H² ≥ U > 4·10⁶); 500/D + 51000/H ≤ 166.7 + 25.5 = 192.2 < 196
    have hH : 2001 ≤ H := by nlinarith
    refine c48_int m x A' e tt htt he hX hdv (1 * p) H 17 (by rw [hmRU]; ring) (by omega) hHo
      (by norm_num) (by norm_num) htt4 (by norm_num; omega) ?_
    have hD : (0 : ℤ) ≤ ((p : ℤ) - 3) * ((H : ℤ) - 2001) :=
      mul_nonneg (by have : (3 : ℤ) ≤ p := by exact_mod_cast hp3
                     linarith)
        (by have : (2001 : ℤ) ≤ H := by exact_mod_cast hH
            linarith)
    have : ((500 * (H + 6 * 17 * (1 * p)) : ℕ) : ℤ) < ((196 * (1 * p) * H : ℕ) : ℤ) := by
      push_cast
      have : (2001 : ℤ) ≤ H := by exact_mod_cast hH
      nlinarith
    exact_mod_cast this
  · -- R = 2: D = 2p ≥ 6, H ≥ 1415 (H² ≥ U > 2·10⁶)
    have hH : 1415 ≤ H := by nlinarith
    refine c48_int m x A' e tt htt he hX hdv (2 * p) H 17 (by rw [hmRU]; ring) (by omega) hHo
      (by norm_num) (by norm_num) htt4 (by norm_num; omega) ?_
    have hD : (0 : ℤ) ≤ (2 * (p : ℤ) - 6) * ((H : ℤ) - 1415) :=
      mul_nonneg (by have : (3 : ℤ) ≤ p := by exact_mod_cast hp3
                     linarith)
        (by have : (1415 : ℤ) ≤ H := by exact_mod_cast hH
            linarith)
    have : ((500 * (H + 6 * 17 * (2 * p)) : ℕ) : ℤ) < ((196 * (2 * p) * H : ℕ) : ℤ) := by
      push_cast
      have : (1415 : ℤ) ≤ H := by exact_mod_cast hH
      have : (3 : ℤ) ≤ p := by exact_mod_cast hp3
      nlinarith
    exact_mod_cast this

/-- g = 4, R ≥ 4, 7 ≤ U ≤ 255: `small_four` with A′ = B/2 (|t| = 2) -/
theorem g4_R4_small (m x : ℕ) (A' e : ℤ) (hm : 16000000 < m) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = 2 * m * A' + 8 * e) (j U : ℕ) (hj : 2 ≤ j) (hmRU : m = 4 * 2 ^ j * U)
    (hUo : U % 2 = 1) (h7 : 7 ≤ U) (h255 : U ≤ 255) : Window m ((x : ℤ) ^ 3) := by
  obtain ⟨k, hk⟩ : ∃ k : ℕ, U = 2 * k + 1 := ⟨U / 2, by omega⟩
  exact window_of_small_four m _ A' e U ((2 : ℤ) ^ j) (-((k : ℤ) ^ 2 + k)) (-(U : ℤ)) hX he
    (by rw [hmRU]; push_cast; ring) (by exact_mod_cast h7) (by rw [hk]; push_cast; ring)
    (by exact_mod_cast h255) (by exact_mod_cast hm)

/-- g = 4, R ≥ 4, U ≥ 256: integral, D = R, H = U, c = 9; D = 4 forces H > 10⁶ -/
theorem g4_R4_big (m x : ℕ) (A' e : ℤ) (hm : 16000000 < m) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = 2 * m * A' + 8 * e) (j U : ℕ) (hj : 2 ≤ j) (hmRU : m = 4 * 2 ^ j * U)
    (hUo : U % 2 = 1) (h256 : 256 ≤ U) : Window m ((x : ℤ) ^ 3) := by
  have hX' : (x : ℤ) ^ 3 = m * (2 * A') + 4 * (2 * e) := by linear_combination hX
  refine c48_int m x (2 * A') e 2 (Or.inl rfl) he hX' ⟨A', by ring⟩ (2 ^ j) U 9 hmRU
    (by positivity) hUo (by norm_num) (by norm_num) (by norm_num) (by norm_num; omega) ?_
  rcases (show j = 2 ∨ 3 ≤ j by omega) with rfl | hj3
  · -- D = 4: U > 10⁶
    omega
  · -- D ≥ 8, U ≥ 256: 500/D + 27000/U ≤ 62.5 + 105.5 = 168 < 196
    have h8 : 8 ≤ 2 ^ j := by
      calc 8 = 2 ^ 3 := by norm_num
        _ ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) hj3
    generalize 2 ^ j = D at h8 ⊢
    have : ((500 * (U + 6 * 9 * D) : ℕ) : ℤ) < ((196 * D * U : ℕ) : ℤ) := by
      push_cast
      have hD8 : (8 : ℤ) ≤ D := by exact_mod_cast h8
      have hU : (256 : ℤ) ≤ U := by exact_mod_cast h256
      nlinarith [mul_nonneg (sub_nonneg.mpr hD8) (sub_nonneg.mpr hU)]
    exact_mod_cast this

/-! ## 4. Dispatch for g = 4 with the exception list of `Exc57` -/

theorem row4 (m x : ℕ) (A' e : ℤ) (tt : ℤ) (htt : tt = 2 ∨ tt = 4) (hm : 16000000 < m) (hA : Adm m)
    (h1 : 1 ≤ x) (hx : x < m) (hg : gN m x = 4) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = m * A' + 4 * (tt * e)) (hdv : (4 : ℤ) ∣ 2 * A')
    (h16 : tt = 4 → ¬ 8 ∣ m)
    (hexc : (tt = 2 → ¬ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m ∨ IsGPow2 3 m)) ∧ (tt = 4 → ¬ IsGP 4 m)) :
    Window m ((x : ℤ) ^ 3) := by
  have hgd : Nat.gcd m (x ^ 2) = 4 := hg
  have h4m : 4 ∣ m := by rw [← hgd]; exact Nat.gcd_dvd_left _ _
  obtain ⟨n, hn⟩ := h4m
  obtain ⟨j, U, hjU, hUo⟩ := split2 n (by omega)
  subst hjU
  have h5U : ¬ 5 ∣ U := fun h => hA.1 (by
    rw [hn]; exact Dvd.dvd.mul_left (Dvd.dvd.mul_left h _) _)
  rcases (show j = 0 ∨ j = 1 ∨ 2 ≤ j by omega) with rfl | rfl | hj
  · -- R = 1
    rw [pow_zero, one_mul] at hn
    have hU1 : U ≠ 1 := by omega
    by_cases hUp : U.Prime
    · have hGP : IsGP 4 m := ⟨U, hUp, hn⟩
      exfalso
      rcases htt with rfl | rfl
      · exact hexc.1 rfl (Or.inl hGP)
      · exact hexc.2 rfl hGP
    · exact g4_R12 m x A' e tt htt hm he hX hdv 1 U (Or.inl rfl) (by omega) hUo h5U hUp hU1
  · -- R = 2
    rw [pow_one] at hn
    have hU1 : U ≠ 1 := by omega
    by_cases hUp : U.Prime
    · have hGP : IsGP 8 m := ⟨U, hUp, by omega⟩
      exfalso
      rcases htt with rfl | rfl
      · exact hexc.1 rfl (Or.inr (Or.inl hGP))
      · exact h16 rfl ⟨U, by omega⟩
    · exact g4_R12 m x A' e tt htt hm he hX hdv 2 U (Or.inr rfl) (by omega) hUo h5U hUp hU1
  · -- R ≥ 4: only |t| = 2 (|t| = 4 needs m/4 odd)
    obtain ⟨i, rfl⟩ : ∃ i, j = i + 2 := ⟨j - 2, by omega⟩
    have hn' : m = 4 * 2 ^ (i + 2) * U := by rw [hn]; ring
    rcases htt with rfl | rfl
    · obtain ⟨A'', hA''⟩ : ∃ A'' : ℤ, A' = 2 * A'' := by
        obtain ⟨k, hk⟩ := hdv
        exact ⟨k, by linarith⟩
      have hX2 : (x : ℤ) ^ 3 = 2 * m * A'' + 8 * e := by rw [hX, hA'']; ring
      rcases (show U = 1 ∨ U = 3 ∨ U = 5 ∨ (7 ≤ U ∧ U ≤ 255) ∨ 256 ≤ U by omega) with
        hU | hU | hU | ⟨h7, h255⟩ | h256
      · exact absurd (Or.inr (Or.inr (Or.inl ⟨i + 4, by rw [hn', hU]; ring⟩))) (hexc.1 rfl)
      · exact absurd (Or.inr (Or.inr (Or.inr ⟨i + 4, by rw [hn', hU]; ring⟩))) (hexc.1 rfl)
      · exact absurd (by rw [hU]) h5U
      · exact g4_R4_small m x A'' e hm he hX2 (i + 2) U hj hn' hUo h7 h255
      · exact g4_R4_big m x A'' e hm he hX2 (i + 2) U hj hn' hUo h256
    · exact absurd ⟨2 ^ (i + 1) * U, by rw [hn']; ring⟩ (h16 rfl)

end F12S.C57
