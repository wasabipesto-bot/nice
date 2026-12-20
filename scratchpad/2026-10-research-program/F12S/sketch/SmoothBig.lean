import F12S.Remaining7

/-!
# Round 5 sketch: the smooth rows 2^i·3^j from i = 11, by engines that are already in the package

Blueprint of DESIGN-ROUND5.md Part 3 (B1). For m = 2^i·3^j with i ≥ 11, j ≥ 3 and m ≥ 10⁹, NO digit has a long end,
given the two classification hypotheses from 10⁹ (`c12_62`, `c12_63i`): a long class digit is excluded by
`F12S.C57.c12_57_holds` (the six classes; a smooth m with 9 ∣ m is none of its exception shapes) or by one of the
general wall lemmas `F12S.C43.excl_H`, `excl_IV_odd_gen`, `excl_IV_even_gen` with D = 3^(j−2) and N₀ = 2^i
(the g = 9 classes), and the class (9; 2; 27) is empty for even m. So `NoTwoRun` follows from [C12] alone
(`long_digit`): no pair argument, no lower bar, no new engine.

Consequences, with exactly the fields' types: `c12_45_holds'` (the field `c12_45` from its restriction to
3 ≤ i ≤ 10) and `c12_46_holds'` (the field `c12_46` from its restriction to i ≤ 10 or m < 10⁹).

The assembly is checked; the arithmetic leaves are left as `sorry` (fourteen, each a few lines): see the table of
DESIGN-ROUND5.md §3.2. Compiled on eventeo in `~/research/f12s-design5/` against a copy of
`~/research/f12s-audit7/build/`.
-/

namespace F12S.Round5B

open Niceness F12S F12S.C70 F12S.Next F12S.C55 F12S.C43

/-! ## Leaves (open) -/

/-- S1: 2^i·3^j with i ≥ 2 is admissible -/
theorem adm_smooth {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hi : 2 ≤ i) : Adm m := by sorry

/-- S2: a 2·3-smooth m > 16,000,000 with 9 ∣ m is none of the exception shapes of C12.57
(3P, 3·2^k, 4P, 8P, 2^k, 7·2^k) -/
theorem not_exc57_smooth {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hj : 2 ≤ j) (hm0 : 16000000 < m)
    (g Q T : ℕ) : ¬ Exc57 g Q T m := by sorry

/-- S3: m = 9·3^(j−2)·2^i -/
theorem split9 {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hj : 2 ≤ j) : m = 9 * 3 ^ (j - 2) * 2 ^ i := by sorry

/-- S4: m = 9·3^(j−2)·(4·2^(i−2)) -/
theorem split94 {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hi : 2 ≤ i) (hj : 2 ≤ j) :
    m = 9 * 3 ^ (j - 2) * (4 * 2 ^ (i - 2)) := by sorry

/-- S5: the three size conditions (N₀ = 2^i against 2(2u+3)², 2(4u+3)²) -/
theorem size162 {i : ℕ} (hi : 8 ≤ i) : 2 * (2 * 3 + 3) ^ 2 ≤ 2 ^ i := by sorry
theorem size1458 {i : ℕ} (hi : 11 ≤ i) : 2 * (4 * 6 + 3) ^ 2 ≤ 4 * 2 ^ (i - 2) := by sorry
theorem size450 {i : ℕ} (hi : 11 ≤ i) : 2 * (2 * 6 + 3) ^ 2 ≤ 4 * 2 ^ (i - 2) := by sorry

/-- S6: the four window conditions (each: N₀-term plus a multiple of D below 49m/500) -/
theorem winH {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hi : 8 ≤ i) (hj : 3 ≤ j) :
    500 * (2 ^ i + 3 * (2 * 3 + 1) * 1 * 3 ^ (j - 2) + 1) < 49 * m := by sorry
