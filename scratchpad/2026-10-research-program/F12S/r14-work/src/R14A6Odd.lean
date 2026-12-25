import R14Defs
import R12C0Cube
import R14A0T
import R14A6Theta

/-!
# Round 14, leg A6 (`R14A6Odd`): TD (5): odd `r`

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- an odd reduced denominator of `h·d/m` divides `3`, and is `1` for `d = 3` -/
lemma a6_rdvd {i m d h r N : ℕ} (hm : m = 3 * 2 ^ i) (hodd : r % 2 = 1)
    (hcop : Nat.Coprime N r) (hrel : h * d * r = N * m) : r ∣ 3 ∧ (d = 3 → r = 1) := by
  have h2r : Nat.Coprime (2 ^ i) r :=
    Nat.Coprime.pow_left i ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (by omega))
  have hrNm : r ∣ N * m := ⟨h * d, by rw [← hrel]; ring⟩
  have hrm : r ∣ m := Nat.Coprime.dvd_of_dvd_mul_left hcop.symm hrNm
  rw [hm] at hrm
  refine ⟨Nat.Coprime.dvd_of_dvd_mul_right h2r.symm hrm, fun hd3 => ?_⟩
  -- `h·3·r = N·3·2^i` gives `r ∣ N·2^i`, so `r ∣ 2^i`, so `r = 1`
  subst hd3
  have h1 : h * r = N * 2 ^ i := by rw [hm] at hrel; linarith
  have h2 : r ∣ N * 2 ^ i := ⟨h, by rw [← h1]; ring⟩
  have h3 : r ∣ 2 ^ i := Nat.Coprime.dvd_of_dvd_mul_left hcop.symm h2
  exact Nat.Coprime.eq_one_of_dvd h2r.symm h3

lemma a6_u9 : uk14 9 = 442 / 10000 := by
  rw [uk14, show ukq14 9 = 442 / 10000 by rfl]; push_cast; ring

lemma a6_u8 : uk14 8 = 626 / 10000 := by
  rw [uk14, show ukq14 8 = 626 / 10000 by rfl]; push_cast; ring

