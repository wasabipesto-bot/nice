import R14A4Claim

/-!
# Round 14, leg A5 (`R14A5Freq`): TD §4.1: the frequency of the Claim

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- `Z` is prime to the reduced denominator of `h·d/m` -/
lemma a5_cop14 {i m d : ℕ} {Z a : ℤ} {h r : ℕ} (hm : m = 3 * 2 ^ i)
    (hrow : ((d = 1 ∨ d = 8) ∧ ¬ (3 : ℤ) ∣ Z) ∨ d = 3) (hZ : Odd Z)
    (ha : Int.gcd a r = 1) (hrel : (h : ℤ) * (d : ℤ) * r = a * m) : IsCoprime Z (r : ℤ) := by
  have h2 : ¬ (2 : ℤ) ∣ Z := by
    obtain ⟨c, hc⟩ := hZ
    omega
  have hZ2 : IsCoprime Z 2 := ((Prime.coprime_iff_not_dvd Int.prime_two).mpr h2).symm
  have hra : IsCoprime (r : ℤ) a := by
    rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_comm]; exact ha
  rcases hrow with ⟨hd, h3⟩ | hd
  · have hZ3 : IsCoprime Z 3 := ((Prime.coprime_iff_not_dvd Int.prime_three).mpr h3).symm
    have hZm : IsCoprime Z (m : ℤ) := by
      rw [hm]; push_cast
      exact IsCoprime.mul_right hZ3 hZ2.pow_right
    have hrm : (r : ℤ) ∣ (m : ℤ) * a := ⟨(h : ℤ) * d, by rw [mul_comm (m : ℤ), ← hrel]; ring⟩
    exact hZm.of_isCoprime_of_dvd_right (hra.dvd_of_dvd_mul_right hrm)
  · subst hd
    have hZm : IsCoprime Z ((2 : ℤ) ^ i) := hZ2.pow_right
    have e : (h : ℤ) * r = a * 2 ^ i := by
      apply mul_left_cancel₀ (show (3 : ℤ) ≠ 0 by norm_num)
      calc (3 : ℤ) * ((h : ℤ) * r) = (h : ℤ) * ((3 : ℕ) : ℤ) * r := by push_cast; ring
        _ = a * m := hrel
        _ = 3 * (a * 2 ^ i) := by rw [hm]; push_cast; ring
    have hrm : (r : ℤ) ∣ (2 : ℤ) ^ i * a := ⟨(h : ℤ), by rw [mul_comm ((2 : ℤ) ^ i), ← e]; ring⟩
    exact hZm.of_isCoprime_of_dvd_right (hra.dvd_of_dvd_mul_right hrm)

/-- A5 `freq14` (TD §4.1, the table's last column): the frequency of the Claim with its reduced data
`h·d/m = N/r`: `r < 2^k₀` (`512`, `512`, `256`). From A4 and A1 at `k = kfst14 d` -/
theorem freq14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h r N : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧ 1 ≤ r ∧ r < 2 ^ kfst14 d ∧ Nat.Coprime N r ∧
      h * d * r = N * m ∧ uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖ := by
  obtain ⟨k₀, h, hh1, hh2, hU⟩ := claim14 hT
  have hm1 : 1 ≤ m := by
    have := hT.hm
    have : 1 ≤ 2 ^ i := Nat.one_le_two_pow
    omega
  obtain ⟨r, a, hr, ha, hrel⟩ := red_exists hm1 (d : ℤ) h
  refine ⟨k₀, h, r, a.natAbs, hh1, hh2, hr, ?_, ?_, ?_, hU⟩
  · by_contra hge
    push Not at hge
    have hcop := a5_cop14 hT.hm hT.row hT.oddZ ha hrel
    have hcopa : IsCoprime a (r : ℤ) := Int.isCoprime_iff_gcd_eq_one.mpr ha
    have hg : Int.gcd (a * Z) r = 1 := Int.isCoprime_iff_gcd_eq_one.mp (hcopa.mul_left hcop)
    have hrel' : (h : ℤ) * X * r = (a * Z) * m := by
      rw [hT.hX, show (h : ℤ) * ((d : ℤ) * Z) * r = ((h : ℤ) * d * r) * Z by ring, hrel]; ring
    have := ubound_r14 hT k₀ hr hg hrel' (k := kfst14 d) le_rfl
      (by unfold kfst14 klst14; split_ifs <;> omega) hge
    linarith
  · exact ha
  · have := congrArg Int.natAbs hrel
    simp only [Int.natAbs_mul, Int.natAbs_natCast] at this
    exact this

end F12S.R14
