import AuxDense

/- FaceAH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Gowers Carry
variable {G : Type} [AddCommGroup G] [Fintype G] {r : ℕ}

theorem axisAH (g : Finset (Fin (r+1)) → ℂ) :
    (∏ A, g A) = ∏ B : Finset (Fin r),
      g (B.map (Fin.succEmb r))*g (insert 0 (B.map (Fin.succEmb r))) := by
  rw [split_axis 0 g]
  have e : (∏ A, if (0:Fin (r+1)) ∈ A then (1:ℂ) else g A*g (insert 0 A)) =
      ∏ A with (0:Fin (r+1)) ∉ A, g A*g (insert 0 A) := by
    rw [prod_filter];simp only [ite_not]
  rw [e]
  symm
  apply prod_bij (fun B _ => B.map (Fin.succEmb r))
  · intro B _;simp
  · intro A _ B _ h;exact map_injective _ h
  · intro A ha
    have u := (mem_filter.mp ha).2
    refine ⟨univ.filter (fun j : Fin r => j.succ ∈ A),mem_univ _,?_⟩
    ext i;cases i using Fin.cases with
    | zero => simp [u]
    | succ j => simp
  intros;rfl

omit [Fintype G] in
theorem faceAH (f : G → ℂ) (x d : G) (v : Fin r → G) :
    (∏ A : Finset (Fin (r+1)), sign A (f (pointF (x,Fin.cons d v) A))) =
    ∏ B : Finset (Fin r), sign B (diffAE d f (pointF (x,v) B)) := by
  rw [axisAH]
  apply prod_congr rfl
  intro B _
  have z : (0:Fin (r+1)) ∉ B.map (Fin.succEmb r) := by simp
  simp only [pointF,sum_insert z,sum_map,show ∀ j : Fin r, (Fin.succEmb r) j = j.succ from fun _ => rfl,Fin.cons_succ,Fin.cons_zero,
    sign,card_insert_of_notMem z,card_map,Nat.even_add_one,diffAE]
  rw [show x+(d+∑ j ∈ B, v j) = x+(∑ j ∈ B, v j)+d by abel]
  by_cases h : Even B.card <;> simp [h,map_mul]

def allAH (r : ℕ) (f : G → ℂ) := box (fun _ : Finset (Fin r) => f)

theorem box_stepAH (f : G → ℂ) (r : ℕ) :
    allAH (r+1) f = ∑ d, allAH r (diffAE d f) := by
  unfold allAH box
  rw [Fintype.sum_prod_type]
  simp_rw [Fintype.sum_prod_type]
  rw [sum_comm (s:=(univ : Finset G)) (t:=(univ : Finset G))]
  apply sum_congr rfl;intro x _
  rw [← Fintype.sum_prod_type' (fun d (v : Fin r → G) =>
    ∏ B : Finset (Fin r), sign B (diffAE d f (pointF (x,v) B)))]
  symm
  apply Fintype.sum_equiv (Fin.consEquiv (n:=r) (fun _ => G))
  intro p
  exact (faceAH f x p.1 p.2).symm

end Mid
end Cost
end
end AuxNiceness.C3

/- PowerAH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Gowers Carry
variable {G : Type} [AddCommGroup G] [Fintype G] {r : ℕ}

theorem zero_boxAH (f : G → ℂ) : allAH 0 f = ∑ x, f x := by
  unfold allAH box
  rw [Fintype.sum_prod_type]
  apply sum_congr rfl;intro x _
  have e : (default : Finset (Fin 0)) = ∅ := Subsingleton.elim _ _
  simp [pointF,sign,e]

theorem power_boxAH (f : G → ℂ) (r : ℕ) :
    powerAE r f = (allAH r f).re/(Fintype.card (G × (Fin r → G)):ℝ) := by
  induction r generalizing f with
  | zero =>
    simp [powerAE,meanAE,zero_boxAH,Complex.div_natCast_re]
  | succ r ih =>
    rw [powerAE,box_stepAH,Complex.re_sum]
    simp only [ih,Fintype.card_prod,Fintype.card_fun,Fintype.card_fin,Nat.cast_mul,
      Nat.cast_pow,pow_succ,div_eq_mul_inv,← sum_mul]
    ring

