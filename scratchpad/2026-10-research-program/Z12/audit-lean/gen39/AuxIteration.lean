import AuxWindowRemoval

/- LawAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

structure LawAE where
  support : Finset ℤ
  μ : ℤ → ℝ
  pos : ∀ h ∈ support, 0 ≤ μ h
  mass : ∑ h ∈ support, μ h = 1

abbrev ShiftAE := ℤ × ℤ

def LawAE.avg (p : LawAE) (f : ShiftAE → ℝ) :=
  ∑ h ∈ p.support, ∑ k ∈ p.support, p.μ h*p.μ k*f (h,k)

theorem LawAE.const (p : LawAE) (a : ℝ) : p.avg (fun _ => a) = a := by
  simp only [LawAE.avg,← sum_mul,← mul_sum,p.mass,mul_one,one_mul]

theorem LawAE.add (p : LawAE) (f g : ShiftAE → ℝ) :
    p.avg (fun h => f h+g h) = p.avg f+p.avg g := by
  simp only [LawAE.avg,mul_add,sum_add_distrib]

theorem LawAE.mono (p : LawAE) {f g : ShiftAE → ℝ}
    (h : ∀ i j, i ∈ p.support → j ∈ p.support → f (i,j) ≤ g (i,j)) :
    p.avg f ≤ p.avg g := by
  apply sum_le_sum;intro i hi;apply sum_le_sum;intro j hj
  exact mul_le_mul_of_nonneg_left (h i j hi hj) (mul_nonneg (p.pos _ hi) (p.pos _ hj))

theorem LawAE.sq (p : LawAE) (f : ShiftAE → ℝ) : (p.avg f)^2 ≤ p.avg (fun i => (f i)^2) := by
  let a := p.avg f
  have h := p.mono (f:=fun i => 2*a*f i) (g:=fun i => (f i)^2+a^2)
    (fun i j _ _ => by nlinarith [sq_nonneg (a-f (i,j))])
  have e : p.avg (fun i => 2*a*f i) = 2*a*p.avg f := by
    simp only [LawAE.avg,mul_sum];apply sum_congr rfl;intro i _;apply sum_congr rfl;intro j _;ring
  rw [e,p.add,p.const] at h
  unfold a at h;linarith

theorem LawAE.jensen (p : LawAE) (f : ShiftAE → ℝ) (s : ℕ) :
    (p.avg f)^(2^s) ≤ p.avg (fun i => (f i)^(2^s)) := by
  induction s generalizing f with
  | zero => simp
  | succ s ih =>
    simp only [pow_succ' 2 s,pow_mul]
    exact (pow_le_pow_left₀ (sq_nonneg _) (p.sq f) _).trans (ih (fun i => f i^2))

theorem pow_costAE {x y e : ℝ} (hx : 0 ≤ x) (hu : x ≤ 1) (hy : 0 ≤ y)
    (he : 0 ≤ e) (h : x ≤ y+e) (n : ℕ) : x^n ≤ y^n+n*e := by
  by_cases l : x ≤ y
  · exact (pow_le_pow_left₀ hx l n).trans (le_add_of_nonneg_right (by positivity))
  have yu : y ≤ 1 := (le_of_not_ge l).trans hu
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ,pow_succ,Nat.cast_succ]
    have a := mul_le_mul_of_nonneg_right ih hx
    have b := mul_le_mul_of_nonneg_left h (pow_nonneg hy n)
    have c := mul_le_mul_of_nonneg_right (pow_le_one₀ hy yu (n:=n)) he
    linarith [mul_le_mul_of_nonneg_left hu (by positivity : 0 ≤ (n:ℝ)*e)]

end Mid
end Cost
end
end AuxNiceness.C3

/- StageAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def WindowAD.move (w : WindowAD) (h : ℤ) (c : Bool) : WindowAD where
  width := w.width
  slope := w.slope
  offset := w.slope*h+w.offset
  factor := fun i => if c then cj (w.factor i) else w.factor i
  cap := by intro i;cases c <;> simpa using w.cap i

theorem WindowAD.move_val (w : WindowAD) (h z : ℤ) (c : Bool) :
    (w.move h c).val z = if c then cj (w.val (z+h)) else w.val (z+h) := by
  simp only [WindowAD.val,move,Int.cast_add,mul_add,add_assoc]

theorem cuts_moveAE (w : WindowAD) (h r : ℤ) (τ : ℝ) (c : Bool) :
    cutsAD (w.move h c) τ R r = cutsAD w τ R (r+h) := by
  simp only [cutsAD,WindowAD.move,Int.cast_add,mul_add,add_assoc]

structure StageAE (R : ℕ) where
  index : Type
  I : Finset index
  d : index → WindowAD
  law : LawAE
  H : ℕ
  τ : ℝ
  ref : ℤ
  bound : ℝ
  short : ∀ h ∈ law.support, h.natAbs ≤ H
  good : ∀ h ∈ law.support, ∀ i ∈ I, (d i).good τ (h-ref)
  cuts : ∀ r, (∑ i ∈ I, ((cutsAD (d i) τ R r).card:ℝ)) ≤ bound

def pairAE (u : ShiftAE) (f : ℤ → ℂ) (z : ℤ) := f (z+u.1)*cj (f (z+u.2))
def StageAE.val (p : StageAE R) := groupAD p.I p.d
def StageAE.fee (p : StageAE R) := 4*((p.H:ℝ)+p.bound)/R

theorem StageAE.nonneg (p : StageAE R) : 0≤p.bound :=
  (sum_nonneg (fun _ _ => Nat.cast_nonneg _)).trans (p.cuts 0)

def StageAE.lift (p : StageAE R) (u : ShiftAE) : StageAE R where
  index := Bool × p.index
  I := univ ×ˢ p.I
  d := fun i => (p.d i.2).move (if i.1 then u.2 else u.1) i.1
  law := p.law
  H := p.H
  τ := p.τ
  ref := p.ref
  bound := 2*p.bound
  short := p.short
  good := fun h hh i hi => p.good h hh i.2 (mem_product.mp hi).2
  cuts := by
    intro r
    rw [sum_product,Fintype.sum_bool,two_mul]
    simp only [cuts_moveAE,ite_true,Bool.false_eq_true,ite_false]
    exact add_le_add (p.cuts _) (p.cuts _)

theorem StageAE.lift_val (p : StageAE R) (u : ShiftAE) :
    (p.lift u).val = pairAE u p.val := by
  funext z
  simp only [StageAE.val,groupAD,lift,prod_product,Fintype.prod_bool,WindowAD.move_val,
    Bool.false_eq_true,ite_true,ite_false,pairAE,map_prod]
  rw [mul_comm]

theorem StageAE.lift_fee (p : StageAE R) (u : ShiftAE) : (p.lift u).fee ≤ 2*p.fee := by
  simp only [fee,lift,← mul_div_assoc]
  apply div_le_div_of_nonneg_right _ (by positivity)
  linarith [Nat.cast_nonneg (α:=ℝ) p.H]

end Mid
end Cost
end
end AuxNiceness.C3

/- MeanAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def rawAE (R : ℕ) (f : ℤ → ℂ) := (∑ z ∈ range R, f z).re / R
def magAE (R : ℕ) (f : ℤ → ℂ) := ‖∑ z ∈ range R, f z‖ / R
def unitAE (f : ℤ → ℂ) := ∀ z, ‖f z‖ ≤ 1

theorem unitAE.pair {f : ℤ → ℂ} (h : unitAE f) (u : ShiftAE) : unitAE (pairAE u f) := by
  intro z
  simp only [pairAE,norm_mul,RCLike.norm_conj]
  exact (mul_le_of_le_one_left (norm_nonneg _) (h _)).trans (h _)

theorem StageAE.cap (p : StageAE R) {f : ℤ → ℂ} (h : unitAE f) :
    unitAE (fun z => p.val z*f z) := by
  intro z
  rw [norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) (group_capAD p.I p.d z)).trans (h _)

theorem mag_capAE (hr : 0<R) {f : ℤ → ℂ} (h : unitAE f) : magAE R f ≤ 1 := by
  apply (div_le_iff₀ (by positivity : (0:ℝ)<R)).mpr
  simpa only [one_mul,card_range,mul_one] using
    sum_cap (range R) (fun z => f z) (fun z _ => h z)

theorem energyAE (R : ℕ) (p : LawAE) (f : ℤ → ℂ) :
    p.avg (fun u => rawAE R (pairAE u f)) =
      (∑ z ∈ range R, ‖averageAD p.support p.μ f z‖^2)/R := by
  rw [pair_energyAD]
  simp only [LawAE.avg,rawAE,pairAE,div_eq_mul_inv,sum_mul,mul_assoc]

theorem normalizedAE (hr : 0<R) (p : StageAE R) {f : ℤ → ℂ} (hf : unitAE f) :
    magAE R (fun z => p.val z*f z)^2 ≤ p.law.avg (fun u => rawAE R (pairAE u f))+p.fee := by
  have h := one_groupAD p.I p.d R p.law.support p.law.μ p.law.pos p.law.mass p.short p.good f hf
  rw [← pair_energyAD] at h
  have c : priceAD p.I p.d p.τ p.ref R p.H ≤ 2*(p.H+p.bound) := by
    unfold priceAD;linarith [p.cuts p.ref]
  rw [energyAE,magAE,StageAE.fee,div_pow,← add_div]
  unfold StageAE.val
  field_simp
  linarith [mul_le_mul_of_nonneg_left c (Nat.cast_nonneg (α:=ℝ) R)]

