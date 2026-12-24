import AuxSquare

/- PrepI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
theorem short_energy (P Y : ℕ) (F : ℕ → ℕ → ℂ)
    (hu : ∀ w y, normSq (F w y) = 1)
    (D : ℕ → ℝ) (hd : ∀ v, 0 ≤ D v)
    (bound : ∀ y v, 0 < v → v ≤ Y → (∑ w ∈ range P, F w (y+v)*(starRingEnd ℂ) (F w y)).re ≤ D v) :
    (∑ w ∈ range P, normSq (∑ y ∈ range Y, F w y)) ≤
      Y*((P:ℝ)+2*∑ i ∈ range Y, D (i+1)) := by
  have aux : ∀ n ≤ Y, (∑ w ∈ range P, normSq (∑ y ∈ range n, F w y)) ≤
      n*((P:ℝ)+2*∑ i ∈ range Y, D (i+1)) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro hn
      have ht : (∑ w ∈ range P, (F w n * (starRingEnd ℂ) (∑ y ∈ range n, F w y)).re) ≤
          ∑ i ∈ range Y, D (i+1) := by
        simp only [map_sum,mul_sum,Complex.re_sum]
        rw [sum_comm]
        apply le_trans _ (sum_le_sum_of_subset_of_nonneg (range_mono (show n ≤ Y by omega))
          (fun i _ _ => hd (i+1)))
        rw [← sum_range_reflect (fun i => D (i+1)) n]
        apply sum_le_sum
        intro y hy
        have := mem_range.mp hy
        rw [← Complex.re_sum]
        simpa only [show y+(n-1-y+1)=n by omega] using bound y (n-1-y+1) (by omega) (by omega)
      simp only [sum_range_succ _ n,add_comm _ (F _ n),normSq_add,hu,
        sum_add_distrib, ← mul_sum,sum_const,card_range,nsmul_eq_mul,mul_one,Nat.cast_succ]
      linarith only [ht,ih (by omega)]
  exact aux Y le_rfl

