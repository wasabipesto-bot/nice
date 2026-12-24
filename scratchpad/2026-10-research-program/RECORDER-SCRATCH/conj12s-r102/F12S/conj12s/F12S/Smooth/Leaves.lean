import F12S.Remaining7

/-!
# F12S.Smooth.Leaves: the arithmetic leaves S1–S9 of blueprint B1 (DESIGN-ROUND5.md §3.2)

The fourteen open lemmas of `F12S/sketch/SmoothBig.lean`, statements unchanged (namespace `F12S.Smooth` instead of
the sketch's `F12S.Round5B`). Numeric side conditions are closed with exact integers: the windows by `nlinarith`
from the corner values 2^i ≥ 256 (or 2^(i−2) ≥ 512) and 3^(j−2) ≥ 3 (the product hint (a − a₀)(c − c₀) ≥ 0).
-/

namespace F12S.Smooth

open Niceness F12S F12S.C70 F12S.Next F12S.C55 F12S.C43

/-! ## helpers -/

theorem sm_nine_dvd_smooth {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hj : 2 ≤ j) : 9 ∣ m := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hj
  rw [hm, pow_add]
  exact Dvd.dvd.mul_left (Dvd.dvd.mul_right (by norm_num) _) _

theorem sm_three_not_dvd_two_pow (k : ℕ) : ¬ 3 ∣ 2 ^ k := fun h =>
  absurd (Nat.Prime.dvd_of_dvd_pow Nat.prime_three h) (by norm_num)

theorem sm_not_isGP_of_nine {G m : ℕ} (hG : G = 3 ∨ G = 4 ∨ G = 8) (h9 : 9 ∣ m) (hm0 : 16000000 < m) :
    ¬ IsGP G m := by
  rintro ⟨P, hP, rfl⟩
  have h3 : 3 ∣ P := by rcases hG with rfl | rfl | rfl <;> omega
  have := (Nat.prime_dvd_prime_iff_eq Nat.prime_three hP).mp h3
  subst this
  rcases hG with rfl | rfl | rfl <;> omega

theorem sm_not_isGPow2_of_nine {G m : ℕ} (hG : G = 3 ∨ G = 7) (h9 : 9 ∣ m) : ¬ IsGPow2 G m := by
  rintro ⟨k, rfl⟩
  apply sm_three_not_dvd_two_pow k
  generalize 2 ^ k = X at h9 ⊢
  rcases hG with rfl | rfl <;> omega

theorem sm_not_isPow2_of_nine {m : ℕ} (h9 : 9 ∣ m) : ¬ IsPow2 m := by
  rintro ⟨k, rfl⟩
  apply sm_three_not_dvd_two_pow k
  generalize 2 ^ k = X at h9 ⊢
  omega

/-! ## Leaves -/

/-- S1: 2^i·3^j with i ≥ 2 is admissible -/
theorem adm_smooth {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hi : 2 ≤ i) : Adm m := by
  have h4 : 4 ∣ m := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hi
    rw [hm, pow_add]
    exact Dvd.dvd.mul_right (Dvd.dvd.mul_right (by norm_num) _) _
  refine ⟨fun h5 => ?_, by omega⟩
  rw [hm] at h5
  rcases (Nat.Prime.dvd_mul (by norm_num : Nat.Prime 5)).mp h5 with h | h
  · exact absurd (Nat.Prime.dvd_of_dvd_pow (by norm_num) h) (by norm_num)
  · exact absurd (Nat.Prime.dvd_of_dvd_pow (by norm_num) h) (by norm_num)

/-- S2: a 2·3-smooth m > 16,000,000 with 9 ∣ m is none of the exception shapes of C12.57
(3P, 3·2^k, 4P, 8P, 2^k, 7·2^k) -/
theorem not_exc57_smooth {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hj : 2 ≤ j) (hm0 : 16000000 < m)
    (g Q T : ℕ) : ¬ Exc57 g Q T m := by
  have h9 := sm_nine_dvd_smooth hm hj
  intro h
  rcases h with ⟨_, h | h⟩ | ⟨_, h | h | h | h⟩ | ⟨_, h⟩ | ⟨_, h⟩
  · exact sm_not_isGP_of_nine (Or.inl rfl) h9 hm0 h
  · exact sm_not_isGPow2_of_nine (Or.inl rfl) h9 h
  · exact sm_not_isGP_of_nine (Or.inr (Or.inl rfl)) h9 hm0 h
  · exact sm_not_isGP_of_nine (Or.inr (Or.inr rfl)) h9 hm0 h
  · exact sm_not_isPow2_of_nine h9 h
  · exact sm_not_isGPow2_of_nine (Or.inl rfl) h9 h
  · exact sm_not_isGP_of_nine (Or.inr (Or.inl rfl)) h9 hm0 h
  · exact sm_not_isGPow2_of_nine (Or.inr rfl) h9 h

/-- S3: m = 9·3^(j−2)·2^i -/
theorem split9 {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hj : 2 ≤ j) : m = 9 * 3 ^ (j - 2) * 2 ^ i := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hj
  rw [hm, Nat.add_sub_cancel_left, pow_add]
  ring

/-- S4: m = 9·3^(j−2)·(4·2^(i−2)) -/
theorem split94 {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hi : 2 ≤ i) (hj : 2 ≤ j) :
    m = 9 * 3 ^ (j - 2) * (4 * 2 ^ (i - 2)) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hj
  obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le hi
  rw [hm, Nat.add_sub_cancel_left, Nat.add_sub_cancel_left, pow_add, pow_add]
  ring

/-- S5: the three size conditions (N₀ = 2^i against 2(2u+3)², 2(4u+3)²) -/
theorem size162 {i : ℕ} (hi : 8 ≤ i) : 2 * (2 * 3 + 3) ^ 2 ≤ 2 ^ i := by
  have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) hi
  norm_num at this ⊢
  omega

