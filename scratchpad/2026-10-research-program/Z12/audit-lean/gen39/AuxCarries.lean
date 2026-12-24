import AuxInclusion

/- StepY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
variable {ι : Type} [DecidableEq ι] [Fintype ι]

abbrev Draw (ι : Type) (n : ℕ) := Fin n × (ι → Fin n)
abbrev State (ι : Type) := Finset ι → ℕ
abbrev Weight (ι : Type) := Finset ι → ℕ → ℂ

def join (ι : Type) (m b : ℕ) :
    (Draw ι b × Draw ι m) ≃ Draw ι (m*b) where
  toFun w := (finProdFinEquiv (w.2.1,w.1.1),fun j => finProdFinEquiv (w.2.2 j,w.1.2 j))
  invFun w := (((finProdFinEquiv.symm w.1).2,fun j => (finProdFinEquiv.symm (w.2 j)).2),
               ((finProdFinEquiv.symm w.1).1,fun j => (finProdFinEquiv.symm (w.2 j)).1))
  left_inv := by rintro ⟨⟨x,u⟩,⟨y,v⟩⟩;simp
  right_inv := by
    rintro ⟨x,u⟩
    exact Prod.ext (finProdFinEquiv.apply_symm_apply x) (funext fun j => finProdFinEquiv.apply_symm_apply (u j))

def value {n : ℕ} (w : Draw ι n) (c : State ι) (A : Finset ι) :=
  (w.1:ℕ)+(∑ i ∈ A, (w.2 i:ℕ))+c A
def next {b : ℕ} (w : Draw ι b) (c : State ι) : State ι := fun A => value w c A / b

def legal (c : State ι) := ∀ A, c A ≤ A.card

omit [DecidableEq ι] [Fintype ι] in
theorem next_legal {b : ℕ} (hb : 0 < b) (w : Draw ι b) {c : State ι} (hc : legal c) :
    legal (next w c) := by
  intro A
  apply Nat.le_of_lt_succ
  apply (Nat.div_lt_iff_lt_mul hb).mpr
  have ht : ∑ i ∈ A, (w.2 i:ℕ) ≤ A.card*(b-1) := by
    simpa using sum_le_card_nsmul A (fun i => (w.2 i:ℕ)) (b-1)
      (fun i _ => Nat.le_sub_one_of_lt (w.2 i).isLt)
  have h : A.card*(b-1+1)=A.card*b := by rw [Nat.sub_add_cancel (by omega)]
  rw [Nat.mul_add] at h
  unfold value
  rw [Nat.succ_mul]
  rw [Nat.mul_one] at h
  have := w.1.isLt
  have := hc A
  omega

omit [DecidableEq ι] [Fintype ι] in
theorem join_value {m b : ℕ} (x : Draw ι b) (y : Draw ι m) (c : State ι) (A : Finset ι) :
    value (join ι m b (x,y)) c A = value x c A + b*value y 0 A := by
  simp only [value,join,Equiv.coe_fn_mk,finProdFinEquiv_apply_val,sum_add_distrib,
    ← mul_sum,Pi.zero_apply]
  ring

def one {b : ℕ} (f : Weight ι) (c : State ι) (x : Draw ι b) :=
  ∏ A : Finset ι, f A (value x c A % b)

def word {n : ℕ} (b m : ℕ) (f : ℕ → Weight ι) (c : State ι) (w : Draw ι n) :=
  ∏ j ∈ range m, ∏ A : Finset ι, f j A (dig b (value w c A) j)

