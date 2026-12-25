import R9C6Phase1

/-!
# Round 9, leg L11, part 3: the denominators off the line (`R9C6Phase3`)

TL §2: the axis bounds `r(i, 0) ≥ m/|i|`, `r(0, j) ≥ m/|j|` and, off the line `(L, n)`,
`m ∣ r(L, n)·r(i, j)·(Lj − ni)` (TL (4)), so `1/√r(i, j) ≤ D(√|i| + √|j|)/√M` with `D² = r·max(L, N)` (TL (6)).
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

/-- `m ∣ A ≠ 0` gives `m ≤ |A|` -/
theorem l11_le_abs {m : ℕ} {A : ℤ} (h : (m : ℤ) ∣ A) (hA : A ≠ 0) : (m : ℝ) ≤ |(A : ℝ)| := by
  have := Int.le_of_dvd (abs_pos.mpr hA) ((dvd_abs _ _).mpr h)
  have h2 : ((m : ℤ) : ℝ) ≤ ((|A| : ℤ) : ℝ) := by exact_mod_cast this
  simpa [Int.cast_abs] using h2

/-- `m ≤ r'·Q` gives `1/√r' ≤ √Q/√m` -/
theorem l11_inv_sqrt {m r' : ℝ} {Q : ℝ} (hm : 0 < m) (hr : 0 < r') (hQ : 0 ≤ Q) (h : m ≤ r' * Q) :
    1 / √r' ≤ √Q / √m := by
  rw [div_le_div_iff₀ (Real.sqrt_pos.mpr hr) (Real.sqrt_pos.mpr hm), one_mul, ← Real.sqrt_mul hQ]
  exact Real.sqrt_le_sqrt (by linarith)

/-- TL (4): `m ∣ r(L, n)·r(i, j)·(Lj − ni)` -/
theorem l11_line_dvd (m : ℕ) (R : ℤ) (L : ℕ) (n i j : ℤ) :
    (m : ℤ) ∣ (rN m R L n : ℤ) * (rN m R i j : ℤ) * ((L : ℤ) * j - n * i) := by
  have h1 := l11_rN_dvd m R L n
  have h2 := l11_rN_dvd m R i j
  have := (h1.mul_right ((rN m R i j : ℤ) * j)).sub (h2.mul_right ((rN m R L n : ℤ) * n))
  convert this using 1; ring

/-- `m ∣ r(0, j)·j` for a unit (`R x² ≡ 1`) -/
theorem l11_axis_j_dvd {m x : ℕ} {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) (j : ℤ) :
    (m : ℤ) ∣ (rN m R 0 j : ℤ) * j := by
  have h1 := l11_rN_dvd m R 0 j
  have h2 : (m : ℤ) ∣ 1 - R * (x : ℤ) ^ 2 := Int.modEq_iff_dvd.mp hR
  have := (h1.mul_right ((x : ℤ) ^ 2)).add (h2.mul_left ((rN m R 0 j : ℤ) * j))
  convert this using 1; ring

/-- the pointwise bound of `1/√r(i, j)` off the line: axes by `√|i|/√M`, `√|j|/√M`, mixed by (6) -/
theorem l11_offline_pt {m x : ℕ} (hm : 1000000000 ≤ m) {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)])
    {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) {i j : ℤ} (hij : (i, j) ≠ 0) (hoff : (L : ℤ) * j - n * i ≠ 0) :
    1 / √(rN m R i j : ℝ) ≤
      if j = 0 then √|(i : ℝ)| / √(1000000000 : ℝ)
      else if i = 0 then √|(j : ℝ)| / √(1000000000 : ℝ)
      else √((rN m R L n * max L n.natAbs : ℕ) : ℝ) * (√|(i : ℝ)| + √|(j : ℝ)|) / √(1000000000 : ℝ) := by
  have hm0 : 0 < m := by omega
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm0
  have hMm : √(1000000000 : ℝ) ≤ √(m : ℝ) := Real.sqrt_le_sqrt (by exact_mod_cast hm)
  have hM0 : 0 < √(1000000000 : ℝ) := by positivity
  have hr' : (0 : ℝ) < rN m R i j := by exact_mod_cast l11_rN_pos hm0 R i j
  have hshrink : ∀ Q : ℝ, 0 ≤ Q → √Q / √(m : ℝ) ≤ √Q / √(1000000000 : ℝ) := fun Q hQ =>
    div_le_div_of_nonneg_left (Real.sqrt_nonneg _) hM0 hMm
  split_ifs with hj hi
  · -- the axis (i, 0)
    subst hj
    have hi : i ≠ 0 := by intro h; apply hij; simp [h]
    have hr0 : (rN m R i 0 : ℤ) ≠ 0 := by have := l11_rN_pos hm0 R i 0; omega
    have h := l11_le_abs (l11_rN_dvd m R i 0) (mul_ne_zero hr0 (by simpa using hi))
    have h' : (m : ℝ) ≤ (rN m R i 0 : ℝ) * |(i : ℝ)| := by
      have e : |(((rN m R i 0 : ℤ) * (i + 0 * R) : ℤ) : ℝ)| = (rN m R i 0 : ℝ) * |(i : ℝ)| := by
        push_cast; rw [zero_mul, add_zero, abs_mul, Nat.abs_cast]
      rwa [e] at h
    exact (l11_inv_sqrt hmR hr' (abs_nonneg _) h').trans (hshrink _ (abs_nonneg _))
  · -- the axis (0, j)
    subst hi
    have hr0 : (rN m R 0 j : ℤ) ≠ 0 := by have := l11_rN_pos hm0 R 0 j; omega
    have h := l11_le_abs (l11_axis_j_dvd hR j) (mul_ne_zero hr0 hj)
    have h' : (m : ℝ) ≤ (rN m R 0 j : ℝ) * |(j : ℝ)| := by
      have e : |(((rN m R 0 j : ℤ) * j : ℤ) : ℝ)| = (rN m R 0 j : ℝ) * |(j : ℝ)| := by
        push_cast; rw [abs_mul, Nat.abs_cast]
      rwa [e] at h
    exact (l11_inv_sqrt hmR hr' (abs_nonneg _) h').trans (hshrink _ (abs_nonneg _))
  · -- off the line: (6)
    set r := rN m R L n with hr
    set K := max L n.natAbs with hK
    have hr1 : (1 : ℝ) ≤ r := by exact_mod_cast l11_rN_pos hm0 R L n
    have hrne : (r : ℤ) ≠ 0 := by have := l11_rN_pos hm0 R L n; omega
    have hr'ne : (rN m R i j : ℤ) ≠ 0 := by have := l11_rN_pos hm0 R i j; omega
    have h := l11_le_abs (l11_line_dvd m R L n i j) (mul_ne_zero (mul_ne_zero hrne hr'ne) hoff)
    have hLj : |(((L : ℤ) * j - n * i : ℤ) : ℝ)| ≤ (K : ℝ) * (|(i : ℝ)| + |(j : ℝ)|) := by
      push_cast
      have hL : (L : ℝ) ≤ K := by exact_mod_cast le_max_left L n.natAbs
      have hN : |(n : ℝ)| ≤ K := by
        have : (n.natAbs : ℝ) ≤ K := by exact_mod_cast le_max_right L n.natAbs
        rwa [Nat.cast_natAbs, Int.cast_abs] at this
      calc |(L : ℝ) * j - n * i| ≤ |(L : ℝ) * j| + |(n : ℝ) * i| := abs_sub _ _
        _ = (L : ℝ) * |(j : ℝ)| + |(n : ℝ)| * |(i : ℝ)| := by
          rw [abs_mul, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ L)]
        _ ≤ (K : ℝ) * |(j : ℝ)| + (K : ℝ) * |(i : ℝ)| := by
          gcongr
        _ = (K : ℝ) * (|(i : ℝ)| + |(j : ℝ)|) := by ring
    have h' : (m : ℝ) ≤ (rN m R i j : ℝ) * ((r : ℝ) * K * (|(i : ℝ)| + |(j : ℝ)|)) := by
      have e : |(((r : ℤ) * (rN m R i j : ℤ) * ((L : ℤ) * j - n * i) : ℤ) : ℝ)| =
          (r : ℝ) * (rN m R i j : ℝ) * |(((L : ℤ) * j - n * i : ℤ) : ℝ)| := by
        push_cast
        rw [abs_mul, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ r),
          abs_of_nonneg (by positivity : (0 : ℝ) ≤ (rN m R i j : ℝ))]
      rw [e] at h
      have h0 : 0 ≤ (r : ℝ) * (rN m R i j : ℝ) := by positivity
      nlinarith [mul_le_mul_of_nonneg_left hLj h0]
    have hQ : 0 ≤ (r : ℝ) * K * (|(i : ℝ)| + |(j : ℝ)|) := by positivity
    refine (l11_inv_sqrt hmR hr' hQ h').trans ((hshrink _ hQ).trans ?_)
    apply div_le_div_of_nonneg_right _ hM0.le
    have e : √((r : ℝ) * K * (|(i : ℝ)| + |(j : ℝ)|)) = √((r * K : ℕ) : ℝ) * √(|(i : ℝ)| + |(j : ℝ)|) := by
      rw [← Real.sqrt_mul (by positivity), Nat.cast_mul]
    rw [e]
    apply mul_le_mul_of_nonneg_left _ (Real.sqrt_nonneg _)
    -- √(a + b) ≤ √a + √b
    rw [Real.sqrt_le_left (by positivity)]
    nlinarith [Real.sq_sqrt (abs_nonneg (i : ℝ)), Real.sq_sqrt (abs_nonneg (j : ℝ)),
      Real.sqrt_nonneg |(i : ℝ)|, Real.sqrt_nonneg |(j : ℝ)|]

end F12S.R9
