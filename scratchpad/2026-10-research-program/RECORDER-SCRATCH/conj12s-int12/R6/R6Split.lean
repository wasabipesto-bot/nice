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

/-! ## G1 -/

lemma rN_neg (Z : ℕ) (R a b : ℤ) : rN Z R (-a) (-b) = rN Z R a b := by
  unfold rN
  rw [show -a + -b * R = -(a + b * R) by ring, Int.gcd_neg]

lemma rN_mul_int {Z : ℕ} (hZ : 0 < Z) (R L n k : ℤ) (hk : k ≠ 0) :
    rN Z R (k * L) (k * n) = rN Z R L n / Nat.gcd k.natAbs (rN Z R L n) := by
  obtain ⟨a, rfl | rfl⟩ : ∃ a : ℕ, k = a ∨ k = -a := ⟨k.natAbs, Int.natAbs_eq k⟩
  · have ha : 1 ≤ a := by omega
    rw [Int.natAbs_natCast]
    exact den_multiple hZ R L n a ha
  · have ha : 1 ≤ a := by omega
    rw [Int.natAbs_neg, Int.natAbs_natCast, show -(a : ℤ) * L = -((a : ℤ) * L) by ring,
      show -(a : ℤ) * n = -((a : ℤ) * n) by ring, rN_neg]
    exact den_multiple hZ R L n a ha

/-- above the clip: `r²(i² + j²) < Z₀` -/
lemma above_sq {Z : ℕ} {Z₀ : ℝ} (hZ : 0 < Z) (hZ0 : 0 < Z₀) (R : ℤ) (ij : ℤ × ℤ)
    (h : clip Z₀ ij < alpha Z R ij) :
    (rN Z R ij.1 ij.2 : ℝ) ^ 2 * ((ij.1 : ℝ) ^ 2 + (ij.2 : ℝ) ^ 2) < Z₀ := by
  have hr : (0 : ℝ) < rN Z R ij.1 ij.2 := by exact_mod_cast rN_pos hZ R ij.1 ij.2
  set r : ℝ := (rN Z R ij.1 ij.2 : ℝ) with hrdef
  set q : ℝ := (ij.1 : ℝ) ^ 2 + (ij.2 : ℝ) ^ 2 with hq
  have hq0 : 0 ≤ q := by positivity
  have hc0 : 0 ≤ clip Z₀ ij := clip_nonneg _ hZ0.le ij
  have h4 := pow_lt_pow_left₀ h hc0 (by norm_num : (4 : ℕ) ≠ 0)
  have ea : alpha Z R ij ^ 4 = 1 / r ^ 2 := by
    unfold alpha
    rw [← hrdef, div_pow, one_pow, show Real.sqrt r ^ 4 = (Real.sqrt r ^ 2) ^ 2 by ring,
      Real.sq_sqrt hr.le]
  have ec : clip Z₀ ij ^ 4 = q / Z₀ := by
    unfold clip
    rw [← hq, mul_pow, ← Real.rpow_natCast, ← Real.rpow_natCast (q ^ (1 / 4 : ℝ)),
      ← Real.rpow_mul hZ0.le, ← Real.rpow_mul hq0]
    norm_num
    rw [Real.rpow_neg_one]; ring
  rw [ea, ec, div_lt_div_iff₀ hZ0 (by positivity)] at h4
  linarith

