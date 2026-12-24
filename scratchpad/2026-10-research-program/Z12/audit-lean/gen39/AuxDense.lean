import AuxSlopes

/- BlockAH -/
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

structure BlockAH (M : ℕ) where
  band : BandAB M
  offset : ℤ
  flip : Bool

def BlockAH.win (b : BlockAH M) (a : ℤ) : WindowAD where
  width := b.band.width
  slope := (b.band.degree:ℝ)*(a+b.offset:ℝ)^(b.band.degree-1)*M/b.band.start
  offset := (a+b.offset:ℝ)^b.band.degree/b.band.start
  factor := fun i => if b.flip then cj (b.band.weight i) else b.band.weight i
  cap := by intro j;split <;> simpa using b.band.cap j

theorem BlockAH.value (b : BlockAH M) (a z : ℤ) :
    (b.win a).val z = if b.flip then cj (lineAB b.band (a+b.offset) z)
      else lineAB b.band (a+b.offset) z := by
  have e : (b.win a).slope*z+(b.win a).offset =
      (((a+b.offset)^b.band.degree+b.band.degree*(a+b.offset)^(b.band.degree-1)*M*z:ℤ):ℝ)/b.band.start := by
    simp only [win];push_cast;ring
  unfold WindowAD.val floorAD
  rw [e,Int.floor_div_natCast,Int.floor_intCast]
  rfl

def copiesAH (h v : ℤ) (d : BandAB M) : List (BlockAH M) :=
  [⟨d,0,false⟩,⟨d,h,true⟩,⟨d,v,true⟩,⟨d,v+h,false⟩]

def blocksAH {ι : Type} (I : Finset ι) (d : ι → BandAB M) (h v : ℤ) :=
  I.toList.flatMap fun j => copiesAH h v (d j)

def removeAH (l : List (BlockAH M)) (a z : ℤ) := (l.map fun b => (b.win a).val z).prod

theorem copies_valAH (d : BandAB M) (a h v z : ℤ) :
    removeAH (copiesAH h v d) a z = fourAB (fun t => lineAB d t z) a h v := by
  simp [removeAH,copiesAH,BlockAH.value,fourAB,map_mul,add_assoc,mul_assoc]

theorem blocks_valAH {ι : Type} (I : Finset ι) (d : ι → BandAB M) (a h v z : ℤ) :
    removeAH (blocksAH I d h v) a z = fourAB (fun t => wordAB I d t z) a h v := by
  have e (l : List ι) :
      removeAH (l.flatMap (fun j => copiesAH h v (d j))) a z =
        (l.map (fun j => fourAB (fun t => lineAB (d j) t z) a h v)).prod := by
    induction l with
    | nil => simp [removeAH]
    | cons j l ih =>
      rw [List.flatMap_cons,List.map_cons,List.prod_cons,← ih,← copies_valAH]
      simp [removeAH]
  rw [blocksAH,e,← List.prod_toFinset _ I.nodup_toList,Finset.toList_toFinset]
  simp only [fourAB,wordAB,map_prod,prod_mul_distrib,map_mul]

theorem blocks_lengthAH {ι : Type} (I : Finset ι) (d : ι → BandAB M) (h v : ℤ) :
    (blocksAH I d h v).length = 4*I.card := by
  simp [blocksAH,List.length_flatMap,copiesAH,mul_comm]

end Mid
end Cost
end
end AuxNiceness.C3

/- EdgeAH -/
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

def rootAH (A x i : ℕ) : ℤ := A*i+x

theorem power_gapAH {d : ℕ} (hd : d=2 ∨ d=3) (a z : ℤ) (M : ℕ) :
    (M:ℤ)^2 ∣ (a+M*z)^d-(a^d+d*a^(d-1)*M*z) := by
  rcases hd with rfl|rfl
  · exact ⟨z^2,by norm_num;ring⟩
  exact ⟨3*a*z^2+M*z^3,by norm_num;ring⟩

theorem edge_moveAH (b : BlockAH M) (A x i z : ℕ)
    (h : edgeAD τ ((b.win (rootAH A x i)).slope*((z+0:ℤ):ℝ)+(b.win (rootAH A x i)).offset)) :
    edgeAD τ (digitAC A b.band.start b.band.degree ((x:ℝ)+b.offset+M*z) 0 i) := by
  let a := rootAH A x i+b.offset
  have hv : (b.band.start:ℤ) ∣ (M:ℤ)^2 := by
    exact_mod_cast dvd_trans (dvd_mul_right b.band.start b.band.width) b.band.fits
  obtain ⟨q,hq⟩ := dvd_trans hv (power_gapAH b.band.power a z M)
  have eq : ((a:ℝ)+M*z)^b.band.degree -
      ((a:ℝ)^b.band.degree+b.band.degree*(a:ℝ)^(b.band.degree-1)*M*z) = b.band.start*(q:ℝ) := by
    exact_mod_cast hq
  have sp := b.band.pos
  have e : digitAC A b.band.start b.band.degree ((x:ℝ)+b.offset+M*z) 0 i =
      (b.win (rootAH A x i)).slope*((z+0:ℤ):ℝ)+(b.win (rootAH A x i)).offset+q := by
    have u : (A:ℝ)*i+(x+b.offset+M*z) = (a:ℝ)+M*z := by unfold a rootAH;push_cast;ring
    unfold digitAC;rw [u]
    simp only [BlockAH.win,Int.add_zero,Int.cast_natCast]
    have v : (rootAH A x i:ℝ)+b.offset = (a:ℝ) := by unfold a;push_cast;rfl
    rw [v];field_simp;linarith
  obtain ⟨p,hp⟩ := h
  refine ⟨p+q,?_⟩
  rw [e,Int.cast_add p q,add_sub_add_right_eq_sub];exact hp

def sizeAH (R W : ℕ) (b : BlockAH M) :=
  W ≤ b.band.start ∧ ((b.band.degree=2 ∧ b.band.start ≤ W*R^44) ∨
     (b.band.degree=3 ∧ b.band.start ≤ (R^42*W)^2))

def edgesAH (R A x : ℕ) (τ : ℝ) (b : BlockAH M) (i : ℕ) :=
  ((cutsAD (b.win (rootAH A x i)) τ R 0).card:ℝ)

theorem boundaryAH {c : ℕ} (s : ScaleAC R W L J c) (pp : 0<P) (x : ℕ)
    (tp : 0<T) (tu : T≤R^300) (ht : 32*T*τ ≤ 1)
    (b : BlockAH (R^42*W)) (hb : sizeAH R W b) :
    (∑ i ∈ range W, fejAB J (diffAC (R^42) P W c x i)*edgesAH R (R^42) x τ b i) ≤
      (R:ℝ)*(12*(W:ℝ)/T) := by
  simp only [edgesAH,cutsAD,← sum_boole,mul_sum,mul_ite,mul_one,mul_zero]
  rw [sum_comm]
  refine le_trans (sum_le_sum (g:=fun _ => 12*(W:ℝ)/T) ?_) (by simp)
  intro z _
  rw [← sum_filter]
  apply edgeAC s pp hb.1 b.band.degree hb.2 le_rfl x
    (x+b.offset+↑(R^42*W:ℕ)*(z:ℝ)) 0 tp tu _ (filter_subset _ _)
  intro i hi
  obtain ⟨p,hp⟩ := edge_moveAH b (R^42) x i z (mem_filter.mp hi).2
  exact ⟨p,(mul_le_mul_of_nonneg_left hp (by positivity : (0:ℝ)≤32*T)).trans ht⟩

