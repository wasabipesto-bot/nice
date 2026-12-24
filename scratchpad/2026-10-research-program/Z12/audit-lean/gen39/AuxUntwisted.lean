import AuxShear

/- LineAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

def trackAA (I : Finset ToneW) (a : ToneW → ℂ) : SeriesW ToneW := ⟨I,id,a⟩
def partAA (B T v : ℕ) (I : Finset ToneW) (p : ToneW) (z : ℤ × ℤ) :=
  (fiberZ B T v I p).filter (fun i => (i.2.k,i.2.l)=z)

theorem part_injAA (h : 0 < B/T) (I : Finset ToneW) (p : ToneW) (z : ℤ × ℤ) (v : ℕ) :
    Set.InjOn (fun i : ToneW × ToneW => i.2.a) (partAA B T v I p z) := by
  rintro ⟨⟨a,k,l⟩,⟨b,c,d⟩⟩ hi ⟨⟨x,y,w⟩,⟨u,m,n⟩⟩ hj e
  have j := (mem_filter.mp (mem_filter.mp hi).1).2.trans (mem_filter.mp (mem_filter.mp hj).1).2.symm
  have t := (mem_filter.mp hi).2.trans (mem_filter.mp hj).2.symm
  simp only [Prod.mk.injEq] at t
  obtain ⟨rfl,rfl⟩ := t
  change b=u at e
  subst u
  simp only [indexZ,ToneW.mk.injEq,sub_left_inj] at j
  have r := mul_left_cancel₀ (by exact_mod_cast h.ne' : ((B/T:ℕ):ℤ) ≠ 0) j.1
  simp_all

theorem line_roomAA (sc : Scale N B T Q W E) (hd : 0 < B/T) (hv : 2*v ≤ T)
    (hi : I ⊆ baseZ B T E) (p : ToneW) (z : ℤ × ℤ) :
    let S := partAA B T v I p z
    (∀ i ∈ S, 16*|(↑i.2.a:ℝ)| *↑(2*v:ℕ)*S.card ≤ ↑(N*T:ℕ)) ∧
    Set.InjOn (fun i : ToneW × ToneW => modW (N*T) (-i.2.a)) S := by
  intro S
  have w : (24:ℝ) ≤ W := by exact_mod_cast sc.wp
  have e : 1 ≤ E := by linarith [sc.large]
  have tw : (T:ℝ) ≤ W := by exact_mod_cast sc.t
  have j : (degS T E:ℝ) ≤ (W:ℝ)^3 := by
    have ep : 0 < E := by linarith
    have b := (pow_le_pow_right₀ e (by decide : 8 ≤ 100000)).trans sc.slack
    apply (Nat.floor_le (by positivity : 0 ≤ (T:ℝ)^2*E^8)).trans
    rw [pow_succ (W:ℝ) 2];gcongr
  have a (i) (h : i ∈ S) : |(i.2.a:ℝ)| ≤ (W:ℝ)^3 :=
    (tones_memZ.mp (hi (mem_product.mp (mem_filter.mp (mem_filter.mp h).1).1).2)).1.trans j
  have c : (S.card:ℝ) ≤ 3*(W:ℝ)^3 := by
    apply le_trans _ (width_card (by nlinarith [one_le_pow₀ (by linarith : (1:ℝ) ≤ W) (n:=3)] : (1:ℝ) ≤ (W:ℝ)^3))
    exact Nat.cast_le.mpr (card_le_card_of_injOn _ (fun i h => width_mem.mpr (a i h)) (part_injAA hd I p z v))
  have n : (W:ℝ)^9 ≤ ↑(N*T:ℕ) := by
    have h := sc.realfit (i:=0) (j:=9) (by decide) (by decide)
    rw [pow_zero,one_mul] at h
    exact h.trans (Nat.cast_le.mpr (Nat.le_mul_of_pos_right _ sc.tp))
  constructor
  · intro i h
    have g : (↑(2*v:ℕ):ℝ) ≤ W := by exact_mod_cast hv.trans sc.t
    calc
      _ ≤ 16*(W:ℝ)^3*W*(3*W^3:ℝ) := by gcongr;exact a i h
      _ = 48*(W:ℝ)^7 := by ring
      _ ≤ (W:ℝ)^2*W^7 := mul_le_mul_of_nonneg_right (by nlinarith) (by positivity)
      _ ≤ _ := by rw [← pow_add];exact n
  intro i h k l m
  apply part_injAA hd I p z v h l
  apply neg_injective
  apply mod_injL _ m
  simp only [Int.cast_neg,abs_neg]
  have b := pow_le_pow_right₀ (by linarith : (1:ℝ) ≤ W) (by decide : 4 ≤ 9)
  rw [pow_succ (W:ℝ) 3] at b
  linarith only [n,b,a i h,a k l,mul_lt_mul_of_pos_left (by linarith : (2:ℝ) < W)
    (by positivity : 0 < (W:ℝ)^3)]

end Mid
end Cost
end
end AuxNiceness.C3

/- SliceAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

theorem lineAA (sc : Scale N B T Q W E) (hd : 0 < B/T) (hv : 2*v ≤ T)
    (hi : I ⊆ baseZ B T E) (p : ToneW) (z : ℤ × ℤ) (a : ToneW → ℂ)
    (hC : (T:ℝ) ≤ v*C) :
    ∑ n ∈ range N, ‖partialZ N B T v (partAA B T v I p z) a n‖^2 ≤
      (4*N*C)*∑ i ∈ partAA B T v I p z, pairWeightV (trackAA I a) i := by
  let s := partAA B T v I p z
  let w := fun i : ToneW × ToneW => -i.2.a
  have t := sc.tp
  have m := sc.np
  have vp : 0 < v := Nat.pos_of_ne_zero (by
    intro h;rw [h,Nat.cast_zero,zero_mul] at hC;exact (by positivity : (0:ℝ)<T).not_ge hC)
  have he (n : ℕ) : ‖partialZ N B T v s a n‖ = ‖lineV (N*T) s w (coeffZ a) (2*v*n)‖ := by
    let r := phaseZ B T v (n/(N:ℝ)) ⟨0,z.1,z.2⟩
    conv => rhs;rw [← one_mul ‖_‖,← turn_norm r,← norm_mul,lineV,mul_sum]
    congr 1
    apply sum_congr rfl;intro i h
    rw [mul_left_comm,← turn_add]
    congr 2
    simp only [r,w,phaseZ,← (mem_filter.mp h).2]
    push_cast;ring
  have d : 2*v*N ≤ N*T := by rw [mul_comm];exact Nat.mul_le_mul_left N hv
  obtain ⟨u,l⟩ := line_roomAA sc hd hv hi p z
  have q := sampled_line (by positivity : 0 < N*T) d s w (coeffZ a)
    (fun i h => by simp only [w,Int.cast_neg,abs_neg]; exact u i h) l
  have x : (0:ℝ) < ↑(2*v:ℕ) := by positivity
  apply le_of_mul_le_mul_left _ x
  simp_rw [show partAA B T v I p z = s from rfl,he]
  apply q.trans
  simp only [coeffZ,norm_mul,Complex.norm_conj,mul_pow,pairWeightV,trackAA]
  rw [← mul_assoc]
  apply mul_le_mul_of_nonneg_right _ (sum_nonneg fun _ _ => by positivity)
  push_cast
  linarith only [mul_le_mul_of_nonneg_left hC (Nat.cast_nonneg (α:=ℝ) N),
    show 0 ≤ (N:ℝ)*T by positivity]

def sliceAA (N B T v : ℕ) (I : Finset ToneW) (a : ToneW → ℂ) (p : ToneW) :=
  ∑ n ∈ range N, ‖groupZ N B T v I a n p‖^2

theorem slicedAA (sc : Scale N B T Q W E) (hd : 0 < B/T) (hv : 2*v ≤ T)
    (hi : I ⊆ baseZ B T E) (ha : ∀ i ∈ I, a i ≠ 0)
    (hs : ∑ i ∈ I, ‖a i‖^2 ≤ 1) (hC : (T:ℝ) ≤ v*C) (p : ToneW) :
    sliceAA N B T v I a p ≤ 4*N*C * ∑ i ∈ fiberZ B T v I p, costL (trackAA I a) i := by
  let g := trackAA I a
  have hw := mass_posL (f:=g) ha
  have hm : ∀ i ∈ fiberZ B T v I p, tagL g i.2 ∈ tagsL g := fun i h =>
    mem_image_of_mem _ (mem_product.mp (mem_filter.mp h).1).2
  let z := fun n t => partialZ N B T v (partAA B T v I p t) a n
  have hz (n) : groupZ N B T v I a n p = ∑ t ∈ tagsL g, z n t :=
    (sum_fiberwise_of_maps_to hm (fun i => coeffZ a i * turnZ (phaseZ B T v (n/(N:ℝ)) i.2))).symm
  unfold sliceAA
  simp_rw [hz]
  apply (sum_le_sum (s:=range N) fun n _ =>
    weightedL _ _ hw ((mass_sumL g).le.trans hs) (z n)).trans
  rw [sum_comm,← sum_fiberwise_of_maps_to hm (costL (trackAA I a)),mul_sum]
  apply sum_le_sum;intro t ht
  simp only [div_eq_mul_inv,← sum_mul]
  apply (mul_le_mul_of_nonneg_right (lineAA sc hd hv hi p t a hC) (inv_nonneg.mpr (hw t ht).le)).trans
  rw [mul_assoc,mul_comm (∑ i ∈ partAA B T v I p t, pairWeightV (trackAA I a) i),mul_sum]
  apply le_of_eq; congr 1
  apply sum_congr rfl;intro i h
  unfold costL normL pairWeightV
  have l : tagL (trackAA I a) i.2=t := (mem_filter.mp h).2
  rw [l];unfold g;ring

end Mid
end Cost
end
end AuxNiceness.C3

/- ChargeAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

def liveAA (B T R : ℕ) (i : ToneW × ToneW) :=
  (↑(B*T:ℕ):ℤ) ∣ 6*(i.1.k-i.2.k)*R^2 ∧ i.1.l=i.2.l

def billAA (B T R v : ℕ) (I : Finset ToneW) (a : ToneW → ℂ) :=
  ∑ i ∈ (I ×ˢ I).filter (fun i => keepZ (B*T) R (indexZ B T v i)), costL (trackAA I a) i

theorem rowAA (hb : 0 < B) (ht : 0 < T) (hr : 0 < R) (hi : I ⊆ baseZ B T E)
    (hp : p ∈ I) (a : ToneW → ℂ) :
    ∑ q ∈ I.filter (fun q => liveAA B T R (p,q)), normL (trackAA I a) q ≤
      ((binsZ R E).card:ℝ) := by
  let S := I.filter (fun q => liveAA B T R (p,q))
  let g := fun q => keyZ B T R (p,q)
  have h : ∀ q ∈ S, g q ∈ binsZ R E := fun q h =>
    key_memZ hb ht (mem_product.mpr ⟨hi hp,hi (mem_filter.mp h).1⟩) R
  rw [← sum_fiberwise_of_maps_to h]
  apply le_trans (b:=∑ _ ∈ binsZ R E, (1:ℝ))
  · apply sum_le_sum;intro z _
    let U := S.filter (fun q => g q=z)
    by_cases b : U.Nonempty
    · obtain ⟨q,hq⟩ := b
      apply norm_sumL _ U (fun _ w => (mem_filter.mp (mem_filter.mp w).1).1) (q.k,q.l)
      intro i w
      obtain ⟨c,d⟩ := mem_filter.mp w
      obtain ⟨l,m⟩ := mem_filter.mp hq
      obtain ⟨x,y⟩ := (mem_filter.mp c).2
      obtain ⟨j,k⟩ := (mem_filter.mp l).2
      have e := bin_eqZ (dvd_sub x j) (congrArg Prod.fst (d.trans m.symm))
      have u := mul_right_cancel₀ (by positivity : (R:ℤ)^2 ≠ 0) e
      change (i.k,i.l)=(q.k,q.l)
      simp only [Prod.mk.injEq];dsimp at u y k;omega
    change ∑ i ∈ U, _ ≤ _
    simp [not_nonempty_iff_eq_empty.mp b]
  simp

theorem bill_boundAA (hm : B*T=2^e) (ht : T=2^t) (hr : 0 < R)
    (hi : I ⊆ baseZ B T E) (hk : ∀ i ∈ I, ¬ (B:ℤ) ∣ i.k)
    (hs : ∑ i ∈ I, ‖a i‖^2 ≤ 1) (Y : ℕ) :
    ∑ v ∈ range Y, billAA B T R v I a ≤
      ((12*R^3*Y/T+1:ℕ):ℝ)*(binsZ R E).card := by
  have m : 0 < B*T := by rw [hm];positivity
  have hb : 0 < B := Nat.pos_of_ne_zero (by intro h;rw [h,zero_mul] at m;omega)
  have tp : 0 < T := by rw [ht];positivity
  let S := (I ×ˢ I).filter (liveAA B T R)
  have z : ∑ i ∈ S, costL (trackAA I a) i ≤ ((binsZ R E).card:ℝ) := by
    unfold S;rw [sum_filter,sum_product]
    apply le_trans (b:=∑ i ∈ I, ‖a i‖^2 * ((binsZ R E).card:ℝ))
    · apply sum_le_sum;intro i h
      rw [← sum_filter];simp only [costL,← mul_sum]
      exact mul_le_mul_of_nonneg_left (rowAA hb tp hr hi h a) (sq_nonneg _)
    rw [← sum_mul];exact mul_le_of_le_one_left (by positivity) hs
  have l (v) : billAA B T R v I a =
      ∑ i ∈ S.filter (fun i => keepZ (B*T) R (indexZ B T v i)), costL (trackAA I a) i := by
    apply sum_congr _ (fun _ _ => rfl)
    ext i; simp only [S,mem_filter]
    exact ⟨fun h => ⟨⟨h.1,(retained_shapeZ h.2).2.1,(retained_shapeZ h.2).1⟩,h.2⟩,
      fun h => ⟨h.1.1,h.2⟩⟩
  apply le_trans _ (mul_le_mul_of_nonneg_left z (Nat.cast_nonneg (12*R^3*Y/T+1)))
  simp_rw [l]
  conv => lhs;arg 2;ext;rw [sum_filter]
  rw [sum_comm,mul_sum]
  apply sum_le_sum;intro i h
  rw [← sum_filter,sum_const,nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (low_shiftsZ hm ht hr i.1
    (hk i.2 (mem_product.mp (mem_filter.mp h).1).2) Y)) (cost_nnL _ _)

end Mid
end Cost
end
end AuxNiceness.C3

/- SavedAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

theorem correlationAA (c : ℕ → ℂ) (hn : N=P*T) (hu : u < T) :
    ‖∑ n ∈ range (P*(T-u)), c n * cc (c (n+P*u))‖ ≤
      ∑ n ∈ range N, ‖c n‖^2 := by
  apply (norm_sum_le _ _).trans
  have d : ∑ n ∈ range (P*(T-u)), ‖c (n+P*u)‖^2 ≤ ∑ n ∈ range N, ‖c n‖^2 := by
    apply interval_cap (e:=fun n => ‖c n‖^2) (fun _ => sq_nonneg _)
    rw [← mul_add,Nat.add_sub_of_le hu.le,hn]
  have b : ∑ n ∈ range (P*(T-u)), ‖c n‖^2 ≤ ∑ n ∈ range N, ‖c n‖^2 :=
    sum_le_sum_of_subset_of_nonneg (range_mono (by rw [hn];exact Nat.mul_le_mul_left _ (Nat.sub_le _ _)))
      (fun _ _ _ => sq_nonneg _)
  apply le_of_mul_le_mul_left _ (by norm_num : (0:ℝ)<2)
  rw [mul_sum,two_mul]
  apply le_trans _ (add_le_add b d)
  rw [← sum_add_distrib]
  apply sum_le_sum;intro n _
  rw [norm_mul,Complex.norm_conj]
  nlinarith [sq_nonneg (‖c n‖-‖c (n+P*u)‖)]

theorem savedAA (sc : Scale N B T Q W E) (hn : N=P*T) (hd : 0 < B/T)
    (hv : 2*v ≤ T) (hi : I ⊆ baseZ B T E) (ha : ∀ i ∈ I, a i ≠ 0)
    (hs : ∑ i ∈ I, ‖a i‖^2 ≤ 1) (hC : (T:ℝ) ≤ v*C) (R : ℕ) :
    savedZ P T (B*T) (B/T^2) R (groupZ N B T v I a) (indicesZ B T v I) ≤
      T * (4*N*C*billAA B T R v I a) := by
  let S := (indicesZ B T v I).filter (keepZ (B*T) R)
  let U := (I ×ˢ I).filter (fun i => keepZ (B*T) R (indexZ B T v i))
  have m : ∀ i ∈ U, indexZ B T v i ∈ S := fun i h =>
    mem_filter.mpr ⟨mem_image_of_mem _ (mem_filter.mp h).1,(mem_filter.mp h).2⟩
  apply (retain_capZ (Nat.mul_pos sc.bp sc.tp) _ _ _ _ _).trans
  rw [billAA,← sum_fiberwise_of_maps_to m,mul_sum,mul_sum]
  apply sum_le_sum;intro p hp
  have eq : U.filter (fun i => indexZ B T v i=p) = fiberZ B T v I p := by
    ext i; simp only [U,fiberZ,mem_filter]
    exact ⟨fun h => ⟨h.1.1,h.2⟩,fun h => ⟨⟨h.1,h.2.symm ▸ (mem_filter.mp hp).2⟩,h.2⟩⟩
  rw [eq]
  apply le_trans (b:=∑ _ ∈ range T, sliceAA N B T v I a p)
  · exact sum_le_sum fun u hu => correlationAA (fun n => groupZ N B T v I a n p) hn (mem_range.mp hu)
  rw [sum_const,card_range,nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_left (slicedAA sc hd hv hi ha hs hC p) (Nat.cast_nonneg T)

theorem low_totalAA (sc : Scale N B T Q W E) (hn : N=P*T) (hd : 0 < B/T)
    (hm : B*T=2^e) (ht : T=2^t) (hr : 0 < R)
    (hi : I ⊆ baseZ B T E) (ha : ∀ i ∈ I, a i ≠ 0)
    (hk : ∀ i ∈ I, ¬ (B:ℤ) ∣ i.k)
    (hf : ∀ z, ‖f z‖ ≤ 1) (he : ∀ z, f z = ∑ p ∈ I, a p * waveX p z)
    (hy : 2*Y ≤ T) (hc : 0 < C) (hj : (T:ℝ) ≤ J*C) :
    retained_sumZ P N B T Y R I a ≤
      (Y:ℝ)*J*(T*(N:ℝ))+Y*(T*(4*N*C*(((12*R^3*Y/T+1:ℕ):ℝ)*(binsZ R E).card))) := by
  have hs : ∑ p ∈ I, ‖a p‖^2 ≤ 1 := by
    simpa using bounded_energyZ (I:=I) (a:=a) (fun _ h => tones_memZ.mp (hi h))
      (C:=1) (fun z => by rw [← he];apply hf)
  let g := fun v => savedZ P T (B*T) (B/T^2) R (groupZ N B T v I a) (indicesZ B T v I)
  have b (v) (hv : v ∈ range Y) : ((Y-v:ℕ):ℝ)*g v ≤
      (if v < J then (Y:ℝ)*(T*N:ℝ) else 0) + Y*(T*(4*N*C*billAA B T R v I a)) := by
    have c : ((Y-v:ℕ):ℝ) ≤ Y := Nat.cast_le.mpr (Nat.sub_le _ _)
    have d : 0 ≤ billAA B T R v I a := sum_nonneg (fun _ _ => cost_nnL _ _)
    by_cases h : v < J
    · rw [ite_eq_left h]
      have x := group_readyZ (fun _ w => tones_memZ.mp (hi w)) hf he (mem_range.mp hv).le N B T
      have w := saved_capZ x (Nat.mul_pos sc.bp sc.tp) P T (B/T^2) R
      rw [← hn] at w
      apply le_add_of_le_of_nonneg _ (by positivity)
      exact (mul_le_mul_of_nonneg_left w (by positivity)).trans (mul_le_mul_of_nonneg_right c (by positivity))
    rw [ite_eq_right h,zero_add]
    have vv := mem_range.mp hv
    have z := savedAA sc hn hd (by omega : 2*v ≤ T) hi ha hs
      (hj.trans (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (le_of_not_gt h)) hc.le)) R
    exact (mul_le_mul_of_nonneg_left z (by positivity)).trans (mul_le_mul_of_nonneg_right c (by positivity))
  apply (sum_le_sum b).trans
  rw [sum_add_distrib,← sum_filter,sum_const,nsmul_eq_mul,← mul_sum,← mul_sum,← mul_sum]
  apply add_le_add
  · have h : ((range Y).filter (fun v => v < J)).card ≤ J :=
      (card_le_card (show (range Y).filter (fun v => v < J) ⊆ range J from
        fun _ w => mem_range.mpr (mem_filter.mp w).2)).trans (card_range J).le
    exact (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr h) (by positivity : 0 ≤ (Y:ℝ)*(T*N:ℝ))).trans (by right;ring)
  have h := bill_boundAA hm ht hr hi hk hs Y
  gcongr

