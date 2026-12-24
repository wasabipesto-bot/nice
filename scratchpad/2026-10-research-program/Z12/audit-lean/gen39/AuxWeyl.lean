import AuxCube

/- StrideW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
open Complex

theorem stride_bound {N J D L : ℕ} (hl : 0 < L) (hj : J ≤ N)
    (hd : 6*D*L^3 ≤ N) {C : ℝ} (hc : 1 ≤ C)
    (f : ℕ → ℂ) (hf : ∀ i, ‖f i‖=1)
    (ht : ∀ y v, 0 < v → v ≤ L^2 →
      ‖∑ w ∈ range J, f (w+D*(y+v)) * (starRingEnd ℂ) (f (w+D*y))‖ ≤ C*N/L^2) :
    ‖∑ w ∈ range J, f w‖ ≤ (C+3)*N/(L:ℝ) := by
  have cp : 0 ≤ C := by linarith
  have he := short_energy J (L^2) (fun w y => f (w+D*y))
    (by intros;rw [normSq_eq_norm_sq,hf,one_pow]) (fun _ => C*N/L^2) (by intros;positivity)
    (fun y v hv hu => (Complex.re_le_norm _).trans (ht y v hv hu))
  rw [sum_const,card_range,nsmul_eq_mul,Nat.cast_pow,mul_div_cancel₀ _ (by positivity)] at he
  let S := ∑ w ∈ range J, ∑ y ∈ range (L^2), f (w+D*y)
  have hs : ‖S‖ ≤ (C+2)*L*N := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [← normSq_eq_norm_sq]
    apply (complex_cauchy (range J) (fun w => ∑ y ∈ range (L^2), f (w+D*y))).trans
    rw [card_range]
    have hj' : (J:ℝ) ≤ N := by exact_mod_cast hj
    apply (mul_le_mul hj' he (sum_nonneg fun _ _ => normSq_nonneg _) (by positivity)).trans
    apply le_trans (b:=(N:ℝ)*(L^2*(N+2*(C*N))))
    · gcongr
    have h : 1+2*C ≤ (C+2)^2 := by nlinarith
    linarith only [mul_le_mul_of_nonneg_right h (by positivity : 0 ≤ (L:ℝ)^2*N^2)]
  let A := ∑ w ∈ range J, f w
  have ha : ‖((L^2:ℕ):ℂ)*A-S‖ ≤ (L:ℝ)^2*(6*D*L^2) := by
    unfold S
    rw [sum_comm,show ((L^2:ℕ):ℂ)*A = ∑ _i ∈ range (L^2), A by rw [sum_const,card_range,nsmul_eq_mul],
      ← sum_sub_distrib]
    apply le_trans (sum_cap _ _ (C:=6*D*(L:ℝ)^2) ?_) (by rw [card_range,Nat.cast_pow])
    intro i hi
    apply (translate_cost J (D*i) f (by intro j;rw [hf];norm_num)).trans
    rw [Nat.cast_mul,← mul_assoc]
    gcongr
    exact_mod_cast (mem_range.mp hi).le
  have hx := norm_sub_le_norm_sub_add_norm_sub (((L^2:ℕ):ℂ)*A) S 0
  rw [sub_zero,sub_zero,norm_mul,Complex.norm_natCast,Nat.cast_pow] at hx
  have hd' : 6*D*(L:ℝ)^3 ≤ N := by exact_mod_cast hd
  apply (le_div_iff₀ (by positivity)).mpr
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ) < L)
  change (L:ℝ)*(‖A‖*L) ≤ _
  linarith only [hx,ha,hs,mul_le_mul_of_nonneg_left hd' (Nat.cast_nonneg (α:=ℝ) L)]
end Cost
end
end AuxNiceness.C3

/- PhaseW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem line_interval {N L : ℕ} (hn : 0 < N) (hl : 0 < L)
    (J : ℕ) (f : ℕ → ℝ) {a : ℝ} (he : ∀ i, f (i+1)-f i=a)
    (ha : (L:ℝ)^2 ≤ a*N) (hu : 2*a ≤ 1) :
    ‖∑ i ∈ range J, turnZ (f i)‖ ≤ 5*N/(L:ℝ)^2 := by
  have hp : 0 < a := pos_of_mul_pos_left ((by positivity : 0 < (L:ℝ)^2).trans_le ha) (by positivity)
  cases J with
  | zero => simp;positivity
  | succ j =>
    rw [show range (j+1) = Icc 0 j by ext;simp]
    apply (first_difference f 0 hp (Nat.zero_le j)
      (fun i _ => by rw [he];push_cast;constructor <;> linarith)
      (fun i _ => by rw [he,he])).trans
    have hh : 1/a ≤ (N:ℝ)/L^2 := (div_le_div_iff₀ hp (by positivity)).mpr (by linarith)
    have ht : 1 ≤ 1/a := (one_le_div hp).mpr (by linarith)
    rw [show 5*N/(L:ℝ)^2=5*(N/L^2) by ring,show 4/a=4*(1/a) by ring]
    linarith

theorem quad_interval {N J L D : ℕ} (hn : 0 < N) (hl : 0 < L) (hj : J ≤ N)
    (hd : 6*D*L^3 ≤ N) (a b c : ℝ)
    (ha : (L:ℝ)^2 ≤ 2*a*D*N) (hu : 4*a*D*L^2 ≤ 1) :
    ‖∑ i ∈ range J, turnZ (a*i^2+b*i+c)‖ ≤ 8*N/(L:ℝ) := by
  let f := fun i : ℕ => a*i^2+b*i+c
  rw [show (8:ℝ)=5+3 by norm_num]
  apply stride_bound hl hj hd (by norm_num) (fun i => turnZ (f i)) (fun _ => turn_norm _)
  intro y v hv hv'
  simp only [← turn_neg,← turn_add]
  have ht : 0 ≤ 2*a*D := nonneg_of_mul_nonneg_left (le_trans (by positivity) ha) (by positivity)
  have h₁ : (1:ℝ) ≤ v := by exact_mod_cast hv
  have h₂ : (v:ℝ) ≤ L^2 := by exact_mod_cast hv'
  apply line_interval hn hl J _ (a:=2*a*D*v)
  · intro i;unfold f;push_cast;ring
  · linarith only [ha,mul_le_mul_of_nonneg_left h₁ (mul_nonneg ht (Nat.cast_nonneg N))]
  · linarith only [hu,mul_le_mul_of_nonneg_left h₂ ht]

theorem cubic_interval {N J L D E : ℕ} (hn : 0 < N) (hl : 0 < L) (hj : J ≤ N)
    (hd : 6*D*L^3 ≤ N) (he : 6*E*(L^2)^3 ≤ N) (a b c d : ℝ)
    (ha : (L:ℝ)^4 ≤ 6*a*D*E*N) (hu : 12*a*D*E*L^6 ≤ 1) :
    ‖∑ i ∈ range J, turnZ (a*i^3+b*i^2+c*i+d)‖ ≤ 11*N/(L:ℝ) := by
  let f := fun i : ℕ => a*i^3+b*i^2+c*i+d
  rw [show (11:ℝ)=8+3 by norm_num]
  apply stride_bound hl hj hd (by norm_num) (fun i => turnZ (f i)) (fun _ => turn_norm _)
  intro y v hv hv'
  simp only [← turn_neg,← turn_add]
  let r := (D:ℝ)*y
  let t := (D:ℝ)*v
  have hi (i : ℕ) : f (i+D*(y+v)) + -f (i+D*y) =
      3*a*t*i^2 + (6*a*r*t+3*a*t^2+2*b*t)*i + (f (D*(y+v))-f (D*y)) := by
    unfold f r t;push_cast;ring
  simp only [hi]
  have ht : 0 ≤ 6*a*D*E := nonneg_of_mul_nonneg_left (le_trans (by positivity) ha) (by positivity)
  have h₁ : (1:ℝ) ≤ v := by exact_mod_cast hv
  have h₂ : (v:ℝ) ≤ L^2 := by exact_mod_cast hv'
  rw [← Nat.cast_pow]
  apply quad_interval hn (by positivity : 0 < L^2) hj he
  · unfold t;push_cast
    linarith only [ha,mul_le_mul_of_nonneg_left h₁ (mul_nonneg ht (Nat.cast_nonneg N))]
  · unfold t;push_cast
    linarith only [hu,mul_le_mul_of_nonneg_left h₂ (mul_nonneg ht (by positivity : 0 ≤ (L:ℝ)^4))]
end Cost
end
end AuxNiceness.C3

/- RangeW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem low_quadratic {N J L : ℕ} (hl : 12 ≤ L) (hn : L^16 ≤ N) (hj : J ≤ N)
    {a : ℝ} (ha : 1 ≤ 2*a*N) (hu : 12*a*L^10 ≤ 1) (b c : ℝ) :
    ‖∑ i ∈ range J, turnZ (a*i^2+b*i+c)‖ ≤ 8*N/(L:ℝ) := by
  have hp : 0 < L := by omega
  have hn' : 0 < N := (by positivity : 0 < L^16).trans_le hn
  have hr : (1:ℝ) ≤ L := by exact_mod_cast hp
  have ht : 0 ≤ a := by
    by_contra! h
    linarith [mul_nonpos_of_nonpos_of_nonneg h.le (Nat.cast_nonneg N)]
  have hd : 6*L^2*L^3 ≤ N := by
    apply le_trans _ hn
    apply le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by omega : 6 ≤ L)))
    rw [show L*L^2*L^3=L^6 by ring]
    exact Nat.pow_le_pow_right hp (by decide)
  apply quad_interval hn' hp hj hd a b c
  · push_cast
    linarith only [mul_le_mul_of_nonneg_right ha (sq_nonneg (L:ℝ))]
  push_cast
  have hh := pow_le_pow_right₀ hr (by decide : 4 ≤ 10)
  linarith only [hu,mul_le_mul_of_nonneg_left hh ht,show 0 ≤ a*(L:ℝ)^4 by positivity]

theorem low_cubic {N J L : ℕ} (hl : 12 ≤ L) (hn : L^16 ≤ N) (hj : J ≤ N)
    {a : ℝ} (ha : 1 ≤ 2*a*N) (hu : 12*a*L^10 ≤ 1) (b c d : ℝ) :
    ‖∑ i ∈ range J, turnZ (a*i^3+b*i^2+c*i+d)‖ ≤ 11*N/(L:ℝ) := by
  have hp : 0 < L := by omega
  have hn' : 0 < N := (by positivity : 0 < L^16).trans_le hn
  have hd : 6*L^4*L^3 ≤ N := by
    apply le_trans _ hn
    apply le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by omega : 6 ≤ L)))
    rw [show L*L^4*L^3=L^8 by ring]
    exact Nat.pow_le_pow_right hp (by decide)
  have he : 6*1*(L^2)^3 ≤ N := by
    apply le_trans _ hn
    apply le_trans (Nat.mul_le_mul_right _ (by omega : 6*1 ≤ L))
    rw [show L*(L^2)^3=L^7 by ring]
    exact Nat.pow_le_pow_right hp (by decide)
  apply cubic_interval hn' hp hj hd he
  · push_cast
    linarith only [mul_le_mul_of_nonneg_right ha (by positivity : 0 ≤ (L:ℝ)^4),
      show 0 ≤ (L:ℝ)^4 by positivity]
  push_cast
  linarith only [hu]

