import R13Defs
import R13A6Theta

/-!
# Round 13, leg A6 (`R13A6Odd`): `inv_odd` (NB (3))

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean
proof of conjecture 12. Frozen statement A6 of `F12S/DESIGN-ROUND13.md` (`sketch/round13/R13Layer.lean`).

From `h·d·r = N·m`, `gcd(N, r) = 1` and `r` odd: `r ∣ K/d` (`r ∣ 9` for `d = 1, 8`, `r = 1` for `d = 9`). The grid
index is `j = N·(K/d)/r`: `j·(m/K) = h`, so `1 ≤ j < 2K`, and `Ngrid d j = N`. Round 12's `cube_bounds` (third
bound, `A = N·Z`, prime to `r`) and A6a `theta13` give `γ(3.14·.04439·mθ)² ≤ r√r` with `θ = ‖NZ/m‖`, so
`t = NZ − m·round(NZ/m)` has `|t| = mθ < 179` (`d = 1, 8`: `γ = .0442`, `r√r ≤ 27`) or `< 50` (`d = 9`:
`γ = .0221`, `r = 1`). The model is round 12's `odd_rel`. Helpers carry the prefix `a6_`.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- an odd reduced denominator of `h·d/m` divides `9`, and is `1` for `d = 9` -/
lemma a6_rdvd {i m d h r N : ℕ} (hm : m = 9 * 2 ^ i) (hodd : r % 2 = 1)
    (hcop : Nat.Coprime N r) (hrel : h * d * r = N * m) : r ∣ 9 ∧ (d = 9 → r = 1) := by
  have h2r : Nat.Coprime (2 ^ i) r :=
    Nat.Coprime.pow_left i ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (by omega))
  have hrNm : r ∣ N * m := ⟨h * d, by rw [← hrel]; ring⟩
  have hrm : r ∣ m := Nat.Coprime.dvd_of_dvd_mul_left hcop.symm hrNm
  rw [hm] at hrm
  refine ⟨Nat.Coprime.dvd_of_dvd_mul_right h2r.symm hrm, fun hd9 => ?_⟩
  -- `h·9·r = N·9·2^i` gives `r ∣ N·2^i`, so `r ∣ 2^i`, so `r = 1`
  subst hd9
  have h1 : h * r = N * 2 ^ i := by rw [hm] at hrel; linarith
  have h2 : r ∣ N * 2 ^ i := ⟨h, by rw [← h1]; ring⟩
  have h3 : r ∣ 2 ^ i := Nat.Coprime.dvd_of_dvd_mul_left hcop.symm h2
  exact Nat.Coprime.eq_one_of_dvd h2r.symm h3

