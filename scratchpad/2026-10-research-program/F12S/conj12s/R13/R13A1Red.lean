import R13Defs

/-!
# Round 13, leg A1bc: `red_exists`, `sub_r` (NB §2) (`R13A1Red`)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof
of conjecture 12. The statements are the frozen ones of `sketch/round13/R13Layer.lean`, verbatim.

- `red_exists`: `r = m/g`, `a = hX/g` with `g = gcd(hX, m)`.
- `sub_r`: if `r < 2^(k+1)`, write `r = 2^j·r'` (`r'` odd, `j ≤ k`) and `d = 2^v·d'` (`d'` odd, `v = 0, 3, 0`);
  `2^i | h·d·|Z|·r` and the odd factors give `2^(i−v−j) | h`, and `m/(K·2^k) = 2^(i−k−v)` divides that.
Helpers carry the prefix `a1b_`, `a1c_`.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- A1b `red_exists`: every frequency has its fraction `h·X/m = a/r` in lowest terms -/
theorem red_exists {m : ℕ} (hm : 1 ≤ m) (X : ℤ) (h : ℕ) :
    ∃ (r : ℕ) (a : ℤ), 1 ≤ r ∧ Int.gcd a r = 1 ∧ (h : ℤ) * X * r = a * m := by
  have hm0 : (m : ℤ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  have hcop := Int.gcd_ediv_gcd_ediv_gcd_of_ne_zero_right (n := (h : ℤ) * X) hm0
  have hgpos := Int.gcd_pos_of_ne_zero_right ((h : ℤ) * X) hm0
  obtain ⟨n', hn'⟩ := Int.gcd_dvd_left ((h : ℤ) * X) (m : ℤ)
  obtain ⟨m', hm'⟩ := Int.gcd_dvd_right ((h : ℤ) * X) (m : ℤ)
  generalize Int.gcd ((h : ℤ) * X) (m : ℤ) = g at hcop hgpos hn' hm'
  have hg0 : (g : ℤ) ≠ 0 := by exact_mod_cast hgpos.ne'
  have hmpos : (0 : ℤ) < m := by exact_mod_cast (show 0 < m by omega)
  have hm'pos : 0 < m' := by
    by_contra hneg
    push Not at hneg
    have : (g : ℤ) * m' ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) hneg
    linarith
  rw [hn', Int.mul_ediv_cancel_left _ hg0] at hcop
  rw [hm', Int.mul_ediv_cancel_left _ hg0] at hcop
  refine ⟨m'.toNat, n', by omega, ?_, ?_⟩
  · rw [Int.toNat_of_nonneg hm'pos.le]; exact hcop
  · rw [Int.toNat_of_nonneg hm'pos.le, hn', hm']; ring

/-- the factor `d = 2^v·d'` and the subgroup index `m = K·2^k·2^(i−k−v)` -/
lemma a1c_dec {i m d k : ℕ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 9)
    (hk : k ≤ 17) :
    ∃ v d' : ℕ, d = 2 ^ v * d' ∧ ¬ 2 ∣ d' ∧ v ≤ 3 ∧ Kgrid d * 2 ^ k * 2 ^ (i - k - v) = m := by
  rcases hd with rfl | rfl | rfl
  · refine ⟨0, 1, by norm_num, by norm_num, by norm_num, ?_⟩
    have : 2 ^ i = 2 ^ k * 2 ^ (i - k - 0) := by rw [← pow_add]; congr 1; omega
    rw [hm, this, show Kgrid 1 = 9 by rfl]; ring
  · refine ⟨3, 1, by norm_num, by norm_num, le_rfl, ?_⟩
    have : 2 ^ i = 2 ^ 3 * 2 ^ k * 2 ^ (i - k - 3) := by rw [← pow_add, ← pow_add]; congr 1; omega
    rw [hm, this, show Kgrid 8 = 72 by rfl]; ring
  · refine ⟨0, 9, by norm_num, by norm_num, by norm_num, ?_⟩
    have : 2 ^ i = 2 ^ k * 2 ^ (i - k - 0) := by rw [← pow_add]; congr 1; omega
    rw [hm, this, show Kgrid 9 = 9 by rfl]; ring

/-- A1c `sub_r` (NB §2, "the frequencies with 2-part of `r` at most `2^k` are precisely the multiples of
`m/(K·2^k)`", the half that is used): outside the subgroup the denominator is at least `2^(k+1)` -/
theorem sub_r {i m d : ℕ} {Z : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 9)
    (hZ : Odd Z) {h r k : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * ((d : ℤ) * Z) * r = a * m) (hk : k ≤ 17)
    (hout : ¬ (m / (Kgrid d * 2 ^ k)) ∣ h) : 2 ^ (k + 1) ≤ r := by
  by_contra hlt
  push Not at hlt
  apply hout
  have hN : h * (d * Z.natAbs) * r = a.natAbs * m := by
    have := congrArg Int.natAbs hrel
    simp only [Int.natAbs_mul, Int.natAbs_natCast] at this
    exact this
  obtain ⟨v, d', hdd, hd', hv, hKm⟩ := a1c_dec hi21 hm hd hk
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
    exact Dvd.intro_left (a.natAbs * 9) (by ring)
  have hdiv2 : 2 ^ i ∣ h * 2 ^ (v + j) := hcop.dvd_of_dvd_mul_right hdiv
  have hsplit : 2 ^ i = 2 ^ (i - (v + j)) * 2 ^ (v + j) := by rw [← pow_add]; congr 1; omega
  rw [hsplit] at hdiv2
  have hdiv3 : 2 ^ (i - (v + j)) ∣ h := Nat.dvd_of_mul_dvd_mul_right (by positivity) hdiv2
  have hM : m / (Kgrid d * 2 ^ k) = 2 ^ (i - k - v) := by
    rw [← hKm]
    exact Nat.mul_div_cancel_left _ (by unfold Kgrid; split_ifs <;> positivity)
  rw [hM]
  exact dvd_trans (pow_dvd_pow 2 (by omega)) hdiv3

end F12S.R13