theorem high_cubic {N J L : ℕ} (hl : 12 ≤ L) (hn : L^16 ≤ N) (hj : J ≤ N)
    {a : ℝ} (ha : 1 ≤ 2*a*N^2) (hu : 12*a*N*L^10 ≤ 1) (b c d : ℝ) :
    ‖∑ i ∈ range J, turnZ (a*i^3+b*i^2+c*i+d)‖ ≤ 11*N/(L:ℝ) := by
  have hp : 0 < L := by omega
  have hn' : 0 < N := (by positivity : 0 < L^16).trans_le hn
  let D := N/L^4
  have hx : D*L^4 ≤ N := Nat.div_mul_le_self _ _
  have ht : N ≤ 2*(D*L^4) := by
    have h : 1 ≤ D := (Nat.le_div_iff_mul_le (by positivity : 0 < L^4)).mpr
      (by rw [one_mul];exact (Nat.pow_le_pow_right hp (by decide : 4 ≤ 16)).trans hn)
    have hw := Nat.mul_le_mul_right (L^4) h
    have hv : N < (D+1)*L^4 := (Nat.div_lt_iff_lt_mul (by positivity : 0 < L^4)).mp (Nat.lt_succ_self D)
    rw [Nat.add_mul] at hv
    omega
  have hd : 6*D*L^3 ≤ N := by
    rw [mul_comm 6,mul_assoc]
    apply le_trans _ hx
    exact Nat.mul_le_mul_left D ((Nat.mul_le_mul_right _ (by omega : 6 ≤ L)).trans_eq (by ring))
  have he : 6*L^8*(L^2)^3 ≤ N := by
    apply le_trans _ hn
    apply le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by omega : 6 ≤ L)))
    rw [show L*L^8*(L^2)^3=L^15 by ring]
    exact Nat.pow_le_pow_right hp (by decide)
  have hap : 0 ≤ a := by
    by_contra! h
    linarith [mul_nonpos_of_nonpos_of_nonneg h.le (sq_nonneg (N:ℝ))]
  have ht' : (N:ℝ) ≤ 2*(D*(L:ℝ)^4) := by exact_mod_cast ht
  have hx' : (D:ℝ)*L^4 ≤ N := by exact_mod_cast hx
  apply cubic_interval hn' hp hj hd he
  · push_cast
    linarith only [mul_le_mul_of_nonneg_right ha (by positivity : 0 ≤ (L:ℝ)^4),
      mul_le_mul_of_nonneg_right ht' (by positivity : 0 ≤ a*N*L^4),show 0 ≤ a*N*D*L^8 by positivity]
  push_cast
  linarith only [hu,mul_le_mul_of_nonneg_right hx' (by positivity : 0 ≤ a*L^10)]
end Cost
end
end AuxNiceness.C3

/- RimW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem edge_tone {D R x : ℕ} (hd : 0 < D) (_hr : 2*R < D) (hx : edge D R x) :
    ‖rootZ D^x-1‖ ≤ 16*R/(D:ℝ) := by
  have ht := Nat.mod_lt x hd
  have h : |freq D R (x%D)| ≤ R := by
    unfold freq
    split
    · rw [abs_of_nonneg (by positivity)]
      exact Nat.cast_le.mpr (by assumption)
    have he : D ≤ x%D+R := by unfold edge at hx;omega
    have h₁ : (D:ℝ) ≤ (x%D:ℕ)+ (R:ℝ) := by exact_mod_cast he
    have h₂ : ((x%D:ℕ):ℝ) ≤ D := Nat.cast_le.mpr ht.le
    rw [abs_le];constructor <;> linarith
  have he := turn_tick hd R (x%D) 1
  rw [mul_one,Nat.cast_one,mul_one_div,root_period hd] at he
  have hh := turn_lip (freq D R (x%D)/D) 0
  rw [show turnZ 0 = 1 by simp [turnZ],sub_zero,abs_div,abs_of_pos (by positivity : (0:ℝ)<D)] at hh
  rw [he]
  apply hh.trans
  rw [← mul_div_assoc]
  gcongr

theorem rim_energy {D L R : ℕ} (hd : 0 < D) (hr : 2*R < D) (hl : 32*L*R ≤ D) (x : ℕ) :
    (L:ℝ)^2 * rim D R x ≤ 4*Complex.normSq (∑ j ∈ range L, χ D j x) := by
  rw [Complex.normSq_eq_norm_sq,rim]
  split
  next hx =>
    have h (j : ℕ) (hj : j ∈ range L) : ‖χ D j x-1‖ ≤ 1/2 := by
      have ht := near_powers (show ‖rootZ D^x‖=1 from point_unit _ _) (norm_one (α:=ℂ)) j
      rw [one_pow,← pow_mul,mul_comm x] at ht
      apply ht.trans
      apply (mul_le_mul (Nat.cast_le.mpr (mem_range.mp hj).le) (edge_tone hd hr hx)
        (norm_nonneg _) (Nat.cast_nonneg L)).trans
      rw [← mul_div_assoc,div_le_iff₀ (by positivity : (0:ℝ) < D)]
      have hh : 32*(L:ℝ)*R ≤ D := by exact_mod_cast hl
      linarith
    have ht := sum_cap _ _ h
    rw [sum_sub_distrib,sum_const,card_range,nsmul_eq_mul,mul_one] at ht
    have ha := norm_sub_le_norm_sub_add_norm_sub (L:ℂ) (∑ j ∈ range L, χ D j x) 0
    rw [sub_zero,sub_zero,norm_sub_rev,Complex.norm_natCast] at ha
    rw [mul_one]
    have he : (L:ℝ) ≤ 2*‖∑ j ∈ range L, χ D j x‖ := by linarith
    linarith only [pow_le_pow_left₀ (Nat.cast_nonneg L) he 2]
  rw [mul_zero];positivity
end Cost
end
end AuxNiceness.C3

/- EdgeW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
local notation "cc" => starRingEnd ℂ
def WeylTest (D J N L : ℕ) (x : ℕ → ℕ) :=
  ∀ v, 0 < v → v ≤ L → ‖∑ w ∈ range J, χ D v (x w)‖ ≤ 11*N/(L:ℝ)

theorem rim_sum {D J N L R : ℕ} (hd : 0 < D) (hj : J ≤ N) (hl : 0 < L)
    (hr : 2*R < D) (hw : 32*L*R ≤ D) {x : ℕ → ℕ} (hx : WeylTest D J N L x) (t : ℕ) :
    ∑ w ∈ range J, rim D R (x w+t) ≤ 92*N/(L:ℝ) := by
  let F := fun w y => χ D y (x w+t)
  have hf (w y) : Complex.normSq (F w y) = 1 := root_norm _ _
  have h (y v : ℕ) (hv : 0 < v) (hu : v ≤ L) :
      (∑ w ∈ range J, F w (y+v)*cc (F w y)).re ≤ 11*N/(L:ℝ) := by
    have he (w) : F w (y+v)*cc (F w y) = χ D v (x w) * χ D v t := by
      have ht : F w y * cc (F w y) = 1 := by rw [Complex.mul_conj,hf,Complex.ofReal_one]
      rw [show F w (y+v) = χ D v (x w) * χ D v t * F w y by
        unfold F χ;rw [add_mul,pow_add,mul_add v,pow_add,mul_comm (rootZ D^(y*(x w+t)))],
        mul_assoc,ht,mul_one]
    simp only [he,← sum_mul]
    apply (Complex.re_le_norm _).trans
    rw [norm_mul,show ‖χ D v t‖=1 from point_unit _ _,mul_one]
    exact hx v hv hu
  have ht := short_energy J L F hf (fun _ => 11*N/(L:ℝ)) (by intros;positivity) h
  rw [sum_const,card_range,nsmul_eq_mul,mul_div_cancel₀ _ (by positivity)] at ht
  have hh : (J:ℝ) ≤ N := by exact_mod_cast hj
  apply (le_div_iff₀ (by positivity)).mpr
  apply le_of_mul_le_mul_left _ (by positivity : 0 < (L:ℝ))
  have he := sum_le_sum (s:=range J) fun w _ => rim_energy hd hr hw (x w+t)
  rw [← mul_sum,← mul_sum] at he
  unfold F at ht
  linarith only [ht,he,mul_le_mul_of_nonneg_left hh (Nat.cast_nonneg L)]

theorem blur_sum {D K H J N L R : ℕ} (hd : 0 < D) (hk : 0 < K)
    (hh : H ≤ D*K) (hp : 0 < H) (hj : J ≤ N) (hl : 0 < L) (hr : 2*R < D)
    (hw : 32*L*R ≤ D) (hr' : 0 < R) {x : ℕ → ℕ} (hx : WeylTest D J N L x) :
    ∑ w ∈ range J, blur D K H R (x w) ≤
      6*(92*N/(L:ℝ)) + 6*J*(48*↑(D*K:ℕ)/(R*(H:ℝ))) := by
  unfold blur
  rw [sum_comm]
  apply le_trans (b:=∑ i ∈ range (D*K),
    (kernel (D*K) H i*(6*(92*N/(L:ℝ)))+6*J*farK (D*K) H R i))
  · apply sum_le_sum;intro i _
    rw [sum_add_distrib,← mul_sum,← mul_sum,sum_const,card_range,nsmul_eq_mul]
    exact add_le_add (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
      (rim_sum hd hj hl hr hw hx i) (by norm_num)) (kernel_pos _ _ _)) (by exact le_of_eq (by ring))
  rw [sum_add_distrib,← sum_mul,← mul_sum,kernel_sum (by positivity) hh hp,one_mul]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_left (far_budget (by positivity) hp hr') (by positivity))
end Cost
end
end AuxNiceness.C3

/- TestsW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
structure SizeW (P B L J : ℕ) : Prop where
  large : 32 ≤ L
  block : 0 < B
  room : L^16 ≤ P
  length : J ≤ 2*(P*B)

theorem SizeW.roomN {P B L J : ℕ} (s : SizeW P B L J) : L^16 ≤ 2*(P*B) :=
  s.room.trans ((Nat.le_mul_of_pos_right _ s.block).trans (Nat.le_mul_of_pos_left _ (by decide)))

theorem SizeW.aux {P B L J : ℕ} (s : SizeW P B L J) :
    0 < P ∧ 0 < L ∧ (32:ℝ)*L^11 ≤ P ∧ (1:ℝ) ≤ B := by
  have hl := s.large
  have hp : 0 < L := by omega
  have h : 32*L^11 ≤ P := by
    apply le_trans _ s.room
    apply le_trans (Nat.mul_le_mul_right _ hl)
    rw [show L*L^11=L^12 by ring]
    exact Nat.pow_le_pow_right hp (by decide)
  exact ⟨(by positivity : 0 < L^16).trans_le s.room,hp,by exact_mod_cast h,by exact_mod_cast s.block⟩

theorem stride_phase {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (v n k : ℕ) :
    χ (meshC P B) v (strideC P B*n^k) = turnZ ((v:ℝ)/P*n^k) := by
  rw [χ,root_turn,meshC,strideC]
  push_cast
  congr 1
  field_simp

theorem SizeW.low {P B L J : ℕ} (s : SizeW P B L J) {v : ℕ} (hv : 0 < v) (hu : v ≤ L) :
    1 ≤ 2*((v:ℝ)/P)*↑(2*(P*B):ℕ) ∧ 12*((v:ℝ)/P)*L^10 ≤ 1 := by
  obtain ⟨hp,hl,ht,hb⟩ := s.aux
  have h₁ : (1:ℝ) ≤ v := by exact_mod_cast hv
  have h₂ : (v:ℝ) ≤ L := by exact_mod_cast hu
  constructor
  · push_cast
    field_simp
    nlinarith
  field_simp
  linarith only [ht,mul_le_mul_of_nonneg_right h₂ (by positivity : 0 ≤ (L:ℝ)^10),
    show 0 ≤ (L:ℝ)^11 by positivity]

theorem SizeW.high {P B L J : ℕ} (s : SizeW P B L J) {v : ℕ} (hv : 0 < v) (hu : v ≤ L) :
    1 ≤ 2*((v:ℝ)/↑(meshC P B))*(↑(2*(P*B):ℕ):ℝ)^2 ∧
    12*((v:ℝ)/↑(meshC P B))*↑(2*(P*B):ℕ)*L^10 ≤ 1 := by
  obtain ⟨hp,hl,ht,hb⟩ := s.aux
  have hb' := s.block
  have h₁ : (1:ℝ) ≤ v := by exact_mod_cast hv
  have h₂ : (v:ℝ) ≤ L := by exact_mod_cast hu
  unfold meshC
  push_cast
  constructor
  · field_simp
    linarith
  field_simp
  have hx := le_mul_of_one_le_right (Nat.cast_nonneg (α:=ℝ) P) hb
  linarith only [ht,hx,mul_le_mul_of_nonneg_right h₂ (by positivity : 0 ≤ (L:ℝ)^10),
    show 0 ≤ (L:ℝ)^11 by positivity]

theorem square_test {P B L J : ℕ} (s : SizeW P B L J) :
    WeylTest (meshC P B) J (2*(P*B)) L (fun n => strideC P B*n^2) := by
  intro v hv hu
  simp only [stride_phase s.aux.1 s.block]
  have h := low_quadratic ((by decide : 12 ≤ 32).trans s.large) s.roomN s.length
    (s.low hv hu).1 (s.low hv hu).2 0 0
  simp only [zero_mul,add_zero] at h
  apply h.trans
  gcongr;norm_num

theorem low_test {P B L J : ℕ} (s : SizeW P B L J) :
    WeylTest (meshC P B) J (2*(P*B)) L (fun n => strideC P B*n^3) := by
  intro v hv hu
  simp only [stride_phase s.aux.1 s.block]
  simpa only [zero_mul,add_zero] using low_cubic ((by decide : 12 ≤ 32).trans s.large)
    s.roomN s.length (s.low hv hu).1 (s.low hv hu).2 0 0 0

theorem high_test {P B L J : ℕ} (s : SizeW P B L J) :
    WeylTest (meshC P B) J (2*(P*B)) L (fun n => n^3) := by
  intro v hv hu
  have h := high_cubic ((by decide : 12 ≤ 32).trans s.large) s.roomN s.length
    (s.high hv hu).1 (s.high hv hu).2 0 0 0
  simp only [zero_mul,add_zero] at h
  simp only [χ,root_turn,Nat.cast_mul,Nat.cast_pow]
  simpa only [Nat.cast_mul,div_eq_mul_inv,mul_right_comm (v:ℝ)] using h
end Cost
end
end AuxNiceness.C3

/- TailW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def radiusW (D L : ℕ) := D/(32*L)

theorem radius_bounds {D L : ℕ} (hl : 32 ≤ L) (hd : L^2 ≤ D) :
    let R := radiusW D L
    0 < R ∧ 2*R < D ∧ 32*L*R ≤ D ∧ D ≤ 64*L*R := by
  intro R
  have hp : 0 < L := by omega
  have ht : 32*L ≤ D := (Nat.mul_le_mul_right L hl).trans (by rwa [← sq])
  have h : 1 ≤ R := (Nat.le_div_iff_mul_le (by positivity : 0 < 32*L)).mpr (by rwa [one_mul])
  have hx : 32*L*R ≤ D := Nat.mul_div_le _ _
  have hy : D < (R+1)*(32*L) :=
    (Nat.div_lt_iff_lt_mul (by positivity : 0 < 32*L)).mp (Nat.lt_succ_self R)
  refine ⟨h,?_,hx,?_⟩
  · exact (Nat.mul_lt_mul_of_pos_right (by omega : 2 < 32*L) h).trans_le hx
  apply hy.le.trans
  exact (Nat.mul_le_mul_right _ (show R+1 ≤ 2*R by omega)).trans_eq (by ring)

theorem tail_rate {D L R K : ℕ} (hl : 0 < L) (hr : 0 < R) (hk : 0 < K)
    (hd : D ≤ 64*L*R) :
    48*↑(D*K:ℕ)/(R*(↑(K*L^2:ℕ):ℝ)) ≤ 3072/(L:ℝ) := by
  push_cast
  field_simp
  have h : (D:ℝ) ≤ 64*L*R := by exact_mod_cast hd
  linarith

theorem SizeW.mesh {P B L J : ℕ} (s : SizeW P B L J) :
    L^2 ≤ meshC P B := by
  have h := s.aux.2.1
  apply Nat.pow_le_pow_left
  exact (Nat.le_self_pow (by decide : 16 ≠ 0) L).trans
    (s.room.trans (Nat.le_mul_of_pos_right _ s.block))

theorem SizeW.width {P B L J : ℕ} (s : SizeW P B L J) {K : ℕ} (hk : 0 < K) :
    0 < K*L^2 ∧ K*L^2 ≤ meshC P B*K := by
  have hp := s.aux.2.1
  exact ⟨by positivity,(Nat.mul_le_mul_left K s.mesh).trans_eq (mul_comm _ _)⟩

theorem blur_rate {P B L J K : ℕ} (s : SizeW P B L J) (hk : 0 < K)
    {x : ℕ → ℕ} (hx : WeylTest (meshC P B) J (2*(P*B)) L x) :
    ∑ w ∈ range J, blur (meshC P B) K (K*L^2) (radiusW (meshC P B) L) (x w) ≤
      38000*(P:ℝ)*B/L := by
  have hl := s.aux.2.1
  obtain ⟨hr,ht,hw,hd⟩ := radius_bounds s.large s.mesh
  have hh := s.width hk
  have hp : 0 < meshC P B := (by positivity : 0 < L^2).trans_le s.mesh
  apply (blur_sum hp hk hh.2 hh.1 s.length hl ht hw hr hx).trans
  have hj : (J:ℝ) ≤ 2*(P*B:ℝ) := by exact_mod_cast s.length
  apply (add_le_add le_rfl (mul_le_mul (mul_le_mul_of_nonneg_left hj
    (by norm_num : (0:ℝ) ≤ 6)) (tail_rate hl hr hk hd) (by positivity) (by positivity))).trans
  push_cast
  rw [div_eq_mul_inv,div_eq_mul_inv,div_eq_mul_inv]
  linarith only [show 0 ≤ (P:ℝ)*B*(L:ℝ)⁻¹ by positivity]
end Cost
end
end AuxNiceness.C3

/- RateW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def orderW (b : ℕ) := ⌊exp (100*(b:ℝ))⌋₊

theorem order_large {b : ℕ} (hb : 300 ≤ b) : 32 ≤ orderW b := by
  have h : (300:ℝ) ≤ b := by exact_mod_cast hb
  apply Nat.le_floor
  push_cast
  linarith [add_one_le_exp (100*(b:ℝ))]

theorem order_rate {b : ℕ} (hb : 300 ≤ b) :
    912000 ≤ (orderW b:ℝ)*exp (-80*(b:ℝ)) := by
  have h : (300:ℝ) ≤ b := by exact_mod_cast hb
  have h₁ := floor_half (one_le_exp (by positivity : 0 ≤ 100*(b:ℝ)))
  have h₂ : (1824000:ℝ) ≤ exp (20*(b:ℝ)) := by
    apply le_trans _ (exp_le_exp.mpr (by linarith : (b:ℝ) ≤ 20*b))
    nlinarith [exp_room hb]
  have ht := mul_le_mul_of_nonneg_right h₁ (exp_pos (-80*(b:ℝ))).le
  rw [← exp_add,show 100*(b:ℝ)+ -80*b=20*b by ring] at ht
  unfold orderW
  linarith only [ht,h₂]

theorem size_actual {b s g : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hb : 300 ≤ b)
    (hd : 2*(g+collar b s) ≤ rootLen b) :
    let d := g+collar b s
    let P := b^(rootLen b-d)
    let B := b^d
    SizeW P B (orderW b) (P*B+cubeWindow b d) := by
  intro d P B
  have hp : 0 < b := by omega
  have h₁ : (orderW b:ℝ)^16 ≤ (b:ℝ)^collar b s := by
    apply le_trans _ (collar_power he hs)
    apply (pow_le_pow_left₀ (Nat.cast_nonneg _) (Nat.floor_le (exp_pos (100*(b:ℝ))).le) 16).trans
    rw [← exp_nat_mul]
    push_cast
    exact exp_le_exp.mpr (by linarith)
  have h₂ : (orderW b)^16 ≤ P := by
    have ht : (orderW b)^16 ≤ b^collar b s := by exact_mod_cast h₁
    exact ht.trans (Nat.pow_le_pow_right hp (by unfold d;omega))
  have hl := order_large hb
  have h₃ : 0 < P := pow_pos hp _
  have hy : cubeWindow b d ≤ B := by
    apply Nat.cast_le (α:=ℝ) |>.mp
    apply (Nat.floor_le (by positivity : 0 ≤ (b:ℝ)^d * exp (-10000*(b:ℝ)))).trans
    unfold B;rw [Nat.cast_pow]
    exact mul_le_of_le_one_right (by positivity) (exp_le_one_iff.mpr (by linarith))
  have hy' := hy.trans (Nat.le_mul_of_pos_left B h₃)
  exact ⟨hl,pow_pos hp _,h₂,by omega⟩

theorem boundary_estimate {P B b J : ℕ} (hb : 300 ≤ b) (s : SizeW P B (orderW b) J) :
    let L := orderW b
    let R := radiusW (meshC P B) L
    ∑ n ∈ range J, errorC P B (B^2*L^2) (B*L^2) R n ≤ (P:ℝ)*B*exp (-80*(b:ℝ))/8 := by
  intro L R
  have h := s.block
  simp only [errorC,sum_add_distrib]
  apply (add_le_add (add_le_add (blur_rate s h (high_test s)) (blur_rate s h (low_test s)))
    (blur_rate s (pow_pos h 2) (square_test s))).trans
  have hp := s.aux.2.1
  rw [← add_div,← add_div,div_le_iff₀ (by positivity)]
  linarith only [mul_le_mul_of_nonneg_right (order_rate hb) (by positivity : 0 ≤ (P:ℝ)*B)]
end Cost
end
end AuxNiceness.C3

/- CloseW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def oscillationW (b g t : ℕ) :=
  let P := b^(rootLen b-(g+t))
  let B := b^(g+t)
  let Y := cubeWindow b (g+t)
  let L := orderW b
  ∀ k ∈ keys b, ∀ hi, waveMass P B Y (firstLong b (g+t))
    (polyC P B (B^2*L^2) (B*L^2) (modeC hi b g t k)) ≤ (P:ℝ)*B^2*Y*exp (-80*(b:ℝ))/2

theorem waves_of_oscillation {b s g : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hb : 300 ≤ b)
    (hd : 2*(g+collar b s) ≤ rootLen b) (ho : oscillationW b g (collar b s)) :
    ∃ U V R, WaveBounds b g (collar b s) U V R := by
  have h := size_actual he hs hb hd
  exact ⟨_,_,_,h.width (pow_pos h.block 2),h.width h.block,boundary_estimate hb h,ho⟩

theorem wide_room {b s G : ℕ} (he : b=2^s) (hs : 10*(G+100000) ≤ s) :
    2*(gapFor b s G + collar b s) ≤ rootLen b := by
  have h := (parameter_room he hs ((by decide : 48000 ≤ 100000).trans (Nat.le_add_left _ _))).2
  rwa [show gapFor b s G + collar b s = gapFor b s (G+100000) by unfold collar gapFor;ring]

theorem cube_of_oscillation {s b G : ℕ} (he : b=2^s) (hs : 10*(G+100000) ≤ s)
    (ha : ¬ 4 ∣ s) (ho : oscillationW b (gapFor b s G) (collar b s)) :
    cubeComparison b (gapFor b s G) := by
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hd := wide_room he hs
  obtain ⟨_,_,_,h⟩ := waves_of_oscillation he (by omega) (by omega) hd ho
  exact cube_from_long he hs ha (wave_to_long (by omega) (by omega) h)

theorem comparisons_of_oscillation {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      oscillationW b g (collar b s) →
      Comparisons b g v (lam b g v (cutoff b 10)) (remTerm b g v (cutoff b 10)) := by
  obtain ⟨i,hi⟩ := comparisons_of_cube hg
  refine ⟨i+10*(G+100000),?_⟩
  intro s hs ha b he g v hm
  exact hi s (by omega) ha b he (cube_of_oscillation (G:=G) he ((Nat.le_add_left _ i).trans hs) ha hm)
end Cost
end
end AuxNiceness.C3

/- SignedW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem flip_sum (J : ℕ) (f : ℕ → ℝ) :
    ‖∑ i ∈ range J, turnZ (f i)‖ = ‖∑ i ∈ range J, turnZ (-f i)‖ := by
  simp only [turn_neg,← map_sum,Complex.norm_conj]

def phaseW (J : ℕ) (a b c d : ℝ) :=
  ‖∑ i ∈ range J, turnZ (a*i^3+b*i^2+c*i+d)‖

theorem phase_flip (J : ℕ) (a b c d : ℝ) :
    phaseW J a b c d = phaseW J (-a) (-b) (-c) (-d) := by
  unfold phaseW
  rw [flip_sum J (fun i => a*i^3+b*i^2+c*i+d)]
  simp only [neg_add,neg_mul]

theorem phase_abs {J : ℕ} {a r : ℝ} (h : ∀ b c d, phaseW J |a| b c d ≤ r)
    (b c d : ℝ) : phaseW J a b c d ≤ r := by
  by_cases ha : 0 ≤ a
  · rw [abs_of_nonneg ha] at h;exact h _ _ _
  rw [abs_of_neg (lt_of_not_ge ha)] at h
  rw [phase_flip];exact h _ _ _

theorem phase_quad {J : ℕ} {b r : ℝ} (h : ∀ c d, phaseW J 0 |b| c d ≤ r)
    (c d : ℝ) : phaseW J 0 b c d ≤ r := by
  by_cases hb : 0 ≤ b
  · rw [abs_of_nonneg hb] at h;exact h _ _
  rw [abs_of_neg (lt_of_not_ge hb)] at h
  rw [phase_flip,neg_zero];exact h _ _

structure WaveScale (N B W : ℕ) : Prop where
  block : 0 < B
  width : 24 ≤ W
  cover : B^2 ≤ W
  space : W^16 ≤ N

theorem WaveScale.size {N B W : ℕ} (s : WaveScale N B W) :
    0 < N ∧ (1:ℝ) ≤ B ∧ (24:ℝ) ≤ W ∧ (B:ℝ)^2 ≤ W ∧ 24*(W:ℝ)^13 ≤ N := by
  have hl := s.width
  have hp : 0 < W := by omega
  have ht : 24*W^13 ≤ N := by
    apply le_trans _ s.space
    apply le_trans (Nat.mul_le_mul_right _ hl)
    rw [show W*W^13=W^14 by ring]
    exact Nat.pow_le_pow_right hp (by decide)
  exact ⟨(by positivity : 0 < W^16).trans_le s.space,by exact_mod_cast s.block,
    by exact_mod_cast hl,by exact_mod_cast s.cover,by exact_mod_cast ht⟩

theorem WaveScale.tight {N B W : ℕ} (s : WaveScale N B W) :
    2*(W:ℝ) ≤ N ∧ 24*(W:ℝ)^11 ≤ N ∧ 12*(W:ℝ)^11*B^2 ≤ N := by
  obtain ⟨_,_,hl,hb,h⟩ := s.size
  have hw : (1:ℝ) ≤ W := by linarith
  have h₁ := pow_le_pow_right₀ hw (by decide : 1 ≤ 13)
  have h₂ := pow_le_pow_right₀ hw (by decide : 11 ≤ 13)
  have h₃ := pow_le_pow_right₀ hw (by decide : 12 ≤ 13)
  refine ⟨by linarith,by linarith,?_⟩
  linarith only [mul_le_mul_of_nonneg_left hb (by positivity : 0 ≤ (W:ℝ)^11),h,h₃,
    show 0 ≤ (W:ℝ)^13 by positivity]
end Cost
end
end AuxNiceness.C3

/- MixedW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem main_cubic {N B W J : ℕ} (s : WaveScale N B W) (hj : J ≤ N)
    {k l : ℝ} (hk : 1 ≤ |k|) (hk' : |k| ≤ W) (hl : |l| ≤ W) (a c d : ℝ) :
    phaseW J (k/N+l/((N:ℝ)^2*B)) a c d ≤ 11*N/(W:ℝ) := by
  obtain ⟨hn,hb,hw,_,_⟩ := s.size
  have hb' := s.block
  have hh : |l/((N:ℝ)*B)| ≤ 1/2 := by
    rw [abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)*B),div_le_iff₀ (by positivity)]
    linarith only [hl,s.tight.1,le_mul_of_one_le_right (Nat.cast_nonneg (α:=ℝ) N) hb]
  have he : |k/N+l/((N:ℝ)^2*B)| *N = |k+l/((N:ℝ)*B)| := by
    have hh' := abs_mul (k/N+l/((N:ℝ)^2*B)) (N:ℝ)
    rw [abs_of_pos (by positivity : (0:ℝ)<N)] at hh'
    rw [← hh']
    congr 1
    field_simp
  apply phase_abs
  intro x y z
  apply low_cubic ((by decide : 12 ≤ 24).trans s.width) s.space hj
  · rw [mul_assoc,he]
    have h := abs_sub (k+l/((N:ℝ)*B)) (l/((N:ℝ)*B))
    rw [add_sub_cancel_right] at h
    linarith
  have ht : |k/N+l/((N:ℝ)^2*B)| *N ≤ 2*W := by
    rw [he];exact (abs_add_le _ _).trans (by linarith)
  apply le_of_mul_le_mul_right _ (by positivity : (0:ℝ)<N)
  linarith only [s.tight.2.1,mul_le_mul_of_nonneg_right ht (by positivity : 0 ≤ (W:ℝ)^10)]

theorem second_cubic {N B W J : ℕ} (s : WaveScale N B W) (hj : J ≤ N)
    {l : ℝ} (hl : 1 ≤ |l|) (hl' : |l| ≤ W) (a c d : ℝ) :
    phaseW J (l/((N:ℝ)^2*B)) a c d ≤ 11*(N:ℝ)*B^2/W := by
  obtain ⟨hn,hb,hw,_,_⟩ := s.size
  have hb' := s.block
  have ht : N ≤ N*B^2 := Nat.le_mul_of_pos_right _ (by positivity)
  apply phase_abs
  intro x y z
  rw [show 11*(N:ℝ)*B^2=11*↑(N*B^2:ℕ) by push_cast;ring]
  apply high_cubic ((by decide : 12 ≤ 24).trans s.width) (s.space.trans ht) (hj.trans ht)
  · rw [abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)^2*B)]
    push_cast
    field_simp
    have hh := one_le_pow₀ hb (n:=3)
    nlinarith
  rw [abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)^2*B)]
  push_cast
  field_simp
  apply le_trans _ s.tight.2.2
  rw [show 12*(W:ℝ)^11*B^2=12*W*B^2*W^10 by ring]
  have hh : (B:ℝ) ≤ (B:ℝ)^2 := by nlinarith
  gcongr

theorem second_square {N B W J : ℕ} (s : WaveScale N B W) (hj : J ≤ N)
    {a : ℝ} (ha : 1 ≤ |a|) (ha' : |a| ≤ W) (c d : ℝ) :
    phaseW J 0 (a/((N:ℝ)*B^2)) c d ≤ 11*(N:ℝ)*B^2/W := by
  obtain ⟨hn,hb,hw,_,_⟩ := s.size
  have hb' := s.block
  have ht : N ≤ N*B^2 := Nat.le_mul_of_pos_right _ (by positivity)
  apply phase_quad
  intro x y
  simp only [phaseW,zero_mul,zero_add]
  rw [show 11*(N:ℝ)*B^2=11*↑(N*B^2:ℕ) by push_cast;ring]
  apply le_trans (b:=8*↑(N*B^2:ℕ)/(W:ℝ)) _ (by gcongr;norm_num)
  apply low_quadratic ((by decide : 12 ≤ 24).trans s.width) (s.space.trans ht) (hj.trans ht)
  · rw [abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)*B^2)]
    push_cast
    field_simp
    linarith
  rw [abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)*B^2)]
  field_simp
  have h := le_mul_of_one_le_right (Nat.cast_nonneg (α:=ℝ) N) (one_le_pow₀ hb (n:=2))
  linarith only [h,s.tight.2.1,mul_le_mul_of_nonneg_right ha' (by positivity : 0 ≤ (W:ℝ)^10),
    show 0 ≤ (W:ℝ)^11 by positivity]