theorem poweredAE (hr : 0<R) (p : StageAE R) {f : ℤ → ℂ} (hf : unitAE f) (n : ℕ) :
    magAE R (fun z => p.val z*f z)^(2^(n+1)) ≤
      p.law.avg (fun u => rawAE R (pairAE u f)^(2^n))+(2:ℝ)^n*p.fee := by
  rw [pow_succ' 2 n,pow_mul]
  have h := pow_costAE (sq_nonneg _) (pow_le_one₀ (by unfold magAE; positivity)
    (mag_capAE hr (p.cap hf))) (by rw [energyAE]; positivity)
    (by unfold StageAE.fee; have := p.nonneg; positivity) (normalizedAE hr p hf) (2^n)
  push_cast at h
  exact h.trans (add_le_add (p.law.jensen _ n) le_rfl)

end Mid
end Cost
end
end AuxNiceness.C3

/- ListAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def fullAE (f : ℤ → ℂ) : List (StageAE R) → ℤ → ℂ
  | [] => f
  | p::l => fun z => p.val z * fullAE f l z

def budgetAE : List (StageAE R) → ℝ
  | [] => 0
  | p::l => (2:ℝ)^l.length*p.fee+2*budgetAE l

def cubeAE (R : ℕ) : List LawAE → (ℤ → ℂ) → ℝ
  | [],f => rawAE R f
  | p::l,f => p.avg (fun u => cubeAE R l (pairAE u f))

theorem cube_posAE (R : ℕ) (p : LawAE) (l : List LawAE) (f : ℤ → ℂ) :
    0 ≤ cubeAE R (p::l) f := by
  induction l generalizing p f with
  | nil => simp only [cubeAE,energyAE];positivity
  | cons q l ih =>
    rw [cubeAE,← p.const 0]
    exact p.mono (fun _ _ _ _ => ih q _)

theorem full_capAE (l : List (StageAE R)) {f : ℤ → ℂ} (hf : unitAE f) :
    unitAE (fullAE f l) := by
  induction l with
  | nil => exact hf
  | cons p l ih => exact p.cap ih

def liftsAE (u : ShiftAE) (l : List (StageAE R)) := l.map (fun p => p.lift u)

theorem lift_allAE (u : ShiftAE) (l : List (StageAE R)) (f : ℤ → ℂ) :
    fullAE (pairAE u f) (liftsAE u l) = pairAE u (fullAE f l) := by
  unfold liftsAE
  induction l with
  | nil => rfl
  | cons p l ih =>
    rw [List.map_cons,fullAE,ih,p.lift_val,fullAE]
    funext z
    simp only [pairAE,map_mul];ring

theorem lift_budgetAE (u : ShiftAE) (l : List (StageAE R)) :
    budgetAE (liftsAE u l) ≤ 2*budgetAE l := by
  unfold liftsAE
  induction l with
  | nil => simp [budgetAE]
  | cons p l ih =>
    rw [List.map_cons,budgetAE,budgetAE,List.length_map]
    linarith [mul_le_mul_of_nonneg_left (p.lift_fee u) (by positivity : (0:ℝ)≤2^l.length)]

theorem budget_eqAE (l : List (StageAE R)) :
    budgetAE l = (2:ℝ)^(l.length-1)*(l.map StageAE.fee).sum := by
  induction l with
  | nil => simp [budgetAE]
  | cons p l ih =>
    rw [budgetAE,ih]
    cases l with
    | nil => simp
    | cons q l =>
      simp only [List.length_cons,Nat.add_sub_cancel,List.map_cons,List.sum_cons,pow_succ]
      ring

end Mid
end Cost
end
end AuxNiceness.C3

/- IterAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem consAE (hr : 0<R) (p : StageAE R) (l : List (StageAE R)) {f : ℤ → ℂ}
    (hf : unitAE f)
    (ih : ∀ u, rawAE R (fullAE (pairAE u f) (liftsAE u l))^(2^l.length) ≤
      cubeAE R (l.map StageAE.law) (pairAE u f)+budgetAE (liftsAE u l)) :
    magAE R (fullAE f (p::l))^(2^(p::l).length) ≤
      cubeAE R ((p::l).map StageAE.law) f+budgetAE (p::l) := by
  rw [List.length_cons,fullAE,List.map_cons,cubeAE,budgetAE]
  refine (poweredAE hr p (full_capAE l hf) l.length).trans ?_
  have h (u : ShiftAE) := (ih u).trans (add_le_add le_rfl (lift_budgetAE u l))
  simp only [lift_allAE] at h
  have a := p.law.mono (f:=fun u => rawAE R (pairAE u (fullAE f l))^(2^l.length)) (g:=fun u => cubeAE R (l.map StageAE.law) (pairAE u f)+2*budgetAE l) (fun i j _ _ => h (i,j))
  rw [p.law.add,p.law.const] at a
  linarith

theorem signedAE (hr : 0<R) (l : List (StageAE R)) {f : ℤ → ℂ} (hf : unitAE f) :
    rawAE R (fullAE f l)^(2^l.length) ≤ cubeAE R (l.map StageAE.law) f+budgetAE l := by
  generalize he : l.length = n
  induction n generalizing l f with
  | zero => simp only [List.length_eq_zero_iff] at he;subst l;simp [fullAE,cubeAE,budgetAE]
  | succ n ih =>
    cases l with
    | nil => simp at he
    | cons p l =>
      simp only [List.length_cons,Nat.succ.injEq] at he
      subst n
      have h := consAE hr p l hf (fun u => by
        have a := ih (liftsAE u l) (hf.pair u) (by simp [liftsAE])
        simpa only [liftsAE,List.length_map,List.map_map,Function.comp_def,StageAE.lift] using a)
      rw [List.length_cons] at h
      refine le_trans ?_ h
      rw [pow_succ' 2 l.length,pow_mul,pow_mul]
      apply pow_le_pow_left₀ (sq_nonneg _)
      apply sq_le_sq.mpr
      simp only [rawAE,magAE,abs_div,abs_norm]
      exact div_le_div_of_nonneg_right (Complex.abs_re_le_norm _) (abs_nonneg _)

theorem iterationAE (hr : 0<R) (l : List (StageAE R)) (hl : l ≠ [])
    {f : ℤ → ℂ} (hf : unitAE f) :
    magAE R (fullAE f l)^(2^l.length) ≤ cubeAE R (l.map StageAE.law) f+
      (2:ℝ)^(l.length-1)*(l.map StageAE.fee).sum := by
  rw [← budget_eqAE]
  cases l with
  | nil => contradiction
  | cons p l =>
    apply consAE hr p l hf
    intro u
    simpa only [liftsAE,List.length_map,List.map_map,Function.comp_def,StageAE.lift]
      using signedAE hr (liftsAE u l) (hf.pair u)

end Mid
end Cost
end
end AuxNiceness.C3

/- GridAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable {G : Type} [AddCommGroup G] [Fintype G]

def diffAE (d : G) (f : G → ℂ) (x : G) := f x*cj (f (x+d))
def meanAE (f : G → ℂ) := (∑ x, f x)/(Fintype.card G : ℂ)
def powerAE : ℕ → (G → ℂ) → ℝ
  | 0, f => (meanAE f).re
  | n+1, f => (∑ d : G, powerAE n (diffAE d f))/(Fintype.card G : ℝ)

theorem sum_diffAE (f : G → ℂ) :
    (∑ d : G, ∑ x, diffAE d f x) = (∑ x, f x)*cj (∑ x, f x) := by
  rw [sum_comm,sum_mul]
  apply sum_congr rfl
  intro x _
  unfold diffAE
  rw [← mul_sum,← map_sum]
  congr 2
  exact Fintype.sum_equiv (Equiv.addLeft x) _ f (fun _ => rfl)

theorem firstAE (f : G → ℂ) : powerAE 1 f = ‖meanAE f‖^2 := by
  have a : (∑ d, meanAE (diffAE d f))/(Fintype.card G : ℂ) = meanAE f*cj (meanAE f) := by
    unfold meanAE
    simp only [div_eq_mul_inv,← sum_mul,sum_diffAE,map_mul,map_inv₀,map_natCast]
    ring
  have h := congrArg Complex.re a
  rw [Complex.mul_conj,Complex.ofReal_re,Complex.normSq_eq_norm_sq] at h
  simpa only [powerAE,Complex.div_natCast_re,Complex.re_sum] using h

theorem power_posAE (n : ℕ) (f : G → ℂ) : 0 ≤ powerAE (n+1) f := by
  induction n generalizing f with
  | zero => rw [firstAE];positivity
  | succ n ih =>
    rw [powerAE]
    exact div_nonneg (sum_nonneg fun _ _ => ih _) (by positivity)

theorem power_shiftAE (n : ℕ) (a : G) (f : G → ℂ) :
    powerAE n (fun x => f (x+a)) = powerAE n f := by
  induction n generalizing f with
  | zero =>
    simp only [powerAE,meanAE,Fintype.sum_equiv (Equiv.addRight a) (fun x => f (x+a)) f (fun _ => rfl)]
  | succ n ih =>
    rw [powerAE,powerAE]
    congr 1
    apply sum_congr rfl
    intro d _
    rw [← ih (diffAE d f)]
    congr 1;funext x;dsimp only [diffAE];rw [add_right_comm x d a]

end Mid
end Cost
end
end AuxNiceness.C3

/- MassAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]

structure LinkAE (G : Type) [AddCommGroup G] [Fintype G] where
  p : LawAE
  label : ℤ → G
  D : ℝ
  pos : 0 ≤ D
  mass : ∀ a : G, (∑ h ∈ p.support, if label h = a then p.μ h else 0) ≤ D/Fintype.card G

def LinkAE.delta (q : LinkAE G) (u : ShiftAE) := q.label u.2 - q.label u.1

theorem LinkAE.weight (q : LinkAE G) (f : G → ℝ) (hf : ∀ a, 0 ≤ f a) :
    (∑ h ∈ q.p.support, q.p.μ h*f (q.label h)) ≤ q.D/Fintype.card G*∑ a, f a := by
  rw [mul_sum]
  refine le_trans ?_ (sum_le_sum (s:=univ) (fun a _ => mul_le_mul_of_nonneg_right (q.mass a) (hf a)))
  simp only [sum_mul]
  rw [sum_comm (s:=univ)]
  simp [ite_mul]

theorem LinkAE.dominate (q : LinkAE G) (f : G → ℝ) (hf : ∀ a, 0 ≤ f a) :
    q.p.avg (fun u => f (q.delta u)) ≤ q.D/Fintype.card G*∑ a, f a := by
  let b := q.D/Fintype.card G*∑ a, f a
  have he : b = ∑ h ∈ q.p.support, q.p.μ h*b := by rw [← sum_mul,q.p.mass,one_mul]
  change _ ≤ b
  rw [he]
  apply sum_le_sum
  intro h hh
  have a := q.weight (fun x => f (x-q.label h)) (fun x => hf _)
  rw [Fintype.sum_equiv (Equiv.subRight (q.label h)) (fun x => f (x-q.label h)) f (fun _ => rfl)] at a
  simp only [LinkAE.delta,mul_assoc,← mul_sum]
  exact mul_le_mul_of_nonneg_left a (q.p.pos _ hh)

theorem LawAE.sum {ι : Type} (p : LawAE) (I : Finset ι) (w : ι → ℝ) (f : ι → ShiftAE → ℝ) :
    p.avg (fun u => ∑ i ∈ I, w i*f i u) = ∑ i ∈ I, w i*p.avg (f i) := by
  unfold LawAE.avg
  simp only [mul_sum]
  rw [sum_comm (s:=I)]
  apply sum_congr rfl
  intro h _
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro k _
  ring

end Mid
end Cost
end
end AuxNiceness.C3

/- NormAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]

