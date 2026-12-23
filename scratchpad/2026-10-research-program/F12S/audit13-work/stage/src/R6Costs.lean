import R6Trap
import R6Arith
import R6LayerDefs

/-!
# Round 6, leg 6: baseline, axes, rank three, the far and tail line bounds (`R6Costs`)

Statements D1 `rho_split`, D2 `S_mono`, D4 `axis_le` (proved as `axis_le'`, see `NOTES-B.md`: two hypotheses
added), F1 `rank_three`, G2 `far_line`, G3 `line_tail` of the sketch `F12S/sketch/round6/R6Layer.lean`, same names
and types (namespace `F12S.R6`). The sketch's definitions come from `R6LayerDefs`.
Texts: PG §§2–3, SL (13), NB §§1, 4, divisor-ranks §1.
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false

namespace F12S.R6

open Real Finset F12S

/-! ## D1 -/

/-- D1: `ρ_T(r) ≤ S + [1/√r − s]₊` with `s = S − b₀`, for `r ≤ Zmax`, `S ≥ √Zmax/T`, `b₀ ≥ 1/(4√T)` -/
theorem rho_split {T r Zmax : ℕ} (hT : 0 < T) (hr : 0 < r) (hrZ : r ≤ Zmax) {S b₀ : ℝ}
    (hS : Real.sqrt Zmax / T ≤ S) (hb : 1 / (4 * Real.sqrt T) ≤ b₀) :
    Lumen.Fejer.rho T r ≤ S + max 0 (1 / Real.sqrt r - (S - b₀)) := by
  have hT' : (0 : ℝ) < T := by exact_mod_cast hT
  have hr' : (0 : ℝ) < r := by exact_mod_cast hr
  have hsr : 0 < Real.sqrt r := Real.sqrt_pos.mpr hr'
  have hsT : 0 < Real.sqrt T := Real.sqrt_pos.mpr hT'
  have hmax := le_max_right 0 (1 / Real.sqrt r - (S - b₀))
  have hmax0 := le_max_left 0 (1 / Real.sqrt r - (S - b₀))
  unfold Lumen.Fejer.rho
  split_ifs with hTr
  · have h1 : Real.sqrt r ≤ Real.sqrt Zmax := Real.sqrt_le_sqrt (by exact_mod_cast hrZ)
    have h2 : Real.sqrt r / T ≤ S := le_trans (div_le_div_of_nonneg_right h1 hT'.le) hS
    linarith
  · have hrT : (r : ℝ) < T := by exact_mod_cast (lt_of_not_ge hTr)
    have hsq : Real.sqrt r ≤ Real.sqrt T := Real.sqrt_le_sqrt hrT.le
    have hTT : Real.sqrt T * Real.sqrt T = T := Real.mul_self_sqrt hT'.le
    have h3 : (r : ℝ) * Real.sqrt r * Real.sqrt T ≤ T * Real.sqrt T * Real.sqrt T := by
      apply mul_le_mul_of_nonneg_right _ hsT.le
      exact mul_le_mul hrT.le hsq hsr.le hT'.le
    have h4 : (T : ℝ) * Real.sqrt T * Real.sqrt T = (T : ℝ) ^ 2 := by rw [mul_assoc, hTT]; ring
    have key : (r : ℝ) * Real.sqrt r / (4 * (T : ℝ) ^ 2) ≤ 1 / (4 * Real.sqrt T) := by
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    linarith

/-! ## D2 -/

/-- D2: the per-row constants at `M` dominate those at any `m ≥ M`
(`√(m/e₋)/(⌊fm⌋) ≤ √(M/e₋)/(fM − 1)`, `1/(4√⌊fm⌋) ≤ 1/(4√(fM − 1))`) -/
theorem S_mono {m eLo : ℕ} {f : ℝ} (hm : 16000000 ≤ m) (he : 0 < eLo) (hf : 2 < f * 16000000) :
    Real.sqrt ((m : ℝ) / eLo) / Nat.floor (f * m) ≤ Real.sqrt (16000000 / eLo) / (f * 16000000 - 1) ∧
    1 / (4 * Real.sqrt (Nat.floor (f * m))) ≤ 1 / (4 * Real.sqrt (f * 16000000 - 1)) := by
  have hm' : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hf0 : 0 < f := by nlinarith
  have hfm : f * 16000000 ≤ f * m := by nlinarith
  have hfl : f * m - 1 < (Nat.floor (f * m) : ℝ) := Nat.sub_one_lt_floor _
  have hpos : 0 < f * 16000000 - 1 := by linarith
  have hfl' : f * 16000000 - 1 ≤ (Nat.floor (f * m) : ℝ) := by linarith
  have he' : (0 : ℝ) < eLo := by exact_mod_cast he
  constructor
  · have h1 : Real.sqrt ((m : ℝ) / eLo) / Nat.floor (f * m) ≤ Real.sqrt ((m : ℝ) / eLo) / (f * m - 1) :=
      div_le_div_of_nonneg_left (Real.sqrt_nonneg _) (by linarith) hfl.le
    refine h1.trans ?_
    rw [div_le_div_iff₀ (by linarith) hpos]
    set a := Real.sqrt (m : ℝ) with ha
    set b := Real.sqrt (16000000 : ℝ) with hb
    have ha2 : a ^ 2 = m := Real.sq_sqrt (by positivity)
    have hb2 : b ^ 2 = 16000000 := Real.sq_sqrt (by norm_num)
    have ha0 : 0 ≤ a := Real.sqrt_nonneg _
    have hb0 : 0 ≤ b := Real.sqrt_nonneg _
    have hab : b ≤ a := Real.sqrt_le_sqrt hm'
    have hfab : 0 ≤ 1 + f * a * b := by
      have := mul_nonneg (mul_nonneg hf0.le ha0) hb0; linarith
    have key : a * (f * b ^ 2 - 1) ≤ b * (f * a ^ 2 - 1) := by
      nlinarith [mul_nonneg (sub_nonneg.mpr hab) hfab]
    rw [ha2, hb2] at key
    have hq : 0 < Real.sqrt (eLo : ℝ) := Real.sqrt_pos.mpr he'
    rw [Real.sqrt_div' _ he'.le, Real.sqrt_div' _ he'.le, div_mul_eq_mul_div, div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right key hq.le
  · apply one_div_le_one_div_of_le (by positivity)
    have := Real.sqrt_le_sqrt hfl'
    linarith

/-! ## D4 -/

/-- `1/√r ≤ √(|j|/Z₀)` when `Z₀ ≤ |j|·r`, `Z₀ > 0` -/
theorem alpha_le_of {Z₀ : ℝ} {r : ℕ} {a : ℝ} (hZ0 : 0 < Z₀) (h : Z₀ ≤ a * r) :
    1 / Real.sqrt r ≤ Real.sqrt (a / Z₀) := by
  rcases Nat.eq_zero_or_pos r with hr | hr
  · subst hr; simp
  have hr' : (0 : ℝ) < r := by exact_mod_cast hr
  rw [one_div, ← Real.sqrt_inv]
  apply Real.sqrt_le_sqrt
  rw [inv_eq_one_div, div_le_div_iff₀ hr' hZ0]
  linarith

/-- `√|j| · |coef w h j|` is summable -/
theorem sqrt_coef_summable {w h : ℝ} (hh : 0 < h) :
    Summable (fun j : ℤ => Real.sqrt |(j : ℝ)| * |coef w h j|) := by
  have hs : Summable (fun j : ℤ => 1 / (π ^ 2 * h) * |(j : ℝ)| ^ (-(3 / 2 : ℝ))) :=
    (summable_abs_int_rpow (by norm_num : (1 : ℝ) < 3 / 2)).mul_left _
  refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun j => ?_) hs
  by_cases hj : j = 0
  · subst hj; simp
  have hj' : (0 : ℝ) < |(j : ℝ)| := abs_pos.mpr (Int.cast_ne_zero.mpr hj)
  have hc := coef_abs_le (w := w) hh hj
  have e : |(j : ℝ)| ^ (-(3 / 2 : ℝ)) = Real.sqrt |(j : ℝ)| / (j : ℝ) ^ 2 := by
    rw [show (-(3 / 2 : ℝ)) = (1 / 2 : ℝ) - 2 by norm_num, Real.rpow_sub hj', Real.sqrt_eq_rpow,
      show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast, sq_abs]
  rw [e]
  calc Real.sqrt |(j : ℝ)| * |coef w h j| ≤ Real.sqrt |(j : ℝ)| * (1 / (π ^ 2 * h * (j : ℝ) ^ 2)) :=
        mul_le_mul_of_nonneg_left hc (Real.sqrt_nonneg _)
    _ = 1 / (π ^ 2 * h) * (Real.sqrt |(j : ℝ)| / (j : ℝ) ^ 2) := by
        field_simp

/-- the one-axis series of D4 is summable -/
theorem axis_series_summable {w h : ℝ} (hh : 0 < h) {Z₀ : ℝ} (hZ0 : 0 < Z₀) (s : ℝ) :
    Summable (fun j : ℤ => if j = 0 then 0 else |coef w h j| * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s)) := by
  have hs := ((coef_summable (w := w) hh).mul_left |s|).add
    ((sqrt_coef_summable (w := w) hh).mul_left (1 / Real.sqrt Z₀))
  refine Summable.of_nonneg_of_le (fun j => ?_) (fun j => ?_) hs
  · split_ifs
    · exact le_refl 0
    · positivity
  · split_ifs
    · positivity
    · have h1 : max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s) ≤ |s| + Real.sqrt |(j : ℝ)| / Real.sqrt Z₀ := by
        rw [Real.sqrt_div' _ hZ0.le]
        have := neg_abs_le s
        have : 0 ≤ Real.sqrt |(j : ℝ)| / Real.sqrt Z₀ := by positivity
        apply max_le <;> linarith [abs_nonneg s]
      calc |coef w h j| * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s)
          ≤ |coef w h j| * (|s| + Real.sqrt |(j : ℝ)| / Real.sqrt Z₀) :=
            mul_le_mul_of_nonneg_left h1 (abs_nonneg _)
        _ = |s| * |coef w h j| + 1 / Real.sqrt Z₀ * (Real.sqrt |(j : ℝ)| * |coef w h j|) := by ring

