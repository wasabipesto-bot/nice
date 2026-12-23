import EvalAbs
import Mathlib.Algebra.BigOperators.Intervals

/-!
# F12S.Eval: loops and the measured coefficient row
-/

namespace F12S.Eval

open Real Finset

/-! ## Loops -/

theorem sumS_eq (f : ℕ → ℕ) (n : ℕ) : sumS f n = ∑ j ∈ Icc 1 n, f j := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumS, eA, ih, Finset.sum_Icc_succ_top (by omega)]

theorem sumB_eq (f : ℕ → ℕ) (lo d : ℕ) : sumB f lo d = ∑ j ∈ Ico lo (lo + 2 ^ d), f j := by
  induction d generalizing lo with
  | zero => simp [sumB]
  | succ d ih =>
    have e : lo + 2 ^ (d + 1) = lo + 2 ^ d + 2 ^ d := by rw [pow_succ]; ring
    rw [sumB, eA, eA, eP, ih, ih, e, Finset.sum_Ico_consecutive _ (Nat.le_add_right _ _) (Nat.le_add_right _ _)]

/-! ## The coefficient -/

/-- the real coefficient `|sin(π w j)| |sin(π h j)| / (π² h j²)` -/
noncomputable def coefR (w h : ℝ) (j : ℕ) : ℝ :=
  |sin (π * w * j)| * |sin (π * h * j)| / (π ^ 2 * h * (j : ℝ) ^ 2)