/-- two modes above the clip are collinear (`det_dvd'`, Lagrange's identity) -/
lemma collinear {Z Z₀ : ℕ} (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀) (R : ℤ) (v v' : ℤ × ℤ)
    (hv : clip Z₀ v < alpha Z R v) (hv' : clip Z₀ v' < alpha Z R v') :
    v.1 * v'.2 - v'.1 * v.2 = 0 := by
  have hZp : 0 < Z := lt_of_lt_of_le hZ0 hZ
  have hZ0R : (0 : ℝ) < Z₀ := by exact_mod_cast hZ0
  have hZR : (Z₀ : ℝ) ≤ Z := by exact_mod_cast hZ
  have a1 := above_sq hZp hZ0R R v hv
  have a2 := above_sq hZp hZ0R R v' hv'
  set r := rN Z R v.1 v.2 with hr
  set r' := rN Z R v'.1 v'.2 with hr'
  set X : ℤ := (r : ℤ) * r' * (v.1 * v'.2 - v'.1 * v.2) with hX
  have hdvd : (Z : ℤ) ∣ X := det_dvd' hZp R v.1 v.2 v'.1 v'.2
  have hsq : (X : ℝ) ^ 2 < (Z : ℝ) ^ 2 := by
    have hlag : ((v.1 : ℝ) * v'.2 - v'.1 * v.2) ^ 2 ≤
        ((v.1 : ℝ) ^ 2 + (v.2 : ℝ) ^ 2) * ((v'.1 : ℝ) ^ 2 + (v'.2 : ℝ) ^ 2) := by
      nlinarith [sq_nonneg ((v.1 : ℝ) * v'.1 + (v.2 : ℝ) * v'.2)]
    have e : (X : ℝ) ^ 2 = (r : ℝ) ^ 2 * (r' : ℝ) ^ 2 * ((v.1 : ℝ) * v'.2 - v'.1 * v.2) ^ 2 := by
      rw [hX]; push_cast; ring
    have h1 : (X : ℝ) ^ 2 ≤ ((r : ℝ) ^ 2 * ((v.1 : ℝ) ^ 2 + (v.2 : ℝ) ^ 2)) *
        ((r' : ℝ) ^ 2 * ((v'.1 : ℝ) ^ 2 + (v'.2 : ℝ) ^ 2)) := by
      rw [e]
      have := mul_le_mul_of_nonneg_left hlag (by positivity : (0 : ℝ) ≤ (r : ℝ) ^ 2 * (r' : ℝ) ^ 2)
      linarith
    have h2 : ((r : ℝ) ^ 2 * ((v.1 : ℝ) ^ 2 + (v.2 : ℝ) ^ 2)) *
        ((r' : ℝ) ^ 2 * ((v'.1 : ℝ) ^ 2 + (v'.2 : ℝ) ^ 2)) < (Z₀ : ℝ) * Z₀ :=
      mul_lt_mul'' a1 a2 (by positivity) (by positivity)
    have h3 : (Z₀ : ℝ) * Z₀ ≤ (Z : ℝ) ^ 2 := by nlinarith
    linarith
  have hsqZ : X ^ 2 < (Z : ℤ) ^ 2 := by exact_mod_cast hsq
  have habs : |X| < (Z : ℤ) := abs_lt_of_sq_lt_sq hsqZ (by positivity)
  have hX0 : X = 0 := Int.eq_zero_of_abs_lt_dvd hdvd habs
  have hr0 : (r : ℤ) ≠ 0 := by exact_mod_cast (rN_pos hZp R v.1 v.2).ne'
  have hr0' : (r' : ℤ) ≠ 0 := by exact_mod_cast (rN_pos hZp R v'.1 v'.2).ne'
  rw [hX] at hX0
  rcases mul_eq_zero.mp hX0 with h | h
  · exact absurd h (mul_ne_zero hr0 hr0')
  · exact h

/-- a primitive direction with positive first coordinate -/
lemma prim_dir (i₀ j₀ : ℤ) (hi : i₀ ≠ 0) :
    ∃ (L : ℕ) (n c : ℤ), 1 ≤ L ∧ Int.gcd L n = 1 ∧ c ≠ 0 ∧ i₀ = c * L ∧ j₀ = c * n := by
  have hg : 0 < Int.gcd i₀ j₀ := Int.gcd_pos_of_ne_zero_left _ hi
  obtain ⟨g, L', n', hg0, hco, e1, e2⟩ := Int.exists_gcd_one' hg
  have hL' : L' ≠ 0 := by rintro rfl; simp at e1; exact hi e1
  rcases lt_or_gt_of_ne hL' with hneg | hpos
  · refine ⟨(-L').toNat, -n', -(g : ℤ), by omega, ?_, by omega, ?_, ?_⟩
    · rw [Int.toNat_of_nonneg (by omega), Int.gcd_neg, Int.neg_gcd]; exact hco
    · rw [Int.toNat_of_nonneg (by omega), e1]; ring
    · rw [e2]; ring
  · refine ⟨L'.toNat, n', (g : ℤ), by omega, ?_, by omega, ?_, ?_⟩
    · rw [Int.toNat_of_nonneg (by omega)]; exact hco
    · rw [Int.toNat_of_nonneg (by omega), e1]; ring
    · rw [e2]; ring

/-- the denominator of the `k`-th multiple is at least `r/|k|`, so `α(k·v₀) ≤ √|k|/√r` -/
lemma alpha_multiple {Z : ℕ} (hZ : 0 < Z) (R L n k : ℤ) (hk : k ≠ 0) :
    alpha Z R (k * L, k * n) ≤ Real.sqrt (k.natAbs : ℝ) / Real.sqrt (rN Z R L n) := by
  unfold alpha
  simp only
  rw [rN_mul_int hZ R L n k hk]
  set r := rN Z R L n with hr
  have hr0 : 0 < r := rN_pos hZ R L n
  set g := Nat.gcd k.natAbs r with hg
  have hg0 : 0 < g := Nat.gcd_pos_of_pos_right _ hr0
  have hgk : g ≤ k.natAbs := Nat.gcd_le_left _ (Int.natAbs_pos.mpr hk)
  have hcast : ((r / g : ℕ) : ℝ) = (r : ℝ) / g := Nat.cast_div (Nat.gcd_dvd_right _ _) (by positivity)
  rw [hcast, Real.sqrt_div (by positivity), one_div_div]
  apply div_le_div_of_nonneg_right _ (Real.sqrt_nonneg _)
  exact Real.sqrt_le_sqrt (by exact_mod_cast hgk)

lemma hasSum_int_even {h : ℤ → ℝ} (h0 : h 0 = 0) (hev : ∀ k, h (-k) = h k)
    (hs : Summable (fun k : ℕ => h ((k : ℤ) + 1))) :
    HasSum h (2 * ∑' k : ℕ, h ((k : ℤ) + 1)) := by
  have H1 : HasSum (fun k : ℕ => h k) (∑' k : ℕ, h ((k : ℤ) + 1)) := by
    apply (hasSum_nat_add_iff' 1).mp
    simp only [range_one, sum_singleton, Nat.cast_zero, h0, sub_zero]
    have := hs.hasSum
    convert this using 2 with k
    push_cast; ring_nf
  have H2 : HasSum (fun k : ℕ => h (-((k : ℤ) + 1))) (∑' k : ℕ, h ((k : ℤ) + 1)) := by
    have := hs.hasSum
    convert this using 2 with k
    rw [hev]
  have := HasSum.of_nat_of_neg_add_one H1 H2
  rw [two_mul]; exact this

/-- G1: all modes above the clip lie on one line through a primitive `(L, n)`, and the part above the clip is at
most the full payment `(2/√r)·Σ_k √k·x_{kN}·y_{kL}` on it (PG (4)); if no mode is above the clip it is 0 -/
theorem line_le {Z Z₀ : ℕ} {R : ℤ} (P : Par) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀)
    (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) :
    lineEx P Z₀ Z R = 0 ∨
      ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
        ((rN Z R L n : ℝ) ^ 2 * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2) < Z₀) ∧
        lineEx P Z₀ Z R ≤ (2 / Real.sqrt (rN Z R L n)) *
          ∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * |coef P.w P.h (((k : ℤ) + 1) * n)| *
            |coef P.p P.c (((k : ℤ) + 1) * L)| := by
  have hZp : 0 < Z := lt_of_lt_of_le hZ0 hZ
  have hZ0R : (0 : ℝ) < Z₀ := by exact_mod_cast hZ0
  set f : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then wt P ij * max 0 (alpha Z R ij - clip Z₀ ij)
    else 0 with hf
  have hlin : lineEx P Z₀ Z R = ∑' ij, f ij := rfl
  by_cases hA : ∃ ij : ℤ × ℤ, ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ clip Z₀ ij < alpha Z R ij
  swap
  · left
    rw [hlin]
    have : f = fun _ => 0 := by
      funext ij
      simp only [hf]
      split_ifs with h1
      · push_neg at hA
        rw [max_eq_left (by linarith [hA ij h1.1 h1.2]), mul_zero]
      · rfl
    rw [this, tsum_zero]
  right
  obtain ⟨v, hv1, hv2, hv⟩ := hA
  obtain ⟨L, n, c, hL, hco, hc0, e1, e2⟩ := prim_dir v.1 v.2 hv1
  have hn : n ≠ 0 := by rintro rfl; rw [mul_zero] at e2; exact hv2 e2
  have hLz : (L : ℤ) ≠ 0 := by exact_mod_cast (by omega : L ≠ 0)
  set r₀ := rN Z R L n with hr₀
  have hr0 : 0 < r₀ := rN_pos hZp R L n
  -- r(v) ≥ r₀/|c|, so the primitive vector is above the clip as well
  have hrv : rN Z R v.1 v.2 = r₀ / Nat.gcd c.natAbs r₀ := by
    rw [e1, e2]; exact rN_mul_int hZp R L n c hc0
  have hsq := above_sq hZp hZ0R R v hv
  refine ⟨L, n, hL, hn, hco, ?_, ?_⟩
  · set g := Nat.gcd c.natAbs r₀ with hg
    have hgc : g ≤ c.natAbs := Nat.gcd_le_left _ (Int.natAbs_pos.mpr hc0)
    have hmul : rN Z R v.1 v.2 * g = r₀ := by rw [hrv]; exact Nat.div_mul_cancel (Nat.gcd_dvd_right _ _)
    have hmulR : (rN Z R v.1 v.2 : ℝ) * g = r₀ := by exact_mod_cast hmul
    have hgcR : (g : ℝ) ≤ |(c : ℝ)| := by rw [← natAbs_real]; exact_mod_cast hgc
    have hv12 : (v.1 : ℝ) ^ 2 + (v.2 : ℝ) ^ 2 = (c : ℝ) ^ 2 * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2) := by
      rw [e1, e2]; push_cast; ring
    rw [hv12] at hsq
    have hq0 : 0 ≤ (L : ℝ) ^ 2 + (n : ℝ) ^ 2 := by positivity
    have hrr : (r₀ : ℝ) ^ 2 ≤ (rN Z R v.1 v.2 : ℝ) ^ 2 * (c : ℝ) ^ 2 := by
      rw [← hmulR, mul_pow]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      rw [← sq_abs (c : ℝ)]
      exact pow_le_pow_left₀ (by positivity) hgcR 2
    have := mul_le_mul_of_nonneg_right hrr hq0
    linarith
  · -- every mode above the clip is a multiple of (L, n)
    have hmult : ∀ ij : ℤ × ℤ, clip Z₀ ij < alpha Z R ij → ∃ k : ℤ, ij = (k * L, k * n) := by
      intro ij hij
      have hdet := collinear hZ hZ0 R v ij hv hij
      rw [e1, e2] at hdet
      have h' : (L : ℤ) * ij.2 = ij.1 * n := by
        have : c * ((L : ℤ) * ij.2 - ij.1 * n) = 0 := by linear_combination hdet
        rcases mul_eq_zero.mp this with h | h
        · exact absurd h hc0
        · linarith
      have hdvd : (L : ℤ) ∣ ij.1 * n := ⟨ij.2, h'.symm⟩
      have hdvd' : (L : ℤ) ∣ ij.1 := Int.dvd_of_dvd_mul_left_of_gcd_one hdvd hco
      obtain ⟨k, hk⟩ := hdvd'
      refine ⟨k, ?_⟩
      have : ij.2 = k * n := by
        apply mul_left_cancel₀ hLz
        rw [h', hk]; ring
      ext
      · rw [hk]; ring
      · exact this
    -- push the sum to the line
    set e : ℤ → ℤ × ℤ := fun k => (k * L, k * n) with he
    have heinj : Function.Injective e := by
      intro a b hab
      simp only [he, Prod.mk.injEq] at hab
      exact mul_right_cancel₀ hLz hab.1
    have hsupp : Function.support f ⊆ Set.range e := by
      intro ij hij
      rw [Function.mem_support] at hij
      simp only [hf] at hij
      split_ifs at hij with h1
      · have hpos : 0 < max 0 (alpha Z R ij - clip Z₀ ij) := by
          rcases (le_max_left 0 (alpha Z R ij - clip Z₀ ij)).lt_or_eq with h | h
          · exact h
          · rw [← h, mul_zero] at hij; exact absurd rfl hij
        have : clip Z₀ ij < alpha Z R ij := by
          rcases le_total (alpha Z R ij - clip Z₀ ij) 0 with h | h
          · rw [max_eq_left h] at hpos; exact absurd hpos (lt_irrefl 0)
          · rw [max_eq_right h] at hpos; linarith
        obtain ⟨k, hk⟩ := hmult ij this
        exact ⟨k, hk.symm⟩
      · exact absurd rfl hij
    rw [hlin, ← heinj.tsum_eq hsupp]
    -- compare with the explicit line series
    set hl : ℤ → ℝ := fun k => if k = 0 then 0 else
      |coef P.p P.c (k * L)| * |coef P.w P.h (k * n)| * (Real.sqrt (k.natAbs : ℝ) / Real.sqrt r₀) with hhl
    have hev : ∀ k, hl (-k) = hl k := by
      intro k
      simp only [hhl, neg_eq_zero, Int.natAbs_neg]
      split_ifs
      · rfl
      · rw [show -k * (L : ℤ) = -(k * L) by ring, show -k * n = -(k * n) by ring, coef_neg, coef_neg]
    have hs_line : Summable (fun k : ℕ => Real.sqrt ((k : ℝ) + 1) * |coef P.w P.h (((k : ℤ) + 1) * n)| *
        |coef P.p P.c (((k : ℤ) + 1) * L)|) := by
      have hinj : Function.Injective (fun k : ℕ => ((k : ℤ) + 1) * n) := by
        intro a b hab
        have := mul_right_cancel₀ hn hab
        omega
      have hs := (sqrt_coef_summable (w := (P.w : ℝ)) hh).comp_injective hinj
      refine Summable.of_nonneg_of_le (fun k => by positivity) (fun k => ?_) hs
      simp only [Function.comp]
      have hk1 : ((k : ℤ) + 1) * L ≠ 0 := mul_ne_zero (by omega) hLz
      have hyle : |coef P.p P.c (((k : ℤ) + 1) * L)| ≤ 1 := by
        refine (coef_abs_le_inv hc hk1).trans ?_
        have hpos : (0:ℝ) < |((((k : ℤ) + 1) * L : ℤ) : ℝ)| := by
          rw [abs_pos]; exact_mod_cast hk1
        rw [div_le_one (by positivity)]
        have h1 : (1 : ℝ) ≤ |((((k : ℤ) + 1) * L : ℤ) : ℝ)| := by
          rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hk1
        nlinarith [Real.pi_gt_three]
      have hsq : Real.sqrt ((k : ℝ) + 1) ≤ Real.sqrt |((((k : ℤ) + 1) * n : ℤ) : ℝ)| := by
        apply Real.sqrt_le_sqrt
        have : (1 : ℝ) ≤ |(n : ℝ)| := by rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hn
        push_cast
        rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (k : ℝ) + 1)]
        nlinarith
      calc Real.sqrt ((k : ℝ) + 1) * |coef P.w P.h (((k : ℤ) + 1) * n)| * |coef P.p P.c (((k : ℤ) + 1) * L)|
          ≤ Real.sqrt ((k : ℝ) + 1) * |coef P.w P.h (((k : ℤ) + 1) * n)| * 1 :=
            mul_le_mul_of_nonneg_left hyle (by positivity)
        _ ≤ Real.sqrt |((((k : ℤ) + 1) * n : ℤ) : ℝ)| * |coef P.w P.h (((k : ℤ) + 1) * n)| := by
            rw [mul_one]; exact mul_le_mul_of_nonneg_right hsq (abs_nonneg _)
    have hterm : ∀ k : ℕ, hl ((k : ℤ) + 1) = (1 / Real.sqrt r₀) * (Real.sqrt ((k : ℝ) + 1) *
        |coef P.w P.h (((k : ℤ) + 1) * n)| * |coef P.p P.c (((k : ℤ) + 1) * L)|) := by
      intro k
      simp only [hhl]
      rw [if_neg (by omega)]
      have : (((k : ℤ) + 1).natAbs : ℝ) = (k : ℝ) + 1 := by
        rw [show ((k : ℤ) + 1) = ((k + 1 : ℕ) : ℤ) by push_cast; ring, Int.natAbs_natCast]; push_cast; ring
      rw [this]
      ring
    have hs_hl : Summable (fun k : ℕ => hl ((k : ℤ) + 1)) := by
      simp only [hterm]; exact hs_line.mul_left _
    have Hl := hasSum_int_even (by simp [hhl]) hev hs_hl
    have hfe : ∀ k, f (e k) ≤ hl k := by
      intro k
      simp only [hf, he, hhl]
      by_cases hk : k = 0
      · subst hk; simp
      · rw [if_neg hk]
        split_ifs
        · have hw := wt_nonneg P (k * L, k * n)
          have hcl := clip_nonneg (Z₀ : ℝ) hZ0R.le (k * L, k * n)
          have hal := alpha_multiple hZp R L n k hk
          have h1 : max 0 (alpha Z R (k * L, k * n) - clip Z₀ (k * L, k * n)) ≤
              Real.sqrt (k.natAbs : ℝ) / Real.sqrt r₀ :=
            max_le (by positivity) (by linarith)
          have := mul_le_mul_of_nonneg_left h1 hw
          unfold wt at this
          exact this
        · positivity
    have hfe0 : ∀ k, 0 ≤ f (e k) := by
      intro k
      simp only [hf]
      split_ifs
      · exact mul_nonneg (wt_nonneg _ _) (le_max_left _ _)
      · exact le_refl 0
    have hsfe : Summable (fun k => f (e k)) := Summable.of_nonneg_of_le hfe0 hfe Hl.summable
    calc ∑' k, f (e k) ≤ ∑' k, hl k := hsfe.tsum_le_tsum hfe Hl.summable
      _ = 2 * ∑' k : ℕ, hl ((k : ℤ) + 1) := Hl.tsum_eq
      _ = _ := by
        simp only [hterm]
        rw [tsum_mul_left]
        ring

/-! ## F2: helpers -/

lemma alpha_sq {Z : ℕ} (hZ : 0 < Z) (R : ℤ) (ij : ℤ × ℤ) :
    alpha Z R ij ^ 2 = (Int.gcd (Z : ℤ) (ij.1 + ij.2 * R) : ℝ) / Z := by
  unfold alpha rN
  have hr := rN_pos hZ R ij.1 ij.2
  unfold rN at hr
  rw [igcd] at hr ⊢
  have hg : 0 < Nat.gcd Z (ij.1 + ij.2 * R).natAbs := Nat.gcd_pos_of_pos_left _ hZ
  have hcast : ((Z / Nat.gcd Z (ij.1 + ij.2 * R).natAbs : ℕ) : ℝ) = (Z : ℝ) / Nat.gcd Z (ij.1 + ij.2 * R).natAbs :=
    Nat.cast_div (Nat.gcd_dvd_left _ _) (by positivity)
  have hpos : (0 : ℝ) < ((Z / Nat.gcd Z (ij.1 + ij.2 * R).natAbs : ℕ) : ℝ) := by exact_mod_cast hr
  rw [div_pow, one_pow, Real.sq_sqrt hpos.le, hcast]
  have : (0 : ℝ) < Z := by exact_mod_cast hZ
  field_simp

lemma gcd_shift {Z : ℕ} {R : ℤ} (hR : IsCoprime R (Z : ℤ)) :
    ∃ u : ℤ, ∀ i j : ℤ, Int.gcd (Z : ℤ) (i + j * R) = Int.gcd (Z : ℤ) (j + i * u) := by
  obtain ⟨u, v, huv⟩ := hR
  refine ⟨u, fun i j => ?_⟩
  apply Nat.dvd_antisymm
  · have h1 : ((Int.gcd (Z : ℤ) (i + j * R) : ℕ) : ℤ) ∣ (Z : ℤ) := Int.gcd_dvd_left _ _
    have h2 : ((Int.gcd (Z : ℤ) (i + j * R) : ℕ) : ℤ) ∣ i + j * R := Int.gcd_dvd_right _ _
    have h3 : ((Int.gcd (Z : ℤ) (i + j * R) : ℕ) : ℤ) ∣ j + i * u := by
      have : j + i * u = u * (i + j * R) + (j * v) * Z := by linear_combination (-j) * huv
      rw [this]; exact dvd_add (dvd_mul_of_dvd_right h2 _) (dvd_mul_of_dvd_right h1 _)
    exact_mod_cast Int.dvd_gcd h1 h3
  · have h1 : ((Int.gcd (Z : ℤ) (j + i * u) : ℕ) : ℤ) ∣ (Z : ℤ) := Int.gcd_dvd_left _ _
    have h2 : ((Int.gcd (Z : ℤ) (j + i * u) : ℕ) : ℤ) ∣ j + i * u := Int.gcd_dvd_right _ _
    have h3 : ((Int.gcd (Z : ℤ) (j + i * u) : ℕ) : ℤ) ∣ i + j * R := by
      have : i + j * R = R * (j + i * u) + (i * v) * Z := by linear_combination (-i) * huv
      rw [this]; exact dvd_add (dvd_mul_of_dvd_right h2 _) (dvd_mul_of_dvd_right h1 _)
    exact_mod_cast Int.dvd_gcd h1 h3

/-- three denominators cannot all be below the third-rank level -/
lemma three_alpha {Z Z₀ I : ℕ} (hZ0 : 0 < Z₀) (hZ : Z₀ ≤ Z) {g₁ g₂ g₃ : ℕ}
    (hprod : 4 * ((g₁ : ℤ) * g₂ * g₃) ≤ (Z : ℤ) * (I : ℤ) ^ 3) {a₁ a₂ a₃ : ℝ}
    (h₁ : a₁ ^ 2 = (g₁ : ℝ) / Z) (h₂ : a₂ ^ 2 = (g₂ : ℝ) / Z) (h₃ : a₃ ^ 2 = (g₃ : ℝ) / Z) :
    ¬ (((I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ) < a₁ ∧
      ((I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ) < a₂ ∧
      ((I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ) < a₃) := by
  rintro ⟨l1, l2, l3⟩
  set V := ((I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ) with hV
  have hZ0R : (0 : ℝ) < Z₀ := by exact_mod_cast hZ0
  have hZR : (Z₀ : ℝ) ≤ Z := by exact_mod_cast hZ
  have hZp : (0 : ℝ) < Z := by linarith
  have hx : (0 : ℝ) ≤ (I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2) := by positivity
  have hV0 : 0 ≤ V := Real.rpow_nonneg hx _
  have hV6 : V ^ 6 = (I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2) := by
    rw [hV, show (1 / 6 : ℝ) = ((6 : ℕ) : ℝ)⁻¹ by norm_num]
    exact Real.rpow_inv_natCast_pow hx (by norm_num)
  have s1 : V ^ 2 < (g₁ : ℝ) / Z := by rw [← h₁]; exact pow_lt_pow_left₀ l1 hV0 (by norm_num)
  have s2 : V ^ 2 < (g₂ : ℝ) / Z := by rw [← h₂]; exact pow_lt_pow_left₀ l2 hV0 (by norm_num)
  have s3 : V ^ 2 < (g₃ : ℝ) / Z := by rw [← h₃]; exact pow_lt_pow_left₀ l3 hV0 (by norm_num)
  have hV2 : 0 ≤ V ^ 2 := by positivity
  have p12 := mul_lt_mul'' s1 s2 hV2 hV2
  have p123 := mul_lt_mul'' p12 s3 (by positivity) hV2
  have e : V ^ 2 * V ^ 2 * V ^ 2 = (I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2) := by rw [← hV6]; ring
  rw [e] at p123
  have hprodR : 4 * ((g₁ : ℝ) * g₂ * g₃) ≤ (Z : ℝ) * (I : ℝ) ^ 3 := by exact_mod_cast hprod
  have e2 : (g₁ : ℝ) / Z * ((g₂ : ℝ) / Z) * ((g₃ : ℝ) / Z) = ((g₁ : ℝ) * g₂ * g₃) / (Z : ℝ) ^ 3 := by
    field_simp
  rw [e2] at p123
  have hle : ((g₁ : ℝ) * g₂ * g₃) / (Z : ℝ) ^ 3 ≤ (I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have h4 : (Z₀ : ℝ) ^ 2 ≤ (Z : ℝ) ^ 2 := pow_le_pow_left₀ hZ0R.le hZR 2
    have hI3 : (0 : ℝ) ≤ (I : ℝ) ^ 3 := by positivity
    have hg : (0 : ℝ) ≤ (g₁ : ℝ) * g₂ * g₃ := by positivity
    nlinarith [mul_le_mul_of_nonneg_left h4 hg]
  linarith

lemma clip_le {Z₀ : ℝ} (hZ0 : 0 < Z₀) (i j : ℤ) :
    clip Z₀ (i, j) ≤ Z₀ ^ (-(1 / 4 : ℝ)) * (Real.sqrt |(i : ℝ)| + Real.sqrt |(j : ℝ)|) := by
  unfold clip
  apply mul_le_mul_of_nonneg_left _ (Real.rpow_nonneg hZ0.le _)
  simp only
  set p := Real.sqrt |(i : ℝ)|
  set q := Real.sqrt |(j : ℝ)|
  have hp : 0 ≤ p := Real.sqrt_nonneg _
  have hq : 0 ≤ q := Real.sqrt_nonneg _
  have hi : (i : ℝ) ^ 2 = p ^ 4 := by
    rw [show p ^ 4 = (p ^ 2) ^ 2 by ring, Real.sq_sqrt (abs_nonneg _), sq_abs]
  have hj : (j : ℝ) ^ 2 = q ^ 4 := by
    rw [show q ^ 4 = (q ^ 2) ^ 2 by ring, Real.sq_sqrt (abs_nonneg _), sq_abs]
  rw [hi, hj]
  have m1 := mul_nonneg (pow_nonneg hp 3) hq
  have m2 := mul_nonneg hp (pow_nonneg hq 3)
  have m3 := mul_nonneg (pow_nonneg hp 2) (pow_nonneg hq 2)
  have hle : p ^ 4 + q ^ 4 ≤ (p + q) ^ 4 := by nlinarith
  calc (p ^ 4 + q ^ 4) ^ (1 / 4 : ℝ) ≤ ((p + q) ^ 4) ^ (1 / 4 : ℝ) :=
        Real.rpow_le_rpow (by positivity) hle (by norm_num)
    _ = p + q := by
        rw [show (1 / 4 : ℝ) = ((4 : ℕ) : ℝ)⁻¹ by norm_num]
        exact Real.pow_rpow_inv_natCast (by positivity) (by norm_num)

/-- the block `b` beyond `I` -/
def blk (I : ℕ) (b : ℕ) : Finset ℤ := Icc ((I : ℤ) + 1 + b * I) ((I : ℤ) + (b + 1) * I)

lemma blk_nonempty {I : ℕ} (hI : 1 ≤ I) (b : ℕ) : Nonempty ↥(blk I b) :=
  ⟨⟨(I : ℤ) + 1 + b * I, by
    unfold blk; rw [mem_Icc]; constructor
    · exact le_refl _
    · have : (1 : ℤ) ≤ I := by exact_mod_cast hI
      nlinarith⟩⟩

lemma le_blockMax (z : ℤ → ℝ) (I b : ℕ) {j : ℤ} (hj : j ∈ blk I b) : z j ≤ ⨆ j : ↥(blk I b), z j :=
  le_ciSup (f := fun j : ↥(blk I b) => z j) (Set.finite_range _).bddAbove ⟨j, hj⟩

lemma blockMax_nonneg (z : ℤ → ℝ) (hz : ∀ j, 0 ≤ z j) (I b : ℕ) : 0 ≤ ⨆ j : ↥(blk I b), z j :=
  Real.iSup_nonneg (fun j => hz j)

/-- the block maximum is at most the block sum, written over `t < I` -/
lemma blockMax_le_sum {z : ℤ → ℝ} (hz : ∀ j, 0 ≤ z j) {I : ℕ} (hI : 1 ≤ I) (b : ℕ) :
    (⨆ j : ↥(blk I b), z j) ≤ ∑ t ∈ range I, z ((I : ℤ) + 1 + b * I + t) := by
  haveI := blk_nonempty hI b
  apply ciSup_le
  rintro ⟨j, hj⟩
  unfold blk at hj; rw [mem_Icc] at hj
  have ht : (j - ((I : ℤ) + 1 + b * I)).toNat < I := by
    have : j - ((I : ℤ) + 1 + b * I) < I := by nlinarith [hj.2]
    omega
  have := single_le_sum (f := fun t : ℕ => z ((I : ℤ) + 1 + b * I + t)) (fun t _ => hz _)
    (mem_range.mpr ht)
  rwa [Int.toNat_of_nonneg (by linarith [hj.1]), add_sub_cancel] at this

lemma blockMax_summable {z : ℤ → ℝ} (hz : ∀ j, 0 ≤ z j) (hzs : Summable z) {I : ℕ} (hI : 1 ≤ I) :
    Summable (fun b : ℕ => ⨆ j : ↥(blk I b), z j) := by
  have hs : Summable (fun b : ℕ => ∑ t ∈ range I, z ((I : ℤ) + 1 + b * I + t)) := by
    apply summable_sum
    intro t _
    have hinj : Function.Injective (fun b : ℕ => (I : ℤ) + 1 + b * I + t) := by
      intro a b hab
      simp only at hab
      have hI' : (I : ℤ) ≠ 0 := by exact_mod_cast (by omega : I ≠ 0)
      have : (a : ℤ) * I = b * I := by linarith
      exact_mod_cast mul_right_cancel₀ hI' this
    exact hzs.comp_injective hinj
  exact Summable.of_nonneg_of_le (fun b => blockMax_nonneg z hz I b) (fun b => blockMax_le_sum hz hI b) hs

lemma blockMaxSum_eq (z : ℤ → ℝ) (I : ℕ) : blockMaxSum z I = ∑' b : ℕ, ⨆ j : ↥(blk I b), z j := rfl

/-- one block: at most two modes above the third-rank level -/
lemma block_bound {I : ℕ} (hI : 1 ≤ I) {A₁ V₃ κ : ℝ} (hA : 0 ≤ A₁) (hV : 0 ≤ V₃) (hκ : 0 ≤ κ)
    (z a c : ℤ → ℝ) (hz0 : ∀ j, 0 ≤ z j)
    (hc : ∀ j, c j ≤ A₁ * (κ + Real.sqrt |(j : ℝ)|))
    (hrank : ∀ j₁ j₂ j₃ : ℤ, j₁ < j₂ → j₂ < j₃ → j₃ - j₁ < I → ¬ (V₃ < a j₁ ∧ V₃ < a j₂ ∧ V₃ < a j₃))
    (b : ℕ) :
    ∑ j ∈ blk I b, z j * min (a j) (c j) ≤
      2 * (A₁ * (κ * (⨆ j : ↥(blk I b), z j) + ⨆ j : ↥(blk I b), Real.sqrt |(j : ℝ)| * z j)) +
        V₃ * ∑ j ∈ blk I b, z j := by
  set J := blk I b
  set M := ⨆ j : ↥(blk I b), z j
  set M' := ⨆ j : ↥(blk I b), Real.sqrt |(j : ℝ)| * z j
  have hM0 : 0 ≤ M := blockMax_nonneg z hz0 I b
  have hM'0 : 0 ≤ M' := blockMax_nonneg (fun j : ℤ => Real.sqrt |(j : ℝ)| * z j)
    (fun j => mul_nonneg (Real.sqrt_nonneg _) (hz0 j)) I b
  have hcard : (J.filter (fun j => V₃ < a j)).card ≤ 2 := by
    by_contra hc3
    push_neg at hc3
    obtain ⟨x, y, w, hx, hy, hw, hxy, hxw, hyw⟩ := Finset.two_lt_card_iff.mp hc3
    simp only [mem_filter] at hx hy hw
    have hdiam : ∀ u ∈ J, ∀ v ∈ J, v - u < I := by
      intro u hu v hv
      simp only [J, blk, mem_Icc] at hu hv
      nlinarith [hu.1, hv.2]
    rcases lt_trichotomy x y with h1 | h1 | h1 <;> rcases lt_trichotomy y w with h2 | h2 | h2 <;>
      rcases lt_trichotomy x w with h3 | h3 | h3 <;>
      first
      | exact absurd h1 hxy | exact absurd h2 hyw | exact absurd h3 hxw
      | exact hrank x y w h1 h2 (hdiam x hx.1 w hw.1) ⟨hx.2, hy.2, hw.2⟩
      | exact hrank x w y h3 (by omega) (hdiam x hx.1 y hy.1) ⟨hx.2, hw.2, hy.2⟩
      | exact hrank y x w h1 h3 (hdiam y hy.1 w hw.1) ⟨hy.2, hx.2, hw.2⟩
      | exact hrank y w x h2 (by omega) (hdiam y hy.1 x hx.1) ⟨hy.2, hw.2, hx.2⟩
      | exact hrank w x y h3 h1 (hdiam w hw.1 y hy.1) ⟨hw.2, hx.2, hy.2⟩
      | exact hrank w y x h2 h1 (hdiam w hw.1 x hx.1) ⟨hw.2, hy.2, hx.2⟩
      | omega
  rw [← sum_filter_add_sum_filter_not J (fun j => V₃ < a j)]
  have hA' : ∀ j ∈ J, z j * min (a j) (c j) ≤ A₁ * (κ * M + M') := by
    intro j hj
    have h1 : z j * min (a j) (c j) ≤ z j * (A₁ * (κ + Real.sqrt |(j : ℝ)|)) :=
      mul_le_mul_of_nonneg_left ((min_le_right _ _).trans (hc j)) (hz0 j)
    have h2 : z j ≤ M := le_blockMax z I b hj
    have h3 : Real.sqrt |(j : ℝ)| * z j ≤ M' := le_blockMax (fun j => Real.sqrt |(j : ℝ)| * z j) I b hj
    have : z j * (A₁ * (κ + Real.sqrt |(j : ℝ)|)) = A₁ * (κ * z j + Real.sqrt |(j : ℝ)| * z j) := by ring
    rw [this] at h1
    have h4 : κ * z j + Real.sqrt |(j : ℝ)| * z j ≤ κ * M + M' := by
      have := mul_le_mul_of_nonneg_left h2 hκ
      linarith
    exact h1.trans (mul_le_mul_of_nonneg_left h4 hA)
  have p1 : ∑ j ∈ J.filter (fun j => V₃ < a j), z j * min (a j) (c j) ≤ 2 * (A₁ * (κ * M + M')) := by
    calc _ ≤ ∑ j ∈ J.filter (fun j => V₃ < a j), A₁ * (κ * M + M') :=
          sum_le_sum (fun j hj => hA' j (mem_filter.mp hj).1)
      _ = (J.filter (fun j => V₃ < a j)).card * (A₁ * (κ * M + M')) := by rw [sum_const, nsmul_eq_mul]
      _ ≤ 2 * (A₁ * (κ * M + M')) := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          exact_mod_cast hcard
  have p2 : ∑ j ∈ J.filter (fun j => ¬ V₃ < a j), z j * min (a j) (c j) ≤ V₃ * ∑ j ∈ J, z j := by
    calc _ ≤ ∑ j ∈ J.filter (fun j => ¬ V₃ < a j), V₃ * z j := by
          apply sum_le_sum
          intro j hj
          have := (mem_filter.mp hj).2
          push_neg at this
          rw [mul_comm V₃]
          exact mul_le_mul_of_nonneg_left ((min_le_left _ _).trans this) (hz0 j)
      _ ≤ ∑ j ∈ J, V₃ * z j := by
          apply sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
          intro j _ _
          exact mul_nonneg hV (hz0 j)
      _ = V₃ * ∑ j ∈ J, z j := by rw [mul_sum]
  linarith

/-- one side `j > I`, all blocks -/
lemma side_pos {I : ℕ} (hI : 1 ≤ I) {A₁ V₃ κ : ℝ} (hA : 0 ≤ A₁) (hV : 0 ≤ V₃) (hκ : 0 ≤ κ)
    (z a c : ℤ → ℝ) (hz0 : ∀ j, 0 ≤ z j) (hzs : Summable z)
    (hzs' : Summable (fun j : ℤ => Real.sqrt |(j : ℝ)| * z j))
    (ha0 : ∀ j, 0 ≤ a j) (hc0 : ∀ j, 0 ≤ c j)
    (hc : ∀ j, c j ≤ A₁ * (κ + Real.sqrt |(j : ℝ)|))
    (hrank : ∀ j₁ j₂ j₃ : ℤ, j₁ < j₂ → j₂ < j₃ → j₃ - j₁ < I → ¬ (V₃ < a j₁ ∧ V₃ < a j₂ ∧ V₃ < a j₃))
    (S : Finset ℤ) :
    ∑ j ∈ S.filter (fun j => (I : ℤ) < j), z j * min (a j) (c j) ≤
      2 * (A₁ * (κ * blockMaxSum z I + blockMaxSum (fun j : ℤ => Real.sqrt |(j : ℝ)| * z j) I)) +
        V₃ * ∑' t : ℕ, z ((I : ℤ) + 1 + t) := by
  have hIz : (1 : ℤ) ≤ I := by exact_mod_cast hI
  have hF0 : ∀ j, 0 ≤ z j * min (a j) (c j) := fun j => mul_nonneg (hz0 j) (le_min (ha0 j) (hc0 j))
  set B := S.sup (fun j => j.toNat) + 1 with hB
  have hsub : S.filter (fun j => (I : ℤ) < j) ⊆ (range B).biUnion (blk I) := by
    intro j hj
    rw [mem_filter] at hj
    obtain ⟨hjS, hjI⟩ := hj
    have e := Int.emod_def (j - I - 1) I
    have hr0 := Int.emod_nonneg (j - I - 1) (by omega : (I : ℤ) ≠ 0)
    have hrI := Int.emod_lt_of_pos (j - I - 1) (by omega : (0 : ℤ) < I)
    set q := (j - I - 1) / I with hq
    set r := (j - I - 1) % I with hr
    have hq0 : 0 ≤ q := Int.ediv_nonneg (by omega) (by omega)
    have hqle : q ≤ j - I - 1 := by nlinarith
    have hsup : j.toNat ≤ S.sup (fun j => j.toNat) := le_sup (f := fun j => j.toNat) hjS
    rw [mem_biUnion]
    refine ⟨q.toNat, mem_range.mpr (by omega), ?_⟩
    unfold blk
    rw [mem_Icc, Int.toNat_of_nonneg hq0]
    constructor <;> nlinarith
  have hdisj : Set.PairwiseDisjoint (↑(range B) : Set ℕ) (blk I) := by
    intro b₁ _ b₂ _ hne
    rw [Function.onFun, Finset.disjoint_left]
    intro j h1 h2
    unfold blk at h1 h2
    rw [mem_Icc] at h1 h2
    rcases lt_or_gt_of_ne hne with h | h
    · have : ((b₁ : ℤ) + 1) * I ≤ (b₂ : ℤ) * I :=
        mul_le_mul_of_nonneg_right (by exact_mod_cast h) (by omega)
      linarith [h1.2, h2.1]
    · have : ((b₂ : ℤ) + 1) * I ≤ (b₁ : ℤ) * I :=
        mul_le_mul_of_nonneg_right (by exact_mod_cast h) (by omega)
      linarith [h1.1, h2.2]
  have step1 : ∑ j ∈ S.filter (fun j => (I : ℤ) < j), z j * min (a j) (c j) ≤
      ∑ b ∈ range B, ∑ j ∈ blk I b, z j * min (a j) (c j) := by
    rw [← sum_biUnion hdisj]
    exact sum_le_sum_of_subset_of_nonneg hsub (fun j _ _ => hF0 j)
  have step2 : ∑ b ∈ range B, ∑ j ∈ blk I b, z j * min (a j) (c j) ≤
      ∑ b ∈ range B, (2 * (A₁ * (κ * (⨆ j : ↥(blk I b), z j) +
        ⨆ j : ↥(blk I b), Real.sqrt |(j : ℝ)| * z j)) + V₃ * ∑ j ∈ blk I b, z j) :=
    sum_le_sum (fun b _ => block_bound hI hA hV hκ z a c hz0 hc hrank b)
  have hM := blockMax_summable hz0 hzs hI
  have hM' := blockMax_summable (fun j => mul_nonneg (Real.sqrt_nonneg _) (hz0 j)) hzs' hI
  have s1 : ∑ b ∈ range B, (⨆ j : ↥(blk I b), z j) ≤ blockMaxSum z I :=
    hM.sum_le_tsum _ (fun b _ => blockMax_nonneg z hz0 I b)
  have s2 : ∑ b ∈ range B, (⨆ j : ↥(blk I b), Real.sqrt |(j : ℝ)| * z j) ≤
      blockMaxSum (fun j : ℤ => Real.sqrt |(j : ℝ)| * z j) I :=
    hM'.sum_le_tsum _ (fun b _ => blockMax_nonneg (fun j : ℤ => Real.sqrt |(j : ℝ)| * z j)
      (fun j => mul_nonneg (Real.sqrt_nonneg _) (hz0 j)) I b)
  have s3 : ∑ b ∈ range B, ∑ j ∈ blk I b, z j ≤ ∑' t : ℕ, z ((I : ℤ) + 1 + t) := by
    rw [← sum_biUnion hdisj]
    set F := (range B).biUnion (blk I)
    have hFI : ∀ j ∈ F, (I : ℤ) < j := by
      intro j hj
      rw [mem_biUnion] at hj
      obtain ⟨b, _, hb⟩ := hj
      unfold blk at hb; rw [mem_Icc] at hb
      have : (0 : ℤ) ≤ (b : ℤ) * I := by positivity
      linarith [hb.1]
    have e1 : ∑ j ∈ F, z j = ∑ j ∈ F, z ((I : ℤ) + 1 + ((j - I - 1).toNat : ℕ)) := by
      apply sum_congr rfl
      intro j hj
      have := hFI j hj
      rw [Int.toNat_of_nonneg (by omega)]
      ring_nf
    have hinj : Set.InjOn (fun j : ℤ => (j - I - 1).toNat) F := by
      intro x hx y hy hxy
      have := hFI x hx
      have := hFI y hy
      simp only at hxy
      omega
    rw [e1, ← sum_image (f := fun t : ℕ => z ((I : ℤ) + 1 + t)) hinj]
    have hinj' : Function.Injective (fun t : ℕ => (I : ℤ) + 1 + t) := by
      intro a b h; simp only at h; omega
    exact (hzs.comp_injective hinj').sum_le_tsum _ (fun t _ => hz0 _)
  calc _ ≤ _ := step1
    _ ≤ _ := step2
    _ = 2 * (A₁ * (κ * ∑ b ∈ range B, (⨆ j : ↥(blk I b), z j) +
          ∑ b ∈ range B, (⨆ j : ↥(blk I b), Real.sqrt |(j : ℝ)| * z j))) +
        V₃ * ∑ b ∈ range B, ∑ j ∈ blk I b, z j := by
          simp only [sum_add_distrib, ← mul_sum]
    _ ≤ _ := by
          have := mul_le_mul_of_nonneg_left s1 hκ
          have h2 : A₁ * (κ * ∑ b ∈ range B, (⨆ j : ↥(blk I b), z j) +
              ∑ b ∈ range B, (⨆ j : ↥(blk I b), Real.sqrt |(j : ℝ)| * z j)) ≤
              A₁ * (κ * blockMaxSum z I + blockMaxSum (fun j : ℤ => Real.sqrt |(j : ℝ)| * z j) I) :=
            mul_le_mul_of_nonneg_left (by linarith) hA
          have h3 := mul_le_mul_of_nonneg_left s3 hV
          linarith

/-- both sides `|j| > I` -/
lemma side_both {I : ℕ} (hI : 1 ≤ I) {A₁ V₃ κ : ℝ} (hA : 0 ≤ A₁) (hV : 0 ≤ V₃) (hκ : 0 ≤ κ)
    (z a c : ℤ → ℝ) (hz0 : ∀ j, 0 ≤ z j) (hzev : ∀ j, z (-j) = z j) (hzs : Summable z)
    (hzs' : Summable (fun j : ℤ => Real.sqrt |(j : ℝ)| * z j))
    (ha0 : ∀ j, 0 ≤ a j) (hc0 : ∀ j, 0 ≤ c j)
    (hc : ∀ j, c j ≤ A₁ * (κ + Real.sqrt |(j : ℝ)|))
    (hrank : ∀ j₁ j₂ j₃ : ℤ, j₁ < j₂ → j₂ < j₃ → j₃ - j₁ < I → ¬ (V₃ < a j₁ ∧ V₃ < a j₂ ∧ V₃ < a j₃))
    (S : Finset ℤ) :
    ∑ j ∈ S.filter (fun j => (I : ℤ) < |j|), z j * min (a j) (c j) ≤
      2 * (2 * (A₁ * (κ * blockMaxSum z I + blockMaxSum (fun j : ℤ => Real.sqrt |(j : ℝ)| * z j) I))) +
        V₃ * (2 * ∑' t : ℕ, z ((I : ℤ) + 1 + t)) := by
  have hsplit : ∑ j ∈ S.filter (fun j => (I : ℤ) < |j|), z j * min (a j) (c j) =
      ∑ j ∈ S.filter (fun j => (I : ℤ) < j), z j * min (a j) (c j) +
      ∑ j ∈ S.filter (fun j => j < -(I : ℤ)), z j * min (a j) (c j) := by
    rw [sum_filter, sum_filter, sum_filter, ← sum_add_distrib]
    apply sum_congr rfl
    intro j _
    simp only [lt_abs]
    split_ifs <;> first | (exfalso; omega) | ring
  have hpos := side_pos hI hA hV hκ z a c hz0 hzs hzs' ha0 hc0 hc hrank S
  set T := (S.filter (fun j => j < -(I : ℤ))).image (fun j => -j) with hT
  have hneg_eq : ∑ j ∈ S.filter (fun j => j < -(I : ℤ)), z j * min (a j) (c j) =
      ∑ j ∈ T.filter (fun j => (I : ℤ) < j), z j * min (a (-j)) (c (-j)) := by
    have hTf : T.filter (fun j => (I : ℤ) < j) = T := by
      apply filter_true_of_mem
      intro j hj
      rw [hT, mem_image] at hj
      obtain ⟨k, hk, rfl⟩ := hj
      rw [mem_filter] at hk
      omega
    rw [hTf, hT, sum_image (fun x _ y _ h => neg_inj.mp h)]
    apply sum_congr rfl
    intro j _
    rw [hzev, neg_neg]
  have hneg := side_pos hI hA hV hκ z (fun j => a (-j)) (fun j => c (-j)) hz0 hzs hzs'
    (fun j => ha0 _) (fun j => hc0 _)
    (fun j => by have := hc (-j); simp only [Int.cast_neg, abs_neg] at this; exact this)
    (fun j₁ j₂ j₃ h12 h23 h13 ⟨l1, l2, l3⟩ =>
      hrank (-j₃) (-j₂) (-j₁) (by omega) (by omega) (by omega) ⟨l3, l2, l1⟩) T
  rw [hsplit, hneg_eq]
  linarith

/-- summing the one-sided bound over the other index -/
lemma half_bound {I : ℕ} (X Y : ℤ → ℝ) (hX0 : ∀ j, 0 ≤ X j) (hY0 : ∀ i, 0 ≤ Y i) (G : ℤ → ℤ → ℝ)
    (hG0 : ∀ i j, 0 ≤ G i j) {C D : ℝ} (hC : 0 ≤ C) (hD : 0 ≤ D)
    (hside : ∀ i, i ≠ 0 → ∀ T : Finset ℤ,
      ∑ j ∈ T.filter (fun j => (I : ℤ) < |j|), X j * G i j ≤ C * Real.sqrt |(i : ℝ)| + D)
    (hKs : Summable (fun i : ℤ => if i = 0 then 0 else Real.sqrt |(i : ℝ)| * Y i))
    (hVs : Summable (fun i : ℤ => if i = 0 then 0 else Y i)) (s : Finset (ℤ × ℤ)) :
    ∑ ij ∈ s, (if ij.1 ≠ 0 ∧ (I : ℤ) < |ij.2| then Y ij.1 * (X ij.2 * G ij.1 ij.2) else 0) ≤
      C * (∑' i : ℤ, if i = 0 then 0 else Real.sqrt |(i : ℝ)| * Y i) +
        D * (∑' i : ℤ, if i = 0 then 0 else Y i) := by
  set T₁ := s.image Prod.fst
  set T₂ := s.image Prod.snd
  have hF0 : ∀ ij : ℤ × ℤ, 0 ≤ (if ij.1 ≠ 0 ∧ (I : ℤ) < |ij.2| then Y ij.1 * (X ij.2 * G ij.1 ij.2) else 0) := by
    intro ij; split_ifs
    · exact mul_nonneg (hY0 _) (mul_nonneg (hX0 _) (hG0 _ _))
    · exact le_refl 0
  have hsub : s ⊆ T₁ ×ˢ T₂ := by
    intro ij hij
    rw [mem_product]
    exact ⟨mem_image_of_mem _ hij, mem_image_of_mem _ hij⟩
  have h1 := sum_le_sum_of_subset_of_nonneg hsub (fun ij _ _ => hF0 ij)
  rw [sum_product] at h1
  have h2 : ∀ i ∈ T₁, ∑ j ∈ T₂, (if (i, j).1 ≠ 0 ∧ (I : ℤ) < |(i, j).2| then
      Y (i, j).1 * (X (i, j).2 * G (i, j).1 (i, j).2) else 0) ≤
      C * (if i = 0 then 0 else Real.sqrt |(i : ℝ)| * Y i) + D * (if i = 0 then 0 else Y i) := by
    intro i _
    simp only
    by_cases hi : i = 0
    · simp [hi]
    · simp only [hi, ne_eq, not_false_eq_true, true_and, if_false]
      rw [← sum_filter, ← mul_sum]
      have := mul_le_mul_of_nonneg_left (hside i hi T₂) (hY0 i)
      nlinarith
  have h3 := sum_le_sum h2
  rw [sum_add_distrib, ← mul_sum, ← mul_sum] at h3
  have hK := hKs.sum_le_tsum T₁ (fun i _ => by split_ifs <;> [exact le_refl 0; exact mul_nonneg (Real.sqrt_nonneg _) (hY0 i)])
  have hV := hVs.sum_le_tsum T₁ (fun i _ => by split_ifs <;> [exact le_refl 0; exact hY0 i])
  have := mul_le_mul_of_nonneg_left hK hC
  have := mul_le_mul_of_nonneg_left hV hD
  linarith

lemma tsum_ite_nonneg (Y : ℤ → ℝ) (hY : ∀ i, 0 ≤ Y i) : 0 ≤ ∑' i : ℤ, (if i = 0 then 0 else Y i) :=
  tsum_nonneg (fun i => by split_ifs <;> [exact le_refl 0; exact hY i])

lemma blockMaxSum_nonneg (z : ℤ → ℝ) (hz : ∀ j, 0 ≤ z j) (I : ℕ) : 0 ≤ blockMaxSum z I :=
  tsum_nonneg (fun b => blockMax_nonneg z hz I b)

/-- F2 (PG §2 second bullet, NB §4): the clipped cost outside the box -/
theorem out_le {Z Z₀ : ℕ} {R : ℤ} (P : Par) (I : ℕ) (hI : 1 ≤ I) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀)
    (hR : IsCoprime R (Z : ℤ)) (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) :
    outEx P Z₀ I Z R ≤
      let A₁ : ℝ := (Z₀ : ℝ) ^ (-(1 / 4 : ℝ))
      let V₃ : ℝ := ((I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ)
      let xs : ℤ → ℝ := fun j => |coef P.w P.h j|
      let ys : ℤ → ℝ := fun i => |coef P.p P.c i|
      let Vy : ℝ := ∑' i : ℤ, if i = 0 then 0 else ys i
      let Ky : ℝ := ∑' i : ℤ, if i = 0 then 0 else Real.sqrt |(i : ℝ)| * ys i
      let Ux : ℝ := ∑' j : ℤ, if j = 0 then 0 else xs j
      let Hx : ℝ := ∑' j : ℤ, if j = 0 then 0 else Real.sqrt |(j : ℝ)| * xs j
      let u' : ℝ := 2 * ∑' j : ℕ, xs ((I : ℤ) + 1 + j)
      let v' : ℝ := 2 * ∑' i : ℕ, ys ((I : ℤ) + 1 + i)
      (2 * A₁ * (2 * blockMaxSum xs I * Ky + 2 * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * xs j) I * Vy) +
         V₃ * u' * Vy) +
      (2 * A₁ * (2 * blockMaxSum ys I * Hx + 2 * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * ys i) I * Ux) +
         V₃ * v' * Ux) := by
  let A₁ : ℝ := (Z₀ : ℝ) ^ (-(1 / 4 : ℝ))
  let V₃ : ℝ := ((I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ)
  let xs : ℤ → ℝ := fun j => |coef P.w P.h j|
  let ys : ℤ → ℝ := fun i => |coef P.p P.c i|
  let Vy : ℝ := ∑' i : ℤ, if i = 0 then 0 else ys i
  let Ky : ℝ := ∑' i : ℤ, if i = 0 then 0 else Real.sqrt |(i : ℝ)| * ys i
  let Ux : ℝ := ∑' j : ℤ, if j = 0 then 0 else xs j
  let Hx : ℝ := ∑' j : ℤ, if j = 0 then 0 else Real.sqrt |(j : ℝ)| * xs j
  let u' : ℝ := 2 * ∑' j : ℕ, xs ((I : ℤ) + 1 + j)
  let v' : ℝ := 2 * ∑' i : ℕ, ys ((I : ℤ) + 1 + i)
  have hZp : 0 < Z := lt_of_lt_of_le hZ0 hZ
  have hZ0R : (0 : ℝ) < Z₀ := by exact_mod_cast hZ0
  have hA : 0 ≤ A₁ := Real.rpow_nonneg hZ0R.le _
  have hV : 0 ≤ V₃ := Real.rpow_nonneg (by positivity) _
  have hx0 : ∀ j, 0 ≤ xs j := fun j => abs_nonneg _
  have hy0 : ∀ i, 0 ≤ ys i := fun i => abs_nonneg _
  have hxev : ∀ j, xs (-j) = xs j := fun j => by simp only [xs, coef_neg]
  have hyev : ∀ i, ys (-i) = ys i := fun i => by simp only [ys, coef_neg]
  have hxs : Summable xs := coef_summable hh
  have hys : Summable ys := coef_summable hc
  have hxs' : Summable (fun j : ℤ => Real.sqrt |(j : ℝ)| * xs j) := sqrt_coef_summable hh
  have hys' : Summable (fun i : ℤ => Real.sqrt |(i : ℝ)| * ys i) := sqrt_coef_summable hc
  have hite : ∀ (F : ℤ → ℝ), Summable F → (∀ i, 0 ≤ F i) → Summable (fun i : ℤ => if i = 0 then 0 else F i) :=
    fun F hF h0 => Summable.of_nonneg_of_le (fun i => by split_ifs <;> [exact le_refl 0; exact h0 i])
      (fun i => by split_ifs <;> [exact h0 i; exact le_refl _]) hF
  have hsq0 : ∀ (z : ℤ → ℝ), (∀ j, 0 ≤ z j) → ∀ j : ℤ, 0 ≤ Real.sqrt |(j : ℝ)| * z j :=
    fun z hz j => mul_nonneg (Real.sqrt_nonneg _) (hz j)
  have hal := alpha_nonneg Z R
  have hcl : ∀ ij, 0 ≤ clip Z₀ ij := clip_nonneg _ hZ0R.le
  have hmin0 : ∀ ij, 0 ≤ min (alpha Z R ij) (clip Z₀ ij) := fun ij => le_min (hal ij) (hcl ij)
  obtain ⟨u, hu⟩ := gcd_shift hR
  -- the two one-sided bounds
  have sideJ : ∀ i : ℤ, i ≠ 0 → ∀ T : Finset ℤ,
      ∑ j ∈ T.filter (fun j => (I : ℤ) < |j|), xs j * min (alpha Z R (i, j)) (clip Z₀ (i, j)) ≤
        (4 * A₁ * blockMaxSum xs I) * Real.sqrt |(i : ℝ)| +
          (4 * A₁ * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * xs j) I + V₃ * u') := by
    intro i _ T
    have := side_both hI hA hV (Real.sqrt_nonneg |(i : ℝ)|) xs (fun j => alpha Z R (i, j))
      (fun j => clip Z₀ (i, j)) hx0 hxev hxs hxs' (fun j => hal _) (fun j => hcl _)
      (fun j => clip_le hZ0R i j)
      (fun j₁ j₂ j₃ h12 h23 h13 => by
        have hr := rank_three hZp (j₁ + i * u) (j₂ + i * u) (j₃ + i * u) I (by linarith) (by linarith)
          (by linarith)
        rw [← hu i j₁, ← hu i j₂, ← hu i j₃] at hr
        exact three_alpha hZ0 hZ hr (alpha_sq hZp R (i, j₁)) (alpha_sq hZp R (i, j₂)) (alpha_sq hZp R (i, j₃)))
      T
    simp only [u']
    linarith
  have sideI : ∀ j : ℤ, j ≠ 0 → ∀ T : Finset ℤ,
      ∑ i ∈ T.filter (fun i => (I : ℤ) < |i|), ys i * min (alpha Z R (i, j)) (clip Z₀ (i, j)) ≤
        (4 * A₁ * blockMaxSum ys I) * Real.sqrt |(j : ℝ)| +
          (4 * A₁ * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * ys i) I + V₃ * v') := by
    intro j _ T
    have := side_both hI hA hV (Real.sqrt_nonneg |(j : ℝ)|) ys (fun i => alpha Z R (i, j))
      (fun i => clip Z₀ (i, j)) hy0 hyev hys hys' (fun i => hal _) (fun i => hcl _)
      (fun i => by have := clip_le hZ0R i j; linarith)
      (fun i₁ i₂ i₃ h12 h23 h13 => by
        have hr := rank_three hZp (i₁ + j * R) (i₂ + j * R) (i₃ + j * R) I (by linarith) (by linarith)
          (by linarith)
        exact three_alpha hZ0 hZ hr (alpha_sq hZp R (i₁, j)) (alpha_sq hZp R (i₂, j)) (alpha_sq hZp R (i₃, j)))
      T
    simp only [v']
    linarith
  have hBx := blockMaxSum_nonneg xs hx0 I
  have hBx' := blockMaxSum_nonneg _ (hsq0 xs hx0) I
  have hBy := blockMaxSum_nonneg ys hy0 I
  have hBy' := blockMaxSum_nonneg _ (hsq0 ys hy0) I
  have hu' : 0 ≤ u' := by simp only [u']; exact mul_nonneg zero_le_two (tsum_nonneg (fun t => hx0 _))
  have hv' : 0 ≤ v' := by simp only [v']; exact mul_nonneg zero_le_two (tsum_nonneg (fun t => hy0 _))
  have hVy : 0 ≤ Vy := tsum_ite_nonneg ys hy0
  have hKy : 0 ≤ Ky := tsum_ite_nonneg _ (hsq0 ys hy0)
  have hUx : 0 ≤ Ux := tsum_ite_nonneg xs hx0
  have hHx : 0 ≤ Hx := tsum_ite_nonneg _ (hsq0 xs hx0)
  have hrhs0 : 0 ≤ (2 * A₁ * (2 * blockMaxSum xs I * Ky + 2 * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * xs j) I * Vy) +
         V₃ * u' * Vy) +
      (2 * A₁ * (2 * blockMaxSum ys I * Hx + 2 * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * ys i) I * Ux) +
         V₃ * v' * Ux) := by positivity
  refine tsum_le_of_sum_le' hrhs0 (fun s => ?_)
  -- split into the two halves
  set fJ : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ (I : ℤ) < |ij.2| then
    ys ij.1 * (xs ij.2 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) else 0 with hfJ
  set fI : ℤ × ℤ → ℝ := fun ij => if ij.2 ≠ 0 ∧ (I : ℤ) < |ij.1| then
    xs ij.2 * (ys ij.1 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) else 0 with hfI
  have hpt : ∀ ij ∈ s, (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
      wt P ij * min (alpha Z R ij) (clip Z₀ ij) else 0) ≤ fJ ij + fI ij := by
    intro ij _
    have fJ0 : 0 ≤ fJ ij := by
      simp only [hfJ]; split_ifs
      · exact mul_nonneg (hy0 _) (mul_nonneg (hx0 _) (hmin0 _))
      · exact le_refl 0
    have fI0 : 0 ≤ fI ij := by
      simp only [hfI]; split_ifs
      · exact mul_nonneg (hx0 _) (mul_nonneg (hy0 _) (hmin0 _))
      · exact le_refl 0
    split_ifs with hc'
    · obtain ⟨h1, h2, h3⟩ := hc'
      have hwt : wt P ij * min (alpha Z R ij) (clip Z₀ ij) =
          ys ij.1 * (xs ij.2 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) := by
        simp only [wt, xs, ys]; ring
      rcases h3 with h3 | h3
      · have hc2 : ij.2 ≠ 0 ∧ (I : ℤ) < |ij.1| := ⟨h2, h3⟩
        have : fI ij = xs ij.2 * (ys ij.1 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) := by
          simp only [hfI, if_pos hc2]
        rw [hwt]; linarith
      · have hc2 : ij.1 ≠ 0 ∧ (I : ℤ) < |ij.2| := ⟨h1, h3⟩
        have : fJ ij = ys ij.1 * (xs ij.2 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) := by
          simp only [hfJ, if_pos hc2]
        rw [hwt]; linarith
    · linarith
  have hsum := sum_le_sum hpt
  rw [sum_add_distrib] at hsum
  -- the J half
  have hJ := half_bound (I := I) xs ys hx0 hy0 (fun i j => min (alpha Z R (i, j)) (clip Z₀ (i, j)))
    (fun i j => hmin0 _) (by positivity) (by positivity) sideJ
    (hite _ hys' (hsq0 ys hy0)) (hite _ hys hy0) s
  -- the I half, by swapping
  have hI' := half_bound (I := I) ys xs hy0 hx0 (fun j i => min (alpha Z R (i, j)) (clip Z₀ (i, j)))
    (fun j i => hmin0 _) (by positivity) (by positivity) sideI
    (hite _ hxs' (hsq0 xs hx0)) (hite _ hxs hx0) (s.image Prod.swap)
  rw [sum_image (fun x _ y _ h => Prod.swap_injective h)] at hI'
  have eJ : ∑ ij ∈ s, fJ ij = ∑ ij ∈ s, (if ij.1 ≠ 0 ∧ (I : ℤ) < |ij.2| then
      ys ij.1 * (xs ij.2 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) else 0) := rfl
  have eI : ∑ ij ∈ s, fI ij = ∑ ij ∈ s, (if (Prod.swap ij).1 ≠ 0 ∧ (I : ℤ) < |(Prod.swap ij).2| then
      xs (Prod.swap ij).1 * (ys (Prod.swap ij).2 *
        min (alpha Z R ((Prod.swap ij).2, (Prod.swap ij).1)) (clip Z₀ ((Prod.swap ij).2, (Prod.swap ij).1)))
      else 0) := by
    apply sum_congr rfl; intro ij _; simp only [hfI, Prod.fst_swap, Prod.snd_swap]
  rw [← eJ] at hJ
  rw [← eI] at hI'
  have e1 : ∑ ij ∈ s, (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
      wt P ij * min (alpha Z R ij) (clip Z₀ ij) else 0) =
      ∑ ij ∈ s, (fun ij : ℤ × ℤ => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
      wt P ij * min (alpha Z R ij) (clip Z₀ ij) else 0) ij := rfl
  have target : (4 * A₁ * blockMaxSum xs I) * Ky + (4 * A₁ * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * xs j) I
      + V₃ * u') * Vy + ((4 * A₁ * blockMaxSum ys I) * Hx +
      (4 * A₁ * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * ys i) I + V₃ * v') * Ux) =
      (2 * A₁ * (2 * blockMaxSum xs I * Ky + 2 * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * xs j) I * Vy) +
         V₃ * u' * Vy) +
      (2 * A₁ * (2 * blockMaxSum ys I * Hx + 2 * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * ys i) I * Ux) +
         V₃ * v' * Ux) := by ring
  have hJ' : ∑ ij ∈ s, fJ ij ≤ (4 * A₁ * blockMaxSum xs I) * Ky +
      (4 * A₁ * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * xs j) I + V₃ * u') * Vy := hJ
  have hI'' : ∑ ij ∈ s, fI ij ≤ (4 * A₁ * blockMaxSum ys I) * Hx +
      (4 * A₁ * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * ys i) I + V₃ * v') * Ux := hI'
  have final : ∑ ij ∈ s, (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
      wt P ij * min (alpha Z R ij) (clip Z₀ ij) else 0) ≤
      (2 * A₁ * (2 * blockMaxSum xs I * Ky + 2 * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * xs j) I * Vy) +
         V₃ * u' * Vy) +
      (2 * A₁ * (2 * blockMaxSum ys I * Hx + 2 * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * ys i) I * Ux) +
         V₃ * v' * Ux) := by
    rw [← target]
    linarith
  exact final

end F12S.R6
