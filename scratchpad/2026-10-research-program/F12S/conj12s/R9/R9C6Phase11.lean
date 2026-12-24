import R9C6Phase10

/-!
# Round 9, leg L11, part 11: small facts for the assembly (`R9C6Phase11`)

`R` is unique mod `m` and `rN`, `u₀` depend on `R` mod `m` only; `x_j ≤ 1/(π|j|)`; `Y_l ≤ Y/l²`; the address
weights of the line `Σ_{k=1}^{32} 2x_{kN} ≤ u`; `|coef wR hR (kn)| = xR(kN)`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

theorem l11_R_unique {m x : ℕ} (hco : Nat.Coprime x m) {R R' : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)])
    (hR' : R' * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) : (m : ℤ) ∣ R' - R := by
  have h1 : (m : ℤ) ∣ (R' - R) * (x : ℤ) ^ 2 := by
    have := (Int.ModEq.sub hR' hR)
    have h2 := Int.modEq_iff_dvd.mp this.symm
    convert h2 using 1; ring
  have hc : IsCoprime ((x : ℤ) ^ 2) (m : ℤ) := (Nat.isCoprime_iff_coprime.mpr hco).pow_left
  exact hc.symm.dvd_of_dvd_mul_right h1

theorem l11_gcd_shift (m : ℕ) (a t : ℤ) : Int.gcd (m : ℤ) (a + m * t) = Int.gcd (m : ℤ) a := by
  rw [show a + (m : ℤ) * t = a + t * m by ring, Int.gcd_add_mul_right_right]

theorem l11_rN_congr {m : ℕ} {R R' : ℤ} (h : (m : ℤ) ∣ R' - R) (i j : ℤ) : rN m R' i j = rN m R i j := by
  obtain ⟨t, ht⟩ := h
  unfold rN
  rw [show i + j * R' = (i + j * R) + m * (j * t) by linear_combination j * ht, l11_gcd_shift]

theorem l11_u0_congr {m : ℕ} (hm : 0 < m) {R R' : ℤ} (h : (m : ℤ) ∣ R' - R) (L : ℕ) (n : ℤ) :
    ((((L : ℤ) + n * R') / Int.gcd (m : ℤ) ((L : ℤ) + n * R')) % (rN m R' L n : ℤ)).toNat =
      ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (rN m R L n : ℤ)).toNat := by
  obtain ⟨t, ht⟩ := h
  have e1 : (L : ℤ) + n * R' = ((L : ℤ) + n * R) + m * (n * t) := by linear_combination n * ht
  have hg : Int.gcd (m : ℤ) ((L : ℤ) + n * R') = Int.gcd (m : ℤ) ((L : ℤ) + n * R) := by
    rw [e1, l11_gcd_shift]
  have hr : rN m R' L n = rN m R L n := l11_rN_congr ⟨t, ht⟩ L n
  rw [hg, hr, e1]
  set g := Int.gcd (m : ℤ) ((L : ℤ) + n * R)
  have hgpos : 0 < g := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hm.ne')
  have hgm : (g : ℤ) ∣ m := Int.gcd_dvd_left _ _
  obtain ⟨r', hr'⟩ := hgm
  have hrr : (rN m R L n : ℤ) = r' := by
    unfold rN
    have hgn : g ∣ m := by exact_mod_cast (show (g : ℤ) ∣ m from ⟨r', hr'⟩)
    have : ((m / g : ℕ) : ℤ) = (m : ℤ) / g := by push_cast [Nat.cast_div hgn]; rfl
    show ((m / g : ℕ) : ℤ) = r'
    rw [this, hr']
    exact Int.mul_ediv_cancel_left _ (by exact_mod_cast hgpos.ne')
  have hgz : (g : ℤ) ≠ 0 := by exact_mod_cast hgpos.ne'
  rw [show ((L : ℤ) + n * R) + (m : ℤ) * (n * t) = ((L : ℤ) + n * R) + (n * t * r') * g by rw [hr']; ring,
    Int.add_mul_ediv_right _ _ hgz, hrr, Int.add_mul_emod_self_right]

/-- `x_j ≤ 1/(π|j|)` -/
theorem l11_coef_le {w h : ℝ} (hh : 0 < h) {j : ℤ} (hj : j ≠ 0) : |coef w h j| ≤ 1 / (π * |(j : ℝ)|) := by
  unfold coef
  rw [if_neg hj]
  have hjR : (j : ℝ) ≠ 0 := by exact_mod_cast hj
  have hj0 : 0 < |(j : ℝ)| := abs_pos.mpr hjR
  have hpos : 0 < π ^ 2 * h * (j : ℝ) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hpos, abs_mul]
  have h1 : |Real.sin (π * w * j)| ≤ 1 := Real.abs_sin_le_one _
  have h2 : |Real.sin (π * h * j)| ≤ π * h * |(j : ℝ)| := by
    have := Real.abs_sin_le_abs (x := π * h * j)
    rw [abs_mul, abs_mul, abs_of_pos Real.pi_pos, abs_of_pos hh] at this; exact this
  rw [div_le_div_iff₀ hpos (by positivity)]
  have hj2 : (j : ℝ) ^ 2 = |(j : ℝ)| ^ 2 := (sq_abs _).symm
  rw [hj2]
  calc |Real.sin (π * w * j)| * |Real.sin (π * h * j)| * (π * |(j : ℝ)|)
      ≤ 1 * (π * h * |(j : ℝ)|) * (π * |(j : ℝ)|) := by
        gcongr
    _ = 1 * (π ^ 2 * h * |(j : ℝ)| ^ 2) := by ring

/-- `Y_l ≤ Y/l²` at `a = aTL` -/
theorem l11_Y_le {l : ℤ} (hl : l ≠ 0) : Ycoef aTL l ≤ LayerI.C62.YR / (l : ℝ) ^ 2 := by
  have h := (Ycoef_bounds l11_aTL_pos (by unfold aTL; norm_num) hl).2
  refine h.trans (le_of_eq ?_)
  unfold LayerI.C62.YR
  rw [l11_aR_eq]
  have : (l : ℝ) ≠ 0 := by exact_mod_cast hl
  field_simp

/-- the address weight of the line mode `k(L, n)`, `k ≥ 1`, is layer I's `xR(kN)` -/
theorem l11_xR_eq {k : ℕ} (hk : 1 ≤ k) {n : ℤ} (hn : n ≠ 0) :
    |coef LayerI.C62.wR LayerI.C62.hR ((k : ℤ) * n)| = LayerI.C62.xR (k * n.natAbs) := by
  have hkn : 1 ≤ k * n.natAbs := Nat.one_le_iff_ne_zero.mpr (by positivity)
  have hh : (0 : ℝ) < LayerI.C62.hR := by unfold LayerI.C62.hR; norm_num
  have e0 : ∀ j : ℤ, |coef LayerI.C62.wR LayerI.C62.hR j| = |coef LayerI.C62.wR LayerI.C62.hR (|j|)| := by
    intro j
    rcases abs_cases j with ⟨h1, _⟩ | ⟨h1, _⟩
    · rw [h1]
    · rw [h1, coef_even]
  have e1 : |(k : ℤ) * n| = ((k * n.natAbs : ℕ) : ℤ) := by
    push_cast; rw [abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ k)]
  rw [e0, e1, ← F12S.R8.S.xc_eq _ _ hh hkn]
  rfl

/-- `Σ_{k=1}^{32} 2x_{kN} ≤ u` -/
theorem l11_line_weights {w h : ℝ} (hh : 0 < h) {N : ℕ} (hN : 1 ≤ N) :
    ∑ k ∈ Icc (1 : ℕ) 32, 2 * |coef w h ((k * N : ℕ) : ℤ)| ≤ ∑' j : ℤ, if j = 0 then 0 else |coef w h j| := by
  rw [even_split (fun n : ℤ => |coef w h n|) (fun n => coef_even w h n) (fun n => abs_nonneg _)
    (coef_summable hh) (32 * N)]
  have htail : 0 ≤ ∑' n : ℤ, (if ((32 * N : ℕ) : ℤ) < |n| then |coef w h n| else 0) :=
    tsum_nonneg (fun n => by split_ifs; exact abs_nonneg _; exact le_rfl)
  have hsub : ∑ k ∈ Icc (1 : ℕ) 32, |coef w h ((k * N : ℕ) : ℤ)| ≤ ∑ j ∈ Icc (1 : ℕ) (32 * N), |coef w h (j : ℤ)| := by
    have hinj : Set.InjOn (fun k : ℕ => k * N) (Icc (1 : ℕ) 32 : Set ℕ) := by
      intro a _ b _ hab; exact Nat.eq_of_mul_eq_mul_right (by omega) hab
    rw [← sum_image (f := fun j : ℕ => |coef w h (j : ℤ)|) hinj]
    apply sum_le_sum_of_subset_of_nonneg
    · intro j hj
      simp only [mem_image, mem_Icc] at hj ⊢
      obtain ⟨k, ⟨hk1, hk2⟩, rfl⟩ := hj
      constructor <;> nlinarith
    · intro _ _ _; exact abs_nonneg _
  rw [← mul_sum]
  linarith

end F12S.R9