theorem energy_le_boxAH (f : G → ℂ) (r : ℕ) :
    powerAE r f ≤ ‖box (fun _ : Finset (Fin r) => f)‖ /
      (Fintype.card (G × (Fin r → G)):ℝ) := by
  rw [power_boxAH]
  exact div_le_div_of_nonneg_right (Complex.re_le_norm _) (by positivity)

variable [NeZero b] [NeZero (b^M)]

theorem power_wordAH (hs : b≤2^S) (hr : 2≤r)
    (f : ℕ → ℕ → ℂ) (hf : ∀ i<M, ∀ d<b, ‖f i d‖≤1)
    {I : Finset ℕ} (hi : I ⊆ range M) {ρ : ℝ} (hp : 0≤ρ)
    (ha : ∀ i ∈ I, massRowW S r * energyW b r (f i) ≤ ρ) :
    powerAE r (wordW b M f) ≤ ρ^I.card :=
  (energy_le_boxAH _ _).trans (wordBoundW hs hr f hf hi hp ha)

end Mid
end Cost
end
end AuxNiceness.C3

/- SavingAH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Gowers Carry
variable {G : Type} [AddCommGroup G] [Fintype G] {r : ℕ}

def contractionAH (s r : ℕ) := massRowW s r*energyLimitZ s

theorem contraction_posAH (s r : ℕ) : 0≤contractionAH s r := by
  unfold contractionAH massRowW costW logW energyLimitZ;positivity

theorem contraction_boundAH (k : ℕ) :
    ∃ N, ∀ s≥N, ∀ r≤k, (contractionAH s r)^40 * (2:ℝ)^s ≤ 1 := by
  obtain ⟨N,hN⟩ := halfLossW k 20 (by decide)
  refine ⟨N+180,?_⟩
  intro s hs r hr
  have z := energy_rateZ (b:=2^s) rfl (by omega : 180≤s)
  push_cast at z
  have u : massRowW s r ^ 40 ≤ (2:ℝ)^s := hN s (by omega) r hr
  rw [contractionAH,mul_pow]
  refine (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right u (by positivity : 0≤(energyLimitZ s)^40))
    (by positivity : (0:ℝ)≤2^s)).trans ?_
  have h := pow_le_pow_left₀ (by unfold energyLimitZ;positivity) z 2
  linarith

theorem centered_wordAH [NeZero b] [NeZero (b^M)] {k : ℕ} (hs : b≤2^S)
    (hr : r ∈ Icc 2 k) (f : ℕ → ℕ → ℂ) (hf : ∀ i<M, ∀ d<b, ‖f i d‖≤1)
    {I : Finset ℕ} (hi : I ⊆ range M)
    (hc : ∀ i ∈ I, ∃ D, familyZ b S k D ∧ f i = centeredDigitW b D) :
    powerAE r (wordW b M f) ≤ (contractionAH S r)^I.card := by
  apply power_wordAH hs (mem_Icc.mp hr).1 f hf hi (contraction_posAH _ _)
  intro i hx
  obtain ⟨D,hd,eq⟩ := hc i hx
  rw [eq]
  exact mul_le_mul_of_nonneg_left (centeredEnergyW hd hr).le (by unfold massRowW costW logW;positivity)

theorem unpower_monoAH (n : ℕ) {x y : ℝ} (h : x≤y) :
    unpowerAH n x ≤ unpowerAH n y := by
  induction n with
  | zero => exact h
  | succ n ih => exact Real.sqrt_le_sqrt ih

theorem rate_monoAH {x y τ : ℝ} (h : x≤y) (R W T S K s Y : ℕ) :
    finalRateAB Y (rateAH R W T S K s τ x) ≤ finalRateAB Y (rateAH R W T S K s τ y) := by
  unfold finalRateAB rowRateAB rateAB rateAH
  gcongr
  apply unpower_monoAH
  unfold denseCostAH
  gcongr