/-- A6 `inv_odd14` (TD (5)): for odd `r` the frequency is `h = j·m/K`, `N = j/gcd(j, K/d)`, and `|N·Z|ₘ ≤ 83`
(`d = 1, 8`), `≤ 31` (`d = 3`). From `cube_bounds` (third bound, `θ = ‖NZ/m‖`; `t = 0` when `θ = 0`) and A6a
with `R = r ≤ 3` -/
theorem inv_odd14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hodd : r % 2 = 1) (hcop : Nat.Coprime N r) (hrel : h * d * r = N * m)
    (hU : uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖) :
    ∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kg14 d ∧ |t| ≤ Bodd14 d ∧ (m : ℤ) ∣ (Ng14 d j : ℤ) * Z - t := by
  have hm := hT.hm
  have h2i : 2 ^ 23 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hT.i23
  have hmbig : 3 * 2 ^ 23 ≤ m := by rw [hm]; omega
  have hmbig' : 25165824 ≤ m := by norm_num at hmbig; exact hmbig
  have hTR := t41_ge (m := m) (by omega)
  have hMR : (3 * 2 ^ 23 : ℝ) ≤ m := by exact_mod_cast hmbig
  have hmR : (25165824 : ℝ) ≤ m := by exact_mod_cast hmbig'
  have hT1 : 1 ≤ T41 m := by
    have : (1 : ℝ) ≤ (T41 m : ℝ) := by linarith
    exact_mod_cast this
  have hd : d = 1 ∨ d = 8 ∨ d = 3 := by
    rcases hT.row with ⟨hd' | hd', _⟩ | hd' <;> simp [hd']
  have hd0 : 0 < d := by omega
  -- the grid index
  obtain ⟨hr3d, hr1d⟩ := a6_rdvd hm hodd hcop hrel
  obtain ⟨Kd, hKd⟩ : ∃ Kd : ℕ, Kd = if d = 3 then 1 else 3 := ⟨_, rfl⟩
  have hrKd : r ∣ Kd := by
    by_cases h3 : d = 3
    · rw [hr1d h3]; exact one_dvd _
    · rw [hKd, if_neg h3]; exact hr3d
  obtain ⟨q, hq⟩ := hrKd
  have hKd0 : 0 < Kd := by rw [hKd]; split_ifs <;> norm_num
  have hq0 : 0 < q := by
    rcases Nat.eq_zero_or_pos q with h0 | h0
    · rw [h0, mul_zero] at hq; omega
    · exact h0
  have hK : Kg14 d = d * Kd := by
    rw [hKd]
    rcases hd with rfl | rfl | rfl <;> norm_num [Kg14]
  have e3 : (m / Kg14 d) * d * Kd = m := by
    rw [hm, hKd]
    rcases hd with rfl | rfl | rfl
    · show 3 * 2 ^ i / 3 * 1 * 3 = 3 * 2 ^ i; omega
    · obtain ⟨k, hk⟩ : ∃ k, i = k + 3 := ⟨i - 3, by have := hT.i23; omega⟩
      rw [hk, pow_add, show (2 : ℕ) ^ 3 = 8 from rfl]
      show 3 * (2 ^ k * 8) / 24 * 8 * 3 = 3 * (2 ^ k * 8)
      omega
    · show 3 * 2 ^ i / 3 * 3 * 1 = 3 * 2 ^ i; omega
  have hjh : N * q * (m / Kg14 d) = h := by
    have hdr : 0 < d * r := Nat.mul_pos hd0 hr1
    have key : N * q * (m / Kg14 d) * (d * r) = h * (d * r) := by
      calc N * q * (m / Kg14 d) * (d * r) = N * ((m / Kg14 d) * d * (r * q)) := by ring
        _ = N * m := by rw [← hq, e3]
        _ = h * (d * r) := by rw [← hrel]; ring
    exact Nat.eq_of_mul_eq_mul_right hdr key
  have hmK : m = (m / Kg14 d) * Kg14 d := by
    have h1 := e3
    rw [mul_assoc, ← hK] at h1
    exact h1.symm
  have hj1 : 1 ≤ N * q := by
    rcases Nat.eq_zero_or_pos (N * q) with h0 | h0
    · rw [h0, zero_mul] at hjh; omega
    · exact h0
  have hj2 : N * q < 2 * Kg14 d := by
    by_contra hc
    have hc' : 2 * Kg14 d ≤ N * q := not_lt.mp hc
    have := Nat.mul_le_mul_right (m / Kg14 d) hc'
    rw [hjh] at this
    have h2m : 2 * Kg14 d * (m / Kg14 d) = 2 * m := by
      rw [mul_assoc, mul_comm (Kg14 d), ← hmK]
    omega
  have hNg : Ng14 d (N * q) = N := by
    by_cases h3 : d = 3
    · have hr1 := hr1d h3
      have hq1 : q = 1 := by rw [hKd, if_pos h3, hr1] at hq; omega
      simp [Ng14, h3, hq1]
    · have hK3 : Kd = 3 := by rw [hKd, if_neg h3]
      have hq3 : 3 = r * q := by rw [← hK3]; exact hq
      unfold Ng14
      rw [if_neg h3, hq3, Nat.gcd_mul_right N q r, Nat.Coprime.gcd_eq_one hcop, one_mul,
        Nat.mul_div_cancel _ hq0]
  -- the third bound of `cube_bounds` at `A = N·Z`
  have hrelZ : (h : ℤ) * d * r = N * m := by exact_mod_cast hrel
  have hrelA : (h : ℤ) * X * r = ((N : ℤ) * Z) * m := by
    rw [hT.hX]; linear_combination Z * hrelZ
  have hlin : (m : ℤ) ∣ (h : ℤ) * 0 * r := by simp
  have hZr : IsCoprime (r : ℤ) Z := by
    rcases hT.row with ⟨_, h3⟩ | hd3
    · have h9 : r ∣ 9 := hr3d.trans (by norm_num)
      exact (c5_cop9 h3).of_isCoprime_of_dvd_left (by exact_mod_cast h9)
    · rw [hr1d hd3, Nat.cast_one]
      exact isCoprime_one_left
  have hA : Int.gcd ((N : ℤ) * Z) r = 1 :=
    Int.isCoprime_iff_gcd_eq_one.mp ((Nat.isCoprime_iff_coprime.mpr hcop).mul_left hZr.symm)
  have hc := cube_bounds (m := m) (by omega) c₀ (Or.inl rfl : (1 : ℤ) = 1 ∨ (1 : ℤ) = -1) (T := T41 m) hT1 k₀
    hr1 hA hrelA hlin
  dsimp only at hc
  obtain ⟨-, -, b3, -⟩ := hc
  have hr2 : ¬ (r % 2 = 0) := by omega
  simp only [hr2, ↓reduceIte, add_zero] at b3
  rw [x3_rpow] at b3
  generalize hy : (((N : ℤ) * Z : ℤ) : ℝ) / m = y at b3
  obtain ⟨H', hH'⟩ : ∃ H' : ℤ, H' = round y := ⟨_, rfl⟩
  rw [← hH'] at b3
  have hmpos : (0 : ℝ) < m := by linarith
  set t : ℤ := (N : ℤ) * Z - m * H' with ht
  have htR : (t : ℝ) = m * (y - H') := by
    rw [ht, ← hy]; push_cast
    field_simp
  have htabs : |(t : ℝ)| = m * |y - H'| := by rw [htR, abs_mul, abs_of_pos hmpos]
  -- the threshold `γ` and the size of `r√r`
  have hγ : (442 / 10000 : ℝ) ≤ uk14 (kfst14 d) := by
    rcases hd with rfl | rfl | rfl
    · rw [show kfst14 1 = 9 by rfl, a6_u9]
    · rw [show kfst14 8 = 9 by rfl, a6_u9]
    · rw [show kfst14 3 = 8 by rfl, a6_u8]; norm_num
  have hr3 : r ≤ 3 := Nat.le_of_dvd (by norm_num) hr3d
  have hR384 : (r : ℝ) ≤ 384 := by
    have : (r : ℝ) ≤ 3 := by exact_mod_cast hr3
    linarith
  have hkey : uk14 (kfst14 d) * (314 / 100 * (4199 / 100000) * (m * |y - H'|)) ^ 2 ≤ r * √(r : ℝ) := by
    rcases (abs_nonneg (y - H')).lt_or_eq with hθ | hθ
    · exact (theta14 hγ hU (b3 hθ) hθ (by rw [hH']; exact abs_sub_round y) (Nat.cast_nonneg r) hR384
        hTR hMR).2
    · rw [← hθ]
      have h0 : (314 / 100 * (4199 / 100000) * ((m : ℝ) * 0)) = 0 := by ring
      rw [h0, zero_pow two_ne_zero, mul_zero]
      positivity
  have hP0 : 0 ≤ (m : ℝ) * |y - H'| := by positivity
  have hS3 : (r : ℝ) * √(r : ℝ) ≤ 21 / 4 := by
    have h1 : (r : ℝ) ≤ 3 := by exact_mod_cast hr3
    have h2 : √(r : ℝ) ≤ 7 / 4 := by
      calc √(r : ℝ) ≤ √((7 / 4) ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
        _ = 7 / 4 := Real.sqrt_sq (by norm_num)
    nlinarith [Real.sqrt_nonneg (r : ℝ)]
  have hfin : |(t : ℝ)| < (Bodd14 d : ℝ) + 1 := by
    rw [htabs]
    set P := (m : ℝ) * |y - H'| with hP
    rcases hd with rfl | rfl | rfl
    · have hγv : uk14 (kfst14 1) = 442 / 10000 := by rw [show kfst14 1 = 9 by rfl, a6_u9]
      rw [hγv] at hkey
      have hB : ((Bodd14 1 : ℤ) : ℝ) = 83 := by norm_num [Bodd14]
      rw [hB]
      by_contra hc
      have hc' : 84 ≤ P := by linarith [not_lt.mp hc]
      nlinarith [mul_le_mul hc' hc' (by norm_num) (by linarith)]
    · have hγv : uk14 (kfst14 8) = 442 / 10000 := by rw [show kfst14 8 = 9 by rfl, a6_u9]
      rw [hγv] at hkey
      have hB : ((Bodd14 8 : ℤ) : ℝ) = 83 := by norm_num [Bodd14]
      rw [hB]
      by_contra hc
      have hc' : 84 ≤ P := by linarith [not_lt.mp hc]
      nlinarith [mul_le_mul hc' hc' (by norm_num) (by linarith)]
    · have hr1' : r = 1 := hr1d rfl
      have hS : (r : ℝ) * √(r : ℝ) ≤ 1 := by rw [hr1']; simp
      have hγv : uk14 (kfst14 3) = 626 / 10000 := by rw [show kfst14 3 = 8 by rfl, a6_u8]
      rw [hγv] at hkey
      have hB : ((Bodd14 3 : ℤ) : ℝ) = 31 := by norm_num [Bodd14]
      rw [hB]
      by_contra hc
      have hc' : 32 ≤ P := by linarith [not_lt.mp hc]
      nlinarith [mul_le_mul hc' hc' (by norm_num) (by linarith)]
  have htb : |t| ≤ Bodd14 d := by
    rw [← Int.cast_abs] at hfin
    have : |t| < Bodd14 d + 1 := by exact_mod_cast hfin
    omega
  refine ⟨N * q, t, hj1, hj2, htb, ?_⟩
  rw [hNg]
  exact ⟨H', by rw [ht]; ring⟩

end F12S.R14
