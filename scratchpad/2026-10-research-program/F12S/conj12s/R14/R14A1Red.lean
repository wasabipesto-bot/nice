import R14Defs

/-!
# Round 14, leg A1c (`R14A1Red`): TD §4.1: the subgroups

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- the factor `d = 2^v·d'` and the subgroup index `m = K·2^k·2^(i−k−v)` -/
lemma a1c_dec14 {i m d k : ℕ} (hi23 : 23 ≤ i) (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 3)
    (hk : k ≤ 16) :
    ∃ v d' : ℕ, d = 2 ^ v * d' ∧ ¬ 2 ∣ d' ∧ v ≤ 3 ∧ Kg14 d * 2 ^ k * 2 ^ (i - k - v) = m := by
  rcases hd with rfl | rfl | rfl
  · refine ⟨0, 1, by norm_num, by norm_num, by norm_num, ?_⟩
    have : 2 ^ i = 2 ^ k * 2 ^ (i - k - 0) := by rw [← pow_add]; congr 1; omega
    rw [hm, this, show Kg14 1 = 3 by rfl]; ring
  · refine ⟨3, 1, by norm_num, by norm_num, le_rfl, ?_⟩
    have : 2 ^ i = 2 ^ 3 * 2 ^ k * 2 ^ (i - k - 3) := by rw [← pow_add, ← pow_add]; congr 1; omega
    rw [hm, this, show Kg14 8 = 24 by rfl]; ring
  · refine ⟨0, 3, by norm_num, by norm_num, by norm_num, ?_⟩
    have : 2 ^ i = 2 ^ k * 2 ^ (i - k - 0) := by rw [← pow_add]; congr 1; omega
    rw [hm, this, show Kg14 3 = 3 by rfl]; ring

/-- A1c `sub_r14` (TD §4.1, "the frequencies with 2-part of `r` at most `2^k` are precisely the multiples of
`m/(K·2^k)`", the half that is used): outside the subgroup the denominator is at least `2^(k+1)` -/
theorem sub_r14 {i m d : ℕ} {Z : ℤ} (hi23 : 23 ≤ i) (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 3)
    (hZ : Odd Z) {h r k : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * ((d : ℤ) * Z) * r = a * m) (hk : k ≤ 16)
    (hout : ¬ (m / (Kg14 d * 2 ^ k)) ∣ h) : 2 ^ (k + 1) ≤ r := by
  by_contra hlt
  push Not at hlt
  apply hout
  have hN : h * (d * Z.natAbs) * r = a.natAbs * m := by
    have := congrArg Int.natAbs hrel
    simp only [Int.natAbs_mul, Int.natAbs_natCast] at this
    exact this
  obtain ⟨v, d', hdd, hd', hv, hKm⟩ := a1c_dec14 hi23 hm hd hk
  obtain ⟨j, r', hr', hrr⟩ := Nat.exists_eq_pow_mul_and_not_dvd (n := r) (by omega) 2 (by norm_num)
  have hr'0 : 1 ≤ r' := by
    rcases Nat.eq_zero_or_pos r' with h0 | h0
    · rw [h0] at hrr; omega
    · exact h0
  have hjk : j ≤ k := by
    by_contra hjk
    have h1 : 2 ^ (k + 1) ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h2 : 2 ^ j ≤ r := by rw [hrr]; exact Nat.le_mul_of_pos_right _ hr'0
    omega
  have hZ2 : ¬ 2 ∣ Z.natAbs := by
    have := Int.natAbs_odd.mpr hZ
    rw [Nat.odd_iff] at this
    omega
  have hodd : ¬ 2 ∣ d' * Z.natAbs * r' := by
    intro h2
    rcases (Nat.prime_two.dvd_mul).mp h2 with h3 | h3
    · rcases (Nat.prime_two.dvd_mul).mp h3 with h4 | h4
      · exact hd' h4
      · exact hZ2 h4
    · exact hr' h3
  have hcop : Nat.Coprime (2 ^ i) (d' * Z.natAbs * r') :=
    Nat.Coprime.pow_left i ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr hodd)
  have hdiv : 2 ^ i ∣ (h * 2 ^ (v + j)) * (d' * Z.natAbs * r') := by
    have e : (h * 2 ^ (v + j)) * (d' * Z.natAbs * r') = h * (d * Z.natAbs) * r := by
      rw [hdd, hrr, pow_add]; ring
    rw [e, hN, hm]
    exact Dvd.intro_left (a.natAbs * 3) (by ring)
  have hdiv2 : 2 ^ i ∣ h * 2 ^ (v + j) := hcop.dvd_of_dvd_mul_right hdiv
  have hsplit : 2 ^ i = 2 ^ (i - (v + j)) * 2 ^ (v + j) := by rw [← pow_add]; congr 1; omega
  rw [hsplit] at hdiv2
  have hdiv3 : 2 ^ (i - (v + j)) ∣ h := Nat.dvd_of_mul_dvd_mul_right (by positivity) hdiv2
  have hM : m / (Kg14 d * 2 ^ k) = 2 ^ (i - k - v) := by
    rw [← hKm]
    exact Nat.mul_div_cancel_left _ (by unfold Kg14; split_ifs <;> positivity)
  rw [hM]
  exact dvd_trans (pow_dvd_pow 2 (by omega)) hdiv3

end F12S.R14