end Cost
end
end AuxNiceness.C3

/- JointW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem int_abs {z : ℤ} (hz : z ≠ 0) : 1 ≤ |(z:ℝ)| := by
  have h : (1:ℤ) ≤ |z| := by have := abs_pos.mpr hz;omega
  exact_mod_cast h

def jointW (N B : ℕ) (a k l : ℤ) (j : ℕ) (n : ℕ) :=
  turnZ (((k:ℝ)/N+l/((N:ℝ)^2*B))*n^3 +
    ((a:ℝ)/(N*B^2:ℝ))*n^2 + ((j:ℝ)/↑(B^3:ℕ))*n)

theorem joint_poly {N B W J : ℕ} (s : WaveScale N B W) (hj : J ≤ N)
    (a k l : ℤ) (ha : |(a:ℝ)| ≤ W) (hk : |(k:ℝ)| ≤ W) (hl : |(l:ℝ)| ≤ W)
    (hne : a ≠ 0 ∨ k ≠ 0 ∨ l ≠ 0) (j : ℕ) :
    ‖∑ n ∈ range J, jointW N B a k l j n‖ ≤ 11*(N:ℝ)*B^2/W := by
  let c := (j:ℝ)/↑(B^3:ℕ)
  let b := (a:ℝ)/(N*B^2:ℝ)
  rw [show ‖∑ n ∈ range J, jointW N B a k l j n‖ =
    phaseW J ((k:ℝ)/N+l/((N:ℝ)^2*B)) b c 0 by simp only [phaseW,add_zero,b,c,jointW]]
  by_cases h₁ : k ≠ 0
  · apply (main_cubic s hj (int_abs h₁) hk hl b c 0).trans
    exact div_le_div_of_nonneg_right (le_mul_of_one_le_right (by positivity)
      (one_le_pow₀ s.size.2.1)) (by positivity)
  have he : k = 0 := by omega
  rw [he,Int.cast_zero,zero_div,zero_add]
  by_cases h₂ : l ≠ 0
  · exact second_cubic s hj (int_abs h₂) hl b c 0
  have hf : l = 0 := by omega
  rw [hf,Int.cast_zero,zero_div]
  exact second_square s hj (int_abs (by omega : a ≠ 0)) ha c 0