end Mid
end Cost
end
end AuxNiceness.C3

/- LowAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

def lowerAA (B T : ℕ) (F : Test) : Test := fun i j k => lowPart B T F i j k / 2
theorem lower_readyAA (hb : 0 < B) (T : ℕ) (hf : ∀ i j k, ‖F i j k‖ ≤ 1) :
    (∀ i j k, ‖lowerAA B T F i j k‖ ≤ 1) ∧
    (∀ i j r, r < T → ∑ b ∈ range B, lowerAA B T F i (r+T*b) j = 0) := by
  constructor
  · intro i j k
    rw [lowerAA,norm_div];norm_num
    linarith [(centered_bounds B T F hf i j k).1]
  intro i j r h
  simp only [lowerAA,div_eq_mul_inv,← sum_mul,low_center hb F i j r h,zero_mul]

theorem comparison_lowAA (sc : Scale N B T Q W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1)
    (hc : ∀ i j r, r < T → ∑ b ∈ range B, F i (r+T*b) j = 0)
    (hy : 2*Y ≤ T) (yp : 0 < Y) (hp : Y ≤ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (U₀ Z : ℕ → ℂ) (ha : ∀ i, ‖U₀ i‖ ≤ 1) (hz : ∀ i, ‖Z i‖ ≤ 1)
    (hm : B*T=2^e) (ht : T=2^t) (hr : R=2^r) (hRT : R ∣ T)
    (hr' : (R:ℝ) ≤ E^33) (hY : (Y:ℝ)*E^1799 ≤ T)
    (hj : 0 < J) (hJ : J^2 ≤ R) :
    (lossFreeY P N B T Y E F U₀ Z*Y)^4 ≤
        ((P:ℝ)*Y)^2 * (P*(T*T:ℝ)*
          (4*((Y:ℝ)*⌈(T:ℝ)/E^1811⌉₊*(T*(N:ℝ))+
            Y*(T*(4*N*E^1811*(((12*R^3*Y/T+1:ℕ):ℝ)*(binsZ R E).card)))
            + (Y:ℝ)^2*(5*T*N/(2*J:ℝ)) + Y*(T:ℝ)*Y*(5*N/E^50+2*Y)))) := by
  have b := sc.bp
  have t := sc.tp
  have d := Nat.le_of_dvd b htb
  have hd := Nat.div_pos (Nat.le_of_dvd b (dvd_trans (dvd_pow_self T (by decide : 2 ≠ 0)) htb)) t
  have ep : 0 < E := by linarith
  have np := sc.np
  have h : ∃ a : ToneW → ℂ, ∀ z, modelY N B T E F z =
      ∑ p ∈ baseZ B T E, a p * waveX p z :=
    (smoothX_band _ _ _ _ _).collect _ (fun _ h => tones_memZ.mpr h)
  obtain ⟨a,f⟩ := h
  let I := (baseZ B T E).filter (fun p => a p ≠ 0)
  have i : I ⊆ baseZ B T E := filter_subset _ _
  have j (p) (h : p ∈ I) : a p ≠ 0 := (mem_filter.mp h).2
  have l (z) : modelY N B T E F z = ∑ p ∈ I, a p * waveX p z := by
    rw [f];symm;apply sum_filter_of_ne;intro p _ w e;exact w (by rw [e,zero_mul])
  have box (p) (hp : p ∈ I) := tones_memZ.mp (i hp)
  have k (p) (h : p ∈ I) : ¬ (B:ℤ) ∣ p.k := by
    intro x
    apply j p h
    obtain ⟨hu,hv,hS,hM⟩ := lengthsY sc d
    apply low_zeroZ (M:=N^2*(B*T)) (by positivity) box l _
      (low_filterZ (by positivity) b t hu hv hS hM hc x) h rfl
    intro q hq;linarith [(box p h).2.1,(box q hq).2.1,mesh_roomZ sc]
  have hA := reach_okZ b t (by linarith) (by decide : 174 < 1799) yp hY hr'
  have w := low_totalAA sc hn hd hm ht (by rw [hr];positivity : 0 < R)
    i j k (capY sc d hf) l hy (by positivity : 0 < E^1811)
    ((div_le_iff₀ (by positivity)).mp (Nat.le_ceil ((T:ℝ)/E^1811)))
  apply (comparison_keptZ sc hn htb hpb hf (by omega) yp hp he hs hw U₀ Z ha hz box l hm hr hRT hA hj hJ).trans
  gcongr

end Mid
end Cost
end
end AuxNiceness.C3

/- WindowAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

theorem roundAA {x : ℝ} (hx : 1 ≤ x) : ∃ m : ℕ, x ≤ (2:ℝ)^m ∧ (2:ℝ)^m ≤ 2*x := by
  have h : ∃ m : ℕ, x ≤ (2:ℝ)^m := by
    obtain ⟨m,h⟩ := pow_unbounded_of_one_lt x (by norm_num : (1:ℝ)<2)
    exact ⟨m,h.le⟩
  refine ⟨Nat.find h,Nat.find_spec h,?_⟩
  cases a : Nat.find h with
  | zero => rw [pow_zero];linarith
  | succ n =>
    have l := Nat.find_min h (show n < Nat.find h by omega)
    rw [pow_succ];linarith

theorem powersAA (he : 32 ≤ E) (ht : E^8000 ≤ (T:ℝ)) (ht' : T=2^t) :
    ∃ r J R : ℕ, 0 < J ∧ E^12 ≤ J ∧ J^2 ≤ R ∧ R=2^r ∧ R ∣ T ∧ (R:ℝ) ≤ E^33 := by
  have e : 1 ≤ E := by linarith
  obtain ⟨m,a,b⟩ := roundAA (one_le_pow₀ e (n:=12))
  have c : ((2^(m*2):ℕ):ℝ) ≤ E^33 := by
    push_cast;rw [pow_mul]
    calc
      _ ≤ (2*E^12)^2 := by gcongr
      _ = 4*E^24 := by ring
      _ ≤ E*E^24 := mul_le_mul_of_nonneg_right (by linarith) (by positivity)
      _ = E^25 := by ring
      _ ≤ _ := pow_le_pow_right₀ e (by decide)
  have d : 2^(m*2) ≤ 2^t := by
    rw [← ht']
    exact Nat.cast_le.mp (c.trans ((pow_le_pow_right₀ e (by decide : 33 ≤ 8000)).trans ht))
  refine ⟨m*2,2^m,2^(m*2),by positivity,by simpa using a,by rw [pow_mul],rfl,?_,c⟩
  rw [ht'];exact pow_dvd_pow _ ((Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp d)

def windowAA (T : ℕ) (E : ℝ) := ⌈(T:ℝ)/E^1800⌉₊
def cutAA (T : ℕ) (E : ℝ) := ⌈(T:ℝ)/E^1811⌉₊

structure WindowAA (T Y : ℕ) (E : ℝ) : Prop where
  pos : 0 < Y
  twice : 2*Y ≤ T
  upper : Y*E^1799 ≤ (T:ℝ)
  lower : E^2200 ≤ (Y:ℝ)
  cut : (cutAA T E:ℝ)*E^9 ≤ Y

set_option maxRecDepth 8192 in
theorem window_readyAA (he : 32 ≤ E) (ht : E^8000 ≤ (T:ℝ)) :
    WindowAA T (windowAA T E) E := by
  have e : 1 ≤ E := by linarith
  have ep : 0 < E := by linarith
  have tp : 0 < (T:ℝ) := lt_of_lt_of_le (by positivity) ht
  have ceil (m : ℕ) (hm : m ≤ 8000) :
      (⌈(T:ℝ)/E^m⌉₊:ℝ)*E^m ≤ 2*T := by
    have q := (pow_le_pow_right₀ e hm).trans ht
    have h := (Nat.ceil_lt_add_one (by positivity : 0 ≤ (T:ℝ)/E^m)).le
    apply (mul_le_mul_of_nonneg_right h (by positivity : 0 ≤ E^m)).trans
    rw [add_mul,div_mul_cancel₀ _ (by positivity),one_mul];linarith
  let Y := windowAA T E
  have l : (T:ℝ) ≤ Y*E^1800 := (div_le_iff₀ (by positivity)).mp (Nat.le_ceil _)
  have u : Y*E^1799 ≤ (T:ℝ) := by
    apply le_of_mul_le_mul_right _ ep
    rw [mul_assoc,← pow_succ]
    exact (ceil 1800 (by decide)).trans (by rw [mul_comm];gcongr;linarith)
  have p : 0 < Y := Nat.ceil_pos.mpr (by positivity)
  refine ⟨p,?_,u,?_,?_⟩
  · have a : 2 ≤ E^1799 := (by linarith : 2 ≤ E).trans (le_self_pow₀ e (by decide))
    have b : 2*(Y:ℝ) ≤ T := by rw [mul_comm];exact (mul_le_mul_of_nonneg_left a (Nat.cast_nonneg Y)).trans u
    exact_mod_cast b
  · apply le_of_mul_le_mul_right _ (by positivity : 0 < E^1800)
    rw [← pow_add]
    exact (pow_le_pow_right₀ e (by decide : 2200+1800 ≤ 8000)).trans (ht.trans l)
  apply le_of_mul_le_mul_right _ (by positivity : 0 < E^1800)
  apply le_trans _ l
  apply le_of_mul_le_mul_left _ (by norm_num : (0:ℝ) < 2)
  apply le_trans _ (ceil 1811 (by decide))
  calc
    _ = (cutAA T E:ℝ)*(2*E^1809) := by ring
    _ ≤ (cutAA T E:ℝ)*(E^2*E^1809) := by
      have h : 2 ≤ E^2 := by nlinarith only [he]
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right h (by positivity)) (by positivity)
    _ = _ := by unfold cutAA;ring

end Mid
end Cost
end
end AuxNiceness.C3

/- RatesAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

set_option maxRecDepth 8192 in
theorem low_rateAA {d l m : ℕ} (yp : 0 < Y) (wu : (Y:ℝ)*E^d ≤ T) (wl : E^m ≤ (Y:ℝ)) (hd : 100 < d) (hl : 1+l+195+9 ≤ m) (he : 32 ≤ E) (hr : (R:ℝ) ≤ E^33) (N : ℕ) :
    Y*(T*(4*(N:ℝ)*E^l*(((12*R^3*Y/T+1:ℕ):ℝ)*(binsZ R E).card))) ≤
      (Y:ℝ)^2*T*N/E^9 := by
  have e : 1 ≤ E := by linarith
  have ep : 0 < E := by linarith
  have b : 12*(R:ℝ)^3 < E^d := by
    calc
      _ ≤ E*(E^33)^3 := by gcongr;linarith only [he]
      _ = E^100 := by ring
      _ < _ := pow_lt_pow_right₀ (by linarith only [he]) hd
  have z : 12*R^3*Y < T := by
    have h : 12*(R:ℝ)^3*Y < T := (mul_lt_mul_of_pos_right b (by positivity : (0:ℝ)<Y)).trans_le
      (by rw [mul_comm];exact wu)
    exact_mod_cast h
  rw [Nat.div_eq_of_lt z,zero_add,Nat.cast_one,one_mul]
  have c := bins_boundZ (by linarith) hr
  have m : 4*E^l*((binsZ R E).card:ℝ)*E^9 ≤ Y := by
    calc
      _ ≤ E*E^l*E^195*E^9 := by gcongr;linarith only [he]
      _ = E^(1+l+195+9) := by rw [pow_add,pow_add E (1+l),pow_add E 1,pow_one]
      _ ≤ E^m := pow_le_pow_right₀ e hl
      _ ≤ _ := wl
  rw [le_div_iff₀ (by positivity)]
  convert mul_le_mul_of_nonneg_left m (by positivity : 0 ≤ (Y:ℝ)*T*N) using 1 <;> ring

theorem high_rateAA (he : 3101 ≤ E) (Y T N : ℕ) :
    (Y:ℝ)^2*(3101*((T:ℝ)*N)/E^210) ≤ (Y:ℝ)^2*T*N/E^9 := by
  have ep : 0 < E := by linarith
  rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity)]
  have a : 3101*E^9 ≤ E^210 := by
    apply (mul_le_mul_of_nonneg_right he (by positivity : 0 ≤ E^9)).trans
    rw [← pow_succ'];exact pow_le_pow_right₀ (by linarith) (by decide)
  convert mul_le_mul_of_nonneg_left a (by positivity : 0 ≤ (Y:ℝ)^2*T*N) using 1 ; ring

theorem fourth_rateAA {y t p n j d z : ℝ} (he : 64 ≤ E)
    (hy : 0 < y) (ht : 0 < t) (hp : 0 < p) (hn : n=p*t)
    (hd : d*E^9 ≤ y) (hj : E^9 ≤ j) (hw : y*E^9 ≤ n)
    (hz : z ≤ y^2*t*n/E^9) :
    (p*y)^2*(p*(t*t)*(4*(y*d*(t*n)+z + y^2*(5*t*n/(2*j)) +
      y*t*y*(5*n/E^50+2*y)))) ≤ (n/E^2*y)^4 := by
  have ep : 0 < E := by linarith
  have np : 0 < n := by rw [hn];positivity
  let x := y^2*t*n/E^9
  have a : y*d*(t*n) ≤ x := by
    unfold x;rw [le_div_iff₀ (by positivity)]
    convert mul_le_mul_of_nonneg_left hd (by positivity : 0 ≤ y*t*n) using 1 <;> ring
  have b : y^2*(5*t*n/(2*j)) ≤ 5*x := by
    have jp : 0 < j := lt_of_lt_of_le (by positivity) hj
    have h : E^9 ≤ 2*j := by linarith
    apply (mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_left (by positivity) (by positivity) h)
      (sq_nonneg y)).trans
    unfold x;right;ring
  have c : y*t*y*(5*n/E^50+2*y) ≤ 7*x := by
    have h := div_le_div_of_nonneg_left (by positivity : 0 ≤ 5*n) (by positivity)
      (pow_le_pow_right₀ (by linarith : 1 ≤ E) (by decide : 9 ≤ 50))
    have w := (le_div_iff₀ (by positivity : 0 < E^9)).mpr hw
    apply (mul_le_mul_of_nonneg_left (add_le_add h (mul_le_mul_of_nonneg_left w (by norm_num : (0:ℝ) ≤ 2)))
      (by positivity : 0 ≤ y*t*y)).trans
    unfold x;right;ring
  have s : y*d*(t*n)+z+y^2*(5*t*n/(2*j))+y*t*y*(5*n/E^50+2*y) ≤ 14*x := by
    change z ≤ x at hz;linarith only [a,b,c,hz]
  calc
    _ ≤ (p*y)^2*(p*(t*t)*(4*(14*x))) := by gcongr
    _ = 56*(n/E^2*y)^4/E := by unfold x;rw [hn];field_simp;ring
    _ ≤ _ := by rw [div_le_iff₀ ep,mul_comm];gcongr;linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- SpendAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

theorem spendAA {p t n y j e : ℝ} (he : 2228224 ≤ e) (hp : t ≤ p)
    (ht : 0 < t) (hn : n=p*t) (hy : 0 ≤ y) (hs : y*e^3 ≤ t)
    (hj : j ≤ p*e) :
    n/e^2 + (228000*n/e^4 + (6*y*t+12*y*j)) ≤ n/(4*e) := by
  have ep : 0 < e := by linarith
  have e1 : 1 ≤ e := by linarith
  have pp : 0 < p := ht.trans_le hp
  have np : 0 ≤ n := by rw [hn];positivity
  have c : 228000*n/e^4 ≤ 228000*n/e^2 := by gcongr;norm_num
  have k : y*(p*e) ≤ n/e^2 := by
    rw [le_div_iff₀ (by positivity),hn,show y*(p*e)*e^2 = p*(y*e^3) by ring];gcongr
  have q : t ≤ p*e := hp.trans (le_mul_of_one_le_right pp.le e1)
  have d := (mul_le_mul_of_nonneg_left q hy).trans k
  have f := (mul_le_mul_of_nonneg_left hj hy).trans k
  have l : 228019*n/e^2 ≤ n/(4*e) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have m := mul_le_mul_of_nonneg_right (show 912076 ≤ e by linarith) (by positivity : 0 ≤ n*e)
    linarith only [m]
  apply le_trans _ l
  simp only [div_eq_mul_inv] at c d f ⊢
  linarith only [c,d,f]

theorem finishAA (w : WindowAA T Y E) (he : 2228224 ≤ E)
    (ht : 0 < T) (hp : T ≤ P) (hn : N=P*T) (F : Test) (a Z : ℕ → ℂ)
    (h : ((jumpsY (N-1) Z).card:ℝ) ≤ P*E)
    (b : (lossFreeY P N B T Y E F a Z*Y)^4 ≤ ((N:ℝ)/E^2*Y)^4) :
    ‖∑ n ∈ range N, a (n%P)*Z n*testY P N B T F n‖ ≤ N/(4*E) := by
  have yp := w.pos
  have ep : 0 < E := by linarith
  have u : (Y:ℝ)*E^3 ≤ T :=
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by linarith : 1 ≤ E)
      (by decide : 3 ≤ 1799)) (Nat.cast_nonneg Y)).trans w.upper
  have z := le_of_mul_le_mul_right (le_of_pow_le_pow_left₀ (by decide : 4 ≠ 0)
    (by positivity) b) (by positivity : 0 < (Y:ℝ))
  have q := (le_max_right _ _).trans z
  apply le_trans (sub_le_iff_le_add.mp q)
  exact spendAA he (by exact_mod_cast hp : (T:ℝ) ≤ P) (by positivity) (by exact_mod_cast hn)
    (by positivity) u h