end Mid
end Cost
end
end AuxNiceness.C3

/- CenterAH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

open Carry
variable {ι : Type} [DecidableEq ι] {I : Finset ι} {k : ι} {Z U V : ℕ} {τ : ℝ}
set_option exponentiation.threshold 33000
theorem centered_denseAH {m s₀ k₀ : ℕ} [NeZero b] [NeZero (b^m)] [NeZero (Y*N)] (yp : 224≤Y) (yr : Y^2≤R) (vp : 0<V)
    (yb : Y*B=R^42) (nw : N=B*V*R^39) (wv : W=V*R^39)
    (room : R^32032≤W) (dw : ∃ e, W=2^e)
    (base : BaseAG R W Q U) (hd : Y*N=b^m*D) (hz : Y*N=R^78*Q*Z)
    (sp : 256≤S) (sr : S^100≤R) (tp : 0<τ) (tu : τ≤1) (ku : ((b^m:ℕ):ℝ)≤8*S^3*τ)
    (kr : b^m≤R^2) (deg : 0<T) (small : T≤R^300) (edge : 32*T*τ≤1)
    (d : ι → BandAB (Y*N)) (hk : k∈I) (ne : 0<(I.erase k).card)
    (hb : b≤2^s₀) (hr : 4*(I.erase k).card+2 ∈ Icc 2 k₀)
    (f : ℕ → ℕ → ℂ) (hf : ∀ i<m, ∀ a<b, ‖f i a‖≤1)
    {C : Finset ℕ} (hi : C ⊆ range m)
    (hc : ∀ i ∈ C, ∃ D, familyZ b s₀ k₀ D ∧ f i = centeredDigitW b D)
    (g : TargetAH (Y*N) Q (b^m) U (wordW b m f) (d k))
    (sh : ∀ j ∈ I.erase k, shapeAH R W U (b^m) S τ (d j))
    (Z₀ U₀ F : ℕ → ℂ) (hZ : ∀ i, ‖Z₀ i‖≤1) (hU : ∀ i, ‖U₀ i‖≤1) (hF : ∀ i, ‖F i‖≤1) (ξ : ℝ) :
    let s := 4*(I.erase k).card
    let δ := rateAH R W T S (b^m) s τ ((contractionAH s₀ (s+2))^C.card)
    ‖inputAB (Y:=Y) (K:=N) I d R (R^42*V) (R^3) Z₀ U₀ F ξ‖ ≤
      2*Y*(jumpsY (Y*N*R) Z₀).card+(Y*N*R:ℝ)*finalRateAB Y δ := by

  intro s δ
  have h := denseAH yp yr vp yb nw wv room dw base hd hz sp sr tp tu ku kr deg small edge
    d hk ne g sh Z₀ U₀ F hZ hU hF ξ
  exact h.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left
    (rate_monoAH (τ:=τ) (centered_wordAH hb hr f hf hi hc) R W T S (b^m) s Y) (by positivity)))

end Mid
end Cost
end
end AuxNiceness.C3

/- RadixAH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {U V x i n : ℕ} {τ : ℝ}
set_option exponentiation.threshold 1024

theorem disjoint_placeAH (mp : 0<M) (uq : U*Q=M) (d : BandAB M)
    (h : d.degree=2 ∨ d.start*d.width*K ∣ M*Q ∨ M*Q ∣ d.start) :
    disjointAH K U d := by
  have e := scale_eqAH d
  have ps : 0<d.start*d.width := Nat.pos_of_mul_pos_right (by rw [e];positivity : 0<d.start*d.width*scaleAH d)
  have qp : 0<Q := Nat.pos_of_mul_pos_left (uq.symm ▸ mp : 0<U*Q)
  rcases h with h|⟨a,h⟩|⟨a,h⟩
  · exact Or.inl h
  · right;left;refine ⟨a,?_⟩
    apply Nat.eq_of_mul_eq_mul_left ps
    rw [e]
    calc
      M^2 = M*(U*Q) := by rw [uq];ring
      _ = U*(M*Q) := by ring
      _ = _ := by rw [h];ring
  right;right;refine ⟨a,?_⟩
  apply Nat.eq_of_mul_eq_mul_left (Nat.mul_pos mp qp)
  calc
    M*Q*U = M*(U*Q) := by ring
    _ = M^2 := by rw [uq];ring
    _ = _ := by rw [← e,h];ring