theorem linear_prefix {M j : ℕ} (hm : 0 < M) (hj : j < M) (hz : j ≠ 0) (J : ℕ) :
    ‖∑ n ∈ range J, χ M j n‖ ≤ M := by
  have he := root_orthogonal hm hj hm
  simp only [hz,ite_false,zero_mul,pow_zero,map_one,mul_one] at he
  have hp (q r : ℕ) : χ M j (M*q+r) = χ M j r := by
    rw [χ,χ,mul_add,pow_add,(root_order hm _).mpr (dvd_mul_of_dvd_right (dvd_mul_right _ _) _),one_mul]
  have ht (q : ℕ) : ∑ n ∈ range (M*q), χ M j n = 0 := by
    rw [complex_blocks]
    simp only [hp]
    simp [χ,he]
  conv => lhs;arg 1;arg 1;arg 1;rw [← Nat.div_add_mod J M]
  rw [sum_range_add,ht,zero_add]
  simp only [hp]
  apply (sum_cap _ _ (C:=1) (fun i _ => (point_unit _ _).le)).trans
  rw [card_range,mul_one];exact Nat.cast_le.mpr (Nat.mod_lt _ hm).le

theorem linear_only {N B W J j : ℕ} (s : WaveScale N B W) (hj : j < B^3) (hz : j ≠ 0) :
    ‖∑ n ∈ range J, jointW N B 0 0 0 j n‖ ≤ 11*(N:ℝ)*B^2/W := by
  have hb := s.block
  have he (n) : jointW N B 0 0 0 j n = χ (B^3) j n := by
    simp only [jointW,Int.cast_zero,zero_div,zero_mul,zero_add,χ,root_turn,Nat.cast_mul]
    rw [div_mul_eq_mul_div]
  simp only [he]
  apply (linear_prefix (by positivity) hj hz J).trans
  have hw := s.width
  have hp : 0 < W := by omega
  have h : B ≤ W := (Nat.le_self_pow (by decide : 2 ≠ 0) _).trans s.cover
  have ht : B*W ≤ N := (Nat.mul_le_mul_right W h).trans
    (by rw [← sq];exact (Nat.pow_le_pow_right hp (by decide : 2 ≤ 16)).trans s.space)
  rw [Nat.cast_pow,le_div_iff₀ (by positivity)]
  have h' : (B:ℝ)*W ≤ N := by exact_mod_cast ht
  linarith only [mul_le_mul_of_nonneg_right h' (sq_nonneg (B:ℝ)),
    show 0 ≤ (N:ℝ)*B^2 by positivity]
end Cost
end
end AuxNiceness.C3

/- AbelW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def varW (w : ℕ → ℂ) (J : ℕ) := ‖w J‖ + ∑ i ∈ range J, ‖w (i+1)-w i‖

theorem complex_abel (w f : ℕ → ℂ) (J : ℕ) {E : ℝ}
    (h : ∀ n ≤ J, ‖∑ j ∈ range n, f j‖ ≤ E) :
    ‖∑ i ∈ range J, w i*f i‖ ≤ varW w J * E := by
  let F := fun n => ∑ j ∈ range n, f j
  have he : ∀ i, w i*f i = (w (i+1)*F (i+1)-w i*F i) -
      (w (i+1)-w i)*F (i+1) := by
    intro i
    unfold F
    rw [sum_range_succ];ring
  simp only [he]
  rw [sum_sub_distrib,sum_range_sub (fun i => w i*F i),show F 0=0 by simp [F],mul_zero,sub_zero,
    varW,add_mul]
  apply (norm_sub_le _ _).trans
  apply add_le_add
  · rw [norm_mul];exact mul_le_mul_of_nonneg_left (h J le_rfl) (norm_nonneg _)
  apply (norm_sum_le _ _).trans
  rw [sum_mul]
  apply sum_le_sum
  intro i hi
  rw [norm_mul]
  exact mul_le_mul_of_nonneg_left (h _ (mem_range.mp hi)) (norm_nonneg _)

structure ModeW where
  a : ℤ
  k : ℤ
  l : ℤ
  j : ℕ

def ModeW.inside (m : ModeW) (B W : ℕ) :=
  |(m.a:ℝ)| ≤ W ∧ |(m.k:ℝ)| ≤ W ∧ |(m.l:ℝ)| ≤ W ∧ m.j < B^3