end Mid
end Cost
end
end AuxNiceness.C3

/- BuildAH -/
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

def debitAH (R H : ℕ) (τ : ℝ) (a : ℤ) : List (BlockAH M) → ℕ → ℝ
  | [], _ => 0
  | b::l,n => (2:ℝ)^l.length*(4*((H:ℝ)+((cutsAD (b.win a) τ R 0).card+2*(n:ℝ)))/R)
      +2*debitAH R H τ a l (n+H)

theorem debit_posAH (R H : ℕ) (τ : ℝ) (a : ℤ) (l : List (BlockAH M)) (n : ℕ) :
    0 ≤ debitAH R H τ a l n := by
  induction l generalizing n with
  | nil => exact le_rfl
  | cons b l ih => rw [debitAH];exact add_nonneg (by positivity) (mul_nonneg (by norm_num) (ih _))

def possibleAH (K S H : ℕ) (τ α : ℝ) (w : WindowAD) :=
  0<w.width ∧ (w.width:ℝ) ≤ 8*S^3*τ ∧
  ∃ β, w.slope=w.width*β ∧ alternativesAF H S K w.width α β

variable [NeZero K] [NeZero M] {X a : ℤ}

theorem buildAH (R : ℕ) (hd : M=K*D) (sp : 256≤S) (hp : 0<H)
    (tp : 0<τ) (tu : τ≤1) (ku : (K:ℝ)≤8*S^3*τ) (l : List (BlockAH M))
    (h : ∀ b ∈ l, possibleAH K S H τ (X/M) (b.win a)) :
    ∃ (st : List (StageAE R)) (q : List (LinkAE (ZMod K))),
      st.length=l.length ∧ st.map StageAE.law=q.map LinkAE.p ∧
      costAE q ≤ (16/τ)^l.length ∧
      (∀ p ∈ q, ∀ t ∈ p.p.support,
        nearAE (cyclicAE M).d (slopeAF M X t) (embedAF hd (p.label t)) ⌊τ/(16*K)*M⌋₊) ∧
      (∀ f z, fullAE f st z = removeAH l a z*f z) ∧
      ∀ n, billAF st n = debitAH R H τ a l n := by
  induction l with
  | nil =>
    refine ⟨[],[],?_⟩
    simp [costAE,fullAE,removeAH,billAF,debitAH]
  | cons b l ih =>
    obtain ⟨st,q,len,law,cost,near,val,bill⟩ := ih (fun e he => h e (by simp [he]))
    obtain ⟨wp,wu,β,eq,test⟩ := h b (by simp)
    obtain ⟨p,r,u⟩ := section14AF tp tu wp sp hp ku wu test
    let g := stageAF R r (b.win a) eq
    refine ⟨g::st,p::q,by simp [len],?_,?_,?_,?_,?_⟩
    · rw [List.map_cons,List.map_cons,law];rfl
    · rw [List.length_cons,pow_succ']
      exact mul_le_mul u cost (cost_posAE _) (by positivity)
    · intro e he t ht
      rcases List.mem_cons.mp he with rfl|he
      · obtain ⟨m,hm,hz⟩ := near_linkAF r hd t ht
        exact ⟨m,hm.trans (Nat.floor_mono (mul_le_mul_of_nonneg_right (min_le_left _ _)
          (Nat.cast_nonneg _))),hz⟩
      exact near e he t ht
    · intro f z
      simp only [fullAE,val,show g.val = (b.win a).val from stage_valAF _ r _ eq]
      simp [removeAH,mul_assoc]
    · intro n
      rw [billAF,debitAH,bill,len,show g.H=H from rfl]
      unfold g
      rw [stage_feeAF,show ((b.win a).width:ℝ)*(τ/(b.win a).width)=τ by field_simp]

end Mid
end Cost
end
end AuxNiceness.C3

/- BillAH -/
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

def feeAH (R W H T n : ℕ) :=
  4*((H+2*(n:ℝ))*(3*W)+R*(12*(W:ℝ)/T))/R

def billAH (R W H T s n : ℕ) := (2:ℝ)^s*s*feeAH R W H T (n+s*H)

theorem fee_monoAH {a b : ℕ} (h : a≤b) : feeAH R W H T a ≤ feeAH R W H T b := by
  unfold feeAH;gcongr

theorem payAH {c : ℕ} (s : ScaleAC R W L J c) (pp : 0<P) (x H n : ℕ)
    (tot : massAC J W (diffAC (R^42) P W c x) ≤ 3*W)
    (tp : 0<T) (tu : T≤R^300) (ht : 32*T*τ ≤ 1)
    (b : BlockAH (R^42*W)) (hb : sizeAH R W b) :
    (∑ i ∈ range W, fejAB J (diffAC (R^42) P W c x i)*
      (4*((H:ℝ)+(edgesAH R (R^42) x τ b i+2*n))/R)) ≤ feeAH R W H T n := by
  let w := fun i => fejAB J (diffAC (R^42) P W c x i)
  let g := edgesAH R (R^42) x τ b
  have eq : (∑ i ∈ range W, w i*(4*((H:ℝ)+(g i+2*n))/R)) =
      4*((H+2*(n:ℝ))*(∑ i ∈ range W,w i)+(∑ i ∈ range W,w i*g i))/R := by
    simp only [div_eq_mul_inv,add_mul,mul_add,mul_sum,sum_mul,sum_add_distrib]
    simp only [← sum_add_distrib]
    apply sum_congr rfl;intro i _;ring
  refine eq.le.trans ?_
  unfold feeAH
  exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (add_le_add
    (mul_le_mul_of_nonneg_left tot (by positivity)) (boundaryAH s pp x tp tu ht b hb))
    (by norm_num)) (by positivity)

theorem bill_boundAH {c : ℕ} (s : ScaleAC R W L J c) (pp : 0<P) (x H n : ℕ)
    (tot : massAC J W (diffAC (R^42) P W c x) ≤ 3*W)
    (tp : 0<T) (tu : T≤R^300) (ht : 32*T*τ ≤ 1)
    (l : List (BlockAH (R^42*W))) (h : ∀ b ∈ l, sizeAH R W b) :
    (∑ i ∈ range W, fejAB J (diffAC (R^42) P W c x i)*
      debitAH R H τ (rootAH (R^42) x i) l n) ≤ billAH R W H T l.length n := by
  induction l generalizing n with
  | nil => simp [debitAH,billAH]
  | cons b l ih =>
    have z := ih (n+H) (fun d hd => h d (by simp [hd]))
    have u := (payAH s pp x H n tot tp tu ht b (h b (by simp))).trans
      (fee_monoAH (Nat.le_add_right n ((l.length+1)*H)))
    simp only [debitAH,mul_add (fejAB _ _),sum_add_distrib,
      mul_left_comm (fejAB _ _) ((2:ℝ)^l.length),mul_left_comm (fejAB _ _) 2,← mul_sum]
    refine (add_le_add (mul_le_mul_of_nonneg_left u (by positivity : (0:ℝ)≤2^l.length))
      (mul_le_mul_of_nonneg_left z (by norm_num : (0:ℝ)≤2))).trans ?_
    unfold billAH
    rw [List.length_cons,show n+H+l.length*H=n+(l.length+1)*H by ring,pow_succ (2:ℝ) l.length,Nat.cast_succ]
    have f : 0≤feeAH R W H T (n+(l.length+1)*H) := by unfold feeAH;positivity
    linarith [mul_nonneg (by positivity : (0:ℝ)≤2^l.length) f]

