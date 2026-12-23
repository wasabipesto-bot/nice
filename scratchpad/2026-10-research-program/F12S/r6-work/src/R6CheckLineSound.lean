import R6CheckLine
import R6EncSound
import R6LedgerDefs

/-!
# Round 6, leg 14 (lines): soundness of `checkLine` (`R6CheckLineSound`)

`line_ok_of_check sq e hs h : (decode e).OK` from `checkLine sq e = true` and `SideOK` of the decoded parameters
(the latter by `norm_num` per retest; it is a statement about rationals only).
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option maxRecDepth 100000

namespace F12S.R6.L4

open Real Finset F12S F12S.R6 F12S.R6.Enc

/-- the retest that an encoded line stands for -/
def decode (e : Line69) : Line4 where
  g := e.g
  d := e.d
  Q := e.Q
  t := e.t
  N := e.N
  r := e.r
  P := ⟨(e.wn : ℚ) / e.wd, (e.hn : ℚ) / e.hd, (e.pn : ℚ) / e.pd, (e.cn : ℚ) / e.cd, (e.fn : ℚ) / e.fd⟩
  S := (e.S : ℚ) / ((D : ℕ) : ℚ)
  b₀ := (e.b0 : ℚ) / ((D : ℕ) : ℚ)

theorem forceN_eq {α : Type} (n : ℕ) (k : ℕ → α) : forceN n k = k n := by cases n <;> rfl

theorem lenL_eq {α : Type} (l : List α) : lenL l = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [lenL, ih, eA]

theorem eHiL_eq (g d Q t : ℕ) : eHiL g d Q t = eHi g d Q t := by
  simp only [eHiL, eHi, BN, eM, sq]

theorem eLoL_eq (d Q t : ℕ) : eLoL d Q t = eLo d Q t := rfl

theorem Dr_pos : (0 : ℝ) < ((D : ℕ) : ℝ) := D_pos

/-- `1/π² ≤ pi2` -/
theorem inv_pi_sq_le : 1 / π ^ 2 ≤ ((pi2 : ℚ) : ℝ) := by
  have hp := pi_lo
  have hpd : (0 : ℝ) < (piDen : ℕ) := by norm_num [piDen]
  have hpl : (0 : ℝ) < (piLoN : ℕ) := by norm_num [piLoN]
  have e : ((pi2 : ℚ) : ℝ) = 1 / (((piLoN : ℕ) : ℝ) / (piDen : ℕ)) ^ 2 := by
    simp only [pi2, eM]; push_cast; field_simp
  rw [e]
  apply one_div_le_one_div_of_le (by positivity)
  have h0 : 0 ≤ ((piLoN : ℕ) : ℝ) / (piDen : ℕ) := by positivity
  nlinarith

theorem pi2_nonneg : (0 : ℝ) ≤ ((pi2 : ℚ) : ℝ) := le_trans (by positivity) inv_pi_sq_le