def ModeW.mean (m : ModeW) : ℂ :=
  if m.a=0 ∧ m.k=0 ∧ m.l=0 ∧ m.j=0 then 1 else 0

def ModeW.wave (m : ModeW) (N B : ℕ) := jointW N B m.a m.k m.l m.j

theorem prefix_wave {N B W J : ℕ} (s : WaveScale N B W) (hj : J ≤ N)
    {m : ModeW} (h : m.inside B W) :
    ‖∑ n ∈ range J, (m.wave N B n - m.mean)‖ ≤ 11*(N:ℝ)*B^2/W := by
  obtain ⟨a,k,l,j⟩ := m
  obtain ⟨ha,hk,hl,hj'⟩ := h
  simp only [ModeW.wave,ModeW.mean]
  by_cases he : a ≠ 0 ∨ k ≠ 0 ∨ l ≠ 0
  · have hh : ¬ (a=0 ∧ k=0 ∧ l=0 ∧ j=0) := by omega
    simp only [hh,ite_false,sub_zero]
    exact joint_poly s hj a k l ha hk hl he j
  have h₁ : a=0 := by omega
  have h₂ : k=0 := by omega
  have h₃ : l=0 := by omega
  subst a k l
  by_cases hz : j=0
  · simp [hz,jointW,turnZ];positivity
  simp only [hz,and_false,ite_false,sub_zero]
  exact linear_only s hj' hz

theorem weighted_modes {ι : Type} {N B W J : ℕ} (s : WaveScale N B W) (hj : J ≤ N)
    (S : Finset ι) (m : ι → ModeW) (w : ι → ℕ → ℂ) (h : ∀ i ∈ S, (m i).inside B W) :
    ‖(∑ n ∈ range J, ∑ i ∈ S, w i n*(m i).wave N B n) -
      (∑ n ∈ range J, ∑ i ∈ S, w i n*(m i).mean)‖ ≤
      (∑ i ∈ S, varW (w i) J) * (11*(N:ℝ)*B^2/W) := by
  simp only [← sum_sub_distrib,← mul_sub]
  rw [sum_comm,sum_mul]
  apply (norm_sum_le _ _).trans
  apply sum_le_sum;intro i hi
  exact complex_abel _ _ _ (fun n hn => prefix_wave s (hn.trans hj) (h i hi))
end Cost
end
end AuxNiceness.C3

/- PowerW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem scale_power {N B m r : ℕ} (hb : 24 ≤ B) (hn : (B^(m+r+3))^16 ≤ N) :
    WaveScale N B (B^(m+r+3)) := by
  have hp : 0 < B := by omega
  exact ⟨hp,hb.trans (Nat.le_self_pow (by omega) B),
    Nat.pow_le_pow_right hp (by omega),hn⟩

theorem power_saving {ι : Type} {N B J m r : ℕ} (hb : 24 ≤ B) (hn : (B^(m+r+3))^16 ≤ N)
    (hj : J ≤ N) (S : Finset ι) (f : ι → ModeW) (w : ι → ℕ → ℂ)
    (hf : ∀ i ∈ S, (f i).inside B (B^m)) (hw : (∑ i ∈ S, varW (w i) J) ≤ (B:ℝ)^m) :
    ‖(∑ n ∈ range J, ∑ i ∈ S, w i n*(f i).wave N B n) -
      (∑ n ∈ range J, ∑ i ∈ S, w i n*(f i).mean)‖ ≤ N/(B:ℝ)^r := by
  have hp : 0 < B := by omega
  have ht : ((B^m:ℕ):ℝ) ≤ (B^(m+r+3):ℕ) := Nat.cast_le.mpr (Nat.pow_le_pow_right hp (by omega))
  have h (i) (hi : i ∈ S) : (f i).inside B (B^(m+r+3)) := by
    obtain ⟨h₁,h₂,h₃,h₄⟩ := hf i hi
    exact ⟨h₁.trans ht,h₂.trans ht,h₃.trans ht,h₄⟩
  apply (weighted_modes (scale_power hb hn) hj S f w h).trans
  apply (mul_le_mul_of_nonneg_right hw (by positivity)).trans
  have hh : (24:ℝ) ≤ B := by exact_mod_cast hb
  rw [Nat.cast_pow,pow_add,pow_add]
  field_simp
  nlinarith [mul_le_mul_of_nonneg_right hh (Nat.cast_nonneg (α:=ℝ) N)]

