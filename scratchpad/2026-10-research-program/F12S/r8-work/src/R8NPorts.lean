import R8Defs
import R6Split
import R6Joint

/-!
# Round 8, track N, leg N2: round 6's cost lemmas for abstract even weights (`R8NPorts`)

G1 `split_G`, G2 `box_le_G`, G3 `out_le_G`, G4 `line_le_G` of the sketch `R8Layer.lean`: the proofs of round 6's
`split'` (`R6Split`), `box_le'` (`R6Joint`, with E1 `chord`, E2 `clipped_dir` and the halving lemmas), `out_le`
and `line_le` (`R6Split`), with `|coef P.w P.h ·| ↦ x`, `|coef P.p P.c ·| ↦ y`, `P.w ↦ x 0`, `P.p ↦ y 0`. What the
proofs use of the weights is `EvenW` (non-negative, even, summable, `√|n|`-summable); the one use of a property of
`coef` beyond that, the bound `|coef| ≤ 1` in `line_le`'s summability step, is replaced by `y_i ≤ Σ' y`.
Generic lemmas of round 6 (`rho_split`, `joint'`, `side_both`, `half_bound`, `collinear`, …) are used as they are.
-/

set_option linter.unusedVariables false

namespace F12S.R8

open Real Finset F12S F12S.R6

/-! ## Weights -/

lemma wtG_nonneg {x y : ℤ → ℝ} (hx : EvenW x) (hy : EvenW y) (ij : ℤ × ℤ) : 0 ≤ wtG x y ij :=
  mul_nonneg (hy.1 _) (hx.1 _)

lemma wtG_summable {x y : ℤ → ℝ} (hx : EvenW x) (hy : EvenW y) : Summable (wtG x y) :=
  summable_prod_gen y x hy.2.2.1 hx.2.2.1 (fun n => hy.1 n) (fun n => hx.1 n)

lemma summable_le_wtG {x y : ℤ → ℝ} (hx : EvenW x) (hy : EvenW y) (K : ℝ) (F : ℤ × ℤ → ℝ)
    (h0 : ∀ ij, 0 ≤ F ij) (hle : ∀ ij, F ij ≤ K * wtG x y ij) : Summable F :=
  Summable.of_nonneg_of_le h0 hle ((wtG_summable hx hy).mul_left K)

/-! ## G1 -/