end Mid
end Cost
end
end AuxNiceness.C3

/- TargetAH -/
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
variable [NeZero K] [NeZero M] {f : ZMod K → ℂ}

omit [NeZero K] [NeZero M] in
theorem word_capAH (hf : boundedAE f) (p : ℝ) :
    boundedAE (wordAG (M:=M) f p) := fun _ => hf _

omit [NeZero K] in
theorem word_varAH (hf : boundedAE f) (p : ℝ) :
    varAE (1:ZMod M) (wordAG f p) ≤ 2*K := by
  apply tick_varAE K p _ (word_capAH hf p) (fun i => f i)
  · intro a;simp
  intro x;rfl

omit [NeZero K] [NeZero M] in
theorem twin_capAH (hf : boundedAE f) (p q : ℝ) :
    boundedAE (twinsAG (M:=M) f p q) := by
  intro x
  simp only [twinsAG,norm_mul,RCLike.norm_conj]
  exact (mul_le_of_le_one_left (norm_nonneg _) (word_capAH hf p x)).trans (word_capAH hf q x)

omit [NeZero K] in
theorem twin_varAH (hf : boundedAE f) (p q : ℝ) :
    varAE (1:ZMod M) (twinsAG f p q) ≤ 4*K := by
  refine (var_mulAE (word_capAH hf p) (word_capAH hf q) 1).trans ?_
  linarith [word_varAH (M:=M) hf p,word_varAH (M:=M) hf q]

def targetAH (M : ℕ) [NeZero M] (X Y : ℤ) (f : ZMod K → ℂ) (p q r t : ℝ) :=
  orbitAE (slopeAF M X) (slopeAF M Y) (twinsAG f p q) (twinsAG f t r) 0 0

def rowAH (l : List (BlockAH M)) (a X Y : ℤ) (f : ZMod K → ℂ) (p q r t : ℝ) (z : ℤ) :=
  removeAH l a z*targetAH M X Y f p q r t z

omit [NeZero K] in
theorem row_capAH (hf : boundedAE f) (l : List (BlockAH M)) (a X Y : ℤ) (p q r t : ℝ) :
    unitAE (rowAH l a X Y f p q r t) := by
  intro z
  have u : ‖removeAH l a z‖ ≤ 1 := by
    induction l with
    | nil => simp [removeAH]
    | cons b l ih =>
      simp only [removeAH,List.map_cons,List.prod_cons,norm_mul]
      exact (mul_le_of_le_one_left (norm_nonneg _) ((b.win a).cap _)).trans ih
  rw [rowAH,norm_mul]
  apply (mul_le_of_le_one_left (norm_nonneg _) u).trans
  rw [targetAH,orbitAE,norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) (twin_capAH hf p q _)).trans (twin_capAH hf t r _)

def integrationAH (s K : ℕ) (τ E : ℝ) :=
  lossAE s (4*K) (4*K) E + 2^s*((s:ℝ)*τ)

theorem align_costAH (K M : ℕ) [NeZero K] [NeZero M] (tp : 0<τ) :
    2*((⌊τ/(16*K)*M⌋₊:ℝ)*(4*K))/Fintype.card (ZMod M) ≤ τ := by
  have kp := NeZero.pos K
  have mp := NeZero.pos M
  rw [ZMod.card]
  have z := Nat.floor_le (by positivity : 0 ≤ τ/(16*K)*M)
  refine le_trans (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right z (by positivity : (0:ℝ)≤4*K))
      (by norm_num : (0:ℝ)≤2)) (by positivity)) ?_
  field_simp;linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- PointAH -/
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
variable [NeZero K] [NeZero M] {f : ZMod K → ℂ}

def mainAH (hd : M=K*D) (f : ZMod K → ℂ) (s : ℕ) (p q : ℝ) :=
  ∑ z : ZMod M, (1/(Fintype.card (ZMod M):ℝ))*
    √(powerAE (s+1) (sliceAE (embedAF hd) (twinsAG f p q) z))

theorem main_posAH (hd : M=K*D) (f : ZMod K → ℂ) (s : ℕ) (p q : ℝ) :
    0 ≤ mainAH hd f s p q := by unfold mainAH;positivity

theorem pointAH {a X Y : ℤ} {E : ℝ} (rp : 0<R) (hd : M=K*D) (sp : 256≤S) (hp : 0<H)
    (tp : 0<τ) (tu : τ≤1) (ku : (K:ℝ)≤8*S^3*τ) (l : List (BlockAH M)) (hl : l≠[])
    (h : ∀ b ∈ l, possibleAH K S H τ (X/M) (b.win a))
    (he : 0≤E) (disc : discAE R (slopeAF M X) (slopeAF M Y) (cyclicAE M) (cyclicAE M) E)
    (hf : boundedAE f) (p q r t : ℝ) :
    magAE R (rowAH l a X Y f p q r t)^(2^l.length) ≤
      √((16/τ)^l.length)*mainAH hd f l.length p q + integrationAH l.length K τ E +
      debitAH R H τ a l 0 := by
  obtain ⟨st,u,len,law,cost,near,val,bill⟩ := buildAH R hd sp hp tp tu ku l h
  have ne : st≠[] := by intro e;rw [e,List.length_nil] at len;exact hl (List.length_eq_zero_iff.mp len.symm)
  have z := section13AF rp st ne u law (embedAF hd) _ _ _ _ he disc
    (twin_capAH hf p q) (twin_capAH hf t r) near 0 0
  have e : fullAE (targetAH M X Y f p q r t) st = rowAH l a X Y f p q r t :=
    funext fun z => val _ z
  unfold targetAH at e
  rw [e,len,bill] at z
  refine z.trans (add_le_add (add_le_add
    (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt cost) (main_posAH hd f _ _ _)) ?_) le_rfl)
  have v := twin_varAH (M:=M) hf p q
  have w := twin_varAH (M:=M) hf t r
  have pos : 0 ≤ varAE (1:ZMod M) (twinsAG f t r) := by rw [var_expandAE];positivity
  change lossAE _ (varAE (1:ZMod M) _) (varAE (1:ZMod M) _) _ +
    2^l.length*((l.length:ℝ)*(2*((⌊τ/(16*K)*M⌋₊:ℝ)*varAE (1:ZMod M) (twinsAG f p q))/
      Fintype.card (ZMod M))) ≤ _
  unfold integrationAH
  apply add_le_add
  · unfold lossAE;gcongr
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  refine le_trans ?_ (align_costAH K M tp)
  gcongr

end Mid
end Cost
end
end AuxNiceness.C3

/- AverageAH -/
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

