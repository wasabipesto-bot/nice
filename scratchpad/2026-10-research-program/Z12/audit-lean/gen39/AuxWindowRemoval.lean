import AuxDistribution

/- FloorAD -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def floorAD (W : ℕ) (x : ℝ) := ⌊x⌋ % (W:ℤ)
def edgeAD (τ x : ℝ) := ∃ p : ℤ, |x-p| ≤ τ

theorem stableAD {x y τ : ℝ} {p : ℤ} (h : |y-x-(W:ℝ)*p| ≤ τ)
    (hx : ¬ edgeAD τ x) : floorAD W y = floorAD W x := by
  have l : τ < x-⌊x⌋ := by
    rw [← abs_of_nonneg (sub_nonneg.mpr (Int.floor_le x))]
    exact lt_of_not_ge (fun e => hx ⟨_,e⟩)
  have u : τ < (⌊x⌋:ℝ)+1-x := by
    have a : τ < |x-((⌊x⌋+1:ℤ):ℝ)| := lt_of_not_ge (fun e => hx ⟨_,e⟩)
    rw [Int.cast_add,Int.cast_one,abs_of_nonpos (by linarith [Int.lt_floor_add_one x])] at a
    linarith
  have e : ⌊y⌋ = ⌊x⌋+(W:ℤ)*p := by
    apply Int.floor_eq_iff.mpr
    push_cast;constructor <;> linarith [abs_le.mp h]
  unfold floorAD;rw [e,Int.add_mul_emod_self_left]

structure WindowAD where
  width : ℕ
  slope : ℝ
  offset : ℝ
  factor : ℤ → ℂ
  cap : ∀ i, ‖factor i‖ ≤ 1

def WindowAD.val (a : WindowAD) (z : ℤ) :=
  a.factor (floorAD a.width (a.slope*z+a.offset))
def WindowAD.good (a : WindowAD) (τ : ℝ) (h : ℤ) :=
  ∃ p : ℤ, |a.slope*h-a.width*(p:ℝ)| ≤ τ

theorem WindowAD.frozen (a : WindowAD) {τ : ℝ} {h r : ℤ} (g : a.good τ (h-r)) (z : ℤ)
    (e : ¬ edgeAD τ (a.slope*(z+r:ℤ)+a.offset)) :
    a.val (z+h) = a.val (z+r) := by
  obtain ⟨p,u⟩ := g
  unfold WindowAD.val
  apply congrArg a.factor
  apply stableAD (p:=p) _ e
  rw [show a.slope*((z+h:ℤ):ℝ)+a.offset-(a.slope*((z+r:ℤ):ℝ)+a.offset) =
    a.slope*((h-r:ℤ):ℝ) by push_cast;ring]
  exact u

end Mid
end Cost
end
end AuxNiceness.C3

/- GroupAD -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (d : ι → WindowAD)
def groupAD (z : ℤ) := ∏ i ∈ I, (d i).val z

theorem group_capAD (z : ℤ) : ‖groupAD I d z‖ ≤ 1 := by
  unfold groupAD;rw [norm_prod]
  induction I using Finset.induction_on with
  | empty => simp
  | @insert i I hi ih =>
    rw [prod_insert hi]
    exact (mul_le_of_le_one_left (prod_nonneg fun _ _ => norm_nonneg _) ((d i).cap _)).trans ih

def cutsAD (a : WindowAD) (τ : ℝ) (R : ℕ) (r : ℤ) :=
  (range R).filter fun (z : ℕ) => edgeAD τ (a.slope*((z+r:ℤ):ℝ)+a.offset)