/-- D4 corrected (`NOTES-B.md`): the frozen `axis_le` needs `0 ≤ w`, `0 ≤ p` (the axis weights are `|p|`, `|w|`) -/
theorem axis_le' {Z Z₀ : ℕ} {R : ℤ} (P : Par) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀) (hR : IsCoprime R (Z : ℤ)) (s : ℝ)
    (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) (hw0 : (0 : ℝ) ≤ P.w) (hp0 : (0 : ℝ) ≤ P.p) :
    axisEx P s Z R ≤
      (P.p : ℝ) * ∑' j : ℤ, (if j = 0 then 0 else |coef P.w P.h j| * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s)) +
      (P.w : ℝ) * ∑' i : ℤ, (if i = 0 then 0 else |coef P.p P.c i| * max 0 (Real.sqrt (|(i : ℝ)| / Z₀) - s)) := by
  have hZ0' : (0 : ℝ) < Z₀ := by exact_mod_cast hZ0
  have hZpos : 0 < Z := lt_of_lt_of_le hZ0 hZ
  have hZZ : (Z₀ : ℝ) ≤ Z := by exact_mod_cast hZ
  set aj : ℤ → ℝ := fun j => if j = 0 then 0 else |coef P.w P.h j| * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s)
    with haj
  set bi : ℤ → ℝ := fun i => if i = 0 then 0 else |coef P.p P.c i| * max 0 (Real.sqrt (|(i : ℝ)| / Z₀) - s)
    with hbi
  have haS : Summable aj := axis_series_summable hh hZ0' s
  have hbS : Summable bi := axis_series_summable hc hZ0' s
  set F : ℤ × ℤ → ℝ := fun ij =>
    if ij ≠ 0 ∧ (ij.1 = 0 ∨ ij.2 = 0) then wt P ij * max 0 (alpha Z R ij - s) else 0 with hF
  set G1 : ℤ × ℤ → ℝ := fun ij => if ij.1 = 0 then (P.p : ℝ) * aj ij.2 else 0 with hG1
  set G2 : ℤ × ℤ → ℝ := fun ij => if ij.2 = 0 then (P.w : ℝ) * bi ij.1 else 0 with hG2
  have ginj1 : Function.Injective (fun j : ℤ => ((0 : ℤ), j)) := fun a b h => by simpa using h
  have ginj2 : Function.Injective (fun i : ℤ => (i, (0 : ℤ))) := fun a b h => by simpa using h
  have hsup1 : ∀ ij ∉ Set.range (fun j : ℤ => ((0 : ℤ), j)), G1 ij = 0 := by
    intro ij hij
    have : ij.1 ≠ 0 := fun h0 => hij ⟨ij.2, by ext <;> simp [h0]⟩
    simp [hG1, this]
  have hsup2 : ∀ ij ∉ Set.range (fun i : ℤ => (i, (0 : ℤ))), G2 ij = 0 := by
    intro ij hij
    have : ij.2 ≠ 0 := fun h0 => hij ⟨ij.1, by ext <;> simp [h0]⟩
    simp [hG2, this]
  have hc1 : G1 ∘ (fun j : ℤ => ((0 : ℤ), j)) = fun j => (P.p : ℝ) * aj j := by
    funext j; simp [hG1]
  have hc2 : G2 ∘ (fun i : ℤ => (i, (0 : ℤ))) = fun i => (P.w : ℝ) * bi i := by
    funext i; simp [hG2]
  have hG1S : Summable G1 := by
    rw [← Function.Injective.summable_iff ginj1 hsup1, hc1]; exact haS.mul_left _
  have hG2S : Summable G2 := by
    rw [← Function.Injective.summable_iff ginj2 hsup2, hc2]; exact hbS.mul_left _
  have hG1t : ∑' ij, G1 ij = (P.p : ℝ) * ∑' j, aj j := by
    rw [← Function.Injective.tsum_eq ginj1 (fun ij hij => by_contra fun h => hij (hsup1 ij h))]
    rw [← tsum_mul_left]; rfl
  have hG2t : ∑' ij, G2 ij = (P.w : ℝ) * ∑' i, bi i := by
    rw [← Function.Injective.tsum_eq ginj2 (fun ij hij => by_contra fun h => hij (hsup2 ij h))]
    rw [← tsum_mul_left]; rfl
  have haj0 : ∀ j, 0 ≤ aj j := fun j => by simp only [haj]; split_ifs <;> positivity
  have hbi0 : ∀ i, 0 ≤ bi i := fun i => by simp only [hbi]; split_ifs <;> positivity
  have hF0 : ∀ ij, 0 ≤ F ij := fun ij => by
    simp only [hF]; split_ifs
    · unfold wt; positivity
    · exact le_refl 0
  have hFG : ∀ ij, F ij ≤ G1 ij + G2 ij := by
    rintro ⟨i, j⟩
    simp only [hF, hG1, hG2]
    by_cases hi : i = 0 <;> by_cases hj : j = 0
    · subst hi; subst hj; simp [haj, hbi]
    · -- i = 0, j ≠ 0
      subst hi
      have hne : ((0 : ℤ), j) ≠ 0 := fun h => hj (by simpa using congrArg Prod.snd h)
      rw [if_pos ⟨hne, Or.inl rfl⟩, if_pos rfl, if_neg hj, add_zero]
      simp only [haj, if_neg hj]
      unfold wt alpha
      have hax := (axis_den hZpos hR hj).1
      have hal : 1 / Real.sqrt (rN Z R 0 j) ≤ Real.sqrt (|(j : ℝ)| / Z₀) :=
        alpha_le_of hZ0' (le_trans hZZ hax)
      have hc0 : |coef P.p P.c 0| = P.p := by simp [coef, abs_of_nonneg hp0]
      simp only [hc0]
      have := max_le_max (le_refl (0 : ℝ)) (sub_le_sub_right hal s)
      calc (P.p : ℝ) * |coef P.w P.h j| * max 0 (1 / Real.sqrt (rN Z R 0 j) - s)
          ≤ (P.p : ℝ) * |coef P.w P.h j| * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s) :=
            mul_le_mul_of_nonneg_left this (by positivity)
        _ = _ := by ring
    · -- j = 0, i ≠ 0
      subst hj
      have hne : (i, (0 : ℤ)) ≠ 0 := fun h => hi (by simpa using congrArg Prod.fst h)
      rw [if_pos ⟨hne, Or.inr rfl⟩, if_neg hi, if_pos rfl, zero_add]
      simp only [hbi, if_neg hi]
      unfold wt alpha
      have hax := (axis_den hZpos hR hi).2
      have hal : 1 / Real.sqrt (rN Z R i 0) ≤ Real.sqrt (|(i : ℝ)| / Z₀) :=
        alpha_le_of hZ0' (le_trans hZZ hax)
      have hc0 : |coef P.w P.h 0| = P.w := by simp [coef, abs_of_nonneg hw0]
      simp only [hc0]
      have := max_le_max (le_refl (0 : ℝ)) (sub_le_sub_right hal s)
      calc |coef P.p P.c i| * (P.w : ℝ) * max 0 (1 / Real.sqrt (rN Z R i 0) - s)
          ≤ |coef P.p P.c i| * (P.w : ℝ) * max 0 (Real.sqrt (|(i : ℝ)| / Z₀) - s) :=
            mul_le_mul_of_nonneg_left this (by positivity)
        _ = _ := by ring
    · rw [if_neg (by tauto), if_neg hi, if_neg hj, add_zero]
  have hFS : Summable F := Summable.of_nonneg_of_le hF0 hFG (hG1S.add hG2S)
  calc axisEx P s Z R = ∑' ij, F ij := rfl
    _ ≤ ∑' ij, (G1 ij + G2 ij) := Summable.tsum_le_tsum hFG hFS (hG1S.add hG2S)
    _ = ∑' ij, G1 ij + ∑' ij, G2 ij := Summable.tsum_add hG1S hG2S
    _ = _ := by rw [hG1t, hG2t]

