import R10Z1Lem5

/-!
# Round 11, leg L1: Z2 `xii2_lemma5_val` (XII2 §1 Lemma 5 in full: the valuation, not only its parity)

The written proof (`PUSH24/XII2/PROOF.md` §1), as in round 10's Z1 (`R10Z1Lem5`): with `m = 2^(B+1)·d`, `d` odd,
and `n = 2^k·w`, `w` odd, the digit sums give `2^(2k)·(w²(n + 1)) ≡ 2^B·(d(m + 1)) (mod 2^(B+1))`, both cofactors
odd, so `2k = B` (`z1_two_adic`), i.e. `2·v₂(n) + 1 = v₂(m)`. Round 10's proof obtains `k + k = B` and keeps only
its parity; here it is the conclusion. The body up to `hkB` is Z1's proof, copied.
Imports only `R10Z1Lem5` (the statement needs nothing of `R11Defs`).
-/

namespace F12S.R11

open Niceness F12S.R10

/-- **Z2** `xii2_lemma5_val` (XII2 Lemma 5 in full): if `4 ∣ m` and both run digits of a nice two-run word are even,
`2·v₂(n) + 1 = v₂(m)` (round 10's Z1 has only the parity of `v₂(m)`) -/
theorem xii2_lemma5_val {m n u v a c : ℕ} (hm : 16000000 < m) (h4 : 4 ∣ m) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n)
    (hae : Even a) (hce : Even c) : 2 * n.factorization 2 + 1 = m.factorization 2 := by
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
  rw [hm', z1_fac (odd_two_mul_add_one d'), hnw, z1_fac hw]
  omega

end F12S.R11
