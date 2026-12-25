import F12S.PropV

/-!
# Round 10, leg L7: Z1 `xii2_lemma5` (XII2 §1 Lemma 5, used as XII14 Corollary 4)

The written proof (`PUSH24/XII2/PROOF.md` §1): `b = m + 1 ≡ 1 (mod m)`, so every integer is congruent mod `m` to
its digit sum; the digits of `n²` and `n³` are `0, 1, …, m` once each, so `n² + n³ ≡ m(m + 1)/2 (mod m)`. With
`m = 2^e·d`, `d` odd, reduce mod `2^e`: `n²(n + 1) ≡ 2^(e−1)·d(m + 1)`. The base is odd and the digits are even, so
`n` is even and `n + 1` odd: the left side has 2-adic valuation exactly `2v₂(n)`, the right side exactly `e − 1`
(`z1_two_adic`). So `e = 2v₂(n) + 1` is odd.

The frozen statement carries `16·10⁶ < m`, `c ≠ 0`, `a ≠ 0`, `a ≠ c`, `a, c < m + 1`, which the proof does not use
(only `4 ∣ m`, the digit list with `1 ≤ v`, `Nice`, and the evenness of `a` and `c`).
Imports only `F12S.PropV` (for `nice_sum`, the digit total of a nice word).
-/

namespace F12S.R10