theorem gatherAH (w F G C : ℕ → ℝ) (B : Finset ℕ) {a b m g c e : ℝ}
    (hw : ∀ i, 0 ≤ w i) (ha : 0≤a) (hb : 0≤b)
    (hg : ∀ i, 0≤G i) (hc : ∀ i, 0≤C i)
    (hm : ∑ i ∈ range W, w i ≤ m) (hG : ∑ i ∈ range W, w i*G i ≤ g)
    (hC : ∑ i ∈ range W, w i*C i ≤ c) (hE : ∑ i ∈ B, w i ≤ e)
    (cap : ∀ i, F i ≤ 1) (good : ∀ i<W, i ∉ B → F i ≤ a*G i+b+C i) :
    ∑ i ∈ range W, w i*F i ≤ a*g+b*m+c+e := by
  have v (i : ℕ) (hi : i ∈ range W) :
      w i * F i ≤ a*(w i*G i)+b*w i+w i*C i+(if i ∈ B then w i else 0) := by
    have p := hw i
    by_cases h : i ∈ B
    · rw [ite_eq_left h]
      have := hg i;have := hc i
      exact (mul_le_of_le_one_right p (cap i)).trans (le_add_of_nonneg_left (by positivity))
    rw [ite_eq_right h,add_zero]
    linarith [mul_le_mul_of_nonneg_left (good i (mem_range.mp hi) h) p]
  refine (sum_le_sum v).trans ?_
  rw [sum_add_distrib,sum_add_distrib,sum_add_distrib,← mul_sum,← mul_sum,← sum_filter]
  exact add_le_add (add_le_add (add_le_add (mul_le_mul_of_nonneg_left hG ha)
    (mul_le_mul_of_nonneg_left hm hb)) hC)
    ((sum_le_sum_of_subset_of_nonneg (fun i hi => (mem_filter.mp hi).2)
      (fun i _ _ => hw i)).trans hE)

def denseCostAH (R W T S K N s : ℕ) (τ power : ℝ) :=
  √((16/τ)^s)*(1280*W*√power) +
    integrationAH s K τ (264/(S:ℝ)^4)*(3*W) +
    billAH R W R.sqrt T s 0 + 57600*N*W/(S:ℝ)^10

theorem integratedAH {c u j e : ℕ} [NeZero K] [NeZero M]
    (s : ScaleAC R W L J c) (ru : R=2^u) (we : W=2^e) (lj : L=2^j)
    (pp : 0<P) (hd : M=K*D) (sp : 256≤S) (tp : 0<τ) (tu : τ≤1) (ku : (K:ℝ)≤8*S^3*τ)
    (l : List (BlockAH M)) (hl : l≠[]) {f : ZMod K → ℂ} (hf : boundedAE f)
    (a X Y : ℕ → ℤ) (p q r t : ℕ → ℝ) (B : Finset ℕ)
    (hB : ∑ i ∈ B, fejAB J (diffAC (R^42) P W c x i) ≤ 57600*N*W/(S:ℝ)^10)
    (hC : (∑ i ∈ range W, fejAB J (diffAC (R^42) P W c x i)*debitAH R R.sqrt τ (a i) l 0) ≤
      billAH R W R.sqrt T l.length 0)
    (hG : (∑ i ∈ range W, fejAB J (diffAC (R^42) P W c x i)*mainAH hd f l.length (p i) (q i)) ≤
      1280*W*√(powerAE (l.length+2) f))
    (h : ∀ i<W, i ∉ B → ∀ b ∈ l, possibleAH K S R.sqrt τ (X i/M) (b.win (a i)))
    (d : ∀ i<W, i ∉ B → discAE R (slopeAF M (X i)) (slopeAF M (Y i))
      (cyclicAE M) (cyclicAE M) (264/(S:ℝ)^4)) :
    (∑ i ∈ range W, fejAB J (diffAC (R^42) P W c x i)*
      magAE R (rowAH l (a i) (X i) (Y i) f (p i) (q i) (r i) (t i))^(2^l.length)) ≤
      denseCostAH R W T S K N l.length τ (powerAE (l.length+2) f) := by
  have rp := s.aux.1
  have hp := Nat.sqrt_pos.mpr rp
  unfold denseCostAH
  refine gatherAH _ _ _ _ B (fun _ => fej_posAB _ _) (by positivity)
    (by unfold integrationAH lossAE;positivity) (fun _ => main_posAH _ _ _ _ _)
    (fun _ => debit_posAH _ _ _ _ _ _) (total_boundAG s ru we lj pp x) hG hC hB ?_ ?_
  · intro i
    exact pow_le_one₀ (by unfold magAE;positivity) (mag_capAE rp (row_capAH hf l _ _ _ _ _ _ _))
  intro i hi he
  exact pointAH rp hd sp hp tp tu ku l hl (h i hi he) (by positivity) (d i hi he) hf _ _ _ _

end Mid
end Cost
end
end AuxNiceness.C3

/- SlopeAH -/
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

def scaleAH (b : BandAB M) := M^2/(b.start*b.width)

theorem scale_eqAH (b : BandAB M) : b.start*b.width*scaleAH b = M^2 :=
  Nat.mul_div_cancel' b.fits

theorem widthAH (mp : 0<M) (b : BandAB M) : 0<b.width := by
  have u : 0 < b.start*b.width*scaleAH b := by rw [scale_eqAH];positivity
  exact Nat.pos_of_mul_pos_left (Nat.pos_of_mul_pos_right u)

def betaAH (A W x : ℕ) (b : BlockAH M) :=
  if b.band.degree=2 then squareAG A W x (scaleAH b.band) b.offset
  else cubeAG A W x (scaleAH b.band) b.offset

theorem beta_eqAH (mp : 0<A*W) (b : BlockAH (A*W)) (x i : ℕ) :
    (b.win (rootAH A x i)).slope = (b.win (rootAH A x i)).width*betaAH A W x b i := by
  have wp := Nat.pos_of_mul_pos_left mp
  have ap := Nat.pos_of_mul_pos_right mp
  have bp := b.band.pos
  have e : (b.band.start:ℝ)*b.band.width*scaleAH b.band = ((A:ℝ)*W)^2 := by
    exact_mod_cast scale_eqAH b.band
  simp only [BlockAH.win,rootAH,betaAH]
  rcases b.band.power with h|h
  · simp [h,squareAG];field_simp
    linear_combination -1*((A:ℝ)*i+x+b.offset)*e
  simp [h,cubeAG];field_simp
  linear_combination -1*((A:ℝ)*i+x+b.offset)^2*e

theorem ratiosAH {k : ℕ} (s : BaseAG R W Q U) (we : W=2^k) (b : BandAB (R^42*W)) :
    ratioAG R U (scaleAH b) := by
  obtain ⟨a,ha⟩ := s.dy
  have d : R^42*W=2^(a*42+k) := by rw [ha,we,pow_add,pow_mul]
  have p : U ∣ 2^(a*42+k) := ⟨Q,(s.eq.trans d).symm⟩
  have q : scaleAH b ∣ 2^((a*42+k)*2) := by
    rw [pow_mul,← d,← scale_eqAH b];exact dvd_mul_left _ _
  obtain ⟨_,_,e⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp p
  obtain ⟨_,_,g⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp q
  exact ratio_powAG ha e g

end Mid
end Cost
end
end AuxNiceness.C3

/- SuitableAH -/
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

def disjointAH (K U : ℕ) (b : BandAB M) :=
  b.degree=2 ∨ U*K ∣ scaleAH b ∨ scaleAH b*b.width ∣ U

def shapeAH (R W U K S : ℕ) (τ : ℝ) (b : BandAB M) :=
  (b.width:ℝ) ≤ 8*S^3*τ ∧ disjointAH K U b ∧
  W ≤ b.start ∧ ((b.degree=2 ∧ b.start ≤ W*R^44) ∨ (b.degree=3 ∧ b.start ≤ (R^42*W)^2))