def cell (P B : ℕ) (x : Pair) : Pair := (x.1/P%B,x.2/P%B)
theorem cell_cover {P B R i j : ℕ} (hp : 0 < P) (A : Finset (ℕ × ℕ)) (n : Pair)
    (h : cell P B n ∈ A) (hi : i < P*B) (hj : j < P*B)
    (h₁ : min i (P*B-i) ≤ R) (h₂ : min j (P*B-j) ≤ R) :
    padded P R A (shiftFine (P*B) (n.1,n.2) (i,j)) = 1 := by
  unfold padded
  apply ite_eq_left
  simp only [shiftFine]
  by_cases he : edge P R ((n.1+i)%(P*B))
  · exact Or.inr (Or.inl he)
  by_cases he' : edge P R ((n.2+j)%(P*B))
  · exact Or.inr (Or.inr he')
  left
  rw [stay_cell hp hi h₁ he,stay_cell hp hj h₂ he']
  exact h
theorem joint_cover {P B H R : ℕ} (hp : 0 < P) (hh : H < P*B) (hu : 0 < H)
    (hr : 0 < R) (A : Finset (ℕ × ℕ)) (n : Pair) :
    (if cell P B n ∈ A then (1:ℝ) else 0) ≤
      smooth (P*B) H (padded P R A) (n.1,n.2) + 96*((P*B:ℕ):ℝ)/(R*H) := by
  let M := P*B
  let d := if cell P B n ∈ A then (1:ℝ) else 0
  let K := kernel M H
  let E := farK M H R
  have hm : 0 < M := by unfold M;omega
  have hs : ∑ i ∈ range M, K i = 1 := kernel_sum hm hh.le hu
  have h : ∀ y ∈ lattice M, massK M H y*d ≤
      massK M H y*padded P R A (shiftFine M (n.1,n.2) y) +
        (E y.1*K y.2+K y.1*E y.2) := by
    rintro ⟨i,j⟩ hy
    obtain ⟨hi,hj⟩ := mem_product.mp hy
    have h₁ : 0 ≤ K i := kernel_pos _ _ _
    have h₂ : 0 ≤ K j := kernel_pos _ _ _
    have h₃ : 0 ≤ E i := far_pos _ _ _ _
    have h₄ : 0 ≤ E j := far_pos _ _ _ _
    have h₅ := (padded_bounds P R A (shiftFine M (n.1,n.2) (i,j))).1
    change K i*K j*d ≤ K i*K j*_ + (E i*K j+K i*E j)
    unfold d
    split
    · next hx =>
      rw [mul_one]
      by_cases he : R < min i (M-i)
      · rw [show E i = K i from ite_eq_left he]
        exact le_add_of_nonneg_of_le (by positivity) (le_add_of_nonneg_right (by positivity))
      by_cases he' : R < min j (M-j)
      · rw [show E j = K j from ite_eq_left he']
        exact le_add_of_nonneg_of_le (by positivity) (le_add_of_nonneg_left (by positivity))
      have ht := cell_cover hp A n hx (mem_range.mp hi) (mem_range.mp hj)
        (le_of_not_gt he) (le_of_not_gt he')
      change padded P R A (shiftFine M (n.1,n.2) (i,j)) = 1 at ht
      rw [ht,mul_one]
      exact le_add_of_nonneg_right (by positivity)
    · rw [mul_zero]; positivity
  have ht := sum_le_sum h
  have hk : (∑ y ∈ lattice M, massK M H y) = 1 := by
    rw [lattice,sum_product]
    change (∑ i ∈ range M, ∑ j ∈ range M, K i*K j) = 1
    rw [← sum_mul_sum,hs,mul_one]
  have he : (∑ y ∈ lattice M, (E y.1*K y.2+K y.1*E y.2)) =
      2*∑ i ∈ range M, E i := by
    rw [sum_add_distrib,lattice,sum_product,sum_product,← sum_mul_sum,← sum_mul_sum,
      hs,mul_one,one_mul,two_mul]
  rw [← sum_mul,hk,one_mul,sum_add_distrib,he] at ht
  apply ht.trans
  apply add_le_add le_rfl
  apply (mul_le_mul_of_nonneg_left (far_budget hm hu hr) (by norm_num : (0:ℝ) ≤ 2)).trans
  unfold M
  exact le_of_eq (by ring)
end Cost
end
end AuxNiceness.C3

/- OscI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
theorem short_sum {J L : ℕ} (hl : 0 < L) (hj : 6*L^3 ≤ J)
    (f : ℕ → ℂ) (hf : ∀ i, ‖f i‖=1)
    (ht : ∀ y v, 0 < v → v ≤ L^2 →
      ∑ w ∈ range J, f (w+(y+v)) * (starRingEnd ℂ) (f (w+y)) = 0) :
    ‖∑ w ∈ range J, f w‖ ≤ 2*J/(L:ℝ) := by
  have he := short_energy J (L^2) (fun w y => f (w+y))
    (by intros;rw [normSq_eq_norm_sq,hf,one_pow]) (fun _ => 0) (by simp)
    (fun y v hv hu => by rw [ht y v hv hu];simp)
  simp only [sum_const_zero,mul_zero,add_zero,Nat.cast_pow] at he
  let S := ∑ w ∈ range J, ∑ y ∈ range (L^2), f (w+y)
  have hs : ‖S‖ ≤ (L:ℝ)*J := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [← normSq_eq_norm_sq]
    apply (complex_cauchy (range J) (fun w => ∑ y ∈ range (L^2), f (w+y))).trans
    rw [card_range]
    exact (mul_le_mul_of_nonneg_left he (by positivity)).trans_eq (by ring)
  let A := ∑ w ∈ range J, f w
  have ha : ‖((L^2:ℕ):ℂ)*A-S‖ ≤ (L:ℝ)^2*(6*L^2) := by
    unfold S
    rw [sum_comm,show ((L^2:ℕ):ℂ)*A = ∑ _i ∈ range (L^2), A by rw [sum_const,card_range,nsmul_eq_mul],
      ← sum_sub_distrib]
    apply le_trans (sum_cap _ _ (C:=6*(L:ℝ)^2) ?_) (by rw [card_range,Nat.cast_pow])
    intro i hi
    apply (translate_cost J i f (by intro j;rw [hf];norm_num)).trans
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast (mem_range.mp hi).le) (by norm_num)
  have hx := norm_sub_le_norm_sub_add_norm_sub (((L^2:ℕ):ℂ)*A) S 0
  rw [sub_zero,sub_zero,norm_mul,Complex.norm_natCast,Nat.cast_pow] at hx
  have hj' : 6*(L:ℝ)^3 ≤ J := by exact_mod_cast hj
  apply (le_div_iff₀ (by positivity)).mpr
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ) < L)
  change (L:ℝ)*(‖A‖*L) ≤ _
  linarith only [hx,ha,hs,mul_le_mul_of_nonneg_left hj' (Nat.cast_nonneg (α:=ℝ) L)]

theorem signed_nondiv {H J M t i : ℕ} (hp : 0 < M) (hm : J ∣ M) (hi : i ∈ signedBand M H)
    (ht : 0 < t) (hj : t*H < J) : ¬ J ∣ t*i := by
  rcases mem_union.mp hi with h|h <;> obtain ⟨u,hu,rfl⟩ := mem_image.mp h
  · intro he
    have hv := Nat.mul_le_mul_left t (show u+1 ≤ H from mem_range.mp hu)
    exact (not_lt_of_ge (Nat.le_of_dvd (by positivity) he)) (hv.trans_lt hj)
  · intro he
    have hv := Nat.mul_le_mul_left t (show u+1 ≤ H from mem_range.mp hu)
    have hm' : u+1 ≤ M := (Nat.le_mul_of_pos_left _ ht).trans
      ((hv.trans hj.le).trans (Nat.le_of_dvd hp hm))
    have hd : J ∣ t*(u+1) := by
      rw [Nat.mul_sub] at he
      exact (Nat.dvd_sub_iff_right (Nat.mul_le_mul_left t hm') (dvd_mul_of_dvd_right hm t)).mp he
    exact (not_lt_of_ge (Nat.le_of_dvd (by positivity) hd)) (hv.trans_lt hj)

end Cost
end
end AuxNiceness.C3

/- WaveI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def jointPoint (K a j : ℕ) : Pair := ((a+K*j)^2,K*(a+K*j))

theorem chirp_cancel {J M K h : ℕ} (hk : 0 < K) (hj : 0 < J) (hm : M=J*K^2)
    (d c y v : ℕ) (hv : ¬ J ∣ 2*v*h) :
    ∑ w ∈ range J, chirp M (h*K^2) d c (w+(y+v)) *
      (starRingEnd ℂ) (chirp M (h*K^2) d c (w+y)) = 0 := by
  have he : rootZ M^(2*(h*K^2)*v)=rootZ J^(2*v*h) := by
    rw [show 2*(h*K^2)*v=K^2*(2*v*h) by ring,pow_mul,hm,root_scale (by positivity)]
  simp only [← Nat.add_assoc _ y v,chirp_diff,he,pow_add,← mul_sum,← sum_mul]
  have hz : (rootZ J^(2*v*h))^J=1 := by
    rw [← pow_mul,root_order hj];exact dvd_mul_left _ _
  rw [root_filter hj hz,ite_eq_right (mt (root_order hj _).mp hv),Nat.cast_zero,zero_mul,mul_zero]

theorem wave_bound_joint {J M K H L : ℕ} (hk : 0 < K) (hl : 0 < L) (hm : M=J*K^2)
    (hj : 6*L^3 ≤ J) (hf : 2*L^2*H < J) (a : ℕ) {p : Pair} (hp : p ∈ rectangle M H) :
    ‖∑ j ∈ range J, wave M p (jointPoint K a j)‖ ≤ 2*J/(L:ℝ) := by
  have hj' : 0 < J := by omega
  have hm' : 0 < M := by rw [hm];positivity
  have hd : J ∣ M := hm.symm ▸ dvd_mul_right _ _
  have hr : p.1 ∈ signedBand M H ∨ p.1=0 ∧ p.2 ∈ signedBand M H := by
    simp only [rectangle,mem_union,mem_product,mem_insert,mem_singleton] at hp
    tauto
  rcases hr with h|⟨h,h'⟩
  · let d := 2*p.1*a*K+p.2*K^2
    let c := p.1*a^2+p.2*K*a
    have he (j : ℕ) : wave M p (jointPoint K a j) = chirp M (p.1*K^2) d c j := by
      simp only [wave,jointPoint,chirp,d,c];congr 1;ring
    simp only [he]
    apply short_sum hl hj
    · intro i;exact InjectiveSample.point_unit _ _
    intro y v hv hu
    exact chirp_cancel hk hj' hm d c y v (signed_nondiv hm' hd h (by omega)
      ((Nat.mul_le_mul_right _ (Nat.mul_le_mul_left 2 hu)).trans_lt hf))
  have hv : ¬ J ∣ p.2 := by
    have h₁ : H < J := (Nat.le_mul_of_pos_left H (by positivity : 0 < 2*L^2)).trans_lt hf
    simpa only [one_mul] using signed_nondiv hm' hd h' (by decide : 0 < 1) (by simpa using h₁)
  have he (j : ℕ) : wave M p (jointPoint K a j) =
      rootZ M^(p.2*K*a) * chirp J 0 p.2 0 j := by
    simp only [wave,jointPoint,h,zero_mul,zero_add,chirp,add_zero]
    rw [show p.2*(K*(a+K*j))=p.2*K*a+K^2*(p.2*j) by ring,pow_add,pow_mul _ (K^2),
      hm,root_scale (by positivity)]
  simp only [he,← mul_sum,linear_vanish hj' _ _ hv,mul_zero,norm_zero]
  positivity

end Cost
end
end AuxNiceness.C3

/- DiscrepI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
theorem rect_size (M H : ℕ) : (rectangle M H).card ≤ (2*H+1)^2 := by
  let S := signedBand M H
  have hs : S.card ≤ H+H := by
    apply (card_union_le _ _).trans
    simpa only [card_range] using Nat.add_le_add
      (card_image_le (s:=range H) (f:=fun i => i+1))
      (card_image_le (s:=range H) (f:=fun i => M-(i+1)))
  have hi : (insert 0 S).card ≤ 2*H+1 := (card_insert_le _ _).trans (by omega)
  have he : rectangle M H ⊆ (insert 0 S) ×ˢ (insert 0 S) := by
    intro x hx
    simp only [rectangle,mem_union,mem_product,mem_insert,mem_singleton] at hx
    simp only [S,mem_product,mem_insert];tauto
  apply (card_le_card he).trans
  rw [card_product,sq]
  exact Nat.mul_le_mul hi hi

def mixLoss (C B H R L : ℕ) :=
  padError C B H R + (2*(H:ℝ)+1)^2*(2/L)

theorem joint_discrepancy {J C B K H R L : ℕ} (hk : 0 < K) (hl : 0 < L)
    (hm : C*B=J*K^2) (hj : 6*L^3 ≤ J) (hf : 2*L^2*H < J)
    (hc : 0 < C) (hh : H < C*B) (hu : 0 < H) (hr : 0 < R)
    (a : ℕ) (A : Finset Pair) (ha : A ⊆ lattice B) :
    (∑ j ∈ range J, if cell C B (jointPoint K a j) ∈ A then (1:ℝ) else 0) ≤
      J*(A.card/(B:ℝ)^2+mixLoss C B H R L) := by
  let c := tapered (C*B) H (padded C R A)
  let S := rectangle (C*B) H
  have ht : ∑ p ∈ S, normSq (c p) ≤ 1 := tapered_bound hh hu _ (padded_bounds C R A)
  have hw (p : Pair) (hp : p ∈ S) : ‖c p‖ ≤ 1 := by
    have he := (single_le_sum (f:=fun p => normSq (c p)) (fun _ _ => normSq_nonneg _) hp).trans ht
    rw [normSq_eq_norm_sq] at he
    exact le_of_sq_le_sq (by simpa using he) (by norm_num)
  let f := fun j => (∑ p ∈ S, c p * wave (C*B) p (jointPoint K a j)).re
  have h₁ : ∑ j ∈ range J, f j ≤ (2*(H:ℝ)+1)^2*(2*J/L) := by
    unfold f
    rw [← Complex.re_sum,sum_comm]
    apply (Complex.re_le_norm _).trans
    apply le_trans (sum_cap _ _ (C:=2*(J:ℝ)/L) ?_) ?_
    · intro p hp
      rw [← mul_sum,norm_mul]
      exact (mul_le_of_le_one_left (norm_nonneg _) (hw p hp)).trans
        (wave_bound_joint hk hl hm hj hf a hp)
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast rect_size (C*B) H) (by positivity)
  have h₂ (j : ℕ) :
      (if cell C B (jointPoint K a j) ∈ A then (1:ℝ) else 0) ≤
        A.card/(B:ℝ)^2+padError C B H R + f j := by
    apply (joint_cover hc hh hu hr A (jointPoint K a j)).trans
    rw [smooth_band hh hu]
    unfold padError f c S
    have hb : 0 < B := by
      by_contra! h
      rw [Nat.eq_zero_of_le_zero h,mul_zero] at hh
      omega
    linarith only [pad_mass hc hb R A ha]
  apply (sum_le_sum (s:=range J) (fun j _ => h₂ j)).trans
  rw [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,mixLoss]
  apply (add_le_add le_rfl h₁).trans
  exact le_of_eq (by ring)

end Cost
end
end AuxNiceness.C3

/- TestI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
theorem finite_transfer {J B : ℕ} {E V : ℝ} (hv : 0 ≤ V)
    (X : ℕ → Pair) (hx : ∀ i ∈ range J, X i ∈ lattice B)
    (hd : ∀ A ⊆ lattice B, (∑ i ∈ range J, if X i ∈ A then (1:ℝ) else 0) ≤
      J*(A.card/(B:ℝ)^2+E)) (F : Pair → ℝ) (hf : ∀ p, 0 ≤ F p ∧ F p ≤ V) :
    ∑ i ∈ range J, F (X i) ≤ J*((∑ p ∈ lattice B, F p)/(B:ℝ)^2+V*E) := by
  let n := fun p => (((range J).filter fun i => X i=p).card:ℝ)
  have eq (f : Pair → ℝ) :
      ∑ i ∈ range J, f (X i) = ∑ p ∈ lattice B, n p*f p := by
    rw [← sum_fiberwise_of_maps_to hx]
    apply sum_congr rfl;intro p _
    rw [← nsmul_eq_mul,← sum_const]
    exact sum_congr rfl fun i hi => congrArg f (mem_filter.mp hi).2
  let d := fun p => n p-J/(B:ℝ)^2
  let A := (lattice B).filter fun p => 0 < d p
  have hs : A ⊆ lattice B := filter_subset _ _
  have he : ∑ p ∈ A, d p ≤ J*E := by
    have h := hd A hs
    rw [eq (fun p => if p ∈ A then 1 else 0)] at h
    have ht : (lattice B).filter (fun p => p ∈ A) = A := by
      ext p;rw [mem_filter];exact and_iff_right_of_imp (fun hp => hs hp)
    simp only [mul_ite,mul_one,mul_zero,← sum_filter,ht] at h
    unfold d
    rw [sum_sub_distrib,sum_const,nsmul_eq_mul]
    simp only [div_eq_mul_inv] at h ⊢
    linarith only [h]
  have hw : ∑ p ∈ lattice B, d p*F p ≤ (∑ p ∈ A, d p)*V := by
    rw [sum_mul,show A=(lattice B).filter (fun p => 0 < d p) from rfl,sum_filter]
    apply sum_le_sum;intro p _
    split
    next h => exact mul_le_mul_of_nonneg_left (hf p).2 h.le
    next h => exact mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt h) (hf p).1
  have hu := hw.trans (mul_le_mul_of_nonneg_right he hv)
  simp only [d,sub_mul,sum_sub_distrib,← mul_sum] at hu
  rw [eq]
  simp only [div_eq_mul_inv] at hu ⊢
  linarith only [hu]

end Cost
end
end AuxNiceness.C3

/- FloorI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def fuzz (Y : ℕ) := 2+2*Y+Y^2

theorem coarse_sandwich {K W Y y : ℕ} (hk : 0 < K) (hw : 0 < W) (hy : y < Y) (w : ℕ) :
    let C := K*W
    let m := w^2/C + (2*(w/W)*y)/K
    m ≤ (w+y)^2/C ∧ (w+y)^2/C ≤ m+fuzz Y := by
  let C := K*W
  let d := w/W
  let v := 2*d*y
  have hp : 0 < C := by unfold C;positivity
  have hr : (w+y)^2 =
      C*(w^2/C+v/K)+(w^2%C+W*(v%K)+2*(w%W)*y+y^2) := by
    have e₁ := Nat.mod_add_div (w^2) C
    have e₂ := congrArg (fun x => W*x) (Nat.mod_add_div v K)
    have e₃ := congrArg (fun x => 2*x*y) (Nat.mod_add_div w W)
    dsimp only [v,d,C] at *
    linarith only [e₁,e₂,e₃]
  let r := w^2%C+W*(v%K)+2*(w%W)*y+y^2
  have h₁ : w%W ≤ C := (Nat.mod_lt w hw).le.trans (Nat.le_mul_of_pos_left _ hk)
  have h₂ : W*(v%K) ≤ C := by
    unfold C;rw [mul_comm K];exact Nat.mul_le_mul_left _ (Nat.mod_lt v hk).le
  have hs : r ≤ C*fuzz Y := by
    have h₃ : 2*(w%W)*y ≤ 2*C*Y := by gcongr
    have h₄ : y^2 ≤ C*Y^2 := (Nat.pow_le_pow_left hy.le 2).trans (Nat.le_mul_of_pos_left _ hp)
    unfold r fuzz
    linarith only [(Nat.mod_lt (w^2) hp).le,h₂,h₃,h₄]
  have ht : r/C ≤ fuzz Y := by
    simpa only [Nat.mul_div_cancel_left _ hp] using Nat.div_le_div_right (c:=C) hs
  change w^2/C+v/K ≤ (w+y)^2/C ∧ (w+y)^2/C ≤ w^2/C+v/K+fuzz Y
  rw [hr,add_comm (C*_ : ℕ),Nat.add_mul_div_left _ _ hp]
  rw [add_comm (_ / C) (w^2/C+v/K)]
  exact ⟨Nat.le_add_right _ _,Nat.add_le_add_left ht _⟩

theorem no_cross {x m D E : ℕ} (hd : 0 < D) (hx : m ≤ x) (hu : x ≤ m+E)
    (h : m%D+E < D) : x/D=m/D := by
  have he := Nat.mod_add_div m D
  have hl := Nat.div_le_div_right (c:=D) hx
  have ht : x/D < m/D+1 := by
    rw [Nat.div_lt_iff_lt_mul hd,mul_comm,mul_add,mul_one];omega
  omega

end Cost
end
end AuxNiceness.C3

/- StableI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def coarse (K W D a j : ℕ) := cell (K*W) (D*K) (jointPoint K a j)
def intercept (K y : ℕ) (p : Pair) := p.1+2*p.2*y/K
def danger (K D Y : ℕ) (p : Pair) : Prop :=
  ∃ y ∈ range Y, D ≤ intercept K y p % D + fuzz Y
def idealIndex (K D a : ℕ) (p : Pair) (y z : ℕ) :=
  (intercept K y p/D + 2*a*z + 2*z*y)%K

theorem coarse_index {K W D a j : ℕ} (hk : 0 < K) (hw : 0 < W)
    (ha : a < K) (hj : j < W*D) (y : ℕ) :
    intercept K y (coarse K W D a j) % (D*K) =
      (((a+K*j)^2/(K*W)) + 2*((a+K*j)/W)*y/K)%(D*K) := by
  have hl : (a+K*j)/W < D*K := by
    rw [Nat.div_lt_iff_lt_mul hw,show D*K*W=K*(W*D) by ring]
    have he := Nat.mul_le_mul_left K (show j+1 ≤ W*D from hj)
    rw [mul_add,mul_one] at he
    omega
  simp only [intercept,coarse,cell,jointPoint,Nat.mul_div_mul_left _ _ hk,
    Nat.mod_eq_of_lt hl,Nat.mod_add_mod]

theorem stable {K W D a j y Y : ℕ} (hk : 0 < K) (hw : 0 < W) (hd : 0 < D)
    (ha : a < K) (hj : j < W*D) (hy : y < Y) (z : ℕ)
    (hs : ¬ danger K D Y (coarse K W D a j)) :
    (a+K*j+y+K*W*D*z)^2/(K*W*D)%K = idealIndex K D a (coarse K W D a j) y z := by
  let w := a+K*j
  let m := w^2/(K*W)+2*(w/W)*y/K
  let p := coarse K W D a j
  have he : intercept K y p%(D*K)=m%(D*K) := coarse_index hk hw ha hj y
  have he₁ := congrArg (fun i => i%D) he
  have he₂ := congrArg (fun i => i/D) he
  simp only [Nat.mod_mul_right_mod] at he₁
  simp only [Nat.mod_mul_right_div_self] at he₂
  have hl : m%D+fuzz Y < D := by
    rw [← he₁]
    exact lt_of_not_ge fun h => hs ⟨y,mem_range.mpr hy,h⟩
  obtain ⟨h₁,h₂⟩ := coarse_sandwich hk hw hy w
  have hc := no_cross hd h₁ h₂ hl
  have hm : Nat.ModEq K (w+y) (a+y) :=
    (show Nat.ModEq K w a from Nat.add_mul_mod_self_left _ _ _).add_right _
  rw [square_lift (by positivity) (dvd_mul_of_dvd_left (dvd_mul_right K W) D),
    ← Nat.div_div_eq_div_mul,hc,idealIndex,add_assoc _ (2*a*z),
    show 2*a*z+2*z*y=2*(a+y)*z by ring]
  exact Nat.ModEq.add (show Nat.ModEq K (m/D) (intercept K y p/D) from he₂.symm)
    ((hm.mul_left 2).mul_right z)

end Cost
end
end AuxNiceness.C3

/- EdgeI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
open scoped Classical

theorem shifted_edge (D K R t : ℕ) :
    (∑ x ∈ range (D*K), if edge D R (x+t) then (1:ℝ) else 0) ≤ K*(2*(R:ℝ)) := by
  let f := fun n => if edge D R n then (1:ℝ) else 0
  have h (n : ℕ) : f (D*K+n) = f n := by
    unfold f;split_ifs <;> simp_all [edge,Nat.mul_add_mod_self_left];omega
  have he := sum_range_add f t (D*K)
  rw [add_comm t (D*K),sum_range_add] at he
  simp only [h] at he
  have ht : (∑ x ∈ range (D*K), f (t+x)) = ∑ x ∈ range (D*K), f x := by linarith only [he]
  simp only [add_comm _ t]
  exact ht.le.trans (edge_mass D K R)

theorem danger_count (K D Y : ℕ) :
    (∑ p ∈ lattice (D*K), if danger K D Y p then (1:ℝ) else 0) ≤
      (Y:ℝ)*((D*K:ℕ)*(K*(2*(fuzz Y:ℝ)))) := by
  let f := fun (y : ℕ) (p : Pair) => if edge D (fuzz Y) (intercept K y p) then (1:ℝ) else 0
  have hn (y : ℕ) (p : Pair) : 0 ≤ f y p := by unfold f;split <;> norm_num
  apply le_trans (b:=∑ p ∈ lattice (D*K), ∑ y ∈ range Y, f y p)
  · apply sum_le_sum;intro p _
    split
    next h =>
      obtain ⟨y,hy,hv⟩ := h
      apply le_trans _ (single_le_sum (f:=fun i => f i p) (fun i _ => hn i p) hy)
      rw [show f y p = 1 from ite_eq_left (Or.inr hv)]
    next => exact sum_nonneg fun y _ => hn y p
  rw [sum_comm]
  apply le_trans (sum_le_card_nsmul _ _ (((D*K:ℕ):ℝ)*(K*(2*(fuzz Y:ℝ)))) ?_) (by simp)
  intro y _
  rw [lattice,sum_product,sum_comm]
  apply le_trans (sum_le_card_nsmul _ _ (K*(2*(fuzz Y:ℝ))) ?_) (by simp)
  intro d _
  exact shifted_edge D K (fuzz Y) (2*d*y/K)

def powerCorr (Y z u : ℕ) (F : ℕ → ℕ → ℂ) :=
  ‖∑ y ∈ range Y, F y z * (starRingEnd ℂ) (F y u)‖^2

def cap (Y : ℕ) := (9*(Y:ℝ))^2

theorem power_cap (Y z u : ℕ) (F : ℕ → ℕ → ℂ)
    (h : ∀ y t, ‖F y t‖ ≤ 3) : powerCorr Y z u F ≤ cap Y := by
  apply pow_le_pow_left₀ (norm_nonneg _) _ 2
  apply le_trans (sum_cap _ _ (C:=9) ?_) (by rw [card_range,mul_comm])
  intro y _
  rw [norm_mul,Complex.norm_conj]
  exact (mul_le_mul (h _ _) (h _ _) (norm_nonneg _) (by norm_num)).trans (by norm_num)

end Cost
end
end AuxNiceness.C3

/- TransferI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
open scoped Classical

structure Mesh (K W D H R L : ℕ) : Prop where
  kp : 0 < K
  wp : 0 < W
  dp : 0 < D
  hp : 0 < H
  rp : 0 < R
  lp : 0 < L
  room : 6*L^3 ≤ W*D
  short : 2*L^2*H < W*D

def mixTotal (K W D H R L Y : ℕ) :=
  mixLoss (K*W) (D*K) H R L + (2*(Y:ℝ)*fuzz Y)/D

def model (K D a Y z u : ℕ) (f : ℕ → ℂ) (p : Pair) :=
  powerCorr Y z u (fun y t => f (idealIndex K D a p y t))

def observed (K W D Y z u : ℕ) (f : ℕ → ℂ) (w : ℕ) :=
  powerCorr Y z u (fun y t => f ((w+y+K*W*D*t)^2/(K*W*D)%K))

theorem transfer_one {K W D H R L a : ℕ} (h : Mesh K W D H R L)
    (ha : a < K) (Y z u : ℕ) (f : ℕ → ℂ) (hf : ∀ i, ‖f i‖ ≤ 3) :
    (∑ j ∈ range (W*D), observed K W D Y z u f (a+K*j)) ≤
      (W*D:ℕ)*((∑ p ∈ lattice (D*K), model K D a Y z u f p)/((D*K:ℕ):ℝ)^2 +
        cap Y*mixTotal K W D H R L Y) := by
  have hk := h.kp
  have hw := h.wp
  have hd := h.dp
  have hl := h.lp
  have hc : K*W*(D*K)=W*D*K^2 := by ring
  have hh : H < K*W*(D*K) := by
    rw [hc]
    exact ((Nat.le_mul_of_pos_left _ (by positivity : 0 < 2*L^2)).trans_lt h.short).trans_le
      (Nat.le_mul_of_pos_right _ (by positivity))
  let X := coarse K W D a
  let G := model K D a Y z u f
  let F := fun p => if danger K D Y p then cap Y else G p
  have hx (j : ℕ) (_ : j ∈ range (W*D)) : X j ∈ lattice (D*K) :=
    mem_product.mpr ⟨mem_range.mpr (Nat.mod_lt _ (by positivity)),
      mem_range.mpr (Nat.mod_lt _ (by positivity))⟩
  have hl' (p : Pair) : 0 ≤ G p := sq_nonneg _
  have hn : 0 ≤ cap Y := sq_nonneg _
  have ht (p : Pair) : 0 ≤ F p ∧ F p ≤ cap Y := by
    unfold F;split
    · exact ⟨hn,le_rfl⟩
    exact ⟨hl' p,power_cap _ _ _ _ (fun _ _ => hf _)⟩
  have he (j : ℕ) (hj : j ∈ range (W*D)) : observed K W D Y z u f (a+K*j) ≤ F (X j) := by
    unfold F
    split
    · exact power_cap _ _ _ _ (fun _ _ => hf _)
    next hs =>
      unfold observed G model powerCorr
      apply le_of_eq
      congr 2
      apply sum_congr rfl;intro y hy
      simp only [X,stable hk hw hd ha (mem_range.mp hj) (mem_range.mp hy) _ hs]
  apply (sum_le_sum he).trans
  apply (finite_transfer hn X hx
    (joint_discrepancy hk hl hc h.room h.short (by positivity) hh h.hp h.rp a) F ht).trans
  have hs : (∑ p ∈ lattice (D*K), F p) ≤ (∑ p ∈ lattice (D*K), G p) +
      cap Y * (Y*((D*K:ℕ)*(K*(2*(fuzz Y:ℝ))))) := by
    apply le_trans _ (add_le_add le_rfl (mul_le_mul_of_nonneg_left (danger_count K D Y) hn))
    rw [mul_sum,← sum_add_distrib]
    apply sum_le_sum;intro p _
    unfold F;split <;> simp [hl']
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply (add_le_add (div_le_div_of_nonneg_right hs (sq_nonneg _)) le_rfl).trans
  unfold mixTotal G
  push_cast
  apply le_of_eq
  field_simp
  ring

end Cost
end
end AuxNiceness.C3

/- MeshI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
theorem mesh_plan {K W : ℕ} (hk : 6 ≤ K) (hw : K^72 ≤ W) :
    Mesh K W (K^6) (K^10) W (K^23) := by
  have hp : 0 < K := by omega
  have hw' : 0 < W := lt_of_lt_of_le (by positivity) hw
  refine ⟨hp,hw',by positivity,by positivity,hw',by positivity,?_,?_⟩
  · calc
      _ ≤ K*(K^23)^3 := Nat.mul_le_mul_right _ hk
      _ = K^70 := by ring
      _ ≤ K^78 := Nat.pow_le_pow_right hp (by decide)
      _ = K^72*K^6 := by ring
      _ ≤ _ := Nat.mul_le_mul_right _ hw
  calc
    _ < K*(K^23)^2*K^10 := by gcongr; omega
    _ = K^57 := by ring
    _ ≤ K^78 := Nat.pow_le_pow_right hp (by decide)
    _ = K^72*K^6 := by ring
    _ ≤ _ := Nat.mul_le_mul_right _ hw

theorem mesh_loss {K W Y : ℕ} (hk : 6 ≤ K) (hw : 0 < W) (hy : Y ≤ K) :
    mixTotal K W (K^6) (K^10) W (K^23) Y ≤ 128/(K:ℝ) := by
  have hp : 0 < K := by omega
  have h : (1:ℝ) ≤ K := by exact_mod_cast (show 1 ≤ K by omega)
  have h₁ : (fuzz Y:ℝ) ≤ 5*(K:ℝ)^2 := by
    unfold fuzz;push_cast
    have hy' : (Y:ℝ) ≤ K := by exact_mod_cast hy
    nlinarith [Nat.cast_nonneg (α:=ℝ) Y]
  have h₂ : 2*(K:ℝ)^10+1 ≤ 3*(K:ℝ)^10 := by linarith [show 1 ≤ (K:ℝ)^10 from one_le_pow₀ h]
  unfold mixTotal mixLoss padError
  push_cast
  apply le_trans (b:=4*(W:ℝ)/(K*W)+96*(K*W*(K^6*K))/(W*K^10)+
      (3*(K:ℝ)^10)^2*(2/K^23)+(2*K*(5*(K:ℝ)^2))/K^6)
  · gcongr
  have he : 1 ≤ (K:ℝ)^2 := one_le_pow₀ h
  field_simp
  nlinarith

end Cost
end
end AuxNiceness.C3

/- AverageI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def avgPair (K D Y z u : ℕ) (f : ℕ → ℂ) :=
  (∑ a ∈ range K, (∑ p ∈ lattice (D*K), model K D a Y z u f p)/((D*K:ℕ):ℝ)^2) / K

def avgGrid (K D B Y : ℕ) (f : ℕ → ℂ) :=
  ∑ z ∈ range B, ∑ u ∈ range B, avgPair K D Y z u f

theorem pair_transfer {K W Y : ℕ} (hk : 6 ≤ K) (hw : K^72 ≤ W) (hy : Y ≤ K)
    (z u : ℕ) (f : ℕ → ℂ) (hf : ∀ i, ‖f i‖ ≤ 3) :
    let P := K*W*K^6
    (∑ w ∈ range P, observed K W (K^6) Y z u f w) ≤
      P*(avgPair K (K^6) Y z u f + cap Y*(128/(K:ℝ))) := by
  have h := mesh_plan hk hw
  have hp := h.kp
  dsimp only
  rw [mul_assoc K W,real_blocks,sum_comm]
  have hh (a : ℕ) (ha : a ∈ range K) :
      (∑ i ∈ range (W*K^6), observed K W (K^6) Y z u f (K*i+a)) ≤
      ((W*K^6:ℕ):ℝ)*((∑ p ∈ lattice (K^6*K), model K (K^6) a Y z u f p)/((K^6*K:ℕ):ℝ)^2+
        cap Y*(128/(K:ℝ))) := by
    simp only [add_comm _ a]
    apply (transfer_one h (mem_range.mp ha) Y z u f hf).trans
    exact mul_le_mul_of_nonneg_left (add_le_add le_rfl (mul_le_mul_of_nonneg_left
      (mesh_loss hk h.wp hy) (sq_nonneg _))) (by positivity)
  apply (sum_le_sum hh).trans
  rw [← mul_sum,sum_add_distrib,sum_const,card_range,nsmul_eq_mul,avgPair,Nat.cast_mul K]
  apply le_of_eq
  field_simp

theorem fourth_transfer {K W Y : ℕ} (hk : 6 ≤ K) (hw : K^72 ≤ W) (hy : Y ≤ K)
    (B : ℕ) (f : ℕ → ℂ) (hf : ∀ i, ‖f i‖ ≤ 3) :
    let P := K*W*K^6
    fourth P B Y (fun w y z => f ((w+y+P*z)^2/P%K)) ≤
      P*(avgGrid K (K^6) B Y f + (B:ℝ)*B*(cap Y*(128/(K:ℝ)))) := by
  let P := K*W*K^6
  change (∑ w ∈ range P, ∑ z ∈ range B, ∑ u ∈ range B, observed K W (K^6) Y z u f w) ≤ _
  rw [sum_comm]
  apply le_trans (b:=∑ z ∈ range B, ∑ u ∈ range B,
    (P:ℝ)*(avgPair K (K^6) Y z u f+cap Y*(128/(K:ℝ))))
  · apply sum_le_sum;intro z _
    rw [sum_comm]
    exact sum_le_sum fun u _ => pair_transfer hk hw hy z u f hf
  simp only [← mul_sum,sum_add_distrib,sum_const,card_range,nsmul_eq_mul,avgGrid]
  exact le_of_eq (by unfold P;ring)

end Cost
end
end AuxNiceness.C3

/- WindowI -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open Real

theorem mesh_scales {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s) (hg : 48000 ≤ G) :
    let g := gapFor b s G
    let K := b^(2*g)
    let W := b^(rootLen b-15*g)
    6 ≤ K ∧ K^72 ≤ W ∧ b^(rootLen b-g) = K*W*K^6 ∧
      shiftWindow b g ≤ K ∧ exp (240*(b:ℝ)) ≤ K := by
  let g := gapFor b s G
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 0 < b := by omega
  have ht := (Nat.mul_le_mul_right (b/s) hs).trans (Nat.mul_div_le b s)
  rw [mul_assoc] at ht
  have hr : 159*g ≤ rootLen b := by unfold rootLen g gapFor;omega
  have hv : extraFor b s ≤ g := Nat.mul_le_mul_right _ (by omega : 2000 ≤ G)
  have hq : exp (240*(b:ℝ)) ≤ (b^(2*g):ℕ) := by
    apply (cutoff_bottom b).trans
    apply Nat.cast_le.mpr
    have hl : 1 ≤ cutoff b 10 := by
      exact_mod_cast (one_le_exp (by positivity : 0 ≤ 240*(b:ℝ))).trans (cutoff_bottom b)
    have hh : cutoff b 10 ≤ cutoff b 10 ^ 5 := by
      simpa using (Nat.pow_le_pow_right hl (by decide : 1 ≤ 5))
    exact hh.trans ((window_growth he (by omega) hg).1.trans (Nat.pow_le_pow_right hb (by omega)))
  change 6 ≤ b^(2*g) ∧ _
  refine ⟨?_,?_,?_,?_,hq⟩
  · have hu : (1:ℝ) ≤ b := by exact_mod_cast hb
    exact_mod_cast (show (6:ℝ) ≤ (b^(2*g):ℕ) by linarith [add_one_le_exp (240*(b:ℝ))])
  · rw [← pow_mul]
    apply Nat.pow_le_pow_right hb
    unfold g at hr;omega
  · rw [← pow_mul,← pow_add,← pow_add]
    congr 1;unfold g at hr;omega
  · have h₁ : shiftWindow b g ≤ b^g := by
      apply Nat.cast_le (α:=ℝ) |>.mp
      rw [Nat.cast_pow]
      exact (Nat.floor_le (by positivity : 0 ≤ (b:ℝ)^g * exp (-40*(b:ℝ)))).trans
        (mul_le_of_le_one_right (by positivity) (exp_le_one_iff.mpr (by linarith)))
    exact h₁.trans (Nat.pow_le_pow_right hb (by unfold g;omega))

theorem loss_budget {b K : ℕ} (hb : 300 ≤ b) (hk : exp (240*(b:ℝ)) ≤ K) (Y : ℕ) :
    cap Y*(128/(K:ℝ)) ≤ (Y:ℝ)^2 * exp (-10*(b:ℝ))^4 / 2 := by
  have hp : (0:ℝ) < K := (exp_pos _).trans_le hk
  have ht : 20736 ≤ exp (-10*(b:ℝ))^4*K := by
    apply le_trans _ (mul_le_mul_of_nonneg_left hk (by positivity : 0 ≤ exp (-10*(b:ℝ))^4))
    rw [← exp_nat_mul,← exp_add]
    have he : 20736 ≤ exp (200*(b:ℝ)) := by
      have h : (300:ℝ) ≤ b := by exact_mod_cast hb
      linarith only [add_one_le_exp (200*(b:ℝ)),h]
    push_cast
    ring_nf
    simpa only [mul_comm (200:ℝ)] using he
  rw [cap,← mul_div_assoc,div_le_iff₀ hp]
  linarith only [mul_le_mul_of_nonneg_left ht (sq_nonneg (Y:ℝ))]

end Cost
end
end AuxNiceness.C3

/- BridgeI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def profile (b g v Q : ℕ) (k : Key) (n : ℕ) :=
  residual b Q (b^(2*(g-v))) (table b g v Q [] [] (k.1.toList ++ k.2.toList))
    (n%b^v) (n/b^(v+2*(g-v))) (n/b^v%b^(2*(g-v)))

theorem profile_actual {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ) (k : Key) (x z : ℕ) :
    valueS b g v Q k x z =
      profile b g v Q k ((x+b^(rootLen b-g)*z)^2/b^(rootLen b-g)%b^(2*g)) := by
  have hv := H.shift
  have hg := H.gap
  have he (n : ℕ) : middle b g v n = central b g n / b^v % b^(2*(g-v)) := by
    rw [middle,central,show rootLen b-(g-v) = rootLen b-g+v by omega,
      pow_add,← Nat.div_div_eq_div_mul,show 2*g=v+(2*(g-v)+v) by omega,
      pow_add b v,Nat.mod_mul_right_div_self,pow_add,Nat.mod_mul_right_mod]
  rw [valueS,sampleSet,he];rfl

def gridMoment (b g v : ℕ) :=
  let B := b^g
  let K := b^(2*g)
  let Y := shiftWindow b g
  ∀ k ∈ keys b, avgGrid K (K^6) B Y (profile b g v (cutoff b 10) k) ≤
    (B:ℝ)*B*(Y^2 * Real.exp (-10*(b:ℝ))^4/2)

theorem moment_from_grid {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s) (hg : 48000 ≤ G)
    (ha : ¬ 4 ∣ s) (h : gridMoment b (gapFor b s G) (extraFor b s)) :
    squareMoment b (gapFor b s G) (extraFor b s) := by
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have H := guard_bounds he (by omega) hg ha
  obtain ⟨hk,hw,hp,hy,ht⟩ := mesh_scales he hs hg
  let g := gapFor b s G
  let v := extraFor b s
  let K := b^(2*g)
  let B := b^g
  let Y := shiftWindow b g
  let W := b^(rootLen b-15*g)
  intro k hkey
  let f := profile b g v (cutoff b 10) k
  have hf : ∀ i, ‖f i‖ ≤ 3 := fun _ => table_bound H _ _ _ _ _ _ _
  have hh := fourth_transfer hk hw hy B f hf
  dsimp only at hh
  rw [← hp] at hh
  simp only [profile_actual H]
  apply hh.trans

  have hl := loss_budget (by omega : 300 ≤ b) ht Y
  have h₁ := add_le_add (h k hkey) (mul_le_mul_of_nonneg_left hl (by positivity : 0 ≤ (B:ℝ)*B))
  apply (mul_le_mul_of_nonneg_left h₁ (by positivity : (0:ℝ) ≤ (b^(rootLen b-g):ℕ))).trans
  apply le_of_eq
  unfold Y B g
  ring

theorem square_from_independent_grid {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s)
    (h : gridMoment b (gapFor b s G) (extraFor b s)) :
    squareComparison b (gapFor b s G) (extraFor b s) :=
  square_reduction he (by omega) hg ha (moment_from_grid he hs hg ha h)

end Cost
end
end AuxNiceness.C3

/- CoeffI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
local notation "cc" => starRingEnd ℂ

def dft (M : ℕ) (f : ℕ → ℂ) (h : ℕ) :=
  (∑ n ∈ range M, f n * cc (χ M h n)) / M

def unpack (T U : ℕ) (F : ℕ → ℕ → ℕ → ℂ) (n : ℕ) :=
  F (n%T) (n/(T*U)) (n/T%U)

theorem dft_unpack {T U K : ℕ} (ht : 0 < T) (hu : 0 < U)
    (hk : K=T*T*U) (F : ℕ → ℕ → ℕ → ℂ) (h : ℕ) :
    dft K (unpack T U F) h = gridCoeff T U K h F := by
  unfold dft gridCoeff
  have e : range K=range ((T*U)*T) := by rw [hk];congr 1;ring
  rw [e,complex_blocks]
  conv => lhs;arg 1;arg 2;ext j;rw [complex_blocks]
  conv => lhs;arg 1;arg 2;ext j;rw [sum_comm]
  rw [sum_comm]
  congr 1
  apply sum_congr rfl;intro i hi
  apply sum_congr rfl;intro j _
  apply sum_congr rfl;intro m hm
  have hi' := mem_range.mp hi
  have hm' := mem_range.mp hm
  have hl : T*m+i<T*U := by
    have hh := Nat.mul_le_mul_left T (show m+1 ≤ U from hm')
    rw [Nat.mul_succ] at hh;omega
  have ha : (i+T*m+T*U*j)/T = m+U*j := by
    rw [mul_assoc T U,Nat.add_mul_div_left _ _ ht,Nat.add_mul_div_left _ _ ht,Nat.div_eq_of_lt hi',
      zero_add]
  rw [show T*U*j+(T*m+i)=i+T*m+T*U*j by ring,unpack,ha,Nat.add_mul_mod_self_left,
    Nat.mod_eq_of_lt hm',Nat.add_mul_div_left _ _ (by positivity),Nat.div_eq_of_lt (by omega : i+T*m<T*U),
    zero_add,mul_assoc T U,Nat.add_mul_mod_self_left,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hi']
  simp [χ]

theorem profile_coeff {b g v : ℕ} (hb : 0 < b) (hv : v ≤ g) (Q h : ℕ) (k : Key) :
    dft (b^(2*g)) (profile b g v Q k) h =
    gridCoeff (b^v) (b^(2*(g-v))) (b^(2*g)) h
      (residual b Q (b^(2*(g-v))) (table b g v Q [] [] (k.1.toList ++ k.2.toList))) := by
  rw [← dft_unpack (by positivity) (by positivity) (by rw [← pow_add,← pow_add];congr 1;omega)]
  unfold profile unpack
  simp only [pow_add]

end Cost
end
end AuxNiceness.C3

/- AliasI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
local notation "cc" => starRingEnd ℂ
def liftStep (D K : ℕ) (f : ℕ → ℂ) (x : ℕ) := f (x/D%K)

theorem alias_factor {D K : ℕ} (hd : 0 < D) (hk : 0 < K) (f : ℕ → ℂ) (h : ℕ) :
    dft (D*K) (liftStep D K f) h = dft K f (h%K) *
      ((∑ i ∈ range D, cc (χ (D*K) h i)) / D) := by
  have he (j : ℕ) : χ (D*K) h (D*j) = χ K (h%K) j := by
    unfold χ
    rw [show h*(D*j)=D*(h*j) by ring,pow_mul _ D,mul_comm D K,root_scale hd,
      pow_mul,pow_mul _ (h%K),root_period hk]
  unfold dft
  rw [complex_blocks,Nat.cast_mul,div_mul_div_comm,mul_comm (K:ℂ),sum_mul_sum]
  congr 1
  apply sum_congr rfl;intro j hj
  apply sum_congr rfl;intro i hi
  have hu : χ (D*K) h (D*j+i) = χ K (h%K) j * χ (D*K) h i := by
    rw [← he];unfold χ;rw [mul_add,pow_add]
  rw [liftStep,hu,map_mul,add_comm (D*j),Nat.add_mul_div_left _ _ hd,
    Nat.div_eq_of_lt (mem_range.mp hi),zero_add,Nat.mod_eq_of_lt (mem_range.mp hj),mul_assoc]

theorem alias_le {D K : ℕ} (hd : 0 < D) (hk : 0 < K) (f : ℕ → ℂ) (h : ℕ) :
    ‖dft (D*K) (liftStep D K f) h‖ ≤ ‖dft K f (h%K)‖ := by
  rw [alias_factor hd hk,norm_mul]
  apply mul_le_of_le_one_right (norm_nonneg _)
  rw [norm_div,Complex.norm_natCast,div_le_one (by positivity)]
  apply le_trans (sum_cap _ _ (C:=1) ?_) (by simp)
  intro i _
  rw [Complex.norm_conj]
  exact (InjectiveSample.point_unit _ _).le

theorem dft_inverse {M : ℕ} (hm : 0 < M) (f : ℕ → ℂ) (x : ℕ) :
    ∑ h ∈ range M, dft M f h * χ M h x = f (x%M) := by
  have h₁ (h : ℕ) : χ M h x = rootZ M^((x%M)*h) := by
    rw [χ,mul_comm,pow_mul,pow_mul _ (x%M),root_period hm]
  simp only [dft,h₁,div_eq_mul_inv,sum_mul]
  rw [sum_comm]
  have he (i : ℕ) (hi : i ∈ range M) :
      (∑ h ∈ range M, f i * cc (χ M h i) * (M:ℂ)⁻¹ * rootZ M^(x%M*h)) =
      if x%M=i then f i else 0 := by
    calc
      _ = f i / M * (∑ h ∈ range M, rootZ M^(x%M*h) * cc (rootZ M^(i*h))) := by
        rw [mul_sum]
        apply sum_congr rfl;intro h _
        rw [χ,mul_comm h i];ring
      _ = _ := by
        rw [root_orthogonal hm (Nat.mod_lt _ hm) (mem_range.mp hi)]
        split
        · exact div_mul_cancel₀ _ (by exact_mod_cast hm.ne')
        simp
  rw [sum_congr rfl he]
  simp [Nat.mod_lt _ hm]

end Cost
end
end AuxNiceness.C3

/- SmoothI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def filtered (M H : ℕ) (f : ℕ → ℂ) (x : ℕ) :=
  ∑ i ∈ range M, (kernel M H i:ℂ)*f ((x+i)%M)

def spectrum (M H : ℕ) (f : ℕ → ℂ) (h : ℕ) := dft M f h * symbolK M H h

theorem filtered_eq {M : ℕ} (hm : 0 < M) (H : ℕ) (f : ℕ → ℂ) (x : ℕ) :
    filtered M H f x = ∑ h ∈ range M, spectrum M H f h * χ M h x := by
  unfold filtered spectrum symbolK
  simp only [← dft_inverse hm f,mul_sum,sum_mul]
  rw [sum_comm]
  apply sum_congr rfl;intro h _
  apply sum_congr rfl;intro i _
  rw [χ,χ,mul_add,pow_add];ring

theorem filtered_norm {M H : ℕ} (hh : H ≤ M) (hp : 0 < H)
    {f : ℕ → ℂ} (hf : ∀ i, ‖f i‖ ≤ 3) (x : ℕ) : ‖filtered M H f x‖ ≤ 3 := by
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=∑ i ∈ range M, kernel M H i*3)
  · apply sum_le_sum;intro i _
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (kernel_pos _ _ _)]
    exact mul_le_mul_of_nonneg_left (hf _) (kernel_pos _ _ _)
  rw [← sum_mul,kernel_sum (by omega) hh hp,one_mul]

theorem spectral_energy {M H : ℕ} (hh : H ≤ M) (hp : 0 < H)
    {f : ℕ → ℂ} (hf : ∀ i, ‖f i‖ ≤ 3) :
    ∑ h ∈ range M, ‖spectrum M H f h‖^2 ≤ 9 := by
  have hm : 0 < M := by omega
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ)<M)
  rw [← parse hm]
  apply le_trans (b:=∑ _x ∈ range M, (9:ℝ))
  · apply sum_le_sum;intro x _
    rw [← filtered_eq hm]
    exact (pow_le_pow_left₀ (norm_nonneg _) (filtered_norm hh hp hf x) 2).trans (by norm_num)
  rw [sum_const,card_range,nsmul_eq_mul]

theorem spectral_alias {D K H : ℕ} (hd : 0 < D) (hk : 0 < K)
    (hh : H ≤ D*K) (hp : 0 < H) (f : ℕ → ℂ) (h : ℕ) :
    ‖spectrum (D*K) H (liftStep D K f) h‖ ≤ ‖dft K f (h%K)‖ := by
  have hs := symbol_bound (by positivity : 0 < D*K) hh hp h
  rw [normSq_eq_norm_sq] at hs
  rw [spectrum,norm_mul]
  exact (mul_le_of_le_one_right (norm_nonneg _)
    (le_of_sq_le_sq (by simpa using hs) (by norm_num : (0:ℝ) ≤ 1))).trans (alias_le hd hk f h)

end Cost
end
end AuxNiceness.C3

/- RepeatI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
theorem repeated_sum {K : ℕ} (hk : 0 < K) (E t : ℕ) (f : ℕ → ℝ) :
    (∑ i ∈ range (K*E), f ((t+i)%K)) = (E:ℝ)*(∑ i ∈ range K, f i) := by
  let g := fun n => f (n%K)
  have h (n : ℕ) : g (K*E+n) = g n := by simp [g,Nat.mul_add_mod_self_left]
  have he := sum_range_add g t (K*E)
  rw [add_comm t (K*E),sum_range_add] at he
  simp only [h] at he
  have ht : (∑ i ∈ range (K*E), g (t+i)) = ∑ i ∈ range (K*E), g i := by linarith only [he]
  rw [show (∑ i ∈ range (K*E), f ((t+i)%K)) = _ from ht]
  apply mul_left_cancel₀ (by positivity : (K:ℝ) ≠ 0)
  unfold g
  rw [residue_average hk (dvd_mul_right _ _) f,Nat.cast_mul,mul_assoc]

theorem alias_budget {K D E : ℕ} (hk : 0 < K) (hh : K*E < D*K)
    (f : ℕ → ℝ) (hf : ∀ i, 0 ≤ f i) :
    (∑ h ∈ insert 0 (signedBand (D*K) (K*E)), f (h%K)) ≤
      (2*(E:ℝ)+1)*(∑ i ∈ range K, f i) := by
  have h₀ : 0 ∉ signedBand (D*K) (K*E) := by
    intro h;have := (band_inside hh h).1;omega
  rw [sum_insert h₀,Nat.zero_mod]
  apply (add_le_add (single_le_sum (f:=f) (fun i _ => hf i) (mem_range.mpr hk))
    (signed_sum hh.le (fun i => f (i%K)) (fun i => hf _))).trans
  have h₁ := repeated_sum hk E 1 f
  simp only [add_comm 1] at h₁
  have h₂ : (∑ i ∈ range (K*E), f ((D*K-(i+1))%K)) = E*(∑ i ∈ range K, f i) := by
    rw [← sum_range_reflect,← repeated_sum hk E (D*K-K*E)]
    apply sum_congr rfl;intro i hi
    have := mem_range.mp hi
    rw [show D*K-(K*E-1-i+1)=D*K-K*E+i by omega]
  rw [h₁,h₂]
  exact le_of_eq (by ring)

open scoped Classical

def minorCoeff (D K H R : ℕ) (f : ℕ → ℂ) (h : ℕ) :=
  if h%K ∈ majors K R then 0 else spectrum (D*K) H (liftStep D K f) h

def minorPoly (D K H R : ℕ) (f : ℕ → ℂ) (x : ℕ) :=
  ∑ h ∈ range (D*K), minorCoeff D K H R f h * χ (D*K) h x

theorem minor_energy {D K H : ℕ} (hh : H ≤ D*K) (hp : 0 < H) (R : ℕ)
    {f : ℕ → ℂ} (hf : ∀ i, ‖f i‖ ≤ 3) :
    ∑ h ∈ range (D*K), ‖minorCoeff D K H R f h‖^2 ≤ 9 := by
  apply le_trans _ (spectral_energy hh hp (f:=liftStep D K f) (fun _ => hf _))
  apply sum_le_sum;intro h _
  unfold minorCoeff;split
  · simp
  exact le_rfl

end Cost
end
end AuxNiceness.C3

/- TrimI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
open scoped Classical

theorem trim_error {K D E : ℕ} (hk : 0 < K) (hd : 0 < D)
    (hh : K*E < D*K) (hp : 0 < K*E) (R : ℕ) (f : ℕ → ℂ) (x : ℕ) :
    ‖filtered (D*K) (K*E) (liftStep D K f) x - minorPoly D K (K*E) R f x‖ ≤
    (2*(E:ℝ)+1)*(∑ h ∈ majors K R, ‖dft K f h‖) := by
  let S := insert 0 (signedBand (D*K) (K*E))
  let g := fun i => if i ∈ majors K R then ‖dft K f i‖ else 0
  have gn (i : ℕ) : 0 ≤ g i := by unfold g;split <;> simp
  have hs : S ⊆ range (D*K) := by
    intro i hi
    rcases mem_insert.mp hi with h|h
    · rw [h];exact mem_range.mpr (by positivity)
    exact mem_range.mpr (band_inside hh h).2
  have he : ∑ i ∈ range K, g i = ∑ h ∈ majors K R, ‖dft K f h‖ := by
    unfold g
    rw [← sum_filter]
    have ht : (range K).filter (fun i => i ∈ majors K R) = majors K R := by
      ext i;rw [mem_filter];exact and_iff_right_of_imp (fun hi => (mem_filter.mp hi).1)
    rw [ht]
  rw [filtered_eq (by positivity),minorPoly,← sum_sub_distrib,← he]
  apply le_trans _ (alias_budget hk hh g gn)
  rw [← sum_subset hs]
  · apply (norm_sum_le _ _).trans
    apply sum_le_sum;intro i _
    unfold minorCoeff g
    split
    · rw [zero_mul,sub_zero,norm_mul,show ‖χ (D*K) i x‖=1 from InjectiveSample.point_unit _ _,mul_one]
      exact spectral_alias hd hk hh.le hp f i
    simp
  intro i hi h
  have hz := off_band hh (mem_range.mp hi) h
  simp [minorCoeff,spectrum,hz]

theorem actual_trim {s b G D E : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hg : 48000 ≤ G)
    (hd : 0 < D) (hp : 0 < E) (hl : E < D) (k : Key) (x : ℕ) :
    let K := b^(2*gapFor b s G)
    let R := cutoff b 10
    let f := profile b (gapFor b s G) (extraFor b s) R k
    ‖filtered (D*K) (K*E) (liftStep D K f) x - minorPoly D K (K*E) R f x‖ ≤
      (2*(E:ℝ)+1)*Real.exp (-180*(b:ℝ)) := by
  have hb : 0 < b := he.symm ▸ pow_pos (by decide : 0 < (2:ℕ)) _
  have hv : extraFor b s ≤ gapFor b s G := Nat.mul_le_mul_right _ (by omega : 2000 ≤ G)
  apply (trim_error (by positivity) hd (by rw [mul_comm D];gcongr)
    (by positivity) _ _ _).trans
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  simp only [profile_coeff hb hv]
  exact actual_major he hs hg k

end Cost
end
end AuxNiceness.C3

/- NoiseI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def rim (D R n : ℕ) : ℝ := if edge D R n then 1 else 0

theorem noise_cell {D K H R i : ℕ} (hd : 0 < D) (hi : i < D*K)
    {f : ℕ → ℂ} (hf : ∀ i, ‖f i‖ ≤ 3) (x : ℕ) :
    ‖(kernel (D*K) H i:ℂ)*(liftStep D K f x-liftStep D K f ((x+i)%(D*K)))‖ ≤
      kernel (D*K) H i*(6*rim D R (x+i)) + 6*farK (D*K) H R i := by
  have hn := kernel_pos (D*K) H i
  have hs := far_pos (D*K) H R i
  have hu : 0 ≤ rim D R (x+i) := by unfold rim;split <;> norm_num
  rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg hn]
  have h : ‖liftStep D K f x-liftStep D K f ((x+i)%(D*K))‖ ≤ 6 :=
    (norm_sub_le _ _).trans ((add_le_add (hf _) (hf _)).trans (by norm_num))
  by_cases hh : R < min i (D*K-i)
  · apply (mul_le_mul_of_nonneg_left h hn).trans
    rw [farK,ite_eq_left hh,mul_comm _ (6:ℝ)]
    exact le_add_of_nonneg_left (by positivity)
  by_cases he : edge D R (x+i)
  · rw [rim,ite_eq_left he,mul_one]
    exact (mul_le_mul_of_nonneg_left h hn).trans (le_add_of_nonneg_right (by positivity))
  have he' : ¬ edge D R ((x+i)%(D*K)) := by
    unfold edge at *;rwa [Nat.mod_mul_right_mod]
  rw [liftStep,liftStep,stay_cell hd hi (le_of_not_gt hh) he',Nat.mod_mod,
    sub_self,norm_zero,mul_zero]
  positivity

def noiseLoss (D K H R : ℕ) : ℝ :=
  6*(K*(2*(R:ℝ)))+((D*K:ℕ):ℝ)*(6*(48*((D*K:ℕ):ℝ)/(R*H)))

theorem noise_total {D K H R : ℕ} (hd : 0 < D) (hk : 0 < K)
    (hh : H ≤ D*K) (hp : 0 < H) (hr : 0 < R)
    {f : ℕ → ℂ} (hf : ∀ i, ‖f i‖ ≤ 3) (t : ℕ) :
    ∑ x ∈ range (D*K), ‖liftStep D K f (x+t)-filtered (D*K) H (liftStep D K f) (x+t)‖ ≤
      noiseLoss D K H R := by
  let M := D*K
  have hm : 0 < M := by unfold M;positivity
  have he : (∑ i ∈ range M, (kernel M H i:ℂ)) = 1 := by
    rw [← Complex.ofReal_sum,kernel_sum hm hh hp,Complex.ofReal_one]
  apply le_trans (b:=∑ x ∈ range M, ∑ i ∈ range M,
    (kernel M H i*(6*rim D R (x+t+i)) + 6*farK M H R i))
  · apply sum_le_sum;intro x _
    have eq : liftStep D K f (x+t) =
        ∑ i ∈ range M, (kernel M H i:ℂ)*liftStep D K f (x+t) := by rw [← sum_mul,he,one_mul]
    rw [eq,filtered,← sum_sub_distrib]
    apply (norm_sum_le _ _).trans
    apply sum_le_sum;intro i hi
    rw [← mul_sub]
    exact noise_cell hd (mem_range.mp hi) hf _
  rw [sum_comm]
  apply le_trans (b:=∑ i ∈ range M,
    (kernel M H i*(6*(K*(2*(R:ℝ)))) + (M:ℝ)*(6*farK M H R i)))
  · apply sum_le_sum;intro i _
    simp only [sum_add_distrib,← mul_sum,sum_const,card_range,nsmul_eq_mul,Nat.add_assoc]
    exact add_le_add (mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left (shifted_edge D K R (t+i)) (by norm_num)) (kernel_pos _ _ _)) (le_of_eq (by ring))
  rw [sum_add_distrib,← sum_mul,← mul_sum,← mul_sum,kernel_sum hm hh hp,one_mul]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left (far_budget hm hp hr) (by norm_num)) (by positivity))

