import R6Costs
import R6Master

/-!
# Round 6, leg 8: the split of the master sum, outside the box, the exceptional line (group D3, F2, G1 of
`F12S/DESIGN-ROUND6.md` §2.2)

D3 is proved as `split'` (two added hypotheses `0 ≤ P.w`, `0 ≤ P.p`; the frozen `split` is false without them,
see `NOTES-A.md`). Definitions from `R6LayerDefs`; D1 `rho_split` from `R6Costs`; A5 `det_dvd'`, A6
`den_multiple` from `R6Arith`.
-/

namespace F12S.R6

open Real Finset F12S

/-! ## Elementary facts on `rN`, `alpha`, `clip` -/

lemma rN_pos {Z : ℕ} (hZ : 0 < Z) (R i j : ℤ) : 0 < rN Z R i j := by
  unfold rN
  rw [igcd]
  exact Nat.div_pos (Nat.le_of_dvd hZ (Nat.gcd_dvd_left _ _)) (Nat.gcd_pos_of_pos_left _ hZ)

lemma rN_le {Z : ℕ} (R i j : ℤ) : rN Z R i j ≤ Z := Nat.div_le_self _ _

lemma alpha_nonneg (Z : ℕ) (R : ℤ) (ij : ℤ × ℤ) : 0 ≤ alpha Z R ij := by
  unfold alpha; positivity

lemma alpha_le_one {Z : ℕ} (hZ : 0 < Z) (R : ℤ) (ij : ℤ × ℤ) : alpha Z R ij ≤ 1 := by
  unfold alpha
  have h1 : (1 : ℝ) ≤ rN Z R ij.1 ij.2 := by exact_mod_cast rN_pos hZ R ij.1 ij.2
  have h2 : 1 ≤ Real.sqrt (rN Z R ij.1 ij.2) := by rw [Real.one_le_sqrt]; exact h1
  rw [div_le_one (by linarith)]; exact h2

lemma clip_nonneg (Z₀ : ℝ) (hZ0 : 0 ≤ Z₀) (ij : ℤ × ℤ) : 0 ≤ clip Z₀ ij := by
  unfold clip
  apply mul_nonneg (Real.rpow_nonneg hZ0 _) (Real.rpow_nonneg (by positivity) _)

lemma wt_nonneg (P : Par) (ij : ℤ × ℤ) : 0 ≤ wt P ij := by unfold wt; positivity