def slopesAH (A W x U : ℕ) (v : ℤ) (l : List (BlockAH (A*W))) :=
  insert (cubeAG A W x U v) (l.map (betaAH A W x)).toFinset

theorem slopes_cardAH (A W x U : ℕ) (v : ℤ) (l : List (BlockAH (A*W))) :
    (slopesAH A W x U v l).card ≤ l.length+1 := by
  refine (card_insert_le _ _).trans (Nat.add_le_add_right ?_ _)
  simpa only [List.length_map] using (l.map (betaAH A W x)).toFinset_card_le

theorem possible_blockAH {e : ℕ} (we : W=2^e) {h v : ℤ} (vp : v≠0) (vb : |v|≤(R:ℤ))
    (hw : (W:ℤ) ∣ h) (hq : (Q:ℤ) ∣ h)
    {l : List (BlockAH (R^42*W))}
    (s : SceneAG R W Q U x T S H i (slopesAH (R^42) W x U v l))
    (b : BlockAH (R^42*W)) (hb : b ∈ l) (hs : shapeAH R W U K S τ b.band)
    (off : b.offset=0 ∨ b.offset=h ∨ b.offset=v ∨ b.offset=v+h) :
    possibleAH K S H τ (numeratorAG (R^42) x U 0 i/((R^42*W:ℕ):ℝ))
      (b.win (rootAH (R^42) x i)) := by
  have mp : 0<R^42*W := by rw [← s.base.eq];exact Nat.mul_pos s.base.up s.base.qp
  have g : betaAH (R^42) W x b ∈ slopesAH (R^42) W x U v l :=
    mem_insert_of_mem (List.mem_toFinset.mpr (List.mem_map.mpr ⟨b,hb,rfl⟩))
  rw [← cube_gridAG]
  refine ⟨widthAH mp b.band,hs.1,_,beta_eqAH mp b x i,?_⟩
  by_cases j : b.band.degree=2
  · simp only [betaAH,j,ite_true] at g ⊢
    exact s.square g
  simp only [betaAH,j,ite_false] at g ⊢
  have a := ratiosAH s.base we b.band
  by_cases z : b.offset=0 ∨ b.offset=h
  · rcases hs.2.1 with u|⟨d,hd⟩|⟨d,hd⟩
    · contradiction
    · exact s.lower g a (d:=K*d) (by rw [hd,mul_assoc]) (dvd_mul_right _ _)
    have dp : 0<d := Nat.pos_of_mul_pos_left (hd ▸ s.base.up : 0<scaleAH b.band*b.band.width*d)
    apply s.upper g (d:=b.band.width*d) (by rw [hd,mul_assoc]) (Nat.le_mul_of_pos_right _ dp)
    rw [s.base.clear]
    apply mul_dvd_mul_left
    rcases z with u|u
    · rw [u];exact dvd_zero _
    rw [u];exact hq
  apply s.cross g a vp vb
  apply dvd_mul_of_dvd_right
  rcases off with u|u|u|u
  · exact (z (Or.inl u)).elim
  · exact (z (Or.inr u)).elim
  · simp [u]
  simpa [u] using hw

end Mid
end Cost
end
end AuxNiceness.C3

/- DigitAH -/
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
variable [NeZero K] [NeZero M] {f : ZMod K → ℂ}

def principalAH (M K Q : ℕ) (a : ℤ) := (K:ℝ)*a^3/(M*(Q:ℝ))
def leadAH (U : ℕ) (a : ℤ) := (3:ℤ)*U*a^2

structure TargetAH (M Q K U : ℕ) (f : ZMod K → ℂ) (d : BandAB M) : Prop where
  degree : d.degree=3
  width : d.width=K
  grid : U*Q=M
  place : d.start*K=M*Q
  matchWord : ∀ a : ℤ, d.weight (a%K)=f a

variable {d : BandAB M}

omit [NeZero M] in
theorem TargetAH.cap (h : TargetAH M Q K U f d) : boundedAE f := by
  intro i
  have e := h.matchWord i.val
  simp only [Int.cast_natCast,ZMod.natCast_zmod_val] at e
  rw [← e];exact d.cap _

theorem TargetAH.single (h : TargetAH M Q K U f d) (a z : ℤ) :
    wordAG f (principalAH M K Q a) (slopeAF M (leadAH U a) z) = lineAB d a z := by
  let y := slopeAF M (leadAH U a) z
  have m := NeZero.pos M
  have k := NeZero.pos K
  have b := d.pos
  have qp : 0<Q := Nat.pos_of_mul_pos_left (h.grid.symm ▸ m : 0<U*Q)
  have e : (M:ℤ) ∣ (y.val:ℤ)-z*leadAH U a := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd];simp [y,slopeAF]
  obtain ⟨p,hp⟩ := e
  have r : (y.val:ℝ)-z*(3*U*(a:ℝ)^2) = M*(p:ℝ) := by unfold leadAH at hp;exact_mod_cast hp
  have u : (U:ℝ)*Q=M := by exact_mod_cast h.grid
  have v : (d.start:ℝ)*K=M*(Q:ℝ) := by exact_mod_cast h.place
  have t : (K:ℝ) = M*Q/(d.start:ℝ) := by rw [← v];field_simp
  have g : (y.val:ℝ)*K/M + principalAH M K Q a =
      (((a^3+3*a^2*M*z:ℤ):ℝ)/d.start)+((p*K:ℤ):ℝ) := by
    unfold principalAH;push_cast
    rw [show (y.val:ℝ) = z*(3*U*(a:ℝ)^2)+M*p by linarith,t]
    field_simp
    linear_combination 3*(a:ℝ)^2*z*u
  unfold lineAB windowAB
  rw [h.width,h.degree,h.matchWord]
  unfold wordAG
  rw [g,Int.floor_add_intCast,Int.floor_div_natCast,Int.floor_intCast]
  norm_num

theorem TargetAH.shift (g : TargetAH M Q K U f d) {h : ℤ} (hq : (Q:ℤ) ∣ h) (a z : ℤ) :
    wordAG f (principalAH M K Q (a+h)) (slopeAF M (leadAH U a) z) = lineAB d (a+h) z := by
  have e : (leadAH U (a+h):ZMod M) = (leadAH U a:ZMod M) := by
    rw [← sub_eq_zero,← Int.cast_sub,ZMod.intCast_zmod_eq_zero_iff_dvd]
    obtain ⟨q,rfl⟩ := hq
    refine ⟨3*q*(2*a+Q*q),?_⟩
    unfold leadAH
    rw [show (M:ℤ) = U*(Q:ℤ) by exact_mod_cast g.grid.symm];ring
  rw [← g.single]
  simp [slopeAF,e]

end Mid
end Cost
end
end AuxNiceness.C3

/- FourAH -/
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
variable [NeZero K] [NeZero M] {f : ZMod K → ℂ}

variable {ι : Type} [DecidableEq ι] {I : Finset ι} {d : ι → BandAB M} {k : ι}

def innerAH (I : Finset ι) (d : ι → BandAB M) (a h v z : ℤ) :=
  fourAB (fun t => wordAB I d t z) a h v

omit [DecidableEq ι] [NeZero M] in
theorem cost_innerAH (I : Finset ι) (d : ι → BandAB M)
    (y v k Y R : ℕ) (h : ℕ → ℕ) :
    magAE R (innerAH I d (Y*k+y:ℕ) (h k) v) = wordsCostAB I d R Y h k y v / R := rfl