end Cost
end
end AuxNiceness.C3

/- PerturbI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
local notation "cc" => starRingEnd ℂ

def lineSum (Y z u : ℕ) (F : ℕ → ℕ → ℂ) :=
  ∑ y ∈ range Y, F y z * cc (F y u)

theorem line_cap (Y z u : ℕ) (F : ℕ → ℕ → ℂ)
    (h : ∀ y t, ‖F y t‖ ≤ 4) : ‖lineSum Y z u F‖ ≤ 16*Y := by
  apply le_trans (sum_cap _ _ (C:=16) ?_) (by rw [card_range,mul_comm])
  intro y _
  rw [norm_mul,Complex.norm_conj]
  exact (mul_le_mul (h _ _) (h _ _) (norm_nonneg _) (by norm_num)).trans (by norm_num)

theorem perturb (Y z u : ℕ) (F G : ℕ → ℕ → ℂ)
    (hf : ∀ y t, ‖F y t‖ ≤ 4) (hg : ∀ y t, ‖G y t‖ ≤ 4) :
    powerCorr Y z u F ≤ powerCorr Y z u G +
      128*Y*(∑ y ∈ range Y, (‖F y z-G y z‖+‖F y u-G y u‖)) := by
  let X := lineSum Y z u F
  let Z := lineSum Y z u G
  let e := ∑ y ∈ range Y, (‖F y z-G y z‖+‖F y u-G y u‖)
  have he : 0 ≤ e := sum_nonneg fun _ _ => by positivity
  have ht : ‖X-Z‖ ≤ 4*e := by
    unfold X Z lineSum e
    rw [← sum_sub_distrib,mul_sum]
    apply (norm_sum_le _ _).trans
    apply sum_le_sum;intro y _
    rw [show F y z*cc (F y u)-G y z*cc (G y u) =
      (F y z-G y z)*cc (F y u)+G y z*cc (F y u-G y u) by rw [map_sub];ring]
    apply (norm_add_le _ _).trans
    rw [norm_mul,norm_mul,Complex.norm_conj,Complex.norm_conj,mul_add,mul_comm (4:ℝ)]
    exact add_le_add (mul_le_mul_of_nonneg_left (hf _ _) (norm_nonneg _))
      (mul_le_mul_of_nonneg_right (hg _ _) (norm_nonneg _))
  have ha : ‖X‖-‖Z‖ ≤ 4*e := (norm_sub_norm_le _ _).trans ht
  have hb : ‖X‖+‖Z‖ ≤ 32*Y := by
    unfold X Z
    linarith only [line_cap Y z u F hf,line_cap Y z u G hg]
  change ‖X‖^2 ≤ ‖Z‖^2+128*Y*e
  linarith only [mul_le_mul_of_nonneg_right ha (by positivity : 0 ≤ ‖X‖+‖Z‖),
    mul_le_mul_of_nonneg_left hb (by positivity : 0 ≤ 4*e)]