/-- A6 `inv_odd` (NB (3)): for odd `r` the frequency is `h = j·m/K`, `N = j/gcd(j, K/d)`, and `|N·Z|ₘ ≤ 178`
(`d = 1, 8`), `≤ 49` (`d = 9`). From `cube_bounds` (third bound, `θ = ‖NZ/m‖`) and A6a -/
theorem inv_odd {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hodd : r % 2 = 1) (hcop : Nat.Coprime N r) (hrel : h * d * r = N * m)
    (hU : uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖) :
    ∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kgrid d ∧ |t| ≤ Bodd d ∧ (m : ℤ) ∣ (Ngrid d j : ℤ) * Z - t := by
  have hm := hT.hm
  have h2i : 2 ^ 21 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hT.i21
  have hmbig : 9 * 2 ^ 21 ≤ m := by rw [hm]; omega
  have hmbig' : 18874368 ≤ m := by norm_num at hmbig; exact hmbig
  have hE := c4_E m
  have hT1 : 1 ≤ T39 m := by show 1 ≤ (E39 m - 5) / 2; omega
  have hd : d = 1 ∨ d = 8 ∨ d = 9 := by
    rcases hT.row with ⟨hd' | hd', _⟩ | ⟨hd', _⟩ <;> simp [hd']
  have hd0 : 0 < d := by omega
  have hTR := c4_T (m := m) (by omega)
  have hMR : (9 * 2 ^ 21 : ℝ) ≤ m := by exact_mod_cast hmbig
  -- the grid index
  obtain ⟨hr9d, hr1d⟩ := a6_rdvd hm hodd hcop hrel
  have hrKd : r ∣ Kd d := by
    by_cases h9 : d = 9
    · rw [hr1d h9]; exact one_dvd _
    · simpa [Kd, h9] using hr9d
  obtain ⟨q, hq⟩ := hrKd
  have hKd0 : 0 < Kd d := by unfold Kd; split_ifs <;> norm_num
  have hq0 : 0 < q := by
    rcases Nat.eq_zero_or_pos q with h0 | h0
    · rw [h0, mul_zero] at hq; omega
    · exact h0
  have hK : Kgrid d = d * Kd d := by
    rcases hd with rfl | rfl | rfl <;> norm_num [Kgrid, Kd]
  have e3 : (m / Kgrid d) * d * Kd d = m := by
    rw [hm]
    rcases hd with rfl | rfl | rfl
    · show 9 * 2 ^ i / 9 * 1 * 9 = 9 * 2 ^ i; omega
    · obtain ⟨k, hk⟩ : ∃ k, i = k + 3 := ⟨i - 3, by have := hT.i21; omega⟩
      rw [hk, pow_add, show (2 : ℕ) ^ 3 = 8 from rfl]
      show 9 * (2 ^ k * 8) / 72 * 8 * 9 = 9 * (2 ^ k * 8)
      omega
    · show 9 * 2 ^ i / 9 * 9 * 1 = 9 * 2 ^ i; omega
  have hjh : N * q * (m / Kgrid d) = h := by
    have hdr : 0 < d * r := Nat.mul_pos hd0 hr1
    have key : N * q * (m / Kgrid d) * (d * r) = h * (d * r) := by
      calc N * q * (m / Kgrid d) * (d * r) = N * ((m / Kgrid d) * d * (r * q)) := by ring
        _ = N * m := by rw [← hq, e3]
        _ = h * (d * r) := by rw [← hrel]; ring
    exact Nat.eq_of_mul_eq_mul_right hdr key
  have hmK : m = (m / Kgrid d) * Kgrid d := by
    have h1 := e3
    rw [mul_assoc, ← hK] at h1
    exact h1.symm
  have hj1 : 1 ≤ N * q := by
    rcases Nat.eq_zero_or_pos (N * q) with h0 | h0
    · rw [h0, zero_mul] at hjh; omega
    · exact h0
  have hj2 : N * q < 2 * Kgrid d := by
    by_contra hc
    have hc' : 2 * Kgrid d ≤ N * q := not_lt.mp hc
    have := Nat.mul_le_mul_right (m / Kgrid d) hc'
    rw [hjh] at this
    have h2m : 2 * Kgrid d * (m / Kgrid d) = 2 * m := by
      rw [mul_assoc, mul_comm (Kgrid d), ← hmK]
    omega
  have hNg : Ngrid d (N * q) = N := by
    unfold Ngrid egrid
    rw [hq, Nat.gcd_mul_right N q r, Nat.Coprime.gcd_eq_one hcop, one_mul, Nat.mul_div_cancel _ hq0]
  -- the third bound of `cube_bounds` at `A = N·Z`
  have hrelZ : (h : ℤ) * d * r = N * m := by exact_mod_cast hrel
  have hrelA : (h : ℤ) * X * r = ((N : ℤ) * Z) * m := by
    rw [hT.hX]; linear_combination Z * hrelZ
  have hlin : (m : ℤ) ∣ (h : ℤ) * 0 * r := by simp
  have hZr : IsCoprime (r : ℤ) Z := by
    rcases hT.row with ⟨_, h3⟩ | ⟨hd9, _⟩
    · exact (c5_cop9 h3).of_isCoprime_of_dvd_left (by exact_mod_cast hr9d)
    · rw [hr1d hd9, Nat.cast_one]
      exact isCoprime_one_left
  have hA : Int.gcd ((N : ℤ) * Z) r = 1 :=
    Int.isCoprime_iff_gcd_eq_one.mp ((Nat.isCoprime_iff_coprime.mpr hcop).mul_left hZr.symm)
  have hc := cube_bounds (m := m) (by omega) c₀ (Or.inl rfl : (1 : ℤ) = 1 ∨ (1 : ℤ) = -1) (T := T39 m) hT1 k₀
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
  have hγ : (221 / 10000 : ℝ) ≤ uk (kfst d) := by
    rcases hd with rfl | rfl | rfl <;> norm_num [uk, ukq, kfst]
  have hr9 : r ≤ 9 := Nat.le_of_dvd (by norm_num) hr9d
  have hR1024 : (r : ℝ) ≤ 1024 := by
    have : (r : ℝ) ≤ 9 := by exact_mod_cast hr9
    linarith
  have hkey : uk (kfst d) * (314 / 100 * (4439 / 100000) * (m * |y - H'|)) ^ 2 ≤ r * √(r : ℝ) := by
    rcases (abs_nonneg (y - H')).lt_or_eq with hθ | hθ
    · exact (theta13 hγ hU (b3 hθ) hθ (by rw [hH']; exact abs_sub_round y) (Nat.cast_nonneg r) hR1024
        hTR hMR).2
    · rw [← hθ]
      have h0 : (314 / 100 * (4439 / 100000) * ((m : ℝ) * 0)) = 0 := by ring
      rw [h0, zero_pow two_ne_zero, mul_zero]
      positivity
  have hP0 : 0 ≤ (m : ℝ) * |y - H'| := by positivity
  have hfin : |(t : ℝ)| < (Bodd d : ℝ) + 1 := by
    rw [htabs]
    set P := (m : ℝ) * |y - H'| with hP
    rcases hd with rfl | rfl | rfl
    · have hS : (r : ℝ) * √(r : ℝ) ≤ 27 := by
        have h1 : (r : ℝ) ≤ 9 := by exact_mod_cast hr9
        have h2 : √(r : ℝ) ≤ 3 := by
          calc √(r : ℝ) ≤ √9 := Real.sqrt_le_sqrt h1
            _ = 3 := by rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
        nlinarith [Real.sqrt_nonneg (r : ℝ)]
      have hγv : uk (kfst 1) = 442 / 10000 := by norm_num [uk, ukq, kfst]
      rw [hγv] at hkey
      have hB : ((Bodd 1 : ℤ) : ℝ) = 178 := by norm_num [Bodd]
      rw [hB]
      by_contra hc
      have hc' : 179 ≤ P := by linarith [not_lt.mp hc]
      nlinarith [mul_le_mul hc' hc' (by norm_num) (by linarith)]
    · have hS : (r : ℝ) * √(r : ℝ) ≤ 27 := by
        have h1 : (r : ℝ) ≤ 9 := by exact_mod_cast hr9
        have h2 : √(r : ℝ) ≤ 3 := by
          calc √(r : ℝ) ≤ √9 := Real.sqrt_le_sqrt h1
            _ = 3 := by rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
        nlinarith [Real.sqrt_nonneg (r : ℝ)]
      have hγv : uk (kfst 8) = 442 / 10000 := by norm_num [uk, ukq, kfst]
      rw [hγv] at hkey
      have hB : ((Bodd 8 : ℤ) : ℝ) = 178 := by norm_num [Bodd]
      rw [hB]
      by_contra hc
      have hc' : 179 ≤ P := by linarith [not_lt.mp hc]
      nlinarith [mul_le_mul hc' hc' (by norm_num) (by linarith)]
    · have hr1' : r = 1 := hr1d rfl
      have hS : (r : ℝ) * √(r : ℝ) ≤ 1 := by rw [hr1']; simp
      have hγv : uk (kfst 9) = 221 / 10000 := by norm_num [uk, ukq, kfst]
      rw [hγv] at hkey
      have hB : ((Bodd 9 : ℤ) : ℝ) = 49 := by norm_num [Bodd]
      rw [hB]
      by_contra hc
      have hc' : 50 ≤ P := by linarith [not_lt.mp hc]
      nlinarith [mul_le_mul hc' hc' (by norm_num) (by linarith)]
  have htb : |t| ≤ Bodd d := by
    rw [← Int.cast_abs] at hfin
    have : |t| < Bodd d + 1 := by exact_mod_cast hfin
    omega
  refine ⟨N * q, t, hj1, hj2, htb, ?_⟩
  rw [hNg]
  exact ⟨H', by rw [ht]; ring⟩

end F12S.R13