theorem disjoint_radixAH {m q l t k : ℕ} (hb : 0<b) (hm : M=b^m) (hu : U*b^q=M)
    (d : BandAB M) (hs : d.start=b^l) (hw : d.width=b^t)
    (h : d.degree=2 ∨ l+t+k ≤ m+q ∨ m+q ≤ l) :
    disjointAH (b^k) U d := by
  apply disjoint_placeAH (by rw [hm];positivity) hu
  rw [hs,hw,show M*b^q=b^(m+q) by rw [hm,pow_add],← pow_add,← pow_add]
  exact h.imp_right (Or.imp (pow_dvd_pow _) (pow_dvd_pow _))

def targetBandAH [NeZero K] (M Q A : ℕ) (ap : 0<A) (place : A*K=M*Q)
    (qm : Q ∣ M) (f : ZMod K → ℂ) (hf : boundedAE f) : BandAB M where
  start := A
  width := K
  degree := 3
  pos := ap
  fits := by rw [place,pow_two];exact mul_dvd_mul_left M qm
  power := Or.inr rfl
  weight := fun a => f a
  cap := fun a => hf _

theorem targetBand_okAH [NeZero K] (ap : 0<A) (place : A*K=M*Q)
    (uq : U*Q=M) (f : ZMod K → ℂ) (hf : boundedAE f) :
    TargetAH M Q K U f (targetBandAH M Q A ap place ⟨U,by rw [← uq,mul_comm]⟩ f hf) := by
  refine ⟨rfl,rfl,uq,place,?_⟩
  intro a
  change f ((a%K:ℤ):ZMod K) = f a
  rw [Int.emod_def];simp

end Mid
end Cost
end
end AuxNiceness.C3

/- DecayAH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {U V x i n : ℕ} {τ : ℝ}
set_option exponentiation.threshold 1024

def discrepancyAH (s : ℕ) := (1+2^s*(4:ℝ))^2*264+2^s*(s:ℝ)

theorem discrepancy_rateAH (k : K≤S) (t : T≤S) (sp : 0<S) (tp : 0<T) (s : ℕ) :
    integrationAH s K (1/(32*T)) (264/(S:ℝ)^4)*T ≤ discrepancyAH s := by
  have u : 1+(2:ℝ)^s*(4*K) ≤ (1+2^s*4)*S := by
    have e : (K:ℝ)≤S := by exact_mod_cast k
    linarith [show (1:ℝ)≤S by exact_mod_cast sp,
      mul_le_mul_of_nonneg_left e (by positivity : (0:ℝ)≤2^s)]
  have v : (T:ℝ) ≤ (S:ℝ)^2 := by exact_mod_cast t.trans (Nat.le_self_pow (by decide : 2≠0) S)
  unfold integrationAH lossAE discrepancyAH
  rw [add_mul]
  apply add_le_add
  · refine le_trans (mul_le_mul (mul_le_mul u (mul_le_mul_of_nonneg_right u
      (by positivity : (0:ℝ)≤264/S^4)) (by positivity) (by positivity)) v (by positivity) (by positivity)) ?_
    exact le_of_eq (by field_simp)
  field_simp
  nlinarith [show 0≤(2:ℝ)^s*s by positivity]

def boundaryCostAH (s : ℕ) := (2:ℝ)^s*s*4*((1+2*s)*3+12)