def offsetI (K D a d y z : ℕ) := 2*d*y/K + D*(2*a*z+2*z*y)
def gridLine (K D a s d : ℕ) (F : ℕ → ℂ) (y z : ℕ) :=
  F (s+offsetI K D a d y z)

theorem model_eq {D : ℕ} (hd : 0 < D) (K a Y z u : ℕ) (f : ℕ → ℂ) (s d : ℕ) :
    model K D a Y z u f (s,d) =
      powerCorr Y z u (gridLine K D a s d (liftStep D K f)) := by
  unfold model
  have he : (fun y t => f (idealIndex K D a (s,d) y t)) =
      gridLine K D a s d (liftStep D K f) := by
    funext y t
    simp only [gridLine,liftStep,offsetI,idealIndex,intercept,← Nat.add_assoc,
      Nat.add_mul_div_left _ _ hd]
  rw [he]

end Cost
end
end AuxNiceness.C3

/- LineI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def gridPower (K D a Y z u : ℕ) (F : ℕ → ℂ) (p : Pair) :=
  powerCorr Y z u (gridLine K D a p.1 p.2 F)

structure Approx (M : ℕ) (F G : ℕ → ℂ) (ε : ℝ) : Prop where
  small : ∀ i, ‖F i‖ ≤ 4
  bounded : ∀ i, ‖G i‖ ≤ 4
  shift : ∀ t : ℕ, ∑ x ∈ range M, ‖F (x+t)-G (x+t)‖ ≤ M*ε

theorem line_transfer {K D : ℕ} {F G : ℕ → ℂ} {ε : ℝ} (h : Approx (D*K) F G ε)
    (a d Y z u : ℕ) :
    (∑ s ∈ range (D*K), gridPower K D a Y z u F (s,d)) ≤
    (∑ s ∈ range (D*K), gridPower K D a Y z u G (s,d)) +
      ((D*K:ℕ):ℝ)*(256*Y^2*ε) := by
  let X := fun s y t => ‖F (s+offsetI K D a d y t)-G (s+offsetI K D a d y t)‖
  have he (s : ℕ) : gridPower K D a Y z u F (s,d) ≤ gridPower K D a Y z u G (s,d) +
      128*Y*(∑ y ∈ range Y, (X s y z+X s y u)) :=
    perturb Y z u (gridLine K D a s d F) (gridLine K D a s d G)
      (fun _ _ => h.small _) (fun _ _ => h.bounded _)
  apply (sum_le_sum (s:=range (D*K)) (fun s _ => he s)).trans
  rw [sum_add_distrib,← mul_sum,sum_comm (s:=range (D*K)) (t:=range Y)]
  refine add_le_add le_rfl ?_
  have ht (y : ℕ) : ∑ s ∈ range (D*K), (X s y z+X s y u) ≤
      ((D*K:ℕ):ℝ)*ε+((D*K:ℕ):ℝ)*ε := by
    rw [sum_add_distrib]
    exact add_le_add (h.shift _) (h.shift _)
  apply (mul_le_mul_of_nonneg_left (sum_le_sum (s:=range Y) (fun i _ => ht i))
    (by positivity : 0 ≤ 128*(Y:ℝ))).trans
  rw [sum_const,card_range,nsmul_eq_mul];exact le_of_eq (by ring)