theorem scale_actual {b s G m r : ℕ} (he : b=2^s)
    (hs : 80*(m+r+3)*(G+100000) ≤ s) :
    let d := gapFor b s G + collar b s
    let B := b^d
    let P := b^(rootLen b-d)
    24 ≤ B ∧ (B^(m+r+3))^16 ≤ P*B := by
  intro d B P
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hs' : 24 ≤ s := by
    apply le_trans _ hs
    exact (by decide : 24 ≤ 80*3*100000).trans
      (Nat.mul_le_mul (Nat.mul_le_mul_left _ (by omega)) (Nat.le_add_left _ _))
  have hp : 0 < s := by omega
  have hq : 1 ≤ b/s := (Nat.le_div_iff_mul_le hp).mpr (by omega)
  have he' : d = (G+100000)*(b/s) := by unfold d collar gapFor;ring
  have hd : 0 < d := by rw [he'];positivity
  have h₁ := (Nat.mul_le_mul_right (b/s) hs).trans (Nat.mul_div_le b s)
  rw [mul_assoc (80*(m+r+3)),← he',show 80*(m+r+3)*d=5*(d*(m+r+3)*16) by ring] at h₁
  have h₂ : d*(m+r+3)*16 ≤ rootLen b := by unfold rootLen;omega
  have h₃ : d ≤ rootLen b := by
    apply le_trans _ h₂
    exact (Nat.le_mul_of_pos_right d (by omega : 0 < m+r+3)).trans (Nat.le_mul_of_pos_right _ (by decide))
  refine ⟨(by omega : 24 ≤ b).trans (Nat.le_self_pow hd.ne' _),?_⟩
  unfold B P
  rw [← pow_mul,← pow_mul,← pow_add,Nat.sub_add_cancel h₃]
  exact Nat.pow_le_pow_right (by omega) (by rwa [← mul_assoc])
end Cost
end
end AuxNiceness.C3

/- ResidueW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
structure ToneW where
  a : ℤ
  k : ℤ
  l : ℤ

def ToneW.mode (p : ToneW) (j : ℕ) : ModeW := ⟨p.a,p.k,p.l,j⟩

def ToneW.value (p : ToneW) (N B : ℕ) (q : ℕ → ℂ) (n : ℕ) :=
  q (n%B^3)*(p.mode 0).wave N B n

def ToneW.average (p : ToneW) (B : ℕ) (q : ℕ → ℂ) :=
  (∑ i ∈ range (B^3), q i) / ↑(B^3:ℕ) * (p.mode 0).mean

theorem residue_wave (p : ToneW) (N B j n : ℕ) :
    (p.mode j).wave N B n = χ (B^3) j n * (p.mode 0).wave N B n := by
  simp only [ToneW.mode,ModeW.wave,jointW,Nat.cast_zero,zero_div,zero_mul,add_zero,
    χ,root_turn,Nat.cast_mul,← turn_add]
  congr 1
  ring

theorem residue_expand {B : ℕ} (hb : 0 < B) (p : ToneW) (N n : ℕ) (q : ℕ → ℂ) :
    p.value N B q n = ∑ j ∈ range (B^3), dft (B^3) q j * (p.mode j).wave N B n := by
  conv => rhs; arg 2; ext j; rw [residue_wave,← mul_assoc]
  rw [← sum_mul]
  rw [dft_inverse (by positivity),ToneW.value]

theorem residue_mean {B : ℕ} (hb : 0 < B) (p : ToneW) (q : ℕ → ℂ) :
    p.average B q = ∑ j ∈ range (B^3), dft (B^3) q j * (p.mode j).mean := by
  rw [sum_eq_single_of_mem 0 (mem_range.mpr (by positivity))]
  · simp [ToneW.average,dft,χ]
  intro j _ hj
  simp [ToneW.mode,ModeW.mean,hj]

theorem dft_cap {M : ℕ} (hm : 0 < M) {q : ℕ → ℂ} (hq : ∀ i, ‖q i‖ ≤ 1) (j : ℕ) :
    ‖dft M q j‖ ≤ 1 := by
  rw [dft,norm_div,Complex.norm_natCast,div_le_one (by positivity)]
  apply (sum_cap _ _ (C:=1) ?_).trans (by simp)
  intro i _
  rw [norm_mul,Complex.norm_conj,show ‖χ M j i‖=1 from point_unit _ _,mul_one]
  exact hq i

theorem residue_prefix {N B J W : ℕ} (s : WaveScale N B W) (hj : J ≤ N)
    {p : ToneW} (h : (p.mode 0).inside B W)
    {q : ℕ → ℂ} (hq : ∀ i, ‖q i‖ ≤ 1) :
    ‖∑ n ∈ range J, (p.value N B q n - p.average B q)‖ ≤
      (B:ℝ)^3*(11*N*B^2/(W:ℝ)) := by
  simp only [residue_expand s.block,residue_mean s.block,← sum_sub_distrib,← mul_sub]
  rw [sum_comm]
  apply (sum_cap _ _ (C:=11*N*B^2/(W:ℝ)) ?_).trans (by rw [card_range,Nat.cast_pow])
  intro j hj'
  rw [← mul_sum,norm_mul]
  apply (mul_le_of_le_one_left (norm_nonneg _) (dft_cap (by have := s.block;positivity) hq j)).trans
  exact prefix_wave s hj (m:=p.mode j) ⟨h.1,h.2.1,h.2.2.1,mem_range.mp hj'⟩
end Cost
end
end AuxNiceness.C3

/- MeanW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
structure FamilyW (ι : Type) where
  terms : Finset ι
  tone : ι → ToneW
  weight : ι → ℕ → ℂ
  residue : ι → ℕ → ℂ

def FamilyW.actual {ι : Type} (F : FamilyW ι) (N B n : ℕ) :=
  ∑ i ∈ F.terms, F.weight i n * (F.tone i).value N B (F.residue i) n

def FamilyW.ideal {ι : Type} (F : FamilyW ι) (B n : ℕ) :=
  ∑ i ∈ F.terms, F.weight i n * (F.tone i).average B (F.residue i)

structure FamilyW.control {ι : Type} (F : FamilyW ι) (B J m : ℕ) : Prop where
  freq : ∀ i ∈ F.terms, ((F.tone i).mode 0).inside B (B^m)
  unit : ∀ i ∈ F.terms, ∀ r, ‖F.residue i r‖ ≤ 1
  total : (∑ i ∈ F.terms, varW (F.weight i) J) ≤ (B:ℝ)^m

theorem family_bound {ι : Type} {N B J W m : ℕ} (s : WaveScale N B W) (hj : J ≤ N)
    (hw : B^m ≤ W) {F : FamilyW ι} (hf : F.control B J m) :
    ‖(∑ n ∈ range J, F.actual N B n) - (∑ n ∈ range J, F.ideal B n)‖ ≤
      (B:ℝ)^m*(B^3*(11*N*B^2/(W:ℝ))) := by
  simp only [FamilyW.actual,FamilyW.ideal,← sum_sub_distrib,← mul_sub]
  rw [sum_comm]
  apply (norm_sum_le _ _).trans
  apply le_trans _ (mul_le_mul_of_nonneg_right hf.total (by positivity))
  rw [sum_mul]
  apply sum_le_sum;intro i hi
  apply complex_abel
  intro j hj'
  apply residue_prefix s (hj'.trans hj) _ (hf.unit i hi)
  obtain ⟨ha,hk,hl,hu⟩ := hf.freq i hi
  have hh : ((B^m:ℕ):ℝ) ≤ W := Nat.cast_le.mpr hw
  exact ⟨ha.trans hh,hk.trans hh,hl.trans hh,hu⟩

theorem family_saving {ι : Type} {N B J m r : ℕ} (hb : 24 ≤ B)
    (hn : (B^(m+r+6))^16 ≤ N) (hj : J ≤ N) {F : FamilyW ι} (hf : F.control B J m) :
    ‖(∑ n ∈ range J, F.actual N B n) - (∑ n ∈ range J, F.ideal B n)‖ ≤ N/(B:ℝ)^r := by
  have hp : 0 < B := by omega
  have s : WaveScale N B (B^(m+r+6)) :=
    ⟨hp,hb.trans (Nat.le_self_pow (by omega) B),Nat.pow_le_pow_right hp (by omega),hn⟩
  apply (family_bound s hj (Nat.pow_le_pow_right hp (by omega)) hf).trans
  have hh : (24:ℝ) ≤ B := by exact_mod_cast hb
  rw [Nat.cast_pow,pow_add,pow_add]
  field_simp
  nlinarith [mul_le_mul_of_nonneg_right hh (Nat.cast_nonneg (α:=ℝ) N)]

theorem actual_saving {ι : Type} {b s G J m r : ℕ} (he : b=2^s)
    (hs : 80*(m+r+6)*(G+100000) ≤ s) (F : FamilyW ι) :
    let d := gapFor b s G + collar b s
    let B := b^d
    let P := b^(rootLen b-d)
    J ≤ P*B → F.control B J m →
    ‖(∑ n ∈ range J, F.actual (P*B) B n) - (∑ n ∈ range J, F.ideal B n)‖ ≤
      (↑(P*B:ℕ):ℝ)/(B:ℝ)^r := by
  intro d B P hj hf
  have h := scale_actual (m:=m) (r:=r+3) (G:=G) he (by rwa [show m+(r+3)+3=m+r+6 by omega])
  rw [show m+(r+3)+3=m+r+6 by omega] at h
  exact family_saving h.1 h.2 hj hf
end Cost
end
end AuxNiceness.C3

/- TransportW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
structure AtomW where
  p : ToneW
  Q : ℤ
  T : ℤ
  x : ℝ
  y : ℝ
  z : ℝ

def AtomW.slow (h : AtomW) (N n : ℕ) :=
  turnZ (h.x*((n:ℝ)/N)^2+h.y*(n/N)+h.z)

def AtomW.fast (h : AtomW) (B r : ℕ) :=
  turnZ (((h.Q:ℝ)*r^2+h.T*r)/↑(B^3:ℕ))

def AtomW.eval (h : AtomW) (N B n : ℕ) :=
  h.slow N n * h.p.value N B (h.fast B) n

def shiftedW (p : ToneW) (P B u v : ℕ) : AtomW :=
  let a := p.a
  let k := p.k
  let l := p.l
  let N := (P:ℝ)*B
  let t := (P:ℝ)*u+v
  ⟨⟨a+3*k*B^2*v+3*l*u,k,l⟩,3*k*u*B^2,
    2*a*u + 3*k*(P*(u:ℤ)^2+2*u*v)*B^2 + 3*l*u^2,
    3*(l:ℝ)*v/B,
    2*(a:ℝ)*v/B^2+3*(k:ℝ)*v^2+6*(l:ℝ)*u*v/B^2+3*(l:ℝ)*v^2/(N*B),
    ((k:ℝ)/N+l/(N^2*B))*t^3+((a:ℝ)/(N*B^2))*t^2⟩

theorem fast_mod (h : AtomW) {B : ℕ} (hb : 0 < B) (n : ℕ) :
    h.fast B (n%B^3) = h.fast B n := by
  let M := B^3
  let r := n%M
  let q := n/M
  have hm : 0 < M := by unfold M;positivity
  have he : (n:ℝ)=r+(M:ℝ)*q := by exact_mod_cast (Nat.mod_add_div n M).symm
  let t : ℤ := h.Q*(2*(r:ℤ)*q+M*(q:ℤ)^2)+h.T*q
  have hx : ((h.Q:ℝ)*n^2+h.T*n)/M =
      ((h.Q:ℝ)*r^2+h.T*r)/M+(t:ℝ) := by
    rw [he];unfold t;push_cast;field_simp;ring
  unfold AtomW.fast
  rw [hx,turn_add,turn_int,mul_one]

set_option maxHeartbeats 1600000 in
theorem shifted_exact (p : ToneW) {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (u v n : ℕ) :
    (shiftedW p P B u v).eval (P*B) B n = (p.mode 0).wave (P*B) B (n+P*u+v) := by
  rw [AtomW.eval,ToneW.value,fast_mod _ hb]
  simp only [AtomW.slow,AtomW.fast,ToneW.mode,ModeW.wave,jointW,shiftedW,
    Nat.cast_zero,zero_div,zero_mul,add_zero,← turn_add]
  congr 1
  push_cast
  field_simp
  ring
end Cost
end
end AuxNiceness.C3

/- ProductW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def AtomW.join (f g : AtomW) : AtomW :=
  ⟨⟨f.p.a+g.p.a,f.p.k+g.p.k,f.p.l+g.p.l⟩, f.Q+g.Q,f.T+g.T,f.x+g.x,f.y+g.y,f.z+g.z⟩

theorem join_eval (f g : AtomW) (N B n : ℕ) :
    (f.join g).eval N B n = f.eval N B n * g.eval N B n := by
  simp only [AtomW.join,AtomW.eval,AtomW.slow,ToneW.value,AtomW.fast,ToneW.mode,ModeW.wave,
    jointW,← turn_add]
  congr 1
  push_cast
  ring

structure SeriesW (ι : Type) where
  terms : Finset ι
  tone : ι → ToneW
  coeff : ι → ℂ

def SeriesW.eval {ι : Type} (f : SeriesW ι) (N B n : ℕ) :=
  ∑ i ∈ f.terms, f.coeff i * ((f.tone i).mode 0).wave N B n

def foldW {ι : Type} (f : SeriesW ι) (P B u v : ℕ) (i : (ι × ι) × (ι × ι)) :=
  ((shiftedW (f.tone i.1.1) P B 0 0).join (shiftedW (f.tone i.1.2) P B u 0)).join
    ((shiftedW (f.tone i.2.1) P B 0 v).join (shiftedW (f.tone i.2.2) P B u v))

def productsW {ι : Type} (f : SeriesW ι) (P B u v : ℕ) : FamilyW ((ι × ι) × (ι × ι)) :=
  let H := foldW f P B u v
  ⟨(f.terms ×ˢ f.terms) ×ˢ (f.terms ×ˢ f.terms),fun i => (H i).p,
    fun i n => (f.coeff i.1.1*f.coeff i.1.2)*(f.coeff i.2.1*f.coeff i.2.2)*(H i).slow (P*B) n,
    fun i => (H i).fast B⟩

theorem product_eval {ι : Type} (f : SeriesW ι) {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (u v n : ℕ) :
    (productsW f P B u v).actual (P*B) B n = prodC P v u n (f.eval (P*B) B) := by
  simp only [FamilyW.actual,productsW,mul_assoc _ (AtomW.slow _ _ _),← AtomW.eval.eq_def,foldW,
    join_eval,shifted_exact _ hp hb,mul_zero,add_zero]
  rw [sum_product]
  simp only [sum_product,prodC,SeriesW.eval,sum_mul_sum]
  conv => rhs; arg 2;ext i;rw [sum_comm]
  apply sum_congr rfl;intro i _
  apply sum_congr rfl;intro j _
  apply sum_congr rfl;intro k _
  apply sum_congr rfl;intro l _
  ring
end Cost
end
end AuxNiceness.C3

/- SeriesW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def signedW (M H i : ℕ) : ℤ := if i ≤ H then i else (i:ℤ)-M

theorem signed_real (M H i : ℕ) : (signedW M H i:ℝ) = freq M H i := by
  unfold signedW freq
  split <;> push_cast <;> rfl

abbrev IndexW := ℕ × ℕ × ℕ

def indexTone (B S M U V : ℕ) (i : IndexW) : ToneW :=
  ⟨signedW S U i.2.2 * B, signedW M V i.2.1, signedW M V i.1⟩

set_option maxHeartbeats 800000 in
theorem index_eval {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (U V n l k a : ℕ) :
    let D := meshC P B
    let W := strideC P B
    let S := D*B^2
    let M := D*B
    ((indexTone B S M U V (l,k,a)).mode 0).wave (P*B) B n =
      χ S a (W*n^2) * χ M k (W*n^3) * χ M l (n^3) := by
  intro D W S M
  have hs : 0 < S := by unfold S D meshC;positivity
  have hm : 0 < M := by unfold M D meshC;positivity
  simp only [indexTone,ToneW.mode,ModeW.wave,jointW,χ,turn_tick hs U, turn_tick hm V,
    Int.cast_mul, signed_real,← turn_add,Nat.cast_zero,zero_div,zero_mul,add_zero]
  congr 1
  unfold S M D W meshC strideC
  push_cast
  field_simp
  ring

def seriesW (P b g t U V : ℕ) (F : ℕ → ℕ → ℕ → ℝ) : SeriesW IndexW :=
  let B := b^(g+t)
  let D := meshC P B
  let M := D*B
  let S := D*B^2
  let c := fun i : IndexW => coeffC S D b g t U V (fun j => j/D%B^2) F i.2.2 i.2.1 i.1
  ⟨(range M ×ˢ (range M ×ˢ range S)).filter (fun i => c i ≠ 0),indexTone B S M U V,c⟩

theorem series_exact {P b g t : ℕ} (hp : 0 < P) (hb : 0 < b)
    (U V : ℕ) (F : ℕ → ℕ → ℕ → ℝ) (n : ℕ) :
    (seriesW P b g t U V F).eval (P*b^(g+t)) (b^(g+t)) n =
      polyC P (b^(g+t)) U V F n := by
  rw [poly_expansion (g:=g) (t:=t) hp hb]
  simp only [SeriesW.eval,seriesW]
  rw [sum_filter_of_ne]
  · simp only [sum_product,index_eval hp (pow_pos hb (g+t)),sum_mul,mul_assoc]
  intro i _ h
  exact left_ne_zero_of_mul h
end Cost
end
end AuxNiceness.C3

/- SupportW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem spectrum_cap {M H : ℕ} (hu : 0 < H) (hh : H ≤ M)
    {f : ℕ → ℂ} (hf : ∀ i, ‖f i‖ ≤ 1) (j : ℕ) :
    ‖spectrum M H f j‖ ≤ 1 :=
  (taper_le hh hu _ _).trans (dft_cap (hu.trans_le hh) hf _)

theorem coeff_support {S D b g t U V a k l : ℕ} (hs : U < S) (hm : V < D*b^(g+t))
    (A : ℕ → ℕ) (F : ℕ → ℕ → ℕ → ℝ) (ha : a < S) (hk : k < D*b^(g+t)) (hl : l < D*b^(g+t))
    (he : coeffC S D b g t U V A F a k l ≠ 0) :
    l ∈ insert 0 (signedBand (D*b^(g+t)) V) ∧ k ∈ insert 0 (signedBand (D*b^(g+t)) V) ∧
    a ∈ insert 0 (signedBand S U) := by
  refine ⟨?_,?_,?_⟩ <;> by_contra h <;> apply he
  · simp [coeffC,twoTaper,spectrum,off_band hm hl h,dft]
  · simp [coeffC,twoTaper,spectrum,off_band hm hk h,dft]
  simp [coeffC,twoTaper,spectrum,off_band hs ha h]

theorem signed_cap {M H i : ℕ} (h : 2*H < M) (hi : i ∈ insert 0 (signedBand M H)) :
    |(signedW M H i:ℝ)| ≤ H := by
  rw [signed_real]
  rcases mem_insert.mp hi with he|he
  · simp [he,freq]
  exact (freq_bounds h he).2.1

theorem band_cardW (M H : ℕ) : (insert 0 (signedBand M H)).card ≤ 2*H+1 := by
  have h : (signedBand M H).card ≤ H+H := by
    unfold signedBand
    exact (card_union_le _ _).trans (add_le_add (card_image_le.trans (card_range H).le)
      (card_image_le.trans (card_range H).le))
  exact (card_insert_le _ _).trans (by omega)

structure SmallW {ι : Type} (f : SeriesW ι) (B : ℕ) : Prop where
  count : f.terms.card ≤ B^15
  coeff : ∀ i, ‖f.coeff i‖ ≤ 1
  tone : ∀ i ∈ f.terms, |((f.tone i).a:ℝ)| ≤ (B:ℝ)^5 ∧
    |((f.tone i).k:ℝ)| ≤ (B:ℝ)^5 ∧ |((f.tone i).l:ℝ)| ≤ (B:ℝ)^5

theorem small_series {P b g t U V : ℕ} (F : ℕ → ℕ → ℕ → ℝ) (hf : ∀ i j k, |F i j k| ≤ 1) :
    let B := b^(g+t)
    let D := meshC P B
    24 ≤ B → 0 < U → 0 < V → 2*U < D*B^2 → 2*V < D*B → U ≤ B^4 → V ≤ B^4 →
    SmallW (seriesW P b g t U V F) B := by
  intro B D hb hu hv hs hm hu' hv'
  let M := D*B
  let S := D*B^2
  have hp : 0 < B := by omega
  have ht : (seriesW P b g t U V F).terms ⊆ insert 0 (signedBand M V) ×ˢ
      (insert 0 (signedBand M V) ×ˢ insert 0 (signedBand S U)) := by
    intro i hi
    obtain ⟨h,h'⟩ := mem_filter.mp hi
    simp only [mem_product,mem_range] at h
    simp only [mem_product]
    exact coeff_support (by omega : U < D*B^2) (by omega : V < D*B) _ _ h.2.2 h.2.1 h.1 h'
  have he : 2*B^4+1 ≤ B^5 := by
    have : 1 ≤ B^4 := Nat.one_le_iff_ne_zero.mpr (by positivity)
    have hh := Nat.mul_le_mul_right (B^4) hb
    rw [pow_succ' B 4];omega
  refine ⟨?_,?_,?_⟩
  · apply (card_le_card ht).trans
    rw [card_product,card_product,show B^15=B^5*(B^5*B^5) by ring]
    have h₁ := (band_cardW M V).trans (by omega : 2*V+1 ≤ B^5)
    exact Nat.mul_le_mul h₁ (Nat.mul_le_mul h₁ ((band_cardW S U).trans (by omega)))
  · intro i
    apply spectrum_cap hu (by omega : U ≤ D*B^2)
    intro j
    apply spectrum_cap hv (by omega : V ≤ D*B)
    intro k
    apply spectrum_cap hv (by omega : V ≤ D*B)
    intro l
    simp only [gridC,liftStep,Complex.norm_real,Real.norm_eq_abs]
    exact hf _ _ _
  intro i hi
  obtain ⟨hl,h⟩ := mem_product.mp (ht hi)
  obtain ⟨hk,ha⟩ := mem_product.mp h
  have h₁ : (U:ℝ) ≤ (B:ℝ)^4 := by exact_mod_cast hu'
  have h₂ : (V:ℝ) ≤ (B:ℝ)^5 := by exact_mod_cast hv'.trans (Nat.pow_le_pow_right hp (by decide : 4 ≤ 5))
  refine ⟨?_,(signed_cap hm hk).trans h₂,(signed_cap hm hl).trans h₂⟩
  change |((signedW S U i.2.2 * (B:ℤ):ℤ):ℝ)| ≤ _
  rw [Int.cast_mul,abs_mul,Int.cast_natCast,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) B),pow_succ]
  exact mul_le_mul_of_nonneg_right ((signed_cap hs ha).trans h₁) (by positivity)
end Cost
end
end AuxNiceness.C3

/- LimitW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
structure AtomW.limit (h : AtomW) (C : ℝ) : Prop where
  a : |(h.p.a:ℝ)| ≤ C
  k : |(h.p.k:ℝ)| ≤ C
  l : |(h.p.l:ℝ)| ≤ C
  x : |h.x| ≤ C
  y : |h.y| ≤ C

theorem join_limit {f g : AtomW} {C D : ℝ} (hf : f.limit C) (hg : g.limit D) :
    (f.join g).limit (C+D) := by
  constructor <;> simp only [AtomW.join,Int.cast_add]
  · exact (abs_add_le _ _).trans (add_le_add hf.a hg.a)
  · exact (abs_add_le _ _).trans (add_le_add hf.k hg.k)
  · exact (abs_add_le _ _).trans (add_le_add hf.l hg.l)
  · exact (abs_add_le _ _).trans (add_le_add hf.x hg.x)
  exact (abs_add_le _ _).trans (add_le_add hf.y hg.y)

theorem frac_bound (x : ℝ) {y : ℝ} (h : 1 ≤ y) : |x/y| ≤ |x| := by
  rw [abs_div,abs_of_pos (by linarith : 0 < y)]
  exact div_le_self (abs_nonneg _) h

theorem shift_limit {P B u v : ℕ} (hp : 0 < P) (hb : 0 < B) (hu : u ≤ B) (hv : v ≤ B)
    {p : ToneW} (ha : |(p.a:ℝ)| ≤ (B:ℝ)^5) (hk : |(p.k:ℝ)| ≤ (B:ℝ)^5)
    (hl : |(p.l:ℝ)| ≤ (B:ℝ)^5) :
    (shiftedW p P B u v).limit (20*(B:ℝ)^8) := by
  have hb' : (1:ℝ) ≤ B := by exact_mod_cast hb
  have hp' : (1:ℝ) ≤ P := by exact_mod_cast hp
  have hu' : (u:ℝ) ≤ B := by exact_mod_cast hu
  have hv' : (v:ℝ) ≤ B := by exact_mod_cast hv
  have h₅ := pow_le_pow_right₀ hb' (by decide : 5 ≤ 8)
  have h₆ := pow_le_pow_right₀ hb' (by decide : 6 ≤ 8)
  have h₇ := pow_le_pow_right₀ hb' (by decide : 7 ≤ 8)
  have h₈ : 0 ≤ (B:ℝ)^8 := by positivity
  constructor <;> simp only [shiftedW] <;> push_cast
  · apply (abs_add_le _ _).trans
    apply (add_le_add (abs_add_le _ _) le_rfl).trans
    simp only [abs_mul,abs_pow,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) B),
      abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) u),abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) v)]
    norm_num
    apply le_trans (b:=(B:ℝ)^5+3*B^5*B^2*B+3*B^5*B)
    · gcongr
    linarith only [h₅,h₆,h₈]
  · linarith only [hk,h₅,h₈]
  · linarith only [hl,h₅,h₈]
  · apply (frac_bound _ hb').trans
    rw [abs_mul,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ) ≤ 3),
      abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) v)]
    apply le_trans (b:=3*(B:ℝ)^5*B)
    · gcongr
    linarith only [h₆,h₈]
  have hh := one_le_pow₀ hb' (n:=2)
  have ht := one_le_mul_of_one_le_of_one_le (one_le_mul_of_one_le_of_one_le hp' hb') hb'
  apply (abs_add_le _ _).trans
  apply (add_le_add (abs_add_le _ _) (frac_bound _ ht)).trans
  apply (add_le_add (add_le_add (abs_add_le _ _) (frac_bound _ hh)) le_rfl).trans
  apply (add_le_add (add_le_add (add_le_add (frac_bound _ hh) le_rfl) le_rfl) le_rfl).trans
  simp only [abs_mul,abs_pow,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) u),
    abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) v)]
  norm_num
  apply le_trans (b:=2*(B:ℝ)^5*B+3*B^5*B^2+6*B^5*B*B+3*B^5*B^2)
  · gcongr
  linarith only [h₆,h₇,h₈]