theorem group_errorAD {τ : ℝ} {h r : ℤ} (g : ∀ i ∈ I, (d i).good τ (h-r)) (R : ℕ) :
    ∑ z ∈ range R, ‖groupAD I d (z+h)-groupAD I d (z+r)‖ ≤
      2*∑ i ∈ I, ((cutsAD (d i) τ R r).card:ℝ) := by
  simp only [cutsAD,← sum_boole]
  rw [sum_comm (s:=I),mul_sum]
  apply sum_le_sum;intro z _
  let f := fun i => if edgeAD τ ((d i).slope*((z+r:ℤ):ℝ)+(d i).offset) then (1:ℝ) else 0
  by_cases e : ∃ i ∈ I, edgeAD τ ((d i).slope*((z+r:ℤ):ℝ)+(d i).offset)
  · obtain ⟨i,hi,he⟩ := e
    have l : 1 ≤ ∑ j ∈ I, f j :=
      le_trans (le_of_eq (show 1=f i by simp only [f,ite_eq_left he])) (single_le_sum (f:=f)
        (fun j _ => by unfold f;split <;> norm_num) hi)
    apply (norm_sub_le _ _).trans
    change _ ≤ 2*∑ j ∈ I, f j
    linarith [group_capAD I d (z+h),group_capAD I d (z+r)]
  · have a : groupAD I d (z+h)=groupAD I d (z+r) := by
      apply prod_congr rfl;intro i hi
      exact (d i).frozen (g i hi) z (fun x => e ⟨i,hi,x⟩)
    rw [a,sub_self,norm_zero]
    exact mul_nonneg (by norm_num) (sum_nonneg fun _ _ => by split <;> norm_num)

theorem shift_posAD (f : ℤ → ℂ) (hf : ∀ i, ‖f i‖ ≤ 1) (R h : ℕ) :
    ‖(∑ i ∈ range R, f i)-∑ i ∈ range R, f (i+(h:ℤ))‖ ≤ 2*h := by
  let g := fun n : ℕ => f n
  have a := sum_range_add g R h
  rw [add_comm R h,sum_range_add g h R] at a
  have e : (∑ i ∈ range R, f i)-∑ i ∈ range R, f (i+(h:ℤ)) =
      (∑ i ∈ range h, g i)-∑ i ∈ range h, g (R+i) := by
    rw [sub_eq_sub_iff_add_eq_add]
    simpa only [g,Nat.cast_add,add_comm (h:ℤ)] using a.symm
  rw [e,two_mul]
  apply (norm_sub_le _ _).trans
  apply add_le_add
  · simpa using sum_cap (range h) g (C:=1) (fun _ _ => hf _)
  · simpa using sum_cap (range h) (fun i => g (R+i)) (C:=1) (fun _ _ => hf _)

theorem shift_signedAD (f : ℤ → ℂ) (hf : ∀ i, ‖f i‖ ≤ 1) (R : ℕ) (h : ℤ) :
    ‖(∑ i ∈ range R, f i)-∑ i ∈ range R, f (i+h)‖ ≤ 2*h.natAbs := by
  rcases le_total 0 h with z|z
  · simpa only [Int.natCast_natAbs,abs_of_nonneg z] using shift_posAD f hf R h.natAbs
  · rw [norm_sub_rev]
    simpa only [Int.natCast_natAbs,abs_of_nonpos z,neg_add_cancel_right] using
      shift_posAD (fun i => f (i+h)) (fun _ => hf _) R h.natAbs

end Mid
end Cost
end
end AuxNiceness.C3

/- StepAD -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (d : ι → WindowAD)
def priceAD (τ : ℝ) (r : ℤ) (R H : ℕ) :=
  2*(H:ℝ)+2*∑ i ∈ I, ((cutsAD (d i) τ R r).card:ℝ)

