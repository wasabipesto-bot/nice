import R6Check69SoundG

/-!
# Round 6, leg 10 (builder D): soundness of the row checker, part H: N5 (a), the cost sums

Core forms with `Z₀` and its facts as explicit parameters (for round 7, builder F).
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

theorem ipi2_pos : 0 < ipi2.2 := by unfold ipi2; simp only [eM]; norm_num [piLoN]

theorem qv_ipi2 : ((qv ipi2 : ℚ) : ℝ) = (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ 2 := by
  unfold qv ipi2; simp only [eM]; push_cast; ring

theorem Icc_eq_Ico (n : ℕ) : Icc 1 n = Ico 1 (1 + n) := by ext x; simp; omega

/-- the mass `2 Σ_{j ≤ 4096} |coef j| + 2/(π² h 4096)` against `massU` -/
theorem massU_ge (t : Tab69) (ft : TabFacts t) (hhn : 0 < t.hn) (hhd : 0 < t.hd) :
    2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((j : ℕ) : ℤ)| +
        2 / (π ^ 2 * ((t.hn : ℝ) / t.hd) * ((4096 : ℕ) : ℝ)) ≤ ((qv (massU t) : ℚ) : ℝ) := by
  have Dp := Dr_pos
  have hs : ∑ j ∈ Icc (1 : ℕ) 4096, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((j : ℕ) : ℤ)| ≤
      (t.xs.sum : ℝ) / (D : ℕ) := by
    rw [Icc_eq_Ico, ← ft.len]
    exact sum_le_list (fun j => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((j : ℕ) : ℤ)|) _ Dp t.xs 1
      (fun i hi => ft.col i hi)
  have hpi := inv_pi_pow_le 2
  have hh : (0 : ℝ) < (t.hn : ℝ) / t.hd := by
    have : (0 : ℝ) < t.hn := by exact_mod_cast hhn
    have : (0 : ℝ) < t.hd := by exact_mod_cast hhd
    positivity
  have htail : 2 / (π ^ 2 * ((t.hn : ℝ) / t.hd) * ((4096 : ℕ) : ℝ)) ≤
      (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ 2 * (2 * (t.hd : ℝ) / ((t.hn : ℝ) * 4096)) := by
    have e : 2 / (π ^ 2 * ((t.hn : ℝ) / t.hd) * ((4096 : ℕ) : ℝ)) = (1 / π ^ 2) * (2 * (t.hd : ℝ) / ((t.hn : ℝ) * 4096)) := by
      have : (t.hd : ℝ) ≠ 0 := by exact_mod_cast hhd.ne'
      field_simp; push_cast; ring
    rw [e]; gcongr
  have hv : ((qv (massU t) : ℚ) : ℝ) = 2 * (t.sx : ℝ) / (D : ℕ) +
      (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ 2 * (2 * (t.hd : ℝ) / ((t.hn : ℝ) * 4096)) := by
    unfold massU
    rw [qv_add (by norm_num [D]) (qmul_pos ipi2_pos (by simp only [eM]; positivity)), qv_mul]
    push_cast
    rw [qv_ipi2]
    unfold qv; simp only [eM]; push_cast; ring
  rw [hv, ft.sx, mul_div_assoc]
  linarith

/-- `axSum` against a `Finset` sum -/
theorem axSum_ge (F : ℕ → ℝ) (e s : ℕ) :
    ∀ (la lq : List ℕ) (j0 : ℕ), la.length ≤ lq.length →
      (∀ k (ha : k < la.length) (hq : k < lq.length),
        F (j0 + k) ≤ ((la[k] : ℝ) / (D : ℕ)) * max 0 (((lq[k] : ℝ) * e - s) / ((D : ℕ) : ℝ) ^ 2)) →
      ∑ k ∈ Ico j0 (j0 + la.length), F k ≤ (axSum la lq e s : ℝ) / ((D : ℕ) : ℝ) ^ 3 := by
  intro la
  induction la with
  | nil => intro lq j0 _ _; simp [axSum]
  | cons x la ih =>
    intro lq j0 hlen h
    match lq, hlen with
    | z :: lq, hlen =>
      have h0 := h 0 (by simp) (by simp)
      rw [List.length_cons, show j0 + (la.length + 1) = (j0 + 1) + la.length by ring,
        Finset.sum_eq_sum_Ico_succ_bot (by omega)]
      have h1 := ih lq (j0 + 1) (by simp at hlen; omega) (fun k hk hq => by
        have := h (k + 1) (by simp; omega) (by simp; omega)
        simpa [show j0 + (k + 1) = j0 + 1 + k by ring] using this)
      simp only [axSum, eA, eM, eS]
      push_cast
      rw [cast_tsub_eq_max]
      push_cast
      simp only [add_zero, List.getElem_cons_zero] at h0
      have Dp := Dr_pos
      have hm : max 0 (((z : ℝ) * e - s) / ((D : ℕ) : ℝ) ^ 2) = max 0 ((z : ℝ) * e - s) / ((D : ℕ) : ℝ) ^ 2 := by
        rw [← max_div_div_right (by positivity), zero_div]
      have e1 : ((x : ℝ) * max 0 ((z : ℝ) * e - s) + (axSum la lq e s : ℝ)) / ((D : ℕ) : ℝ) ^ 3 =
          (x : ℝ) / (D : ℕ) * (max 0 ((z : ℝ) * e - s) / ((D : ℕ) : ℝ) ^ 2) + (axSum la lq e s : ℝ) / ((D : ℕ) : ℝ) ^ 3 := by
        field_simp
      rw [hm] at h0
      rw [e1]; linarith

/-- the axis sum, core form: `Z₀ > 0` with `1/√Z₀ ≤ iZ/D`, `s = sD/D²` -/
theorem axU_ge (sq : List ℕ) (hsq : sqOK sq = true) (t : Tab69) (ft : TabFacts t) (hhn : 0 < t.hn) (hhd : 0 < t.hd)
    (r : Row69) (Z₀ : ℝ) (hZ : 0 < Z₀) (hiZ : 1 / Real.sqrt Z₀ ≤ (r.iZ : ℝ) / (D : ℕ)) (sDv : ℕ) :
    2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((j : ℕ) : ℤ)| *
          max 0 (Real.sqrt ((j : ℝ) / Z₀) - (sDv : ℝ) / ((D : ℕ) : ℝ) ^ 2) +
        4 / (π ^ 2 * ((t.hn : ℝ) / t.hd) * Real.sqrt ((4096 : ℕ) : ℝ)) / Real.sqrt Z₀ ≤
      ((qv (axU sq t r sDv) : ℚ) : ℝ) := by
  have Dp := Dr_pos
  unfold sqOK at hsq
  simp only [Bool.and_eq_true, Nat.beq_eq] at hsq
  obtain ⟨hsl, hsq⟩ := hsq
  rw [lenN_eq] at hsl
  have hs : ∑ j ∈ Icc (1 : ℕ) 4096, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((j : ℕ) : ℤ)| *
          max 0 (Real.sqrt ((j : ℝ) / Z₀) - (sDv : ℝ) / ((D : ℕ) : ℝ) ^ 2) ≤
      (axSum t.xs sq r.iZ sDv : ℝ) / ((D : ℕ) : ℝ) ^ 3 := by
    rw [Icc_eq_Ico, ← ft.len]
    apply axSum_ge _ _ _ t.xs sq 1 (by rw [ft.len, hsl])
    intro k ha hq
    have hc := ft.col k ha
    have hsk := sqOKAux_sound sq 1 hsq k hq
    have hiZ0 : 0 ≤ (r.iZ : ℝ) / (D : ℕ) := by positivity
    have hsqrt : Real.sqrt (((1 + k : ℕ) : ℝ) / Z₀) ≤ (sq[k] : ℝ) / (D : ℕ) * ((r.iZ : ℝ) / (D : ℕ)) := by
      rw [Real.sqrt_div' _ hZ.le, div_eq_mul_one_div]
      exact mul_le_mul hsk hiZ (by positivity) (by positivity)
    have hmax : max 0 (Real.sqrt (((1 + k : ℕ) : ℝ) / Z₀) - (sDv : ℝ) / ((D : ℕ) : ℝ) ^ 2) ≤
        max 0 (((sq[k] : ℝ) * r.iZ - sDv) / ((D : ℕ) : ℝ) ^ 2) := by
      apply max_le_max le_rfl
      have e : ((sq[k] : ℝ) * r.iZ - sDv) / ((D : ℕ) : ℝ) ^ 2 =
          (sq[k] : ℝ) / (D : ℕ) * ((r.iZ : ℝ) / (D : ℕ)) - (sDv : ℝ) / ((D : ℕ) : ℝ) ^ 2 := by field_simp
      rw [e]; linarith
    exact mul_le_mul hc hmax (le_max_left _ _) (by positivity)
  have hpi := inv_pi_pow_le 2
  have h64 : Real.sqrt ((4096 : ℕ) : ℝ) = 64 := by
    rw [show ((4096 : ℕ) : ℝ) = 64 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hh : (0 : ℝ) < (t.hn : ℝ) / t.hd := by
    have : (0 : ℝ) < t.hn := by exact_mod_cast hhn
    have : (0 : ℝ) < t.hd := by exact_mod_cast hhd
    positivity
  have htail : 4 / (π ^ 2 * ((t.hn : ℝ) / t.hd) * Real.sqrt ((4096 : ℕ) : ℝ)) / Real.sqrt Z₀ ≤
      (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ 2 * (4 * (t.hd : ℝ) / ((t.hn : ℝ) * 64)) * ((r.iZ : ℝ) / (D : ℕ)) := by
    rw [h64]
    have e : 4 / (π ^ 2 * ((t.hn : ℝ) / t.hd) * 64) / Real.sqrt Z₀ =
        (1 / π ^ 2) * (4 * (t.hd : ℝ) / ((t.hn : ℝ) * 64)) * (1 / Real.sqrt Z₀) := by
      have : (t.hd : ℝ) ≠ 0 := by exact_mod_cast hhd.ne'
      have : Real.sqrt Z₀ ≠ 0 := (Real.sqrt_pos.2 hZ).ne'
      field_simp
    rw [e]
    gcongr
  have hv : ((qv (axU sq t r sDv) : ℚ) : ℝ) = 2 * (axSum t.xs sq r.iZ sDv : ℝ) / ((D : ℕ) : ℝ) ^ 3 +
      (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ 2 * (4 * (t.hd : ℝ) / ((t.hn : ℝ) * 64)) * ((r.iZ : ℝ) / (D : ℕ)) := by
    unfold axU
    rw [forceN_eq, qv_add (by simp only [eP]; norm_num [D])
      (qmul_pos (qmul_pos ipi2_pos (by simp only [eM]; positivity)) (by norm_num [D])), qv_mul, qv_mul]
    push_cast
    rw [qv_ipi2]
    unfold qv; simp only [eM, eP]; push_cast; ring
  rw [hv]
  have : 2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((j : ℕ) : ℤ)| *
          max 0 (Real.sqrt ((j : ℝ) / Z₀) - (sDv : ℝ) / ((D : ℕ) : ℝ) ^ 2) ≤
      2 * (axSum t.xs sq r.iZ sDv : ℝ) / ((D : ℕ) : ℝ) ^ 3 := by
    rw [mul_div_assoc]; linarith
  linarith

end F12S.R6.C69