theorem bill_rateAH (sr : S^100≤R) (sp : 0<S) (tu : T≤S) (tp : 0<T) (s : ℕ) :
    billAH R W R.sqrt T s 0 * T ≤ boundaryCostAH s * W := by
  have rp : 0<R := lt_of_lt_of_le (by positivity) sr
  have st : T≤R.sqrt := Nat.le_sqrt.mpr (by rw [← pow_two];exact (Nat.pow_le_pow_left tu 2).trans ((Nat.pow_le_pow_right sp (by decide : 2≤100)).trans sr))
  have z : (R.sqrt:ℝ)*T ≤ R := by
    exact_mod_cast (Nat.mul_le_mul_left R.sqrt st).trans (Nat.sqrt_le R)
  have a : feeAH R W R.sqrt T (0+s*R.sqrt)*T ≤ 4*((1+2*(s:ℝ))*3+12)*W := by
    unfold feeAH
    rw [div_mul_eq_mul_div]
    apply (div_le_iff₀ (by positivity : (0:ℝ)<R)).mpr
    push_cast
    have b := mul_le_mul_of_nonneg_right z (by positivity : (0:ℝ)≤(1+2*(s:ℝ))*W)
    have c : 12*(W:ℝ)/T*T = 12*W := div_mul_cancel₀ _ (by positivity)
    linarith [congrArg (fun x : ℝ => (R:ℝ)*x) c]
  unfold billAH boundaryCostAH
  rw [mul_assoc]
  refine (mul_le_mul_of_nonneg_left a (by positivity : (0:ℝ)≤2^s*s)).trans ?_
  exact le_of_eq (by ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- Saving2AH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {U V x i n : ℕ} {τ : ℝ}
set_option exponentiation.threshold 1024

def constantAH (s : ℕ) := 1280*(512:ℝ)^s+3*discrepancyAH s+boundaryCostAH s+57600*((s+1:ℕ):ℝ)

theorem contraction_smallAH {q : ℝ} {s : ℕ} (_hq : 0≤q) (hb : q^40*b ≤ 1)
    (ht : T^(40*(s+2)) ≤ b^n) : q^n*T^(s+2) ≤ 1 := by
  have h := pow_le_pow_left₀ (by positivity) hb n
  rw [mul_pow,one_pow] at h
  apply le_of_pow_le_pow_left₀ (by decide : (40:ℕ)≠0) (by norm_num : (0:ℝ)≤1)
  rw [mul_pow,one_pow,← pow_mul,← pow_mul,mul_comm n,mul_comm (s+2),pow_mul q]
  exact le_trans (mul_le_mul_of_nonneg_left (by exact_mod_cast ht) (by positivity)) h

theorem cost_rateAH (sr : S^100≤R) (sp : 0<S) (tu : T≤S) (tp : 0<T) (k : K≤S)
    {s : ℕ} {p : ℝ} (hp : 0≤p) (h : p*T^(s+2)≤1) :
    denseCostAH R W T S K (s+1) s (1/(32*T)) p*T ≤ constantAH s*W := by
  have main : √((16/(1/(32*T:ℝ)))^s)*√p*T ≤ (512:ℝ)^s := by
    rw [show 16/(1/(32*T:ℝ))=512*(T:ℝ) by field_simp;ring]
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow _ (T:ℝ) 2,mul_pow (√_) (√_) 2,Real.sq_sqrt (by positivity),Real.sq_sqrt hp,mul_pow]
    have u : (1:ℝ) ≤ 512^s := one_le_pow₀ (by norm_num)
    rw [pow_add] at h
    linarith [mul_le_mul_of_nonneg_left (h.trans u) (by positivity : (0:ℝ)≤512^s)]
  have e : 57600*((s+1:ℕ):ℝ)*W/(S:ℝ)^10*T ≤ 57600*((s+1:ℕ):ℝ)*W := by
    rw [div_mul_eq_mul_div]
    apply (div_le_iff₀ (by positivity : (0:ℝ)<(S:ℝ)^10)).mpr
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast tu.trans (Nat.le_self_pow (by decide : 10≠0) S)) (by positivity)
  unfold denseCostAH constantAH
  linarith [mul_le_mul_of_nonneg_right main (Nat.cast_nonneg (α:=ℝ) W),
    mul_le_mul_of_nonneg_right (discrepancy_rateAH k tu sp tp s) (Nat.cast_nonneg (α:=ℝ) W),
    bill_rateAH (W:=W) sr sp tu tp s]