omit [DecidableEq ι] in
theorem join_word {m b : ℕ} (hb : 0 < b) (x : Draw ι b) (y : Draw ι (b^m))
    (c : State ι) (f : ℕ → Weight ι) :
    word b (m+1) f c (join ι (b^m) b (x,y)) =
      one (f 0) c x * word b m (fun j => f (j+1)) (next x c) y := by
  unfold word one
  rw [prod_range_succ',mul_comm]
  congr 1
  · apply prod_congr rfl
    intro A _
    simp [dig,join_value]
  apply prod_congr rfl
  intro j _
  apply prod_congr rfl
  intro A _
  unfold dig
  rw [join_value,pow_succ',← Nat.div_div_eq_div_mul,Nat.add_mul_div_left _ _ hb]
  simp only [value,next,Pi.zero_apply,zero_add,add_comm]

end Carry
end Cost
end
end AuxNiceness.C3

/- RowY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
variable {ι : Type} [DecidableEq ι] [Fintype ι]

def states (b : ℕ) (c : State ι) :=
  (univ : Finset (Draw ι b)).image fun x => next x c

def entry (b : ℕ) (f : Weight ι) (c d : State ι) :=
  ∑ x : Draw ι b with next x c = d, one f c x

def rowCost (b : ℕ) (f : Weight ι) (c : State ι) :=
  ∑ d ∈ states b c, ‖entry b f c d‖

def total (b m : ℕ) (f : ℕ → Weight ι) (c : State ι) :=
  ∑ w : Draw ι (b^m), word b m f c w

theorem step {m b : ℕ} (hb : 0 < b) (f : ℕ → Weight ι) (c : State ι) :
    total b (m+1) f c =
      ∑ d ∈ states b c, entry b (f 0) c d * total b m (fun j => f (j+1)) d := by
  unfold total
  rw [pow_succ,← Equiv.sum_comp (join ι (b^m) b),Fintype.sum_prod_type]
  simp only [join_word hb,← mul_sum]
  rw [← sum_fiberwise_of_maps_to (s:=(univ : Finset (Draw ι b))) (g:=fun x => next x c)
    (t:=states b c) (fun x hx => mem_image_of_mem _ hx)]
  apply sum_congr rfl
  intro d _
  unfold entry
  rw [sum_mul]
  apply sum_congr rfl
  intro x hx
  rw [(mem_filter.mp hx).2]

theorem row_unit {b : ℕ} (hb : 0 < b) (f : Weight ι)
    (hf : ∀ A d, d < b → ‖f A d‖ ≤ 1) (c : State ι) :
    rowCost b f c ≤ (Fintype.card (Draw ι b):ℝ) := by
  let F := fun x : Draw ι b => ‖one f c x‖
  unfold rowCost entry
  apply (sum_le_sum fun d _ => norm_sum_le _ _).trans
  rw [sum_fiberwise_of_maps_to (s:=(univ : Finset (Draw ι b))) (g:=fun x => next x c)
    (t:=states b c) (fun x hx => mem_image_of_mem _ hx) F]
  apply le_trans (b:=∑ _x : Draw ι b, (1:ℝ))
  · apply sum_le_sum
    intro x _
    unfold F one
    rw [norm_prod]
    exact prod_le_one₀ (fun _ _ => norm_nonneg _) (fun A _ => hf A _ (Nat.mod_lt _ hb))
  simp

theorem propagate {b : ℕ} (hb : 0 < b) (m : ℕ) (f : ℕ → Weight ι)
    (r : ℕ → ℝ) (hr : ∀ i, 0 ≤ r i)
    (bound : ∀ i < m, ∀ c : State ι, legal c → rowCost b (f i) c ≤ r i)
    (c : State ι) (hc : legal c) :
    ‖total b m f c‖ ≤ ∏ i ∈ range m, r i := by
  induction m generalizing f r c with
  | zero =>
    simp [total,word,Draw]
    exact card_le_one.mpr fun _ _ _ _ => Subsingleton.elim _ _
  | succ m ih =>
    rw [step hb,prod_range_succ',mul_comm]
    apply (norm_sum_le _ _).trans
    let R := ∏ j ∈ range m, r (j+1)
    have hn : 0 ≤ R := prod_nonneg fun _ _ => hr _
    apply le_trans _ (mul_le_mul_of_nonneg_right (bound 0 (by omega) c hc) hn)
    unfold rowCost
    rw [sum_mul]
    apply sum_le_sum
    intro d hd
    obtain ⟨x,_,rfl⟩ := mem_image.mp hd
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_left
      (ih (fun j => f (j+1)) (fun j => r (j+1)) (fun j => hr _)
        (fun j hj => bound (j+1) (by omega)) _ (next_legal hb x hc)) (norm_nonneg _)
end Carry
end Cost
end
end AuxNiceness.C3

/- LiftY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
variable {ι : Type} [DecidableEq ι] [Fintype ι]

omit [DecidableEq ι] [Fintype ι] in
theorem value_bound {b : ℕ} (hb : 0 < b) (x : Draw ι b) {c : State ι} (hc : legal c)
    (A : Finset ι) : value x c A < (A.card+1)*b :=
  (Nat.div_lt_iff_lt_mul hb).mp (Nat.lt_succ_of_le (next_legal hb x hc A))

omit [DecidableEq ι] in
theorem no_wrap {b : ℕ} (hb : 0 < b) (x : Draw ι b) {c : State ι} (hc : legal c)
    (A : Finset ι) : value x c A % ((Fintype.card ι + 2)*b) = value x c A := by
  apply Nat.mod_eq_of_lt
  apply (value_bound hb x hc A).trans_le
  exact Nat.mul_le_mul_right _ (by have := card_le_univ A;omega)


theorem entry_window {b : ℕ} (hb : 0 < b) (f : Weight ι) (c d : State ι) :
    entry b f c d =
      ∑ x : Draw ι b, ∏ A : Finset ι,
        if d A*b ≤ value x c A ∧ value x c A < (d A+1)*b
        then f A (value x c A % b) else 0 := by
  rw [entry,sum_filter]
  apply sum_congr rfl
  intro x _
  rw [prod_ite_zero]
  have he : next x c = d ↔ ∀ A ∈ (univ : Finset (Finset ι)),
      d A*b ≤ value x c A ∧ value x c A < (d A+1)*b := by
    constructor
    · rintro rfl A _
      exact ⟨Nat.div_mul_le_self _ _,(Nat.div_lt_iff_lt_mul hb).mp (Nat.lt_succ_self _)⟩
    intro h
    funext A
    exact Nat.div_eq_of_lt_le (h A (mem_univ _)).1 (h A (mem_univ _)).2
  simp only [he,one]
  split <;> rfl

theorem draws (ι : Type) [DecidableEq ι] [Fintype ι] (b m : ℕ) :
    Fintype.card (Draw ι (b^m)) = Fintype.card (Draw ι b)^m := by
  simp only [Draw,Fintype.card_prod,Fintype.card_fun,Fintype.card_fin,mul_pow,← pow_mul,
    Nat.mul_comm m (Fintype.card ι)]

theorem active_bound {b m : ℕ} (hb : 0 < b) (f : ℕ → Weight ι)
    (hf : ∀ i < m, ∀ A d, d < b → ‖f i A d‖ ≤ 1)
    {I : Finset ℕ} (hi : I ⊆ range m) {ρ : ℝ} (hr : 0 ≤ ρ)
    (active : ∀ i ∈ I, ∀ c : State ι, legal c →
      rowCost b (f i) c ≤ (Fintype.card (Draw ι b):ℝ)*ρ)
    (c : State ι) (hc : legal c) :
    ‖total b m f c‖ ≤ (Fintype.card (Draw ι (b^m)):ℝ)*ρ^I.card := by
  let r := fun i : ℕ => (Fintype.card (Draw ι b):ℝ)*(if i ∈ I then ρ else 1)
  have hn (i) : 0 ≤ r i := by unfold r;split <;> positivity
  have ha (i) (h : i < m) (d : State ι) (hd : legal d) : rowCost b (f i) d ≤ r i := by
    unfold r
    split
    next h' => exact active i h' d hd
    next => rw [mul_one];exact row_unit hb _ (hf i h) d
  apply (propagate hb m f r hn ha c hc).trans_eq
  unfold r
  rw [prod_mul_distrib,prod_ite_mem,inter_eq_right.mpr hi,prod_const,prod_const,card_range,
    draws,Nat.cast_pow]

end Carry
end Cost
end
end AuxNiceness.C3

/- CyclicY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
variable {ι : Type} [DecidableEq ι] [Fintype ι]

def toDraw (ι : Type) (n : ℕ) [NeZero n] :
    (ZMod n × (ι → ZMod n)) ≃ Draw ι n where
  toFun w := (⟨w.1.val,ZMod.val_lt _⟩,fun j => ⟨(w.2 j).val,ZMod.val_lt _⟩)
  invFun x := ((x.1.val:ZMod n),fun j => ((x.2 j).val:ZMod n))
  left_inv := by rintro ⟨a,u⟩;simp
  right_inv := by
    rintro ⟨a,u⟩
    exact Prod.ext (Fin.ext (ZMod.val_natCast_of_lt a.isLt))
      (funext fun j => Fin.ext (ZMod.val_natCast_of_lt (u j).isLt))

omit [DecidableEq ι] [Fintype ι] in
theorem digit_point {b m : ℕ} [NeZero (b^m)] (hb : 0 < b)
    (w : ZMod (b^m) × (ι → ZMod (b^m))) (A : Finset ι)
    {j : ℕ} (hj : j < m) :
    dig b (pointF w A).val j = dig b (value (toDraw ι (b^m) w) 0 A) j := by
  let y := value (toDraw ι (b^m) w) 0 A
  have hv : pointF w A = (y:ZMod (b^m)) := by
    simp [y,value,toDraw,pointF,Nat.cast_sum]
  rw [hv,ZMod.val_natCast]
  exact (digit_shift hb hj (y % b^m) (y / b^m)).symm.trans (by rw [Nat.mod_add_div])

def cyclic (b m : ℕ) [NeZero (b^m)] (f : ℕ → Weight ι) :=
  ∑ w : ZMod (b^m) × (ι → ZMod (b^m)), ∏ A : Finset ι,
    ∏ j ∈ range m, f j A (dig b (pointF w A).val j)

theorem cyclic_exact {b m : ℕ} [NeZero (b^m)] (hb : 0 < b) (f : ℕ → Weight ι) :
    cyclic b m f = total b m f 0 := by
  rw [cyclic,total,← Equiv.sum_comp (toDraw ι (b^m))]
  apply sum_congr rfl
  intro w _
  rw [prod_comm]
  apply prod_congr rfl
  intro j hj
  apply prod_congr rfl
  intro A _
  rw [digit_point hb w A (mem_range.mp hj)]

theorem cyclic_bound {b m : ℕ} [NeZero (b^m)] (hb : 0 < b) (f : ℕ → Weight ι)
    (hf : ∀ i < m, ∀ A d, d < b → ‖f i A d‖ ≤ 1)
    {I : Finset ℕ} (hi : I ⊆ range m) {ρ : ℝ} (hr : 0 ≤ ρ)
    (active : ∀ i ∈ I, ∀ c : State ι, legal c →
      rowCost b (f i) c ≤ (Fintype.card (Draw ι b):ℝ)*ρ) :
    ‖cyclic b m f‖ / (Fintype.card (ZMod (b^m) × (ι → ZMod (b^m))):ℝ) ≤ ρ^I.card := by
  rw [cyclic_exact hb,div_le_iff₀ (by positivity),Fintype.card_congr (toDraw ι (b^m)),mul_comm]
  exact active_bound hb f hf hi hr active _ (fun _ => Nat.zero_le _)
end Carry
end Cost
end
end AuxNiceness.C3

/- FacesY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Gowers
variable {ι G : Type} [DecidableEq ι] [Fintype ι] [AddCommGroup G] [Fintype G]

def sign (A : Finset ι) (z : ℂ) := if Even A.card then z else (starRingEnd ℂ) z

def box (f : Finset ι → G → ℂ) :=
  ∑ w : G × (ι → G), ∏ A : Finset ι, sign A (f A (pointF w A))

def half (i : ι) (f : Finset ι → G → ℂ) (u : ι → G) (x : G) :=
  ∏ A : Finset ι with i ∉ A, sign A (f A (pointF (x,u) A))

def packet (i : ι) (f : Finset ι → G → ℂ) (u : ι → G) :=
  ∑ x : G, half i f u x

def left (i : ι) (f : Finset ι → G → ℂ) (A : Finset ι) := f (A.erase i)
def right (i : ι) (f : Finset ι → G → ℂ) (A : Finset ι) := f (insert i A)

omit [Fintype G] in
theorem faces (i : ι) (f : Finset ι → G → ℂ) (u : ι → G) (x y : G) :
    (∏ A : Finset ι, sign A (f A (pointF ((facesF i G (u,x,y)).1) A))) =
      half i f u x * (starRingEnd ℂ) (half i (right i f) u y) := by
  let z := Function.update u i (y-x)
  have hz (A : Finset ι) (ha : i ∉ A) : ∑ j ∈ A, z j = ∑ j ∈ A, u j :=
    sum_congr rfl fun j hj => Function.update_of_ne (by rintro rfl;contradiction) _ _
  change (∏ A : Finset ι, sign A (f A (pointF (x,z) A))) = _
  rw [← prod_filter_mul_prod_filter_not univ (fun A : Finset ι => i ∈ A),mul_comm]
  congr 1
  · apply prod_congr rfl
    intro A ha
    simp only [pointF,hz A (mem_filter.mp ha).2]
  symm
  rw [half,map_prod]
  apply prod_bij (fun A _ => insert i A)
  · intro A ha;simp
  · intro A ha B hb he
    simpa only [erase_insert (mem_filter.mp ha).2,erase_insert (mem_filter.mp hb).2]
      using congrArg (fun T : Finset ι => T.erase i) he
  · intro A ha
    exact ⟨A.erase i,by simp,insert_erase (mem_filter.mp ha).2⟩
  · intro A ha
    have hi := (mem_filter.mp ha).2
    simp only [pointF,sum_insert hi,hz A hi,show z i=y-x by simp [z],← add_assoc,add_sub_cancel,
      right,sign,card_insert_of_notMem hi,Nat.even_add_one]
    by_cases h : Even A.card <;> simp [h]

theorem pairing (i : ι) (f : Finset ι → G → ℂ) :
    (Fintype.card G:ℂ) * box f =
      ∑ u : ι → G, packet i f u * (starRingEnd ℂ) (packet i (right i f) u) := by
  let H := fun w : (G × (ι → G)) × G => ∏ A : Finset ι, sign A (f A (pointF w.1 A))
  have he : (∑ z, H (facesF i G z)) =
      ∑ u : ι → G, packet i f u * (starRingEnd ℂ) (packet i (right i f) u) := by
    rw [Fintype.sum_prod_type]
    apply sum_congr rfl
    intro u _
    rw [Fintype.sum_prod_type,packet,packet,map_sum,sum_mul_sum]
    exact sum_congr rfl fun x _ => sum_congr rfl fun y _ => faces i f u x y
  rw [Equiv.sum_comp,Fintype.sum_prod_type] at he
  simpa only [H,sum_const,card_univ,nsmul_eq_mul,← mul_sum,box] using he

theorem packet_left (i : ι) (f : Finset ι → G → ℂ) : packet i (left i f) = packet i f := by
  funext u
  apply sum_congr rfl
  intro x _
  apply prod_congr rfl
  intro A ha
  rw [left,erase_eq_of_notMem (mem_filter.mp ha).2]

theorem energy_eq (i : ι) (f : Finset ι → G → ℂ)
    (h : packet i (right i f) = packet i f) :
    (Fintype.card G:ℝ) * ‖box f‖ = ∑ u : ι → G, ‖packet i f u‖^2 := by
  have he := pairing i f
  rw [h] at he
  simp only [Complex.mul_conj,← Complex.sq_norm,← Complex.ofReal_sum] at he
  have hu := congrArg norm he
  rw [norm_mul,Complex.norm_natCast,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (by positivity)] at hu
  exact hu
end Gowers
end Cost
end
end AuxNiceness.C3

/- CauchyY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Gowers
variable {ι G : Type} [DecidableEq ι] [Fintype ι] [AddCommGroup G] [Fintype G]

theorem reflect (i : ι) (f : Finset ι → G → ℂ) :
    ‖box f‖^2 ≤ ‖box (left i f)‖ * ‖box (right i f)‖ := by
  have hl : right i (left i f) = left i f := by funext A; simp [left,right]
  have hr : right i (right i f) = right i f := by funext A; simp [right]
  have h₁ := energy_eq i (left i f) (by rw [hl])
  rw [packet_left] at h₁
  have h₂ := energy_eq i (right i f) (by rw [hr])
  have hh := congrArg norm (pairing i f)
  rw [norm_mul,Complex.norm_natCast] at hh
  have hu := hh.le.trans (norm_sum_le _ _)
  simp only [norm_mul,Complex.norm_conj] at hu
  have hw := (pow_le_pow_left₀ (by positivity) hu 2).trans
    (sum_mul_sq_le_sq_mul_sq univ (fun u => ‖packet i f u‖) (fun u => ‖packet i (right i f) u‖))
  rw [← h₁,← h₂,mul_pow,mul_mul_mul_comm,← sq] at hw
  exact le_of_mul_le_mul_left hw (by positivity)

def freeze (I U : Finset ι) (f : Finset ι → G → ℂ) (A : Finset ι) := f ((A \ I) ∪ U)

theorem reflect_many (I : Finset ι) (f : Finset ι → G → ℂ) :
    ‖box f‖^(2^I.card) ≤ ∏ U ∈ I.powerset, ‖box (freeze I U f)‖ := by
  induction I using Finset.induction_on generalizing f with
  | empty =>
    have h : freeze ∅ ∅ f = f := by funext A;simp [freeze]
    simp [h]
  | @insert i I hi ih =>
    have hd : Disjoint I.powerset (I.powerset.image (insert i)) := by
      apply disjoint_left.mpr
      intro U hu hv
      obtain ⟨A,_,rfl⟩ := mem_image.mp hv
      exact hi ((mem_powerset.mp hu) (mem_insert_self _ _))
    have hin : Set.InjOn (fun A : Finset ι => insert i A) (I.powerset : Set (Finset ι)) := by
      intro A ha B hb he
      have h₁ : i ∉ A := fun h => hi (mem_powerset.mp ha h)
      have h₂ : i ∉ B := fun h => hi (mem_powerset.mp hb h)
      simpa only [erase_insert h₁,erase_insert h₂] using congrArg (fun T : Finset ι => T.erase i) he
    rw [card_insert_of_notMem hi,pow_succ',pow_mul,powerset_insert,prod_union hd,prod_image hin]
    apply (pow_le_pow_left₀ (by positivity) (reflect i f) (2^I.card)).trans
    rw [mul_pow]
    apply (mul_le_mul (ih (left i f)) (ih (right i f)) (by positivity) (by positivity)).trans_eq
    congr 1
    · apply prod_congr rfl
      intro U hu
      have hn : i ∉ U := fun h => hi (mem_powerset.mp hu h)
      have h : freeze I U (left i f) = freeze (insert i I) U f := by
        funext A
        unfold freeze left
        congr 1
        ext j
        simp only [mem_erase,mem_sdiff,mem_insert,mem_union]
        grind
      rw [h]
    · apply prod_congr rfl
      intro U _
      have h : freeze I U (right i f) = freeze (insert i I) (insert i U) f := by
        funext A
        unfold freeze right
        congr 1
        ext j
        simp only [mem_sdiff,mem_insert,mem_union]
        tauto
      rw [h]

theorem cauchy (f : Finset ι → G → ℂ) :
    ‖box f‖^(2^Fintype.card ι) ≤ ∏ U : Finset ι, ‖box (fun _ : Finset ι => f U)‖ := by
  have h := reflect_many univ f
  have he : (univ : Finset ι).powerset = univ := by ext;simp
  simp only [card_univ,he] at h
  apply h.trans_eq
  apply prod_congr rfl
  intro U _
  have hf : freeze univ U f = fun _ : Finset ι => f U := by funext A;simp [freeze]
  rw [hf]
end Gowers
end Cost
end
end AuxNiceness.C3

/- PhaseY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Gowers
variable {ι G : Type} [DecidableEq ι] [Fintype ι] [AddCommGroup G] [Fintype G]

theorem split_axis (i : ι) (g : Finset ι → ℂ) :
    (∏ A : Finset ι, g A) = ∏ A : Finset ι, if i ∈ A then 1 else g A*g (insert i A) := by
  rw [← prod_filter_mul_prod_filter_not univ (fun A : Finset ι => i ∈ A) g,mul_comm,
    prod_ite,prod_const_one,one_mul,prod_mul_distrib]
  congr 1
  symm
  apply prod_bij (fun A _ => insert i A)
  · intro A _;simp
  · intro A ha B hb he
    simpa only [erase_insert (mem_filter.mp ha).2,erase_insert (mem_filter.mp hb).2]
      using congrArg (fun T : Finset ι => T.erase i) he
  · intro A ha
    exact ⟨A.erase i,by simp,insert_erase (mem_filter.mp ha).2⟩
  · intros;rfl

omit [Fintype G] in
theorem cancel_phase {i j : ι} (hij : i ≠ j) (χ : G → ℂ)
    (ha : ∀ x y, χ (x+y) = χ x*χ y)
    (hu : ∀ x, χ x*(starRingEnd ℂ) (χ x) = 1) (w : G × (ι → G)) :
    ∏ A : Finset ι, sign A (χ (pointF w A)) = 1 := by
  have h (A : Finset ι) (hi : i ∉ A) :
      sign A (χ (pointF w A)) * sign (insert i A) (χ (pointF w (insert i A))) =
        if Even A.card then (starRingEnd ℂ) (χ (w.2 i)) else χ (w.2 i) := by
    have ht : pointF w (insert i A) = pointF w A + w.2 i := by
      unfold pointF;rw [sum_insert hi,add_comm (w.2 i),add_assoc]
    rw [ht,ha]
    unfold sign
    simp only [card_insert_of_notMem hi,Nat.even_add_one]
    by_cases he : Even A.card
    · simp only [he,↓reduceIte,not_true_eq_false,map_mul,← mul_assoc,hu,one_mul]
    · simp only [he,↓reduceIte,not_false_eq_true]
      rw [← mul_assoc,mul_comm ((starRingEnd ℂ) _),hu,one_mul]
  rw [split_axis i,split_axis j]
  apply prod_eq_one
  intro A _
  by_cases hj : j ∈ A
  · simp [hj]
  by_cases hi : i ∈ A
  · simp [hi]
  have hk : i ∉ insert j A := by simp [hij,hi]
  rw [ite_eq_right hj,ite_eq_right hi,ite_eq_right hk,h A hi,h _ hk,card_insert_of_notMem hj]
  by_cases he : Even A.card <;> simp [Nat.even_add_one,he,hu,mul_comm ((starRingEnd ℂ) _)]

theorem twist {i j : ι} (hij : i ≠ j) (χ f : G → ℂ)
    (ha : ∀ x y, χ (x+y) = χ x*χ y)
    (hu : ∀ x, χ x*(starRingEnd ℂ) (χ x) = 1) (t : G) :
    box (fun _ : Finset ι => fun x => χ x*f (x+t)) = box (fun _ : Finset ι => f) := by
  let e : (G × (ι → G)) ≃ (G × (ι → G)) := Equiv.prodCongr (Equiv.addRight t) (Equiv.refl _)
  unfold box
  conv_rhs => rw [← Equiv.sum_comp e]
  apply sum_congr rfl
  intro w _
  have h (A : Finset ι) : pointF (e w) A = pointF w A+t := by
    simp [e,pointF,add_right_comm]
  have hm (A : Finset ι) (x y : ℂ) : sign A (x*y) = sign A x * sign A y := by
    unfold sign;split <;> simp
  simp only [h,hm,prod_mul_distrib,cancel_phase hij χ ha hu w,one_mul]

end Gowers
end Cost
end
end AuxNiceness.C3

/- TwistY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Gowers
variable {ι G : Type} [DecidableEq ι] [Fintype ι] [AddCommGroup G] [Fintype G]

theorem translated {i j : ι} (hij : i ≠ j) (χ : Finset ι → G → ℂ) (f : G → ℂ)
    (ha : ∀ A x y, χ A (x+y) = χ A x*χ A y)
    (hu : ∀ A x, χ A x*(starRingEnd ℂ) (χ A x) = 1) (t : Finset ι → G) :
    ‖box (fun A x => χ A x*f (x+t A))‖ ≤ ‖box (fun _ : Finset ι => f)‖ := by
  apply le_of_pow_le_pow_left₀ (n:=2^Fintype.card ι) (by positivity) (by positivity)
  apply (cauchy _).trans
  have h (A : Finset ι) := twist hij (χ A) f (ha A) (hu A) (t A)
  simp only [h,prod_const,card_univ,Fintype.card_finset,le_refl]

theorem real_box (i : ι) (f : G → ℝ) :
    ‖box (fun _ : Finset ι => fun x => (f x:ℂ))‖ =
      ∑ w : G × (ι → G), ∏ A : Finset ι, f (pointF w A) := by
  have h (A : Finset ι) (x : ℝ) : sign A (x:ℂ) = (x:ℂ) := by unfold sign;split <;> simp
  simp only [box,h,← Complex.ofReal_prod,← Complex.ofReal_sum,Complex.norm_real,Real.norm_eq_abs]
  exact abs_of_nonneg (cube_positiveF i f)

theorem family_twist {b s k r : ℕ} [NeZero b] {D : Finset ℕ}
    (hd : familyZ b s k D) (hr : r ∈ Icc 2 k)
    (χ : Finset (Fin r) → ZMod b → ℂ)
    (ha : ∀ A x y, χ A (x+y) = χ A x*χ A y)
    (hu : ∀ A x, χ A x*(starRingEnd ℂ) (χ A x) = 1)
    (t : Finset (Fin r) → ZMod b) :
    ‖box (fun A x => χ A x * (digitF D ((rootLen b:ℝ)/b) (x+t A).val:ℂ))‖ /
      (Fintype.card (ZMod b × (Fin r → ZMod b)):ℝ) < energyLimitZ s := by
  have hh := (mem_Icc.mp hr).1
  let i : Fin r := ⟨0,by omega⟩
  let j : Fin r := ⟨1,by omega⟩
  have hij : i ≠ j := by intro h;have := congrArg Fin.val h;change 0=1 at this;omega
  let f := fun x : ZMod b => digitF D ((rootLen b:ℝ)/b) x.val
  have hz := translated hij χ (fun x => (f x:ℂ)) ha hu t
  rw [real_box i f] at hz
  exact lt_of_le_of_lt (div_le_div_of_nonneg_right hz (Nat.cast_nonneg _)) (hd.2.2.2.2 r hr)
end Gowers
end Cost
end
end AuxNiceness.C3

/- ExpansionY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
abbrev Input (b r : ℕ) := ZMod b × (Fin r → ZMod b)
def centeredWeight (b r : ℕ) (D : Finset ℕ) : Weight (Fin r) :=
  fun _ d => (digitF D ((rootLen b:ℝ)/b) d:ℂ)

structure Expansion (b r : ℕ) [NeZero b] (c d : State (Fin r)) where
  n : ℕ
  a : Fin n → ℂ
  χ : Fin n → Finset (Fin r) → ZMod b → ℂ
  add : ∀ j A x y, χ j A (x+y) = χ j A x*χ j A y
  unit : ∀ j A x, χ j A x*(starRingEnd ℂ) (χ j A x) = 1
  eval : ∀ w : Input b r,
    (if next (toDraw (Fin r) b w) c = d then (1:ℂ) else 0) =
      ∑ j, a j * ∏ A : Finset (Fin r), sign A (χ j A (pointF w A))

variable {b s k r : ℕ} [NeZero b] {D : Finset ℕ}

theorem digit_residue (w : Input b r) (c : State (Fin r)) (A : Finset (Fin r)) :
    value (toDraw (Fin r) b w) c A % b = (pointF w A + c A : ZMod b).val := by
  rw [← ZMod.val_natCast]
  simp [value,toDraw,pointF,Nat.cast_sum]

theorem expand_entry (D : Finset ℕ) {c d : State (Fin r)} (e : Expansion b r c d) :
    entry b (centeredWeight b r D) c d =
      ∑ j, e.a j * box (fun A x => e.χ j A x *
        (digitF D ((rootLen b:ℝ)/b) (x+c A).val:ℂ)) := by
  rw [entry,sum_filter,← Equiv.sum_comp (toDraw (Fin r) b)]
  simp only [box,mul_sum]
  conv_rhs => rw [sum_comm]
  apply sum_congr rfl
  intro w _
  have h (P : Prop) [Decidable P] (z : ℂ) : (if P then z else 0) = (if P then 1 else 0)*z := by split <;> simp
  rw [h, e.eval,sum_mul]
  apply sum_congr rfl
  intro j _
  rw [mul_assoc,one,← prod_mul_distrib]
  congr 1
  apply prod_congr rfl
  intro A _
  rw [centeredWeight,digit_residue]
  unfold sign
  split <;> simp

theorem entry_bound (hd : familyZ b s k D) (hr : r ∈ Icc 2 k)
    {c d : State (Fin r)} (e : Expansion b r c d) :
    ‖entry b (centeredWeight b r D) c d‖ ≤
      (∑ j, ‖e.a j‖) * (energyLimitZ s * Fintype.card (Draw (Fin r) b)) := by
  rw [expand_entry D e,sum_mul]
  apply (norm_sum_le _ _).trans
  apply sum_le_sum
  intro j _
  rw [norm_mul,← Fintype.card_congr (toDraw (Fin r) b)]
  exact mul_le_mul_of_nonneg_left
    ((div_lt_iff₀ (by positivity)).mp
      (family_twist hd hr (e.χ j) (e.add j) (e.unit j) (fun A => c A))).le (norm_nonneg _)

def rowExpansion (b r : ℕ) [NeZero b] (c : State (Fin r)) (M : ℝ) :=
  ∃ e : ∀ d : State (Fin r), Expansion b r c d,
    (∑ d ∈ states b c, ∑ j, ‖(e d).a j‖) ≤ M

theorem row_bound (hd : familyZ b s k D) (hr : r ∈ Icc 2 k)
    {c : State (Fin r)} {M : ℝ} (h : rowExpansion b r c M) :
    rowCost b (centeredWeight b r D) c ≤
      (Fintype.card (Draw (Fin r) b):ℝ)*(M*energyLimitZ s) := by
  obtain ⟨e,he⟩ := h
  apply (sum_le_sum (s:=states b c) (fun d _ => entry_bound hd hr (e d))).trans
  rw [← sum_mul]
  apply (mul_le_mul_of_nonneg_right he
    (by unfold energyLimitZ;positivity : 0 ≤ energyLimitZ s * Fintype.card (Draw (Fin r) b))).trans_eq
  ring

theorem lift (hd : familyZ b s k D) (hr : r ∈ Icc 2 k)
    {M : ℝ} (hm : 0 ≤ M) (h : ∀ c : State (Fin r), legal c → rowExpansion b r c M)
    {m : ℕ} (f : ℕ → Weight (Fin r)) (hf : ∀ i < m, ∀ A d, d < b → ‖f i A d‖ ≤ 1)
    {I : Finset ℕ} (hi : I ⊆ range m) (ha : ∀ i ∈ I, f i = centeredWeight b r D) :
    ‖cyclic b m f‖ / (Fintype.card (Input (b^m) r):ℝ) ≤ (M*energyLimitZ s)^I.card := by
  apply cyclic_bound (NeZero.pos b) f hf hi (by unfold energyLimitZ;positivity)
  intro i hh c hc
  rw [ha i hh]
  exact row_bound hd hr (h c hc)
end Carry
end Cost
end
end AuxNiceness.C3

