theorem freezeAD {τ : ℝ} {h r : ℤ} (g : ∀ i ∈ I, (d i).good τ (h-r))
    (hu : h.natAbs ≤ H) (R : ℕ) (f : ℤ → ℂ) (hf : ∀ i, ‖f i‖ ≤ 1) :
    ‖(∑ z ∈ range R, groupAD I d z*f z) -
      ∑ z ∈ range R, groupAD I d (z+r)*f (z+h)‖ ≤ priceAD I d τ r R H := by
  have b (i : ℤ) : ‖groupAD I d i*f i‖ ≤ 1 := by
    rw [norm_mul];exact (mul_le_of_le_one_left (norm_nonneg _) (group_capAD I d i)).trans (hf i)
  apply (norm_sub_le_norm_sub_add_norm_sub _ (∑ z ∈ range R, groupAD I d (z+h)*f (z+h)) _).trans
  apply add_le_add
  · exact (shift_signedAD _ b R h).trans (by gcongr)
  · rw [← sum_sub_distrib];apply (norm_sum_le _ _).trans
    apply le_trans _ (group_errorAD I d g R)
    apply sum_le_sum;intro z _
    rw [← sub_mul,norm_mul]
    exact mul_le_of_le_one_right (norm_nonneg _) (hf _)

def averageAD (U : Finset ℤ) (μ : ℤ → ℝ) (f : ℤ → ℂ) (z : ℕ) :=
  ∑ h ∈ U, (μ h:ℂ)*f (z+h)

theorem removalAD {τ : ℝ} {r : ℤ} (R : ℕ) (U : Finset ℤ) (μ : ℤ → ℝ)
    (pos : ∀ h ∈ U, 0 ≤ μ h) (mass : ∑ h ∈ U, μ h = 1)
    (hu : ∀ h ∈ U, h.natAbs ≤ H)
    (g : ∀ h ∈ U, ∀ i ∈ I, (d i).good τ (h-r))
    (f : ℤ → ℂ) (hf : ∀ i, ‖f i‖ ≤ 1) :
    ‖∑ z ∈ range R, groupAD I d z*f z‖ ≤ priceAD I d τ r R H +
      √((R:ℝ)*∑ z ∈ range R, ‖averageAD U μ f z‖^2) := by
  let a := ∑ z ∈ range R, groupAD I d z*f z
  let b := fun h : ℤ => ∑ z ∈ range R, groupAD I d (z+r)*f (z+h)
  let v := ∑ z ∈ range R, groupAD I d (z+r)*averageAD U μ f z
  have e : a-v = ∑ h ∈ U, (μ h:ℂ)*(a-b h) := by
    simp only [mul_sub,sum_sub_distrib,← sum_mul,← Complex.ofReal_sum,mass,Complex.ofReal_one,one_mul]
    congr 1;unfold v averageAD b
    simp only [mul_sum]
    rw [sum_comm];apply sum_congr rfl;intro h _
    apply sum_congr rfl;intro z _;ring
  have l : ‖a-v‖ ≤ priceAD I d τ r R H := by
    rw [e];apply (norm_sum_le _ _).trans
    have u (h) (hh : h ∈ U) : ‖(μ h:ℂ)*(a-b h)‖ ≤ μ h*priceAD I d τ r R H := by
      rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (pos h hh)]
      exact mul_le_mul_of_nonneg_left (freezeAD I d (g h hh) (hu h hh) R f hf) (pos h hh)
    apply (sum_le_sum u).trans;rw [← sum_mul,mass,one_mul]
  apply (norm_le_norm_sub_add a v).trans
  apply add_le_add l
  have t := remove_weight (range R) (fun z => groupAD I d (z+r)) (averageAD U μ f)
    (fun z _ => group_capAD I d _)
  rw [card_range] at t
  rw [← Real.sqrt_sq (norm_nonneg v)]
  exact Real.sqrt_le_sqrt t

end Mid
end Cost
end
end AuxNiceness.C3

/- PairAD -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem pair_averageAD (U : Finset ℤ) (μ : ℤ → ℝ) (f : ℤ → ℂ) (z : ℕ) :
    ((‖averageAD U μ f z‖^2:ℝ):ℂ) =
    ∑ h ∈ U, ∑ k ∈ U, ((μ h*μ k:ℝ):ℂ)*(f (z+h)*cj (f (z+k))) := by
  rw [← Complex.normSq_eq_norm_sq,← Complex.mul_conj,averageAD,map_sum,sum_mul_sum]
  apply sum_congr rfl;intro h _
  apply sum_congr rfl;intro k _
  rw [map_mul,Complex.conj_ofReal,Complex.ofReal_mul];ring