theorem winIVo {m i j : ℕ} (Q : ℕ) (hQ : Q ≤ 2) (hm : m = 2 ^ i * 3 ^ j) (hi : 11 ≤ i) (hj : 3 ≤ j) :
    500 * (2 ^ (i - 2) + 6 * (4 * 6 + 1) * Q * 3 ^ (j - 2) + 1) < 49 * m := by sorry
theorem winIVe {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hi : 11 ≤ i) (hj : 3 ≤ j) :
    500 * (2 * 2 ^ (i - 2) + 3 * (2 * 6 + 1) * 1 * 3 ^ (j - 2) + 1) < 49 * m := by sorry

/-- S7: coprimality and parity of the two factors -/
theorem cop23 (i : ℕ) : Nat.Coprime (2 ^ i) 3 := by sorry
theorem odd3 (k : ℕ) : (1 * 3 ^ k) % 2 = 1 := by sorry

/-- S8: the class (9; 2; 27) is empty for even m -/
theorem cls_2_27 {m x : ℕ} {A τ : ℤ} (h2 : 2 ∣ m)
    (hR : ((2 : ℕ) : ℤ) * (x : ℤ) ^ 3 = 9 * (m : ℤ) * A + τ) (hτ : τ.natAbs = 27) : False := by sorry

/-- S9: gcd(A, 2) = 1 gives A odd -/
theorem odd_of_gcd {A : ℤ} (h : Int.gcd A ((2 : ℕ) : ℤ) = 1) : A % 2 = 1 := by sorry

/-! ## The sign of τ (proved) -/