end Cost
end
end AuxNiceness.C3

/- VariationW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem slow_var {h : AtomW} {C : ℝ} (hc : h.limit C) {N J : ℕ} (hj : J ≤ N)
    {z : ℂ} (hz : ‖z‖ ≤ 1) :
    varW (fun n => z*h.slow N n) J ≤ 1+32*C := by
  let t := fun n : ℕ => (n:ℝ)/N
  let a := fun n => C*(t n)^2+C*t n
  have ht (n) : 0 ≤ t n := by unfold t;positivity
  have he (n) : t n ≤ t (n+1) := by unfold t;gcongr;omega
  have h₀ : 0 ≤ C := (abs_nonneg _).trans hc.x
  have hi (n) : ‖z*h.slow N (n+1)-z*h.slow N n‖ ≤ 16*(a (n+1)-a n) := by
    rw [← mul_sub,norm_mul]
    apply (mul_le_of_le_one_left (norm_nonneg _) hz).trans
    apply (turn_lip _ _).trans
    apply mul_le_mul_of_nonneg_left _ (by norm_num)
    change |h.x*t (n+1)^2+h.y*t (n+1)+h.z-(h.x*t n^2+h.y*t n+h.z)| ≤ _
    rw [show h.x*t (n+1)^2+h.y*t (n+1)+h.z-(h.x*t n^2+h.y*t n+h.z) =
      h.x*(t (n+1)^2-t n^2)+h.y*(t (n+1)-t n) by ring]
    apply (abs_add_le _ _).trans
    rw [abs_mul,abs_mul,abs_of_nonneg (sub_nonneg.mpr (he n)),abs_of_nonneg
      (sub_nonneg.mpr (pow_le_pow_left₀ (ht n) (he n) 2))]
    apply (add_le_add (mul_le_mul_of_nonneg_right hc.x
      (sub_nonneg.mpr (pow_le_pow_left₀ (ht n) (he n) 2)))
      (mul_le_mul_of_nonneg_right hc.y (sub_nonneg.mpr (he n)))).trans
    unfold a;exact le_of_eq (by ring)
  have ht' : t J ≤ 1 := div_le_one_of_le₀ (Nat.cast_le.mpr hj) (by positivity)
  unfold varW
  apply (add_le_add le_rfl (sum_le_sum fun i _ => hi i)).trans
  rw [← mul_sum,sum_range_sub,show a 0=0 by simp [t,a],sub_zero,norm_mul,
    show ‖h.slow N J‖=1 from turn_norm _,mul_one]
  apply add_le_add hz
  unfold a
  linarith only [mul_le_mul_of_nonneg_left ht' h₀,
    mul_le_mul_of_nonneg_left (pow_le_one₀ (ht J) ht' (n:=2)) h₀]

theorem prod_limit {ι : Type} {P B u v : ℕ} (hp : 0 < P) (hb : 0 < B)
    (hu : u ≤ B) (hv : v ≤ B) {f : SeriesW ι} (hf : SmallW f B)
    {i} (hi : i ∈ (productsW f P B u v).terms) :
    (foldW f P B u v i).limit (80*(B:ℝ)^8) := by
  have h (x : ι) (hx : x ∈ f.terms) (j k : ℕ) (hj : j ≤ B) (hk : k ≤ B) :=
    shift_limit hp hb hj hk (hf.tone x hx).1 (hf.tone x hx).2.1 (hf.tone x hx).2.2
  simp only [productsW,mem_product] at hi
  rw [show 80*(B:ℝ)^8 = (20*B^8+20*B^8)+(20*B^8+20*B^8) by ring]
  exact join_limit (join_limit (h _ hi.1.1 0 0 (by omega) (by omega)) (h _ hi.1.2 u 0 hu (by omega)))
    (join_limit (h _ hi.2.1 0 v (by omega) hv) (h _ hi.2.2 u v hu hv))
end Cost
end
end AuxNiceness.C3

/- BoundW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem product_control {ι : Type} {P B u v : ℕ} (hp : 0 < P) (hb : 24 ≤ B)
    (hu : u ≤ B) (hv : v ≤ B) {f : SeriesW ι} (hf : SmallW f B) :
    (productsW f P B u v).control B (P*(B-u)) 72 := by
  have hb' : 0 < B := by omega
  have hr : (24:ℝ) ≤ B := by exact_mod_cast hb
  have h₁ : (1:ℝ) ≤ B := by linarith
  have h₂ : 1+32*(80*(B:ℝ)^8) ≤ B^12 := by
    have ht := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) hr 4)
      (by positivity : 0 ≤ (B:ℝ)^8)
    linarith only [ht,one_le_pow₀ h₁ (n:=8)]
  have h₃ : 80*(B:ℝ)^8 ≤ ↑(B^72:ℕ) := by
    rw [Nat.cast_pow]
    apply le_trans _ (pow_le_pow_right₀ h₁ (by decide : 12 ≤ 72))
    linarith [show 0 ≤ (B:ℝ)^8 by positivity]
  constructor
  · intro i hi
    have h := prod_limit hp hb' hu hv hf hi
    exact ⟨h.a.trans h₃,h.k.trans h₃,h.l.trans h₃,by change 0 < B^3;positivity⟩
  · intro i _ r
    exact (turn_norm _).le
  have hc (i) (hi : i ∈ (productsW f P B u v).terms) :
      varW ((productsW f P B u v).weight i) (P*(B-u)) ≤ (B:ℝ)^12 := by
    have hh (x y : ι) : ‖f.coeff x*f.coeff y‖ ≤ 1 := by
      rw [norm_mul]
      exact (mul_le_of_le_one_right (norm_nonneg _) (hf.coeff _)).trans (hf.coeff _)
    apply le_trans _ h₂
    apply slow_var (prod_limit hp hb' hu hv hf hi) (Nat.mul_le_mul_left P (Nat.sub_le B u))
    rw [norm_mul]
    exact (mul_le_of_le_one_right (norm_nonneg _) (hh _ _)).trans (hh _ _)
  apply (sum_le_sum hc).trans
  rw [sum_const,nsmul_eq_mul]
  have ht : (productsW f P B u v).terms.card ≤ B^60 := by
    simp only [productsW,card_product]
    rw [show B^60=(B^15*B^15)*(B^15*B^15) by ring]
    exact Nat.mul_le_mul (Nat.mul_le_mul hf.count hf.count) (Nat.mul_le_mul hf.count hf.count)
  apply (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr ht) (by positivity : 0 ≤ (B:ℝ)^12)).trans
  rw [Nat.cast_pow,← pow_add]