end Mid
end Cost
end
end AuxNiceness.C3

/- BudgetAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

set_option maxRecDepth 8192 in
theorem budgetAA (hn : N=P*T) (ht : 0<T) (hp : T≤P) (w : WindowAA T Y E)
    (he : 2228224≤E) (hJ : E^12 ≤ (J:ℝ)) {z : ℝ} (hz : z ≤ (Y:ℝ)^2*T*N/E^9) :
    ((P:ℝ)*Y)^2 * (P*(T*T:ℝ)*(4*((Y:ℝ)*⌈(T:ℝ)/E^1811⌉₊*(T*(N:ℝ))+z
       + (Y:ℝ)^2*(5*T*N/(2*J:ℝ)) + Y*(T:ℝ)*Y*(5*N/E^50+2*Y)))) ≤ ((N:ℝ)/E^2*Y)^4 := by
  have e : 1 ≤ E := by linarith only [he]
  have tn : T ≤ N := by rw [hn];exact Nat.le_mul_of_pos_left _ (ht.trans_le hp)
  have hw : Y*E^9 ≤ (N:ℝ) :=
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ e (by decide : 9≤1799))
      (Nat.cast_nonneg Y)).trans (w.upper.trans (Nat.cast_le.mpr tn))
  exact fourth_rateAA (by linarith only [he] : 64 ≤ E) (by exact_mod_cast w.pos : (0:ℝ)<Y)
    (by exact_mod_cast ht : (0:ℝ)<T) (by exact_mod_cast ht.trans_le hp : (0:ℝ)<P)
    (by exact_mod_cast hn : (N:ℝ) = P*T) w.cut
    ((pow_le_pow_right₀ e (by decide : 9≤12)).trans hJ) hw hz