def costAE (l : List (LinkAE G)) := (l.map LinkAE.D).prod
def corrAE : List (LinkAE G) → (G → ℂ) → ℝ
  | [], f => ‖meanAE f‖
  | q::l, f => q.p.avg (fun u => corrAE l (diffAE (q.delta u) f))

theorem cost_posAE (l : List (LinkAE G)) : 0 ≤ costAE l := by
  induction l with
  | nil => simp [costAE]
  | cons q l ih => exact mul_nonneg q.pos ih

theorem corr_sqAE (l : List (LinkAE G)) (f : G → ℂ) :
    corrAE l f ^ 2 ≤ costAE l * powerAE (l.length+1) f := by
  induction l generalizing f with
  | nil => simp [corrAE,costAE,firstAE]
  | cons q l ih =>
    rw [corrAE,List.length_cons,powerAE]
    refine (q.p.sq _).trans ?_
    let F := fun a => costAE l*powerAE (l.length+1) (diffAE a f)
    refine (q.p.mono (g:=fun u => F (q.delta u)) (fun i j _ _ => ih _)).trans ?_
    refine (q.dominate F (fun a => mul_nonneg (cost_posAE _) (power_posAE _ _))).trans ?_
    unfold F
    rw [← mul_sum]
    simp only [costAE,List.map_cons,List.prod_cons]
    exact le_of_eq (by ring)

theorem corr_boundAE (l : List (LinkAE G)) (f : G → ℂ) :
    corrAE l f ≤ √(costAE l)*√(powerAE (l.length+1) f) := by
  rw [← Real.sqrt_mul (cost_posAE _)]
  exact (le_abs_self _).trans (by rw [← Real.sqrt_sq_eq_abs];exact Real.sqrt_le_sqrt (corr_sqAE l f))

theorem average_powerAE (q : LinkAE G) (f : G → ℂ) (n : ℕ) :
    q.p.avg (fun u => √(powerAE (n+1) (diffAE (q.delta u) f))) ≤
    √q.D*√(powerAE (n+2) f) := by
  rw [← Real.sqrt_mul q.pos]
  refine (le_abs_self _).trans ?_
  rw [← Real.sqrt_sq_eq_abs]
  apply Real.sqrt_le_sqrt
  refine (q.p.sq _).trans ?_
  simp only [Real.sq_sqrt (power_posAE _ _)]
  refine (q.dominate (fun d => powerAE (n+1) (diffAE d f)) (fun d => power_posAE _ _)).trans ?_
  conv_rhs => rhs; rw [powerAE]
  exact le_of_eq (by ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- TargetAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]

variable {ι : Type}

def testAE (R : ℕ) (I : Finset ι) (w : ι → ℝ) (E : ℝ) :
    List (LinkAE G) → (ℤ → ℂ) → (ι → G → ℂ) → Prop
  | [], f, F => rawAE R f ≤ (∑ i ∈ I, w i*‖meanAE (F i)‖)+E
  | q::l, f, F => ∀ h ∈ q.p.support, ∀ k ∈ q.p.support,
      testAE R I w E l (pairAE (h,k) f) (fun i => diffAE (q.delta (h,k)) (F i))

theorem targetAE (I : Finset ι) (w : ι → ℝ) (E : ℝ)
    (l : List (LinkAE G)) (f : ℤ → ℂ) (F : ι → G → ℂ)
    (ht : testAE R I w E l f F) :
    cubeAE R (l.map LinkAE.p) f ≤ (∑ i ∈ I, w i*corrAE l (F i))+E := by
  induction l generalizing f F with
  | nil => exact ht
  | cons q l ih =>
    rw [List.map_cons,cubeAE]
    let a (i : ι) (u : ShiftAE) := corrAE l (diffAE (q.delta u) (F i))
    refine (q.p.mono (g:=fun u => (∑ i ∈ I, w i*a i u)+E)
      (fun h k hh hk => ih _ _ (ht h hh k hk))).trans ?_
    rw [q.p.add,q.p.const,q.p.sum]
    exact le_rfl

theorem discreteAE (hr : 0<R) (l : List (StageAE R)) (hl : l ≠ [])
    {f : ℤ → ℂ} (hf : unitAE f) (links : List (LinkAE G))
    (matchLaw : l.map StageAE.law = links.map LinkAE.p)
    (I : Finset ι) (w : ι → ℝ) (hw : ∀ i ∈ I, 0 ≤ w i)
    (F : ι → G → ℂ) (E : ℝ) (ht : testAE R I w E links f F) :
    magAE R (fullAE f l)^(2^l.length) ≤
      √(costAE links)*(∑ i ∈ I, w i*√(powerAE (l.length+1) (F i)))+E+
      (2:ℝ)^(l.length-1)*(l.map StageAE.fee).sum := by
  refine (iterationAE hr l hl hf).trans (add_le_add ?_ le_rfl)
  rw [matchLaw]
  refine (targetAE I w E links f F ht).trans (add_le_add ?_ le_rfl)
  have he : l.length = links.length := by simpa using congrArg List.length matchLaw
  rw [he,mul_sum]
  apply sum_le_sum
  intro i hi
  rw [mul_left_comm]
  exact mul_le_mul_of_nonneg_left (corr_boundAE _ _) (hw _ hi)

end Mid
end Cost
end
end AuxNiceness.C3

/- GapAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]

def boundedAE (f : G → ℂ) := ∀ x, ‖f x‖ ≤ 1

omit [Fintype G] in
theorem boundedAE.diff {f : G → ℂ} (hf : boundedAE f) (d : G) :
    boundedAE (diffAE d f) := by
  intro x
  simp only [diffAE,norm_mul,RCLike.norm_conj]
  exact (mul_le_of_le_one_left (norm_nonneg _) (hf _)).trans (hf _)

def gapAE (f g : G → ℂ) := ∑ x, ‖f x-g x‖

omit [AddCommGroup G] in
theorem gap_triangleAE (f g h : G → ℂ) :
    gapAE f h ≤ gapAE f g+gapAE g h := by
  unfold gapAE;rw [← sum_add_distrib]
  exact sum_le_sum fun x _ => norm_sub_le_norm_sub_add_norm_sub _ _ _

theorem gap_shiftAE (f g : G → ℂ) (d : G) :
    gapAE (fun x => f (x+d)) (fun x => g (x+d)) = gapAE f g :=
  Fintype.sum_equiv (Equiv.addRight d) _ _ (fun _ => rfl)

omit [AddCommGroup G] in
theorem gap_pairAE {f g a b : G → ℂ} (hf : boundedAE f) (hb : boundedAE b) :
    gapAE (fun x => f x*cj (a x)) (fun x => g x*cj (b x)) ≤ gapAE f g+gapAE a b := by
  unfold gapAE;rw [← sum_add_distrib]
  apply sum_le_sum
  intro x _
  rw [show f x*cj (a x)-g x*cj (b x) =
    (f x-g x)*cj (b x)+f x*cj (a x-b x) by rw [map_sub];ring]
  refine (norm_add_le _ _).trans ?_
  simp only [norm_mul,RCLike.norm_conj]
  exact add_le_add (mul_le_of_le_one_right (norm_nonneg _) (hb _))
    (mul_le_of_le_one_left (norm_nonneg _) (hf _))