theorem pair_energyAD (R : ℕ) (U : Finset ℤ) (μ : ℤ → ℝ) (f : ℤ → ℂ) :
    (∑ z ∈ range R, ‖averageAD U μ f z‖^2) =
      ∑ h ∈ U, ∑ k ∈ U, (μ h*μ k)*(∑ z ∈ range R, f (z+h)*cj (f (z+k))).re := by
  have a z := congrArg Complex.re (pair_averageAD U μ f z)
  simp only [Complex.ofReal_re,Complex.re_sum,Complex.re_ofReal_mul] at a
  simp_rw [a]
  rw [sum_comm];apply sum_congr rfl;intro h _
  rw [sum_comm];simp only [Complex.re_sum,← mul_sum]

theorem step_errorAD {x y e : ℝ} (hx : 0≤x) (hu : x≤1) (hy : 0≤y) (he : 0≤e)
    (h : x ≤ e+√y) : x^2 ≤ y+2*e := by
  by_cases a : x ≤ √y
  · have b := pow_le_pow_left₀ hx a 2
    rw [Real.sq_sqrt hy] at b
    linarith
  have b := mul_le_mul (show x-√y ≤ e by linarith)
    (show x+√y ≤ 2 by linarith) (by positivity) (by linarith)
  nlinarith [Real.sq_sqrt hy]

end Mid
end Cost
end
end AuxNiceness.C3

/- OneAD -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem scaled_errorAD {x y e r : ℝ} (hx : 0≤x) (hu : x≤r) (hy : 0≤y) (he : 0≤e)
    (h : x ≤ e+√y) : x^2 ≤ y+2*r*e := by
  by_cases a : x ≤ √y
  · have b := pow_le_pow_left₀ hx a 2
    rw [Real.sq_sqrt hy] at b
    exact b.trans (le_add_of_nonneg_right (mul_nonneg (mul_nonneg (by norm_num) (hx.trans hu)) he))
  have b := mul_le_mul (show x-√y ≤ e by linarith)
    (show x+√y ≤ 2*r by linarith) (by positivity) he
  nlinarith [Real.sq_sqrt hy]

theorem one_groupAD {ι : Type} (I : Finset ι) (d : ι → WindowAD)
    {τ : ℝ} {r : ℤ} (R : ℕ) (U : Finset ℤ) (μ : ℤ → ℝ)
    (pos : ∀ h ∈ U, 0 ≤ μ h) (mass : ∑ h ∈ U, μ h = 1)
    (hu : ∀ h ∈ U, h.natAbs ≤ H)
    (g : ∀ h ∈ U, ∀ i ∈ I, (d i).good τ (h-r))
    (f : ℤ → ℂ) (hf : ∀ i, ‖f i‖ ≤ 1) :
    ‖∑ z ∈ range R, groupAD I d z*f z‖^2 ≤
      R*(∑ h ∈ U, ∑ k ∈ U, (μ h*μ k)*(∑ z ∈ range R, f (z+h)*cj (f (z+k))).re) +
      2*R*priceAD I d τ r R H := by
  rw [← pair_energyAD]
  apply scaled_errorAD (norm_nonneg _) _ (by positivity) (by unfold priceAD;positivity)
    (removalAD I d R U μ pos mass hu g f hf)
  have u (z : ℕ) (_ : z ∈ range R) : ‖groupAD I d z*f z‖ ≤ 1 := by
    rw [norm_mul];exact (mul_le_of_le_one_left (norm_nonneg _) (group_capAD I d z)).trans (hf z)
  simpa only [card_range,mul_one] using sum_cap _ _ u

end Mid
end Cost
end
end AuxNiceness.C3