/-! ## F1 -/

/-- F1 (divisor-ranks §1; contributed `Lumen.Ranks.rankThree`, NOT in the package: re-proved here) -/
theorem rank_three {Z : ℕ} (hZ : 0 < Z) (y₁ y₂ y₃ B : ℤ) (h12 : y₁ < y₂) (h23 : y₂ < y₃) (hB : y₃ - y₁ ≤ B) :
    4 * ((Int.gcd (Z : ℤ) y₁ : ℤ) * Int.gcd (Z : ℤ) y₂ * Int.gcd (Z : ℤ) y₃) ≤ (Z : ℤ) * B ^ 3 := by
  have hZ' : (Z : ℤ) ≠ 0 := by exact_mod_cast hZ.ne'
  have hg1Z : Int.gcd (Z : ℤ) y₁ ∣ Z := Int.ofNat_dvd.mp (Int.gcd_dvd_left _ _)
  have hg2Z : Int.gcd (Z : ℤ) y₂ ∣ Z := Int.ofNat_dvd.mp (Int.gcd_dvd_left _ _)
  have hg3Z : Int.gcd (Z : ℤ) y₃ ∣ Z := Int.ofNat_dvd.mp (Int.gcd_dvd_left _ _)
  have hg1y : (Int.gcd (Z : ℤ) y₁ : ℤ) ∣ y₁ := Int.gcd_dvd_right _ _
  have hg2y : (Int.gcd (Z : ℤ) y₂ : ℤ) ∣ y₂ := Int.gcd_dvd_right _ _
  have hg3y : (Int.gcd (Z : ℤ) y₃ : ℤ) ∣ y₃ := Int.gcd_dvd_right _ _
  have hg1p : 0 < Int.gcd (Z : ℤ) y₁ := Int.gcd_pos_of_ne_zero_left _ hZ'
  generalize Int.gcd (Z : ℤ) y₁ = g1 at *
  generalize Int.gcd (Z : ℤ) y₂ = g2 at *
  generalize Int.gcd (Z : ℤ) y₃ = g3 at *
  -- the product bound g₁g₂g₃ ≤ G₁₂·G₁₃·G₂₃·Z
  have hprod : g1 * g2 * g3 ≤ Nat.gcd g1 g2 * Nat.gcd g1 g3 * Nat.gcd g2 g3 * Z := by
    have hl23 : Nat.lcm g2 g3 ∣ Z := Nat.lcm_dvd hg2Z hg3Z
    have hl : Nat.lcm g1 (Nat.lcm g2 g3) ∣ Z := Nat.lcm_dvd hg1Z hl23
    have hlZ : Nat.lcm g1 (Nat.lcm g2 g3) ≤ Z := Nat.le_of_dvd hZ hl
    have e1 : Nat.gcd g2 g3 * Nat.lcm g2 g3 = g2 * g3 := Nat.gcd_mul_lcm g2 g3
    have e2 : Nat.gcd g1 (Nat.lcm g2 g3) * Nat.lcm g1 (Nat.lcm g2 g3) = g1 * Nat.lcm g2 g3 :=
      Nat.gcd_mul_lcm _ _
    have hd : Nat.gcd g1 (Nat.lcm g2 g3) ∣ Nat.gcd g1 g2 * Nat.gcd g1 g3 :=
      (Nat.gcd_dvd_gcd_of_dvd_right g1 (Nat.lcm_dvd (dvd_mul_right g2 g3) (dvd_mul_left g3 g2))).trans
        (gcd_mul_dvd_mul_gcd g1 g2 g3)
    have hd' : Nat.gcd g1 (Nat.lcm g2 g3) ≤ Nat.gcd g1 g2 * Nat.gcd g1 g3 :=
      Nat.le_of_dvd (Nat.mul_pos (Nat.gcd_pos_of_pos_left _ hg1p) (Nat.gcd_pos_of_pos_left _ hg1p)) hd
    calc g1 * g2 * g3 = Nat.gcd g2 g3 * (Nat.gcd g1 (Nat.lcm g2 g3) * Nat.lcm g1 (Nat.lcm g2 g3)) := by
          rw [e2, mul_assoc g1, ← e1]; ring
      _ ≤ Nat.gcd g2 g3 * ((Nat.gcd g1 g2 * Nat.gcd g1 g3) * Z) := by gcongr
      _ = _ := by ring
  -- the pairwise gcds divide the differences
  have hG12 : ((Nat.gcd g1 g2 : ℕ) : ℤ) ≤ y₂ - y₁ := by
    apply Int.le_of_dvd (by linarith)
    exact dvd_sub ((Int.ofNat_dvd.mpr (Nat.gcd_dvd_right g1 g2)).trans hg2y)
      ((Int.ofNat_dvd.mpr (Nat.gcd_dvd_left g1 g2)).trans hg1y)
  have hG13 : ((Nat.gcd g1 g3 : ℕ) : ℤ) ≤ y₃ - y₁ := by
    apply Int.le_of_dvd (by linarith)
    exact dvd_sub ((Int.ofNat_dvd.mpr (Nat.gcd_dvd_right g1 g3)).trans hg3y)
      ((Int.ofNat_dvd.mpr (Nat.gcd_dvd_left g1 g3)).trans hg1y)
  have hG23 : ((Nat.gcd g2 g3 : ℕ) : ℤ) ≤ y₃ - y₂ := by
    apply Int.le_of_dvd (by linarith)
    exact dvd_sub ((Int.ofNat_dvd.mpr (Nat.gcd_dvd_right g2 g3)).trans hg3y)
      ((Int.ofNat_dvd.mpr (Nat.gcd_dvd_left g2 g3)).trans hg2y)
  have hprodZ : (g1 : ℤ) * g2 * g3 ≤ (Nat.gcd g1 g2 : ℤ) * Nat.gcd g1 g3 * Nat.gcd g2 g3 * Z := by
    exact_mod_cast hprod
  have ha0 : (0 : ℤ) ≤ ((Nat.gcd g1 g2 : ℕ) : ℤ) := by positivity
  have hb0 : (0 : ℤ) ≤ ((Nat.gcd g1 g3 : ℕ) : ℤ) := by positivity
  have hc0 : (0 : ℤ) ≤ ((Nat.gcd g2 g3 : ℕ) : ℤ) := by positivity
  generalize ((Nat.gcd g1 g2 : ℕ) : ℤ) = a at *
  generalize ((Nat.gcd g1 g3 : ℕ) : ℤ) = b at *
  generalize ((Nat.gcd g2 g3 : ℕ) : ℤ) = c at *
  have hd1 : 0 < y₂ - y₁ := by linarith
  have hd2 : 0 < y₃ - y₂ := by linarith
  have hd3 : 0 < y₃ - y₁ := by linarith
  have h1 : a * b * c ≤ (y₂ - y₁) * (y₃ - y₁) * (y₃ - y₂) :=
    mul_le_mul (mul_le_mul hG12 hG13 hb0 hd1.le) hG23 hc0 (mul_nonneg hd1.le hd3.le)
  have h2 : 4 * ((y₂ - y₁) * (y₃ - y₂)) ≤ (y₃ - y₁) ^ 2 := by nlinarith [sq_nonneg ((y₂ - y₁) - (y₃ - y₂))]
  have h2' := mul_le_mul_of_nonneg_right h2 hd3.le
  have h3 : (y₃ - y₁) ^ 3 ≤ B ^ 3 := pow_le_pow_left₀ hd3.le hB 3
  have h4 : 4 * (a * b * c) ≤ B ^ 3 := by nlinarith
  have hZ0 : (0 : ℤ) ≤ Z := by positivity
  have h5 := mul_le_mul_of_nonneg_right h4 hZ0
  nlinarith