def spectralGrid (K D B Y : ℕ) (F : ℕ → ℂ) :=
  ∑ z ∈ range B, ∑ u ∈ range B, (∑ a ∈ range K,
    (∑ p ∈ lattice (D*K), gridPower K D a Y z u F p)/((D*K:ℕ):ℝ)^2)/(K:ℝ)

theorem grid_transfer {K D : ℕ} (hk : 0 < K) (hd : 0 < D)
    {f G : ℕ → ℂ} {ε : ℝ} (h : Approx (D*K) (liftStep D K f) G ε) (B Y : ℕ) :
    avgGrid K D B Y f ≤ spectralGrid K D B Y G + B*(B:ℝ)*(256*Y^2*ε) := by
  let M := D*K
  let T := 256*(Y:ℝ)^2*ε
  have hm : 0 < (M:ℝ) := by unfold M;positivity
  have step (a z u : ℕ) :
      (∑ p ∈ lattice M, model K D a Y z u f p)/(M:ℝ)^2 ≤
      (∑ p ∈ lattice M, gridPower K D a Y z u G p)/(M:ℝ)^2+T := by
    rw [lattice,sum_product,sum_product,sum_comm,sum_comm (s:=range M) (t:=range M)
      (f:=fun i j => gridPower K D a Y z u G (i,j))]
    simp only [model_eq hd]
    have he := sum_le_sum (s:=range M) (fun d _ => line_transfer h a d Y z u)
    rw [sum_add_distrib,sum_const,card_range,nsmul_eq_mul] at he
    apply (div_le_div_of_nonneg_right he (sq_nonneg _)).trans
    change (_+(M:ℝ)*(M*T))/(M:ℝ)^2 ≤ _
    rw [add_div,← mul_assoc,← sq,mul_div_cancel_left₀ _ (by positivity)]
  have pair (z u : ℕ) : avgPair K D Y z u f ≤ (∑ a ∈ range K,
      (∑ p ∈ lattice M, gridPower K D a Y z u G p)/(M:ℝ)^2)/(K:ℝ)+T := by
    apply (div_le_div_of_nonneg_right (sum_le_sum (s:=range K) (fun a _ => step a z u))
      (Nat.cast_nonneg K)).trans
    rw [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,add_div,mul_div_cancel_left₀ _ (by positivity)]
  apply (sum_le_sum (s:=range B) (fun z _ => sum_le_sum (s:=range B) (fun u _ => pair z u))).trans
  simp only [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,spectralGrid,M,T]
  exact le_of_eq (by ring)

end Cost
end
end AuxNiceness.C3

/- ScaleI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost


def widthI (b : ℕ) := ⌊Real.exp (45*(b:ℝ))⌋₊

theorem floor_half {x : ℝ} (h : 1 ≤ x) : x ≤ 2*(⌊x⌋₊:ℝ) := by
  have he : 1 ≤ ⌊x⌋₊ := Nat.le_floor (by simpa using h)
  have ht : (1:ℝ) ≤ ⌊x⌋₊ := by exact_mod_cast he
  linarith [Nat.lt_floor_add_one x]

theorem width_room {b D : ℕ} (hb : 300 ≤ b) (hd : Real.exp (240*(b:ℝ)) ≤ D) :
    0 < widthI b ∧ (widthI b)^2 < D ∧
    (2*(((widthI b)^2:ℕ):ℝ)+1)*Real.exp (-180*(b:ℝ)) ≤ 1/widthI b := by
  let x := Real.exp (45*(b:ℝ))
  have hx : 1 ≤ x := Real.one_le_exp (by positivity)
  have he : 1 ≤ widthI b := Nat.le_floor (by simp)
  have h : (widthI b:ℝ) ≤ x := Nat.floor_le (by linarith)
  have ht : (300:ℝ) ≤ b := by exact_mod_cast hb
  refine ⟨he,?_,?_⟩
  · apply Nat.cast_lt (α:=ℝ) |>.mp
    rw [Nat.cast_pow]
    apply (pow_le_pow_left₀ (by positivity) h 2).trans_lt
    unfold x
    rw [← Real.exp_nat_mul]
    exact lt_of_lt_of_le (Real.exp_lt_exp.mpr (by push_cast;linarith)) hd
  have hp : 0 < (widthI b:ℝ) := by exact_mod_cast he
  rw [Nat.cast_pow,le_div_iff₀ hp,mul_right_comm]
  have hl : (2*(widthI b:ℝ)^2+1)*widthI b ≤ 3*x^3 := by
    have h₁ : (1:ℝ) ≤ widthI b := by exact_mod_cast he
    have h₂ : 1 ≤ (widthI b:ℝ)^2 := one_le_pow₀ h₁
    linarith only [pow_le_pow_left₀ (by positivity) h 3,
      mul_le_mul_of_nonneg_right h₂ hp.le]
  apply (mul_le_mul_of_nonneg_right hl (Real.exp_pos _).le).trans
  unfold x
  rw [← Real.exp_nat_mul,mul_assoc,← Real.exp_add,show ((3:ℕ):ℝ)*(45*b)+ -180*b = -(45*(b:ℝ)) by push_cast;ring,
    Real.exp_neg,← div_eq_mul_inv,div_le_one (Real.exp_pos _)]
  linarith only [ht,Real.add_one_le_exp (45*(b:ℝ))]