theorem row_eqAH (hk : k ∈ I) (g : TargetAH M Q K U f (d k))
    {h : ℤ} (hq : (Q:ℤ) ∣ h) (a v : ℤ) :
    innerAH I d a h v =
      rowAH (blocksAH (I.erase k) d h v) a (leadAH U a) (leadAH U (a+v)) f
        (principalAH M K Q a) (principalAH M K Q (a+h))
        (principalAH M K Q (a+v)) (principalAH M K Q (a+v+h)) := by
  have eq (t z : ℤ) : wordAB I d t z = lineAB (d k) t z*wordAB (I.erase k) d t z :=
    (mul_prod_erase I (fun j => lineAB (d j) t z) hk).symm
  funext z
  rw [rowAH,blocks_valAH,targetAH,orbitAE]
  simp only [twinsAG,add_zero,g.single,g.shift hq,innerAH,fourAB,map_mul,
    Complex.conj_conj]
  rw [eq a,eq (a+h),eq (a+v),eq (a+v+h)]
  simp only [map_mul];ring

def rawRowAH (l : List (BlockAH M)) (U Q K : ℕ) [NeZero K] (f : ZMod K → ℂ)
    (a h v : ℤ) :=
  rowAH l a (leadAH U a) (leadAH U (a+v)) f
    (principalAH M K Q a) (principalAH M K Q (a+h))
    (principalAH M K Q (a+v)) (principalAH M K Q (a+v+h))

omit [DecidableEq ι] [NeZero M] in
theorem offsetAH (I : Finset ι) (d : ι → BandAB M) (h v : ℤ) (b : BlockAH M)
    (hb : b ∈ blocksAH I d h v) :
    (∃ j ∈ I, b.band = d j) ∧ (b.offset=0 ∨ b.offset=h ∨ b.offset=v ∨ b.offset=v+h) := by
  obtain ⟨j,hj,e⟩ := List.mem_flatMap.mp hb
  have w : j ∈ I := Finset.mem_toList.mp hj
  simp only [copiesAH,List.mem_cons,List.not_mem_nil,or_false] at e
  rcases e with rfl|rfl|rfl|rfl <;> exact ⟨⟨j,w,rfl⟩,by simp⟩

end Mid
end Cost
end
end AuxNiceness.C3

/- SetupAH -/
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

def stepAH (R Q Z : ℕ) (c : ℤ) := (R:ℤ)^39*Q*Z*c

theorem step_denAH {Z : ℕ} (r : 0<R) (e : R^42*W=R^78*Q*Z) (c : ℤ) :
    (W:ℤ) ∣ stepAH R Q Z c ∧ (Q:ℤ) ∣ stepAH R Q Z c := by
  have w : W=R^36*Q*Z := by
    apply Nat.eq_of_mul_eq_mul_left (by positivity : 0<R^42)
    rw [e];ring
  unfold stepAH;rw [w];push_cast
  exact ⟨⟨(R:ℤ)^3*c,by ring⟩,⟨(R:ℤ)^39*Z*c,by ring⟩⟩

theorem sep_baseAH {Z : ℕ} (b : BaseAG R W Q U) (e : R^42*W=R^78*Q*Z) :
    BaseAG R W (R^39*Q) (R^39*Z) := by
  have rp : 0<R := by have := b.big;omega
  have wp := b.wp
  have zp : 0<Z := Nat.pos_of_mul_pos_left (by rw [← e];positivity : 0<R^78*Q*Z)
  exact ⟨b.big,b.dy,dvd_mul_of_dvd_right b.den _,by rw [e];ring,by positivity,wp⟩

theorem num_eqAH (A x U : ℕ) (v : ℤ) (i : ℕ) :
    numeratorAG A x U v i = leadAH U (rootAH A x i+v) := rfl

theorem int_eqAH (K A M Q x : ℕ) (v : ℤ) (i : ℕ) :
    interceptAG K A M Q x v i = principalAH M K Q (rootAH A x i+v) := by
  unfold interceptAG principalAH rootAH;push_cast;rfl

structure DataAH (R W L J c P Q U S K T : ℕ) (τ : ℝ) : Prop where
  scale : ScaleAC R W L J c
  dw : ∃ e, W=2^e
  dl : ∃ j, L=2^j
  pp : 0<P
  base : BaseAG R W Q U
  sp : 256≤S
  sr : S^100≤R
  tp : 0<τ
  tu : τ≤1
  ku : (K:ℝ)≤8*S^3*τ
  kr : K≤R^2
  deg : 0<T
  small : T≤R^300
  edge : 32*T*τ ≤ 1

end Mid
end Cost
end
end AuxNiceness.C3

/- RowsAH -/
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

variable {c Z : ℕ} [NeZero K] [NeZero (R^42*W)] {f : ZMod K → ℂ}

theorem rowsAH (s : DataAH R W L J c P Q U S K T τ) (x : ℕ)
    (hd : R^42*W=K*D) (hz : R^42*W=R^78*Q*Z)
    (hf : boundedAE f) {v : ℤ} (vp : v≠0) (vb : |v|≤(R:ℤ))
    (l : List (BlockAH (R^42*W))) (hl : l≠[])
    (shape : ∀ b ∈ l, shapeAH R W U K S τ b.band)
    (off : ∀ b ∈ l, b.offset=0 ∨ b.offset=stepAH R Q Z c ∨ b.offset=v ∨ b.offset=v+stepAH R Q Z c) :
    (∑ i ∈ range W, fejAB J (diffAC (R^42) P W c x i)*
      magAE R (rawRowAH l U Q K f (rootAH (R^42) x i) (stepAH R Q Z c) v)^(2^l.length)) ≤
      denseCostAH R W T S K (l.length+1) l.length τ (powerAE (l.length+2) f) := by
  obtain ⟨u,ru⟩ := s.base.dy
  obtain ⟨e,we⟩ := s.dw
  obtain ⟨j,lj⟩ := s.dl
  let I := slopesAH (R^42) W x U v l
  obtain ⟨B,hB,good⟩ := section15AG s.scale ru we lj s.pp s.base s.sp s.sr x I
  have ex : (∑ i ∈ B, fejAB J (diffAC (R^42) P W c x i)) ≤
      57600*((l.length+1:ℕ):ℝ)*W/(S:ℝ)^10 := by
    apply hB.trans
    have t : I.card ≤ l.length+1 := slopes_cardAH _ _ _ _ _ _
    gcongr
  have tot := total_boundAG s.scale ru we lj s.pp x
  have pay := bill_boundAH s.scale s.pp x R.sqrt 0 tot s.deg s.small s.edge l
    (fun b hb => (shape b hb).2.2)
  have cp := s.scale.cp
  have cb : |(c:ℤ)| ≤ (R:ℤ)^17 := by rw [abs_of_nonneg (by positivity)];exact_mod_cast s.scale.shift
  have avg := separation_averageAG s.scale ru we lj s.pp x s.kr hd f l.length
    (sep_baseAH s.base hz) hz (by positivity : (c:ℤ)≠0) cb
  simp only [int_eqAH,add_zero] at avg
  obtain ⟨hw,hq⟩ := step_denAH s.scale.aux.1 hz (c:ℤ)
  let h := stepAH R Q Z c
  let a := rootAH (R^42) x
  unfold rawRowAH
  refine integratedAH s.scale ru we lj s.pp hd s.sp s.tp s.tu s.ku l hl hf a
    (fun i => leadAH U (a i)) (fun i => leadAH U (a i+v))
    (fun i => principalAH (R^42*W) K Q (a i)) (fun i => principalAH (R^42*W) K Q (a i+h))
    (fun i => principalAH (R^42*W) K Q (a i+v)) (fun i => principalAH (R^42*W) K Q (a i+v+h))
    B ex pay avg ?_ ?_
  · intro i hi he b hb
    have z := possible_blockAH we vp vb hw hq (good i hi he) b hb (shape b hb) (off b hb)
    simpa only [num_eqAH,add_zero] using z
  intro i hi he
  have hg : cubeAG (R^42) W x U v ∈ I := mem_insert_self _ _
  have z := (good i hi he).rectangle vp vb hg s.sp s.sr
  simpa only [num_eqAH,add_zero] using z