theorem combineAA (F : Test) (a Z : ℕ → ℂ)
    (h : ‖∑ n ∈ range N, a (n%P)*Z n*testY P N B T (lowerAA B T F) n‖ ≤ N/(4*E))
    (g : ‖∑ n ∈ range N, a (n%P)*Z n*testY P N B T (upperZ B T F) n‖ ≤ N/(4*E)) :
    ‖∑ n ∈ range N, a (n%P)*Z n*(testY P N B T F n-testY P N B T (retain B T F) n)‖ ≤ N/E := by
  let f := fun G => ∑ n ∈ range N, a (n%P)*Z n*testY P N B T G n
  have eq : (∑ n ∈ range N, a (n%P)*Z n*(testY P N B T F n-testY P N B T (retain B T F) n)) =
      (2:ℂ)*(f (lowerAA B T F) + f (upperZ B T F)) := by
    unfold f;rw [←sum_add_distrib,mul_sum]
    apply sum_congr rfl;intro n _;unfold testY;rw [split_test];unfold lowerAA upperZ;ring
  rw [eq,norm_mul,show ‖(2:ℂ)‖ = (2:ℝ) by norm_num]
  apply (mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans (add_le_add h g)) (by norm_num : (0:ℝ) ≤ 2)).trans
  exact le_of_eq (by ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- CoreAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

set_option maxRecDepth 8192 in
theorem comparison_untwistedAA (sc : Scale N B T Q W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (hm : B*T=2^e) (ht : T=2^t) (ht' : E^8000 ≤ (T:ℝ))
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (a Z : ℕ → ℂ)
    (ha : ∀ i, ‖a i‖ ≤ 1) (hz : ∀ i, ‖Z i‖ ≤ 1)
    (hj : ((jumpsY (N-1) Z).card:ℝ) ≤ P*E) :
    ‖∑ n ∈ range N, a (n%P)*Z n*(testY P N B T F n-testY P N B T (retain B T F) n)‖ ≤ N/E := by
  have hp : 0<P := Nat.pos_of_ne_zero (by intro h;rw [h,zero_mul] at hn; have := sc.np;omega)
  have tp : T ≤ P := Nat.le_of_dvd hp (dvd_trans (dvd_mul_of_dvd_right (dvd_pow_self T (by decide : 2 ≠ 0)) B) hpb)
  have h32 : 32≤ E := by linarith only [he]
  obtain ⟨r,J,R,jp,lj,jr,rr,rt,rE⟩ := powersAA h32 ht' ht
  let Y := windowAA T E
  have w : WindowAA T Y E := window_readyAA h32 ht'
  have yt : Y ≤ T := by have := w.twice; omega
  have yp := yt.trans tp
  obtain ⟨fl,cl⟩ := lower_readyAA sc.bp T hf
  obtain ⟨fu,cu⟩ := upper_readyZ sc.bp T hf
  have l := comparison_lowAA sc hn htb hpb fl cl w.twice w.pos yp he hs hw a Z ha hz hm ht rr rt rE w.upper jp jr
  have u := comparison_highZ sc hn htb hpb fu cu yt w.pos yp he hs hw a Z ha hz hm rr rt ht' rE (by decide : 174 < 1799) w.upper jp jr
  have d := low_rateAA (l:=1811) w.pos w.upper w.lower (by decide) (by decide) h32 rE N
  have g := high_rateAA (by linarith only [he] : 3101 ≤ E) Y T N
  exact combineAA F a Z
    (finishAA w he sc.tp tp hn (lowerAA B T F) a Z hj (l.trans (budgetAA hn sc.tp tp w he lj d)))
    (finishAA w he sc.tp tp hn (upperZ B T F) a Z hj (u.trans (budgetAA hn sc.tp tp w he lj g)))

end Mid
end Cost
end
end AuxNiceness.C3

/- CutsAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

variable {b g : ℕ}

def upperAA (b g r : ℕ) (k : Key) (n : ℕ) : ℂ :=
  if len b (n^2)+len b (n^3)=b ∧
      DigitSumOK b 2 3 (r+b^(rootLen b-g)*(n/b^(rootLen b-g))) ∧
      inventory b (topSide b g n) k.2 then 1 else 0

theorem jumpsAA (f : ℕ → ℕ) (h : Monotone f) (Z : ℕ → ℂ)
    (hz : ∀ i, f i = f (i+1) → Z (i+1) = Z i) (m : ℕ) :
    ((jumpsY m Z).card:ℝ) ≤ f m := by
  unfold jumpsY
  rw [← sum_boole]
  calc
    _ ≤ ∑ i ∈ range m, ((f (i+1):ℝ)-f i) := by
      apply sum_le_sum;intro i _
      have u := h (Nat.le_succ i)
      split
      · next hn =>
          have a : f i+1 ≤ f (i+1) := lt_of_le_of_ne u (mt (hz i) hn)
          rw [le_sub_iff_add_le'];exact_mod_cast a
      · exact sub_nonneg.mpr (Nat.cast_le.mpr u)
    _ ≤ (f m:ℝ) := by rw [sum_range_sub (fun i => (f i:ℝ))];simp

theorem upper_jumpsAA (hb : 18 ≤ b) (hg : g < rootLen b)
    (hP : P=b^(rootLen b-g)) (hn : N=P*b^g) (hp : b^g ≤ P)
    (he : 32 ≤ E) (r : ℕ) (k : Key) :
    ((jumpsY (N-1) (upperAA b g r k)).card:ℝ) ≤ P*E := by
  have b1 : 1 < b := by omega
  let f := fun n => cuts b g n+n/P
  have mono : Monotone f := fun _ _ h => Nat.add_le_add (cuts_mono b1 g h) (Nat.div_le_div_right h)
  have st (i : ℕ) (hi : f i=f (i+1)) : upperAA b g r k (i+1) = upperAA b g r k i := by
    have a := cuts_mono b1 g (Nat.le_succ i)
    have d := Nat.div_le_div_right (c:=P) (Nat.le_succ i)
    simp only [Nat.succ_eq_add_one] at a d
    unfold f at hi
    obtain ⟨l,u⟩ := cuts_same (m:=i+1) b1 g (Nat.le_succ i) (by omega)
    have v : i/P = (i+1)/P := by omega
    unfold upperAA;rw [← hP,← v,← l,← u]
  have pp : 0<P := by rw [hP];positivity
  have bp : b ≤ P := by rw [hP];exact Nat.le_self_pow (by omega) _
  have c := cuts_limit hb hg.le
  rw [← hP] at c
  have a := cuts_mono b1 g (show N-1 ≤ P*(b^g+1) by rw [mul_add,mul_one,← hn];omega)
  have d := Nat.div_le_div_right (c:=P) (Nat.sub_le N 1)
  conv_rhs at d => rw [hn,Nat.mul_div_cancel_left _ pp]
  have m : f (N-1) ≤ P*32 := by unfold f;unfold rootLen at *;omega
  exact (jumpsAA f mono _ st _).trans ((Nat.cast_le.mpr m).trans (by push_cast;gcongr))

end Mid
end Cost
end
end AuxNiceness.C3

/- KeysAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

variable {b g : ℕ}

def exteriorAA (b g : ℕ) (G : Key → ℕ → ℂ) (n : ℕ) :=
  ∑ k ∈ keys b, if len b (n^2)+len b (n^3)=b ∧ DigitSumOK b 2 3 n ∧
    matchesKey b g n k then G k n else 0

theorem separateAA (hb : 1 < b) (hP : P=b^(rootLen b-g)) (n : ℕ)
    (k : Key) (z : ℂ) :
    (if len b (n^2)+len b (n^3)=b ∧ DigitSumOK b 2 3 n ∧ matchesKey b g n k
      then z else 0) =
    ∑ r ∈ range (b-1), lw b g r k (n%P)*upperAA b g r k n*z := by
  rw [sum_eq_single_of_mem (n%P%(b-1)) (mem_range.mpr (Nat.mod_lt _ (by omega)))]
  · have a := bottom_period (g:=g) hb (n%P) (n/P)
    have d := sum_period b (n%P) (P*(n/P))
    rw [← hP,Nat.mod_add_div] at a
    rw [Nat.mod_add_div] at d
    unfold matchesKey lw upperAA
    simp only [← hP,a,d]
    simp only [true_and]
    split_ifs <;> simp_all
  intro r _ hr
  simp [lw,Ne.symm hr]

theorem key_boundAA {ι : Type} (I : Finset ι) (f : ι → ℂ) (d : ℝ)
    (h : ∀ i, ‖f i‖ ≤ d) : ‖∑ i ∈ I, f i‖ ≤ I.card*d := by
  apply (norm_sum_le _ _).trans
  simpa using sum_le_sum (s:=I) (fun i _ => h i)

theorem transferAA (hb : 18 ≤ b) (hg : g < rootLen b)
    (hP : P=b^(rootLen b-g)) (hn : N=P*b^g) (hp : b^g ≤ P)
    (he : 32 ≤ E) (G : Key → ℕ → ℂ)
    (h : ∀ k (a Z : ℕ → ℂ), (∀ n, ‖a n‖ ≤ 1) → (∀ n, ‖Z n‖ ≤ 1) →
      ((jumpsY (N-1) Z).card:ℝ) ≤ P*E →
      ‖∑ n ∈ range N, a (n%P)*Z n*G k n‖ ≤ N/E) :
    ‖∑ n ∈ range N, exteriorAA b g G n‖ ≤ (4:ℝ)^b*((b-1:ℕ)*(N/E)) := by
  have c : ((keys b).card:ℝ) = 4^b := by
    simp only [keys,card_product,card_powerset,card_range]
    push_cast;rw [← mul_pow];norm_num
  unfold exteriorAA;rw [sum_comm,← c]
  apply key_boundAA;intro k
  simp_rw [separateAA (by omega : 1 < b) hP]
  rw [sum_comm]
  apply (key_boundAA _ _ ((N:ℝ)/E) ?_).trans (by rw [card_range])
  intro r
  apply h k _ _ _ _ (upper_jumpsAA hb hg hP hn hp he r k)
  · intro n;unfold lw;split <;> simp
  · intro n;unfold upperAA;split <;> simp

end Mid
end Cost
end
end AuxNiceness.C3

/- EndsAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

variable {b g : ℕ}

set_option maxRecDepth 8192 in
theorem endsAA (hb : 18 ≤ b) (hg : g < rootLen b)
    (hP : P=b^(rootLen b-g)) (hT : T=b^g) (hp : T ≤ P)
    (sc : Scale N B T Q W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (hm : B*T=2^e) (ht : T=2^t) (ht' : E^8000 ≤ (T:ℝ))
    {D : ℕ} (hd : N=D*B^2) (f : Key → Test) (hf : ∀ k i j l, ‖f k i j l‖ ≤ 1) :
    ‖∑ n ∈ range N, exteriorAA b g (fun k x =>
      testY P N B T (f k) x - avg B (fun j => avg B (fun i =>
        f k (sq P T x) (x^3/P%T + T*i) (B*(x^3/N^2%T)+j)))) n‖ ≤
      (4:ℝ)^b*((b-1:ℕ)*(N/E)) := by
  apply transferAA hb hg hP (hn.trans (by rw [hT])) (hT ▸ hp) (by linarith only [he] : 32 ≤ E)
  intro k a Z ha hz hj
  have d := comparison_untwistedAA sc hn htb hpb he hs hw hm ht ht' (hf k) a Z ha hz hj
  unfold testY at *
  simp_rw [retain_words sc.tp sc.bp hn hd] at d
  exact d

set_option maxRecDepth 8192 in
theorem twisted_endsAA (hb : 18 ≤ b) (hg : g < rootLen b)
    (hP : P=b^(rootLen b-g)) (hT : T=b^g) (hp : T ≤ P)
    (sc : Scale N B T Q W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (ht' : E^8000 ≤ (T:ℝ))
    {D : ℕ} (dp : 0 < D) (hd : N=D*B^2) {κ : ℤ} (hh : high D κ (cutoff E))
    (f : Key → Test) (hf : ∀ k i j l, ‖f k i j l‖ ≤ 1) :
    ‖∑ n ∈ range N, exteriorAA b g (fun k x =>
      testY P N B T (f k) x * discrete N B D κ x) n‖ ≤
      (4:ℝ)^b*((b-1:ℕ)*(N/E)) := by
  apply transferAA hb hg hP (hn.trans (by rw [hT])) (hT ▸ hp) (by linarith only [he] : 32 ≤ E)
  intro k a Z ha hz hj
  exact comparison_twistY sc hn htb hpb he hs hw
    ((pow_le_pow_right₀ (by linarith only [he] : 1 ≤ E) (by decide : 16 ≤ 8000)).trans ht')
    dp hd hh (hf k) a Z ha hz hj

end Mid
end Cost
end
end AuxNiceness.C3

/- WordsAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

variable {b g : ℕ}

def insideAA (b g s c h : ℕ) := lowDigits b s (2*g) ++ (lowDigits b c g ++ lowDigits b h g)

theorem actualAA {n : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) (ha : n ∈ AuxNiceness.A b)
    (hP : P=b^(rootLen b-g)) (hT : T=b^g) (hN : N=b^rootLen b) :
    (cubeExterior b n).Perm ((bottomSide b g n ++ topSide b g n) ++
      insideAA b g (sq P T n) (n^3/P%T) (n^3/N^2%T)) := by
  obtain ⟨_,hs,hc⟩ := lengths (by omega) ha
  have s : squareBlock b n g 0 = lowDigits b (sq P T n) (2*g) := by
    unfold squareBlock sq
    rw [hP,hT,← pow_mul,mul_comm g 2,low_reduce (by omega),all_digits (by omega),
      low_drop _ _ (by omega),low_take _ _ (by omega),Nat.sub_zero]
  have c : cubeBlock b n g = lowDigits b (n^3/P%T) g ++ lowDigits b (n^3/N^2%T) g := by
    unfold cubeBlock
    rw [hP,hT,hN,← pow_mul,mul_comm (rootLen b) 2,low_reduce (by omega),low_reduce (by omega)]
    conv_lhs => rhs;rw [← (show (AuxNiceness.C3.high b n).drop 0 = AuxNiceness.C3.high b n from List.drop_zero),high_all,Nat.add_zero,low_take _ _ (by omega)]
    change (lowDigits b (n^3) (rootLen b)).drop _ ++ _ = _
    rw [low_drop _ _ (by omega),show rootLen b-(rootLen b-g)=g by omega]
  have p : (bottomSide b g n ++ topSide b g n).Perm (guards b n g 0) := by
    unfold guards
    rw [all_digits (by omega),low_take _ _ (by omega),low_drop _ _ (by omega)]
    simpa only [Nat.sub_zero,List.nil_append,List.append_nil,bottomSide,topSide,rest,lowerWord,upperWord] using
      rearrange (lowerWord b g n) [] [] (upperWord b g n)
        ((AuxNiceness.C3.low b n).take (rootLen b-g)) ((AuxNiceness.C3.high b n).drop g)
  have h := (cube_perm g hb ha).trans ((square_perm (n:=n) 0 hg).append_right _)
  rw [s,c,List.append_assoc] at h
  exact h.trans (p.symm.append_right _)

end Mid
end Cost
end
end AuxNiceness.C3

/- ReadAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

variable {b g : ℕ}

def readAA (b : ℕ) (k : Key) (w : List ℕ) (φ : Finset ℕ → ℂ) : ℂ :=
  let l := (k.1.toList ++ k.2.toList) ++ w
  if l.Nodup then φ (unused b l) else 0

theorem read_eqAA {n : ℕ} {w : List ℕ} (h : (cubeExterior b n).Perm
    ((bottomSide b g n ++ topSide b g n) ++ w)) (k : Key) (hk : matchesKey b g n k)
    (φ : Finset ℕ → ℂ) :
    readAA b k w φ = if (cubeExterior b n).Nodup then φ (unused b (cubeExterior b n)) else 0 := by
  have p := (((inventory_perm hk.1).append (inventory_perm hk.2)).append_right w).trans h.symm
  have u : unused b ((k.1.toList ++ k.2.toList) ++ w) = unused b (cubeExterior b n) := by
    unfold unused;congr 1;ext i;simpa using p.mem_iff (a:=i)
  simp only [readAA,u,p.nodup_iff]

theorem read_sumAA (hb : 18 ≤ b) (hN : N=b^rootLen b)
    (w : ℕ → List ℕ) (h : ∀ n ∈ AuxNiceness.A b, (cubeExterior b n).Perm
      ((bottomSide b g n ++ topSide b g n) ++ w n))
    (φ : ℕ → Finset ℕ → ℂ) :
    (∑ n ∈ range N, exteriorAA b g (fun k x => readAA b k (w x) (φ x)) n) =
    ∑ n ∈ Xset b, φ n (unused b (cubeExterior b n)) := by
  have a : AuxNiceness.A b = (range N).filter (fun n =>
      len b (n^2)+len b (n^3)=b ∧ DigitSumOK b 2 3 n) := by
    unfold AuxNiceness.A sieveRoots lengthRoots
    rw [filter_filter,hN,show rootBound b 2 3 = rootLen b by unfold rootBound rootLen;omega]
  rw [Xset,sum_filter,a,sum_filter]
  apply sum_congr rfl;intro n hn
  unfold exteriorAA
  by_cases legal : len b (n^2)+len b (n^3)=b ∧ DigitSumOK b 2 3 n
  · have p := h n (by rw [a];exact mem_filter.mpr ⟨hn,legal⟩)
    simp only [legal.1,legal.2,true_and,ite_true]
    by_cases hd : (cubeExterior b n).Nodup
    · obtain ⟨l,u,_⟩ := List.nodup_append.mp (List.nodup_append.mp (p.nodup_iff.mp hd)).1
      have v := (split_valid p (exterior_valid (by omega))).1
      rw [List.toFinset_append,union_subset_iff] at v
      let k : Key := ((bottomSide b g n).toFinset,(topSide b g n).toFinset)
      have hk : matchesKey b g n k := ⟨⟨l,v.1,rfl⟩,u,v.2,rfl⟩
      rw [sum_eq_single_of_mem k (show k ∈ keys b from mem_product.mpr ⟨mem_powerset.mpr v.1,mem_powerset.mpr v.2⟩),ite_eq_left hk]
      · exact read_eqAA p k hk _
      intro j _ hj
      exact ite_eq_right (fun m => hj (Prod.ext m.1.2.2.symm m.2.2.2.symm))
    · rw [ite_eq_right hd]
      apply sum_eq_zero;intro k _
      split
      · next hk => rw [read_eqAA p k hk,ite_eq_right hd]
      · rfl
  · rw [ite_eq_right legal]
    apply sum_eq_zero;intro k _
    exact ite_eq_right (fun m => legal ⟨m.1,m.2.1⟩)

end Mid
end Cost
end
end AuxNiceness.C3

/- FieldAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

variable {b g : ℕ}
variable {φ : Finset ℕ → ℕ → ℕ → ℂ}

def fieldAA (b g B T : ℕ) (φ : Finset ℕ → ℕ → ℕ → ℂ) (k : Key) : Test :=
  fun s c h => readAA b k (insideAA b g s (c%T) (h/B)) (fun U => φ U (c/T) (h%B))

theorem field_capAA (b g B T : ℕ) (h : ∀ U i j, ‖φ U i j‖ ≤ 1)
    (k : Key) (s c l : ℕ) : ‖fieldAA b g B T φ k s c l‖ ≤ 1 := by
  simp only [fieldAA,readAA]
  split
  · apply h
  · simp

def aroundAA (b g P N T x : ℕ) := insideAA b g (sq P T x) (x^3/P%T) (x^3/N^2%T)
def observeAA (N B D x : ℕ) (φ : Finset ℕ → ℕ → ℕ → ℂ) (U : Finset ℕ) :=
  φ U (x^3/N%B) (x^3/(N*B*D)%B)

theorem measuredAA (b g : ℕ) (ht : 0<T) (hb : 0<B) (hn : N=P*T) (hd : N=D*B^2)
    (φ : Finset ℕ → ℕ → ℕ → ℂ) (k : Key) (x : ℕ) :
    testY P N B T (fieldAA b g B T φ k) x =
      readAA b k (aroundAA b g P N T x) (observeAA N B D x φ) := by
  obtain ⟨a,c,d,e,_⟩ := words ht hb hn hd x
  unfold testY fieldAA;rw [a,c,d,e];rfl

theorem uniformAA (b g : ℕ) (ht : 0<T) (hb : 0<B)
    (φ : Finset ℕ → ℕ → ℕ → ℂ) (k : Key) (x : ℕ) :
    avg B (fun j => avg B (fun i => fieldAA b g B T φ k (sq P T x)
      (x^3/P%T + T*i) (B*(x^3/N^2%T)+j))) =
    readAA b k (aroundAA b g P N T x) (fun U => avg B (fun j => avg B (fun i => φ U i j))) := by
  have eq (j : ℕ) (hj : j ∈ range B) (i : ℕ) :
      fieldAA b g B T φ k (sq P T x) (x^3/P%T + T*i) (B*(x^3/N^2%T)+j) =
      readAA b k (aroundAA b g P N T x) (fun U => φ U i j) := by
    unfold fieldAA
    rw [Nat.add_mul_mod_self_left,Nat.mod_mod,Nat.add_mul_div_left _ _ ht,
      Nat.div_eq_of_lt (Nat.mod_lt _ ht),zero_add,add_comm (B*_),
      Nat.add_mul_div_left _ _ hb,Nat.div_eq_of_lt (mem_range.mp hj),zero_add,
      Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (mem_range.mp hj)]
    rfl
  unfold avg
  have t : (∑ j ∈ range B, (∑ i ∈ range B, fieldAA b g B T φ k (sq P T x)
      (x^3/P%T + T*i) (B*(x^3/N^2%T)+j))/(B:ℂ)) =
      ∑ j ∈ range B, (∑ i ∈ range B, readAA b k (aroundAA b g P N T x) (fun U => φ U i j))/(B:ℂ) := by
    apply sum_congr rfl;intro j hj;simp_rw [eq j hj]
  rw [t]
  simp only [readAA];split <;> simp_all only [sum_const_zero,zero_div]

end Mid
end Cost
end
end AuxNiceness.C3

/- ResultAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

variable {b g : ℕ}
variable {φ : Finset ℕ → ℕ → ℕ → ℂ}

set_option maxRecDepth 8192 in
theorem sectionTen_uniformAA (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b)
    (hP : P=b^(rootLen b-g)) (hT : T=b^g) (hp : T ≤ P)
    (sc : Scale N B T Q W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (hm : B*T=2^e) (ht : T=2^t) (ht' : E^8000 ≤ (T:ℝ))
    (hd : N=D*B^2) (hf : ∀ U i j, ‖φ U i j‖ ≤ 1) :
    ‖∑ n ∈ Xset b, (observeAA N B D n φ (unused b (cubeExterior b n)) -
      avg B (fun j => avg B (fun i => φ (unused b (cubeExterior b n)) i j)))‖ ≤
      (4:ℝ)^b*((b-1:ℕ)*(N/E)) := by
  have hN : N=b^rootLen b := by rw [hn,hP,hT,← pow_add,Nat.sub_add_cancel (by omega)]
  have p : ∀ n ∈ AuxNiceness.A b, (cubeExterior b n).Perm
      ((bottomSide b g n ++ topSide b g n) ++ aroundAA b g P N T n) :=
    fun _ ha => actualAA hb hg ha hP hT hN
  have h := endsAA hb (by omega : g < rootLen b) hP hT hp sc hn htb hpb he hs hw hm ht ht' hd _
    (field_capAA b g B T hf)
  rw [← read_sumAA hb hN _ p (fun n U => observeAA N B D n φ U -
      avg B (fun j => avg B (fun i => φ U i j)))]
  simp_rw [measuredAA b g sc.tp sc.bp hn hd,uniformAA b g sc.tp sc.bp] at h
  have dif (k : Key) (w : List ℕ) (f g : Finset ℕ → ℂ) :
      readAA b k w f - readAA b k w g = readAA b k w (fun U => f U - g U) := by
    simp only [readAA];split <;> simp
  simp_rw [dif] at h
  exact h

set_option maxRecDepth 8192 in
theorem sectionTen_twistAA (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b)
    (hP : P=b^(rootLen b-g)) (hT : T=b^g) (hp : T ≤ P)
    (sc : Scale N B T Q W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (ht' : E^8000 ≤ (T:ℝ))
    (dp : 0 < D) (hd : N=D*B^2) {κ : ℤ} (hh : high D κ (cutoff E))
    (hf : ∀ U i j, ‖φ U i j‖ ≤ 1) :
    ‖∑ n ∈ Xset b, observeAA N B D n φ (unused b (cubeExterior b n)) *
       discrete N B D κ n‖ ≤ (4:ℝ)^b*((b-1:ℕ)*(N/E)) := by
  have hN : N=b^rootLen b := by rw [hn,hP,hT,← pow_add,Nat.sub_add_cancel (by omega)]
  have p : ∀ n ∈ AuxNiceness.A b, (cubeExterior b n).Perm
      ((bottomSide b g n ++ topSide b g n) ++ aroundAA b g P N T n) :=
    fun _ ha => actualAA hb hg ha hP hT hN
  have h := twisted_endsAA hb (by omega : g < rootLen b) hP hT hp sc hn htb hpb he hs hw ht' dp hd hh _
    (field_capAA b g B T hf)
  rw [← read_sumAA hb hN _ p (fun n U => observeAA N B D n φ U * discrete N B D κ n)]
  simp_rw [measuredAA b g sc.tp sc.bp hn hd] at h
  have mul (k : Key) (w : List ℕ) (f : Finset ℕ → ℂ) (z : ℂ) :
      readAA b k w f * z = readAA b k w (fun U => f U * z) := by
    simp only [readAA];split <;> simp
  simp_rw [mul] at h
  exact h

end Mid
end Cost
end
end AuxNiceness.C3

/- ChooseAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

variable {b g : ℕ}
variable {φ : Finset ℕ → ℕ → ℕ → ℂ}

theorem base_roundAA {x : ℝ} (hb : 1 < (b:ℝ)) (hx : 1 ≤ x) :
    ∃ t : ℕ, x ≤ (b:ℝ)^t ∧ (b:ℝ)^t ≤ x*b := by
  have h : ∃ t : ℕ, x ≤ (b:ℝ)^t := by
    obtain ⟨i,hi⟩ := pow_unbounded_of_one_lt x hb
    exact ⟨i,hi.le⟩
  refine ⟨Nat.find h,Nat.find_spec h,?_⟩
  by_cases z : Nat.find h=0
  · rw [z,pow_zero];exact one_le_mul_of_one_le_of_one_le hx hb.le
  have v : (b:ℝ)^(Nat.find h-1) < x := by
    apply lt_of_not_ge
    exact Nat.find_min h (show Nat.find h-1 < Nat.find h by omega)
  have q := mul_le_mul_of_nonneg_right v.le (Nat.cast_nonneg b)
  rwa [← pow_succ,Nat.sub_add_cancel (by omega)] at q

set_option maxRecDepth 8192 in
theorem choose_guardAA (hb : 18 ≤ b) (be : (b:ℝ) ≤ E)
    (big : E^100000 ≤ (b:ℝ)^g) :
    ∃ t : ℕ, 2*t ≤ g ∧ E^8000 ≤ ((b^t:ℕ):ℝ) ∧ ((b^t:ℕ):ℝ) ≤ E^8001 := by
  have b1 : 1 < (b:ℝ) := by exact_mod_cast (by omega : 1 < b)
  have e1 := b1.le.trans be
  obtain ⟨t,l,u⟩ := base_roundAA b1 (one_le_pow₀ e1 (n:=8000))
  have u : (b:ℝ)^t ≤ E^8001 := u.trans (by
    rw [pow_succ E 8000];exact mul_le_mul_of_nonneg_left be (pow_nonneg (by linarith only [e1]) _))
  refine ⟨t,?_,by push_cast;exact l,by push_cast;exact u⟩
  apply (pow_le_pow_iff_right₀ b1).mp
  rw [mul_comm, pow_mul]
  exact (pow_le_pow_left₀ (by positivity) u 2).trans (by
    rw [← pow_mul];exact (pow_le_pow_right₀ e1 (by decide : 8001*2 ≤ 100000)).trans big)

theorem base_scaleAA {m : ℕ} (hb : b=2^u) (hn : 100000 ≤ u*rootLen b)
    (hg : 100*g ≤ 3*rootLen b)
    (he : 2228224 ≤ E) (hu : ((b^m:ℕ):ℝ) ≤ E^8001)
    (hs : E^100000 ≤ (2:ℝ)^(u*rootLen b/2000)) :
    Scale (b^rootLen b) (b^g) (b^m) (2^((u*g+1)/2)) (2^(u*rootLen b/2000)) E := by
  have bp : 0<b := by rw [hb];positivity
  have room : b^m ≤ 2^(u*rootLen b/2000) := by
    have h := hu.trans ((pow_le_pow_right₀ (by linarith only [he] : 1 ≤ E)
      (by decide : 8001 ≤ 100000)).trans hs)
    exact_mod_cast h
  refine ⟨?_,by linarith only [he],hu,by exact_mod_cast hs⟩
  have h := dyadic hn (g:=u*g) (by
    have a := Nat.mul_le_mul_left u hg
    rwa [← mul_assoc,mul_comm u 100,mul_assoc,← mul_assoc u 3,mul_comm u 3,mul_assoc] at a)
    (by positivity : 0<b^m) room
  have p (i : ℕ) : b^i = 2^(u*i) := by rw [pow_mul,← hb]
  rw [p (rootLen b),p g];exact h

end Mid
end Cost
end
end AuxNiceness.C3

/- DyadAA -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}
variable {j k l : ℤ} {F : Test} {S U V : ℕ}
local notation "cc" => starRingEnd ℂ
variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ} {f : SpaceX → ℂ}
variable {Q W J s : ℕ}

variable {b g : ℕ}
variable {φ : Finset ℕ → ℕ → ℕ → ℂ}

set_option maxRecDepth 8192 in
theorem sectionTenAA (hb : 18 ≤ b) (hu : b=2^u)
    (hn : 100000 ≤ u*rootLen b) (hg : 100*g ≤ 3*rootLen b)
    (he : 2228224 ≤ E) (be : (b:ℝ) ≤ E) (hw : ((u*rootLen b+2:ℕ):ℝ)+1 ≤ E)
    (big : E^100000 ≤ (b:ℝ)^g) (hs : E^100000 ≤ (2:ℝ)^(u*rootLen b/2000))
    (hN : N=b^rootLen b) (hB : B=b^g) (hD : D=b^(rootLen b-2*g))
    (hf : ∀ U i j, ‖φ U i j‖ ≤ 1) :
    ‖∑ n ∈ Xset b, (observeAA N B D n φ (unused b (cubeExterior b n)) -
      avg B (fun j => avg B (fun i => φ (unused b (cubeExterior b n)) i j)))‖ ≤
      (4:ℝ)^b*((b-1:ℕ)*(N/E)) ∧
    ∀ κ : ℤ, high D κ (cutoff E) →
    ‖∑ n ∈ Xset b, observeAA N B D n φ (unused b (cubeExterior b n)) *
       discrete N B D κ n‖ ≤ (4:ℝ)^b*((b-1:ℕ)*(N/E)) := by
  obtain ⟨m,mg,lo,hi⟩ := choose_guardAA hb be big
  have lg : m+3 ≤ rootLen b := by unfold rootLen at *;omega
  have sc := base_scaleAA hu hn hg he hi hs
  rw [← hN,← hB] at sc
  let P := b^(rootLen b-m)
  have p : b^m ≤ P := Nat.pow_le_pow_right (by omega) (by omega)
  have n : N=P*b^m := by unfold P;rw [hN,← pow_add,Nat.sub_add_cancel (by omega)]
  have d : N=D*B^2 := by
    rw [hN,hD,hB,← pow_mul,← pow_add];congr 1;omega
  have dp : 0 < D := by rw [hD];positivity
  have a : (b^m)^2 ∣ B := by rw [← pow_mul,hB];exact pow_dvd_pow _ (by omega)
  have c : B*(b^m)^2 ∣ P := by rw [hB,← pow_mul,← pow_add];exact pow_dvd_pow _ (by omega)
  have pow (i : ℕ) : b^i = 2^(u*i) := by rw [pow_mul,← hu]
  have z : 4*N ≤ 2^(u*rootLen b+2) := by
    rw [hN,pow (rootLen b),pow_add,mul_comm];exact le_rfl
  have y : B*b^m = 2^(u*(g+m)) := by rw [hB,← pow_add,pow (g+m)]
  exact ⟨sectionTen_uniformAA hb lg rfl rfl p sc n a c he z hw y (pow m) lo d hf,
    fun _ hh => sectionTen_twistAA hb lg rfl rfl p sc n a c he z hw lo dp d hh hf⟩

end Mid
end Cost
end
end AuxNiceness.C3










