theorem noise_rate {K D A : ℕ} (hk : 0 < K) (ha : 0 < A) (hd : A^2 < D) :
    noiseLoss D K (K*A^2) (D/A) ≤ ((D*K:ℕ):ℝ)*(588/A) := by
  have hl : A ≤ D := (show A ≤ A^2 by simpa using Nat.pow_le_pow_right ha (by decide : 1 ≤ 2)).trans hd.le
  have hr := Nat.div_pos hl ha
  have hp : 0 < D := by omega
  have he : (D/A:ℕ)*A ≤ D := by rw [mul_comm];exact Nat.mul_div_le _ _
  have hf : D ≤ 2*((D/A)*A) := by
    have := Nat.div_add_mod D A
    have := Nat.mod_lt D ha
    have := Nat.le_mul_of_pos_right A hr
    rw [mul_comm (D/A)]
    omega
  have hu : ((D/A:ℕ):ℝ)*A ≤ D := by exact_mod_cast he
  have hv : (D:ℝ) ≤ 2*(((D/A:ℕ):ℝ)*A) := by exact_mod_cast hf
  unfold noiseLoss
  push_cast
  have h₁ : 6*((K:ℝ)*(2*((D/A:ℕ):ℝ))) ≤ (D:ℝ)*K*(12/A) := by
    rw [← mul_div_assoc,le_div_iff₀ (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right hu (Nat.cast_nonneg (α:=ℝ) K)]
  have h₂ : 6*(48*((D:ℝ)*K)/(((D/A:ℕ):ℝ)*(K*A^2))) ≤ 576/A := by
    field_simp
    linarith only [hv]
  apply (add_le_add h₁ (mul_le_mul_of_nonneg_left h₂ (by positivity : 0 ≤ (D:ℝ)*K))).trans
  exact le_of_eq (by ring)

end Cost
end
end AuxNiceness.C3

/- BudgetI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
theorem approx_trim {K D A R : ℕ} (hk : 0 < K) (ha : 0 < A) (hd : A^2 < D)
    (f : ℕ → ℂ) (hf : ∀ i, ‖f i‖ ≤ 3)
    (h : ∀ x, ‖filtered (D*K) (K*A^2) (liftStep D K f) x -
      minorPoly D K (K*A^2) R f x‖ ≤ 1/(A:ℝ)) :
    Approx (D*K) (liftStep D K f) (minorPoly D K (K*A^2) R f) (589/(A:ℝ)) := by
  have hu : 1/(A:ℝ) ≤ 1 := (div_le_one (by positivity)).mpr (by exact_mod_cast ha)
  have hp : 0 < D := by omega
  have hh : K*A^2 ≤ D*K := by rw [mul_comm D];gcongr
  have hr : 0 < D/A := Nat.div_pos
    ((show A ≤ A^2 by simpa using Nat.pow_le_pow_right ha (by decide : 1 ≤ 2)).trans hd.le) ha
  have hl : ∀ i, ‖liftStep D K f i‖ ≤ 3 := fun i => hf _
  refine ⟨fun i => (hl i).trans (by norm_num),?_,?_⟩
  · intro i
    have ht := norm_sub_norm_le (minorPoly D K (K*A^2) R f i)
      (filtered (D*K) (K*A^2) (liftStep D K f) i)
    rw [norm_sub_rev] at ht
    linarith only [ht,h i,hu,filtered_norm hh (by positivity) hl i]
  intro t
  let G := filtered (D*K) (K*A^2) (liftStep D K f)
  apply le_trans (b:=∑ x ∈ range (D*K), (‖liftStep D K f (x+t)-G (x+t)‖+1/(A:ℝ)))
  · apply sum_le_sum;intro x _
    exact (norm_sub_le_norm_sub_add_norm_sub _ (G (x+t)) _).trans (add_le_add le_rfl (h _))
  rw [sum_add_distrib,sum_const,card_range,nsmul_eq_mul]
  apply (add_le_add ((noise_total hp hk hh (by positivity) hr hf t).trans
    (noise_rate hk ha hd)) le_rfl).trans
  exact le_of_eq (by ring)

theorem perturb_budget {b : ℕ} (hb : 300 ≤ b) (Y : ℕ) :
    256*(Y:ℝ)^2*(589/widthI b) ≤ (Y:ℝ)^2 * Real.exp (-10*(b:ℝ))^4 / 4 := by
  have hx : Real.exp (45*(b:ℝ)) ≤ 2*(widthI b:ℝ) :=
    floor_half (Real.one_le_exp (by positivity))
  have hw : 0 < (widthI b:ℝ) := by linarith [Real.exp_pos (45*(b:ℝ))]
  have he : 1206272 ≤ Real.exp (5*(b:ℝ)) := by
    have h : (300:ℝ) ≤ b := by exact_mod_cast hb
    have ht : 500 ≤ Real.exp (5*(b:ℝ)/3) := by
      have hm := Real.add_one_le_exp (5*(b:ℝ)/3)
      linarith only [hm,h]
    have ht' := pow_le_pow_left₀ (by norm_num) ht 3
    rw [← Real.exp_nat_mul,show ((3:ℕ):ℝ)*(5*b/3)=5*(b:ℝ) by push_cast;ring] at ht'
    exact le_trans (by norm_num) ht'
  have hh : 603136 ≤ Real.exp (-10*(b:ℝ))^4*widthI b := by
    have hu := mul_le_mul_of_nonneg_left hx (by positivity : 0 ≤ Real.exp (-10*(b:ℝ))^4)
    rw [← Real.exp_nat_mul,← Real.exp_add,show ((4:ℕ):ℝ)*(-10*b)+45*b=5*(b:ℝ) by push_cast;ring] at hu
    rw [← Real.exp_nat_mul]
    linarith only [he,hu]
  rw [← mul_div_assoc,div_le_iff₀ hw]
  linarith only [mul_le_mul_of_nonneg_left hh (sq_nonneg (Y:ℝ))]

end Cost
end
end AuxNiceness.C3

/- MinorI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def clean (b g v : ℕ) (k : Key) :=
  let K := b^(2*g)
  minorPoly (K^6) K (K*(widthI b)^2) (cutoff b 10) (profile b g v (cutoff b 10) k)

def minorMoment (b g v : ℕ) :=
  let B := b^g
  let K := b^(2*g)
  let Y := shiftWindow b g
  ∀ k ∈ keys b, spectralGrid K (K^6) B Y (clean b g v k) ≤
    (B:ℝ)*B*(Y^2 * Real.exp (-10*(b:ℝ))^4/4)

theorem clean_approx {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s) (hg : 48000 ≤ G)
    (ha : ¬ 4 ∣ s) (k : Key) :
    let g := gapFor b s G
    let v := extraFor b s
    let K := b^(2*g)
    Approx (K^6*K) (liftStep (K^6) K (profile b g v (cutoff b 10) k))
      (clean b g v k) (589/(widthI b:ℝ)) := by
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have H := guard_bounds he (by omega) hg ha
  obtain ⟨hk,_,_,_,hd⟩ := mesh_scales he hs hg
  let K := b^(2*gapFor b s G)
  have hk' : 1 ≤ K := by unfold K;omega
  have hu : Real.exp (240*(b:ℝ)) ≤ (K^6:ℕ) := by
    apply hd.trans
    exact_mod_cast (show K ≤ K^6 by simpa using Nat.pow_le_pow_right hk' (by decide : 1 ≤ 6))
  obtain ⟨hp,hl,hr⟩ := width_room (by omega : 300 ≤ b) hu
  exact approx_trim (by omega : 0 < K) hp hl _ (fun _ => table_bound H _ _ _ _ _ _ _)
    (fun x => (actual_trim he (by omega) hg (by omega : 0 < K^6) (by positivity) hl k x).trans hr)

theorem grid_from_minor {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s) (hg : 48000 ≤ G)
    (ha : ¬ 4 ∣ s) (h : minorMoment b (gapFor b s G) (extraFor b s)) :
    gridMoment b (gapFor b s G) (extraFor b s) := by
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 0 < b := by omega
  intro k hk
  let B := b^gapFor b s G
  have he' := perturb_budget (by omega : 300 ≤ b) (shiftWindow b (gapFor b s G))
  apply (grid_transfer (by positivity) (by positivity) (clean_approx he hs hg ha k) _ _).trans
  apply (add_le_add (h k hk) (mul_le_mul_of_nonneg_left he'
    (by positivity : 0 ≤ (B:ℝ)*B))).trans
  exact le_of_eq (by unfold B;ring)

theorem square_from_minor {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s)
    (h : minorMoment b (gapFor b s G) (extraFor b s)) :
    squareComparison b (gapFor b s G) (extraFor b s) :=
  square_from_independent_grid he hs hg ha (grid_from_minor he hs hg ha h)

end Cost
end
end AuxNiceness.C3

/- RotateI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def rot (M H i : ℕ) := (M-H+i)%M

theorem rot_inj {M H : ℕ} (hn : 2*H+1 ≤ M) :
    Set.InjOn (rot M H) (range (2*H+1)) := by
  intro i hi j hj he
  have ht : Nat.ModEq M i j := Nat.ModEq.add_left_cancel' (M-H) he
  unfold Nat.ModEq at ht
  rw [Nat.mod_eq_of_lt ((mem_range.mp hi).trans_le hn),
    Nat.mod_eq_of_lt ((mem_range.mp hj).trans_le hn)] at ht
  exact ht

theorem rot_cover {M H : ℕ} (hn : 2*H+1 ≤ M) :
    insert 0 (signedBand M H) ⊆ (range (2*H+1)).image (rot M H) := by
  intro i hi
  rcases mem_insert.mp hi with h|h
  · exact mem_image.mpr ⟨H,mem_range.mpr (by omega),by rw [rot,Nat.sub_add_cancel (by omega),Nat.mod_self,h]⟩
  rcases mem_union.mp h with h|h <;> obtain ⟨j,hj,rfl⟩ := mem_image.mp h <;> have := mem_range.mp hj
  · exact mem_image.mpr ⟨H+(j+1),mem_range.mpr (by omega),by rw [rot,← add_assoc,
      Nat.sub_add_cancel (by omega),Nat.add_mod_left,Nat.mod_eq_of_lt (by omega)]⟩
  · exact mem_image.mpr ⟨H-(j+1),mem_range.mpr (by omega),by rw [rot,
      show M-H+(H-(j+1))=M-(j+1) by omega,Nat.mod_eq_of_lt (by omega)]⟩

theorem reindex_band {M H : ℕ} (hn : 2*H+1 ≤ M) (c : ℕ → ℂ)
    (hz : ∀ h < M, h ∉ insert 0 (signedBand M H) → c h=0) :
    ∑ h ∈ range M, c h = ∑ i ∈ range (2*H+1), c (rot M H i) := by
  rw [← sum_image (rot_inj hn)]
  symm
  apply sum_subset
  · intro i hi
    obtain ⟨j,_,rfl⟩ := mem_image.mp hi
    exact mem_range.mpr (Nat.mod_lt _ (by omega))
  intro i hi he
  exact hz i (mem_range.mp hi) (fun h => he (rot_cover hn h))

theorem rotated_energy {D K H : ℕ} (hn : 2*H+1 ≤ D*K) (hp : 0 < H) (R : ℕ)
    {f : ℕ → ℂ} (hf : ∀ i, ‖f i‖ ≤ 3) :
    ∑ i ∈ range (2*H+1), ‖minorCoeff D K H R f (rot (D*K) H i)‖^2 ≤ 9 := by
  rw [← sum_image (rot_inj hn) (f:=fun h => ‖minorCoeff D K H R f h‖^2)]
  apply le_trans _ (minor_energy (by omega : H ≤ D*K) hp R hf)
  apply sum_le_sum_of_subset_of_nonneg _ (fun _ _ _ => sq_nonneg _)
  intro i hi
  obtain ⟨j,_,rfl⟩ := mem_image.mp hi
  exact mem_range.mpr (Nat.mod_lt _ (by omega))

theorem rot_wave {M H : ℕ} (hm : 0 < M) (hh : H ≤ M) (i x : ℕ) :
    χ M H x * χ M (rot M H i) x = χ M i x := by
  rw [χ,χ,χ,rot,pow_mul,pow_mul _ (_%M),root_period hm,← mul_pow,← pow_add,
    ← add_assoc,Nat.add_sub_of_le hh,pow_add,(root_order hm _).mpr (dvd_refl _),one_mul,pow_mul]

end Cost
end
end AuxNiceness.C3

/- SeriesI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def drift (K D d z y : ℕ) := 2*d*y/K+D*(2*z*y)
def moving (K D H R d : ℕ) (f : ℕ → ℂ) (z y i : ℕ) :=
  let h := rot (D*K) H i
  minorCoeff D K H R f h * χ (D*K) h (drift K D d z y)

theorem basis_char {D : ℕ} (hd : 0 < D) (K z a s i : ℕ) :
    basisS K (D*K) z a s i = χ (D*K) i (s+D*(2*a*z)) := by
  rw [basisS,χ,show i*(s+D*(2*a*z))=D*(2*z*i*a)+i*s by ring,
    pow_add,pow_mul _ D,mul_comm D K,root_scale hd]

theorem series_eq {D K H : ℕ} (hd : 0 < D) (hn : 2*H+1 ≤ D*K)
    (R d a s z y : ℕ) (f : ℕ → ℂ) :
    seriesS (2*H+1) K (D*K) (moving K D H R d f) a s z y =
    basisS K (D*K) z a s H * gridLine K D a s d (minorPoly D K H R f) y z := by
  unfold seriesS gridLine minorPoly
  have he (h : ℕ) (hh : h < D*K) (ho : h ∉ insert 0 (signedBand (D*K) H)) :
      minorCoeff D K H R f h * χ (D*K) h (s+offsetI K D a d y z) = 0 := by
    simp [minorCoeff,spectrum,off_band (by omega : H < D*K) hh ho]
  rw [reindex_band hn _ he,mul_sum]
  apply sum_congr rfl;intro i _
  have eq (h : ℕ) : χ (D*K) h (s+offsetI K D a d y z) =
      χ (D*K) h (s+D*(2*a*z)) * χ (D*K) h (drift K D d z y) := by
    rw [χ,χ,χ,← pow_add];congr 1;unfold offsetI drift;ring
  rw [basis_char hd,basis_char hd,eq,← rot_wave (by omega : 0 < D*K) (by omega : H ≤ D*K) i]
  unfold moving;ring

theorem series_power {D K H : ℕ} (hd : 0 < D) (hn : 2*H+1 ≤ D*K)
    (R d a s z u Y : ℕ) (f : ℕ → ℂ) :
    gridPower K D a Y z u (minorPoly D K H R f) (s,d) =
      normSq (translatedCorr (2*H+1) K (D*K) Y (moving K D H R d f) a s z u) := by
  let F := gridLine K D a s d (minorPoly D K H R f)
  have he : translatedCorr (2*H+1) K (D*K) Y (moving K D H R d f) a s z u =
      (basisS K (D*K) z a s H * (starRingEnd ℂ) (basisS K (D*K) u a s H)) * lineSum Y z u F := by
    rw [translatedCorr,lineSum,mul_sum]
    apply sum_congr rfl;intro y _
    rw [series_eq hd hn,series_eq hd hn,map_mul]
    unfold F;ring
  rw [he,normSq_eq_norm_sq,norm_mul,norm_mul,Complex.norm_conj,basis_unit,basis_unit,one_mul,one_mul]
  rfl

theorem minor_pair_energy {D K H : ℕ} (hd : 0 < D) (hk : 0 < K)
    (hn : 2*(2*H+1) ≤ D*K) (R d z u Y : ℕ) (f : ℕ → ℂ) :
    (∑ a ∈ range K, ∑ s ∈ range (D*K), gridPower K D a Y z u (minorPoly D K H R f) (s,d)) ≤
    ((D*K:ℕ):ℝ)*((K:ℝ)*multi (2*H+1) K z u)*
      (∑ p ∈ lattice (2*H+1), normSq (diagonalS Y z u (moving K D H R d f) p)) := by
  simp only [series_power hd (by omega : 2*H+1 ≤ D*K)]
  exact correlation_energy hk (by positivity) hn Y z u _

end Cost
end
end AuxNiceness.C3

/- KernelI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
local notation "cc" => starRingEnd ℂ

def dirCost (K B Y h : ℕ) : ℝ :=
  Y*((B:ℝ)+2*∑ i ∈ range Y, ‖∑ z ∈ range B, χ K (2*h*(i+1)) z‖)

theorem twist_energy (K B Y h : ℕ) (w : ℕ → ℂ) (hw : ∀ y, normSq (w y)=1) :
    ∑ z ∈ range B, normSq (∑ y ∈ range Y, w y * χ K (2*h*y) z) ≤ dirCost K B Y h := by
  let F := fun z y => w y * χ K (2*h*y) z
  apply pair_energy B Y F _ (fun v => ‖∑ z ∈ range B, χ K (2*h*v) z‖) (fun _ => norm_nonneg _)
  · intro y v _
    have he (z : ℕ) : F z (y+v)*cc (F z y) =
        w (y+v)*cc (w y)*χ K (2*h*v) z := by
      have hu : χ K (2*h*y) z * cc (χ K (2*h*y) z) = 1 := by
        rw [Complex.mul_conj,χ,root_norm,Complex.ofReal_one]
      have ha : χ K (2*h*(y+v)) z = χ K (2*h*y) z*χ K (2*h*v) z := by
        rw [χ,χ,χ,← pow_add];congr 1;ring
      unfold F
      rw [ha,map_mul]
      calc
        _ = w (y+v)*cc (w y)*χ K (2*h*v) z*(χ K (2*h*y) z * cc (χ K (2*h*y) z)) := by ring
        _ = _ := by rw [hu,mul_one]
    simp only [he,← mul_sum]
    have hn (i : ℕ) : ‖w i‖=1 := by simp [Complex.norm_def,hw]
    apply (Complex.re_le_norm _).trans
    rw [norm_mul,norm_mul,Complex.norm_conj,hn,hn,one_mul,one_mul]
  · intro z y
    simp only [F,map_mul,hw,χ,root_norm,mul_one]

def costLimit (K B Y R : ℕ) (V : ℝ) : Prop :=
  ∀ h < K, h ∉ majors K R → dirCost K B Y h ≤ V

theorem chi_residue {K : ℕ} (hk : 0 < K) (h y z : ℕ) :
    χ K (2*h*y) z = χ K (2*(h%K)*y) z := by
  rw [χ,χ,show 2*h*y*z=h*(2*y*z) by ring,
    show 2*(h%K)*y*z=h%K*(2*y*z) by ring,pow_mul,pow_mul _ (h%K),root_period hk]

theorem drift_split {K D : ℕ} (hk : 0 < K) (hd : 0 < D) (d z y h : ℕ) :
    χ (D*K) h (drift K D d z y) =
      χ (D*K) h (2*d*y/K) * χ K (2*(h%K)*y) z := by
  rw [← chi_residue hk,χ,χ,χ,drift,mul_add,pow_add,
    show h*(D*(2*z*y))=D*(2*h*y*z) by ring,pow_mul _ D,mul_comm D K,root_scale hd]

end Cost
end
end AuxNiceness.C3

/- DiagI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
local notation "cc" => starRingEnd ℂ
theorem diagonal_sum {K D B Y R : ℕ} {V : ℝ} (hk : 0 < K) (hd : 0 < D)
    (hv : costLimit K B Y R V) (H d u : ℕ) (f : ℕ → ℂ) (p : Pair) :
    let c := fun i => minorCoeff D K H R f (rot (D*K) H i)
    (∑ z ∈ range B, normSq (diagonalS Y z u (moving K D H R d f) p)) ≤
      ‖c p.1‖^2 * ‖c p.2‖^2 * V := by
  let h := rot (D*K) H p.1
  let j := rot (D*K) H p.2
  let c := minorCoeff D K H R f
  let w := fun y => χ (D*K) h (2*d*y/K) * cc (χ (D*K) j (drift K D d u y))
  have hw (y : ℕ) : normSq (w y)=1 := by
    unfold w
    rw [map_mul,Complex.normSq_conj,χ,χ,root_norm,root_norm,mul_one]
  have he (z : ℕ) : diagonalS Y z u (moving K D H R d f) p =
      c h * cc (c j) * (∑ y ∈ range Y, w y * χ K (2*(h%K)*y) z) := by
    rw [diagonalS,mul_sum]
    apply sum_congr rfl;intro y _
    change c h * χ (D*K) h (drift K D d z y) * cc (c j * χ (D*K) j (drift K D d u y)) = _
    rw [drift_split hk hd,map_mul]
    unfold w;ring
  change _ ≤ ‖c h‖^2 * ‖c j‖^2 * V
  simp only [he,map_mul,Complex.normSq_conj,← mul_sum,← Complex.normSq_eq_norm_sq]
  by_cases hn : h%K ∈ majors K R
  · have hz : c h = 0 := by simp [c,minorCoeff,hn]
    simp [hz]
  have ht := (twist_energy K B Y (h%K) w hw).trans (hv _ (Nat.mod_lt _ hk) hn)
  exact mul_le_mul_of_nonneg_left ht (mul_nonneg (normSq_nonneg _) (normSq_nonneg _))

theorem diagonal_total {K D B Y R H : ℕ} {V : ℝ} (hk : 0 < K) (hd : 0 < D)
    (hv : costLimit K B Y R V) (hv' : 0 ≤ V) (hp : 0 < H) (hn : 2*H+1 ≤ D*K)
    (d u : ℕ) {f : ℕ → ℂ} (hf : ∀ i, ‖f i‖ ≤ 3) :
    (∑ z ∈ range B, ∑ p ∈ lattice (2*H+1), normSq (diagonalS Y z u (moving K D H R d f) p)) ≤
      81*V := by
  rw [sum_comm]
  apply (sum_le_sum (fun p _ => diagonal_sum hk hd hv H d u f p)).trans
  dsimp only
  rw [← sum_mul,lattice,sum_product]
  dsimp only
  simp only [← mul_sum,← sum_mul]
  have he := rotated_energy hn hp R hf
  exact mul_le_mul_of_nonneg_right ((mul_le_mul he he
    (sum_nonneg (fun _ _ => sq_nonneg _)) (by norm_num)).trans (by norm_num)) hv'

end Cost
end
end AuxNiceness.C3

/- CombineI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
def pairTotal (K D Y d z u : ℕ) (G : ℕ → ℂ) :=
  ∑ a ∈ range K, ∑ s ∈ range (D*K), gridPower K D a Y z u G (s,d)

theorem pair_limit {K D B Y R H : ℕ} {V : ℝ} (hk : 0 < K) (hd : 0 < D)
    (hv : costLimit K B Y R V) (hv' : 0 ≤ V) (hp : 0 < H) (hn : 2*(2*H+1) ≤ D*K)
    (d u L : ℕ) {f : ℕ → ℂ} (hf : ∀ i, ‖f i‖ ≤ 3)
    (hb : ∀ i, ‖minorPoly D K H R f i‖ ≤ 4) :
    let M := D*K
    (∑ z ∈ range B, pairTotal K D Y d z u (minorPoly D K H R f)) ≤
      (bad K B L u).card * (K*((M:ℝ)*(16*Y)^2)) +
      (M:ℝ)*((2*H+1:ℕ)*(L:ℝ)+K)*(81*V) := by
  let M := D*K
  let G := minorPoly D K H R f
  let A := (K:ℝ)*((M:ℝ)*(16*Y)^2)
  let C := (M:ℝ)*((2*H+1:ℕ)*(L:ℝ)+K)
  let F := fun z => ∑ p ∈ lattice (2*H+1), normSq (diagonalS Y z u (moving K D H R d f) p)
  have hf' (z : ℕ) : 0 ≤ F z := sum_nonneg fun _ _ => normSq_nonneg _
  have h (z : ℕ) (hz : z ∈ range B) : pairTotal K D Y d z u G ≤
      (if z ∈ bad K B L u then A else 0) + C*F z := by
    split
    · apply le_add_of_le_of_nonneg _ (mul_nonneg (by unfold C;positivity) (hf' z))
      apply le_trans (b:=∑ _a ∈ range K, ∑ _s ∈ range M, (16*(Y:ℝ))^2)
      · apply sum_le_sum;intro a _
        apply sum_le_sum;intro s _
        exact pow_le_pow_left₀ (norm_nonneg _) (line_cap Y z u (gridLine K D a s d G)
          (fun _ _ => hb _)) 2
      simp only [sum_const,card_range,nsmul_eq_mul,A];exact le_rfl
    next hbad =>
      have hl : K.gcd (stepSize z u) ≤ L :=
        le_of_not_gt fun h => hbad (mem_filter.mpr ⟨hz,Or.inr h⟩)
      rw [zero_add]
      apply (minor_pair_energy hd hk hn R d z u Y f).trans
      apply mul_le_mul_of_nonneg_right _ (hf' z)
      apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
      apply (multi_bound hk (2*H+1) z u).trans
      exact add_le_add (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hl) (Nat.cast_nonneg _)) le_rfl
  apply (sum_le_sum h).trans
  have hs : (range B).filter (fun z => z ∈ bad K B L u) = bad K B L u := by
    ext z;rw [mem_filter];exact and_iff_right_of_imp fun hz => (mem_filter.mp hz).1
  rw [sum_add_distrib,← sum_filter,hs,sum_const,nsmul_eq_mul,← mul_sum]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_left
    (diagonal_total hk hd hv hv' hp (by omega) d u hf) (by unfold C;positivity))

end Cost
end
end AuxNiceness.C3

/- NormalizeI -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
theorem spectral_average {K D : ℕ} (hk : 0 < K) (hd : 0 < D)
    (B Y : ℕ) (G : ℕ → ℂ) {T : ℝ}
    (ht : ∀ u < B, ∀ d, (∑ z ∈ range B, pairTotal K D Y d z u G) ≤
      ((D*K:ℕ):ℝ)*K*(B*T)) :
    spectralGrid K D B Y G ≤ (B:ℝ)*B*T := by
  let M := D*K
  have hp : 0 < (M:ℝ) := by unfold M;positivity
  unfold spectralGrid
  rw [sum_comm]
  apply le_trans (b:=∑ _u ∈ range B, (B:ℝ)*T)
  · apply sum_le_sum;intro u hu
    have he (z : ℕ) : (∑ a ∈ range K, (∑ p ∈ lattice M, gridPower K D a Y z u G p) /
        (M:ℝ)^2)/(K:ℝ) = (∑ d ∈ range M, pairTotal K D Y d z u G) / (M:ℝ)^2 / K := by
      simp only [lattice,sum_product,pairTotal,div_eq_mul_inv,← sum_mul]
      rw [sum_comm (s:=range M) (t:=range K)]
      congr 3
      funext a
      rw [sum_comm]
    change (∑ z ∈ range B, (∑ a ∈ range K, (∑ p ∈ lattice M, gridPower K D a Y z u G p) /
        (M:ℝ)^2)/(K:ℝ)) ≤ _
    simp only [he]
    simp only [div_eq_mul_inv,← sum_mul]
    rw [sum_comm]
    have hh := sum_le_sum (s:=range M) (fun d _ => ht u (mem_range.mp hu) d)
    rw [sum_const,card_range,nsmul_eq_mul] at hh
    apply (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hh
      (by positivity : 0 ≤ ((M:ℝ)^2)⁻¹)) (by positivity : 0 ≤ (K:ℝ)⁻¹)).trans
    change (M:ℝ)*(M*K*(B*T))*_ * _ ≤ _
    apply le_of_eq
    field_simp
  rw [sum_const,card_range,nsmul_eq_mul,mul_assoc]

end Cost
end
end AuxNiceness.C3

/- RatesI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
def gcdCut (b : ℕ) := ⌊exp (55*(b:ℝ))⌋₊

theorem bad_rate {b K B u : ℕ} (hb : 300 ≤ b) (hk : 0 < K) (hu : u < B)
    (hB : exp (55*(b:ℝ)) ≤ B) (ht : ((divisorsOf K).card:ℝ) ≤ exp b) :
    2048*((bad K B (gcdCut b) u).card:ℝ) ≤ B*exp (-40*(b:ℝ)) := by
  let L := gcdCut b
  have h₁ : (L:ℝ) ≤ B := (Nat.floor_le (exp_pos _).le).trans hB
  have h₂ : exp (55*(b:ℝ)) ≤ 2*L := floor_half (one_le_exp (by positivity))
  have hp : 0 < (L:ℝ) := by linarith [exp_pos (55*(b:ℝ))]
  have he : (L:ℝ)*(bad K B L u).card ≤ L+4*((divisorsOf K).card:ℝ)*B := by
    exact_mod_cast bad_count hk B L u hu
  have h : (L:ℝ)*(bad K B L u).card ≤ 5*exp b*B := by
    have hm := mul_le_mul_of_nonneg_right (one_le_exp (Nat.cast_nonneg (α:=ℝ) b))
      (Nat.cast_nonneg (α:=ℝ) B)
    linarith only [he,h₁,hm,mul_le_mul_of_nonneg_right ht (Nat.cast_nonneg (α:=ℝ) B)]
  have hm : 10240*exp b ≤ (L:ℝ)*exp (-40*(b:ℝ)) := by
    have hz : 20480 ≤ exp (14*(b:ℝ)) := by
      have hx : (300:ℝ) ≤ b := by exact_mod_cast hb
      have hc : 200 ≤ exp (7*(b:ℝ)) := by linarith only [hx,add_one_le_exp (7*(b:ℝ))]
      rw [show 14*(b:ℝ)=7*b+7*b by ring,exp_add]
      nlinarith
    have hw := mul_le_mul_of_nonneg_right hz (exp_pos (b:ℝ)).le
    have hy := mul_le_mul_of_nonneg_right h₂ (exp_pos (-40*(b:ℝ))).le
    rw [← exp_add] at hw hy
    rw [show 55*(b:ℝ)+ -40*b=14*b+b by ring] at hy
    linarith only [hw,hy]
  apply le_of_mul_le_mul_left _ hp
  change (L:ℝ)*(2048*(bad K B L u).card) ≤ _
  linarith only [h,mul_le_mul_of_nonneg_right hm (Nat.cast_nonneg (α:=ℝ) B)]

theorem good_rate {b K : ℕ} (hb : 300 ≤ b) (hk : 0 < K) :
    let H := K*(widthI b)^2
    (((2*H+1:ℕ):ℝ)*gcdCut b+K)*648*exp (-190*(b:ℝ)) ≤ K*exp (-40*(b:ℝ)) := by
  have h₁ : (widthI b:ℝ) ≤ exp (45*(b:ℝ)) := Nat.floor_le (exp_pos _).le
  have h₂ : (gcdCut b:ℝ) ≤ exp (55*(b:ℝ)) := Nat.floor_le (exp_pos _).le
  have h₃ : (1:ℝ) ≤ K := by exact_mod_cast hk
  have h₄ : 1 ≤ exp (45*(b:ℝ)) := one_le_exp (by positivity)
  have h₅ : 1 ≤ exp (55*(b:ℝ)) := one_le_exp (by positivity)
  dsimp only
  push_cast
  have he : 2*((K:ℝ)*(widthI b:ℝ)^2)+1 ≤ 3*K*exp (45*(b:ℝ))^2 := by
    have h := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) h₁ 2) (Nat.cast_nonneg (α:=ℝ) K)
    have h' : 1 ≤ (K:ℝ)*exp (45*(b:ℝ))^2 := one_le_mul_of_one_le_of_one_le h₃ (one_le_pow₀ h₄)
    linarith
  have hu := mul_le_mul he h₂ (by positivity) (by positivity)
  rw [← exp_nat_mul,mul_assoc,← exp_add] at hu
  have hw : 1 ≤ exp (((2:ℕ):ℝ)*(45*b)+55*b) := one_le_exp (by positivity)
  have hi := mul_le_mul_of_nonneg_left hw (Nat.cast_nonneg (α:=ℝ) K)
  apply le_trans (b:=4*K*exp (((2:ℕ):ℝ)*(45*b)+55*b)*648*exp (-190*(b:ℝ)))
  · exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
      (by linarith only [hu,hi]) (by norm_num)) (exp_pos _).le
  rw [mul_right_comm _ _ (648:ℝ),mul_assoc,← exp_add]
  have hl : 2592 ≤ exp (5*(b:ℝ)) := by
    have hm : (300:ℝ) ≤ b := by exact_mod_cast hb
    have hh : 100 ≤ exp ((5*(b:ℝ))/2) := by linarith only [hm,add_one_le_exp (5*(b:ℝ)/2)]
    rw [show 5*(b:ℝ)=5*b/2+5*b/2 by ring,exp_add]
    nlinarith
  have ht := mul_le_mul_of_nonneg_right hl (exp_pos (-45*(b:ℝ))).le
  rw [← exp_add,show 5*(b:ℝ)+ -45*b= -40*b by ring] at ht
  rw [show ((2:ℕ):ℝ)*(45*b)+55*b+ -190*b= -45*(b:ℝ) by push_cast;ring]
  linarith only [mul_le_mul_of_nonneg_left ht (Nat.cast_nonneg (α:=ℝ) K)]

end Cost
end
end AuxNiceness.C3

/- BoundI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
def minorLimit (b B Y : ℕ) := (B:ℝ)*Y^2*exp (-190*(b:ℝ))

theorem numerical_bound {b K B u : ℕ} (hb : 300 ≤ b) (hk : 0 < K) (hu : u < B)
    (hB : exp (55*(b:ℝ)) ≤ B) (ht : ((divisorsOf K).card:ℝ) ≤ exp b) (M Y : ℕ) :
    let H := K*(widthI b)^2
    let L := gcdCut b
    (bad K B L u).card * (K*((M:ℝ)*(16*Y)^2)) +
      (M:ℝ)*((2*H+1:ℕ)*(L:ℝ)+K)*(81*minorLimit b B Y) ≤
      (M:ℝ)*K*(B*(Y^2*exp (-10*(b:ℝ))^4/4)) := by
  dsimp only
  unfold minorLimit
  rw [← exp_nat_mul,show ((4:ℕ):ℝ)*(-10*b)= -40*(b:ℝ) by push_cast;ring]
  have h₁ := mul_le_mul_of_nonneg_right (bad_rate hb hk hu hB ht)
    (by positivity : 0 ≤ (K:ℝ)*M*Y^2)
  have h₂ := mul_le_mul_of_nonneg_right (good_rate hb hk)
    (by positivity : 0 ≤ (M:ℝ)*B*Y^2)
  linarith only [h₁,h₂]

theorem spectral_bound {b K D B Y : ℕ} (hb : 300 ≤ b) (hk : 0 < K) (hd : 0 < D)
    (hB : exp (55*(b:ℝ)) ≤ B) (ht : ((divisorsOf K).card:ℝ) ≤ exp b)
    (hp : 0 < K*(widthI b)^2) (hn : 2*(2*(K*(widthI b)^2)+1) ≤ D*K)
    (hv : costLimit K B Y (cutoff b 10) (minorLimit b B Y))
    {f : ℕ → ℂ} (hf : ∀ i, ‖f i‖ ≤ 3)
    (h : ∀ i, ‖minorPoly D K (K*(widthI b)^2) (cutoff b 10) f i‖ ≤ 4) :
    spectralGrid K D B Y (minorPoly D K (K*(widthI b)^2) (cutoff b 10) f) ≤
      (B:ℝ)*B*(Y^2 * exp (-10*(b:ℝ))^4/4) := by
  apply spectral_average hk hd
  intro u hu d
  exact (pair_limit hk hd hv (by unfold minorLimit;positivity) hp hn d u (gcdCut b) hf h).trans
    (numerical_bound hb hk hu hB ht _ _)

end Cost
end
end AuxNiceness.C3

/- FinalI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
theorem grid_room {b K : ℕ} (hb : 300 ≤ b) (hk : 6 ≤ K) (hd : exp (240*(b:ℝ)) ≤ K) :
    0 < K*(widthI b)^2 ∧ 2*(2*(K*(widthI b)^2)+1) ≤ K^6*K := by
  obtain ⟨hp,hl,_⟩ := width_room hb hd
  have ht : 0 < K := by omega
  have he : 6*K ≤ K^6 := by
    apply (Nat.mul_le_mul_right K hk).trans
    rw [← sq]
    exact Nat.pow_le_pow_right ht (by decide)
  have hh := Nat.mul_le_mul_right K he
  have hi := Nat.mul_le_mul_left K hl.le
  rw [mul_assoc 6] at hh
  have hj : 0 < K*K := by positivity
  exact ⟨by positivity,by omega⟩

theorem divisor_rate {s b g : ℕ} (he : b=2^s) (hb : 300 ≤ b) (hg : 2*g ≤ rootLen b) :
    ((divisorsOf (b^(2*g))).card:ℝ) ≤ exp b := by
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  rw [show b^(2*g)=2^(s*(2*g)) by rw [pow_mul 2 s,← he],dyadic_divisors]
  apply le_trans _ (exp_room hb)
  have h : 2*g ≤ b := by unfold rootLen at hg;omega
  have hl := Nat.mul_le_mul ht.le h
  have hx : 1 ≤ b*b := by exact Nat.mul_pos (by omega) (by omega)
  exact_mod_cast (show s*(2*g)+1 ≤ 218*b^2 by rw [sq];omega)

def minorTarget (b g : ℕ) :=
  costLimit (b^(2*g)) (b^g) (shiftWindow b g) (cutoff b 10)
    (minorLimit b (b^g) (shiftWindow b g))

theorem minor_from_cost {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s) (hg : 48000 ≤ G)
    (ha : ¬ 4 ∣ s) (h : minorTarget b (gapFor b s G)) :
    minorMoment b (gapFor b s G) (extraFor b s) := by
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 300 ≤ b := by omega
  have hp : 0 < b := by omega
  have H := guard_bounds he (by omega) hg ha
  obtain ⟨hk,_,_,_,hd⟩ := mesh_scales he hs hg
  obtain ⟨h₁,h₂⟩ := grid_room hb hk hd
  have h₃ := divisor_rate he hb (parameter_room he (by omega) hg).2
  have hB : exp (55*(b:ℝ)) ≤ (b^gapFor b s G:ℕ) := by
    have hv : extraFor b s ≤ gapFor b s G := H.shift
    have hl : 1 ≤ cutoff b 10 := by
      exact_mod_cast (one_le_exp (by positivity : 0 ≤ 240*(b:ℝ))).trans (cutoff_bottom b)
    have hh : cutoff b 10 ≤ cutoff b 10 ^ 5 := by
      simpa using (Nat.pow_le_pow_right hl (by decide : 1 ≤ 5))
    apply le_trans (b:=exp (240*(b:ℝ))) (exp_le_exp.mpr (by linarith))
    exact (cutoff_bottom b).trans (Nat.cast_le.mpr
      (hh.trans ((window_growth he (by omega) hg).1.trans (Nat.pow_le_pow_right hp hv))))
  intro k _
  exact spectral_bound hb (by positivity) (by positivity) hB h₃ h₁ h₂ h
    (f:=profile b (gapFor b s G) (extraFor b s) (cutoff b 10) k)
    (fun _ => table_bound H _ _ _ _ _ _ _) (clean_approx he hs hg ha k).bounded

theorem square_from_cost {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s)
    (h : minorTarget b (gapFor b s G)) :
    squareComparison b (gapFor b s G) (extraFor b s) :=
  square_from_minor he hs hg ha (minor_from_cost he hs hg ha h)

end Cost
end
end AuxNiceness.C3

/- PackI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open scoped Classical

theorem pack_line (s : Finset ℕ) (F : ℕ → ℝ) {l r δ : ℝ}
    (hd : 0 ≤ δ) (hl : l ≤ r) (h : ∀ i ∈ s, l ≤ F i ∧ F i ≤ r)
    (hs : ∀ i ∈ s, ∀ j ∈ s, i < j → δ ≤ |F j-F i|) :
    (s.card:ℝ)*δ ≤ r-l+δ := by
  induction s using Finset.strongInductionOn generalizing l with
    | _ s ih =>
      by_cases hn : s.Nonempty
      · obtain ⟨i,hi,hm⟩ := exists_min_image s F hn
        have hp : 0 < s.card := card_pos.mpr hn
        have he : ((s.erase i).card:ℝ)+1 = s.card := by
          exact_mod_cast (show (s.erase i).card+1=s.card by rw [card_erase_of_mem hi];omega)
        have ha := (h i hi).1
        by_cases ht : l+δ ≤ r
        · have hg : ∀ j ∈ s.erase i, l+δ ≤ F j ∧ F j ≤ r := by
            intro j hj
            obtain ⟨hn',hj⟩ := mem_erase.mp hj
            have hw : δ ≤ |F j-F i| := by
              rcases lt_or_gt_of_ne hn' with h₁|h₁
              · rw [abs_sub_comm];exact hs j hj i hi h₁
              exact hs i hi j hj h₁
            rw [abs_of_nonneg (sub_nonneg.mpr (hm j hj))] at hw
            exact ⟨by linarith,(h j hj).2⟩
          have hu := ih (s.erase i) (erase_ssubset hi) ht hg
            (fun x hx y hy => hs x (mem_erase.mp hx).2 y (mem_erase.mp hy).2)
          rw [← he];linarith
        have eq : s.erase i = ∅ := by
          by_contra hn'
          obtain ⟨j,hj⟩ := nonempty_iff_ne_empty.mpr hn'
          obtain ⟨hne,hj⟩ := mem_erase.mp hj
          have hw : δ ≤ |F j-F i| := by
            rcases lt_or_gt_of_ne hne with h₁|h₁
            · rw [abs_sub_comm];exact hs j hj i hi h₁
            exact hs i hi j hj h₁
          rw [abs_of_nonneg (sub_nonneg.mpr (hm j hj))] at hw
          linarith [(h j hj).2]
        rw [← he,eq,card_empty,Nat.cast_zero];linarith
      simp only [not_nonempty_iff_eq_empty.mp hn,card_empty,Nat.cast_zero];linarith


end Cost
end
end AuxNiceness.C3

/- CloseI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode

def errLine (K h t : ℕ) (a : ℤ) : ℝ := 2*(h:ℝ)*t-K*a
def flash (K R h t : ℕ) := ∃ a : ℤ, |errLine K h t a| ≤ R
def nearest (K h i : ℕ) : ℤ :=
  ((2*h*(i+1)/K:ℕ):ℤ) + carry 1 (2*h*(i+1)) K 0
def distanceI (K h i : ℕ) := errLine K h (i+1) (nearest K h i)

theorem dist_center (K h i : ℕ) :
    distanceI K h i = (PhaseCode.centered 1 (2*h*(i+1)) K 0:ℝ) := by
  have he : (((2*h*(i+1))%K:ℕ):ℝ)+K*((2*h*(i+1)/K:ℕ):ℝ)=2*(h:ℝ)*(i+1) := by
    exact_mod_cast Nat.mod_add_div (2*h*(i+1)) K
  unfold distanceI errLine nearest PhaseCode.centered PhaseCode.residue
  simp only [pow_zero,one_mul]
  simp only [Int.cast_sub,Int.cast_add,Int.cast_mul,Int.cast_natCast,Nat.cast_add,Nat.cast_one]
  linarith only [he]

theorem diff_line {i j : ℕ} (hij : i < j) (K h : ℕ) :
    distanceI K h j-distanceI K h i =
      errLine K h (j-i) (nearest K h j-nearest K h i) := by
  unfold distanceI errLine
  rw [Nat.cast_sub hij.le];push_cast;ring

theorem flash_large {K R h q : ℕ} (hk : 0 < K) (hq : 0 < q)
    (hn : ¬major K R h) (hc : flash K R h q) : R < 2*q := by
  obtain ⟨a,ha⟩ := hc
  have ht : |errLine K h q a.toNat| ≤ R := by
    by_cases hp : 0 ≤ a
    · rw [Int.toNat_of_nonneg hp];exact ha
    rw [Int.toNat_of_nonpos (by omega),errLine,Nat.cast_zero,Int.cast_zero,mul_zero,sub_zero,
      abs_of_nonneg (by positivity)]
    have hw : (a:ℝ) ≤ 0 := by exact_mod_cast (show a ≤ 0 by omega)
    unfold errLine at ha
    linarith only [(abs_le.mp ha).2,mul_nonpos_of_nonneg_of_nonpos
      (Nat.cast_nonneg (α:=ℝ) K) hw]
  by_contra! he
  apply hn
  refine ⟨2*q,by omega,he,a.toNat,?_⟩
  have heq : (h:ℝ)/K-a.toNat/((2*q:ℕ):ℝ) = (h*((2*q:ℕ):ℝ)-K*a.toNat)/(K*((2*q:ℕ):ℝ)) := by field_simp
  rw [heq,abs_div,abs_of_pos (by positivity : 0 < (K:ℝ)*(2*q:ℕ))]
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  have hx : |(h:ℝ)*(2*q:ℕ)-K*a.toNat| ≤ R := by
    convert ht using 2
    unfold errLine;push_cast;ring
  apply (mul_le_mul_of_nonneg_right hx (by positivity : (0:ℝ) ≤ K)).trans
  exact mul_le_mul_of_nonneg_left (le_mul_of_one_le_right (by positivity)
    (by exact_mod_cast (show 1 ≤ 2*q by omega))) (by positivity)

end Cost
end
end AuxNiceness.C3

/- GapI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
theorem short_gap {K h q t R : ℕ} (ht : 0 < t) (hq : t < q)
    (hr : 2*q*R ≤ K) (hc : flash K R h q) (hs : ¬ flash K R h t) (a : ℤ) :
    (K:ℝ)/(2*q) ≤ |errLine K h t a| := by
  obtain ⟨c,hc⟩ := hc
  have ha : (R:ℝ) < |errLine K h t a| := lt_of_not_ge (fun h => hs ⟨a,h⟩)
  have hq' : 0 < q := by omega
  have ht' : (t:ℝ) ≤ q := by exact_mod_cast hq.le
  have he : (q:ℝ)*errLine K h t a-t*errLine K h q c =
      K*((((t:ℤ)*c-q*a:ℤ)):ℝ) := by
    unfold errLine;push_cast;ring
  have hl : (t:ℝ)*|errLine K h q c| ≤ q*R :=
    mul_le_mul ht' hc (abs_nonneg _) (by positivity)
  have hn : (t:ℤ)*c-q*a ≠ 0 := by
    intro hz
    rw [hz,Int.cast_zero,mul_zero,sub_eq_zero] at he
    have hx := congrArg abs he
    rw [abs_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg q),abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) t)] at hx
    linarith only [hx,hl,mul_lt_mul_of_pos_left ha (by positivity : 0 < (q:ℝ))]
  have hx : (K:ℝ) ≤ |(q:ℝ)*errLine K h t a-t*errLine K h q c| := by
    rw [he,abs_mul,abs_of_nonneg (Nat.cast_nonneg K)]
    exact le_mul_of_one_le_right (by positivity) (by exact_mod_cast Int.one_le_abs hn)
  have hu := hx.trans (abs_sub _ _)
  rw [abs_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg q),abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) t)] at hu
  have hr' : 2*(q:ℝ)*R ≤ K := by exact_mod_cast hr
  rw [div_le_iff₀ (by positivity)]
  linarith only [hu,hr',hl]

def bucket (K h Y : ℕ) (T : ℝ) := (range Y).filter (fun i => |distanceI K h i| ≤ T)

theorem bucket_gap {K h Y q : ℕ} {T δ : ℝ} (ht : 0 ≤ T) (hd : 0 ≤ δ)
    (hq : 0 < q) (hs : ∀ t, 0 < t → t < q → ∀ a, δ ≤ |errLine K h t a|) :
    ((bucket K h Y T).card:ℝ)*δ ≤ (Y/(q:ℝ)+1)*(2*T+δ) := by
  let S := bucket K h Y T
  have hf (i : ℕ) (hi : i ∈ S) : i/q ∈ range (Y/q+1) :=
    mem_range.mpr (Nat.lt_succ_of_le (Nat.div_le_div_right (mem_range.mp (mem_filter.mp hi).1).le))
  have he := sum_fiberwise_of_maps_to hf (fun _ => δ)
  rw [sum_const,nsmul_eq_mul] at he
  rw [← he]
  apply le_trans (b:=∑ _i ∈ range (Y/q+1), (2*T+δ))
  · apply sum_le_sum;intro b _
    rw [sum_const,nsmul_eq_mul,show 2*T+δ=T-(-T)+δ by ring]
    apply pack_line _ (distanceI K h) hd (by linarith)
    · intro i hi;exact abs_le.mp (mem_filter.mp (mem_filter.mp hi).1).2
    intro i hi j hj hij
    have h₁ := (mem_filter.mp hi).2
    have h₂ := (mem_filter.mp hj).2
    have hi' := Nat.mod_add_div i q
    have hj' := Nat.mod_add_div j q
    rw [h₁] at hi'
    rw [h₂] at hj'
    have := Nat.mod_lt j hq
    rw [diff_line hij]
    exact hs _ (by omega) (by omega) _
  rw [sum_const,card_range,nsmul_eq_mul,Nat.cast_add,Nat.cast_one]
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  refine add_le_add ?_ le_rfl
  rw [le_div_iff₀ (by positivity),mul_comm]
  exact_mod_cast Nat.mul_div_le Y q

end Cost
end
end AuxNiceness.C3

/- BucketI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open scoped Classical

theorem density {K h Y R : ℕ} {T : ℝ} (hk : 0 < K) (hr : 0 < R) (hy : 0 < Y)
    (ht : (Y:ℝ) ≤ T) (ht' : (R:ℝ) ≤ T)
    (hm : 2*Y*R ≤ K) (hn : ¬major K R h) :
    ((bucket K h Y T).card:ℝ)*R ≤ 12*T := by
  let S := (Icc 1 Y).filter (flash K R h)
  have hp : 0 ≤ T := (Nat.cast_nonneg _).trans ht
  by_cases he : S.Nonempty
  · let q := S.min' he
    obtain ⟨h₁,h₂⟩ := mem_filter.mp (show q ∈ S from min'_mem _ he)
    obtain ⟨hq,hu⟩ := mem_Icc.mp h₁
    have hs (t : ℕ) (ha : 0 < t) (hb : t < q) (a : ℤ) :
        (K:ℝ)/(2*q) ≤ |errLine K h t a| := by
      have hg : 2*q*R ≤ K := le_trans (by gcongr) hm
      exact short_gap ha hb hg h₂ (fun h => (not_le.mpr hb)
        (min'_le S t (mem_filter.mpr ⟨mem_Icc.mpr ⟨ha,hb.le.trans hu⟩,h⟩))) a
    have h := bucket_gap (Y:=Y) hp (by positivity) hq hs
    have hw : (R:ℝ) ≤ 2*q := by exact_mod_cast (flash_large hk hq hn h₂).le
    have hq' : (q:ℝ) ≤ Y := by exact_mod_cast hu
    have ha : (Y:ℝ)/q+1 ≤ 2*Y/q := by
      have h1 : 1 ≤ (Y:ℝ)/q := (one_le_div (by positivity)).mpr hq'
      rw [mul_div_assoc];linarith
    have hu' := h.trans (mul_le_mul_of_nonneg_right ha (by positivity))
    field_simp at hu'
    have hm' : (Y:ℝ)*R ≤ K := by
      exact_mod_cast (show Y*R ≤ K by rw [mul_assoc] at hm;omega)
    have hb : (Y:ℝ)*R ≤ T*(2*q) := mul_le_mul ht hw (by positivity) hp
    apply le_of_mul_le_mul_left _ (by positivity : 0 < (K:ℝ)*q)
    linarith only [mul_le_mul_of_nonneg_right hu' (Nat.cast_nonneg (α:=ℝ) R),
      mul_le_mul_of_nonneg_right hm' (by positivity : 0 ≤ T*q),
      mul_le_mul_of_nonneg_right hb (Nat.cast_nonneg (α:=ℝ) K)]
  · have hs (t : ℕ) (ha : 0 < t) (hb : t < Y) (a : ℤ) : (R:ℝ) ≤ |errLine K h t a| :=
      le_of_not_gt fun hx => he ⟨t,mem_filter.mpr ⟨mem_Icc.mpr ⟨ha,hb.le⟩,⟨a,hx.le⟩⟩⟩
    have h := bucket_gap (Y:=Y) hp (by positivity) hy hs
    rw [div_self (by positivity : (Y:ℝ) ≠ 0)] at h
    linarith

end Cost
end
end AuxNiceness.C3

/- LadderI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
def spike (K B h i : ℕ) := ‖∑ z ∈ range B, χ K (2*h*(i+1)) z‖

theorem spike_top (K B h i : ℕ) : spike K B h i ≤ B := by
  apply le_trans (sum_cap _ _ (C:=1) ?_) (by simp)
  intro z _
  exact (InjectiveSample.point_unit _ _).le

theorem spike_decay {K : ℕ} (hk : 0 < K) (B h i : ℕ) :
    spike K B h i * |distanceI K h i| ≤ 2*K := by
  let r := rootZ K^(2*h*(i+1))
  have hn : ‖r‖=1 := InjectiveSample.point_unit _ _
  have he : |distanceI K h i| ≤ K*‖r-1‖ := by
    rw [dist_center]
    simpa only [PhaseCode.freq,pow_zero,one_mul,r] using PhaseCode.lower_chord hk 1 (2*h*(i+1)) 0
  have hd : spike K B h i * ‖r-1‖ ≤ 2 := by
    have hh (z : ℕ) : χ K (2*h*(i+1)) z = r^z := pow_mul _ _ _
    simp only [spike,hh,← norm_mul,geom_sum_mul]
    apply (norm_sub_le _ _).trans
    rw [norm_pow,hn,one_pow,norm_one];norm_num
  apply (mul_le_mul_of_nonneg_left he (by unfold spike;positivity)).trans
  linarith only [mul_le_mul_of_nonneg_right hd (Nat.cast_nonneg (α:=ℝ) K)]

theorem ladder {K B h Y R : ℕ} (hk : K=B^2) (hr : 0 < R) (hy : 0 < Y)
    (hy' : Y ≤ B) (hr' : 2*R ≤ B) (hn : ¬major K R h) (n : ℕ) :
    (∑ i ∈ bucket K h Y ((B:ℝ)*2^n), spike K B h i)*R ≤
      (12+48*(n:ℝ))*K := by
  have hb : 0 < B := by omega
  have hp : 0 < K := by rw [hk];positivity
  have hm : 2*Y*R ≤ K := by rw [hk,sq,mul_right_comm];gcongr
  have hd (T : ℝ) (ht : (B:ℝ) ≤ T) :=
    density hp hr hy ((Nat.cast_le.mpr hy').trans ht)
      ((Nat.cast_le.mpr (show R ≤ B by omega)).trans ht) hm hn
  induction n with
  | zero =>
    simp only [pow_zero,mul_one,Nat.cast_zero,mul_zero,add_zero]
    have he := sum_le_card_nsmul (bucket K h Y B) (spike K B h) (B:ℝ)
      (fun i _ => spike_top K B h i)
    rw [nsmul_eq_mul] at he
    have he' : (K:ℝ)=(B:ℝ)^2 := by exact_mod_cast hk
    rw [he']
    linarith only [mul_le_mul_of_nonneg_right he (Nat.cast_nonneg (α:=ℝ) R),
      mul_le_mul_of_nonneg_right (hd B le_rfl) (Nat.cast_nonneg (α:=ℝ) B)]
  | succ n ih =>
    let T := (B:ℝ)*2^n
    have ht : 0 < T := by unfold T;positivity
    have h₁ : (B:ℝ) ≤ T := le_mul_of_one_le_right (by positivity) (one_le_pow₀ (by norm_num))
    have h₂ : bucket K h Y T ⊆ bucket K h Y (T*2) := by
      intro i hi
      obtain ⟨hi,hu⟩ := mem_filter.mp hi
      exact mem_filter.mpr ⟨hi,by linarith⟩
    let S := bucket K h Y (T*2) \ bucket K h Y T
    have hc : (S.card:ℝ)*R ≤ 12*(T*2) :=
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (card_le_card sdiff_subset))
        (Nat.cast_nonneg _)).trans (hd _ (by linarith))
    have he : (∑ i ∈ S, spike K B h i)*T ≤ S.card*(2*(K:ℝ)) := by
      rw [sum_mul]
      apply le_trans (sum_le_card_nsmul _ _ (2*(K:ℝ)) ?_) (by rw [nsmul_eq_mul])
      intro i hi
      obtain ⟨hh,hx⟩ := mem_sdiff.mp hi
      have hl : T ≤ |distanceI K h i| := le_of_not_ge fun ha =>
        hx (mem_filter.mpr ⟨(mem_filter.mp hh).1,ha⟩)
      exact (mul_le_mul_of_nonneg_left hl (by unfold spike;positivity)).trans (spike_decay hp _ _ _)
    have hh : (∑ i ∈ S, spike K B h i)*R ≤ 48*K := by
      apply le_of_mul_le_mul_right _ ht
      linarith only [mul_le_mul_of_nonneg_right he (Nat.cast_nonneg (α:=ℝ) R),
        mul_le_mul_of_nonneg_right hc (Nat.cast_nonneg (α:=ℝ) K)]
    rw [pow_succ,← mul_assoc,← sum_sdiff h₂,Nat.cast_succ]
    unfold S T at *
    linarith only [hh,ih]

end Cost
end
end AuxNiceness.C3

/- CostI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
theorem spike_sum {B K h Y R n : ℕ} (hk : K=B^2) (hr : 0 < R) (hy : 0 < Y)
    (hy' : Y ≤ B) (hr' : 2*R ≤ B) (hn : ¬major K R h) (he : B=2^n) :
    (∑ i ∈ range Y, spike K B h i)*R ≤ (12+48*(n:ℝ))*K := by
  have hb : 0 < B := by omega
  have hp : 0 < K := by rw [hk];positivity
  have h₁ : (B:ℝ)*2^n = K := by exact_mod_cast (show B*2^n=K by rw [← he,hk,sq])
  have hx : bucket K h Y ((B:ℝ)*2^n)=range Y := by
    rw [h₁]
    unfold bucket
    apply filter_true_of_mem;intro i _
    rw [dist_center]
    have hc := PhaseCode.centered_bounds hp 1 (2*h*(i+1)) 0
    exact_mod_cast (show |PhaseCode.centered 1 (2*h*(i+1)) K 0| ≤ (K:ℤ) by rw [abs_le];omega)
  rw [← hx]
  exact ladder hk hr hy hy' hr' hn n

theorem polynomial_exp {b n : ℕ} (hb : 300 ≤ b) (hn : n ≤ b^2) :
    2*(1+2*(12+48*(n:ℝ))) ≤ exp (10*(b:ℝ)) := by
  have hx : (300:ℝ) ≤ b := by exact_mod_cast hb
  have ht : (n:ℝ) ≤ (b:ℝ)^2 := by exact_mod_cast hn
  apply le_trans _ ((exp_room hb).trans (exp_le_exp.mpr (by linarith)))
  nlinarith

theorem cost_numeric {b B K Y R n : ℕ} (hb : 300 ≤ b) (hn : n ≤ b^2)
    (hk : K=B^2) (hr : exp (240*(b:ℝ)) ≤ R) (hr' : R ≤ B)
    (hy : (B:ℝ)*exp (-40*(b:ℝ)) ≤ 2*Y) {S : ℝ} (hs : S*R ≤ (12+48*(n:ℝ))*K) :
    Y*((B:ℝ)+2*S) ≤ minorLimit b B Y := by
  have he : (K:ℝ)=(B:ℝ)^2 := by exact_mod_cast hk
  have hp : (0:ℝ) < R := (exp_pos _).trans_le hr
  have hx : 2*((B:ℝ)+2*S)*R ≤ exp (10*(b:ℝ))*B^2 := by
    have ht := mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hr') (Nat.cast_nonneg (α:=ℝ) B)
    rw [he] at hs
    linarith only [ht,hs,mul_le_mul_of_nonneg_right (polynomial_exp hb hn) (sq_nonneg (B:ℝ))]
  have ht : exp (10*(b:ℝ)) ≤ exp (-40*(b:ℝ))*exp (-190*(b:ℝ))*R := by
    apply le_trans _ (mul_le_mul_of_nonneg_left hr (by positivity : 0 ≤ exp (-40*(b:ℝ))*exp (-190*(b:ℝ))))
    rw [← exp_add,← exp_add]
    exact le_of_eq (by congr 1;ring)
  have hh : (B:ℝ)+2*S ≤ B*Y*exp (-190*(b:ℝ)) := by
    apply le_of_mul_le_mul_right _ hp
    linarith only [hx,mul_le_mul_of_nonneg_right ht (sq_nonneg (B:ℝ)),
      mul_le_mul_of_nonneg_right hy (by positivity : 0 ≤ (B:ℝ)*exp (-190*(b:ℝ))*R)]
  exact (mul_le_mul_of_nonneg_left hh (Nat.cast_nonneg (α:=ℝ) Y)).trans_eq
    (by unfold minorLimit;ring)

end Cost
end
end AuxNiceness.C3

/- SquareI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
theorem minor_estimate {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s)
    (hg : 48000 ≤ G) : minorTarget b (gapFor b s G) := by
  classical
  let g := gapFor b s G
  let B := b^g
  let K := b^(2*g)
  let R := cutoff b 10
  let Y := shiftWindow b g
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 300 ≤ b := by omega
  have hb' : 0 < b := by omega
  have hk : K=B^2 := by unfold K B;rw [mul_comm 2,pow_mul]
  have hB : B=2^(s*g) := by unfold B;rw [pow_mul 2 s,← he]
  have h₀ : s*g ≤ b^2 := by
    have ht := (parameter_room he (by omega) hg).2
    have hu : g ≤ b := by unfold g;unfold rootLen at ht;omega
    rw [sq];exact Nat.mul_le_mul hz.le hu
  have hr : 2 ≤ R := by
    have hh : (1:ℝ) ≤ b := by exact_mod_cast hb'
    exact_mod_cast (show (2:ℝ) ≤ cutoff b 10 by
      linarith only [hh,add_one_le_exp (240*(b:ℝ)),cutoff_bottom b])
  have hv : extraFor b s ≤ g := Nat.mul_le_mul_right _ (by omega : 2000 ≤ G)
  have hr' : 2*R ≤ B := by
    apply le_trans _ ((window_growth he (by omega) hg).1.trans (Nat.pow_le_pow_right hb' hv))
    rw [show 2*R=2*R^1 by rw [pow_one]]
    exact (Nat.mul_le_mul_right _ hr).trans
      ((show R*R^1=R^2 by ring).le.trans (Nat.pow_le_pow_right (by omega) (by decide)))
  have ht : exp (40*(b:ℝ)) ≤ B := by
    apply le_trans (b:=exp (240*(b:ℝ))) (exp_le_exp.mpr (by linarith))
    exact (cutoff_bottom b).trans (Nat.cast_le.mpr (by unfold R at *;omega))
  have hy : (B:ℝ)*exp (-40*(b:ℝ)) ≤ 2*Y := by
    unfold Y shiftWindow B
    rw [Nat.cast_pow]
    apply floor_half
    rw [neg_mul,exp_neg,← div_eq_mul_inv]
    exact (one_le_div (exp_pos _)).mpr (by unfold B at ht;rw [Nat.cast_pow] at ht;exact ht)
  have hy' : Y ≤ B := by
    apply Nat.cast_le (α:=ℝ) |>.mp
    apply (Nat.floor_le (by positivity : 0 ≤ (b:ℝ)^g * exp (-40*(b:ℝ)))).trans
    unfold B;rw [Nat.cast_pow]
    exact mul_le_of_le_one_right (by positivity) (exp_le_one_iff.mpr (by linarith))
  have hp : 0 < Y := (window_size he (by omega) hg).1
  intro h hh hne
  have hn : ¬major K R h := fun ha => hne (mem_filter.mpr ⟨mem_range.mpr hh,ha⟩)
  exact cost_numeric hb h₀ hk (cutoff_bottom b) (by change R ≤ B;omega) hy
    (spike_sum hk (by omega) hp hy' hr' hn hB)

theorem square_arithmetic {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s) :
    squareComparison b (gapFor b s G) (extraFor b s) :=
  square_from_cost he hs hg ha (minor_estimate he hs hg)

theorem comparisons_of_cube {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      cubeP b g * (X₁set b g).card - err b ≤ ((Xset b).card:ℝ) →
      Comparisons b g v (lam b g v (cutoff b 10)) (remTerm b g v (cutoff b 10)) := by
  obtain ⟨i,hi⟩ := section_five (G:=G) (D:=10) (by omega) (by unfold blocks;omega)
  refine ⟨i+1000*G,?_⟩
  intro s hs ha b he g v hc
  exact (hi s (by omega) ha b he).2.2 ⟨square_arithmetic he (by omega) (by omega) ha,hc⟩

end Cost
end
end AuxNiceness.C3

































































