theorem tau27 {τ : ℤ} (h : τ.natAbs = 27) :
    ∃ e : ℤ, (e = 1 ∨ e = -1) ∧ τ = e * ((9 : ℕ) : ℤ) * ((3 : ℕ) : ℤ) := by
  rcases Int.natAbs_eq τ with h' | h' <;> rw [h] at h'
  · exact ⟨1, Or.inl rfl, by rw [h']; norm_num⟩
  · exact ⟨-1, Or.inr rfl, by rw [h']; norm_num⟩

theorem tau54 {τ : ℤ} (h : τ.natAbs = 54) :
    ∃ e : ℤ, (e = 1 ∨ e = -1) ∧ τ = e * ((9 : ℕ) : ℤ) * ((6 : ℕ) : ℤ) := by
  rcases Int.natAbs_eq τ with h' | h' <;> rw [h] at h'
  · exact ⟨1, Or.inl rfl, by rw [h']; norm_num⟩
  · exact ⟨-1, Or.inr rfl, by rw [h']; norm_num⟩

/-! ## The three non-empty g = 9 classes at m = 2^i·3^j (assembled from the engines) -/

/-- (9; 1; 27): type H walls with D = 3^(j−2), N₀ = 2^i (from i = 8) -/
theorem cls_1_27 {m i j x : ℕ} {A τ : ℤ} (hmij : m = 2 ^ i * 3 ^ j) (hi : 8 ≤ i) (hj : 3 ≤ j)
    (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (hR : ((1 : ℕ) : ℤ) * (x : ℤ) ^ 3 = 9 * (m : ℤ) * A + τ) (hτ : τ.natAbs = 27) :
    ¬ Long (m + 1) x := by
  obtain ⟨e, he, rfl⟩ := tau27 hτ
  exact excl_H m x 1 9 (3 ^ (j - 2)) (2 ^ i) 3 A e hm h1 hx he le_rfl (split9 hmij (by omega))
    (by positivity) (by norm_num) (by norm_num) (by push_cast at hR ⊢; linarith) (odd3 _) (cop23 i)
    (size162 hi) (winH hmij hi hj)

/-- (9; 1; 54): the walls of Lemma 8(c) (u ≡ 2 mod 4), N₁ = 2^(i−2), for either parity of A (from i = 11) -/
theorem cls_1_54 {m i j x : ℕ} {A τ : ℤ} (hmij : m = 2 ^ i * 3 ^ j) (hi : 11 ≤ i) (hj : 3 ≤ j)
    (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (hR : ((1 : ℕ) : ℤ) * (x : ℤ) ^ 3 = 9 * (m : ℤ) * A + τ) (hτ : τ.natAbs = 54) :
    ¬ Long (m + 1) x := by
  obtain ⟨e, he, rfl⟩ := tau54 hτ
  have hc : Nat.Coprime (2 ^ (i - 2)) (6 / 2) := cop23 _
  rcases Int.emod_two_eq_zero_or_one A with hA | hA
  · exact excl_IV_even_gen m x 1 9 (3 ^ (j - 2)) (2 ^ (i - 2)) 6 A e hm h1 hx he le_rfl
      (split94 hmij (by omega) (by omega)) (by positivity) (by norm_num) (by norm_num)
      (by push_cast at hR ⊢; linarith) hA (odd3 _) hc (size450 hi) (winIVe hmij hi hj)
  · exact excl_IV_odd_gen m x 1 9 (3 ^ (j - 2)) (2 ^ (i - 2)) 6 A e hm h1 hx he le_rfl
      (split94 hmij (by omega) (by omega)) (by positivity) (by norm_num) (by norm_num)
      (by push_cast at hR ⊢; linarith) hA hc (size1458 hi) (winIVo 1 (by norm_num) hmij hi hj)

/-- (9; 2; 54), A odd: the walls of Lemma 8(c), N₁ = 2^(i−2) (from i = 11) -/
theorem cls_2_54 {m i j x : ℕ} {A τ : ℤ} (hmij : m = 2 ^ i * 3 ^ j) (hi : 11 ≤ i) (hj : 3 ≤ j)
    (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (hR : ((2 : ℕ) : ℤ) * (x : ℤ) ^ 3 = 9 * (m : ℤ) * A + τ) (hτ : τ.natAbs = 54) (hA : A % 2 = 1) :
    ¬ Long (m + 1) x := by
  obtain ⟨e, he, rfl⟩ := tau54 hτ
  have hc : Nat.Coprime (2 ^ (i - 2)) (6 / 2) := cop23 _
  exact excl_IV_odd_gen m x 2 9 (3 ^ (j - 2)) (2 ^ (i - 2)) 6 A e hm h1 hx he (by norm_num)
    (split94 hmij (by omega) (by omega)) (by positivity) (by norm_num) (by norm_num)
    (by push_cast at hR ⊢; linarith) hA hc (size1458 hi) (winIVo 2 le_rfl hmij hi hj)

/-! ## The theorem -/

/-- **no nice two-run number at m = 2^i·3^j, i ≥ 11, j ≥ 3, m ≥ 10⁹**, from the classification from 10⁹ -/
theorem smooth_big (I : In59) (c62 : F62) (c63i : F63i) :
    ∀ i j, 11 ≤ i → 3 ≤ j → 10 ^ 9 ≤ 2 ^ i * 3 ^ j → NoTwoRun (2 ^ i * 3 ^ j + 1) := by
  intro i j hi hj hm9 n hT
  obtain ⟨m, hmij⟩ : ∃ m, m = 2 ^ i * 3 ^ j := ⟨_, rfl⟩
  rw [← hmij] at hm9 hT
  have hnum : (10 : ℕ) ^ 9 = 1000000000 := by norm_num
  have hm0 : 16000000 < m := by omega
  have hA : Adm m := adm_smooth hmij (by omega)
  obtain ⟨x, hxm, hL⟩ := long_digit I hm0 hT
  obtain ⟨h1, hx⟩ := long_digit_range hm0 hxm hL
  by_cases hcop : Nat.Coprime x m
  · exact c62 m x hm9 h1 hx hcop hL
  obtain ⟨Q, A, τ, hR, hg, hE⟩ := c63i m x hm9 hA h1 hx (g_gt_one (by omega) hcop) hL
  rcases eleven_split _ _ _ hE with h6 | ⟨hg9, h9c⟩ | h93
  · exact not_long_of_window m x hm0 h1 hx (F12S.C57.c12_57_holds m x Q A τ hm0 hA h1 hx h6 hR
      (not_exc57_smooth hmij (by omega) hm0 _ _ _)) hL
  · have hR9 : (Q : ℤ) * (x : ℤ) ^ 3 = 9 * (m : ℤ) * A + τ := by
      have := hR; unfold Rel at this; rw [hg9] at this; exact_mod_cast this
    have h2 : 2 ∣ m := by rw [hmij]; exact Dvd.dvd.mul_right (dvd_pow_self 2 (by omega)) _
    simp only [NineCls, List.mem_cons, Prod.mk.injEq, List.mem_nil_iff, or_false] at h9c
    rcases h9c with ⟨rfl, hτ⟩ | ⟨rfl, hτ⟩ | ⟨rfl, hτ⟩ | ⟨rfl, hτ⟩
    · exact cls_1_27 hmij (by omega) hj hm0 h1 hx hR9 hτ hL
    · exact cls_1_54 hmij hi hj hm0 h1 hx hR9 hτ hL
    · exact cls_2_27 h2 hR9 hτ
    · exact cls_2_54 hmij hi hj hm0 h1 hx hR9 hτ (odd_of_gcd hg) hL
  · simp only [Prod.mk.injEq] at h93
    obtain ⟨hg9, rfl, hτ⟩ := h93
    have h9 : 9 ∣ m := hg9 ▸ Nat.gcd_dvd_left m (x ^ 2)
    have hR9 : 3 * (x : ℤ) ^ 3 = 9 * m * A + τ := by
      have := hR; unfold Rel at this; rw [hg9] at this; exact_mod_cast this
    exact nine_three_empty A τ h9 hg9 hR9 hτ

/-! ## The two fields, with exactly their types, from their restrictions to small i -/

/-- the field `c12_45` from its restriction to 3 ≤ i ≤ 10 (eight one-parameter families) -/
theorem c12_45_holds' (I : In59) (c62 : F62) (c63i : F63i)
    (small : ∀ i j, 3 ≤ i → i ≤ 10 → 3 ≤ j → 10 ^ 16 ≤ 2 ^ i * 3 ^ j → NoTwoRun (2 ^ i * 3 ^ j + 1)) :
    ∀ i j, 3 ≤ i → 3 ≤ j → 10 ^ 16 ≤ 2 ^ i * 3 ^ j → NoTwoRun (2 ^ i * 3 ^ j + 1) := by
  intro i j hi hj hm
  rcases Nat.lt_or_ge i 11 with h | h
  · exact small i j hi (by omega) hj hm
  · exact smooth_big I c62 c63i i j h hj (le_trans (by norm_num) hm)

/-- the field `c12_46` from its restriction to i ≤ 10 or m < 10⁹ -/
theorem c12_46_holds' (I : In59) (c62 : F62) (c63i : F63i)
    (small : ∀ i j, 3 ≤ i → 3 ≤ j → 16000000 < 2 ^ i * 3 ^ j → 2 ^ i * 3 ^ j < 10 ^ 16 →
      (i ≤ 10 ∨ 2 ^ i * 3 ^ j < 10 ^ 9) → NoTwoRun (2 ^ i * 3 ^ j + 1)) :
    ∀ i j, 3 ≤ i → 3 ≤ j → 16000000 < 2 ^ i * 3 ^ j → 2 ^ i * 3 ^ j < 10 ^ 16 →
      NoTwoRun (2 ^ i * 3 ^ j + 1) := by
  intro i j hi hj hlo hhi
  by_cases h : i ≤ 10 ∨ 2 ^ i * 3 ^ j < 10 ^ 9
  · exact small i j hi hj hlo hhi h
  · rw [not_or, not_le, not_lt] at h
    exact smooth_big I c62 c63i i j (by omega) hj h.2

end F12S.Round5B

#print axioms F12S.Round5B.smooth_big
#print axioms F12S.Round5B.c12_45_holds'
#print axioms F12S.Round5B.c12_46_holds'