/-- G1: round 6 `split'` with `|coef P.w P.h ·| ↦ x`, `|coef P.p P.c ·| ↦ y`, `P.w ↦ x 0`, `P.p ↦ y 0` -/
theorem split_G {Z Z₀ T : ℕ} {R : ℤ} (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (I : ℕ) (hZ : Z₀ ≤ Z)
    (hZ0 : 0 < Z₀) (hT : 0 < T) {S b₀ : ℝ}
    (hS : Real.sqrt Z / T ≤ S) (hb : 1 / (4 * Real.sqrt T) ≤ b₀) (hs : 0 < S - b₀) :
    (∑' ij : ℤ × ℤ, if ij = 0 then 0 else wtG x y ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2)) ≤
      S * ((∑' j : ℤ, x j) * (∑' i : ℤ, y i) - x 0 * y 0) +
      axisExG x y (S - b₀) Z R + boxExG x y (S - b₀) Z₀ I Z R + outExG x y Z₀ I Z R + lineExG x y Z₀ Z R := by
  have hZp : 0 < Z := lt_of_lt_of_le hZ0 hZ
  have hS0 : 0 ≤ S := le_trans (by positivity) hS
  set s := S - b₀ with hsdef
  set fb : ℤ × ℤ → ℝ := fun ij => if ij = 0 then 0 else S * wtG x y ij with hfb
  set fa : ℤ × ℤ → ℝ := fun ij =>
    if ij ≠ 0 ∧ (ij.1 = 0 ∨ ij.2 = 0) then wtG x y ij * max 0 (alpha Z R ij - s) else 0 with hfa
  set box : Finset (ℤ × ℤ) := Icc (-(I : ℤ)) I ×ˢ Icc (-(I : ℤ)) I with hbox
  set fx : ℤ × ℤ → ℝ := fun ij => if ij ∈ box then
    (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then wtG x y ij * max 0 (min (alpha Z R ij) (clip Z₀ ij) - s) else 0) else 0
    with hfx
  set fo : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
    wtG x y ij * min (alpha Z R ij) (clip Z₀ ij) else 0 with hfo
  set fl : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then wtG x y ij * max 0 (alpha Z R ij - clip Z₀ ij)
    else 0 with hfl
  have hcl : ∀ ij, 0 ≤ clip Z₀ ij := clip_nonneg _ (by positivity)
  have hal := alpha_nonneg Z R
  have ha1 := alpha_le_one hZp R
  have hwt := wtG_nonneg hx hy
  have sb : Summable fb := summable_le_wtG hx hy S fb
    (fun ij => by simp only [hfb]; split_ifs <;> [exact le_refl 0; exact mul_nonneg hS0 (hwt ij)])
    (fun ij => by simp only [hfb]; split_ifs <;> [exact mul_nonneg hS0 (hwt ij); exact le_refl _])
  have sa : Summable fa := summable_le_wtG hx hy 1 fa
    (fun ij => by simp only [hfa]; split_ifs <;> [exact mul_nonneg (hwt ij) (le_max_left _ _); exact le_refl 0])
    (fun ij => by
      simp only [hfa]; split_ifs
      · rw [one_mul]; apply mul_le_of_le_one_right (hwt ij)
        exact max_le zero_le_one (by linarith [ha1 ij])
      · rw [one_mul]; exact hwt ij)
  have sx : Summable fx := by
    apply summable_of_ne_finset_zero (s := box)
    intro ij hij; simp only [hfx, if_neg hij]
  have so : Summable fo := summable_le_wtG hx hy 1 fo
    (fun ij => by
      simp only [hfo]; split_ifs
      · exact mul_nonneg (hwt ij) (le_min (hal ij) (hcl ij))
      · exact le_refl 0)
    (fun ij => by
      simp only [hfo]; split_ifs
      · rw [one_mul]; apply mul_le_of_le_one_right (hwt ij)
        exact (min_le_left _ _).trans (ha1 ij)
      · rw [one_mul]; exact hwt ij)
  have sl : Summable fl := summable_le_wtG hx hy 1 fl
    (fun ij => by
      simp only [hfl]; split_ifs
      · exact mul_nonneg (hwt ij) (le_max_left _ _)
      · exact le_refl 0)
    (fun ij => by
      simp only [hfl]; split_ifs
      · rw [one_mul]; apply mul_le_of_le_one_right (hwt ij)
        exact max_le zero_le_one (by linarith [ha1 ij, hcl ij])
      · rw [one_mul]; exact hwt ij)
  have hpt : ∀ ij : ℤ × ℤ, (if ij = 0 then 0 else wtG x y ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2)) ≤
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
    have e1 : wtG x y ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) ≤
        S * wtG x y ij + wtG x y ij * max 0 (alpha Z R ij - s) := by
      have := mul_le_mul_of_nonneg_left hrho (hwt ij)
      unfold alpha; rw [hsdef]; linarith
    have hfb' : fb ij = S * wtG x y ij := by simp only [hfb, if_neg h0]
    rw [hfb']
    by_cases hax : ij.1 = 0 ∨ ij.2 = 0
    · have hc1 : ij ≠ 0 ∧ (ij.1 = 0 ∨ ij.2 = 0) := ⟨h0, hax⟩
      have : fa ij = wtG x y ij * max 0 (alpha Z R ij - s) := by simp only [hfa, if_pos hc1]
      linarith
    · have hmix : ij.1 ≠ 0 ∧ ij.2 ≠ 0 := by tauto
      have hl' : fl ij = wtG x y ij * max 0 (alpha Z R ij - clip Z₀ ij) := by simp only [hfl, if_pos hmix]
      by_cases hin : ij ∈ box
      · have hx' : fx ij = wtG x y ij * max 0 (min (alpha Z R ij) (clip Z₀ ij) - s) := by
          simp only [hfx, if_pos hin, if_pos hmix]
        have := mul_le_mul_of_nonneg_left (max_split1 (alpha Z R ij) (clip Z₀ ij) s) (hwt ij)
        rw [mul_add] at this
        linarith
      · have hout : (I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2| := by
          by_contra hc'
          push Not at hc'
          apply hin
          rw [hbox, mem_product, mem_Icc, mem_Icc]
          exact ⟨abs_le.mp hc'.1, abs_le.mp hc'.2⟩
        have hc2 : ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) := ⟨hmix.1, hmix.2, hout⟩
        have ho' : fo ij = wtG x y ij * min (alpha Z R ij) (clip Z₀ ij) := by
          simp only [hfo, if_pos hc2]
        have := mul_le_mul_of_nonneg_left (max_split2 (clip Z₀ ij) (hal ij) hs.le) (hwt ij)
        rw [mul_add] at this
        linarith
  have hlhs_s : Summable (fun ij : ℤ × ℤ => if ij = 0 then 0 else
      wtG x y ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2)) :=
    Summable.of_nonneg_of_le (fun ij => by
        split_ifs
        · exact le_refl 0
        · exact mul_nonneg (hwt ij) (rho_nonneg _ _)) hpt
      ((((sb.add sa).add sx).add so).add sl)
  have hsum := hlhs_s.tsum_le_tsum hpt ((((sb.add sa).add sx).add so).add sl)
  rw [(((sb.add sa).add sx).add so).tsum_add sl, ((sb.add sa).add sx).tsum_add so, (sb.add sa).tsum_add sx,
    sb.tsum_add sa] at hsum
  have ea : ∑' ij, fa ij = axisExG x y s Z R := rfl
  have eo : ∑' ij, fo ij = outExG x y Z₀ I Z R := rfl
  have el : ∑' ij, fl ij = lineExG x y Z₀ Z R := rfl
  have ex : ∑' ij, fx ij = boxExG x y s Z₀ I Z R := by
    rw [tsum_eq_sum (s := box) (fun ij hij => by simp only [hfx, if_neg hij])]
    rw [show boxExG x y s Z₀ I Z R = ∑ ij ∈ box, (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then
        wtG x y ij * max 0 (min (alpha Z R ij) (clip Z₀ ij) - s) else 0) by
      unfold boxExG; rw [hbox, sum_product]]
    apply sum_congr rfl
    intro ij hij
    simp only [hfx, if_pos hij]
  have eb : ∑' ij, fb ij = S * ((∑' j : ℤ, x j) * (∑' i : ℤ, y i) - x 0 * y 0) := by
    have hsw := wtG_summable hx hy
    have h1 : ∑' ij, fb ij = S * (∑' ij, wtG x y ij - wtG x y 0) := by
      have H := (hsw.hasSum.update 0 0).mul_left S
      have hfun : fb = fun ij => S * Function.update (wtG x y) 0 0 ij := by
        funext ij
        simp only [hfb, Function.update_apply]
        split_ifs <;> simp
      rw [hfun, H.tsum_eq]
      ring
    have hny : Summable (fun n : ℤ => ‖y n‖) := by
      simpa [Real.norm_eq_abs, abs_of_nonneg (hy.1 _)] using hy.2.2.1
    have hnx : Summable (fun n : ℤ => ‖x n‖) := by
      simpa [Real.norm_eq_abs, abs_of_nonneg (hx.1 _)] using hx.2.2.1
    have h2 : ∑' ij, wtG x y ij = (∑' n, y n) * (∑' n, x n) :=
      (tsum_prod_gen y x hny hnx).symm
    have hwt0 : wtG x y 0 = y 0 * x 0 := rfl
    rw [h1, h2, hwt0]
    ring
  rw [ea, eo, el, ex, eb] at hsum
  exact hsum

/-! ## G2: E1, E2 and the halving for abstract weights -/

/-- E1 for abstract weights -/
theorem chordG (x y : ℤ → ℝ) (hx0 : ∀ n, 0 ≤ x n) (hy0 : ∀ n, 0 ≤ y n) {Z₀ s U B C : ℝ} (K L N : ℕ)
    (hU : 0 < U) (hC : 0 ≤ C)
    (h0 : fPG x y Z₀ s K L N 0 ≤ B) (hUb : fPG x y Z₀ s K L N U ≤ B + C * U) {t : ℝ} (ht : 0 ≤ t) :
    fPG x y Z₀ s K L N (min t U) ≤ B + C * t := by
  set l := min t U / U with hldef
  have hm0 : 0 ≤ min t U := le_min ht hU.le
  have hl0 : 0 ≤ l := div_nonneg hm0 hU.le
  have hl1 : l ≤ 1 := (div_le_one hU).mpr (min_le_right _ _)
  have hlU : l * U = min t U := div_mul_cancel₀ _ hU.ne'
  have hconv : fPG x y Z₀ s K L N (min t U) ≤
      (1 - l) * fPG x y Z₀ s K L N 0 + l * fPG x y Z₀ s K L N U := by
    unfold fPG
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro k _
    have hb : 0 ≤ Real.sqrt ((k : ℝ) / Z₀) := Real.sqrt_nonneg _
    have ha : 0 ≤ 2 * x ((k * N : ℕ) : ℤ) * y ((k * L : ℕ) : ℤ) :=
      mul_nonneg (mul_nonneg zero_le_two (hx0 _)) (hy0 _)
    have h := conv_term (s := s) (U := U) hb hl0 hl1
    rw [hlU] at h
    have h' := mul_le_mul_of_nonneg_left h ha
    linarith
  have hl1' : 0 ≤ 1 - l := by linarith
  have e1 := mul_le_mul_of_nonneg_left h0 hl1'
  have e2 := mul_le_mul_of_nonneg_left hUb hl0
  have e3 := mul_le_mul_of_nonneg_left (min_le_left t U) hC
  have e4 : l * (B + C * U) = l * B + C * (l * U) := by ring
  rw [hlU] at e4
  nlinarith

lemma even_natAbs (x : ℤ → ℝ) (hev : ∀ n, x (-n) = x n) (k : ℕ) (n : ℤ) :
    x ((k * n.natAbs : ℕ) : ℤ) = x ((k : ℤ) * n) := by
  rcases Int.natAbs_eq n with hn | hn
  · have e : ((k * n.natAbs : ℕ) : ℤ) = (k : ℤ) * n := by rw [Nat.cast_mul]; linear_combination (-(k : ℤ)) * hn
    rw [e]
  · have e : ((k * n.natAbs : ℕ) : ℤ) = -((k : ℤ) * n) := by rw [Nat.cast_mul]; linear_combination (k : ℤ) * hn
    rw [e, hev]

/-- E2 for abstract weights -/
theorem clipped_dirG {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (hZ : Z₀ ≤ Z)
    (hZ0 : 2 ≤ Z₀) (s : ℝ) (I L : ℕ) (n : ℤ) (hL : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1) :
    (∑ k ∈ Icc 1 (min (I / L) (I / n.natAbs)),
        2 * wtG x y (((k * L : ℕ) : ℤ), (k : ℤ) * n) *
          max 0 (min (alpha Z R ((k * L : ℕ), (k : ℤ) * n)) (clip Z₀ ((k * L : ℕ), (k : ℤ) * n)) - s)) ≤
      fPG x y Z₀ s (min (I / L) (I / n.natAbs)) L n.natAbs
        (min (Real.logb 2 (Int.gcd (Z : ℤ) (L + n * R)) * Real.logb 2 Z₀ / Real.logb 2 Z)
             ((1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2)))) := by
  have hZpos : 0 < Z := by omega
  have hZr : (2 : ℝ) ≤ Z := by exact_mod_cast (by omega : 2 ≤ Z)
  have hZ0r : (2 : ℝ) ≤ Z₀ := by exact_mod_cast hZ0
  have hZZ : (Z₀ : ℝ) ≤ Z := by exact_mod_cast hZ
  set G := Int.gcd (Z : ℤ) (L + n * R) with hGdef
  have hGZ : G ∣ Z := Int.ofNat_dvd.mp (Int.gcd_dvd_left _ _)
  have hGpos : 0 < G := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hZpos.ne')
  have hGr : (1 : ℝ) ≤ G := by exact_mod_cast hGpos
  have hGZr : (G : ℝ) ≤ Z := by exact_mod_cast Nat.le_of_dvd hZpos hGZ
  set tP := Real.logb 2 G * Real.logb 2 Z₀ / Real.logb 2 Z with htP
  set UP := (1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2)) with hUP
  have hz : 0 < Real.logb 2 (Z : ℝ) := Real.logb_pos (by norm_num) (by linarith)
  have hz0 : 0 < Real.logb 2 (Z₀ : ℝ) := Real.logb_pos (by norm_num) (by linarith)
  have ha0 : 0 ≤ Real.logb 2 (G : ℝ) := Real.logb_nonneg (by norm_num) hGr
  have haz : Real.logb 2 (G : ℝ) ≤ Real.logb 2 Z := Real.logb_le_logb_of_le (by norm_num) (by linarith) hGZr
  have hz0z : Real.logb 2 (Z₀ : ℝ) ≤ Real.logb 2 Z := Real.logb_le_logb_of_le (by norm_num) (by linarith) hZZ
  have hexpo : Real.logb 2 (G : ℝ) + Real.logb 2 Z₀ ≤ tP + Real.logb 2 Z := by
    rw [htP, div_add' _ _ _ hz.ne', le_div_iff₀ hz]
    nlinarith [mul_nonneg (sub_nonneg.mpr haz) (sub_nonneg.mpr hz0z)]
  have hGZ0 : (G : ℝ) * Z₀ ≤ (2 : ℝ) ^ tP * Z := by
    have h := Real.rpow_le_rpow_of_exponent_le (by norm_num : (1 : ℝ) ≤ 2) hexpo
    rwa [Real.rpow_add (by norm_num), Real.rpow_add (by norm_num), Real.rpow_logb (by norm_num) (by norm_num)
      (by linarith), Real.rpow_logb (by norm_num) (by norm_num) (by linarith),
      Real.rpow_logb (by norm_num) (by norm_num) (by linarith)] at h
  have hQ : 0 < (L : ℝ) ^ 2 + (n : ℝ) ^ 2 := by
    have : (1 : ℝ) ≤ L := by exact_mod_cast hL
    positivity
  unfold fPG
  apply Finset.sum_le_sum
  intro k hk
  have hk1 : 1 ≤ k := (Finset.mem_Icc.mp hk).1
  have hkr : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hw : wtG x y (((k * L : ℕ) : ℤ), (k : ℤ) * n) =
      x ((k * n.natAbs : ℕ) : ℤ) * y ((k * L : ℕ) : ℤ) := by
    unfold wtG; rw [even_natAbs x hx.2.1, mul_comm]
  set A : ℝ → ℝ := fun t => Real.sqrt ((k : ℝ) / Z₀) * (2 : ℝ) ^ (t / 2) with hA
  have hAsq : ∀ t, A t = Real.sqrt ((k : ℝ) * (2 : ℝ) ^ t / Z₀) := by
    intro t
    simp only [hA]
    rw [mul_div_right_comm, Real.sqrt_mul (by positivity), Real.sqrt_eq_rpow ((2 : ℝ) ^ t),
      ← Real.rpow_mul (by norm_num)]
    ring_nf
  have hal : alpha Z R ((k * L : ℕ), (k : ℤ) * n) ≤ A tP := by
    unfold alpha
    simp only
    have e : rN Z R (((k * L : ℕ) : ℤ)) ((k : ℤ) * n) = rN Z R (L : ℤ) n / Nat.gcd k (rN Z R (L : ℤ) n) := by
      rw [← den_multiple hZpos R (L : ℤ) n k hk1]; push_cast; rfl
    rw [e]
    set r := rN Z R (L : ℤ) n with hr
    have hrG : r * G = Z := by
      rw [hr]; unfold rN; exact Nat.div_mul_cancel hGZ
    have hrpos : 0 < r := by
      rcases Nat.eq_zero_or_pos r with h | h
      · rw [h, zero_mul] at hrG; omega
      · exact h
    have hgk : Nat.gcd k r ≤ k := Nat.le_of_dvd (by omega) (Nat.gcd_dvd_left _ _)
    have hr' : r / Nat.gcd k r * Nat.gcd k r = r := Nat.div_mul_cancel (Nat.gcd_dvd_right _ _)
    set r' := r / Nat.gcd k r with hr'def
    have hr'pos : 0 < r' := by
      rcases Nat.eq_zero_or_pos r' with h | h
      · rw [h, zero_mul] at hr'; omega
      · exact h
    have hZle : Z ≤ k * G * r' := by
      calc Z = G * (r' * Nat.gcd k r) := by rw [hr', ← hrG, mul_comm]
        _ ≤ G * (r' * k) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hgk)
        _ = k * G * r' := by ring
    have hZleR : (Z : ℝ) ≤ k * G * r' := by exact_mod_cast hZle
    have hr'R : (0 : ℝ) < r' := by exact_mod_cast hr'pos
    have h1 : (1 : ℝ) / r' ≤ k * G / Z := by
      rw [div_le_div_iff₀ hr'R (by linarith)]; linarith
    have h2 : (k : ℝ) * G / Z ≤ k * (2 : ℝ) ^ tP / Z₀ := by
      rw [div_le_div_iff₀ (by linarith) (by linarith)]
      have := mul_le_mul_of_nonneg_left hGZ0 (by linarith : (0 : ℝ) ≤ k)
      linarith
    rw [hAsq, one_div, ← Real.sqrt_inv, ← one_div]
    exact Real.sqrt_le_sqrt (h1.trans h2)
  have hcl : clip Z₀ ((k * L : ℕ), (k : ℤ) * n) ≤ A UP := by
    unfold clip
    simp only
    have hZ0p : (0 : ℝ) < Z₀ := by linarith
    have hX : (0 : ℝ) ≤ ((((k * L : ℕ) : ℤ) : ℝ) ^ 2 + (((k : ℤ) * n : ℤ) : ℝ) ^ 2) := by positivity
    have hlhs0 : 0 ≤ (Z₀ : ℝ) ^ (-(1 / 4 : ℝ)) *
        ((((k * L : ℕ) : ℤ) : ℝ) ^ 2 + (((k : ℤ) * n : ℤ) : ℝ) ^ 2) ^ (1 / 4 : ℝ) := by positivity
    have hrhs0 : 0 ≤ A UP := by simp only [hA]; positivity
    apply le_of_eq
    rw [← pow_left_inj₀ hlhs0 hrhs0 (by norm_num : (4 : ℕ) ≠ 0)]
    have e4 : ((2 : ℝ) ^ (UP / 2)) ^ 4 = (Z₀ : ℝ) * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2) := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
      have e : UP / 2 * ((4 : ℕ) : ℝ) = Real.logb 2 ((Z₀ : ℝ) * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2)) := by
        rw [hUP]; push_cast; ring
      rw [e, Real.rpow_logb (by norm_num) (by norm_num) (by positivity)]
    have es : (Real.sqrt ((k : ℝ) / Z₀)) ^ 4 = ((k : ℝ) / Z₀) ^ 2 := by
      rw [show (Real.sqrt ((k : ℝ) / Z₀)) ^ 4 = ((Real.sqrt ((k : ℝ) / Z₀)) ^ 2) ^ 2 by ring,
        Real.sq_sqrt (by positivity)]
    have eX : ((((k * L : ℕ) : ℤ) : ℝ) ^ 2 + (((k : ℤ) * n : ℤ) : ℝ) ^ 2) =
        (k : ℝ) ^ 2 * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2) := by push_cast; ring
    rw [mul_pow, rpow_negquarter_pow4 hZ0p, rpow_quarter_pow4 hX]
    simp only [hA]
    rw [mul_pow, es, e4, eX]
    field_simp
  have key : min (alpha Z R ((k * L : ℕ), (k : ℤ) * n)) (clip Z₀ ((k * L : ℕ), (k : ℤ) * n)) ≤
      A (min tP UP) := by
    have h := min_le_min hal hcl
    rcases le_total tP UP with htu | htu
    · rw [min_eq_left htu]; exact h.trans (min_le_left _ _)
    · rw [min_eq_right htu]; exact h.trans (min_le_right _ _)
  rw [hw]
  have hmax := max_le_max (le_refl (0 : ℝ)) (sub_le_sub_right key s)
  have hpos : 0 ≤ 2 * (x ((k * n.natAbs : ℕ) : ℤ) * y ((k * L : ℕ) : ℤ)) :=
    mul_nonneg zero_le_two (mul_nonneg (hx.1 _) (hy.1 _))
  have := mul_le_mul_of_nonneg_left hmax hpos
  simp only [hA] at this
  linarith