/-! ## G2, G3 -/

/-- `|coef w h n| ≤ 1/(π|n|)` (from `|sin(πhn)| ≤ πh|n|`) -/
theorem coef_abs_le_inv {w h : ℝ} (hh : 0 < h) {n : ℤ} (hn : n ≠ 0) :
    |coef w h n| ≤ 1 / (π * |(n : ℝ)|) := by
  have hn' : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn
  have hna : 0 < |(n : ℝ)| := abs_pos.mpr hn'
  have hD : 0 < π ^ 2 * h * (n : ℝ) ^ 2 := by positivity
  rw [coef, if_neg hn, abs_div, abs_of_pos hD, abs_mul, div_le_div_iff₀ hD (by positivity)]
  have h1 := abs_sin_le_one (π * w * n)
  have h2 := Real.abs_sin_le_abs (x := π * h * n)
  have e : |π * h * (n : ℝ)| = π * h * |(n : ℝ)| := by
    rw [abs_mul, abs_mul, abs_of_pos pi_pos, abs_of_pos hh]
  rw [e] at h2
  have h3 : |Real.sin (π * w * n)| * |Real.sin (π * h * n)| ≤ π * h * |(n : ℝ)| := by
    calc _ ≤ 1 * (π * h * |(n : ℝ)|) := mul_le_mul h1 h2 (abs_nonneg _) zero_le_one
      _ = _ := one_mul _
  have hn2 : (n : ℝ) ^ 2 = |(n : ℝ)| * |(n : ℝ)| := by rw [← sq, sq_abs]
  rw [hn2]
  have h4 := mul_le_mul_of_nonneg_right h3 (by positivity : (0 : ℝ) ≤ π * |(n : ℝ)|)
  nlinarith