def offsetAE (f : G → ℂ) (a b : G) := gapAE (fun x => f (x+a)) (fun x => f (x+b))

theorem offset_diffAE {f : G → ℂ} (hf : boundedAE f) (a b d : G) :
    offsetAE (diffAE d f) a b ≤ 2*offsetAE f a b := by
  have h := gap_pairAE (f:=fun x => f (x+a)) (g:=fun x => f (x+b))
    (a:=fun x => f (x+d+a)) (b:=fun x => f (x+d+b))
    (fun x => hf _) (fun x => hf _)
  rw [gap_shiftAE (fun x => f (x+a)) (fun x => f (x+b)) d] at h
  unfold offsetAE diffAE
  rw [two_mul]
  simpa only [add_right_comm _ d a,add_right_comm _ d b] using h

theorem gap_diffAE {f g : G → ℂ} (hf : boundedAE f) (hg : boundedAE g) (a b : G) :
    gapAE (diffAE a f) (diffAE b g) ≤ 2*gapAE f g + offsetAE g a b := by
  refine (gap_pairAE (f:=f) (g:=g) (a:=fun x => f (x+a)) (b:=fun x => g (x+b))
    hf (fun x => hg _)).trans ?_
  have h := gap_triangleAE (fun x => f (x+a)) (fun x => g (x+a)) (fun x => g (x+b))
  rw [gap_shiftAE] at h
  unfold offsetAE;linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- SliceAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]
variable {V : Type} [AddCommGroup V] [Fintype V]

def sliceAE (j : G →+ V) (f : V → ℂ) (x : V) (a : G) := f (x+j a)

omit [Fintype G] [Fintype V] in
theorem slice_diffAE (j : G →+ V) (f : V → ℂ) (d : G) :
    sliceAE j (diffAE (j d) f) = fun x => diffAE d (sliceAE j f x) := by
  funext x a
  simp only [sliceAE,diffAE,map_add,add_assoc]

theorem slice_meanAE (j : G →+ V) (f : V → ℂ) :
    meanAE (fun x => meanAE (sliceAE j f x)) = meanAE f := by
  have h (a : G) : ∑ x, sliceAE j f x a = ∑ x, f x :=
    Fintype.sum_equiv (Equiv.addRight (j a)) _ _ (fun _ => rfl)
  unfold meanAE
  simp only [div_eq_mul_inv,← sum_mul]
  rw [sum_comm]
  simp only [h,sum_const,card_univ,nsmul_eq_mul]
  have hp : (Fintype.card G : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  field_simp

theorem mean_capAE {f : G → ℂ} (hf : boundedAE f) : ‖meanAE f‖ ≤ 1 := by
  rw [meanAE,norm_div,Complex.norm_natCast]
  apply (div_le_iff₀ (by positivity : (0:ℝ)<Fintype.card G)).mpr
  simpa only [Finset.card_univ,one_mul,mul_one] using sum_cap univ f (fun x _ => hf x)

theorem mean_gapAE (f g : V → ℂ) :
    ‖meanAE f‖ ≤ ‖meanAE g‖+gapAE f g/Fintype.card V := by
  have a := norm_sub_norm_le (meanAE f) (meanAE g)
  apply sub_le_iff_le_add'.mp
  refine a.trans ?_
  rw [meanAE,meanAE,← sub_div,← sum_sub_distrib,norm_div,Complex.norm_natCast]
  exact div_le_div_of_nonneg_right (norm_sum_le _ _) (by positivity)

theorem slicesAE (j : G →+ V) (f : V → ℂ) :
    ‖meanAE f‖ ≤ ∑ x, (1/(Fintype.card V : ℝ))*‖meanAE (sliceAE j f x)‖ := by
  rw [← slice_meanAE j f,← mul_sum,one_div,inv_mul_eq_div]
  unfold meanAE
  rw [norm_div,Complex.norm_natCast]
  exact div_le_div_of_nonneg_right (norm_sum_le _ _) (by positivity)

end Mid
end Cost
end
end AuxNiceness.C3

/- SampleAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]
variable {V : Type} [AddCommGroup V] [Fintype V]
variable {U : Type} [AddCommGroup U] [Fintype U]

def sampleAE (R : ℕ) (a : ShiftAE → V) (b : ShiftAE → U) (C : ℝ) :
    List (LinkAE G) → (ℤ → ℂ) → (V → ℂ) → (U → ℂ) → Prop
  | [], f, A, B => rawAE R f ≤ (meanAE A * meanAE B).re + C
  | q::l, f, A, B => ∀ h ∈ q.p.support, ∀ k ∈ q.p.support,
      sampleAE R a b C l (pairAE (h,k) f) (diffAE (a (h,k)) A) (diffAE (b (h,k)) B)

def alignedAE (j : G →+ V) (a : ShiftAE → V) (l : List (LinkAE G)) (A : V → ℂ) (e : ℝ) :=
  ∀ q ∈ l, ∀ h ∈ q.p.support, ∀ k ∈ q.p.support,
    offsetAE A (a (h,k)) (j (q.delta (h,k)))/Fintype.card V ≤ e

theorem sample_testAE (j : G →+ V) (a : ShiftAE → V) (b : ShiftAE → U) (C : ℝ)
    (l : List (LinkAE G)) (f : ℤ → ℂ) {A T : V → ℂ} {B : U → ℂ}
    (ha : boundedAE A) (ht : boundedAE T) (hb : boundedAE B)
    (hs : sampleAE R a b C l f A B) {e E : ℝ} (he : 0 ≤ e)
    (hal : alignedAE j a l T e)
    (hc : C+2^l.length*(gapAE A T/Fintype.card V+l.length*e) ≤ E) :
    testAE R univ (fun _ => 1/(Fintype.card V:ℝ)) E l f (sliceAE j T) := by
  induction l generalizing f A B T e with
  | nil =>
    rw [testAE]
    rw [sampleAE] at hs
    simp only [List.length_nil,pow_zero,Nat.cast_zero,zero_mul,add_zero,one_mul] at hc
    have z := Complex.re_le_norm (meanAE A * meanAE B)
    rw [norm_mul] at z
    have y := z.trans (mul_le_of_le_one_right (norm_nonneg _) (mean_capAE hb))
    linarith [mean_gapAE A T,slicesAE j T]
  | cons q l ih =>
    rw [testAE]
    intro h hh k hk
    let u : ShiftAE := (h,k)
    let d := j (q.delta u)
    rw [← slice_diffAE]
    apply ih _ (ha.diff (a u)) (ht.diff d) (hb.diff (b u)) (hs h hh k hk) (e:=2*e)
      (by positivity)
    · intro r hr x hx y hy
      have h1 := div_le_div_of_nonneg_right
        (offset_diffAE ht (a (x,y)) (j (r.delta (x,y))) d)
        (by positivity : (0:ℝ) ≤ Fintype.card V)
      rw [mul_div_assoc] at h1
      exact h1.trans (mul_le_mul_of_nonneg_left
        (hal r (List.mem_cons_of_mem q hr) x hx y hy) (by norm_num))
    · have z := div_le_div_of_nonneg_right (gap_diffAE ha ht (a u) d)
        (by positivity : (0:ℝ) ≤ Fintype.card V)
      rw [add_div,mul_div_assoc] at z
      have a1 : offsetAE T (a u) d / Fintype.card V ≤ e :=
        hal q (by simp) h hh k hk
      simp only [List.length_cons,pow_succ,Nat.cast_add,Nat.cast_one] at hc
      refine le_trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left
        (add_le_add (z.trans (add_le_add le_rfl a1)) le_rfl) (by positivity))) ?_
      linarith [mul_nonneg (by positivity : (0:ℝ) ≤ 2^l.length) he]