theorem savingAH (sr : S^100≤R) (sp : 0<S) (tu : T≤S) (tp : 0<T) (k : K≤S)
    (wp : 0<W) {s : ℕ} {q : ℝ} (hq : 0≤q) (hb : q^40*b ≤ 1)
    (ht : T^(40*(s+2)) ≤ b^n) :
    (rateAH R W T S K s (1/(32*T)) (q^n)/3)^(2^s)*T ≤ constantAH s/3 := by
  have z : 0≤denseCostAH R W T S K (s+1) s (1/(32*T)) (q^n)/(3*W) := by
    unfold denseCostAH integrationAH lossAE billAH feeAH
    positivity
  unfold rateAH
  rw [mul_div_cancel_left₀ _ (by norm_num : (3:ℝ)≠0),unpower_eqAH z, div_mul_eq_mul_div]
  apply (div_le_iff₀ (by positivity : (0:ℝ)<3*W)).mpr
  linarith [cost_rateAH (W:=W) sr sp tu tp k (by positivity) (contraction_smallAH hq hb ht)]

end Mid
end Cost
end
end AuxNiceness.C3

/- FinalAH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {U V x i n : ℕ} {τ : ℝ}
set_option exponentiation.threshold 1024

theorem final_costAH {δ ε : ℝ} (ep : 0≤ε) (eu : ε≤1) (y : 1/(Y:ℝ)≤ε^4)
    (d : δ ≤ 3*ε^4) : finalRateAB Y δ ≤ 39000*ε := by
  have t : ε^4 ≤ ε^2 := pow_le_pow_of_le_one ep eu (by decide)
  have u : ε^2 ≤ ε := by nlinarith
  have v : √(rateAB Y (224/Y) δ) ≤ 100*ε^2 := by
    apply Real.sqrt_le_iff.mpr
    refine ⟨by positivity,?_⟩
    unfold rateAB
    simp only [div_eq_mul_inv] at y ⊢
    linarith [show 0≤ε^4 by positivity]
  have w : √(4*(1/(Y:ℝ)+rowRateAB Y (224/Y) δ)) ≤ 1000*ε := by
    apply Real.sqrt_le_iff.mpr
    refine ⟨by positivity,?_⟩
    unfold rowRateAB
    simp only [div_eq_mul_inv] at y v ⊢
    linarith [sq_nonneg ε]
  unfold finalRateAB
  simp only [div_eq_mul_inv] at y w ⊢
  linarith

theorem final_savingAH (sr : S^100≤R) (sp : 0<S) (tu : T≤S) (tp : 0<T) (k : K≤S)
    (wp : 0<W) {s : ℕ} {q ε : ℝ} (hq : 0≤q) (hb : q^40*b ≤ 1)
    (ht : T^(40*(s+2)) ≤ b^n) (ep : 0≤ε) (eu : ε≤1) (y : 1/(Y:ℝ)≤ε^4)
    (budget : constantAH s/3 ≤ ε^(4*2^s)*T) :
    finalRateAB Y (rateAH R W T S K s (1/(32*T)) (q^n)) ≤ 39000*ε := by
  apply final_costAH ep eu y
  have a := (savingAH sr sp tu tp k wp hq hb ht).trans budget
  rw [pow_mul] at a
  have h := le_of_mul_le_mul_right a (by positivity : (0:ℝ)<T)
  linarith [le_of_pow_le_pow_left₀ (by positivity : (2:ℕ)^s≠0) (by positivity : 0≤ε^4) h]

end Mid
end Cost
end
end AuxNiceness.C3

/- ProductAH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