/-- the summand of `boxExG` as a function of the mode -/
noncomputable def boxFG (x y : ℤ → ℝ) (s Z₀ : ℝ) (Z : ℕ) (R : ℤ) (ij : ℤ × ℤ) : ℝ :=
  if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then wtG x y ij * max 0 (min (alpha Z R ij) (clip Z₀ ij) - s) else 0

theorem boxFG_neg (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (s Z₀ : ℝ) (Z : ℕ) (R : ℤ) (ij : ℤ × ℤ) :
    boxFG x y s Z₀ Z R (-ij) = boxFG x y s Z₀ Z R ij := by
  obtain ⟨i, j⟩ := ij
  have hw : wtG x y (-(i, j)) = wtG x y (i, j) := by
    simp only [wtG, Prod.fst_neg, Prod.snd_neg, hx.2.1, hy.2.1]
  have ha : alpha Z R (-(i, j)) = alpha Z R (i, j) := by
    simp only [alpha, rN, Prod.fst_neg, Prod.snd_neg]
    rw [show -i + -j * R = -(i + j * R) by ring, Int.gcd_neg]
  have hc : clip Z₀ (-(i, j)) = clip Z₀ (i, j) := by
    simp only [clip, Prod.fst_neg, Prod.snd_neg, Int.cast_neg, neg_sq]
  simp only [boxFG, hw, ha, hc, Prod.fst_neg, Prod.snd_neg, neg_ne_zero]

theorem boxExG_half (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (s Z₀ : ℝ) (I Z : ℕ) (R : ℤ) :
    boxExG x y s Z₀ I Z R = 2 * ∑ ij ∈ ((Icc (-(I : ℤ)) I) ×ˢ (Icc (-(I : ℤ)) I)).filter
      (fun ij => 0 < ij.1 ∧ ij.2 ≠ 0), boxFG x y s Z₀ Z R ij := by
  set S := (Icc (-(I : ℤ)) I) ×ˢ (Icc (-(I : ℤ)) I) with hS
  have h0 : boxExG x y s Z₀ I Z R = ∑ ij ∈ S, boxFG x y s Z₀ Z R ij := by
    unfold boxExG; rw [hS, Finset.sum_product]; rfl
  rw [h0, ← Finset.sum_filter_add_sum_filter_not S (fun ij => 0 < ij.1 ∧ ij.2 ≠ 0)]
  have hneg : ∑ ij ∈ S.filter (fun ij => ¬ (0 < ij.1 ∧ ij.2 ≠ 0)), boxFG x y s Z₀ Z R ij =
      ∑ ij ∈ S.filter (fun ij => ij.1 < 0 ∧ ij.2 ≠ 0), boxFG x y s Z₀ Z R ij := by
    symm
    apply Finset.sum_subset
    · intro ij h
      rw [Finset.mem_filter] at h ⊢
      exact ⟨h.1, fun h' => by omega⟩
    · intro ij h1 h2
      rw [Finset.mem_filter] at h1 h2
      unfold boxFG
      rw [if_neg]
      intro h3
      apply h2
      refine ⟨h1.1, ?_, h3.2⟩
      have := h1.2
      have := h3.1
      omega
  have hswap : ∑ ij ∈ S.filter (fun ij => ij.1 < 0 ∧ ij.2 ≠ 0), boxFG x y s Z₀ Z R ij =
      ∑ ij ∈ S.filter (fun ij => 0 < ij.1 ∧ ij.2 ≠ 0), boxFG x y s Z₀ Z R ij := by
    apply Finset.sum_nbij' (fun ij => -ij) (fun ij => -ij)
    · intro ij h
      simp only [Finset.mem_coe, hS, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc,
        Prod.fst_neg, Prod.snd_neg] at h ⊢
      omega
    · intro ij h
      simp only [Finset.mem_coe, hS, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc,
        Prod.fst_neg, Prod.snd_neg] at h ⊢
      omega
    · intro ij _; simp
    · intro ij _; simp
    · intro ij _; exact (boxFG_neg x y hx hy s Z₀ Z R ij).symm
  rw [hneg, hswap]; ring

/-- the modes `i > 0` of the box are the multiples `k·(L, n)` of the box directions (round 6 `half_eq_dirs`
applied to `boxFG`: its proof uses only the form of the index sets) -/
theorem half_eq_dirsG (x y : ℤ → ℝ) (s Z₀ : ℝ) (I Z : ℕ) (R : ℤ) :
    ∑ ij ∈ ((Icc (-(I : ℤ)) I) ×ˢ (Icc (-(I : ℤ)) I)).filter (fun ij => 0 < ij.1 ∧ ij.2 ≠ 0),
        boxFG x y s Z₀ Z R ij =
      ∑ D ∈ boxDirs I, ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
        boxFG x y s Z₀ Z R (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2) := by
  have hsig := Finset.sum_sigma (boxDirs I) (fun D => Icc 1 (min (I / D.1) (I / D.2.natAbs)))
    (fun x' : (Σ _ : ℕ × ℤ, ℕ) => boxFG x y s Z₀ Z R ((((x'.2 * x'.1.1 : ℕ) : ℤ)), (x'.2 : ℤ) * x'.1.2))
  simp only at hsig
  rw [← hsig]
  symm
  apply Finset.sum_nbij'
    (fun x' : (Σ _ : ℕ × ℤ, ℕ) => ((((x'.2 * x'.1.1 : ℕ) : ℤ)), (x'.2 : ℤ) * x'.1.2))
    (fun ij : ℤ × ℤ => (⟨(ij.1.natAbs / Int.gcd ij.1 ij.2, ij.2 / (Int.gcd ij.1 ij.2 : ℤ)),
      Int.gcd ij.1 ij.2⟩ : Σ _ : ℕ × ℤ, ℕ))
  · rintro ⟨⟨L, n⟩, k⟩ h
    simp only [Finset.mem_sigma, boxDirs, Finset.mem_filter,
      Finset.mem_product, Finset.mem_Icc] at h
    obtain ⟨⟨⟨⟨hL1, hLI⟩, hn1, hnI⟩, hn0, hco⟩, hk1, hkK⟩ := h
    have hkL : k ≤ I / L := le_trans hkK (min_le_left _ _)
    have hkn : k ≤ I / n.natAbs := le_trans hkK (min_le_right _ _)
    have hkL' : k * L ≤ I := (Nat.le_div_iff_mul_le (by omega)).mp hkL
    have hna : 0 < n.natAbs := Int.natAbs_pos.mpr hn0
    have hkn' : k * n.natAbs ≤ I := (Nat.le_div_iff_mul_le hna).mp hkn
    have hkn'' : ((k : ℤ) * n).natAbs ≤ I := by rw [Int.natAbs_mul]; simpa using hkn'
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
    refine ⟨⟨⟨?_, ?_⟩, ?_, ?_⟩, ?_, ?_⟩
    · have : (0 : ℤ) ≤ ((k * L : ℕ) : ℤ) := by positivity
      omega
    · exact_mod_cast hkL'
    · omega
    · omega
    · have : 1 ≤ k * L := Nat.mul_pos (by omega) (by omega)
      exact_mod_cast this
    · exact mul_ne_zero (by exact_mod_cast (by omega : k ≠ 0)) hn0
  · rintro ⟨i, j⟩ h
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at h
    obtain ⟨⟨⟨hi1, hiI⟩, hj1, hjI⟩, hi0, hj0⟩ := h
    simp only [Finset.mem_sigma, boxDirs, Finset.mem_filter,
      Finset.mem_product, Finset.mem_Icc]
    set g := Int.gcd i j with hg
    have hgpos : 0 < g := Int.gcd_pos_of_ne_zero_left _ (by omega)
    have hgi : (g : ℤ) ∣ i := Int.gcd_dvd_left _ _
    have hgj : (g : ℤ) ∣ j := Int.gcd_dvd_right _ _
    have hgiN : g ∣ i.natAbs := Int.ofNat_dvd_left.mp hgi
    have hiN : (i.natAbs : ℤ) = i := Int.natAbs_of_nonneg hi0.le
    have hiI' : i.natAbs ≤ I := by omega
    have hjI' : j.natAbs ≤ I := by omega
    obtain ⟨a, ha⟩ := hgiN
    obtain ⟨b, hb⟩ := hgj
    have hapos : 0 < a := by
      rcases Nat.eq_zero_or_pos a with h | h
      · rw [h, mul_zero] at ha; omega
      · exact h
    have hdiv1 : i.natAbs / g = a := by rw [ha, Nat.mul_div_cancel_left _ hgpos]
    have hdiv2 : j / (g : ℤ) = b := by rw [hb, Int.mul_ediv_cancel_left _ (by exact_mod_cast hgpos.ne')]
    rw [hdiv1, hdiv2]
    have hb0 : b ≠ 0 := by rintro rfl; rw [mul_zero] at hb; exact hj0 hb
    have hjN : j.natAbs = g * b.natAbs := by rw [hb, Int.natAbs_mul]; simp
    have hco : Int.gcd (a : ℤ) b = 1 := by
      have h := Int.gcd_div_gcd_div_gcd (i := i) (j := j) (by omega)
      rw [← hg] at h
      have e1 : i / (g : ℤ) = a := by
        rw [← hiN, ha]; push_cast; rw [Int.mul_ediv_cancel_left _ (by exact_mod_cast hgpos.ne')]
      rw [e1, hdiv2] at h
      exact h
    refine ⟨⟨⟨⟨hapos, ?_⟩, ?_, ?_⟩, hb0, hco⟩, hgpos, ?_⟩
    · have : a ≤ g * a := Nat.le_mul_of_pos_left _ hgpos
      omega
    · have : b.natAbs ≤ g * b.natAbs := Nat.le_mul_of_pos_left _ hgpos
      omega
    · have : b.natAbs ≤ g * b.natAbs := Nat.le_mul_of_pos_left _ hgpos
      omega
    · apply le_min
      · exact (Nat.le_div_iff_mul_le hapos).mpr (by omega)
      · exact (Nat.le_div_iff_mul_le (Int.natAbs_pos.mpr hb0)).mpr (by omega)
  · rintro ⟨⟨L, n⟩, k⟩ h
    simp only [Finset.mem_sigma, boxDirs, Finset.mem_filter,
      Finset.mem_product, Finset.mem_Icc] at h
    obtain ⟨⟨⟨⟨hL1, hLI⟩, hn1, hnI⟩, hn0, hco⟩, hk1, hkK⟩ := h
    have hgk : Int.gcd (((k * L : ℕ) : ℤ)) ((k : ℤ) * n) = k := by
      rw [show (((k * L : ℕ) : ℤ)) = (k : ℤ) * (L : ℤ) by push_cast; ring, Int.gcd_mul_left, hco]
      simp
    simp only [hgk]
    have hk0 : (k : ℤ) ≠ 0 := by exact_mod_cast (by omega : k ≠ 0)
    have e1 : ((((k * L : ℕ) : ℤ)).natAbs) / k = L := by
      rw [Int.natAbs_natCast, Nat.mul_div_cancel_left _ (by omega)]
    have e2 : (k : ℤ) * n / (k : ℤ) = n := Int.mul_ediv_cancel_left _ hk0
    rw [e1, e2]
  · rintro ⟨i, j⟩ h
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at h
    obtain ⟨⟨⟨hi1, hiI⟩, hj1, hjI⟩, hi0, hj0⟩ := h
    have hgi : (Int.gcd i j : ℤ) ∣ i := Int.gcd_dvd_left _ _
    have hgj : (Int.gcd i j : ℤ) ∣ j := Int.gcd_dvd_right _ _
    have hgiN : Int.gcd i j ∣ i.natAbs := Int.ofNat_dvd_left.mp hgi
    have hiN : (i.natAbs : ℤ) = i := Int.natAbs_of_nonneg hi0.le
    simp only [Prod.mk.injEq]
    constructor
    · rw [Nat.mul_div_cancel' hgiN, hiN]
    · exact Int.mul_ediv_cancel' hgj
  · intro x' _; rfl

/-- G2: round 6 `box_le'` (E1–E4, the joint prime-power bill) for abstract weights -/
theorem box_le_G {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (I Qmax : ℕ)
    (hQ : 2 * I ^ 2 ≤ Qmax) (hZ : Z₀ ≤ Z)
    (hZ0 : 2 ≤ Z₀) (h5 : ¬ 5 ∣ Z) (hR : IsCoprime R (Z : ℤ)) (s : ℝ)
    (Bd Cd Ulo : ℕ × ℤ → ℝ) (θ : ℝ) (H : ℕ → ℝ) (hθ : 0 ≤ θ)
    (hU : ∀ D ∈ boxDirs I, 0 < Ulo D ∧ Ulo D ≤ (1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2)))
    (hB : ∀ D ∈ boxDirs I, fPG x y Z₀ s (min (I / D.1) (I / D.2.natAbs)) D.1 D.2.natAbs 0 ≤ Bd D)
    (hBU : ∀ D ∈ boxDirs I,
      fPG x y Z₀ s (min (I / D.1) (I / D.2.natAbs)) D.1 D.2.natAbs
        ((1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) ≤ Bd D + Cd D * Ulo D)
    (hC : ∀ D ∈ boxDirs I, 0 ≤ Cd D ∧ Cd D ≤ θ)
    (hH : ∀ q ∈ Icc 2 Qmax, IsPrimePow q → ¬ 5 ∣ q → ∀ v : ℤ, IsCoprime v (q : ℤ) →
      ∑ D ∈ (boxDirs I).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v), Cd D ≤ H q) :
    boxExG x y s Z₀ I Z R ≤ ∑ D ∈ boxDirs I, Bd D + θ * Real.logb 2 Z₀ +
      ∑ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q), max 0 (H q - θ) * Real.logb 2 q.minFac := by
  have hZpos : 0 < Z := by omega
  have hZr : (2 : ℝ) ≤ Z := by exact_mod_cast (by omega : 2 ≤ Z)
  have hZ0r : (2 : ℝ) ≤ Z₀ := by exact_mod_cast hZ0
  set tP : ℕ × ℤ → ℝ := fun D =>
    Real.logb 2 (Int.gcd (Z : ℤ) (D.1 + D.2 * R)) * Real.logb 2 Z₀ / Real.logb 2 Z with htP
  have htP0 : ∀ D, 0 ≤ tP D := by
    intro D
    simp only [htP]
    have hG : (1 : ℝ) ≤ (Int.gcd (Z : ℤ) (D.1 + D.2 * R) : ℝ) := by
      exact_mod_cast Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hZpos.ne')
    have h1 := Real.logb_nonneg (b := 2) (by norm_num) hG
    have h2 := Real.logb_nonneg (b := 2) (by norm_num) (by linarith : (1 : ℝ) ≤ Z₀)
    have h3 := Real.logb_nonneg (b := 2) (by norm_num) (by linarith : (1 : ℝ) ≤ Z)
    positivity
  have hdir : ∀ D ∈ boxDirs I, ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
      2 * boxFG x y s Z₀ Z R (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2) ≤ Bd D + Cd D * tP D := by
    intro D hD
    have hD' := hD
    simp only [boxDirs, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at hD'
    obtain ⟨⟨⟨hL1, hLI⟩, hn1, hnI⟩, hn0, hco⟩ := hD'
    have hcl := clipped_dirG (Z := Z) (Z₀ := Z₀) (R := R) x y hx hy hZ hZ0 s I D.1 D.2 hL1 hn0 hco
    have hsum : ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
        2 * boxFG x y s Z₀ Z R (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2) =
        ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
          2 * wtG x y (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2) *
            max 0 (min (alpha Z R ((k * D.1 : ℕ), (k : ℤ) * D.2))
              (clip Z₀ ((k * D.1 : ℕ), (k : ℤ) * D.2)) - s) := by
      apply Finset.sum_congr rfl
      intro k hk
      have hk1 : 1 ≤ k := (Finset.mem_Icc.mp hk).1
      unfold boxFG
      rw [if_pos ⟨by dsimp only; exact_mod_cast (Nat.mul_pos (by omega) (by omega) : 0 < k * D.1).ne',
        by dsimp only; exact mul_ne_zero (by exact_mod_cast (by omega : k ≠ 0)) hn0⟩]
      ring
    rw [hsum]
    refine hcl.trans ?_
    obtain ⟨hU0, hUle⟩ := hU D hD
    have hUP : 0 < (1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2)) :=
      lt_of_lt_of_le hU0 hUle
    have hCd := (hC D hD).1
    have hBU' : fPG x y Z₀ s (min (I / D.1) (I / D.2.natAbs)) D.1 D.2.natAbs
        ((1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) ≤
        Bd D + Cd D * ((1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) := by
      have := mul_le_mul_of_nonneg_left hUle hCd
      linarith [hBU D hD]
    exact chordG x y hx.1 hy.1 _ _ _ hUP hCd (hB D hD) hBU' (htP0 D)
  have hj := joint' (Z := Z) (Z₀ := Z₀) (R := R) I Qmax hQ hZ hZ0 h5 hR Cd θ H hθ hC hH
  rw [boxExG_half x y hx hy, half_eq_dirsG, Finset.mul_sum]
  have hstep : ∀ D ∈ boxDirs I, 2 * ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
      boxFG x y s Z₀ Z R (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2) ≤ Bd D + Cd D * tP D := by
    intro D hD; rw [Finset.mul_sum]; exact hdir D hD
  calc ∑ D ∈ boxDirs I, 2 * ∑ k ∈ Icc 1 (min (I / D.1) (I / D.2.natAbs)),
        boxFG x y s Z₀ Z R (((k * D.1 : ℕ) : ℤ), (k : ℤ) * D.2)
      ≤ ∑ D ∈ boxDirs I, (Bd D + Cd D * tP D) := Finset.sum_le_sum hstep
    _ = ∑ D ∈ boxDirs I, Bd D + ∑ D ∈ boxDirs I, Cd D * tP D := Finset.sum_add_distrib
    _ ≤ _ := by
        have : ∑ D ∈ boxDirs I, Cd D * tP D ≤ θ * Real.logb 2 Z₀ +
            ∑ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q),
              max 0 (H q - θ) * Real.logb 2 q.minFac := hj
        linarith

/-! ## G3 -/

/-- G3: round 6 `out_le` (F2) for abstract weights -/
theorem out_le_G {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (I : ℕ) (hI : 1 ≤ I)
    (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀) (hR : IsCoprime R (Z : ℤ)) :
    outExG x y Z₀ I Z R ≤
      let A₁ : ℝ := (Z₀ : ℝ) ^ (-(1 / 4 : ℝ))
      let V₃ : ℝ := ((I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ)
      let Vy : ℝ := ∑' i : ℤ, if i = 0 then 0 else y i
      let Ky : ℝ := ∑' i : ℤ, if i = 0 then 0 else Real.sqrt |(i : ℝ)| * y i
      let Ux : ℝ := ∑' j : ℤ, if j = 0 then 0 else x j
      let Hx : ℝ := ∑' j : ℤ, if j = 0 then 0 else Real.sqrt |(j : ℝ)| * x j
      let u' : ℝ := 2 * ∑' j : ℕ, x ((I : ℤ) + 1 + j)
      let v' : ℝ := 2 * ∑' i : ℕ, y ((I : ℤ) + 1 + i)
      (2 * A₁ * (2 * blockMaxSum x I * Ky + 2 * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * x j) I * Vy) +
         V₃ * u' * Vy) +
      (2 * A₁ * (2 * blockMaxSum y I * Hx + 2 * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * y i) I * Ux) +
         V₃ * v' * Ux) := by
  let A₁ : ℝ := (Z₀ : ℝ) ^ (-(1 / 4 : ℝ))
  let V₃ : ℝ := ((I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ)
  let Vy : ℝ := ∑' i : ℤ, if i = 0 then 0 else y i
  let Ky : ℝ := ∑' i : ℤ, if i = 0 then 0 else Real.sqrt |(i : ℝ)| * y i
  let Ux : ℝ := ∑' j : ℤ, if j = 0 then 0 else x j
  let Hx : ℝ := ∑' j : ℤ, if j = 0 then 0 else Real.sqrt |(j : ℝ)| * x j
  let u' : ℝ := 2 * ∑' j : ℕ, x ((I : ℤ) + 1 + j)
  let v' : ℝ := 2 * ∑' i : ℕ, y ((I : ℤ) + 1 + i)
  have hZp : 0 < Z := lt_of_lt_of_le hZ0 hZ
  have hZ0R : (0 : ℝ) < Z₀ := by exact_mod_cast hZ0
  have hA : 0 ≤ A₁ := Real.rpow_nonneg hZ0R.le _
  have hV : 0 ≤ V₃ := Real.rpow_nonneg (by positivity) _
  have hx0 : ∀ j, 0 ≤ x j := hx.1
  have hy0 : ∀ i, 0 ≤ y i := hy.1
  have hxev : ∀ j, x (-j) = x j := hx.2.1
  have hyev : ∀ i, y (-i) = y i := hy.2.1
  have hxs : Summable x := hx.2.2.1
  have hys : Summable y := hy.2.2.1
  have hxs' : Summable (fun j : ℤ => Real.sqrt |(j : ℝ)| * x j) := hx.2.2.2
  have hys' : Summable (fun i : ℤ => Real.sqrt |(i : ℝ)| * y i) := hy.2.2.2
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
      ∑ j ∈ T.filter (fun j => (I : ℤ) < |j|), x j * min (alpha Z R (i, j)) (clip Z₀ (i, j)) ≤
        (4 * A₁ * blockMaxSum x I) * Real.sqrt |(i : ℝ)| +
          (4 * A₁ * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * x j) I + V₃ * u') := by
    intro i _ T
    have := side_both hI hA hV (Real.sqrt_nonneg |(i : ℝ)|) x (fun j => alpha Z R (i, j))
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
      ∑ i ∈ T.filter (fun i => (I : ℤ) < |i|), y i * min (alpha Z R (i, j)) (clip Z₀ (i, j)) ≤
        (4 * A₁ * blockMaxSum y I) * Real.sqrt |(j : ℝ)| +
          (4 * A₁ * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * y i) I + V₃ * v') := by
    intro j _ T
    have := side_both hI hA hV (Real.sqrt_nonneg |(j : ℝ)|) y (fun i => alpha Z R (i, j))
      (fun i => clip Z₀ (i, j)) hy0 hyev hys hys' (fun i => hal _) (fun i => hcl _)
      (fun i => by have := clip_le hZ0R i j; linarith)
      (fun i₁ i₂ i₃ h12 h23 h13 => by
        have hr := rank_three hZp (i₁ + j * R) (i₂ + j * R) (i₃ + j * R) I (by linarith) (by linarith)
          (by linarith)
        exact three_alpha hZ0 hZ hr (alpha_sq hZp R (i₁, j)) (alpha_sq hZp R (i₂, j)) (alpha_sq hZp R (i₃, j)))
      T
    simp only [v']
    linarith
  have hBx := blockMaxSum_nonneg x hx0 I
  have hBx' := blockMaxSum_nonneg _ (hsq0 x hx0) I
  have hBy := blockMaxSum_nonneg y hy0 I
  have hBy' := blockMaxSum_nonneg _ (hsq0 y hy0) I
  have hu' : 0 ≤ u' := by simp only [u']; exact mul_nonneg zero_le_two (tsum_nonneg (fun t => hx0 _))
  have hv' : 0 ≤ v' := by simp only [v']; exact mul_nonneg zero_le_two (tsum_nonneg (fun t => hy0 _))
  have hVy : 0 ≤ Vy := tsum_ite_nonneg y hy0
  have hKy : 0 ≤ Ky := tsum_ite_nonneg _ (hsq0 y hy0)
  have hUx : 0 ≤ Ux := tsum_ite_nonneg x hx0
  have hHx : 0 ≤ Hx := tsum_ite_nonneg _ (hsq0 x hx0)
  have hrhs0 : 0 ≤ (2 * A₁ * (2 * blockMaxSum x I * Ky + 2 * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * x j) I * Vy) +
         V₃ * u' * Vy) +
      (2 * A₁ * (2 * blockMaxSum y I * Hx + 2 * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * y i) I * Ux) +
         V₃ * v' * Ux) := by positivity
  refine tsum_le_of_sum_le' hrhs0 (fun s => ?_)
  -- split into the two halves
  set fJ : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ (I : ℤ) < |ij.2| then
    y ij.1 * (x ij.2 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) else 0 with hfJ
  set fI : ℤ × ℤ → ℝ := fun ij => if ij.2 ≠ 0 ∧ (I : ℤ) < |ij.1| then
    x ij.2 * (y ij.1 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) else 0 with hfI
  have hpt : ∀ ij ∈ s, (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
      wtG x y ij * min (alpha Z R ij) (clip Z₀ ij) else 0) ≤ fJ ij + fI ij := by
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
      have hwt : wtG x y ij * min (alpha Z R ij) (clip Z₀ ij) =
          y ij.1 * (x ij.2 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) := by
        simp only [wtG]; ring
      rcases h3 with h3 | h3
      · have hc2 : ij.2 ≠ 0 ∧ (I : ℤ) < |ij.1| := ⟨h2, h3⟩
        have : fI ij = x ij.2 * (y ij.1 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) := by
          simp only [hfI, if_pos hc2]
        rw [hwt]; linarith
      · have hc2 : ij.1 ≠ 0 ∧ (I : ℤ) < |ij.2| := ⟨h1, h3⟩
        have : fJ ij = y ij.1 * (x ij.2 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) := by
          simp only [hfJ, if_pos hc2]
        rw [hwt]; linarith
    · linarith
  have hsum := sum_le_sum hpt
  rw [sum_add_distrib] at hsum
  -- the J half
  have hJ := half_bound (I := I) x y hx0 hy0 (fun i j => min (alpha Z R (i, j)) (clip Z₀ (i, j)))
    (fun i j => hmin0 _) (by positivity) (by positivity) sideJ
    (hite _ hys' (hsq0 y hy0)) (hite _ hys hy0) s
  -- the I half, by swapping
  have hI' := half_bound (I := I) y x hy0 hx0 (fun j i => min (alpha Z R (i, j)) (clip Z₀ (i, j)))
    (fun j i => hmin0 _) (by positivity) (by positivity) sideI
    (hite _ hxs' (hsq0 x hx0)) (hite _ hxs hx0) (s.image Prod.swap)
  rw [sum_image (fun a _ b _ h => Prod.swap_injective h)] at hI'
  have eJ : ∑ ij ∈ s, fJ ij = ∑ ij ∈ s, (if ij.1 ≠ 0 ∧ (I : ℤ) < |ij.2| then
      y ij.1 * (x ij.2 * min (alpha Z R (ij.1, ij.2)) (clip Z₀ (ij.1, ij.2))) else 0) := rfl
  have eI : ∑ ij ∈ s, fI ij = ∑ ij ∈ s, (if (Prod.swap ij).1 ≠ 0 ∧ (I : ℤ) < |(Prod.swap ij).2| then
      x (Prod.swap ij).1 * (y (Prod.swap ij).2 *
        min (alpha Z R ((Prod.swap ij).2, (Prod.swap ij).1)) (clip Z₀ ((Prod.swap ij).2, (Prod.swap ij).1)))
      else 0) := by
    apply sum_congr rfl; intro ij _; simp only [hfI, Prod.fst_swap, Prod.snd_swap]
  rw [← eJ] at hJ
  rw [← eI] at hI'
  have e1 : ∑ ij ∈ s, (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
      wtG x y ij * min (alpha Z R ij) (clip Z₀ ij) else 0) =
      ∑ ij ∈ s, (fun ij : ℤ × ℤ => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
      wtG x y ij * min (alpha Z R ij) (clip Z₀ ij) else 0) ij := rfl
  have target : (4 * A₁ * blockMaxSum x I) * Ky + (4 * A₁ * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * x j) I
      + V₃ * u') * Vy + ((4 * A₁ * blockMaxSum y I) * Hx +
      (4 * A₁ * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * y i) I + V₃ * v') * Ux) =
      (2 * A₁ * (2 * blockMaxSum x I * Ky + 2 * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * x j) I * Vy) +
         V₃ * u' * Vy) +
      (2 * A₁ * (2 * blockMaxSum y I * Hx + 2 * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * y i) I * Ux) +
         V₃ * v' * Ux) := by ring
  have hJ' : ∑ ij ∈ s, fJ ij ≤ (4 * A₁ * blockMaxSum x I) * Ky +
      (4 * A₁ * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * x j) I + V₃ * u') * Vy := hJ
  have hI'' : ∑ ij ∈ s, fI ij ≤ (4 * A₁ * blockMaxSum y I) * Hx +
      (4 * A₁ * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * y i) I + V₃ * v') * Ux := hI'
  have final : ∑ ij ∈ s, (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
      wtG x y ij * min (alpha Z R ij) (clip Z₀ ij) else 0) ≤
      (2 * A₁ * (2 * blockMaxSum x I * Ky + 2 * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * x j) I * Vy) +
         V₃ * u' * Vy) +
      (2 * A₁ * (2 * blockMaxSum y I * Hx + 2 * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * y i) I * Ux) +
         V₃ * v' * Ux) := by
    rw [← target]
    linarith
  exact final

/-! ## G4 -/

/-- G4: round 6 `line_le` (G1) for abstract weights -/
theorem line_le_G {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀) :
    lineExG x y Z₀ Z R = 0 ∨
      ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
        ((rN Z R L n : ℝ) ^ 2 * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2) < Z₀) ∧
        lineExG x y Z₀ Z R ≤ (2 / Real.sqrt (rN Z R L n)) *
          ∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * x (((k : ℤ) + 1) * n) * y (((k : ℤ) + 1) * L) := by
  have hZp : 0 < Z := lt_of_lt_of_le hZ0 hZ
  have hZ0R : (0 : ℝ) < Z₀ := by exact_mod_cast hZ0
  set f : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then wtG x y ij * max 0 (alpha Z R ij - clip Z₀ ij)
    else 0 with hf
  have hlin : lineExG x y Z₀ Z R = ∑' ij, f ij := rfl
  by_cases hA : ∃ ij : ℤ × ℤ, ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ clip Z₀ ij < alpha Z R ij
  swap
  · left
    rw [hlin]
    have : f = fun _ => 0 := by
      funext ij
      simp only [hf]
      split_ifs with h1
      · push Not at hA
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
  · have hmult : ∀ ij : ℤ × ℤ, clip Z₀ ij < alpha Z R ij → ∃ k : ℤ, ij = (k * L, k * n) := by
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
    set hl : ℤ → ℝ := fun k => if k = 0 then 0 else
      y (k * L) * x (k * n) * (Real.sqrt (k.natAbs : ℝ) / Real.sqrt r₀) with hhl
    have hev : ∀ k, hl (-k) = hl k := by
      intro k
      simp only [hhl, neg_eq_zero, Int.natAbs_neg]
      split_ifs
      · rfl
      · rw [show -k * (L : ℤ) = -(k * L) by ring, show -k * n = -(k * n) by ring, hy.2.1, hx.2.1]
    -- the weights `y` are bounded by their sum (replaces round 6's `|coef| ≤ 1`)
    have hyb : ∀ i, y i ≤ ∑' j, y j := by
      intro i
      have := hy.2.2.1.sum_le_tsum {i} (fun j _ => hy.1 j)
      rwa [sum_singleton] at this
    have hYs : 0 ≤ ∑' j, y j := tsum_nonneg hy.1
    have hs_line : Summable (fun k : ℕ => Real.sqrt ((k : ℝ) + 1) * x (((k : ℤ) + 1) * n) *
        y (((k : ℤ) + 1) * L)) := by
      have hinj : Function.Injective (fun k : ℕ => ((k : ℤ) + 1) * n) := by
        intro a b hab
        have := mul_right_cancel₀ hn hab
        omega
      have hs := (hx.2.2.2.comp_injective hinj).mul_left (∑' j, y j)
      refine Summable.of_nonneg_of_le (fun k => mul_nonneg (mul_nonneg (Real.sqrt_nonneg _) (hx.1 _)) (hy.1 _))
        (fun k => ?_) hs
      simp only [Function.comp]
      have hsq : Real.sqrt ((k : ℝ) + 1) ≤ Real.sqrt |((((k : ℤ) + 1) * n : ℤ) : ℝ)| := by
        apply Real.sqrt_le_sqrt
        have : (1 : ℝ) ≤ |(n : ℝ)| := by rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hn
        push_cast
        rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (k : ℝ) + 1)]
        nlinarith
      have hx0 := hx.1 (((k : ℤ) + 1) * n)
      calc Real.sqrt ((k : ℝ) + 1) * x (((k : ℤ) + 1) * n) * y (((k : ℤ) + 1) * L)
          ≤ Real.sqrt ((k : ℝ) + 1) * x (((k : ℤ) + 1) * n) * (∑' j, y j) :=
            mul_le_mul_of_nonneg_left (hyb _) (mul_nonneg (Real.sqrt_nonneg _) hx0)
        _ ≤ (∑' j, y j) * (Real.sqrt |((((k : ℤ) + 1) * n : ℤ) : ℝ)| * x (((k : ℤ) + 1) * n)) := by
            rw [mul_comm]
            exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hsq hx0) hYs
    have hterm : ∀ k : ℕ, hl ((k : ℤ) + 1) = (1 / Real.sqrt r₀) * (Real.sqrt ((k : ℝ) + 1) *
        x (((k : ℤ) + 1) * n) * y (((k : ℤ) + 1) * L)) := by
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
        · have hw := wtG_nonneg hx hy (k * L, k * n)
          have hcl := clip_nonneg (Z₀ : ℝ) hZ0R.le (k * L, k * n)
          have hal := alpha_multiple hZp R L n k hk
          have h1 : max 0 (alpha Z R (k * L, k * n) - clip Z₀ (k * L, k * n)) ≤
              Real.sqrt (k.natAbs : ℝ) / Real.sqrt r₀ :=
            max_le (by positivity) (by linarith)
          have := mul_le_mul_of_nonneg_left h1 hw
          unfold wtG at this
          exact this
        · exact mul_nonneg (mul_nonneg (hy.1 _) (hx.1 _)) (by positivity)
    have hfe0 : ∀ k, 0 ≤ f (e k) := by
      intro k
      simp only [hf]
      split_ifs
      · exact mul_nonneg (wtG_nonneg hx hy _) (le_max_left _ _)
      · exact le_refl 0
    have hsfe : Summable (fun k => f (e k)) := Summable.of_nonneg_of_le hfe0 hfe Hl.summable
    calc ∑' k, f (e k) ≤ ∑' k, hl k := hsfe.tsum_le_tsum hfe Hl.summable
      _ = 2 * ∑' k : ℕ, hl ((k : ℤ) + 1) := Hl.tsum_eq
      _ = _ := by
        simp only [hterm]
        rw [tsum_mul_left]
        ring

end F12S.R8