end Mid
end Cost
end
end AuxNiceness.C3

/- CycleAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]

structure CycleAE (G : Type) [AddCommGroup G] [Fintype G] where
  d : G
  pos : G → ℕ
  lt : ∀ x, pos x < Fintype.card G
  back : ∀ x, pos x • d = x
  idx : ∀ i : ℕ, i < Fintype.card G → pos (i • d) = i

def varAE (d : G) (f : G → ℂ) := offsetAE f d 0

theorem var_expandAE (d : G) (f : G → ℂ) : varAE d f = ∑ x, ‖f (x+d)-f x‖ := by
  simp only [varAE,offsetAE,gapAE,add_zero]

def CycleAE.I (_c : CycleAE G) := insert (Fintype.card G) (range (Fintype.card G))
def CycleAE.coeff (c : CycleAE G) (f : G → ℂ) (i : ℕ) :=
  if i = Fintype.card G then f 0 else f ((i+1) • c.d)-f (i • c.d)
def CycleAE.tail (c : CycleAE G) (i : ℕ) (x : G) : ℂ :=
  if i = Fintype.card G ∨ i < c.pos x then 1 else 0

theorem CycleAE.expand (c : CycleAE G) (f : G → ℂ) (x : G) :
    (∑ i ∈ c.I, c.coeff f i * c.tail i x) = f x := by
  rw [CycleAE.I,sum_insert (by simp)]
  have h : (∑ i ∈ range (Fintype.card G), c.coeff f i * c.tail i x) =
      ∑ i ∈ range (c.pos x), (f ((i+1) • c.d)-f (i • c.d)) := by
    rw [← sum_subset (range_mono (c.lt x).le) (f:=fun i => c.coeff f i*c.tail i x)
      (by intro i hi hn; simp [tail,(mem_range.mp hi).ne,show ¬i < c.pos x by simpa using hn])]
    apply sum_congr rfl
    intro i hi
    simp [coeff,tail,mem_range.mp hi,((mem_range.mp hi).trans (c.lt x)).ne]
  rw [h,sum_range_sub (fun i => f (i • c.d))]
  simp [coeff,tail,c.back]

theorem CycleAE.sum (c : CycleAE G) (f : G → ℝ) :
    (∑ i ∈ range (Fintype.card G), f (i • c.d)) = ∑ x, f x := by
  exact sum_bij' (fun i _ => i • c.d) (fun x _ => c.pos x) (fun _ _ => mem_univ _)
    (fun x _ => mem_range.mpr (c.lt x))
    (fun i hi => c.idx i (mem_range.mp hi)) (fun x _ => c.back x) (fun _ _ => rfl)

theorem CycleAE.mass (c : CycleAE G) {f : G → ℂ} (hf : boundedAE f) :
    (∑ i ∈ c.I, ‖c.coeff f i‖) ≤ 1+varAE c.d f := by
  rw [CycleAE.I,sum_insert (by simp),var_expandAE,← c.sum]
  apply add_le_add
  · simpa [coeff] using hf 0
  apply sum_le_sum
  intro i hi
  simp [coeff,(mem_range.mp hi).ne,add_smul]

end Mid
end Cost
end
end AuxNiceness.C3

/- RectAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]
variable {V : Type} [AddCommGroup V] [Fintype V]
variable {U : Type} [AddCommGroup U] [Fintype U]

def errAE (R : ℕ) (x : ℤ → V) (y : ℤ → U) (A : V → ℂ) (B : U → ℂ) :=
  (∑ z ∈ range R, A (x z)*B (y z))/(R:ℂ)-meanAE A*meanAE B

omit [AddCommGroup V] [AddCommGroup U] in
theorem flipAE (R : ℕ) (x : ℤ → V) (y : ℤ → U) (A : V → ℂ) (B : U → ℂ) :
    errAE R x y A B = errAE R y x B A := by
  unfold errAE;rw [mul_comm (meanAE A)]
  congr 2
  apply sum_congr rfl
  intro z _;rw [mul_comm]

omit [AddCommGroup U] in
theorem err_expandAE (R : ℕ) (x : ℤ → V) (y : ℤ → U) (A : V → ℂ) (B : U → ℂ)
    (c : CycleAE V) :
    errAE R x y A B = ∑ i ∈ c.I, c.coeff A i * errAE R x y (c.tail i) B := by
  simp only [errAE,meanAE,mul_sub,sum_sub_distrib,div_eq_mul_inv]
  congr 1
  · simp only [← mul_assoc,← sum_mul,mul_sum]
    rw [sum_comm (s:=c.I)]
    simp only [← sum_mul,c.expand]
  · simp only [← mul_assoc,← sum_mul]
    rw [show (∑ i ∈ c.I, c.coeff A i * ∑ x, c.tail i x) = ∑ x, A x by
      simp only [mul_sum];rw [sum_comm];simp only [c.expand]]

omit [AddCommGroup U] in
theorem err_oneAE (R : ℕ) (x : ℤ → V) (y : ℤ → U) {A : V → ℂ} (B : U → ℂ)
    (c : CycleAE V) (ha : boundedAE A) {E : ℝ} (he : 0 ≤ E)
    (h : ∀ i ∈ c.I, ‖errAE R x y (c.tail i) B‖ ≤ E) :
    ‖errAE R x y A B‖ ≤ (1+varAE c.d A)*E := by
  rw [err_expandAE R x y A B c]
  refine (norm_sum_le _ _).trans (le_trans ?_ (mul_le_mul_of_nonneg_right (c.mass ha) he))
  rw [sum_mul]
  apply sum_le_sum;intro i hi
  rw [norm_mul];exact mul_le_mul_of_nonneg_left (h _ hi) (norm_nonneg _)

theorem rectAE (R : ℕ) (x : ℤ → V) (y : ℤ → U) {A : V → ℂ} {B : U → ℂ}
    (c : CycleAE V) (d : CycleAE U) (ha : boundedAE A) (hb : boundedAE B)
    {E : ℝ} (he : 0 ≤ E)
    (h : ∀ i ∈ c.I, ∀ k ∈ d.I, ‖errAE R x y (c.tail i) (d.tail k)‖ ≤ E) :
    rawAE R (fun z => A (x z)*B (y z)) ≤ (meanAE A*meanAE B).re+
      (1+varAE c.d A)*((1+varAE d.d B)*E) := by
  have v : 0 ≤ varAE d.d B := by rw [var_expandAE];positivity
  have u := err_oneAE R x y B c ha (E:=(1+varAE d.d B)*E) (by positivity)
    (fun i hi => by
      rw [flipAE]
      exact err_oneAE R y x _ d hb he (fun k hk => by rw [flipAE];exact h i hi k hk))
  have a := (Complex.re_le_norm _).trans u
  rw [errAE,Complex.sub_re,Complex.div_natCast_re] at a
  exact sub_le_iff_le_add'.mp a