/-- two numbers `2^A·o'`, `2^B·o` with odd cofactors that agree mod `2^(B+1)` have `A = B` -/
theorem z1_two_adic {A B o o' : ℕ} (ho : Odd o) (ho' : Odd o')
    (h : 2 ^ A * o' ≡ 2 ^ B * o [MOD 2 ^ (B + 1)]) : A = B := by
  have key : ∀ (C r : ℕ), Odd r → ¬ 2 ^ (C + 1) ∣ 2 ^ C * r := by
    intro C r hr hd
    rw [pow_succ, Nat.mul_dvd_mul_iff_left (by positivity)] at hd
    exact (Nat.not_even_iff_odd.2 hr) (even_iff_two_dvd.2 hd)
  rcases lt_trichotomy A B with hAB | hAB | hAB
  · exfalso
    have h1 : 2 ^ A * o' ≡ 2 ^ B * o [MOD 2 ^ (A + 1)] :=
      Nat.ModEq.of_dvd (Nat.pow_dvd_pow 2 (by omega)) h
    have h2 : 2 ^ B * o ≡ 0 [MOD 2 ^ (A + 1)] :=
      Nat.modEq_zero_iff_dvd.2 (Dvd.dvd.mul_right (Nat.pow_dvd_pow 2 (by omega)) o)
    exact key A o' ho' (Nat.modEq_zero_iff_dvd.1 (h1.trans h2))
  · exact hAB
  · exfalso
    have h2 : 2 ^ A * o' ≡ 0 [MOD 2 ^ (B + 1)] :=
      Nat.modEq_zero_iff_dvd.2 (Dvd.dvd.mul_right (Nat.pow_dvd_pow 2 (by omega)) o')
    exact key B o ho (Nat.modEq_zero_iff_dvd.1 (h.symm.trans h2))

/-- `v₂(2^e·d) = e` for odd `d` -/
theorem z1_fac {e d : ℕ} (hd : Odd d) : (2 ^ e * d).factorization 2 = e := by
  have hd0 : d ≠ 0 := by rintro rfl; exact (Nat.not_even_iff_odd.2 hd) ⟨0, rfl⟩
  have hnd : ¬ 2 ∣ d := fun h => (Nat.not_even_iff_odd.2 hd) (even_iff_two_dvd.2 h)
  rw [Nat.factorization_mul (by positivity) hd0, Finsupp.add_apply,
    Nat.factorization_eq_zero_of_not_dvd hnd, add_zero]
  first
    | simp [Nat.Prime.factorization_self Nat.prime_two]
    | rw [Nat.Prime.factorization_pow Nat.prime_two]; simp
    | simp [Nat.factorization_pow]

/-- **Z1** `xii2_lemma5` (XII2 Lemma 5, used as XII14 Corollary 4): if `4 ∣ m` and both run digits of a nice
two-run word are even (and nonzero), `v₂(m)` is odd -/
theorem xii2_lemma5 {m n u v a c : ℕ} (hm : 16000000 < m) (h4 : 4 ∣ m) (hu : 1 ≤ u) (hv : 1 ≤ v) (hac : a ≠ c)
    (ha0 : a ≠ 0) (hc0 : c ≠ 0) (ha : a < m + 1) (hc : c < m + 1)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Niceness.Nice (m + 1) n)
    (hae : Even a) (hce : Even c) : Odd (m.factorization 2) := by
  -- `n` is even: the base is odd and every digit is even
  have hmev : 2 ∣ m := dvd_trans (by norm_num) h4
  have hsum2 : n ≡ (Nat.digits (m + 1) n).sum [MOD 2] := Nat.modEq_digits_sum 2 (m + 1) (by omega) n
  rw [hd, List.sum_append, List.sum_replicate, List.sum_replicate, smul_eq_mul, smul_eq_mul] at hsum2
  have hev : Even (v * c + u * a) := (hce.mul_left v).add (hae.mul_left u)
  have hn2 : n % 2 = 0 := by
    have h1 : (v * c + u * a) % 2 = 0 := Nat.even_iff.1 hev
    have h2 := hsum2
    unfold Nat.ModEq at h2
    rw [h1] at h2
    exact h2
  have hn0 : n ≠ 0 := by
    rintro rfl
    rw [Nat.digits_zero] at hd
    have := congrArg List.length hd
    simp at this <;> omega
  obtain ⟨k, w, hw, hnw⟩ := Nat.exists_eq_two_pow_mul_odd hn0
  obtain ⟨e, d, hdo, hmed⟩ := Nat.exists_eq_two_pow_mul_odd (by omega : m ≠ 0)
  obtain ⟨d', hd'⟩ := hdo
  have he2 : 2 ≤ e := by
    by_contra hlt
    push_neg at hlt
    interval_cases e <;> simp at hmed <;> omega
  obtain ⟨B, rfl⟩ : ∃ B, e = B + 1 := ⟨e - 1, by omega⟩
  -- the digit sums: `n² + n³ ≡ S (mod m)`, `2S = (m + 1)m`
  have hb1 : (m + 1) % m = 1 := by
    rw [Nat.add_mod_left]; exact Nat.mod_eq_of_lt (by omega)
  have e2 := Nat.modEq_digits_sum m (m + 1) hb1 (n ^ 2)
  have e3 := Nat.modEq_digits_sum m (m + 1) hb1 (n ^ 3)
  have hS := F12S.PropV.nice_sum hN
  rw [Nat.add_sub_cancel] at hS
  set S := (Nat.digits (m + 1) (n ^ 2)).sum + (Nat.digits (m + 1) (n ^ 3)).sum with hSdef
  have hm' : m = 2 ^ (B + 1) * (2 * d' + 1) := by rw [hmed, hd']
  have hE : n ^ 2 + n ^ 3 ≡ S [MOD 2 ^ (B + 1)] :=
    Nat.ModEq.of_dvd ⟨2 * d' + 1, hm'⟩ (e2.add e3)
  -- the two sides as `2^(2k)·odd` and `2^B·odd`
  have hL : n ^ 2 + n ^ 3 = 2 ^ (k + k) * (w ^ 2 * (n + 1)) := by
    rw [hnw, pow_add]; ring
  have hR : S = 2 ^ B * ((2 * d' + 1) * (m + 1)) := by
    have h2 : S * 2 = 2 ^ B * ((2 * d' + 1) * (m + 1)) * 2 := by
      calc S * 2 = (m + 1) * m := hS
        _ = (m + 1) * (2 ^ (B + 1) * (2 * d' + 1)) := by rw [← hm']
        _ = 2 ^ B * ((2 * d' + 1) * (m + 1)) * 2 := by ring
    exact Nat.eq_of_mul_eq_mul_right (by norm_num) h2
  have ho' : Odd (w ^ 2 * (n + 1)) := (hw.pow).mul (Nat.odd_iff.2 (by omega))
  have ho : Odd ((2 * d' + 1) * (m + 1)) := (odd_two_mul_add_one d').mul (Nat.odd_iff.2 (by omega))
  rw [hL, hR] at hE
  have hkB := z1_two_adic ho ho' hE
  rw [hm', z1_fac (odd_two_mul_add_one d')]
  exact ⟨k, by omega⟩

end F12S.R10
