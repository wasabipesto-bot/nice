import EvalSin

/-!
# F12S.Eval: enclosures of `|sin (π q)|` at rational `q`
-/

namespace F12S.Eval

open Real

/-- `redN` as an `if`. -/
theorem redN_eq (r b : ℕ) : redN r b = if b < 2 * r then b - r else r := by
  unfold redN
  rw [eM, eS]
  cases h : Nat.blt b (2 * r)
  · have : ¬ b < 2 * r := by
      intro hlt
      have h2 : Nat.blt b (2 * r) = true := by rw [Nat.blt_eq]; exact hlt
      rw [h] at h2; exact Bool.false_ne_true h2
    simp only [Bool.cond_false, this, ite_false]
  · have : b < 2 * r := by rw [← Nat.blt_eq]; exact h
    simp only [Bool.cond_true, this, ite_true]

theorem redN_le (r b : ℕ) (hr : r < b) : 2 * redN r b ≤ b := by
  rw [redN_eq]; split_ifs with h <;> omega

/-- `|sin (π a / b)| = |sin (π (a mod b) / b)|` -/
theorem abs_sin_mod (a b : ℕ) (hb : 0 < b) :
    |sin (π * ((a : ℝ) / b))| = |sin (π * (((a % b : ℕ) : ℝ) / b))| := by
  have hb' : (b : ℝ) ≠ 0 := by exact_mod_cast hb.ne'
  have e : π * ((a : ℝ) / b) = π * (((a % b : ℕ) : ℝ) / b) + ((a / b : ℕ) : ℝ) * π := by
    have h := Nat.div_add_mod a b
    have h' : (a : ℝ) = b * ((a / b : ℕ) : ℝ) + ((a % b : ℕ) : ℝ) := by exact_mod_cast h.symm
    rw [h']; field_simp; ring
  rw [e, sin_add_nat_mul_pi, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]

/-- `|sin (π r / b)| = sin (π (redN r b) / b)` for `r < b` -/
theorem abs_sin_red (r b : ℕ) (hr : r < b) :
    |sin (π * ((r : ℝ) / b))| = sin (π * ((redN r b : ℕ) / b)) := by
  have hb : 0 < b := by omega
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hnn : 0 ≤ sin (π * ((redN r b : ℕ) / b)) := by
    apply sin_nonneg_of_nonneg_of_le_pi (by positivity)
    have : ((redN r b : ℕ) : ℝ) / b ≤ 1 := by
      rw [div_le_one hb']; exact_mod_cast (by have := redN_le r b hr; omega : redN r b ≤ b)
    nlinarith [pi_pos]
  rw [← abs_of_nonneg hnn]
  rw [redN_eq]
  split_ifs with h
  · have hle : r ≤ b := hr.le
    rw [Nat.cast_sub hle, show π * (((b : ℝ) - r) / b) = π - π * ((r : ℝ) / b) by
      field_simp, sin_pi_sub]
  · rfl

/-- `xLo`, `xHi` enclose `π m / b · D`. -/
theorem xLo_le (m b : ℕ) (hb : 0 < b) : ((xLo m b : ℕ) : ℝ) ≤ π * ((m : ℝ) / b) * (D : ℕ) := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  unfold xLo; rw [eDv, eM, eM, eM]
  refine (div_le_div' _ _).trans ?_
  push_cast
  have hpd : (0 : ℝ) < (piDen : ℕ) := by norm_num [piDen]
  have := pi_lo
  rw [div_lt_iff₀ hpd] at this
  have hm : (0 : ℝ) ≤ (m : ℝ) * (D : ℕ) := by positivity
  rw [div_le_iff₀ (by positivity)]
  have : π * ((m : ℝ) / b) * (D : ℕ) * ((piDen : ℕ) * b) = (π * (piDen : ℕ)) * ((m : ℝ) * (D : ℕ)) := by
    field_simp
  rw [this]
  nlinarith

theorem le_xHi (m b : ℕ) (hb : 0 < b) : π * ((m : ℝ) / b) * (D : ℕ) ≤ ((xHi m b : ℕ) : ℝ) := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hpd : (0 : ℝ) < (piDen : ℕ) := by norm_num [piDen]
  have hpdN : 0 < piDen * b := Nat.mul_pos (by norm_num [piDen]) hb
  unfold xHi; rw [eM, eM, eM]
  refine le_trans ?_ (div_le_cdiv _ _ hpdN)
  push_cast
  have := pi_hi
  rw [lt_div_iff₀ hpd] at this
  have hm : (0 : ℝ) ≤ (m : ℝ) * (D : ℕ) := by positivity
  rw [le_div_iff₀ (by positivity)]
  have : π * ((m : ℝ) / b) * (D : ℕ) * ((piDen : ℕ) * b) = (π * (piDen : ℕ)) * ((m : ℝ) * (D : ℕ)) := by
    field_simp
  rw [this]
  nlinarith

/-- **Soundness of `absSinLoN`/`absSinHiN`.** -/
theorem absSinN_sound (a b : ℕ) (hb : 0 < b) :
    ((absSinLoN a b : ℕ) : ℝ) / (D : ℕ) ≤ |sin (π * ((a : ℝ) / b))| ∧
      |sin (π * ((a : ℝ) / b))| ≤ ((absSinHiN a b : ℕ) : ℝ) / (D : ℕ) := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have dpos := D_pos
  have hrb : a % b < b := Nat.mod_lt _ hb
  have hm2 : 2 * redN (a % b) b ≤ b := redN_le (a % b) b hrb
  have heq : |sin (π * ((a : ℝ) / b))| = sin (π * ((redN (a % b) b : ℕ) / b)) := by
    rw [abs_sin_mod a b hb, abs_sin_red (a % b) b hrb]
  unfold absSinLoN absSinHiN
  rw [eMd]
  generalize redN (a % b) b = m at hm2 heq ⊢
  set x := π * ((m : ℝ) / b) with hx
  have x0 : 0 ≤ x := by positivity
  have x2 : x ≤ 2 := by
    have : (m : ℝ) / b ≤ 1 / 2 := by
      rw [div_le_iff₀ hb']; have : (2 * m : ℝ) ≤ b := by exact_mod_cast hm2
      linarith
    nlinarith [pi_lt_four, pi_pos]
  have hl := xLo_le m b hb
  have hh := le_xHi m b hb
  obtain ⟨s1, s2⟩ := sinX_sound x0 x2 hl hh
  rw [heq]
  constructor
  · rw [div_le_iff₀ dpos]; linarith
  · rw [le_div_iff₀ dpos]; linarith

/-- Integer numerators. -/
theorem absSin_sound (a : ℤ) (b : ℕ) (hb : 0 < b) :
    ((absSinLo a b : ℕ) : ℝ) / (D : ℕ) ≤ |sin (π * ((a : ℝ) / b))| ∧
      |sin (π * ((a : ℝ) / b))| ≤ ((absSinHi a b : ℕ) : ℝ) / (D : ℕ) := by
  have h := absSinN_sound a.natAbs b hb
  have e : |sin (π * ((a : ℝ) / b))| = |sin (π * (((a.natAbs : ℕ) : ℝ) / b))| := by
    rcases Int.natAbs_eq a with h | h
    · conv_lhs => rw [h]
      rw [Int.cast_natCast]
    · conv_lhs => rw [h]
      rw [Int.cast_neg, Int.cast_natCast, neg_div, mul_neg, sin_neg, abs_neg]
  unfold absSinLo absSinHi
  rw [e]; exact h

/-- **Rational arguments:** `absSinLo q.num q.den / D ≤ |sin (π q)| ≤ absSinHi q.num q.den / D`. -/
theorem absSin_rat (q : ℚ) :
    ((absSinLo q.num q.den : ℕ) : ℝ) / (D : ℕ) ≤ |sin (π * q)| ∧
      |sin (π * q)| ≤ ((absSinHi q.num q.den : ℕ) : ℝ) / (D : ℕ) := by
  have h := absSin_sound q.num q.den q.den_pos
  rwa [show ((q : ℝ)) = (q.num : ℝ) / (q.den : ℝ) from Rat.cast_def q]

end F12S.Eval