/-- the coefficient bound on the decoded parameters -/
theorem coef_le (wn wd hn hd : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd) {n : ℤ} (hn0 : n ≠ 0) :
    |coef (((wn : ℚ) / wd : ℚ) : ℝ) (((hn : ℚ) / hd : ℚ) : ℝ) n| ≤
      ((coefU wn wd hn hd n.natAbs : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 := by
  have := coef_abs_le_coefU wn wd hn hd n hwd hhn hhd hn0
  push_cast; exact this

/-- the plain sum -/
theorem sum_le_sumS (wn wd hn hd : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd) (n : ℕ) :
    ∑ j ∈ Icc (1 : ℕ) n, |coef (((wn : ℚ) / wd : ℚ) : ℝ) (((hn : ℚ) / hd : ℚ) : ℝ) (j : ℤ)| ≤
      ((sumS (coefU wn wd hn hd) n : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 := by
  rw [sumS_eq]; push_cast; rw [Finset.sum_div]
  apply Finset.sum_le_sum; intro j hj
  have hj1 : 1 ≤ j := (Finset.mem_Icc.mp hj).1
  have := coef_le wn wd hn hd hwd hhn hhd (n := (j : ℤ)) (by exact_mod_cast (by omega : j ≠ 0))
  simpa using this

/-- the axis sums with a square-root certificate -/
theorem axS_sound (wn wd hn hd c sD : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd)
    {κ s2 : ℝ} (hκ0 : 0 ≤ κ) (hκ : Real.sqrt κ ≤ (c : ℝ) / ((D : ℕ) : ℝ))
    (hs : (sD : ℝ) = 2 * ((D : ℕ) : ℝ) ^ 2 * s2) :
    ∀ (l : List ℕ) (j : ℕ), 1 ≤ j → sqCert j l = true →
      ∑ x ∈ Ico j (j + l.length), |coef (((wn : ℚ) / wd : ℚ) : ℝ) (((hn : ℚ) / hd : ℚ) : ℝ) (x : ℤ)| *
          max 0 (Real.sqrt (κ * x) - s2) ≤
        ((axS wn wd hn hd c sD j l : ℕ) : ℝ) / (2 * ((D : ℕ) : ℝ) ^ 4) := by
  have dpos := Dr_pos
  intro l
  induction l with
  | nil => intro j _ _; simp [axS]
  | cons a l ih =>
    intro j hj hc
    simp only [sqCert, Bool.and_eq_true, Nat.ble_eq, eM] at hc
    obtain ⟨hca, hcl⟩ := hc
    have hrest := ih (j + 1) (by omega) (by simpa [eA] using hcl)
    rw [List.length_cons, show j + (l.length + 1) = j + 1 + l.length by ring,
      Finset.sum_eq_sum_Ico_succ_bot (by omega)]
    have hax : axS wn wd hn hd c sD j (a :: l) =
        coefU wn wd hn hd j * (2 * a * c - sD) + axS wn wd hn hd c sD (j + 1) l := by
      simp only [axS, eA, eM, eS]
    rw [hax, Nat.cast_add, add_div]
    refine add_le_add ?_ hrest
    -- the first term
    have hco := coef_le wn wd hn hd hwd hhn hhd (n := (j : ℤ)) (by exact_mod_cast (by omega : j ≠ 0))
    simp only [Int.natAbs_natCast] at hco
    have hsqj : Real.sqrt (j : ℝ) ≤ (a : ℝ) / ((D : ℕ) : ℝ) := by
      rw [show (a : ℝ) / ((D : ℕ) : ℝ) = Real.sqrt (((a : ℝ) / ((D : ℕ) : ℝ)) ^ 2) by
        rw [Real.sqrt_sq (by positivity)]]
      apply Real.sqrt_le_sqrt
      rw [div_pow, le_div_iff₀ (by positivity)]
      have h' : (j : ℝ) * (((D : ℕ) : ℝ) * ((D : ℕ) : ℝ)) ≤ (a : ℝ) * a := by exact_mod_cast hca
      linarith
    have hroot : Real.sqrt (κ * j) ≤ (c : ℝ) / ((D : ℕ) : ℝ) * ((a : ℝ) / ((D : ℕ) : ℝ)) := by
      rw [Real.sqrt_mul hκ0]
      exact mul_le_mul hκ hsqj (Real.sqrt_nonneg _) (by positivity)
    have hsub := sub_le_cast_tsub (2 * a * c) sD
    have hm : max 0 (Real.sqrt (κ * j) - s2) ≤ (((2 * a * c - sD : ℕ) : ℕ) : ℝ) / (2 * ((D : ℕ) : ℝ) ^ 2) := by
      apply max_le (by positivity)
      rw [le_div_iff₀ (by positivity)]
      have e1 : ((c : ℝ) / ((D : ℕ) : ℝ) * ((a : ℝ) / ((D : ℕ) : ℝ))) * (2 * ((D : ℕ) : ℝ) ^ 2) =
          ((2 * a * c : ℕ) : ℝ) := by push_cast; field_simp; try ring
      have e2 : s2 * (2 * ((D : ℕ) : ℝ) ^ 2) = (sD : ℝ) := by rw [hs]; ring
      nlinarith
    calc |coef (((wn : ℚ) / wd : ℚ) : ℝ) (((hn : ℚ) / hd : ℚ) : ℝ) (j : ℤ)| * max 0 (Real.sqrt (κ * j) - s2)
        ≤ ((coefU wn wd hn hd j : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 *
            ((((2 * a * c - sD : ℕ) : ℕ) : ℝ) / (2 * ((D : ℕ) : ℝ) ^ 2)) :=
          mul_le_mul hco hm (le_max_left _ _) (by positivity)
      _ = _ := by push_cast; field_simp; try ring

/-- the projection sum with the `gcd` certificates -/
theorem l1S_sound (wn wd hn hd pn pd cn cd N r : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd)
    (hpd : 0 < pd) (hcn : 0 < cn) (hcd : 0 < cd) (hN : 0 < N) (hr : 0 < r) :
    ∀ (l : List ℕ) (k : ℕ), 1 ≤ k → gkCert r k l = true →
      ∑ x ∈ Ico k (k + l.length), |coef (((wn : ℚ) / wd : ℚ) : ℝ) (((hn : ℚ) / hd : ℚ) : ℝ) ((x : ℤ) * N)| *
          |coef (((pn : ℚ) / pd : ℚ) : ℝ) (((cn : ℚ) / cd : ℚ) : ℝ) (x : ℤ)| *
          Real.sqrt ((Nat.gcd x r : ℝ) / (r : ℝ)) ≤
        ((l1S wn wd hn hd pn pd cn cd N k l : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 5 := by
  have dpos := Dr_pos
  have hr' : (0 : ℝ) < r := by exact_mod_cast hr
  intro l
  induction l with
  | nil => intro k _ _; simp [l1S]
  | cons a l ih =>
    intro k hk hc
    simp only [gkCert, Bool.and_eq_true, Nat.ble_eq, eM] at hc
    obtain ⟨hca, hcl⟩ := hc
    have hrest := ih (k + 1) (by omega) (by simpa [eA] using hcl)
    rw [List.length_cons, show k + (l.length + 1) = k + 1 + l.length by ring,
      Finset.sum_eq_sum_Ico_succ_bot (by omega)]
    have hl1 : l1S wn wd hn hd pn pd cn cd N k (a :: l) =
        coefU wn wd hn hd (k * N) * coefU pn pd cn cd k * a + l1S wn wd hn hd pn pd cn cd N (k + 1) l := by
      simp only [l1S, eA, eM]
    rw [hl1, Nat.cast_add, add_div]
    refine add_le_add ?_ hrest
    have hx := coef_le wn wd hn hd hwd hhn hhd (n := (k : ℤ) * N)
      (mul_ne_zero (by exact_mod_cast (by omega : k ≠ 0)) (by exact_mod_cast hN.ne'))
    have hy := coef_le pn pd cn cd hpd hcn hcd (n := (k : ℤ)) (by exact_mod_cast (by omega : k ≠ 0))
    rw [show ((k : ℤ) * N).natAbs = k * N by rw [Int.natAbs_mul]; simp] at hx
    simp only [Int.natAbs_natCast] at hy
    have hg : Real.sqrt ((Nat.gcd k r : ℝ) / (r : ℝ)) ≤ (a : ℝ) / ((D : ℕ) : ℝ) := by
      rw [show (a : ℝ) / ((D : ℕ) : ℝ) = Real.sqrt (((a : ℝ) / ((D : ℕ) : ℝ)) ^ 2) by
        rw [Real.sqrt_sq (by positivity)]]
      apply Real.sqrt_le_sqrt
      rw [div_pow, div_le_div_iff₀ hr' (by positivity)]
      have : ((Nat.gcd k r * (D * D) : ℕ) : ℝ) ≤ ((a * a * r : ℕ) : ℝ) := by exact_mod_cast hca
      push_cast at this; nlinarith
    calc |coef (((wn : ℚ) / wd : ℚ) : ℝ) (((hn : ℚ) / hd : ℚ) : ℝ) ((k : ℤ) * N)| *
          |coef (((pn : ℚ) / pd : ℚ) : ℝ) (((cn : ℚ) / cd : ℚ) : ℝ) (k : ℤ)| *
          Real.sqrt ((Nat.gcd k r : ℝ) / (r : ℝ))
        ≤ ((coefU wn wd hn hd (k * N) : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 *
            (((coefU pn pd cn cd k : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2) * ((a : ℝ) / ((D : ℕ) : ℝ)) :=
          mul_le_mul (mul_le_mul hx hy (abs_nonneg _) (by positivity)) hg (Real.sqrt_nonneg _) (by positivity)
      _ = _ := by push_cast; field_simp; try ring

/-- the monotone combination of the final comparison -/
theorem final_ineq {S w p Ux Vy exJ exI L1 lo2 SB UxB VyB exJB exIB L1B KN : ℝ}
    (hS0 : 0 ≤ S) (hSB : S ≤ SB) (hw : 0 ≤ w) (hp : 0 ≤ p) (hUx0 : 0 ≤ Ux) (hUx : Ux ≤ UxB)
    (hVy0 : 0 ≤ Vy) (hVy : Vy ≤ VyB) (hJ0 : 0 ≤ exJ) (hJ : exJ ≤ exJB) (hI0 : 0 ≤ exI) (hI : exI ≤ exIB)
    (hL : L1 ≤ L1B) (hlo2 : w - (1 - p) * KN ≤ lo2)
    (hfin : SB * (w * VyB + UxB * p + UxB * VyB) + (p + VyB) * exJB + (w + UxB) * exIB + 2 * L1B < w * p ∨
      SB * (w * VyB + UxB * p + UxB * VyB) + (p + VyB) * exJB + (w + UxB) * exIB + (1 - p) * KN < w) :
    S * ((w + Ux) * (p + Vy) - w * p) + (p + Vy) * exJ + (w + Ux) * exI < max (w * p - 2 * L1) lo2 := by
  have t1 : w * Vy ≤ w * VyB := mul_le_mul_of_nonneg_left hVy hw
  have t2 : Ux * p ≤ UxB * p := mul_le_mul_of_nonneg_right hUx hp
  have t3 : Ux * Vy ≤ UxB * VyB := mul_le_mul hUx hVy hVy0 (le_trans hUx0 hUx)
  have hin : 0 ≤ w * Vy + Ux * p + Ux * Vy := by positivity
  have t4 : S * (w * Vy + Ux * p + Ux * Vy) ≤ SB * (w * VyB + UxB * p + UxB * VyB) :=
    mul_le_mul hSB (by linarith) hin (le_trans hS0 hSB)
  have t5 : (p + Vy) * exJ ≤ (p + VyB) * exJB := mul_le_mul (by linarith) hJ hJ0 (by linarith)
  have t6 : (w + Ux) * exI ≤ (w + UxB) * exIB := mul_le_mul (by linarith) hI hI0 (by linarith)
  have e : S * ((w + Ux) * (p + Vy) - w * p) = S * (w * Vy + Ux * p + Ux * Vy) := by ring
  rw [e]
  rcases hfin with h | h
  · exact lt_of_lt_of_le (by linarith) (le_max_left _ _)
  · exact lt_of_lt_of_le (by linarith) (le_max_right _ _)

/-- generic tails: `1/π²` replaced by `pi2` -/
theorem tail2_le {x N : ℝ} (hx : 0 < x) (hN : 0 < N) :
    2 / (π ^ 2 * x * N) ≤ 2 * ((pi2 : ℚ) : ℝ) / (x * N) := by
  have h := inv_pi_sq_le
  calc 2 / (π ^ 2 * x * N) = 2 / (x * N) * (1 / π ^ 2) := by field_simp
    _ ≤ 2 / (x * N) * ((pi2 : ℚ) : ℝ) := mul_le_mul_of_nonneg_left h (by positivity)
    _ = 2 * ((pi2 : ℚ) : ℝ) / (x * N) := by ring

theorem tail4_le {a b x : ℝ} (hx : 0 < x) (ha : 0 ≤ a) (hab : a ≤ b) :
    4 * a / (64 * π ^ 2 * x) ≤ 4 * b * ((pi2 : ℚ) : ℝ) / (64 * x) := by
  have h := inv_pi_sq_le
  have e : 4 * a / (64 * π ^ 2 * x) = 4 * a / (64 * x) * (1 / π ^ 2) := by field_simp
  have e2 : 4 * b * ((pi2 : ℚ) : ℝ) / (64 * x) = 4 * b / (64 * x) * ((pi2 : ℚ) : ℝ) := by ring
  rw [e, e2]
  apply mul_le_mul _ h (by positivity) (div_nonneg (by linarith) (by positivity))
  exact div_le_div_of_nonneg_right (by linarith) (by positivity)

theorem tailL1_le {h c N : ℝ} (hh : 0 < h) (hc : 0 < c) (hN : 0 < N) :
    2 / (3 * π ^ 4 * h * c * N ^ 2 * 64 ^ 3) ≤
      2 * (((pi2 : ℚ) : ℝ) * ((pi2 : ℚ) : ℝ)) / (3 * h * c * (N * N) * 262144) := by
  have h1 := inv_pi_sq_le
  have h2 : 1 / π ^ 4 ≤ ((pi2 : ℚ) : ℝ) * ((pi2 : ℚ) : ℝ) := by
    have : 1 / π ^ 4 = (1 / π ^ 2) * (1 / π ^ 2) := by field_simp
    rw [this]; exact mul_le_mul h1 h1 (by positivity) pi2_nonneg
  have e : 2 / (3 * π ^ 4 * h * c * N ^ 2 * 64 ^ 3) = 2 / (3 * h * c * (N * N) * 262144) * (1 / π ^ 4) := by
    field_simp; ring
  have e2 : 2 * (((pi2 : ℚ) : ℝ) * ((pi2 : ℚ) : ℝ)) / (3 * h * c * (N * N) * 262144) =
      2 / (3 * h * c * (N * N) * 262144) * (((pi2 : ℚ) : ℝ) * ((pi2 : ℚ) : ℝ)) := by ring
  rw [e, e2]
  exact mul_le_mul_of_nonneg_left h2 (by positivity)

theorem Icc_eq_Ico (n : ℕ) : Icc (1 : ℕ) n = Ico 1 (1 + n) := by
  ext x; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega

theorem final_or {S w p Ux Vy exJ exI L1 lo2 SB UxB VyB exJB exIB L1B KN : ℝ}
    (hS0 : 0 ≤ S) (hSB : S ≤ SB) (hw : 0 ≤ w) (hp : 0 ≤ p) (hUx0 : 0 ≤ Ux) (hUx : Ux ≤ UxB)
    (hVy0 : 0 ≤ Vy) (hVy : Vy ≤ VyB) (hJ0 : 0 ≤ exJ) (hJ : exJ ≤ exJB) (hI0 : 0 ≤ exI) (hI : exI ≤ exIB)
    (hL : L1 ≤ L1B) (hlo2 : w - (1 - p) * KN ≤ lo2)
    (hfin : SB * (w * VyB + UxB * p + UxB * VyB) + (p + VyB) * exJB + (w + UxB) * exIB + 2 * L1B < w * p ∨
      SB * (w * VyB + UxB * p + UxB * VyB) + (p + VyB) * exJB + (w + UxB) * exIB + (1 - p) * KN < w) :
    S * ((w + Ux) * (p + Vy) - w * p) + (p + Vy) * exJ + (w + Ux) * exI < w * p - 2 * L1 ∨
      S * ((w + Ux) * (p + Vy) - w * p) + (p + Vy) * exJ + (w + Ux) * exI < lo2 := by
  have h := final_ineq hS0 hSB hw hp hUx0 hUx hVy0 hVy hJ0 hJ hI0 hI hL hlo2 hfin
  exact lt_max_iff.mp h

/-- **Soundness of the line checker.** -/
theorem line_ok_of_check (sq : List ℕ) (e : Line69) (hs : SideOK e.g e.Q e.t (decode e).P)
    (h : checkLine sq e = true) : (decode e).OK := by
  have dpos := Dr_pos
  unfold checkLine at h
  simp only [forceN_eq, Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq, Nat.beq_eq, eM, eS, eA] at h
  obtain ⟨⟨⟨⟨hwd, hhd⟩, hpd, hcd⟩, ⟨hfd, hhn⟩, hcn, hN, hr⟩,
    ⟨⟨hbS, hel⟩, hfM, hlen, hsq⟩, ⟨⟨hgl, hgk⟩, hcJ, hcI⟩, ⟨hS2, hb2⟩, hK, hfin⟩ := h
  rw [lenL_eq] at hlen hgl
  rw [eHiL_eq] at hcJ hcI
  rw [eLoL_eq] at hel hS2
  -- reals
  set Dr : ℝ := ((D : ℕ) : ℝ) with hDr
  set eh : ℝ := ((eHi e.g e.d e.Q e.t : ℕ) : ℝ) with heh
  have hwd' : (0 : ℝ) < e.wd := by exact_mod_cast hwd
  have hhd' : (0 : ℝ) < e.hd := by exact_mod_cast hhd
  have hpd' : (0 : ℝ) < e.pd := by exact_mod_cast hpd
  have hcd' : (0 : ℝ) < e.cd := by exact_mod_cast hcd
  have hfd' : (0 : ℝ) < e.fd := by exact_mod_cast hfd
  have hhn' : (0 : ℝ) < e.hn := by exact_mod_cast hhn
  have hcn' : (0 : ℝ) < e.cn := by exact_mod_cast hcn
  have hN' : (0 : ℝ) < e.N := by exact_mod_cast hN
  have hr' : (0 : ℝ) < e.r := by exact_mod_cast hr
  have hel' : (0 : ℝ) < (eLo e.d e.Q e.t : ℕ) := by exact_mod_cast hel
  -- the side conditions give the signs
  have hs' := hs
  simp only [SideOK, decode] at hs'
  obtain ⟨hfM2, -, -, hh0, hhw, hc0, hcp, -, hpc1, -, -⟩ := hs'
  have hhR : (0 : ℝ) < (((e.hn : ℚ) / e.hd : ℚ) : ℝ) := by push_cast; positivity
  have hwR : (0 : ℝ) ≤ (((e.wn : ℚ) / e.wd : ℚ) : ℝ) := by push_cast; positivity
  have hpR : (0 : ℝ) ≤ (((e.pn : ℚ) / e.pd : ℚ) : ℝ) := by push_cast; positivity
  have hcR : (0 : ℝ) < (((e.cn : ℚ) / e.cd : ℚ) : ℝ) := by push_cast; positivity
  have hp1 : (((e.pn : ℚ) / e.pd : ℚ) : ℝ) ≤ 1 := by
    have : ((e.pn : ℚ) / e.pd) + (e.cn : ℚ) / e.cd < 1 := hpc1
    have hc0' : (0 : ℚ) < (e.cn : ℚ) / e.cd := hc0
    have : ((e.pn : ℚ) / e.pd) ≤ 1 := by linarith
    exact_mod_cast this
  -- s = S − b₀ and the subtracted constant
  have hb0S : e.b0 ≤ e.S := hbS.le
  have hsD : (((e.S - e.b0) * D : ℕ) : ℝ) = 2 * Dr ^ 2 *
      (((((e.S : ℚ) / ((D : ℕ) : ℚ) : ℚ) : ℝ) - (((e.b0 : ℚ) / ((D : ℕ) : ℚ) : ℚ) : ℝ)) / 2) := by
    rw [Nat.cast_mul, Nat.cast_sub hb0S]; push_cast; simp only [hDr]; field_simp; try ring
  -- square-root certificates of e r / M and e r N / M
  have hJ : Real.sqrt (eh * e.r / 16000000) ≤ (e.cJ : ℝ) / Dr := by
    rw [show (e.cJ : ℝ) / Dr = Real.sqrt (((e.cJ : ℝ) / Dr) ^ 2) by rw [Real.sqrt_sq (by positivity)]]
    apply Real.sqrt_le_sqrt
    rw [div_pow, div_le_div_iff₀ (by norm_num) (by positivity)]
    have : ((eHi e.g e.d e.Q e.t * e.r * (D * D) : ℕ) : ℝ) ≤ ((e.cJ * e.cJ * M : ℕ) : ℝ) := by exact_mod_cast hcJ
    push_cast at this; simp only [M] at this; push_cast at this; nlinarith
  have hI : Real.sqrt (eh * e.r * e.N / 16000000) ≤ (e.cI : ℝ) / Dr := by
    rw [show (e.cI : ℝ) / Dr = Real.sqrt (((e.cI : ℝ) / Dr) ^ 2) by rw [Real.sqrt_sq (by positivity)]]
    apply Real.sqrt_le_sqrt
    rw [div_pow, div_le_div_iff₀ (by norm_num) (by positivity)]
    have : ((eHi e.g e.d e.Q e.t * e.r * e.N * (D * D) : ℕ) : ℝ) ≤ ((e.cI * e.cI * M : ℕ) : ℝ) := by
      exact_mod_cast hcI
    push_cast at this; simp only [M] at this; push_cast at this; nlinarith
  simp only [finalQ, Bool.or_eq_true, decide_eq_true_eq] at hfin
  -- notation for the real parameters
  set wR : ℝ := (((e.wn : ℚ) / e.wd : ℚ) : ℝ) with hwRdef
  set hR : ℝ := (((e.hn : ℚ) / e.hd : ℚ) : ℝ) with hhRdef
  set pR : ℝ := (((e.pn : ℚ) / e.pd : ℚ) : ℝ) with hpRdef
  set cR : ℝ := (((e.cn : ℚ) / e.cd : ℚ) : ℝ) with hcRdef
  set SR : ℝ := (((e.S : ℚ) / ((D : ℕ) : ℚ) : ℚ) : ℝ) with hSRdef
  set bR : ℝ := (((e.b0 : ℚ) / ((D : ℕ) : ℚ) : ℚ) : ℝ) with hbRdef
  have hpi := inv_pi_sq_le
  have hpi0 := pi2_nonneg
  have hT : (((e.fn : ℚ) / e.fd : ℚ) : ℝ) * 16000000 - 1 = ((e.fn * M - e.fd : ℕ) : ℝ) / e.fd := by
    rw [Nat.cast_sub hfM.le]; push_cast; simp only [M]; push_cast; field_simp
  have hTpos : (0 : ℝ) < ((e.fn * M - e.fd : ℕ) : ℝ) := by exact_mod_cast Nat.sub_pos_of_lt hfM
  have hSR : SR = (e.S : ℝ) / Dr := by simp only [hSRdef, hDr]; push_cast; ring
  have hbR : bR = (e.b0 : ℝ) / Dr := by simp only [hbRdef, hDr]; push_cast; ring
  have hSR0 : 0 ≤ SR := by rw [hSR]; positivity
  simp only [Line4.OK, decode]
  refine ⟨hs, ?_, ?_, ?_, ?_⟩
  · -- √(M/e₋)/(fM − 1) ≤ S
    rw [hT, div_le_iff₀ (by positivity), ← hSRdef, hSR]
    rw [show (e.S : ℝ) / Dr * (((e.fn * M - e.fd : ℕ) : ℝ) / e.fd) =
      Real.sqrt (((e.S : ℝ) / Dr * (((e.fn * M - e.fd : ℕ) : ℝ) / e.fd)) ^ 2) by
        rw [Real.sqrt_sq (by positivity)]]
    apply Real.sqrt_le_sqrt
    rw [div_le_iff₀ hel']
    have h2 : ((M * (D * e.fd * (D * e.fd)) : ℕ) : ℝ) ≤
        ((eLo e.d e.Q e.t * (e.S * (e.fn * M - e.fd) * (e.S * (e.fn * M - e.fd))) : ℕ) : ℝ) := by
      exact_mod_cast hS2
    have hM : ((M : ℕ) : ℝ) = 16000000 := by simp [M]
    push_cast at h2
    rw [hM] at h2
    rw [show ((e.S : ℝ) / Dr * (((e.fn * M - e.fd : ℕ) : ℝ) / e.fd)) ^ 2 * (eLo e.d e.Q e.t : ℝ) =
        ((eLo e.d e.Q e.t : ℝ) * ((e.S : ℝ) * ((e.fn * M - e.fd : ℕ) : ℝ)) ^ 2) / ((Dr * e.fd) ^ 2) by
      field_simp]
    rw [le_div_iff₀ (by positivity)]
    calc (16000000 : ℝ) * (Dr * e.fd) ^ 2 = 16000000 * (Dr * e.fd * (Dr * e.fd)) := by ring
      _ ≤ (eLo e.d e.Q e.t : ℝ) * ((e.S : ℝ) * ((e.fn * M - e.fd : ℕ) : ℝ) *
            ((e.S : ℝ) * ((e.fn * M - e.fd : ℕ) : ℝ))) := h2
      _ = _ := by ring
  · -- 1/(4√(fM − 1)) ≤ b₀
    rw [hT, ← hbRdef, hbR]
    have hX : 0 < ((e.fn * M - e.fd : ℕ) : ℝ) / e.fd := by positivity
    set u := Real.sqrt (((e.fn * M - e.fd : ℕ) : ℝ) / e.fd) with hu
    have hu0 : 0 < u := Real.sqrt_pos.mpr hX
    have hu2 : u ^ 2 = ((e.fn * M - e.fd : ℕ) : ℝ) / e.fd := Real.sq_sqrt hX.le
    have h2 : ((D * D * e.fd : ℕ) : ℝ) ≤ ((16 * (e.b0 * e.b0) * (e.fn * M - e.fd) : ℕ) : ℝ) := by
      exact_mod_cast hb2
    push_cast at h2
    rw [div_le_iff₀ (by positivity)]
    have hy : 16 * ((e.b0 : ℝ) / Dr) ^ 2 * u ^ 2 ≥ 1 := by
      rw [hu2, ge_iff_le, div_pow]
      rw [show 16 * ((e.b0 : ℝ) ^ 2 / Dr ^ 2) * (((e.fn * M - e.fd : ℕ) : ℝ) / e.fd) =
        (16 * ((e.b0 : ℝ) * e.b0) * ((e.fn * M - e.fd : ℕ) : ℝ)) / (Dr * Dr * e.fd) by field_simp; try ring]
      rw [le_div_iff₀ (by positivity)]; linarith
    have hy0 : 0 ≤ (e.b0 : ℝ) / Dr * (4 * u) := by positivity
    have hsq : ((e.b0 : ℝ) / Dr * (4 * u)) ^ 2 = 16 * ((e.b0 : ℝ) / Dr) ^ 2 * u ^ 2 := by ring
    rw [hsq.symm] at hy
    generalize (e.b0 : ℝ) / Dr * (4 * u) = y at hy hy0 ⊢
    by_contra hc
    have hc' : y < 1 := lt_of_not_ge hc
    have h3 : y * y < 1 * 1 := mul_lt_mul'' hc' hc' hy0 hy0
    rw [ge_iff_le, pow_two] at hy
    linarith
  · -- b₀ < S
    have hlt : (e.b0 : ℚ) < e.S := by exact_mod_cast hbS
    have hDq : (0 : ℚ) < ((D : ℕ) : ℚ) := by exact_mod_cast (show 0 < D by decide)
    exact div_lt_div_of_pos_right hlt hDq
  · -- the final comparison
    have hNr : (0 : ℝ) < ((e.N : ℕ) : ℝ) := hN'
    have hhR' : 0 < (((e.hn : ℚ) / e.hd : ℚ) : ℝ) := hhR
    have hcR' : 0 < (((e.cn : ℚ) / e.cd : ℚ) : ℝ) := hcR
    have hsJ := axS_sound e.wn e.wd e.hn e.hd e.cJ ((e.S - e.b0) * D) hwd hhn hhd
      (κ := eh * e.r / 16000000) (s2 := (SR - bR) / 2) (by positivity) hJ hsD sq 1 le_rfl hsq
    have hsI := axS_sound e.pn e.pd e.cn e.cd e.cI ((e.S - e.b0) * D) hpd hcn hcd
      (κ := eh * e.r * e.N / 16000000) (s2 := (SR - bR) / 2) (by positivity) hI hsD sq 1 le_rfl hsq
    have hsL := l1S_sound e.wn e.wd e.hn e.hd e.pn e.pd e.cn e.cd e.N e.r hwd hhn hhd hpd hcn hcd hN hr
      e.gk 1 le_rfl hgk
    rw [hlen, ← Icc_eq_Ico] at hsJ hsI
    rw [hgl, ← Icc_eq_Ico] at hsL
    have hUxS := sum_le_sumS e.wn e.wd e.hn e.hd hwd hhn hhd 4096
    have hVyS := sum_le_sumS e.pn e.pd e.cn e.cd hpd hcn hcd 4096
    generalize sumS (coefU e.wn e.wd e.hn e.hd) 4096 = sx at hUxS hfin
    generalize sumS (coefU e.pn e.pd e.cn e.cd) 4096 = sy at hVyS hfin
    generalize axS e.wn e.wd e.hn e.hd e.cJ ((e.S - e.b0) * D) 1 sq = ej at hsJ hfin
    generalize axS e.pn e.pd e.cn e.cd e.cI ((e.S - e.b0) * D) 1 sq = ei at hsI hfin
    generalize l1S e.wn e.wd e.hn e.hd e.pn e.pd e.cn e.cd e.N 1 e.gk = l1 at hsL hfin
    rw [lt_max_iff]
    refine final_or (SB := ((SBQ e : ℚ) : ℝ)) (UxB := ((UxBQ e sx : ℚ) : ℝ)) (VyB := ((VyBQ e sy : ℚ) : ℝ))
      (exJB := ((exJBQ e ej : ℚ) : ℝ)) (exIB := ((exIBQ e ei : ℚ) : ℝ)) (L1B := ((L1BQ e l1 : ℚ) : ℝ))
      (KN := (((e.K : ℚ) / (e.N : ℚ) : ℚ) : ℝ)) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
    · positivity
    · exact le_of_eq rfl
    · positivity
    · positivity
    · positivity
    · -- Ux
      have e1 : ((UxBQ e sx : ℚ) : ℝ) = 2 * ((sx : ℝ) / Dr ^ 2) + 2 * ((pi2 : ℚ) : ℝ) /
          ((((e.hn : ℚ) / e.hd : ℚ) : ℝ) * ((4096 : ℕ) : ℝ)) := by
        simp only [UxBQ, DQ, hQ, hDr]; push_cast; ring
      rw [e1]
      exact add_le_add (mul_le_mul_of_nonneg_left hUxS (by norm_num)) (tail2_le hhR' (by norm_num))
    · positivity
    · -- Vy
      have e1 : ((VyBQ e sy : ℚ) : ℝ) = 2 * ((sy : ℝ) / Dr ^ 2) + 2 * ((pi2 : ℚ) : ℝ) /
          ((((e.cn : ℚ) / e.cd : ℚ) : ℝ) * ((4096 : ℕ) : ℝ)) := by
        simp only [VyBQ, DQ, cQ, hDr]; push_cast; ring
      rw [e1]
      exact add_le_add (mul_le_mul_of_nonneg_left hVyS (by norm_num)) (tail2_le hcR' (by norm_num))
    · positivity
    · -- exJ
      have e1 : ((exJBQ e ej : ℚ) : ℝ) = 2 * ((ej : ℝ) / (2 * Dr ^ 4)) +
          4 * ((e.cJ : ℝ) / Dr) * ((pi2 : ℚ) : ℝ) / (64 * (((e.hn : ℚ) / e.hd : ℚ) : ℝ)) := by
        simp only [exJBQ, DQ, hQ, hDr]; push_cast; field_simp; try ring
      rw [e1]
      refine add_le_add (mul_le_mul_of_nonneg_left (le_trans (le_of_eq ?_) hsJ) (by norm_num))
        (tail4_le hhR' (Real.sqrt_nonneg _) hJ)
      apply Finset.sum_congr rfl; intro j _
      congr 3; rw [heh]; ring
    · positivity
    · -- exI
      have e1 : ((exIBQ e ei : ℚ) : ℝ) = 2 * ((ei : ℝ) / (2 * Dr ^ 4)) +
          4 * ((e.cI : ℝ) / Dr) * ((pi2 : ℚ) : ℝ) / (64 * (((e.cn : ℚ) / e.cd : ℚ) : ℝ)) := by
        simp only [exIBQ, DQ, cQ, hDr]; push_cast; field_simp; try ring
      rw [e1]
      refine add_le_add (mul_le_mul_of_nonneg_left (le_trans (le_of_eq ?_) hsI) (by norm_num))
        (tail4_le hcR' (Real.sqrt_nonneg _) hI)
      apply Finset.sum_congr rfl; intro j _
      congr 3; rw [heh]; ring
    · -- L1
      have e1 : ((L1BQ e l1 : ℚ) : ℝ) = (l1 : ℝ) / Dr ^ 5 +
          2 * (((pi2 : ℚ) : ℝ) * ((pi2 : ℚ) : ℝ)) / (3 * (((e.hn : ℚ) / e.hd : ℚ) : ℝ) *
            (((e.cn : ℚ) / e.cd : ℚ) : ℝ) * (((e.N : ℕ) : ℝ) * ((e.N : ℕ) : ℝ)) * 262144) := by
        simp only [L1BQ, DQ, hQ, cQ, hDr]; push_cast; ring
      rw [e1]
      exact add_le_add hsL (tailL1_le hhR' hcR' hNr)
    · -- lower2
      have hK' : ((e.N : ℕ) : ℝ) * ((((e.wn : ℚ) / e.wd : ℚ) : ℝ) + (((e.hn : ℚ) / e.hd : ℚ) : ℝ)) ≤ (e.K : ℝ) := by
        have h2 : ((e.N * (e.wn * e.hd + e.hn * e.wd) : ℕ) : ℝ) ≤ ((e.K * (e.wd * e.hd) : ℕ) : ℝ) := by
          exact_mod_cast hK
        push_cast at h2 ⊢
        rw [div_add_div _ _ hwd'.ne' hhd'.ne', mul_div_assoc', div_le_iff₀ (by positivity)]
        linarith
      have hc : (Nat.ceil (((e.N : ℕ) : ℝ) * ((((e.wn : ℚ) / e.wd : ℚ) : ℝ) + (((e.hn : ℚ) / e.hd : ℚ) : ℝ))) : ℝ)
          ≤ (e.K : ℝ) := by exact_mod_cast Nat.ceil_le.mpr hK'
      have hp1' : 0 ≤ 1 - (((e.pn : ℚ) / e.pd : ℚ) : ℝ) := by linarith
      have eK : (((e.K : ℚ) / (e.N : ℚ) : ℚ) : ℝ) = (e.K : ℝ) / ((e.N : ℕ) : ℝ) := by push_cast; ring
      rw [eK, mul_div_assoc']
      have := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hc hp1') hNr.le
      linarith
    · -- the rational comparison, cast
      rcases hfin with hq | hq
      · left
        have := (Rat.cast_lt (K := ℝ)).mpr hq
        simp only [LBQ, Rat.cast_add, Rat.cast_mul, Rat.cast_ofNat] at this
        exact this
      · right
        have := (Rat.cast_lt (K := ℝ)).mpr hq
        simp only [LBQ, Rat.cast_add, Rat.cast_mul, Rat.cast_sub, Rat.cast_one] at this
        exact this

end F12S.R6.L4