end Mid
end Cost
end
end AuxNiceness.C3

/- MomentAH -/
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

theorem weighted_sqAH (w f : ℕ → ℝ) (hw : ∀ i, 0≤w i) (W : ℕ) :
    (∑ i ∈ range W, w i*f i)^2 ≤ (∑ i ∈ range W, w i)*(∑ i ∈ range W, w i*(f i)^2) := by
  have z := sum_mul_sq_le_sq_mul_sq (range W) (fun i => √(w i)) (fun i => √(w i)*f i)
  simpa only [← mul_assoc,← pow_two,mul_pow,Real.sq_sqrt (hw _)] using z

theorem lower_momentAH (w f : ℕ → ℝ) (hw : ∀ i, 0≤w i) {B δ : ℝ} (hp : 0≤B) (hd : 0≤δ)
    (hm : ∑ i ∈ range W, w i ≤ B) (n : ℕ)
    (h : ∑ i ∈ range W, w i*(f i)^(2^n) ≤ B*δ^(2^n)) :
    ∑ i ∈ range W, w i*f i ≤ B*δ := by
  induction n generalizing f δ with
  | zero => simpa using h
  | succ n ih =>
    simp only [pow_succ' 2 n,pow_mul] at h
    have a := ih (fun i => f i^2) (sq_nonneg δ) h
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow,pow_two B,mul_assoc]
    exact (weighted_sqAH w f hw W).trans (mul_le_mul hm a
      (sum_nonneg fun _ _ => mul_nonneg (hw _) (sq_nonneg _)) hp)

def passesAH (R W T S K s : ℕ) (τ δ power : ℝ) :=
  denseCostAH R W T S K (s+1) s τ power ≤ 3*W*(δ/3)^(2^s)

variable {ι : Type} [DecidableEq ι] {c Z : ℕ} [NeZero K] [NeZero M]
    {I : Finset ι} {k : ι} {f : ZMod K → ℂ} {δ : ℝ}

theorem progressionAH (s : DataAH R W L J c P Q U S K T τ) (x : ℕ)
    (m : M=R^42*W) (hd : M=K*D) (hz : M=R^78*Q*Z)
    (d : ι → BandAB M) (hk : k∈I) (ne : 0<(I.erase k).card)
    (g : TargetAH M Q K U f (d k))
    (sh : ∀ j ∈ I.erase k, shapeAH R W U K S τ (d j))
    {v : ℤ} (vp : v≠0) (vb : |v|≤(R:ℤ)) (dp : 0≤δ)
    (pass : passesAH R W T S K (4*(I.erase k).card) τ δ
      (powerAE (4*(I.erase k).card+2) f)) :
    (∑ i ∈ range W, fejAB J (diffAC (R^42) P W c x i)*
      magAE R (innerAH I d (rootAH (R^42) x i) (stepAH R Q Z c) v)) ≤ δ*W := by
  subst M
  let l := blocksAH (I.erase k) d (stepAH R Q Z c) v
  have len : l.length=4*(I.erase k).card := blocks_lengthAH _ _ _ _
  have hl : l≠[] := by intro e;rw [e,List.length_nil] at len;omega
  have eq (i : ℕ) : innerAH I d (rootAH (R^42) x i) (stepAH R Q Z c) v =
      rawRowAH l U Q K f (rootAH (R^42) x i) (stepAH R Q Z c) v :=
    row_eqAH hk g (step_denAH s.scale.aux.1 hz (c:ℤ)).2 _ _
  simp_rw [eq]
  have a := rowsAH s x hd hz g.cap vp vb l hl (by
    intro b hb
    obtain ⟨⟨j,hj,u⟩,_⟩ := offsetAH _ _ _ _ _ hb
    rw [u];exact sh j hj) (fun b hb => (offsetAH _ _ _ _ _ hb).2)
  obtain ⟨_,ru⟩ := s.base.dy
  obtain ⟨_,we⟩ := s.dw
  obtain ⟨_,lj⟩ := s.dl
  rw [← len] at pass
  refine le_trans ?_ (le_of_eq (show 3*(W:ℝ)*(δ/3) = δ*W by ring))
  exact lower_momentAH _ _ (fun _ => fej_posAB _ _) (by positivity) (by positivity)
    (total_boundAG s.scale ru we lj s.pp x) l.length (a.trans pass)

end Mid
end Cost
end
end AuxNiceness.C3

/- ReindexAH -/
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

variable {ι : Type} [DecidableEq ι] {I : Finset ι} {k : ι} {Z : ℕ} [NeZero K]
    {f : ZMod K → ℂ} {δ : ℝ}