theorem sqrt_le_self' {K : ℝ} (hK : 1 ≤ K) : Real.sqrt K ≤ K := by
  have : Real.sqrt K ≤ Real.sqrt (K ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
  rwa [Real.sqrt_sq (by linarith)] at this

/-- `Σ_{k ≥ 0} 1/(k+1)² = π²/6` -/
theorem hasSum_inv_succ_sq : HasSum (fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 2) (π ^ 2 / 6) := by
  have := (hasSum_nat_add_iff' 1).mpr hasSum_zeta_two
  convert this using 1
  · funext k; push_cast; ring
  · simp

/-- G2 (PG §3 first sentence): directions with `L > I` or `N > I` pay at most `10/(3π³·min(h,c)·(I+1)²)` -/
theorem far_line (P : Par) (I : ℕ) (L : ℕ) (n : ℤ) (hfar : I < L ∨ (I : ℤ) < |n|) (hL : 1 ≤ L) (hn : n ≠ 0)
    (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) :
    2 * ∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * |coef P.w P.h (((k : ℤ) + 1) * n)| *
      |coef P.p P.c (((k : ℤ) + 1) * L)| ≤ 10 / (3 * π ^ 3 * min (P.h : ℝ) P.c * ((I : ℝ) + 1) ^ 2) := by
  set mn := min (P.h : ℝ) P.c with hmndef
  have hmn : 0 < mn := lt_min hh hc
  have hmh : mn ≤ P.h := min_le_left _ _
  have hmc : mn ≤ P.c := min_le_right _ _
  set C := 1 / (π ^ 3 * mn * ((I : ℝ) + 1) ^ 2) with hCdef
  have hC : 0 ≤ C := by positivity
  have hLr : (1 : ℝ) ≤ L := by exact_mod_cast hL
  have hnr : (1 : ℝ) ≤ |(n : ℝ)| := by
    have : (1 : ℤ) ≤ |n| := Int.one_le_abs hn
    rw [← Int.cast_abs]; exact_mod_cast this
  have hI0 : (0 : ℝ) < (I : ℝ) + 1 := by positivity
  set t : ℕ → ℝ := fun k => Real.sqrt ((k : ℝ) + 1) * |coef P.w P.h (((k : ℤ) + 1) * n)| *
      |coef P.p P.c (((k : ℤ) + 1) * L)| with htdef
  have ht0 : ∀ k, 0 ≤ t k := fun k => by positivity
  have hbound : ∀ k, t k ≤ C * (1 / ((k : ℝ) + 1) ^ 2) := by
    intro k
    have hK : (1 : ℝ) ≤ (k : ℝ) + 1 := by have := Nat.cast_nonneg (α := ℝ) k; linarith
    have hK0 : (0 : ℝ) < (k : ℝ) + 1 := by linarith
    have hsK := sqrt_le_self' hK
    have hm1 : ((k : ℤ) + 1) * n ≠ 0 := mul_ne_zero (by omega) hn
    have hm2 : ((k : ℤ) + 1) * (L : ℤ) ≠ 0 := mul_ne_zero (by omega) (by exact_mod_cast (by omega : L ≠ 0))
    have c1 : (((((k : ℤ) + 1) * n : ℤ)) : ℝ) = ((k : ℝ) + 1) * n := by push_cast; ring
    have c2 : (((((k : ℤ) + 1) * (L : ℤ) : ℤ)) : ℝ) = ((k : ℝ) + 1) * L := by push_cast; ring
    have key : ∀ X Y : ℝ, |coef P.w P.h (((k : ℤ) + 1) * n)| ≤ X → |coef P.p P.c (((k : ℤ) + 1) * L)| ≤ Y →
        ((k : ℝ) + 1) * X * Y = C * (1 / ((k : ℝ) + 1) ^ 2) → t k ≤ C * (1 / ((k : ℝ) + 1) ^ 2) := by
      intro X Y hX hY hXY
      have hX0 : 0 ≤ X := le_trans (abs_nonneg _) hX
      rw [← hXY]
      exact mul_le_mul (mul_le_mul hsK hX (abs_nonneg _) hK0.le) hY (abs_nonneg _) (by positivity)
    rcases hfar with hfar | hfar
    · -- L ≥ I + 1
      have hLI : (I : ℝ) + 1 ≤ L := by exact_mod_cast hfar
      apply key (1 / (π * ((k : ℝ) + 1))) (1 / (π ^ 2 * mn * ((k : ℝ) + 1) ^ 2 * ((I : ℝ) + 1) ^ 2))
      · refine (coef_abs_le_inv hh hm1).trans ?_
        rw [c1, abs_mul, abs_of_pos hK0]
        apply one_div_le_one_div_of_le (by positivity)
        have := mul_le_mul_of_nonneg_left hnr (by positivity : (0 : ℝ) ≤ π * ((k : ℝ) + 1))
        linarith
      · refine (coef_abs_le hc (by exact_mod_cast hm2 : (((k : ℤ) + 1) * L) ≠ 0)).trans ?_
        have c2' : ((((k : ℤ) + 1) * (L : ℤ) : ℤ) : ℝ) = ((k : ℝ) + 1) * L := c2
        push_cast
        apply one_div_le_one_div_of_le (by positivity)
        have hL2 : ((I : ℝ) + 1) ^ 2 ≤ (L : ℝ) ^ 2 := pow_le_pow_left₀ hI0.le hLI 2
        calc π ^ 2 * mn * ((k : ℝ) + 1) ^ 2 * ((I : ℝ) + 1) ^ 2
            ≤ π ^ 2 * P.c * ((k : ℝ) + 1) ^ 2 * (L : ℝ) ^ 2 := by gcongr
          _ = π ^ 2 * P.c * (((k : ℝ) + 1) * L) ^ 2 := by ring
      · rw [hCdef]; field_simp; try ring
    · -- |n| ≥ I + 1
      have hnI : (I : ℝ) + 1 ≤ |(n : ℝ)| := by
        rw [← Int.cast_abs]; exact_mod_cast hfar
      apply key (1 / (π ^ 2 * mn * ((k : ℝ) + 1) ^ 2 * ((I : ℝ) + 1) ^ 2)) (1 / (π * ((k : ℝ) + 1)))
      · refine (coef_abs_le hh hm1).trans ?_
        rw [c1]
        apply one_div_le_one_div_of_le (by positivity)
        have hn2 : ((I : ℝ) + 1) ^ 2 ≤ (n : ℝ) ^ 2 := by
          rw [← sq_abs (n : ℝ)]; exact pow_le_pow_left₀ hI0.le hnI 2
        calc π ^ 2 * mn * ((k : ℝ) + 1) ^ 2 * ((I : ℝ) + 1) ^ 2
            ≤ π ^ 2 * P.h * ((k : ℝ) + 1) ^ 2 * (n : ℝ) ^ 2 := by gcongr
          _ = π ^ 2 * P.h * (((k : ℝ) + 1) * n) ^ 2 := by ring
      · refine (coef_abs_le_inv hc hm2).trans ?_
        rw [c2, abs_mul, abs_of_pos hK0, abs_of_pos (by linarith : (0 : ℝ) < L)]
        apply one_div_le_one_div_of_le (by positivity)
        have := mul_le_mul_of_nonneg_left hLr (by positivity : (0 : ℝ) ≤ π * ((k : ℝ) + 1))
        linarith
      · rw [hCdef]; field_simp; try ring
  have hS2 : Summable (fun k : ℕ => C * (1 / ((k : ℝ) + 1) ^ 2)) := hasSum_inv_succ_sq.summable.mul_left C
  have htS : Summable t := Summable.of_nonneg_of_le ht0 hbound hS2
  have hle : ∑' k, t k ≤ C * (π ^ 2 / 6) := by
    calc ∑' k, t k ≤ ∑' k : ℕ, C * (1 / ((k : ℝ) + 1) ^ 2) := Summable.tsum_le_tsum hbound htS hS2
      _ = C * (π ^ 2 / 6) := by rw [tsum_mul_left, hasSum_inv_succ_sq.tsum_eq]
  have hpi : π ^ 2 ≤ 10 := by nlinarith [Real.pi_lt_d20, pi_pos]
  have htarget : 10 / (3 * π ^ 3 * mn * ((I : ℝ) + 1) ^ 2) = C * (10 / 3) := by
    rw [hCdef]; field_simp
  show 2 * ∑' k, t k ≤ _
  rw [htarget]
  nlinarith

/-- G3 (PG §3, the tail through 64): for the box directions, the series up to 64 plus the integral tail -/
theorem line_tail (P : Par) (L : ℕ) (n : ℤ) (hL : 1 ≤ L) (hn : n ≠ 0)
    (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) :
    ∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * |coef P.w P.h (((k : ℤ) + 1) * n)| * |coef P.p P.c (((k : ℤ) + 1) * L)| ≤
      ∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * |coef P.w P.h ((k : ℤ) * n)| * |coef P.p P.c ((k : ℤ) * L)| +
        4 / (5 * π ^ 4 * (P.h : ℝ) * P.c * ((L : ℝ) * |(n : ℝ)|) ^ 2 * 64 ^ 2 * 8) := by
  set f : ℕ → ℝ := fun k => Real.sqrt (k : ℝ) * |coef P.w P.h ((k : ℤ) * n)| * |coef P.p P.c ((k : ℤ) * L)|
    with hfdef
  set t : ℕ → ℝ := fun k => Real.sqrt ((k : ℝ) + 1) * |coef P.w P.h (((k : ℤ) + 1) * n)| *
      |coef P.p P.c (((k : ℤ) + 1) * L)| with htdef
  have htf : ∀ k, t k = f (k + 1) := fun k => by simp only [htdef, hfdef]; push_cast; ring_nf
  have ht0 : ∀ k, 0 ≤ t k := fun k => by positivity
  have hLr : (0 : ℝ) < L := by exact_mod_cast (by omega : 0 < L)
  have hna : 0 < |(n : ℝ)| := abs_pos.mpr (Int.cast_ne_zero.mpr hn)
  set D0 : ℝ := 1 / (π ^ 4 * P.h * P.c * ((L : ℝ) * |(n : ℝ)|) ^ 2) with hD0
  have hD0p : 0 ≤ D0 := by positivity
  set u : ℕ → ℝ := fun k => 1 / ((k : ℝ) * ((k : ℝ) + 1)) with hudef
  -- the head
  have hhead : ∑ k ∈ range 64, t k = ∑ k ∈ Icc (1 : ℕ) 64, f k := by
    rw [show Icc (1 : ℕ) 64 = Ico (0 + 1) (64 + 1) from rfl, ← Finset.sum_Ico_add', ← Finset.range_eq_Ico]
    exact Finset.sum_congr rfl (fun k _ => htf k)
  -- one tail term
  have hterm : ∀ x : ℕ, t (64 + x) ≤ D0 / 16 * (u (64 + x) - u (64 + x + 1)) := by
    intro x
    set kk : ℝ := ((64 + x : ℕ) : ℝ) with hkk
    have hkk64 : (64 : ℝ) ≤ kk := by simp [hkk]
    set K : ℝ := kk + 1 with hK
    have hK0 : 0 < K := by linarith
    have hm1 : ((((64 + x : ℕ) : ℤ)) + 1) * n ≠ 0 := mul_ne_zero (by omega) hn
    have hm2 : ((((64 + x : ℕ) : ℤ)) + 1) * (L : ℤ) ≠ 0 :=
      mul_ne_zero (by omega) (by exact_mod_cast (by omega : L ≠ 0))
    have hx := coef_abs_le (w := P.w) hh hm1
    have hy := coef_abs_le (w := P.p) hc hm2
    have c1 : (((((64 + x : ℕ) : ℤ) + 1) * n : ℤ) : ℝ) = K * n := by simp only [hK, hkk]; push_cast; ring
    have c2 : (((((64 + x : ℕ) : ℤ) + 1) * (L : ℤ) : ℤ) : ℝ) = K * L := by simp only [hK, hkk]; push_cast; ring
    rw [c1] at hx; rw [c2] at hy
    have ht : t (64 + x) ≤ Real.sqrt K * (1 / (π ^ 2 * P.h * (K * n) ^ 2)) * (1 / (π ^ 2 * P.c * (K * L) ^ 2)) := by
      simp only [htdef]
      have e : ((64 + x : ℕ) : ℝ) + 1 = K := rfl
      rw [e]
      exact mul_le_mul (mul_le_mul_of_nonneg_left hx (Real.sqrt_nonneg _)) hy (abs_nonneg _)
        (mul_nonneg (Real.sqrt_nonneg _) (by positivity))
    have e2 : Real.sqrt K * (1 / (π ^ 2 * P.h * (K * n) ^ 2)) * (1 / (π ^ 2 * P.c * (K * L) ^ 2)) =
        D0 * (Real.sqrt K / K ^ 4) := by
      rw [hD0]; simp only [mul_pow, sq_abs]; field_simp; try ring
    have hs8 : Real.sqrt K ≤ K / 8 := by
      have : Real.sqrt K ≤ Real.sqrt ((K / 8) ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
      rwa [Real.sqrt_sq (by linarith)] at this
    have hq : Real.sqrt K / K ^ 4 ≤ 1 / 16 * (2 / (kk * K * (kk + 2))) := by
      calc Real.sqrt K / K ^ 4 ≤ (K / 8) / K ^ 4 := div_le_div_of_nonneg_right hs8 (by positivity)
        _ = 1 / (8 * K ^ 3) := by field_simp; try ring
        _ ≤ 1 / (8 * (kk * K * (kk + 2))) := by
            apply one_div_le_one_div_of_le (by positivity)
            have : kk * (kk + 2) ≤ K ^ 2 := by rw [hK]; nlinarith
            nlinarith
        _ = 1 / 16 * (2 / (kk * K * (kk + 2))) := by field_simp; try ring
    have hu : u (64 + x) - u (64 + x + 1) = 2 / (kk * K * (kk + 2)) := by
      simp only [hudef]
      have e : ((64 + x + 1 : ℕ) : ℝ) = kk + 1 := by rw [hkk]; push_cast; ring
      rw [e, ← hkk]
      have : 0 < kk := by linarith
      rw [hK]; field_simp; try ring
    rw [hu]
    calc t (64 + x) ≤ D0 * (Real.sqrt K / K ^ 4) := e2 ▸ ht
      _ ≤ D0 * (1 / 16 * (2 / (kk * K * (kk + 2)))) := mul_le_mul_of_nonneg_left hq hD0p
      _ = D0 / 16 * (2 / (kk * K * (kk + 2))) := by ring
  have htail : ∀ N : ℕ, ∑ x ∈ range N, t (64 + x) ≤ D0 / 16 * (u 64 - u (64 + N)) := by
    intro N
    induction N with
    | zero => simp
    | succ N ih =>
      rw [sum_range_succ]
      have := hterm N
      have e : 64 + (N + 1) = 64 + N + 1 := by ring
      rw [e]
      linarith
  have hu0 : ∀ k, 0 ≤ u k := fun k => by simp only [hudef]; positivity
  have hconst : D0 / 16 * u 64 ≤ 4 / (5 * π ^ 4 * (P.h : ℝ) * P.c * ((L : ℝ) * |(n : ℝ)|) ^ 2 * 64 ^ 2 * 8) := by
    have e : 4 / (5 * π ^ 4 * (P.h : ℝ) * P.c * ((L : ℝ) * |(n : ℝ)|) ^ 2 * 64 ^ 2 * 8) =
        D0 * (4 / (5 * 64 ^ 2 * 8)) := by rw [hD0]; field_simp
    rw [e]
    simp only [hudef]
    norm_num
    nlinarith
  apply Real.tsum_le_of_sum_range_le ht0
  intro N
  have h1 : ∑ k ∈ range N, t k ≤ ∑ k ∈ range (64 + N), t k :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (Nat.le_add_left N 64)) (fun k _ _ => ht0 k)
  rw [Finset.sum_range_add, hhead] at h1
  have h2 := htail N
  have h3 : D0 / 16 * (u 64 - u (64 + N)) ≤ D0 / 16 * u 64 := by
    have := hu0 (64 + N); nlinarith
  linarith

end F12S.R6