end Mid
end Cost
end
end AuxNiceness.C3

/- OrbitAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]
variable {V : Type} [AddCommGroup V] [Fintype V]
variable {U : Type} [AddCommGroup U] [Fintype U]

theorem var_shiftAE (d t : G) (f : G → ℂ) :
    varAE d (fun x => f (x+t)) = varAE d f := by
  rw [var_expandAE,var_expandAE]
  apply Fintype.sum_equiv (Equiv.addRight t)
  intro x
  simp only [Equiv.coe_addRight,add_right_comm x d t]

theorem mean_shiftAE (t : G) (f : G → ℂ) :
    meanAE (fun x => f (x+t)) = meanAE f := by
  unfold meanAE
  rw [Fintype.sum_equiv (Equiv.addRight t) (fun x => f (x+t)) f (fun _ => rfl)]

def incAE (x : ℤ →+ V) (u : ShiftAE) := x u.2-x u.1
def orbitAE (x : ℤ →+ V) (y : ℤ →+ U) (A : V → ℂ) (B : U → ℂ) (s : V) (t : U) (z : ℤ) :=
  A (x z+s)*B (y z+t)

omit [Fintype V] [Fintype U] in
theorem orbit_pairAE (x : ℤ →+ V) (y : ℤ →+ U) (A : V → ℂ) (B : U → ℂ)
    (s : V) (t : U) (u : ShiftAE) :
    pairAE u (orbitAE x y A B s t) =
      orbitAE x y (diffAE (incAE x u) A) (diffAE (incAE y u) B) (x u.1+s) (y u.1+t) := by
  funext z
  simp only [pairAE,orbitAE,diffAE,incAE,map_mul,map_add,add_assoc]
  rw [show x u.1+(s+(x u.2-x u.1)) = x u.2+s by abel,
      show y u.1+(t+(y u.2-y u.1)) = y u.2+t by abel]
  ring

def discAE (R : ℕ) (x : ℤ →+ V) (y : ℤ →+ U) (c : CycleAE V) (d : CycleAE U) (E : ℝ) :=
  ∀ i ∈ c.I, ∀ k ∈ d.I, ‖errAE R x y (c.tail i) (d.tail k)‖ ≤ E

def lossAE (n : ℕ) (a b E : ℝ) := (1+2^n*a)*((1+2^n*b)*E)

theorem orbit_sampleAE (x : ℤ →+ V) (y : ℤ →+ U) (c : CycleAE V) (d : CycleAE U)
    {E : ℝ} (he : 0 ≤ E) (hd : discAE R x y c d E)
    (l : List (LinkAE G)) {A : V → ℂ} {B : U → ℂ} (ha : boundedAE A) (hb : boundedAE B)
    (s : V) (t : U) {C : ℝ} (hc : lossAE l.length (varAE c.d A) (varAE d.d B) E ≤ C) :
    sampleAE R (incAE x) (incAE y) C l (orbitAE x y A B s t) A B := by
  induction l generalizing A B s t with
  | nil =>
    have z := rectAE R x y (A:=fun v => A (v+s)) (B:=fun u => B (u+t)) c d
      (fun _ => ha _) (fun _ => hb _) he hd
    rw [mean_shiftAE,mean_shiftAE,var_shiftAE,var_shiftAE] at z
    simp only [lossAE,List.length_nil,pow_zero,one_mul] at hc
    exact z.trans (add_le_add le_rfl hc)
  | cons q l ih =>
    rw [sampleAE]
    intro h hh k hk
    rw [orbit_pairAE]
    apply ih (ha.diff _) (hb.diff _)
    refine le_trans ?_ hc
    simp only [lossAE,List.length_cons,pow_succ,mul_assoc]
    have h1 := offset_diffAE ha c.d 0 (incAE x (h,k))
    have h2 := offset_diffAE hb d.d 0 (incAE y (h,k))
    have hz (d : U) (f : U → ℂ) : 0 ≤ varAE d f := by rw [var_expandAE];positivity
    have hw (d : V) (f : V → ℂ) : 0 ≤ varAE d f := by rw [var_expandAE];positivity
    apply mul_le_mul (add_le_add le_rfl (mul_le_mul_of_nonneg_left h1 (by positivity)))
    · apply mul_le_mul_of_nonneg_right _ he
      exact add_le_add le_rfl (mul_le_mul_of_nonneg_left h2 (by positivity))
    · exact mul_nonneg (add_nonneg zero_le_one (mul_nonneg (by positivity) (hz _ _))) he
    · exact add_nonneg zero_le_one (mul_nonneg (by positivity) (mul_nonneg (by positivity) (hw _ _)))

end Mid
end Cost
end
end AuxNiceness.C3

/- AlignAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]
variable {V : Type} [AddCommGroup V] [Fintype V]

def nearAE (d a b : V) (M : ℕ) := ∃ n : ℕ, n ≤ M ∧ (a = b+n • d ∨ b = a+n • d)

theorem offset_shiftAE (f : V → ℂ) (a b t : V) :
    offsetAE f (a+t) (b+t) = offsetAE f a b := by
  unfold offsetAE
  rw [← gap_shiftAE (fun x => f (x+a)) (fun x => f (x+b)) t]
  simp only [← add_assoc,add_right_comm _ t a,add_right_comm _ t b]

theorem offset_symmAE (f : V → ℂ) (a b : V) : offsetAE f a b = offsetAE f b a := by
  unfold offsetAE gapAE
  exact sum_congr rfl (fun x _ => norm_sub_rev _ _)

theorem offset_walkAE (f : V → ℂ) (a d : V) (n : ℕ) :
    offsetAE f (a+n • d) a ≤ n*varAE d f := by
  induction n with
  | zero => simp [offsetAE,gapAE]
  | succ n ih =>
    rw [succ_nsmul,← add_assoc,add_comm (a+n • d) d,Nat.cast_succ,add_mul,one_mul,add_comm (_*_)]
    have h := offset_shiftAE f d 0 (a+n • d)
    rw [zero_add] at h
    refine le_trans (gap_triangleAE _ (fun x => f (x+(a+n • d))) _) (add_le_add (le_of_eq h) ih)

theorem near_boundAE (f : V → ℂ) {a b d : V} (h : nearAE d a b M) :
    offsetAE f a b ≤ M*varAE d f := by
  obtain ⟨n,hn,u⟩ := h
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hn)
    (by rw [var_expandAE];positivity))
  rcases u with rfl|rfl
  · exact offset_walkAE _ _ _ _
  · rw [offset_symmAE];exact offset_walkAE _ _ _ _

