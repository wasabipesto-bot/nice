import R9D3Master
import R8STest
import R9Defs

/-!
# Round 9, leg L10 (builder I): D3 `two_shift` (TL §4, `Z = ±2`, `H ≤ 8`)

Proof as TL §4: `Q = m/gcd(m, x³ − Z³)` divides `H`; round 6's progression step (`l10_master_gen9`, the copy at
`M = 10⁹` in `R9D3Master`) with the address trapezoid `(w, h)` and the cell trapezoid `(1 − p, c₀)` (the
complement of TL's forbidden cell) makes the Fejér-averaged mode sum vanish; projecting on the line `(1, −4)`
(`line_hasSum`, `proj_lower`) gives at least `w − p/4`; every off-line mode `(i, j)` has `m ∣ r·X·(4i + j)` with
`X = H` (`Q = 1`) or `H²`, hence `1/√r ≤ B₀(2√|i| + √|j|)/√M`, and `√r/T ≤ √(M/Q)/(fM − 1)` since `r ≤ m/Q`;
the sum of these bounds is the cost of `Prog62.OK`, which is below `w − p/4`. Helpers carry the prefix `l10_`.
-/

namespace F12S.R9

open Real Finset F12S F12S.R6

/-! ## Arithmetic -/

theorem l10_arith {m x : ℕ} (hm : 0 < m) {Z : ℤ} (hH : HZ m x Z ≤ 8) :
    ∃ (Q : ℕ) (A : ℤ), 1 ≤ Q ∧ Q ≤ 8 ∧ Q ∣ m ∧ Q ∣ HZ m x Z ∧
      (Q : ℤ) * (x : ℤ) ^ 3 = (m : ℤ) * A + Q * Z ^ 3 ∧ Int.gcd (Q : ℤ) A = 1 := by
  have hm' : (m : ℤ) ≠ 0 := by exact_mod_cast hm.ne'
  have hd0 : 0 < Int.gcd (m : ℤ) ((x : ℤ) ^ 3 - Z ^ 3) := Int.gcd_pos_of_ne_zero_left _ hm'
  have he0 : 0 < Int.gcd (m : ℤ) ((x : ℤ) - Z) := Int.gcd_pos_of_ne_zero_left _ hm'
  have hdmZ : ((Int.gcd (m : ℤ) ((x : ℤ) ^ 3 - Z ^ 3) : ℕ) : ℤ) ∣ (m : ℤ) := Int.gcd_dvd_left ..
  have hdX : ((Int.gcd (m : ℤ) ((x : ℤ) ^ 3 - Z ^ 3) : ℕ) : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3 := Int.gcd_dvd_right ..
  have hed : Int.gcd (m : ℤ) ((x : ℤ) - Z) ∣ Int.gcd (m : ℤ) ((x : ℤ) ^ 3 - Z ^ 3) := by
    have h1 : ((Int.gcd (m : ℤ) ((x : ℤ) - Z) : ℕ) : ℤ) ∣ (m : ℤ) := Int.gcd_dvd_left ..
    have h2 : ((Int.gcd (m : ℤ) ((x : ℤ) - Z) : ℕ) : ℤ) ∣ (x : ℤ) - Z := Int.gcd_dvd_right ..
    have h3 : ((Int.gcd (m : ℤ) ((x : ℤ) - Z) : ℕ) : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3 :=
      h2.trans ⟨(x : ℤ) ^ 2 + x * Z + Z ^ 2, by ring⟩
    exact Int.natCast_dvd_natCast.mp (Int.dvd_coe_gcd h1 h3)
  generalize hdd : Int.gcd (m : ℤ) ((x : ℤ) ^ 3 - Z ^ 3) = d at hd0 hdmZ hdX hed
  have hdm : d ∣ m := by exact_mod_cast hdmZ
  obtain ⟨Q, hQ⟩ := hdm
  obtain ⟨k, hk⟩ := hed
  have hHk : HZ m x Z = k * Q := by
    unfold HZ
    refine Nat.div_eq_of_eq_mul_left he0 ?_
    conv_lhs => rw [hQ, hk]
    ring
  have hQ0 : 0 < Q := by
    rcases Nat.eq_zero_or_pos Q with h | h
    · rw [h, mul_zero] at hQ; omega
    · exact h
  have hk0 : 0 < k := by
    rcases Nat.eq_zero_or_pos k with h | h
    · rw [hk, h, mul_zero, zero_mul] at hQ; omega
    · exact h
  have hQH : Q ∣ HZ m x Z := ⟨k, by rw [hHk, mul_comm]⟩
  have hQle : Q ≤ 8 := (Nat.le_of_dvd (by rw [hHk]; positivity) hQH).trans hH
  obtain ⟨A, hA⟩ := hdX
  refine ⟨Q, A, hQ0, hQle, ⟨d, by rw [hQ, mul_comm]⟩, hQH, ?_, ?_⟩
  · have hQZ : (m : ℤ) = (d : ℤ) * Q := by exact_mod_cast hQ
    rw [hQZ]
    linear_combination (Q : ℤ) * hA
  · have h := Int.gcd_div_gcd_div_gcd (i := (m : ℤ)) (j := (x : ℤ) ^ 3 - Z ^ 3) (by rw [hdd]; exact hd0)
    rw [hdd] at h
    have hd' : (d : ℤ) ≠ 0 := by exact_mod_cast hd0.ne'
    have e1 : (m : ℤ) / (d : ℤ) = Q := by
      rw [show (m : ℤ) = (d : ℤ) * Q by exact_mod_cast hQ]; exact Int.mul_ediv_cancel_left _ hd'
    have e2 : ((x : ℤ) ^ 3 - Z ^ 3) / (d : ℤ) = A := by rw [hA]; exact Int.mul_ediv_cancel_left _ hd'
    rw [e1, e2] at h
    exact h

/-- `m ∣ H·(4R − 1)` for `x ≡ Z (mod m/H)`, `Z = ±2`, `R x² ≡ 1` -/
theorem l10_HR {m x : ℕ} (hm : 0 < m) {Z : ℤ} (hZ : Z = 2 ∨ Z = -2) {R : ℤ}
    (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) : (m : ℤ) ∣ (HZ m x Z : ℤ) * (4 * R - 1) := by
  have hm' : (m : ℤ) ≠ 0 := by exact_mod_cast hm.ne'
  have he0 : 0 < Int.gcd (m : ℤ) ((x : ℤ) - Z) := Int.gcd_pos_of_ne_zero_left _ hm'
  have h1 : ((Int.gcd (m : ℤ) ((x : ℤ) - Z) : ℕ) : ℤ) ∣ (m : ℤ) := Int.gcd_dvd_left ..
  have h2 : ((Int.gcd (m : ℤ) ((x : ℤ) - Z) : ℕ) : ℤ) ∣ (x : ℤ) - Z := Int.gcd_dvd_right ..
  have hRm : (m : ℤ) ∣ 1 - R * (x : ℤ) ^ 2 := Int.ModEq.dvd hR
  unfold HZ
  generalize Int.gcd (m : ℤ) ((x : ℤ) - Z) = e at he0 h1 h2
  obtain ⟨a, ha⟩ := h2
  obtain ⟨b, hb⟩ := hRm
  have hem : e ∣ m := by exact_mod_cast h1
  obtain ⟨H, hH⟩ := hem
  have hHe : m / e = H := by rw [hH, Nat.mul_div_cancel_left _ he0]
  rw [hHe]
  have hmZ : (m : ℤ) = (e : ℤ) * H := by exact_mod_cast hH
  have hZ2 : Z ^ 2 = 4 := by rcases hZ with rfl | rfl <;> norm_num
  -- 4R − 1 = R(4 − x²) + (Rx² − 1) = −R(x − Z)(x + Z) − m b
  refine ⟨-(R * a * ((x : ℤ) + Z)) - H * b, ?_⟩
  linear_combination (-(H : ℤ)) * hb + R * a * ((x : ℤ) + Z) * hmZ - (H : ℤ) * R * ((x : ℤ) + Z) * ha -
    (H : ℤ) * R * hZ2

/-- an off-line mode: `m ∣ r·X·(4i + j)` with `X = H` at `Q = 1` and `X = H²` otherwise (`Q ∣ H`) -/
theorem l10_off_dvd {m Q H r : ℕ} {R i j : ℤ} (hQH : Q ∣ H) (hHR : (m : ℤ) ∣ (H : ℤ) * (4 * R - 1))
    (hr : (m : ℤ) ∣ (r : ℤ) * (Q : ℤ) ^ 2 * (i + j * R)) :
    (m : ℤ) ∣ (r : ℤ) * (if Q = 1 then (H : ℤ) else (H : ℤ) ^ 2) * (4 * i + j) := by
  obtain ⟨a, ha⟩ := hr
  obtain ⟨b, hb⟩ := hHR
  obtain ⟨k, rfl⟩ := hQH
  split_ifs with hQ
  · subst hQ
    refine ⟨4 * k * a - r * j * b, ?_⟩
    push_cast at ha hb ⊢
    linear_combination 4 * (k : ℤ) * ha - (r : ℤ) * j * hb
  · refine ⟨4 * k ^ 2 * a - r * j * (Q * k) * b, ?_⟩
    push_cast at ha hb ⊢
    linear_combination 4 * (k : ℤ) ^ 2 * ha - (r : ℤ) * j * ((Q : ℤ) * k) * hb

/-- the reduced denominator of a mode: `m ∣ r(i, j)·Q²·(i + jR)` for a unit `x` -/
theorem l10_rN_dvd {m Q x : ℕ} (hm : 0 < m) (hco : Nat.Coprime x m) (R i j : ℤ) :
    (m : ℤ) ∣ (rN (ZN m Q x) R i j : ℤ) * (Q : ℤ) ^ 2 * (i + j * R) := by
  have hZ0 : 0 < ZN m Q x := Z_pos hm
  have hZe : ZN m Q x * eN m Q x = m := Z_mul_e
  -- Z ∣ r (i + jR)
  have hZr : ((ZN m Q x : ℕ) : ℤ) ∣ (rN (ZN m Q x) R i j : ℤ) * (i + j * R) := by
    unfold rN
    have hg0 : 0 < Int.gcd ((ZN m Q x : ℕ) : ℤ) (i + j * R) :=
      Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hZ0.ne')
    have h1 : ((Int.gcd ((ZN m Q x : ℕ) : ℤ) (i + j * R) : ℕ) : ℤ) ∣ ((ZN m Q x : ℕ) : ℤ) := Int.gcd_dvd_left ..
    have h2 : ((Int.gcd ((ZN m Q x : ℕ) : ℤ) (i + j * R) : ℕ) : ℤ) ∣ i + j * R := Int.gcd_dvd_right ..
    generalize Int.gcd ((ZN m Q x : ℕ) : ℤ) (i + j * R) = g at hg0 h1 h2
    have h1' : g ∣ ZN m Q x := by exact_mod_cast h1
    obtain ⟨a, ha⟩ := h1'
    obtain ⟨b, hb⟩ := h2
    have e : ZN m Q x / g = a := by rw [ha, Nat.mul_div_cancel_left _ hg0]
    rw [e, hb]
    exact ⟨b, by rw [ha]; push_cast; ring⟩
  -- e ∣ Q² x³
  have he : (eN m Q x : ℤ) ∣ (Q : ℤ) ^ 2 * (x : ℤ) ^ 3 := by
    have : eN m Q x ∣ Q ^ 2 * x ^ 3 := Nat.gcd_dvd_right _ _
    exact_mod_cast this
  obtain ⟨c, hc⟩ := hZr
  obtain ⟨d, hd⟩ := he
  have h3 : (m : ℤ) ∣ (rN (ZN m Q x) R i j : ℤ) * (Q : ℤ) ^ 2 * (i + j * R) * (x : ℤ) ^ 3 := by
    refine ⟨c * d, ?_⟩
    have hm' : (m : ℤ) = (ZN m Q x : ℤ) * (eN m Q x : ℤ) := by exact_mod_cast hZe.symm
    rw [hm']
    linear_combination (Q : ℤ) ^ 2 * (x : ℤ) ^ 3 * hc + (ZN m Q x : ℤ) * c * hd
  have hcop : IsCoprime ((x : ℤ) ^ 3) (m : ℤ) :=
    (Int.isCoprime_iff_gcd_eq_one.mpr (by rw [Int.gcd_natCast_natCast]; exact hco)).pow_left
  exact hcop.symm.dvd_of_dvd_mul_right h3

/-- `|coef (1 − p) c i| = |coef p c i|` at `i ≠ 0` (the complement of the cell trapezoid) -/
theorem l10_coef_compl (p c : ℝ) {i : ℤ} (hi : i ≠ 0) : |coef (1 - p) c i| = |coef p c i| := by
  have hs : |Real.sin (π * (1 - p) * i)| = |Real.sin (π * p * i)| := by
    have e : π * (1 - p) * i = (i : ℝ) * π - π * p * i := by ring
    rw [e, Real.sin_sub, Real.sin_int_mul_pi, zero_mul, zero_sub, abs_neg, abs_mul]
    have hc : |Real.cos ((i : ℝ) * π)| = 1 := by
      have h := Real.sin_sq_add_cos_sq ((i : ℝ) * π)
      rw [Real.sin_int_mul_pi] at h
      have h2 : Real.cos ((i : ℝ) * π) ^ 2 = 1 := by linarith
      have h3 := sq_abs (Real.cos ((i : ℝ) * π))
      nlinarith [abs_nonneg (Real.cos ((i : ℝ) * π))]
    rw [hc, one_mul]
  unfold coef
  rw [if_neg hi, if_neg hi]
  simp only [abs_div, abs_mul, hs]

/-- `√m/(fm − 1)` decreases in `m` once `f·M > 1` -/
theorem l10_sqrtT_mono {M m f : ℝ} (hM : 0 < M) (hMm : M ≤ m) (hf : 1 < f * M) :
    Real.sqrt m / (f * m - 1) ≤ Real.sqrt M / (f * M - 1) := by
  have hf0 : 0 < f := by
    by_contra h; push_neg at h; nlinarith
  have hfm : 1 < f * m := lt_of_lt_of_le hf (mul_le_mul_of_nonneg_left hMm hf0.le)
  rw [div_le_div_iff₀ (by linarith) (by linarith)]
  set a := Real.sqrt M
  set b := Real.sqrt m
  have ha : 0 < a := Real.sqrt_pos.mpr hM
  have hab : a ≤ b := Real.sqrt_le_sqrt hMm
  have ha2 : a ^ 2 = M := Real.sq_sqrt hM.le
  have hb2 : b ^ 2 = m := Real.sq_sqrt (by linarith)
  rw [← ha2, ← hb2]
  have hfab : 1 ≤ f * a * b := by
    have : f * a * a ≤ f * a * b := mul_le_mul_of_nonneg_left hab (by positivity)
    nlinarith
  nlinarith [mul_le_mul_of_nonneg_left hfab (by linarith : (0 : ℝ) ≤ b - a)]

/-! ## The side conditions of round 6's step from `Prog62.OK` -/

theorem l10_sideOK (t : Prog62) (hok : t.OK) :
    l10_SideOK9 1 t.Q (8 * t.Q) ⟨t.w, t.h, 1 - t.p, t.c0, t.ρ / t.Q⟩ := by
  unfold Prog62.OK at hok
  obtain ⟨hQ1, hQ8, hh0, hhw, hc0, hcp, harc, hpc, hρ, hfM, hplat, hcost⟩ := hok
  have hh0' : (0 : ℝ) < t.h := by exact_mod_cast hh0
  have hc0' : (0 : ℝ) < t.c0 := by exact_mod_cast hc0
  have hpc' : (t.p : ℝ) + t.c0 < 1 := by exact_mod_cast hpc
  have hhw' : (t.h : ℝ) ≤ t.w := by exact_mod_cast hhw
  have hcp' : (t.c0 : ℝ) ≤ t.p := by exact_mod_cast hcp
  have hρ' : (0 : ℝ) < t.ρ := by exact_mod_cast hρ
  have hQ' : (1 : ℝ) ≤ t.Q := by exact_mod_cast hQ1
  have hQ8' : (t.Q : ℝ) ≤ 8 := by exact_mod_cast hQ8
  have hQ0 : (t.Q : ℝ) ≠ 0 := by positivity
  have hfm : 0 < (t.ρ : ℝ) / t.Q * 1000000000 - 1 := by linarith
  -- the cost at zero forces p < 4w
  have h0 := hcost 0 0 0 0 le_rfl le_rfl le_rfl le_rfl (F12S.R8.S.uU_nonneg _ _ hh0')
    (F12S.R8.S.u1U_nonneg _ _ hh0') (F12S.R8.S.uU_nonneg _ _ hc0') (F12S.R8.S.u1U_nonneg _ _ hc0')
  have h0' : √(1000000000 / (t.Q : ℝ)) * t.w * (1 - t.p) / ((t.ρ : ℝ) / t.Q * 1000000000 - 1) <
      t.w - t.p / 4 := by
    convert h0 using 1; ring
  have hnn : 0 ≤ √(1000000000 / (t.Q : ℝ)) * t.w * (1 - t.p) / ((t.ρ : ℝ) / t.Q * 1000000000 - 1) :=
    div_nonneg (mul_nonneg (mul_nonneg (Real.sqrt_nonneg _) (by linarith)) (by linarith)) hfm.le
  have hp4 : (t.p : ℝ) < 4 * t.w := by linarith
  have hw1 : (t.w : ℝ) < 1 / 10 := by linarith
  -- the plateau
  have hmax0 : 0 ≤ max 0 (1 - (1 / 10 - 2 * (t.ρ : ℝ) - 9 / 1000000000) * (8 * (t.Q : ℝ))) / (2 * t.Q) :=
    div_nonneg (le_max_left _ _) (by positivity)
  have hpl : max 0 (1 - (1 / 10 - 2 * (t.ρ : ℝ) - 9 / 1000000000) * (8 * (t.Q : ℝ))) / (2 * t.Q) +
      8 * (t.Q : ℝ) / (2 * 1000000000) + 8 * t.ρ + 2 / 1000000000 < t.p - t.c0 := hplat
  have hρ20 : (t.ρ : ℝ) < 1 / 20 := by
    have : 0 ≤ 8 * (t.Q : ℝ) / (2 * 1000000000) := by positivity
    linarith
  have hα : 0 < 1 / 10 - 2 * (t.ρ : ℝ) - 9 / 1000000000 := by
    by_contra hneg
    push_neg at hneg
    have h1 : 1 ≤ 1 - (1 / 10 - 2 * (t.ρ : ℝ) - 9 / 1000000000) * (8 * (t.Q : ℝ)) := by
      have : 0 ≤ -(1 / 10 - 2 * (t.ρ : ℝ) - 9 / 1000000000) * (8 * (t.Q : ℝ)) :=
        mul_nonneg (by linarith) (by positivity)
      linarith
    have h2 : 1 / (2 * (t.Q : ℝ)) ≤
        max 0 (1 - (1 / 10 - 2 * (t.ρ : ℝ) - 9 / 1000000000) * (8 * (t.Q : ℝ))) / (2 * t.Q) :=
      div_le_div_of_nonneg_right (h1.trans (le_max_right _ _)) (by positivity)
    have h3 : 1 / 16 ≤ 1 / (2 * (t.Q : ℝ)) := by
      rw [div_le_div_iff₀ (by norm_num) (by positivity)]; linarith
    have : 0 ≤ 8 * (t.Q : ℝ) / (2 * 1000000000) := by positivity
    linarith
  have eα : (2 : ℝ) * t.Q * (t.ρ / t.Q) = 2 * t.ρ := by
    calc (2 : ℝ) * t.Q * (t.ρ / t.Q) = 2 * t.ρ * (t.Q / t.Q) := by ring
      _ = 2 * t.ρ := by rw [div_self hQ0, mul_one]
  have e8 : (8 * (t.Q : ℝ)) * (t.ρ / t.Q) = 8 * t.ρ := by
    calc (8 * (t.Q : ℝ)) * (t.ρ / t.Q) = 8 * t.ρ * (t.Q / t.Q) := by ring
      _ = 8 * t.ρ := by rw [div_self hQ0, mul_one]
  have eQ : ((t.ρ : ℝ) / t.Q) * t.Q = t.ρ := by
    calc ((t.ρ : ℝ) / t.Q) * t.Q = t.ρ * (t.Q / t.Q) := by ring
      _ = t.ρ := by rw [div_self hQ0, mul_one]
  simp only [l10_SideOK9]
  refine ⟨?_, ?_, ?_, hh0, hhw, hc0, ?_, ?_, ?_, ?_, ?_⟩
  · have : (2 : ℝ) < (t.ρ : ℝ) / t.Q * 1000000000 := hfM
    exact_mod_cast this
  · rw [← Rat.cast_lt (K := ℝ)]; push_cast; linarith [eα, hα]
  · rw [← Rat.cast_lt (K := ℝ)]; push_cast; linarith
  · have : (t.c0 : ℝ) ≤ 1 - t.p := by linarith
    exact_mod_cast this
  · rw [← Rat.cast_lt (K := ℝ)]; push_cast; linarith
  · rw [← Rat.cast_lt (K := ℝ)]; push_cast; linarith
  · rw [← Rat.cast_lt (K := ℝ)]; push_cast; linarith [eQ, hρ20]
  · rw [← Rat.cast_lt (K := ℝ)]
    push_cast
    simp only [eα, e8]
    linarith

/-! ## One off-line mode -/

theorem l10_sqrt_four (a : ℝ) (ha : 0 ≤ a) : √(4 * a) = 2 * √a := by
  rw [Real.sqrt_mul (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

theorem l10_mode_bound {m Q x H : ℕ} {R : ℤ} (hm : 1000000000 ≤ m) (hco : Nat.Coprime x m) (hQ1 : 1 ≤ Q)
    (hQm : Q ∣ m) (hQH : Q ∣ H) (hH1 : 1 ≤ H) (hH8 : H ≤ 8) (hHR : (m : ℤ) ∣ (H : ℤ) * (4 * R - 1))
    {T : ℕ} {f : ℝ} (hfM : 1 < f * 1000000000) (hT : f * m - 1 ≤ T) (ij : ℤ × ℤ)
    (hoff : ij.2 + ((4 : ℕ) : ℤ) * ij.1 ≠ 0) :
    Lumen.Fejer.rho T (rN (ZN m Q x) R ij.1 ij.2) ≤
      (if Q = 1 then √8 else 8) / √1000000000 * (2 * √|(ij.1 : ℝ)| + √|(ij.2 : ℝ)|) +
        √(1000000000 / (Q : ℝ)) / (f * 1000000000 - 1) := by
  have hm0 : 0 < m := by omega
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hZ0 : 0 < ZN m Q x := Z_pos hm0
  have hr0 : 0 < rN (ZN m Q x) R ij.1 ij.2 := rN_pos hZ0 R _ _
  have hf0 : 0 < f := by
    by_contra h; push_neg at h; nlinarith
  have hfm : 1 < f * m := lt_of_lt_of_le hfM (mul_le_mul_of_nonneg_left hmR hf0.le)
  have hT0 : (0 : ℝ) < T := by linarith
  have hT0' : 0 < T := by exact_mod_cast hT0
  have hH0 : 0 < H := hH1
  refine (Lumen.Fejer.rho_le T _ hT0' hr0).trans (add_le_add ?_ ?_)
  · -- 1/√r
    set r := rN (ZN m Q x) R ij.1 ij.2 with hrdef
    have hoff' : 4 * ij.1 + ij.2 ≠ 0 := by
      intro h; apply hoff; push_cast; linarith
    have hd := l10_off_dvd (m := m) (r := r) (i := ij.1) (j := ij.2) hQH hHR (l10_rN_dvd hm0 hco R ij.1 ij.2)
    obtain ⟨X, hX1, hXle, hdX⟩ : ∃ X : ℕ, 1 ≤ X ∧ (X : ℝ) ≤ (if Q = 1 then 8 else 64) ∧
        (m : ℤ) ∣ (r : ℤ) * (X : ℤ) * (4 * ij.1 + ij.2) := by
      by_cases hQ : Q = 1
      · refine ⟨H, hH0, ?_, ?_⟩
        · rw [if_pos hQ]; exact_mod_cast hH8
        · rw [if_pos hQ] at hd; exact hd
      · refine ⟨H ^ 2, pow_pos hH0 2, ?_, ?_⟩
        · rw [if_neg hQ]; push_cast
          have : (H : ℝ) ≤ 8 := by exact_mod_cast hH8
          nlinarith
        · rw [if_neg hQ] at hd; push_cast; exact hd
    -- m ≤ r·X·|4i + j|
    have hle : m ≤ r * X * (4 * ij.1 + ij.2).natAbs := by
      have h1 : m ∣ ((r : ℤ) * (X : ℤ) * (4 * ij.1 + ij.2)).natAbs := Int.natCast_dvd.mp hdX
      rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_natCast, Int.natAbs_natCast] at h1
      exact Nat.le_of_dvd (Nat.mul_pos (Nat.mul_pos hr0 hX1) (Int.natAbs_pos.mpr hoff')) h1
    have hleR : (m : ℝ) ≤ r * X * |(4 * (ij.1 : ℝ) + ij.2)| := by
      have := (Nat.cast_le (α := ℝ)).mpr hle
      push_cast at this
      rw [Nat.cast_natAbs] at this
      push_cast at this
      exact this
    set a : ℝ := |(4 * (ij.1 : ℝ) + ij.2)| with hadef
    have ha0 : 0 ≤ a := abs_nonneg _
    have hrR : (0 : ℝ) < r := by exact_mod_cast hr0
    have hXR : (0 : ℝ) < X := by exact_mod_cast hX1
    set Xm : ℝ := if Q = 1 then 8 else 64 with hXm
    have hXm0 : 0 < Xm := by rw [hXm]; split_ifs <;> norm_num
    have h1r : 1 / (r : ℝ) ≤ Xm * a / 1000000000 := by
      rw [div_le_div_iff₀ hrR (by norm_num), one_mul]
      have : (1000000000 : ℝ) ≤ r * X * a := hmR.trans hleR
      have h2 : (r : ℝ) * X * a ≤ r * Xm * a :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hXle hrR.le) ha0
      nlinarith
    have hsa : √a ≤ 2 * √|(ij.1 : ℝ)| + √|(ij.2 : ℝ)| := by
      have h4 : a ≤ 4 * |(ij.1 : ℝ)| + |(ij.2 : ℝ)| := by
        rw [hadef]
        calc |4 * (ij.1 : ℝ) + ij.2| ≤ |4 * (ij.1 : ℝ)| + |(ij.2 : ℝ)| := abs_add_le _ _
          _ = 4 * |(ij.1 : ℝ)| + |(ij.2 : ℝ)| := by rw [abs_mul]; norm_num
      calc √a ≤ √(4 * |(ij.1 : ℝ)| + |(ij.2 : ℝ)|) := Real.sqrt_le_sqrt h4
        _ ≤ √(4 * |(ij.1 : ℝ)|) + √|(ij.2 : ℝ)| := sqrt_add_le' (by positivity) (abs_nonneg _)
        _ = 2 * √|(ij.1 : ℝ)| + √|(ij.2 : ℝ)| := by rw [l10_sqrt_four _ (abs_nonneg _)]
    have hB : √Xm = (if Q = 1 then √8 else 8) := by
      rw [hXm]; split_ifs
      · rfl
      · rw [show (64 : ℝ) = 8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    calc 1 / √(r : ℝ) = √(1 / (r : ℝ)) := by rw [Real.sqrt_div' 1 hrR.le, Real.sqrt_one]
      _ ≤ √(Xm * a / 1000000000) := Real.sqrt_le_sqrt h1r
      _ = √Xm * √a / √1000000000 := by rw [Real.sqrt_div' _ (by norm_num), Real.sqrt_mul hXm0.le]
      _ ≤ √Xm * (2 * √|(ij.1 : ℝ)| + √|(ij.2 : ℝ)|) / √1000000000 := by
          apply div_le_div_of_nonneg_right _ (Real.sqrt_nonneg _)
          exact mul_le_mul_of_nonneg_left hsa (Real.sqrt_nonneg _)
      _ = _ := by rw [hB]; ring
  · -- √r/T
    have hQe : Q ≤ eN m Q x := Nat.le_of_dvd (Nat.gcd_pos_of_pos_left _ hm0)
      (Nat.dvd_gcd hQm (Dvd.intro (Q * x ^ 3) (by ring)))
    have hZe : ZN m Q x * eN m Q x = m := Z_mul_e
    have hQR : (1 : ℝ) ≤ Q := by exact_mod_cast hQ1
    have hZm : (rN (ZN m Q x) R ij.1 ij.2 : ℝ) ≤ m / Q := by
      rw [le_div_iff₀ (by linarith)]
      have h1 : rN (ZN m Q x) R ij.1 ij.2 * Q ≤ ZN m Q x * eN m Q x :=
        Nat.mul_le_mul (rN_le R ij.1 ij.2) hQe
      rw [hZe] at h1
      exact_mod_cast h1
    have hmono := l10_sqrtT_mono (M := 1000000000) (m := m) (f := f) (by norm_num) hmR hfM
    calc √(rN (ZN m Q x) R ij.1 ij.2 : ℝ) / T ≤ √((m : ℝ) / Q) / (f * m - 1) := by
          apply div_le_div₀ (Real.sqrt_nonneg _) (Real.sqrt_le_sqrt hZm) (by linarith) hT
      _ = (√(m : ℝ) / (f * m - 1)) / √(Q : ℝ) := by rw [Real.sqrt_div' _ (by linarith)]; ring
      _ ≤ (√1000000000 / (f * 1000000000 - 1)) / √(Q : ℝ) :=
          div_le_div_of_nonneg_right hmono (Real.sqrt_nonneg _)
      _ = _ := by rw [Real.sqrt_div' _ (by linarith)]; ring

/-! ## D3 -/

set_option maxHeartbeats 1000000 in
/-- D3 `two_shift` (TL §4, `Z = ±2`, `H ≤ 8`): with the eight progression tests, no long end -/
theorem two_shift {progs : List Prog62} (hok : ∀ t ∈ progs, t.OK) (hall : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs, t.Q = Q)
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m) {Z : ℤ}
    (hZ : Z = 2 ∨ Z = -2) (hH : HZ m x Z ≤ 8) : ¬ Long (m + 1) x := by
  intro hL
  have hm0 : 0 < m := by omega
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  obtain ⟨Q, A, hQ1, hQ8, hQm, hQH, hrel0, hQA⟩ := l10_arith hm0 hH
  obtain ⟨t, ht, rfl⟩ := hall Q hQ1 hQ8
  have htok := hok t ht
  have hS := l10_sideOK t htok
  have hH1 : 1 ≤ HZ m x Z := by
    unfold HZ
    apply Nat.div_pos _ (Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hm0.ne'))
    have h : ((Int.gcd (m : ℤ) ((x : ℤ) - Z) : ℕ) : ℤ) ∣ (m : ℤ) := Int.gcd_dvd_left ..
    exact Nat.le_of_dvd hm0 (by exact_mod_cast h)
  have hg1 : gN m x = 1 := by
    unfold gN; exact (Nat.Coprime.pow_left 2 hco).symm
  obtain ⟨R, hR⟩ : ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] := by
    have h : IsCoprime ((x : ℤ) ^ 2) (m : ℤ) :=
      (Int.isCoprime_iff_gcd_eq_one.mpr (by rw [Int.gcd_natCast_natCast]; exact hco)).pow_left
    obtain ⟨a, b, hab⟩ := h
    exact ⟨a, Int.modEq_iff_dvd.mpr ⟨b, by linear_combination (-1 : ℤ) * hab⟩⟩
  have hHR := l10_HR hm0 hZ hR
  have hu0 : (t.Q : ℤ) * Z ^ 3 ≠ 0 := by
    apply mul_ne_zero (by exact_mod_cast (show t.Q ≠ 0 by omega))
    rcases hZ with rfl | rfl <;> norm_num
  have hun : ((t.Q : ℤ) * Z ^ 3).natAbs = 8 * t.Q := by
    rcases hZ with rfl | rfl
    · rw [show (t.Q : ℤ) * 2 ^ 3 = ((8 * t.Q : ℕ) : ℤ) by push_cast; ring, Int.natAbs_natCast]
    · rw [show (t.Q : ℤ) * (-2) ^ 3 = -((8 * t.Q : ℕ) : ℤ) by push_cast; ring, Int.natAbs_neg,
        Int.natAbs_natCast]
  have hrel : (t.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + (t.Q : ℤ) * Z ^ 3) := by
    rw [hg1]; push_cast; linear_combination hrel0
  obtain ⟨P, hP⟩ : ∃ P : Par, P = ⟨t.w, t.h, 1 - t.p, t.c0, t.ρ / t.Q⟩ := ⟨_, rfl⟩
  have hS' : l10_SideOK9 (gN m x) t.Q ((t.Q : ℤ) * Z ^ 3).natAbs P := by rw [hg1, hun, hP]; exact hS
  obtain ⟨V, Y, hF, hbd⟩ := l10_master_gen9 P hm hx1 hxm hL hQ1 hrel hQA hu0 hS' R
    (by rw [hg1]; push_cast; exact hR)
  -- the parameters as reals
  have ePw : (P.w : ℝ) = t.w := by rw [hP]
  have ePh : (P.h : ℝ) = t.h := by rw [hP]
  have ePp : (P.p : ℝ) = 1 - t.p := by rw [hP]; push_cast; ring
  have ePc : (P.c : ℝ) = t.c0 := by rw [hP]
  have ePf : (P.f : ℝ) = t.ρ / t.Q := by rw [hP]; push_cast; ring
  have hS2 := hS'
  simp only [l10_SideOK9] at hS2
  obtain ⟨s1, _, _, s4, s5, s6, s7, s8, s9, _, _⟩ := hS2
  have hh : (0 : ℝ) < P.h := by exact_mod_cast s4
  have hhw : (P.h : ℝ) ≤ P.w := by exact_mod_cast s5
  have hc : (0 : ℝ) < P.c := by exact_mod_cast s6
  have hcp : (P.c : ℝ) ≤ P.p := by exact_mod_cast s7
  have h8 : (P.w : ℝ) + P.h < 1 := by exact_mod_cast s8
  have h9 : (P.p : ℝ) + P.c < 1 := by exact_mod_cast s9
  have hfM : (2 : ℝ) < (P.f : ℝ) * 1000000000 := by exact_mod_cast s1
  have hw0 : (0 : ℝ) ≤ P.w := by linarith
  have hp0 : (0 : ℝ) ≤ P.p := by linarith
  -- the OK fields
  have htok' := htok
  unfold Prog62.OK at htok'
  obtain ⟨_, _, _, _, _, _, harc, _, _, _, _, hcost⟩ := htok'
  have hharc : (t.w : ℝ) + t.h < 1 / 10 - 5 / 1000000000 := harc
  -- T and the tent weights
  set T := Nat.floor ((P.f : ℝ) * m) with hTdef
  have hf0 : (0 : ℝ) < P.f := by
    by_contra h; push_neg at h; nlinarith
  have hTge : (P.f : ℝ) * m - 1 ≤ T := by
    have := Nat.lt_floor_add_one ((P.f : ℝ) * m); rw [← hTdef] at this; linarith
  have hT0 : 0 < T := by
    have : (1 : ℝ) < T := by nlinarith
    exact_mod_cast (show (0 : ℝ) < T by linarith)
  set φ : ℤ → ℝ := fun v => ((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 with hφ
  set F : ℤ × ℤ → ℂ := fun ij => ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
    ((φ v : ℝ) : ℂ) * (((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) *
      WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v)) with hFdef
  have hFs : HasSum F 0 := hF
  have hFb : ∀ ij, ‖F ij‖ ≤ wt P ij * Lumen.Fejer.rho T (rN (ZN m t.Q x) R ij.1 ij.2) := hbd
  have hφsum : ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v = 1 := by
    have h := tent_one hT0
    unfold Lumen.Fejer.tent at h
    simp only [mul_one, zero_add, ← Complex.ofReal_sum] at h
    exact Complex.ofReal_eq_one.mp h
  have hφ0 : ∀ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), 0 ≤ φ v := by
    intro v hv
    rw [mem_Icc] at hv
    simp only [hφ]
    apply div_nonneg _ (by positivity)
    have : |(v : ℝ)| ≤ T := by
      rw [← Int.cast_abs]
      have : |v| ≤ (T : ℤ) := abs_le.mpr ⟨by omega, by omega⟩
      exact_mod_cast this
    linarith
  -- the off-line bound
  set cB : ℝ := (if t.Q = 1 then √8 else 8) / √1000000000 with hcB
  set cS : ℝ := √(1000000000 / (t.Q : ℝ)) / ((P.f : ℝ) * 1000000000 - 1) with hcS
  have hcB0 : 0 ≤ cB := by rw [hcB]; split_ifs <;> positivity
  have hcS0 : 0 ≤ cS := by rw [hcS]; apply div_nonneg (Real.sqrt_nonneg _); linarith
  set Kb : ℤ × ℤ → ℝ := fun ij => wt P ij * (cB * (2 * √|(ij.1 : ℝ)| + √|(ij.2 : ℝ)|) + cS) with hKb
  have hwt0 := wt_nonneg P
  have hKb0 : ∀ ij, 0 ≤ Kb ij := fun ij => mul_nonneg (hwt0 ij) (by positivity)
  have hoffb : ∀ ij : ℤ × ℤ, ij.2 + ((4 : ℕ) : ℤ) * ij.1 ≠ 0 →
      wt P ij * Lumen.Fejer.rho T (rN (ZN m t.Q x) R ij.1 ij.2) ≤ Kb ij := by
    intro ij hij
    apply mul_le_mul_of_nonneg_left _ (hwt0 ij)
    exact l10_mode_bound hm hco hQ1 hQm hQH hH1 hH hHR (by linarith) hTge ij hij
  set Boff : ℤ × ℤ → ℝ := fun ij => if ij.2 + ((4 : ℕ) : ℤ) * ij.1 = 0 then 0 else
    wt P ij * Lumen.Fejer.rho T (rN (ZN m t.Q x) R ij.1 ij.2) with hBoff
  have hBoff0 : ∀ ij, 0 ≤ Boff ij := fun ij => by
    simp only [hBoff]; split_ifs <;> [exact le_refl 0; exact mul_nonneg (hwt0 ij) (rho_nonneg _ _)]
  have hBK : ∀ ij, Boff ij ≤ Kb ij := fun ij => by
    simp only [hBoff]; split_ifs with hl
    · exact hKb0 ij
    · exact hoffb ij hl
  -- summability and the sum of Kb
  have sy := coef_summable (w := (P.p : ℝ)) hc
  have sx := coef_summable (w := (P.w : ℝ)) hh
  have sy1 : Summable (fun i : ℤ => |coef P.p P.c i| * √|(i : ℝ)|) :=
    (sqrt_coef_summable (w := (P.p : ℝ)) hc).congr (fun i => mul_comm _ _)
  have sx1 : Summable (fun j : ℤ => |coef P.w P.h j| * √|(j : ℝ)|) :=
    (sqrt_coef_summable (w := (P.w : ℝ)) hh).congr (fun j => mul_comm _ _)
  have sI : Summable (fun ij : ℤ × ℤ => wt P ij * √|(ij.1 : ℝ)|) :=
    (summable_prod_gen _ _ sy1 sx (fun i => by positivity) (fun j => by positivity)).congr
      (fun ij => by simp only [wt]; ring)
  have sJ : Summable (fun ij : ℤ × ℤ => wt P ij * √|(ij.2 : ℝ)|) :=
    (summable_prod_gen _ _ sy sx1 (fun i => by positivity) (fun j => by positivity)).congr
      (fun ij => by simp only [wt]; ring)
  have sW : Summable (wt P) := wt_summable P hh hc
  set SI := ∑' ij : ℤ × ℤ, wt P ij * √|(ij.1 : ℝ)| with hSI
  set SJ := ∑' ij : ℤ × ℤ, wt P ij * √|(ij.2 : ℝ)| with hSJ
  set SW := ∑' ij : ℤ × ℤ, wt P ij with hSW
  have hKsum : HasSum Kb (2 * cB * SI + cB * SJ + cS * SW) := by
    have h := ((sI.hasSum.mul_left (2 * cB)).add (sJ.hasSum.mul_left cB)).add (sW.hasSum.mul_left cS)
    convert h using 1
    funext ij; simp only [hKb]; ring
  have sKb : Summable Kb := hKsum.summable
  have sBoff : Summable Boff := Summable.of_nonneg_of_le hBoff0 hBK sKb
  -- the line, as in round 6's `fixed_line'` with `N = 4`
  set Iv : ℤ → ℝ := fun v => ∫ u in (0 : ℝ)..1, trap P.w P.h (V v + u) * trap P.p P.c (Y v + (4 : ℕ) * u)
    with hIv
  have hline := avg_hasSum (Icc (1 - (T : ℤ)) ((T : ℤ) - 1)) (fun v => ((φ v : ℝ) : ℂ))
    (fun v (ij : ℤ × ℤ) => if ij.2 + ((4 : ℕ) : ℤ) * ij.1 = 0 then
        ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v) else 0)
    (fun v => ((Iv v : ℝ) : ℂ))
    (fun v _ => line_hasSum hh hhw h8 hc hcp h9 4 (V v) (Y v))
  have hG := hline.sub hFs
  rw [sub_zero] at hG
  have hGle : ∀ ij : ℤ × ℤ, ‖(fun ij : ℤ × ℤ => ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) *
      (if ij.2 + ((4 : ℕ) : ℤ) * ij.1 = 0 then
        ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v) else 0))
        ij - F ij‖ ≤ Boff ij := by
    intro ij
    simp only
    by_cases hl : ij.2 + ((4 : ℕ) : ℤ) * ij.1 = 0
    · have e1 : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) *
          (if ij.2 + ((4 : ℕ) : ℤ) * ij.1 = 0 then
            ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v)
            else 0)) = F ij := by
        simp only [hFdef]
        apply sum_congr rfl; intro v _; rw [if_pos hl]
      rw [e1, sub_self, norm_zero]
      exact hBoff0 ij
    · have e1 : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) *
          (if ij.2 + ((4 : ℕ) : ℤ) * ij.1 = 0 then
            ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v)
            else 0)) = 0 := by
        apply sum_eq_zero; intro v _; rw [if_neg hl, mul_zero]
      rw [e1, zero_sub, norm_neg]
      have hB' : Boff ij = wt P ij * Lumen.Fejer.rho T (rN (ZN m t.Q x) R ij.1 ij.2) := by
        simp only [hBoff, if_neg hl]
      rw [hB']
      exact hFb ij
  have hre := re_le_of_hasSum hG sBoff hGle
  have hsumre : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) * ((Iv v : ℝ) : ℂ)).re =
      ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v * Iv v := by
    rw [← Complex.ofReal_re (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v * Iv v)]
    congr 1; push_cast; rfl
  rw [hsumre] at hre
  have hlow : (P.w : ℝ) - (1 - P.p) * (Nat.ceil (((4 : ℕ) : ℝ) * (P.w + P.h)) : ℝ) / (4 : ℕ) ≤
      ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v * Iv v := by
    calc _ = ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v *
          ((P.w : ℝ) - (1 - P.p) * (Nat.ceil (((4 : ℕ) : ℝ) * (P.w + P.h)) : ℝ) / (4 : ℕ)) := by
            rw [← sum_mul, hφsum, one_mul]
      _ ≤ _ := by
          apply sum_le_sum
          intro v hv
          exact mul_le_mul_of_nonneg_left (proj_lower hh hhw h8 hc hcp h9 (by norm_num) (V v) (Y v)) (hφ0 v hv)
  have hceil : Nat.ceil (((4 : ℕ) : ℝ) * (P.w + P.h)) = 1 := by
    rw [Nat.ceil_eq_iff (by norm_num)]
    rw [ePw, ePh]
    have : (0 : ℝ) < t.h := by rw [← ePh]; exact hh
    constructor
    · push_cast; nlinarith
    · push_cast; linarith
  rw [hceil] at hlow
  have hBsum : ∑' ij, Boff ij ≤ ∑' ij, Kb ij := sBoff.tsum_le_tsum hBK sKb
  rw [hKsum.tsum_eq] at hBsum
  -- the three sums as products
  have eSI : SI = (∑' i : ℤ, |coef P.p P.c i| * √|(i : ℝ)|) * ∑' j : ℤ, |coef P.w P.h j| :=
    tsum_wt_left P hh hc (fun i => √|(i : ℝ)|) (fun i => Real.sqrt_nonneg _) sy1
  have eSJ : SJ = (∑' i : ℤ, |coef P.p P.c i|) * ∑' j : ℤ, |coef P.w P.h j| * √|(j : ℝ)| :=
    tsum_wt_right P hh hc (fun j => √|(j : ℝ)|) (fun j => Real.sqrt_nonneg _) sx1
  have eSW : SW = (∑' i : ℤ, |coef P.p P.c i|) * ∑' j : ℤ, |coef P.w P.h j| := by
    have h := tsum_wt_right P hh hc (fun _ => (1 : ℝ)) (fun _ => zero_le_one) (sx.congr (fun j => (mul_one _).symm))
    simp only [mul_one] at h
    exact h
  -- the four series of the test
  set uS : ℝ := ∑' j : ℤ, (if j = 0 then 0 else |coef t.w t.h j|) with huS
  set DS : ℝ := ∑' j : ℤ, (if j = 0 then 0 else √|(j : ℝ)| * |coef t.w t.h j|) with hDS
  set vS : ℝ := ∑' i : ℤ, (if i = 0 then 0 else |coef t.p t.c0 i|) with hvS
  set KS : ℝ := ∑' i : ℤ, (if i = 0 then 0 else √|(i : ℝ)| * |coef t.p t.c0 i|) with hKS
  have ex : ∑' j : ℤ, |coef P.w P.h j| = t.w + uS := by
    rw [tsum_split_y hh hw0, ePw, ePh]
  have ex1 : ∑' j : ℤ, |coef P.w P.h j| * √|(j : ℝ)| = DS := by
    rw [hDS, ePw, ePh]
    apply tsum_congr; intro j
    split_ifs with hj
    · rw [hj]; simp
    · ring
  have ey : ∑' i : ℤ, |coef P.p P.c i| = (1 - t.p) + vS := by
    have e : (∑' i : ℤ, if i = 0 then 0 else |coef (P.p : ℝ) P.c i|) = vS := by
      rw [hvS, ePp, ePc]
      apply tsum_congr; intro i
      split_ifs with hi
      · rfl
      · exact l10_coef_compl _ _ hi
    rw [tsum_split_y hc hp0, e, ePp]
  have ey1 : ∑' i : ℤ, |coef P.p P.c i| * √|(i : ℝ)| = KS := by
    rw [hKS, ePp, ePc]
    apply tsum_congr; intro i
    split_ifs with hi
    · rw [hi]; simp
    · rw [l10_coef_compl _ _ hi]; ring
  have hth : (0 : ℝ) < t.h := by rw [← ePh]; exact hh
  have htc : (0 : ℝ) < t.c0 := by rw [← ePc]; exact hc
  have huS0 : 0 ≤ uS := tsum_nonneg (fun j => by split_ifs <;> positivity)
  have hDS0 : 0 ≤ DS := tsum_nonneg (fun j => by split_ifs <;> positivity)
  have hvS0 : 0 ≤ vS := tsum_nonneg (fun j => by split_ifs <;> positivity)
  have hKS0 : 0 ≤ KS := tsum_nonneg (fun j => by split_ifs <;> positivity)
  have hcst := hcost uS DS vS KS huS0 hDS0 hvS0 hKS0 (F12S.R8.S.u_le_uU hth) (F12S.R8.S.u1_le_u1U hth)
    (F12S.R8.S.u_le_uU htc) (F12S.R8.S.u1_le_u1U htc)
  -- assemble
  rw [eSI, eSJ, eSW, ex, ex1, ey, ey1] at hBsum
  rw [ePw, ePp] at hlow
  have hfin : 2 * cB * (KS * (t.w + uS)) + cB * ((1 - t.p + vS) * DS) + cS * ((1 - t.p + vS) * (t.w + uS)) =
      (if t.Q = 1 then √8 else 8) * (DS * (1 - t.p + vS) + 2 * (t.w + uS) * KS) / √1000000000 +
        √(1000000000 / (t.Q : ℝ)) * (t.w + uS) * (1 - t.p + vS) / ((t.ρ : ℝ) / t.Q * 1000000000 - 1) := by
    rw [hcB, hcS, ePf]; ring
  have hpp : (1 - (1 - (t.p : ℝ))) * ((1 : ℕ) : ℝ) / ((4 : ℕ) : ℝ) = t.p / 4 := by push_cast; ring
  rw [hpp] at hlow
  linarith [hlow, hre, hBsum, hfin, hcst]

end F12S.R9