theorem sm_pow_i2 {i : ℕ} (hi : 11 ≤ i) : 512 ≤ 2 ^ (i - 2) := by
  have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) (show 9 ≤ i - 2 by omega)
  norm_num at this
  exact this

theorem size1458 {i : ℕ} (hi : 11 ≤ i) : 2 * (4 * 6 + 3) ^ 2 ≤ 4 * 2 ^ (i - 2) := by
  have := sm_pow_i2 hi
  norm_num
  omega

theorem size450 {i : ℕ} (hi : 11 ≤ i) : 2 * (2 * 6 + 3) ^ 2 ≤ 4 * 2 ^ (i - 2) := by
  have := sm_pow_i2 hi
  norm_num
  omega

theorem sm_pow_j2 {j : ℕ} (hj : 3 ≤ j) : 3 ≤ 3 ^ (j - 2) := by
  have := Nat.pow_le_pow_right (show 0 < 3 by norm_num) (show 1 ≤ j - 2 by omega)
  simpa using this

/-- S6: the four window conditions (each: N₀-term plus a multiple of D below 49m/500) -/
theorem winH {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hi : 8 ≤ i) (hj : 3 ≤ j) :
    500 * (2 ^ i + 3 * (2 * 3 + 1) * 1 * 3 ^ (j - 2) + 1) < 49 * m := by
  have ha : 256 ≤ 2 ^ i := by
    have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) hi
    norm_num at this; exact this
  have hc := sm_pow_j2 hj
  rw [split9 hm (by omega)]
  generalize 2 ^ i = a at ha ⊢
  generalize 3 ^ (j - 2) = c at hc ⊢
  nlinarith [Nat.mul_le_mul (Nat.sub_le_sub_right ha 256) (Nat.sub_le_sub_right hc 3),
    Nat.mul_le_mul ha hc]

theorem winIVo {m i j : ℕ} (Q : ℕ) (hQ : Q ≤ 2) (hm : m = 2 ^ i * 3 ^ j) (hi : 11 ≤ i) (hj : 3 ≤ j) :
    500 * (2 ^ (i - 2) + 6 * (4 * 6 + 1) * Q * 3 ^ (j - 2) + 1) < 49 * m := by
  have ha := sm_pow_i2 hi
  have hc := sm_pow_j2 hj
  rw [split94 hm (by omega) (by omega)]
  generalize 2 ^ (i - 2) = a at ha ⊢
  generalize 3 ^ (j - 2) = c at hc ⊢
  have hQc : Q * c ≤ 2 * c := Nat.mul_le_mul_right c hQ
  nlinarith [Nat.mul_le_mul ha hc]

theorem winIVe {m i j : ℕ} (hm : m = 2 ^ i * 3 ^ j) (hi : 11 ≤ i) (hj : 3 ≤ j) :
    500 * (2 * 2 ^ (i - 2) + 3 * (2 * 6 + 1) * 1 * 3 ^ (j - 2) + 1) < 49 * m := by
  have ha := sm_pow_i2 hi
  have hc := sm_pow_j2 hj
  rw [split94 hm (by omega) (by omega)]
  generalize 2 ^ (i - 2) = a at ha ⊢
  generalize 3 ^ (j - 2) = c at hc ⊢
  nlinarith [Nat.mul_le_mul ha hc]

/-- S7: coprimality and parity of the two factors -/
theorem cop23 (i : ℕ) : Nat.Coprime (2 ^ i) 3 := Nat.Coprime.pow_left i (by norm_num)

theorem odd3 (k : ℕ) : (1 * 3 ^ k) % 2 = 1 := by
  rw [one_mul, Nat.pow_mod]
  norm_num

/-- S8: the class (9; 2; 27) is empty for even m -/
theorem cls_2_27 {m x : ℕ} {A τ : ℤ} (h2 : 2 ∣ m)
    (hR : ((2 : ℕ) : ℤ) * (x : ℤ) ^ 3 = 9 * (m : ℤ) * A + τ) (hτ : τ.natAbs = 27) : False := by
  obtain ⟨k, rfl⟩ := h2
  have h : τ = 2 * ((x : ℤ) ^ 3 - 9 * (k : ℤ) * A) := by push_cast at hR; linarith
  generalize (x : ℤ) ^ 3 - 9 * (k : ℤ) * A = Y at h
  rcases Int.natAbs_eq τ with h' | h' <;> rw [hτ] at h' <;> omega

/-- S9: gcd(A, 2) = 1 gives A odd -/
theorem odd_of_gcd {A : ℤ} (h : Int.gcd A ((2 : ℕ) : ℤ) = 1) : A % 2 = 1 := by
  rcases Int.emod_two_eq_zero_or_one A with h0 | h1
  · exfalso
    simp only [Nat.cast_ofNat] at h
    have hd : (2 : ℤ) ∣ A := Int.dvd_of_emod_eq_zero h0
    have := Int.dvd_gcd hd (dvd_refl (2 : ℤ))
    rw [h] at this
    norm_num at this
  · exact h1

end F12S.Smooth