theorem coefHi_sound (wn wd hn hd j : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd) (hj : 0 < j) :
    coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j ≤ ((coefHi wn wd hn hd j : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 := by
  have dpos := D_pos
  set d : ℝ := ((D : ℕ) : ℝ)
  have hj' : (0 : ℝ) < j := by exact_mod_cast hj
  have hhd' : (0 : ℝ) < hd := by exact_mod_cast hhd
  have hhn' : (0 : ℝ) < hn := by exact_mod_cast hhn
  have hwd' : (0 : ℝ) < wd := by exact_mod_cast hwd
  have hpd : (0 : ℝ) < (piDen : ℕ) := by norm_num [piDen]
  have hpl : (0 : ℝ) < (piLoN : ℕ) := by norm_num [piLoN]
  set S1 := absSinHiN (wn * j) wd
  set S2 := absSinHiN (hn * j) hd
  have hA := (absSinN_sound (wn * j) wd hwd).2
  have hB := (absSinN_sound (hn * j) hd hhd).2
  have eA' : π * ((wn : ℝ) / wd) * j = π * (((wn * j : ℕ) : ℝ) / wd) := by push_cast; ring
  have eB' : π * ((hn : ℝ) / hd) * j = π * (((hn * j : ℕ) : ℝ) / hd) := by push_cast; ring
  unfold coefR
  rw [eA', eB']
  set A := |sin (π * (((wn * j : ℕ) : ℝ) / wd))|
  set B := |sin (π * (((hn * j : ℕ) : ℝ) / hd))|
  have A0 : 0 ≤ A := abs_nonneg _
  have B0 : 0 ≤ B := abs_nonneg _
  set pL : ℝ := ((piLoN : ℕ) : ℝ) / (piDen : ℕ)
  have pL0 : 0 < pL := by positivity
  have pLpi : pL ≤ π := pi_lo.le
  have step1 : A * B / (π ^ 2 * ((hn : ℝ) / hd) * (j : ℝ) ^ 2) ≤
      ((S1 : ℕ) / d) * ((S2 : ℕ) / d) / (pL ^ 2 * ((hn : ℝ) / hd) * (j : ℝ) ^ 2) := by
    gcongr
  have hY : 0 < piLoN * piLoN * hn * (j * j) := by
    have : 0 < piLoN := by norm_num [piLoN]
    positivity
  have hc := div_le_cdiv (S1 * S2 * hd * (piDen * piDen)) (piLoN * piLoN * hn * (j * j)) hY
  have e : coefHi wn wd hn hd j =
      cdiv (S1 * S2 * hd * (piDen * piDen)) (piLoN * piLoN * hn * (j * j)) := by
    simp only [coefHi, eM]; rfl
  calc A * B / (π ^ 2 * ((hn : ℝ) / hd) * (j : ℝ) ^ 2)
      ≤ ((S1 : ℕ) / d) * ((S2 : ℕ) / d) / (pL ^ 2 * ((hn : ℝ) / hd) * (j : ℝ) ^ 2) := step1
    _ = (((S1 * S2 * hd * (piDen * piDen) : ℕ) : ℝ) /
          ((piLoN * piLoN * hn * (j * j) : ℕ) : ℝ)) / d ^ 2 := by
        simp only [pL]; push_cast; field_simp
    _ ≤ ((coefHi wn wd hn hd j : ℕ) : ℝ) / d ^ 2 := by
        rw [e]; gcongr

/-! ## Rows -/

/-- **Soundness of the row check (structural loop).** -/
theorem checkS_sound (N wn wd hn hd cn cd : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd)
    (hcd : 0 < cd) (h : checkS N wn wd hn hd cn cd = true) :
    ∑ j ∈ Icc 1 N, coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j ≤ (cn : ℝ) / cd := by
  have dpos := D_pos
  have hcd' : (0 : ℝ) < cd := by exact_mod_cast hcd
  unfold checkS at h
  rw [Nat.ble_eq, eM, eM, eM] at h
  have h' : (cd : ℝ) * (sumS (coefHi wn wd hn hd) N : ℕ) ≤ cn * (((D : ℕ) : ℝ) * ((D : ℕ) : ℝ)) := by
    exact_mod_cast h
  set d : ℝ := ((D : ℕ) : ℝ)
  rw [sumS_eq] at h'
  push_cast at h'
  calc ∑ j ∈ Icc 1 N, coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j
      ≤ ∑ j ∈ Icc 1 N, ((coefHi wn wd hn hd j : ℕ) : ℝ) / d ^ 2 := by
        apply Finset.sum_le_sum
        intro j hj
        have : 0 < j := by simp at hj; omega
        exact coefHi_sound wn wd hn hd j hwd hhn hhd this
    _ = (∑ j ∈ Icc 1 N, ((coefHi wn wd hn hd j : ℕ) : ℝ)) / d ^ 2 := by simp only [div_eq_mul_inv]; rw [Finset.sum_mul]
    _ ≤ (cn : ℝ) / cd := by
        rw [div_le_div_iff₀ (by positivity) hcd']
        nlinarith

/-- **Soundness of the row check (binary loop)**, `j ∈ [lo, lo + 2^k)`, `lo ≥ 1`. -/
theorem checkB_sound (lo k wn wd hn hd cn cd : ℕ) (hlo : 0 < lo) (hwd : 0 < wd) (hhn : 0 < hn)
    (hhd : 0 < hd) (hcd : 0 < cd) (h : checkB lo k wn wd hn hd cn cd = true) :
    ∑ j ∈ Ico lo (lo + 2 ^ k), coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j ≤ (cn : ℝ) / cd := by
  have dpos := D_pos
  have hcd' : (0 : ℝ) < cd := by exact_mod_cast hcd
  unfold checkB at h
  rw [Nat.ble_eq, eM, eM, eM] at h
  have h' : (cd : ℝ) * (sumB (coefHi wn wd hn hd) lo k : ℕ) ≤ cn * (((D : ℕ) : ℝ) * ((D : ℕ) : ℝ)) := by
    exact_mod_cast h
  set d : ℝ := ((D : ℕ) : ℝ)
  rw [sumB_eq] at h'
  push_cast at h'
  calc ∑ j ∈ Ico lo (lo + 2 ^ k), coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j
      ≤ ∑ j ∈ Ico lo (lo + 2 ^ k), ((coefHi wn wd hn hd j : ℕ) : ℝ) / d ^ 2 := by
        apply Finset.sum_le_sum
        intro j hj
        have : 0 < j := by simp at hj; omega
        exact coefHi_sound wn wd hn hd j hwd hhn hhd this
    _ = (∑ j ∈ Ico lo (lo + 2 ^ k), ((coefHi wn wd hn hd j : ℕ) : ℝ)) / d ^ 2 := by
        simp only [div_eq_mul_inv]; rw [Finset.sum_mul]
    _ ≤ (cn : ℝ) / cd := by
        rw [div_le_div_iff₀ (by positivity) hcd']
        nlinarith

/-- **Bridge to the round-6 `coef`** (`coef w h n` unfolds to this for `n ≠ 0`): for an integer
`n ≠ 0`, `|sin(πwn) sin(πhn)/(π²hn²)| ≤ coefHi wn wd hn hd |n| / D²`. -/
theorem coefU_sound (wn wd hn hd : ℕ) (n : ℤ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd)
    (hn0 : n ≠ 0) :
    |Real.sin (π * ((wn : ℝ) / wd) * n) * Real.sin (π * ((hn : ℝ) / hd) * n) /
        (π ^ 2 * ((hn : ℝ) / hd) * (n : ℝ) ^ 2)| ≤
      ((coefHi wn wd hn hd n.natAbs : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 := by
  have hj : 0 < n.natAbs := Int.natAbs_pos.mpr hn0
  have h := coefHi_sound wn wd hn hd n.natAbs hwd hhn hhd hj
  have hpos : (0 : ℝ) < π ^ 2 * ((hn : ℝ) / hd) * (n : ℝ) ^ 2 := by
    have : (n : ℝ) ≠ 0 := by exact_mod_cast hn0
    have : (0 : ℝ) < hn := by exact_mod_cast hhn
    have : (0 : ℝ) < hd := by exact_mod_cast hhd
    positivity
  rw [abs_div, abs_mul, abs_of_pos hpos]
  unfold coefR at h
  have e : ((n.natAbs : ℕ) : ℝ) = |(n : ℝ)| := by rw [Nat.cast_natAbs, Int.cast_abs]
  rw [e, sq_abs] at h
  rcases abs_choice (n : ℝ) with hn | hn
  · rwa [hn] at h
  · rw [hn] at h
    simpa [mul_neg, Real.sin_neg, abs_neg] using h

end F12S.Eval
