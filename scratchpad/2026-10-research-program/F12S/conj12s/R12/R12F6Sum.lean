import F12S.PropV

/-!
# Round 12, leg L30 (F6 `digit_sum`), builder 4

ND §6, last paragraph, with XII2 §0–1: the word has `L = u + v` digits, so `5L − 3 ≤ b ≤ 5L` (`PropV.nice_len`,
the four length bounds); `b ≡ 1 (mod 512)`, so `n` is congruent to its digit sum `3(Au + Cv)`; the digits of `n²`
and `n³` are `0, …, m` once each (`PropV.nice_sum`), so `n² + n³ ≡ m(m + 1)/2 ≡ 0 (mod 512)`. The model is
`R10Z1Lem5`.
-/

namespace F12S.R12

/-- F6 `digit_sum` (ND §6, last paragraph): `5L − m ∈ {1, 2, 3, 4}`, `n ≡ 3(Au + Cv)` and `512 | n²(n + 1)`
(`b ≡ 1 (mod 512)`; `PropV.nice_sum`) -/
theorem digit_sum {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hu : 1 ≤ u) (hv : 1 ≤ v) (hA : Odd A) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n) :
    1 ≤ 5 * ((u : ℤ) + (v : ℤ)) - ((9 * 2 ^ i : ℕ) : ℤ) ∧
      5 * ((u : ℤ) + (v : ℤ)) - ((9 * 2 ^ i : ℕ) : ℤ) ≤ 4 ∧
      (n : ℤ) ≡ 3 * ((A : ℤ) * (u : ℤ) + (C : ℤ) * (v : ℤ)) [ZMOD 512] ∧
      (512 : ℤ) ∣ (n : ℤ) ^ 2 * ((n : ℤ) + 1) := by
  set m := 9 * 2 ^ i with hm
  have hm512 : 1024 ∣ m := by
    have : 2 ^ i = 2 ^ 10 * 2 ^ (i - 10) := by rw [← pow_add]; congr 1; omega
    exact ⟨9 * 2 ^ (i - 10), by rw [hm, this]; ring⟩
  have hb : 2 ≤ m + 1 := by omega
  /- the length -/
  have hlen : Niceness.len (m + 1) n = u + v := by
    unfold Niceness.len; rw [hd]; simp; ring
  have hL1 : 1 ≤ u + v := by omega
  have h1 : (m + 1) ^ (u + v - 1) ≤ n := by
    rw [← Nat.lt_digits_length_iff (by omega)]
    change u + v - 1 < Niceness.len (m + 1) n
    omega
  have h2 : n < (m + 1) ^ (u + v) := by
    rw [← Nat.digits_length_le_iff (by omega)]
    change Niceness.len (m + 1) n ≤ u + v
    omega
  have hl := F12S.PropV.nice_len hN
  have a1 := F12S.PropV.len_sq_ge hb hL1 h1
  have a2 := F12S.PropV.len_sq_le hb h2
  have a3 := F12S.PropV.len_cu_ge hb hL1 h1
  have a4 := F12S.PropV.len_cu_le hb h2
  have hL : 5 * (u + v) ≤ m + 4 ∧ m + 1 ≤ 5 * (u + v) := by omega
  refine ⟨by push_cast; omega, by push_cast; omega, ?_, ?_⟩
  · /- `n` is congruent to its digit sum -/
    have hb1 : (m + 1) % 512 = 1 := by omega
    have hs := Nat.modEq_digits_sum 512 (m + 1) hb1 n
    rw [hd, List.sum_append, List.sum_replicate, List.sum_replicate, smul_eq_mul, smul_eq_mul] at hs
    have h3 : 3 * ((A : ℤ) * (u : ℤ) + (C : ℤ) * (v : ℤ)) = ((v * (3 * C) + u * (3 * A) : ℕ) : ℤ) := by
      push_cast; ring
    rw [h3]
    exact (Int.natCast_modEq_iff (n := 512)).mpr hs
  · /- `n² + n³ ≡ m(m + 1)/2 ≡ 0 (mod 512)` -/
    have hb1 : (m + 1) % m = 1 := by
      rw [Nat.add_mod_left]; exact Nat.mod_eq_of_lt (by omega)
    have e2 := Nat.modEq_digits_sum m (m + 1) hb1 (n ^ 2)
    have e3 := Nat.modEq_digits_sum m (m + 1) hb1 (n ^ 3)
    have hS := F12S.PropV.nice_sum hN
    rw [Nat.add_sub_cancel] at hS
    set S := (Nat.digits (m + 1) (n ^ 2)).sum + (Nat.digits (m + 1) (n ^ 3)).sum with hSdef
    obtain ⟨k, hk⟩ := hm512
    have hS' : S = (m + 1) * (512 * k) := by
      have : S * 2 = (m + 1) * (512 * k) * 2 := by rw [hS, hk]; ring
      omega
    have hE : n ^ 2 + n ^ 3 ≡ S [MOD 512] :=
      Nat.ModEq.of_dvd ⟨2 * k, by rw [hk]; ring⟩ (e2.add e3)
    have h0 : S ≡ 0 [MOD 512] := Nat.modEq_zero_iff_dvd.mpr ⟨(m + 1) * k, by rw [hS']; ring⟩
    have hdv : 512 ∣ n ^ 2 * (n + 1) := by
      have := Nat.modEq_zero_iff_dvd.mp (hE.trans h0)
      rwa [show n ^ 2 + n ^ 3 = n ^ 2 * (n + 1) by ring] at this
    exact_mod_cast hdv

end F12S.R12