lemma max_split1 (α c s : ℝ) : max 0 (α - s) ≤ max 0 (min α c - s) + max 0 (α - c) := by
  rcases le_total α c with h | h
  · rw [min_eq_left h, max_eq_left (by linarith : α - c ≤ 0)]; linarith
  · rw [min_eq_right h, max_eq_right (by linarith : 0 ≤ α - c)]
    rcases le_total (α - s) 0 with h' | h'
    · rw [max_eq_left h']; have := le_max_left 0 (c - s); linarith
    · rw [max_eq_right h']; have := le_max_right 0 (c - s); linarith

lemma max_split2 {α s : ℝ} (c : ℝ) (hα : 0 ≤ α) (hs : 0 ≤ s) : max 0 (α - s) ≤ min α c + max 0 (α - c) := by
  have : min α c + max 0 (α - c) = α := by
    rcases le_total α c with h | h
    · rw [min_eq_left h, max_eq_left (by linarith : α - c ≤ 0)]; ring
    · rw [min_eq_right h, max_eq_right (by linarith : 0 ≤ α - c)]; ring
  rw [this]
  exact max_le hα (by linarith)

/-- `Σ' wt = (Σ' y)(Σ' x)` with explicit functions (avoids unification of lambdas) -/
lemma tsum_prod_gen (f g : ℤ → ℝ) (hf : Summable (fun n => ‖f n‖)) (hg : Summable (fun n => ‖g n‖)) :
    (∑' n, f n) * (∑' n, g n) = ∑' ij : ℤ × ℤ, f ij.1 * g ij.2 :=
  tsum_mul_tsum_of_summable_norm hf hg

lemma tsum_split0 (f : ℤ → ℝ) (hf : Summable f) : ∑' n, f n = f 0 + ∑' n, (if n = 0 then 0 else f n) :=
  hf.tsum_eq_add_tsum_ite 0

lemma summable_le_wt (P : Par) (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) (K : ℝ) (F : ℤ × ℤ → ℝ)
    (h0 : ∀ ij, 0 ≤ F ij) (hle : ∀ ij, F ij ≤ K * wt P ij) : Summable F :=
  Summable.of_nonneg_of_le h0 hle ((wt_summable P hh hc).mul_left K)

/-! ## D3 -/

/-- D3 (PG §2 "pay base on all modes except (0,0)", NB (1), Charge.lean `excess`): the master sum splits.
The frozen `split` plus `0 ≤ P.w`, `0 ≤ P.p` (see `NOTES-A.md`). -/
theorem split' {Z Z₀ T : ℕ} {R : ℤ} (P : Par) (I : ℕ) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀) (hT : 0 < T) {S b₀ : ℝ}
    (hS : Real.sqrt Z / T ≤ S) (hb : 1 / (4 * Real.sqrt T) ≤ b₀) (hs : 0 < S - b₀)
    (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) (hw0 : (0 : ℝ) ≤ P.w) (hp0 : (0 : ℝ) ≤ P.p) :
    (∑' ij : ℤ × ℤ, if ij = 0 then 0 else wt P ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2)) ≤
      S * ((P.w + ∑' j : ℤ, if j = 0 then 0 else |coef P.w P.h j|) *
           (P.p + ∑' i : ℤ, if i = 0 then 0 else |coef P.p P.c i|) - P.w * P.p) +
      axisEx P (S - b₀) Z R + boxEx P (S - b₀) Z₀ I Z R + outEx P Z₀ I Z R + lineEx P Z₀ Z R := by
  have hZp : 0 < Z := lt_of_lt_of_le hZ0 hZ
  have hS0 : 0 ≤ S := le_trans (by positivity) hS
  set s := S - b₀ with hsdef
  -- the five comparison functions
  set fb : ℤ × ℤ → ℝ := fun ij => if ij = 0 then 0 else S * wt P ij with hfb
  set fa : ℤ × ℤ → ℝ := fun ij =>
    if ij ≠ 0 ∧ (ij.1 = 0 ∨ ij.2 = 0) then wt P ij * max 0 (alpha Z R ij - s) else 0 with hfa
  set box : Finset (ℤ × ℤ) := Icc (-(I : ℤ)) I ×ˢ Icc (-(I : ℤ)) I with hbox
  set fx : ℤ × ℤ → ℝ := fun ij => if ij ∈ box then
    (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then wt P ij * max 0 (min (alpha Z R ij) (clip Z₀ ij) - s) else 0) else 0 with hfx
  set fo : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
    wt P ij * min (alpha Z R ij) (clip Z₀ ij) else 0 with hfo
  set fl : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then wt P ij * max 0 (alpha Z R ij - clip Z₀ ij)
    else 0 with hfl
  have hcl : ∀ ij, 0 ≤ clip Z₀ ij := clip_nonneg _ (by positivity)
  have hal := alpha_nonneg Z R
  have ha1 := alpha_le_one hZp R
  have hwt := wt_nonneg P
  -- summability
  have sb : Summable fb := summable_le_wt P hh hc S fb
    (fun ij => by simp only [hfb]; split_ifs <;> [exact le_refl 0; exact mul_nonneg hS0 (hwt ij)])
    (fun ij => by simp only [hfb]; split_ifs <;> [exact mul_nonneg hS0 (hwt ij); exact le_refl _])
  have sa : Summable fa := summable_le_wt P hh hc 1 fa
    (fun ij => by simp only [hfa]; split_ifs <;> [exact mul_nonneg (hwt ij) (le_max_left _ _); exact le_refl 0])
    (fun ij => by
      simp only [hfa]; split_ifs
      · rw [one_mul]; apply mul_le_of_le_one_right (hwt ij)
        exact max_le zero_le_one (by linarith [ha1 ij])
      · rw [one_mul]; exact hwt ij)
  have sx : Summable fx := by
    apply summable_of_ne_finset_zero (s := box)
    intro ij hij; simp only [hfx, if_neg hij]
  have so : Summable fo := summable_le_wt P hh hc 1 fo
    (fun ij => by
      simp only [hfo]; split_ifs
      · exact mul_nonneg (hwt ij) (le_min (hal ij) (hcl ij))
      · exact le_refl 0)
    (fun ij => by
      simp only [hfo]; split_ifs
      · rw [one_mul]; apply mul_le_of_le_one_right (hwt ij)
        exact (min_le_left _ _).trans (ha1 ij)
      · rw [one_mul]; exact hwt ij)
  have sl : Summable fl := summable_le_wt P hh hc 1 fl
    (fun ij => by
      simp only [hfl]; split_ifs
      · exact mul_nonneg (hwt ij) (le_max_left _ _)
      · exact le_refl 0)
    (fun ij => by
      simp only [hfl]; split_ifs
      · rw [one_mul]; apply mul_le_of_le_one_right (hwt ij)
        exact max_le zero_le_one (by linarith [ha1 ij, hcl ij])
      · rw [one_mul]; exact hwt ij)
  -- the pointwise bound
  have hpt : ∀ ij : ℤ × ℤ, (if ij = 0 then 0 else wt P ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2)) ≤
      fb ij + fa ij + fx ij + fo ij + fl ij := by
    intro ij
    have fa0 : 0 ≤ fa ij := by
      simp only [hfa]; split_ifs <;> [exact mul_nonneg (hwt ij) (le_max_left _ _); exact le_refl 0]
    have fx0 : 0 ≤ fx ij := by
      simp only [hfx]; split_ifs <;> first | exact le_refl 0 | exact mul_nonneg (hwt ij) (le_max_left _ _)
    have fo0 : 0 ≤ fo ij := by
      simp only [hfo]; split_ifs
      · exact mul_nonneg (hwt ij) (le_min (hal ij) (hcl ij))
      · exact le_refl 0
    have fl0 : 0 ≤ fl ij := by
      simp only [hfl]; split_ifs
      · exact mul_nonneg (hwt ij) (le_max_left _ _)
      · exact le_refl 0
    by_cases h0 : ij = 0
    · rw [if_pos h0]; simp only [hfb, if_pos h0]; linarith
    rw [if_neg h0]
    have hrho := rho_split hT (rN_pos hZp R ij.1 ij.2) (rN_le (Z := Z) R ij.1 ij.2) hS hb
    have e1 : wt P ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) ≤
        S * wt P ij + wt P ij * max 0 (alpha Z R ij - s) := by
      have := mul_le_mul_of_nonneg_left hrho (hwt ij)
      unfold alpha; rw [hsdef]; linarith
    have hfb' : fb ij = S * wt P ij := by simp only [hfb, if_neg h0]
    rw [hfb']
    by_cases hax : ij.1 = 0 ∨ ij.2 = 0
    · have hc1 : ij ≠ 0 ∧ (ij.1 = 0 ∨ ij.2 = 0) := ⟨h0, hax⟩
      have : fa ij = wt P ij * max 0 (alpha Z R ij - s) := by simp only [hfa, if_pos hc1]
      linarith
    · have hmix : ij.1 ≠ 0 ∧ ij.2 ≠ 0 := by tauto
      have hl' : fl ij = wt P ij * max 0 (alpha Z R ij - clip Z₀ ij) := by simp only [hfl, if_pos hmix]
      by_cases hin : ij ∈ box
      · have hx' : fx ij = wt P ij * max 0 (min (alpha Z R ij) (clip Z₀ ij) - s) := by
          simp only [hfx, if_pos hin, if_pos hmix]
        have := mul_le_mul_of_nonneg_left (max_split1 (alpha Z R ij) (clip Z₀ ij) s) (hwt ij)
        rw [mul_add] at this
        linarith
      · have hout : (I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2| := by
          by_contra hc'
          push_neg at hc'
          apply hin
          rw [hbox, mem_product, mem_Icc, mem_Icc]
          exact ⟨abs_le.mp hc'.1, abs_le.mp hc'.2⟩
        have hc2 : ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) := ⟨hmix.1, hmix.2, hout⟩
        have ho' : fo ij = wt P ij * min (alpha Z R ij) (clip Z₀ ij) := by
          simp only [hfo, if_pos hc2]
        have := mul_le_mul_of_nonneg_left (max_split2 (clip Z₀ ij) (hal ij) hs.le) (hwt ij)
        rw [mul_add] at this
        linarith
  -- sum
  have hlhs_s : Summable (fun ij : ℤ × ℤ => if ij = 0 then 0 else wt P ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2)) :=
    Summable.of_nonneg_of_le (fun ij => by
        split_ifs
        · exact le_refl 0
        · exact mul_nonneg (hwt ij) (rho_nonneg _ _)) hpt
      ((((sb.add sa).add sx).add so).add sl)
  have hsum := hlhs_s.tsum_le_tsum hpt ((((sb.add sa).add sx).add so).add sl)
  rw [(((sb.add sa).add sx).add so).tsum_add sl, ((sb.add sa).add sx).tsum_add so, (sb.add sa).tsum_add sx,
    sb.tsum_add sa] at hsum
  -- identify the five sums
  have ea : ∑' ij, fa ij = axisEx P s Z R := rfl
  have eo : ∑' ij, fo ij = outEx P Z₀ I Z R := rfl
  have el : ∑' ij, fl ij = lineEx P Z₀ Z R := rfl
  have ex : ∑' ij, fx ij = boxEx P s Z₀ I Z R := by
    rw [tsum_eq_sum (s := box) (fun ij hij => by simp only [hfx, if_neg hij])]
    rw [show boxEx P s Z₀ I Z R = ∑ ij ∈ box, (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then
        wt P ij * max 0 (min (alpha Z R ij) (clip Z₀ ij) - s) else 0) by
      unfold boxEx; rw [hbox, sum_product]]
    apply sum_congr rfl
    intro ij hij
    simp only [hfx, if_pos hij]
  have eb : ∑' ij, fb ij = S * ((P.w + ∑' j : ℤ, if j = 0 then 0 else |coef P.w P.h j|) *
           (P.p + ∑' i : ℤ, if i = 0 then 0 else |coef P.p P.c i|) - P.w * P.p) := by
    have hsw := wt_summable P hh hc
    have h1 : ∑' ij, fb ij = S * (∑' ij, wt P ij - wt P 0) := by
      have H := (hsw.hasSum.update 0 0).mul_left S
      have hfun : fb = fun ij => S * Function.update (wt P) 0 0 ij := by
        funext ij
        simp only [hfb, Function.update_apply]
        split_ifs <;> simp
      rw [hfun, H.tsum_eq]
      ring
    have hnp : Summable (fun n : ℤ => ‖|coef P.p P.c n|‖) := by simpa using coef_summable (w := (P.p : ℝ)) hc
    have hnw : Summable (fun n : ℤ => ‖|coef P.w P.h n|‖) := by simpa using coef_summable (w := (P.w : ℝ)) hh
    have h2 : ∑' ij, wt P ij = (∑' n, |coef P.p P.c n|) * (∑' n, |coef P.w P.h n|) :=
      (tsum_prod_gen (fun n => |coef P.p P.c n|) (fun n => |coef P.w P.h n|) hnp hnw).symm
    rw [h1, h2, tsum_split0 _ (coef_summable hc), tsum_split0 _ (coef_summable hh)]
    have hp' : |coef P.p P.c 0| = P.p := by simp [coef, abs_of_nonneg hp0]
    have hw' : |coef P.w P.h 0| = P.w := by simp [coef, abs_of_nonneg hw0]
    have hwt0 : wt P 0 = P.p * P.w := by
      show |coef P.p P.c 0| * |coef P.w P.h 0| = _
      rw [hp', hw']
    rw [hp', hw', hwt0]
    ring
  rw [ea, eo, el, ex, eb] at hsum
  exact hsum

end F12S.R6
