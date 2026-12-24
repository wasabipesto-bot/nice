import R13A4Claim

/-!
# Round 13, leg A5: `freq13` (NB §2) (`R13A5Freq`)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof
of conjecture 12. The statement is the frozen one of `sketch/round13/R13Layer.lean`, verbatim.

Proof: A4 gives the frequency `h`; A1b gives `h·d/m = N/r` in lowest terms. In every row `Z` is prime to `r`
(`a5_cop`: `r | m` for `d = 1, 8`, where `Z` is prime to `6`; `r | 2^i` for `d = 9`, where `Z` is odd), so
`h·X/m = (N·Z)/r` is in lowest terms too, and A1 at `k = kfst d` rules out `r ≥ 2^(kfst d)`.
Helpers carry the prefix `a5_`.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- `Z` is prime to the reduced denominator of `h·d/m` -/
lemma a5_cop {i m d : ℕ} {Z a : ℤ} {h r : ℕ} (hm : m = 9 * 2 ^ i)
    (hrow : ((d = 1 ∨ d = 8) ∧ ¬ (3 : ℤ) ∣ Z) ∨ (d = 9 ∧ (3 : ℤ) ∣ Z)) (hZ : Odd Z)
    (ha : Int.gcd a r = 1) (hrel : (h : ℤ) * (d : ℤ) * r = a * m) : IsCoprime Z (r : ℤ) := by
  have h2 : ¬ (2 : ℤ) ∣ Z := by
    obtain ⟨c, hc⟩ := hZ
    omega
  have hZ2 : IsCoprime Z 2 := ((Prime.coprime_iff_not_dvd Int.prime_two).mpr h2).symm
  have hra : IsCoprime (r : ℤ) a := by
    rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_comm]; exact ha
  rcases hrow with ⟨hd, h3⟩ | ⟨hd, h3⟩
  · have hZ3 : IsCoprime Z 3 := ((Prime.coprime_iff_not_dvd Int.prime_three).mpr h3).symm
    have hZm : IsCoprime Z (m : ℤ) := by
      rw [hm]; push_cast
      rw [show (9 : ℤ) = 3 ^ 2 by norm_num]
      exact IsCoprime.mul_right hZ3.pow_right hZ2.pow_right
    have hrm : (r : ℤ) ∣ (m : ℤ) * a := ⟨(h : ℤ) * d, by rw [mul_comm (m : ℤ), ← hrel]; ring⟩
    exact hZm.of_isCoprime_of_dvd_right (hra.dvd_of_dvd_mul_right hrm)
  · subst hd
    have hZm : IsCoprime Z ((2 : ℤ) ^ i) := hZ2.pow_right
    have e : (h : ℤ) * r = a * 2 ^ i := by
      apply mul_left_cancel₀ (show (9 : ℤ) ≠ 0 by norm_num)
      calc (9 : ℤ) * ((h : ℤ) * r) = (h : ℤ) * ((9 : ℕ) : ℤ) * r := by push_cast; ring
        _ = a * m := hrel
        _ = 9 * (a * 2 ^ i) := by rw [hm]; push_cast; ring
    have hrm : (r : ℤ) ∣ (2 : ℤ) ^ i * a := ⟨(h : ℤ), by rw [mul_comm ((2 : ℤ) ^ i), ← e]; ring⟩
    exact hZm.of_isCoprime_of_dvd_right (hra.dvd_of_dvd_mul_right hrm)

/-- A5 `freq13` (NB §2): the frequency of the Claim with its reduced data `h·d/m = N/r`: `r < 2^k₀`
(`512`, `512`, `2048`). From A4 and A1 at `k = kfst d` -/
theorem freq13 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h r N : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧ 1 ≤ r ∧ r < 2 ^ kfst d ∧ Nat.Coprime N r ∧
      h * d * r = N * m ∧ uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ := by
  obtain ⟨k₀, h, hh1, hh2, hU⟩ := claim13 hT
  have hm1 : 1 ≤ m := by
    have := hT.hm
    have : 1 ≤ 2 ^ i := Nat.one_le_two_pow
    omega
  obtain ⟨r, a, hr, ha, hrel⟩ := red_exists hm1 (d : ℤ) h
  refine ⟨k₀, h, r, a.natAbs, hh1, hh2, hr, ?_, ?_, ?_, hU⟩
  · by_contra hge
    push Not at hge
    have hcop := a5_cop hT.hm hT.row hT.oddZ ha hrel
    have hcopa : IsCoprime a (r : ℤ) := Int.isCoprime_iff_gcd_eq_one.mpr ha
    have hg : Int.gcd (a * Z) r = 1 := Int.isCoprime_iff_gcd_eq_one.mp (hcopa.mul_left hcop)
    have hrel' : (h : ℤ) * X * r = (a * Z) * m := by
      rw [hT.hX, show (h : ℤ) * ((d : ℤ) * Z) * r = ((h : ℤ) * d * r) * Z by ring, hrel]; ring
    have := ubound_r hT k₀ hr hg hrel' (k := kfst d) le_rfl
      (by unfold kfst klst; split_ifs <;> omega) hge
    linarith
  · exact ha
  · have := congrArg Int.natAbs hrel
    simp only [Int.natAbs_mul, Int.natAbs_natCast] at this
    exact this

end F12S.R13