theorem alignAE (j : G →+ V) (x : ℤ →+ V) (d : V) (l : List (LinkAE G)) (f : V → ℂ)
    (h : ∀ q ∈ l, ∀ i ∈ q.p.support, nearAE d (x i) (j (q.label i)) M) :
    alignedAE j (incAE x) l f (2*(M*varAE d f)/Fintype.card V) := by
  intro q hq i hi k hk
  apply div_le_div_of_nonneg_right _ (by positivity)
  rw [incAE,LinkAE.delta,map_sub,two_mul]
  let a := j (q.label k)
  let b := j (q.label i)
  have u : offsetAE f (x k-x i) (a-x i) ≤ M*varAE d f := by
    rw [sub_eq_add_neg,sub_eq_add_neg,offset_shiftAE];exact near_boundAE f (h q hq k hk)
  have v : offsetAE f (a-x i) (a-b) ≤ M*varAE d f := by
    rw [← offset_shiftAE f _ _ (x i+b-a),show a-x i+(x i+b-a) = b by abel,
      show a-b+(x i+b-a) = x i by abel,offset_symmAE]
    exact near_boundAE f (h q hq i hi)
  exact (gap_triangleAE _ (fun z => f (z+(a-x i))) _).trans (add_le_add u v)

end Mid
end Cost
end
end AuxNiceness.C3

/- FinalAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]
variable {V : Type} [AddCommGroup V] [Fintype V]
variable {U : Type} [AddCommGroup U] [Fintype U]

def cyclicAE (N : ℕ) [NeZero N] : CycleAE (ZMod N) where
  d := 1
  pos := ZMod.val
  lt := by intro x;rw [ZMod.card];exact x.val_lt
  back := by intro x;simp
  idx := by
    intro i hi
    rw [ZMod.card] at hi
    simp [ZMod.val_natCast,Nat.mod_eq_of_lt hi]

theorem section13AE (hr : 0<R) (l : List (StageAE R)) (hl : l ≠ [])
    (links : List (LinkAE G)) (matchLaw : l.map StageAE.law = links.map LinkAE.p)
    (j : G →+ V) (x : ℤ →+ V) (y : ℤ →+ U) (c : CycleAE V) (d : CycleAE U)
    {E : ℝ} (he : 0 ≤ E) (hd : discAE R x y c d E)
    {A : V → ℂ} {B : U → ℂ} (ha : boundedAE A) (hb : boundedAE B)
    (h : ∀ q ∈ links, ∀ i ∈ q.p.support, nearAE c.d (x i) (j (q.label i)) M)
    (s : V) (t : U) :
    magAE R (fullAE (orbitAE x y A B s t) l)^(2^l.length) ≤
      √(costAE links)*(∑ v : V, (1/(Fintype.card V:ℝ))*√(powerAE (l.length+1) (sliceAE j A v)))+
      (lossAE l.length (varAE c.d A) (varAE d.d B) E+
        2^l.length*(l.length*(2*(M*varAE c.d A)/Fintype.card V)))+
      (2:ℝ)^(l.length-1)*(l.map StageAE.fee).sum := by
  have hf : unitAE (orbitAE x y A B s t) := by
    intro z
    rw [orbitAE,norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) (ha _)).trans (hb _)
  apply discreteAE hr l hl hf links matchLaw univ _ (fun _ _ => by positivity) (sliceAE j A)
  have hs := orbit_sampleAE x y c d he hd links ha hb s t le_rfl
  have hv : 0 ≤ varAE c.d A := by rw [var_expandAE];positivity
  have u : l.length = links.length := by simpa using congrArg List.length matchLaw
  exact sample_testAE j _ _ _ links _ ha ha hb hs (hal:=alignAE j x c.d links A h)
    (by positivity) (by simp [gapAE,u])

end Mid
end Cost
end
end AuxNiceness.C3

/- WordAE -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem var_mulAE {G : Type} [AddCommGroup G] [Fintype G] {f g : G → ℂ}
    (hf : boundedAE f) (hg : boundedAE g) (d : G) :
    varAE d (fun x => f x*cj (g x)) ≤ varAE d f+varAE d g :=
  gap_pairAE (f:=fun x => f (x+d)) (a:=fun x => g (x+d))
    (g:=fun x => f (x+0)) (b:=fun x => g (x+0)) (fun _ => hf _) (fun _ => hg _)

theorem var_wordAE [NeZero N] (f : ZMod N → ℂ) (hf : boundedAE f)
    (tick : ℕ → ℤ) (hm : Monotone tick) (he : tick N = tick 0+K)
    (h : ∀ i < N, tick (i+1) = tick i → f ((i:ZMod N)+1) = f i) :
    varAE 1 f ≤ 2*K := by
  rw [var_expandAE,← (cyclicAE N).sum,ZMod.card]
  have a (i : ℕ) (hi : i ∈ range N) :
      ‖f (i • (cyclicAE N).d+1)-f (i • (cyclicAE N).d)‖ ≤
        2*((tick (i+1):ℝ)-tick i) := by
    simp only [cyclicAE,nsmul_eq_mul,mul_one]
    by_cases z : tick (i+1) = tick i
    · rw [h i (mem_range.mp hi) z,z];simp
    have u : tick i + 1 ≤ tick (i+1) := by exact Int.add_one_le_of_lt (lt_of_le_of_ne (hm (Nat.le_succ i)) (Ne.symm z))
    have v : (tick i:ℝ)+1 ≤ tick (i+1) := by exact_mod_cast u
    refine (norm_sub_le _ _).trans ((add_le_add (hf _) (hf _)).trans ?_)
    linarith
  refine (sum_le_sum a).trans ?_
  rw [← mul_sum,sum_range_sub (fun i => (tick i:ℝ)),he]
  push_cast;linarith

def tickAE (N K : ℕ) (r : ℝ) (i : ℕ) := ⌊(i:ℝ)*K/N+r⌋

theorem tick_varAE [NeZero N] (K : ℕ) (r : ℝ) (f : ZMod N → ℂ) (hf : boundedAE f)
    (word : ℤ → ℂ) (hw : ∀ a : ℤ, word (a+K) = word a)
    (h : ∀ x : ZMod N, f x = word (tickAE N K r x.val)) :
    varAE 1 f ≤ 2*K := by
  have e : tickAE N K r N = tickAE N K r 0 + K := by
    have hn : (N:ℝ) ≠ 0 := by exact_mod_cast (NeZero.ne N)
    unfold tickAE
    rw [show (N:ℝ)*K/N+r = r+(K:ℤ) by push_cast;field_simp;ring,Int.floor_add_intCast]
    simp
  have a (i : ℕ) (hi : i ≤ N) : f i = word (tickAE N K r i) := by
    rcases hi.eq_or_lt with rfl|u
    · rw [e,hw];simp [h]
    · rw [h,ZMod.val_natCast,Nat.mod_eq_of_lt u]
  apply var_wordAE f hf (tickAE N K r) _ e
  · intro i hi he
    rw [← Nat.cast_succ,a _ hi,a _ hi.le,he]
  · intro i j hij
    unfold tickAE
    exact Int.floor_mono (add_le_add (div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hij) (by positivity)) (by positivity)) le_rfl)

end Mid
end Cost
end
end AuxNiceness.C3








































