theorem weight_bridgeAH [NeZero (Y*N)] (yp : 224≤Y) (yr : Y^2≤R)
    (yb : Y*B=R^42) (nw : N=B*W) (pp : P=R^3*W)
    (hd : Y*N=K*D) (hz : Y*N=R^78*Q*Z)
    (data : ∀ c, 0<c → c≤R^17 → DataAH R W L (R^4) c P Q U S K T τ)
    (d : ι → BandAB (Y*N)) (hk : k∈I) (ne : 0<(I.erase k).card)
    (g : TargetAH (Y*N) Q K U f (d k))
    (sh : ∀ j ∈ I.erase k, shapeAH R W U K S τ (d j))
    (dp : 0≤δ) (pass : passesAH R W T S K (4*(I.erase k).card) τ δ
      (powerAE (4*(I.erase k).card+2) f))
    {m : ℕ → ℕ} (hm : GoodAB Y B (R^12) m) {a : ℕ} (ap : 0<a) (au : a<R^4*Y)
    {v : ℕ} (vp : 0<v) (vu : v<Y) :
    let h := heightAB P B m a
    let w := omegaAB (R^4) Y (cubePhaseAB ((Y*N)^2*R^3)) h
    weightedWordsAB I d R w h v ≤ δ*(Y*N*R:ℝ) := by
  intro h w
  have z : Y*N=R^42*W := by rw [nw,← mul_assoc,yb]
  have rp : 0<R := vp.trans (vu.trans_le ((Nat.le_self_pow (by decide : 2≠0) Y).trans yr))
  have pn : P=R^39*Q*Z := by
    apply Nat.eq_of_mul_eq_mul_left (by positivity : 0<R^39)
    rw [pp];rw [show R^39*(R^3*W)=R^42*W by ring,← z,hz];ring
  have eq : (Y*N)^2*R^3=(R^42)^2*P*W := by rw [z,pp];ring
  have vr : |(v:ℤ)|≤R := by
    rw [abs_of_nonneg (by positivity)]
    exact_mod_cast vu.le.trans ((Nat.le_self_pow (by decide : 2≠0) Y).trans yr)
  have point (j y : ℕ) (hj : j ∈ range B) :
      (∑ i ∈ range W, w (B*i+j) y*wordsCostAB I d R Y h (B*i+j) y v) ≤ δ*W*R := by
    obtain ⟨cp,cu⟩ := shift_sizeAB yp yr hm ap au j
    have b := progressionAH (data _ cp cu) (Y*j+y) z hd hz d hk ne g sh
      (by positivity : (v:ℤ)≠0) vr dp pass
    have h1 (i : ℕ) : h (B*i+j)=P*(m j*a) := by
      unfold h heightAB;rw [add_comm (B*i),Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (mem_range.mp hj)]
    have h2 (i : ℕ) : Y*(B*i+j)+y=R^42*i+(Y*j+y) := by rw [← yb];ring
    have e (i : ℕ) : w (B*i+j) y = fejAB (R^4) (diffAC (R^42) P W (m j*a) (Y*j+y) i) := by
      unfold w omegaAB kernelAB;rw [eq,h1,h2];rfl
    have a1 : (P*(m j*a):ℕ) = (R^39*Q*Z)*(m j*a) := by rw [pn]
    apply (div_le_iff₀ (by positivity : (0:ℝ)<R)).mp
    refine le_trans (le_of_eq ?_) b
    simp only [div_eq_mul_inv,sum_mul]
    apply sum_congr rfl;intro i _
    rw [e,mul_assoc,← div_eq_mul_inv,← cost_innerAH,h1,h2,a1]
    simp only [stepAH,rootAH,Nat.cast_add,Nat.cast_mul,Nat.cast_pow]
  let F (j : ℕ) := ∑ y ∈ range Y, w j y*wordsCostAB I d R Y h j y v
  change (∑ j ∈ range N, F j) ≤ _
  rw [nw,real_blocks,sum_comm]
  have t := sum_le_sum (s:=range B) (fun j hj => sum_le_sum (s:=range Y) (fun y _ => point j y hj))
  refine le_trans (le_of_eq ?_) (t.trans (le_of_eq (by simp only [sum_const,nsmul_eq_mul,card_range,Nat.cast_mul];ring)))
  exact sum_congr rfl (fun _ _ => sum_comm)

end Mid
end Cost
end
end AuxNiceness.C3

/- DenseAH -/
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
set_option exponentiation.threshold 33000

variable {ι : Type} [DecidableEq ι] {I : Finset ι} {k : ι} {Z : ℕ} [NeZero K]
    {f : ZMod K → ℂ} {δ : ℝ}

def unpowerAH : ℕ → ℝ → ℝ
  | 0,a => a
  | n+1,a => √(unpowerAH n a)

theorem unpower_posAH {a : ℝ} (ha : 0≤a) (n : ℕ) : 0 ≤ unpowerAH n a := by
  cases n with
  | zero => exact ha
  | succ n => exact Real.sqrt_nonneg _

theorem unpower_eqAH {a : ℝ} (ha : 0≤a) (n : ℕ) : (unpowerAH n a)^(2^n) = a := by
  induction n with
  | zero => simp [unpowerAH]
  | succ n ih =>
    rw [unpowerAH,pow_succ' 2 n,pow_mul,Real.sq_sqrt (unpower_posAH ha n),ih]

def rateAH (R W T S K s : ℕ) (τ power : ℝ) :=
  3*unpowerAH s (denseCostAH R W T S K (s+1) s τ power/(3*W))

theorem rate_passAH (wp : 0<W) (tp : 0<τ) (R T S K s : ℕ) (power : ℝ) :
    0 ≤ rateAH R W T S K s τ power ∧
      passesAH R W T S K s τ (rateAH R W T S K s τ power) power := by
  have z : 0≤denseCostAH R W T S K (s+1) s τ power/(3*W) := by
    unfold denseCostAH integrationAH lossAE billAH feeAH
    positivity
  unfold rateAH passesAH
  constructor
  · exact mul_nonneg (by norm_num) (unpower_posAH z _)
  rw [mul_div_cancel_left₀ _ (by norm_num : (3:ℝ)≠0),unpower_eqAH z]
  exact le_of_eq (by field_simp)

theorem denseAH [NeZero (Y*N)] (yp : 224≤Y) (yr : Y^2≤R) (vp : 0<V)
    (yb : Y*B=R^42) (nw : N=B*V*R^39) (wv : W=V*R^39)
    (room : R^32032≤W) (dw : ∃ e, W=2^e)
    (base : BaseAG R W Q U) (hd : Y*N=K*D) (hz : Y*N=R^78*Q*Z)
    (sp : 256≤S) (sr : S^100≤R) (tp : 0<τ) (tu : τ≤1) (ku : (K:ℝ)≤8*S^3*τ)
    (kr : K≤R^2) (deg : 0<T) (small : T≤R^300) (edge : 32*T*τ≤1)
    (d : ι → BandAB (Y*N)) (hk : k∈I) (ne : 0<(I.erase k).card)
    (g : TargetAH (Y*N) Q K U f (d k))
    (sh : ∀ j ∈ I.erase k, shapeAH R W U K S τ (d j))
    (Z₀ U₀ F : ℕ → ℂ) (hZ : ∀ i, ‖Z₀ i‖≤1) (hU : ∀ i, ‖U₀ i‖≤1) (hF : ∀ i, ‖F i‖≤1) (ξ : ℝ) :
    let s := 4*(I.erase k).card
    let δ := rateAH R W T S K s τ (powerAE (s+2) f)
    ‖inputAB (Y:=Y) (K:=N) I d R (R^42*V) (R^3) Z₀ U₀ F ξ‖ ≤
      2*Y*(jumpsY (Y*N*R) Z₀).card+(Y*N*R:ℝ)*finalRateAB Y δ := by
  intro s δ
  have rp : 0<R := by have := base.big;omega
  have big : R^80 ≤ V*R^39 := by
    rw [← wv];exact (Nat.pow_le_pow_right rp (by decide : 80≤32032)).trans room
  obtain ⟨m,hm,h⟩ := section11_finalAB I d yp yr vp yb nw big
  obtain ⟨dp,pa⟩ := rate_passAH base.wp tp R T S K s (powerAE (s+2) f)
  refine h δ dp ?_ Z₀ U₀ F hZ hU hF ξ
  intro a ap au h' w v vpos vu
  have data (c : ℕ) (cp : 0<c) (cu : c≤R^17) :
      DataAH R W (R^2002) (R^4) c (R^42*V) Q U S K T τ := by
    obtain ⟨u,ru⟩ := base.dy
    exact ⟨actual_scaleAC base.big room (by positivity) cp (Nat.pow_le_pow_right rp (by decide)) cu,
      dw,⟨u*2002,by rw [ru,pow_mul]⟩,by positivity,base,sp,sr,tp,tu,ku,kr,deg,small,edge⟩
  exact weight_bridgeAH yp yr yb (by rw [nw,wv,mul_assoc]) (by rw [wv];ring)
    hd hz data d hk ne g sh dp pa hm ap au vpos vu

end Mid
end Cost
end
end AuxNiceness.C3
















