def idealMass {ι : Type} (P B Y J : ℕ) (f : SeriesW ι) :=
  ∑ v ∈ (range Y).filter (J ≤ ·), ∑ u ∈ range B,
    ‖∑ n ∈ range (P*(B-u)), (productsW f P B u v).ideal B n‖

theorem mass_transfer {ι : Type} {P B Y : ℕ} (hp : 0 < P) (hb : 24 ≤ B)
    (hn : (B^(72+1+6))^16 ≤ P*B) (hy : Y ≤ B) (J : ℕ)
    {f : SeriesW ι} (hf : SmallW f B) :
    waveMass P B Y J (f.eval (P*B) B) ≤ idealMass P B Y J f + Y*(B:ℝ)*P := by
  have hb' : 0 < B := by omega
  have h (v) (hv : v ∈ (range Y).filter (J ≤ ·)) (u) (hu : u ∈ range B) :
      ‖∑ n ∈ range (P*(B-u)), prodC P v u n (f.eval (P*B) B)‖ ≤
      ‖∑ n ∈ range (P*(B-u)), (productsW f P B u v).ideal B n‖ + P := by
    have hh := product_control hp hb (mem_range.mp hu).le
      ((mem_range.mp (mem_filter.mp hv).1).le.trans hy) hf
    have he := family_saving (m:=72) (r:=1) hb hn (Nat.mul_le_mul_left P (Nat.sub_le B u)) hh
    simp only [product_eval f hp hb',Nat.cast_mul,pow_one,mul_div_cancel_right₀ _
      (by positivity : (B:ℝ) ≠ 0)] at he
    rw [add_comm]
    exact (norm_le_norm_sub_add _ _).trans (add_le_add he le_rfl)
  apply (sum_le_sum fun v hv => sum_le_sum fun u hu => h v hv u hu).trans
  simp only [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,idealMass,mul_assoc]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_right
    (Nat.cast_le.mpr ((card_filter_le _ _).trans (card_range Y).le)) (by positivity))
end Cost
end
end AuxNiceness.C3

/- ApplyW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem small_actual {b s g : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hb : 300 ≤ b)
    (hd : 2*(g+collar b s) ≤ rootLen b)
    (F : ℕ → ℕ → ℕ → ℝ) (hf : ∀ i j k, |F i j k| ≤ 1) :
    let t := collar b s
    let P := b^(rootLen b-(g+t))
    let B := b^(g+t)
    let L := orderW b
    SmallW (seriesW P b g t (B^2*L^2) (B*L^2) F) B := by
  intro t P B L
  have h := size_actual he hs hb hd
  have hp : L^16 ≤ P := h.room
  have hl : 32 ≤ L := order_large hb
  have h₀ : 0 < L := by omega
  have hx : (1:ℝ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
  have h₁ : L ≤ B := by
    apply Nat.cast_le (α:=ℝ) |>.mp
    apply (Nat.floor_le (exp_pos (100*(b:ℝ))).le).trans
    apply le_trans (b:=exp (60000*(b:ℝ))) (exp_le_exp.mpr (by linarith))
    unfold B
    rw [Nat.cast_pow]
    exact (collar_power he hs).trans (pow_le_pow_right₀ hx (Nat.le_add_left _ _))
  have hb' : 0 < B := by omega
  have ht : 2*L^2 < meshC P B := by
    have hu : L^3 ≤ P*B := (Nat.pow_le_pow_right h₀ (by decide : 3 ≤ 16)).trans
      (hp.trans (Nat.le_mul_of_pos_right _ hb'))
    have hv : 2*L^2 < L^3 := by rw [pow_succ' L 2];exact Nat.mul_lt_mul_of_pos_right (by omega) (by positivity)
    exact hv.trans_le (hu.trans (Nat.le_self_pow (by decide : 2 ≠ 0) _))
  have hw (K : ℕ) (hk : 0 < K) : 2*(K*L^2) < meshC P B*K := by
    rw [show 2*(K*L^2)=2*L^2*K by ring]
    exact Nat.mul_lt_mul_of_pos_right ht hk
  apply small_series F hf (by change 24 ≤ B;omega)
    (by change 0 < B^2*L^2;positivity) (by change 0 < B*L^2;positivity)
    (hw _ (pow_pos hb' 2)) (hw _ hb')
  · change B^2*L^2 ≤ B^4
    rw [show B^4=B^2*B^2 by ring];gcongr
  change B*L^2 ≤ B^4
  apply (Nat.mul_le_mul_left B (Nat.pow_le_pow_left h₁ 2)).trans
  rw [show B*B^2=B^3 by ring];exact Nat.pow_le_pow_right hb' (by decide)

def idealTarget (b g t : ℕ) :=
  let P := b^(rootLen b-(g+t))
  let B := b^(g+t)
  let Y := cubeWindow b (g+t)
  let L := orderW b
  ∀ k ∈ keys b, ∀ hi, idealMass P B Y (firstLong b (g+t))
    (seriesW P b g t (B^2*L^2) (B*L^2) (modeC hi b g t k)) ≤
      (P:ℝ)*B^2*Y*exp (-80*(b:ℝ))/4

theorem ideal_to_oscillation {s b G : ℕ} (he : b=2^s) (hs : 6320*(G+100000) ≤ s)
    (h : idealTarget b (gapFor b s G) (collar b s)) :
    oscillationW b (gapFor b s G) (collar b s) := by
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 300 ≤ b := by omega
  have hb' : 0 < b := by omega
  have hx : (300:ℝ) ≤ b := by exact_mod_cast hb
  let g := gapFor b s G
  let t := collar b s
  let d := g+t
  let B := b^d
  let P := b^(rootLen b-d)
  let Y := cubeWindow b d
  have hp : 0 < P := pow_pos hb' _
  have hd := wide_room (G:=G) he ((Nat.mul_le_mul_right _ (by decide : 10 ≤ 6320)).trans hs)
  obtain ⟨hB,hn⟩ := scale_actual (m:=72) (r:=4) (G:=G) he hs
  have hy : Y ≤ B := by
    apply Nat.cast_le (α:=ℝ) |>.mp
    apply (Nat.floor_le (by positivity : 0 ≤ (b:ℝ)^d*exp (-10000*(b:ℝ)))).trans
    unfold B;rw [Nat.cast_pow]
    exact mul_le_of_le_one_right (by positivity) (exp_le_one_iff.mpr (by linarith))
  have ht : 4 ≤ (B:ℝ)*exp (-80*(b:ℝ)) := by
    have hw : exp (60000*(b:ℝ)) ≤ B := by
      unfold B;rw [Nat.cast_pow]
      exact (collar_power he (by omega)).trans (pow_le_pow_right₀ (by linarith) (Nat.le_add_left _ _))
    apply le_trans _ (mul_le_mul_of_nonneg_right hw (exp_pos _).le)
    rw [← exp_add];linarith [add_one_le_exp (60000*(b:ℝ)+ -80*b)]
  intro k hk hi
  have h₁ := small_actual he (by omega) hb hd _ (mode_bound hb' hi g t k)
  have h₂ := mass_transfer hp hB hn hy (firstLong b d) h₁
  rw [show (seriesW P b g t (B^2*(orderW b)^2) (B*(orderW b)^2) (modeC hi b g t k)).eval (P*B) B =
      polyC P B (B^2*(orderW b)^2) (B*(orderW b)^2) (modeC hi b g t k) from
        funext (series_exact hp hb' _ _ _)] at h₂
  apply h₂.trans
  apply (add_le_add (h k hk hi) le_rfl).trans
  change (P:ℝ)*B^2*Y*exp (-80*(b:ℝ))/4 + Y*(B:ℝ)*P ≤ (P:ℝ)*B^2*Y*exp (-80*(b:ℝ))/2
  linarith only [mul_le_mul_of_nonneg_right ht (by positivity : 0 ≤ (P:ℝ)*B*Y)]
end Cost
end
end AuxNiceness.C3

/- GaussW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def modW (M : ℕ) (a : ℤ) := (a%M).toNat

theorem mod_turn {M : ℕ} (hm : 0 < M) (a : ℤ) (n : ℕ) :
    turnZ ((a:ℝ)*n/M) = rootZ M^(modW M a*n) := by
  have ha : a = (modW M a:ℤ)+M*(a/M) := by
    rw [modW,Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega)),Int.emod_add_mul_ediv]
  have he : (a:ℝ) = modW M a+(M:ℝ)*↑(a/(M:ℤ)) := by exact_mod_cast ha
  rw [root_turn,Nat.cast_mul]
  have hh : (a:ℝ)*n/M = (modW M a:ℝ)*n/M + ↑((a/(M:ℤ))*n) := by
    push_cast
    conv => lhs;rw [he]
    field_simp
  rw [hh,turn_add,turn_int,mul_one]

theorem fast_chirp {B : ℕ} (hb : 0 < B) (h : AtomW) (n : ℕ) :
    h.fast B n = chirp (B^3) (modW (B^3) h.Q) (modW (B^3) h.T) 0 n := by
  rw [AtomW.fast,add_div,turn_add,← Nat.cast_pow (α:=ℝ) n,
    mod_turn (by positivity),mod_turn (by positivity),chirp,add_zero,pow_add]

def verticalW (B : ℕ) (h : AtomW) :=
  (∑ r ∈ range (B^3), h.fast B r) / ↑(B^3:ℕ)

theorem vertical_energy {B : ℕ} (hb : 0 < B) (h : AtomW) :
    ‖verticalW B h‖^2 ≤ (Nat.gcd (B^3) (2*modW (B^3) h.Q):ℝ)/↑(B^3:ℕ) := by
  have hp : 0 < B^3 := by positivity
  simp only [verticalW,fast_chirp hb,norm_div,Complex.norm_natCast,div_pow,
    ← Complex.normSq_eq_norm_sq]
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  apply (mul_le_mul_of_nonneg_right (quadratic_energy hp _ _ _) (by positivity)).trans
  exact le_of_eq (by ring)

theorem chirp_zeroW {M A D q : ℕ} (hp : 0 < M) (hq : M ∣ A*q)
    (ht : ¬ M ∣ D*q) : (∑ x ∈ range M, chirp M A D 0 x) = 0 := by
  let f := chirp M A D 0
  have he (x : ℕ) : f (q+x) = rootZ M^(D*q)*f x := by
    unfold f chirp
    rw [show A*(q+x)^2+D*(q+x)+0 = D*q+(A*x^2+D*x+0)+A*q*(q+2*x) by ring,
      pow_add,(root_order hp _).mpr (dvd_mul_of_dvd_left hq _),mul_one,pow_add]
  have hc := complete_shift f (chirp_period hp A D 0) q
  simp only [he,← mul_sum] at hc
  change (∑ x ∈ range M, f x) = 0
  by_contra hn
  exact ht ((root_order hp (D*q)).mp (mul_right_cancel₀ hn (hc.trans (one_mul _).symm)))

theorem vertical_zero {B q : ℕ} (hb : 0 < B) (h : AtomW)
    (hq : B^3 ∣ modW (B^3) h.Q*q)
    (ht : ¬ B^3 ∣ modW (B^3) h.T*q) : verticalW B h = 0 := by
  simp only [verticalW,fast_chirp hb]
  rw [chirp_zeroW (by positivity) hq ht,zero_div]
end Cost
end
end AuxNiceness.C3

/- FinalW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem cube_of_ideal {s b G : ℕ} (he : b=2^s) (hs : 6320*(G+100000) ≤ s)
    (ha : ¬ 4 ∣ s) (h : idealTarget b (gapFor b s G) (collar b s)) :
    cubeComparison b (gapFor b s G) :=
  cube_of_oscillation he ((Nat.mul_le_mul_right _ (by decide : 10 ≤ 6320)).trans hs) ha
    (ideal_to_oscillation he hs h)

theorem comparisons_of_ideal {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      idealTarget b g (collar b s) →
      Comparisons b g v (lam b g v (cutoff b 10)) (remTerm b g v (cutoff b 10)) := by
  obtain ⟨i,hi⟩ := comparisons_of_cube hg
  refine ⟨i+6320*(G+100000),?_⟩
  intro s hs ha b he g v hm
  exact hi s (by omega) ha b he (cube_of_ideal (G:=G) he ((Nat.le_add_left _ i).trans hs) ha hm)
end Cost
end
end AuxNiceness.C3
























































