open Carry
variable {ι : Type} [DecidableEq ι] {I : Finset ι} {k : ι} {Z U V : ℕ} {τ : ℝ}
set_option exponentiation.threshold 33000
theorem dense_productAH {m s₀ k₀ : ℕ} [NeZero b] [NeZero (b^m)] [NeZero (Y*N)] (yp : 224≤Y) (yr : Y^2≤R) (vp : 0<V)
    (yb : Y*B=R^42) (nw : N=B*V*R^39) (wv : W=V*R^39)
    (room : R^32032≤W) (dw : ∃ e, W=2^e)
    (base : BaseAG R W Q U) (hd : Y*N=b^m*D) (hz : Y*N=R^78*Q*Z)
    (sp : 256≤S) (sr : S^100≤R) (deg : 0<T) (small : T≤S) (size : b^m≤S)
    (d : ι → BandAB (Y*N)) (hk : k∈I) (ne : 0<(I.erase k).card)
    (hb : b≤2^s₀) (hr : 4*(I.erase k).card+2 ∈ Icc 2 k₀)
    (f : ℕ → ℕ → ℂ) (hf : ∀ i<m, ∀ a<b, ‖f i a‖≤1)
    {C : Finset ℕ} (hi : C ⊆ range m)
    (hc : ∀ i ∈ C, ∃ D, familyZ b s₀ k₀ D ∧ f i = centeredDigitW b D)
    (g : TargetAH (Y*N) Q (b^m) U (wordW b m f) (d k))
    (sh : ∀ j ∈ I.erase k, shapeAH R W U (b^m) S (1/(32*T)) (d j))
    (Z₀ U₀ F : ℕ → ℂ) (hZ : ∀ i, ‖Z₀ i‖≤1) (hU : ∀ i, ‖U₀ i‖≤1) (hF : ∀ i, ‖F i‖≤1) (ξ : ℝ) :
    ∀ ε : ℝ, 0≤ε → ε≤1 → 1/(Y:ℝ)≤ε^4 →
    let s := 4*(I.erase k).card
    (contractionAH s₀ (s+2))^40 * (2:ℝ)^s₀ ≤ 1 →
    T^(40*(s+2)) ≤ b^C.card → constantAH s/3 ≤ ε^(4*2^s)*T →
    ‖inputAB (Y:=Y) (K:=N) I d R (R^42*V) (R^3) Z₀ U₀ F ξ‖ ≤
      2*Y*(jumpsY (Y*N*R) Z₀).card+(Y*N*R:ℝ)*(39000*ε) := by
  intro ε ep eu y s h ht budget
  have ps : 0<S := by omega
  have le : S≤R := (Nat.le_self_pow (by decide : 100≠0) S).trans sr
  have tu : 1/(32*(T:ℝ))≤1 := by
    apply (div_le_iff₀ (by positivity : (0:ℝ)<32*T)).mpr
    linarith [show (1:ℝ)≤T by exact_mod_cast deg]
  have ku : ((b^m:ℕ):ℝ)≤8*S^3*(1/(32*(T:ℝ))) := by
    rw [← mul_div_assoc]
    apply (le_div_iff₀ (by positivity : (0:ℝ)<32*T)).mpr
    have t : (T:ℝ)≤S := by exact_mod_cast small
    have k : ((b^m:ℕ):ℝ)≤S := by exact_mod_cast size
    have u : (4:ℝ)≤S := by exact_mod_cast (show 4≤S by omega)
    linarith [mul_le_mul k t (by positivity) (by positivity),
      mul_le_mul_of_nonneg_right u (sq_nonneg (S:ℝ))]
  have edge : 32*(T:ℝ)*(1/(32*T))≤1 := by field_simp; exact le_rfl
  have a := centered_denseAH yp yr vp yb nw wv room dw base hd hz sp sr (by positivity) tu ku
    (size.trans (le.trans (Nat.le_self_pow (by decide : 2≠0) R))) deg
    (small.trans (le.trans (Nat.le_self_pow (by decide : 300≠0) R))) edge
    d hk ne hb hr f hf hi hc g sh Z₀ U₀ F hZ hU hF ξ
  have q := contraction_posAH s₀ (s+2)
  have z := (mul_le_mul_of_nonneg_left (by exact_mod_cast hb : (b:ℝ)≤2^s₀)
    (pow_nonneg q 40)).trans h
  exact a.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left
    (final_savingAH sr ps small deg size base.wp q z ht ep eu y budget) (by positivity)))

end Mid
end Cost
end
end AuxNiceness.C3

























