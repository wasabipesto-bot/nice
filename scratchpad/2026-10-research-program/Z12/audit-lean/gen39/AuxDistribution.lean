import AuxLinearWords

/- CubicAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem cubicAC (hl : 12 ≤ L) (hn : L^16 ≤ N) (hj : J ≤ N)
    {a : ℝ} (ha : 1 ≤ a*N^2) (hu : 24*a*L^14 ≤ 1) (b c d : ℝ) :
    ‖∑ i ∈ range J, turnZ (a*i^3+b*i^2+c*i+d)‖ ≤ 11*N/(L:ℝ) := by
  have lp : 0<L := by omega
  have np : 0<N := lt_of_lt_of_le (by positivity) hn
  have l : 12 ≤ (L:ℝ) := by exact_mod_cast hl
  have n : (L:ℝ)^16 ≤ N := by exact_mod_cast hn
  have ap : 0<a := pos_of_mul_pos_left (zero_lt_one.trans_le ha) (by positivity)
  let t := 1/(a*N*L^4)
  let q := ⌈t⌉₊
  have tp : 0<t := by unfold t;positivity
  have e : t*(a*N*L^4)=1 := one_div_mul_cancel (by positivity)
  have u : (q:ℝ) ≤ t+1 := (Nat.ceil_lt_add_one tp.le).le
  have v : t*L^4 ≤ N := by
    apply le_of_mul_le_mul_left _ (by positivity : 0<a*N)
    linarith only [e,ha]
  have room (j : ℕ) (hj : j ≤ 14) : 12*(L:ℝ)^j ≤ N := by
    calc
      _ ≤ L*(L:ℝ)^j := by gcongr
      _ = (L:ℝ)^(j+1) := (pow_succ' _ _).symm
      _ ≤ _ := (pow_le_pow_right₀ (by linarith : (1:ℝ) ≤ L) (by omega : j+1≤16)).trans n
  apply cubic_interval np lp hj (D:=q) (E:=L^8)
  · have h : 6*(q:ℝ)*L^3 ≤ N := by
      linarith only [mul_le_mul_of_nonneg_right u (by positivity : 0 ≤ (L:ℝ)^4),v,
        mul_le_mul_of_nonneg_left l (by positivity : 0 ≤ (q:ℝ)*L^3),room 4 (by decide)]
    exact_mod_cast h
  · have h : 6*(L:ℝ)^8*((L:ℝ)^2)^3 ≤ N := by linarith only [room 14 (by decide),n]
    exact_mod_cast h
  · push_cast
    have m : t ≤ (q:ℝ) := Nat.le_ceil t
    linarith only [mul_le_mul_of_nonneg_right m (by positivity : 0 ≤ a*N*L^8),
      congrArg (fun x : ℝ => x*(L:ℝ)^4) e,show 0 ≤ (L:ℝ)^4 by positivity]
  · push_cast
    have r : 24*(L:ℝ)^10 ≤ N := by
      linarith only [room 11 (by decide),mul_le_mul_of_nonneg_right l (by positivity : 0 ≤ (L:ℝ)^10),show 0 ≤ (L:ℝ)^10 by positivity]
    linarith only [mul_le_mul_of_nonneg_left r (by positivity : 0 ≤ t*a*L^4),e,hu,
      mul_le_mul_of_nonneg_right u (by positivity : 0 ≤ a*L^14)]

end Mid
end Cost
end
end AuxNiceness.C3

/- TransferAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def weightedAC (J K : ℕ) (x f : ℕ → ℝ) :=
  ∑ i ∈ range K, (fejAB J (x i):ℂ)*turnZ (f i)

theorem transferAC (hj : 0<J) (K : ℕ) (x f : ℕ → ℝ) (z : ℂ) {a : ℝ}
    (h : ∀ j : ℤ, |j| < J →
      ‖(∑ i ∈ range K, turnZ (j*x i+f i))-(if j=0 then z else 0)‖ ≤ a) :
    ‖weightedAC J K x f-z‖ ≤ J*a := by
  let F := fun (i j : ℕ) => ∑ n ∈ range K, waveAB (i,j) (x n)*turnZ (f n)
  have e : ∑ i ∈ range J, ∑ j ∈ range J, F i j = (J:ℂ)*weightedAC J K x f := by
    unfold F weightedAC
    rw [← sum_product' (range J) (range J),sum_comm,mul_sum]
    apply sum_congr rfl;intro n _
    rw [← sum_mul,← mul_assoc]
    congr 1
    simpa [waveAB,turnZ] using wave_sumAB J (x n) 0
  have c (i) (hi : i ∈ range J) (j) (hj' : j ∈ range J) :
      ‖F i j-(if i=j then z else 0)‖ ≤ a := by
    rw [mem_range] at hi hj'
    have t := h ((i:ℤ)-j) (abs_lt.mpr (by omega))
    simpa only [F,waveAB,Int.cast_sub,Int.cast_natCast,turn_add,sub_eq_zero,Nat.cast_inj] using t
  have v := (norm_sum_le (range J) (fun i => ∑ j ∈ range J, (F i j -
    (if i=j then z else 0)))).trans (sum_le_sum (fun i hi =>
      (norm_sum_le _ _).trans (sum_le_sum (c i hi))))
  simp only [sum_sub_distrib,e,sum_ite_eq,sum_const,card_range,nsmul_eq_mul] at v
  have t : (∑ i ∈ range J, if i ∈ range J then z else 0) = (J:ℂ)*z := by
    rw [sum_congr rfl (g:=fun _ => z) (fun _ hi => ite_eq_left hi)];simp
  rw [t,← mul_sub,norm_mul,Complex.norm_natCast] at v
  exact le_of_mul_le_mul_left v (by positivity : 0 < (J:ℝ))

def phaseAC (c W : ℕ) (u v : ℝ) (i : ℕ) := (3*(c:ℝ)/W)*i^2+u*i+v

set_option maxHeartbeats 850000 in
theorem cube_waveAC (hj : 0<J) (hl : 12 ≤ L) (hw : L^16 ≤ W) (hk : K ≤ W)
    (c : ℕ) (u v x y z : ℝ) {a : ℝ}
    (lo : 1 ≤ a*W^2) (hi : 24*a*L^14 ≤ 1) :
    ‖weightedAC J K (phaseAC c W u v) (fun i => a*i^3+x*i^2+y*i+z)‖ ≤ J*(11*W/(L:ℝ)) := by
  rw [← sub_zero (weightedAC _ _ _ _)]
  apply transferAC hj
  intro j _
  simp only [ite_self,sub_zero]
  have h := cubicAC hl hw hk lo hi (x+j*(3*(c:ℝ)/W)) (y+j*u) (z+j*v)
  apply le_trans _ h;apply le_of_eq;apply congrArg Norm.norm;apply sum_congr rfl;intro i _
  unfold phaseAC;apply congrArg turnZ;ring

set_option maxHeartbeats 850000 in
theorem square_waveAC (hj : 0<J) (hl : 12 ≤ L) (hw : L^16 ≤ W) (hk : K ≤ W)
    (c : ℕ) (u v y z : ℝ) {a : ℝ}
    (lo : 3*(c:ℝ)*J+1 ≤ a*W) (hi : 12*(a*W+3*(c:ℝ)*J)*L^10 ≤ (W:ℝ)) :
    ‖weightedAC J K (phaseAC c W u v) (fun i => a*i^2+y*i+z)‖ ≤ J*(8*W/(L:ℝ)) := by
  have lp : 0<L := by omega
  have wp : 0<W := lt_of_lt_of_le (by positivity) hw
  have w : 0<(W:ℝ) := by positivity
  rw [← sub_zero (weightedAC _ _ _ _)]
  apply transferAC hj
  intro j h
  simp only [ite_self,sub_zero]
  have h' : |(j:ℝ)| ≤ J := by exact_mod_cast h.le
  have l := mul_le_mul_of_nonneg_left (abs_le.mp h').1 (by positivity : 0≤3*(c:ℝ))
  have r := mul_le_mul_of_nonneg_left (abs_le.mp h').2 (by positivity : 0≤3*(c:ℝ))
  let t := a+j*(3*(c:ℝ)/W)
  have e : t*W=a*W+3*(c:ℝ)*j := by unfold t;field_simp
  have a₁ : 1 ≤ 2*t*W := by linarith
  have a₂ : 12*t*L^10 ≤ 1 := by
    apply le_of_mul_le_mul_right _ w
    linarith only [hi,mul_le_mul_of_nonneg_right (show t*W ≤ a*W+3*(c:ℝ)*J by linarith)
      (by positivity : 0 ≤ (L:ℝ)^10)]
  apply le_trans _ (low_quadratic hl hw hk a₁ a₂ (y+j*u) (z+j*v))
  apply le_of_eq;apply congrArg Norm.norm;apply sum_congr rfl;intro i _
  unfold phaseAC t;apply congrArg turnZ;ring

end Mid
end Cost
end
end AuxNiceness.C3

/- RimAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem nearAC (hp : 0<H) {x : ℝ} (h : ∃ p : ℤ, 32*H*|x-p| ≤ 1) :
    (H:ℝ) ≤ 4*fejAB H x := by
  obtain ⟨p,h⟩ := h
  have v (i : ℕ) (hi : i ∈ range H) : ‖turnZ (i*x)-1‖ ≤ 1/2 := by
    have a : turnZ (i*(p:ℝ)) = 1 := by
      simpa only [Int.cast_mul,Int.cast_natCast] using turn_int (i*p)
    rw [← a]
    apply (turn_lip _ _).trans
    rw [← mul_sub,abs_mul,abs_of_nonneg (Nat.cast_nonneg i)]
    have m : (i:ℝ) ≤ H := by exact_mod_cast (mem_range.mp hi).le
    linarith [mul_le_mul_of_nonneg_right m (abs_nonneg (x-p))]
  have c := sum_cap _ _ v
  rw [sum_sub_distrib,sum_const,card_range,nsmul_eq_mul,mul_one] at c
  have b := norm_sub_le_norm_sub_add_norm_sub (H:ℂ) (∑ i ∈ range H, turnZ (i*x)) 0
  rw [sub_zero,sub_zero,norm_sub_rev,Complex.norm_natCast] at b
  have e : (H:ℝ) ≤ 2*‖∑ i ∈ range H, turnZ (i*x)‖ := by linarith
  rw [fejAB,← mul_div_assoc,le_div_iff₀ (by positivity)]
  linarith only [pow_le_pow_left₀ (Nat.cast_nonneg H) e 2]

theorem triangularAC (hp : 0<H) (x : ℝ) :
    (H:ℝ)*fejAB H x ≤ 2*∑ d ∈ range H, ((H-d:ℕ):ℝ)*(turnZ (d*x)).re := by
  rw [fejAB,mul_div_cancel₀ _ (by positivity)]
  apply (triangleY H (fun y => turnZ (y*x))).trans
  have eq (y d : ℕ) : (turnZ (y*x)*cj (turnZ ((↑(y+d:ℕ):ℝ)*x))).re =
      (turnZ (d*x)).re := by
    rw [← turn_neg,← turn_add,Nat.cast_add,show (y:ℝ)*x+-((y+d)*x)= -(d*x) by ring,turn_neg]
    simp
  simp only [eq,sum_const,card_range,nsmul_eq_mul];exact le_rfl

end Mid
end Cost
end
end AuxNiceness.C3

/- DoubleAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
theorem doubleAC (w : ℕ → ℝ) (hj : 0<J) (x : ℕ → ℝ) (N : ℕ) {a : ℝ}
    (ha : 0≤a) (h : ∀ d : ℕ, 0<d → d<J → ‖∑ i ∈ range N, (w i:ℂ)*turnZ (d*x i)‖ ≤ a) :
    |∑ i ∈ range N, w i*fejAB J (x i) - ∑ i ∈ range N, w i| ≤ J*a := by
  let f := fun (i j : ℕ) => ∑ n ∈ range N, (w n:ℂ)*waveAB (i,j) (x n)
  have e : ∑ i ∈ range J, ∑ j ∈ range J, f i j =
      (J:ℂ)*↑(∑ n ∈ range N, w n*fejAB J (x n)) := by
    unfold f
    rw [← sum_product' (range J) (range J),sum_comm,Complex.ofReal_sum,mul_sum]
    apply sum_congr rfl;intro n _
    rw [← mul_sum,Complex.ofReal_mul,mul_left_comm (J:ℂ)];congr 1
    simpa [waveAB,turnZ] using wave_sumAB J (x n) 0
  have b (i j : ℕ) (l : j < i) (hi : i<J) : ‖f i j‖ ≤ a := by
    have t := h (i-j) (by omega) (by omega)
    simp only [Nat.cast_sub l.le] at t
    exact t
  have c (i) (hi : i ∈ range J) (j) (hj' : j ∈ range J) :
      ‖f i j-(if i=j then (↑(∑ n ∈ range N, w n):ℂ) else 0)‖ ≤ a := by
    by_cases z : i=j
    · subst j;simpa [f,waveAB,turnZ,Complex.ofReal_sum] using ha
    rw [ite_eq_right z,sub_zero]
    rcases lt_or_gt_of_ne z with l|l
    · have u : f i j = cj (f j i) := by
        unfold f;rw [map_sum];apply sum_congr rfl;intro n _
        rw [map_mul,Complex.conj_ofReal];unfold waveAB;rw [← turn_neg];congr 2;ring
      rw [u,RCLike.norm_conj];exact b j i l (mem_range.mp hj')
    · exact b i j l (mem_range.mp hi)
  have v := (norm_sum_le (range J) (fun i => ∑ j ∈ range J, (f i j -
    (if i=j then (↑(∑ n ∈ range N, w n):ℂ) else 0)))).trans (sum_le_sum (fun i hi =>
      (norm_sum_le _ _).trans (sum_le_sum (c i hi))))
  simp only [sum_sub_distrib,e,sum_ite_eq,sum_const,card_range,nsmul_eq_mul] at v
  have t : (∑ i ∈ range J, if i ∈ range J then (↑(∑ n ∈ range N, w n):ℂ) else 0) = (J:ℂ)*(↑(∑ n ∈ range N, w n):ℂ) := by
    rw [sum_congr rfl (g:=fun _ => (↑(∑ n ∈ range N, w n):ℂ)) (fun _ hi => ite_eq_left hi)];simp
  rw [t,← mul_sub,norm_mul,Complex.norm_natCast,
    ← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs] at v
  exact le_of_mul_le_mul_left v (by positivity : 0 < (J:ℝ))

theorem boundaryAC (hp : 0<H) (x f : ℕ → ℝ) (J K : ℕ) {a : ℝ} (ha : 0≤a)
    (h : ∀ d : ℕ, 0<d → d<H → ‖weightedAC J K x (fun i => d*f i)‖ ≤ a)
    (I : Finset ℕ) (hi : I ⊆ range K)
    (near : ∀ i ∈ I, ∃ p : ℤ, 32*H*|f i-p| ≤ 1) :
    ∑ i ∈ I, fejAB J (x i) ≤
      4*((∑ i ∈ range K, fejAB J (x i))+H*a)/H := by
  have b := doubleAC (fun i => fejAB J (x i)) hp f K ha h
  rw [le_div_iff₀ (by positivity),sum_mul]
  have u := (abs_le.mp b).2
  apply le_trans (b:=4*∑ i ∈ range K, fejAB J (x i)*fejAB H (f i)) _ (by linarith)
  rw [mul_sum]
  apply le_trans _ (sum_le_sum_of_subset_of_nonneg hi (fun i _ _ => mul_nonneg (by norm_num)
    (mul_nonneg (fej_posAB _ _) (fej_posAB _ _))))
  apply sum_le_sum;intro i h'
  rw [mul_left_comm 4]
  exact mul_le_mul_of_nonneg_left (nearAC hp (near i h')) (fej_posAB _ _)

end Mid
end Cost
end
end AuxNiceness.C3

/- BandsAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def digitAC (A Q a : ℕ) (s t : ℝ) (i : ℕ) := ((A:ℝ)*i+s)^a/Q+t

structure ReadyAC (A Q W J H L c : ℕ) : Prop where
  qp : 0<Q
  jp : 0<J
  lp : 12≤L
  ap : 0<A
  hp : 0<H
  room : L^16 ≤ W
  upper : 24*H*A^3*L^14 ≤ Q

variable {c : ℕ}
theorem square_coeffAC (s : ReadyAC A Q W J H L c) (low : (3*c*J+1)*Q ≤ A^2*W)
    {k : ℕ} (kp : 0<k) (kh : k≤H) :
    let a := (k:ℝ)*A^2/Q
    3*(c:ℝ)*J+1 ≤ a*W ∧ 12*(a*W+3*(c:ℝ)*J)*L^10 ≤ (W:ℝ) := by
  intro a
  have qp := s.qp
  have lp : 1≤L := by have := s.lp;omega
  have ap := s.ap
  have l : 3*(c:ℝ)*J+1 ≤ a*W := by
    unfold a;rw [div_mul_eq_mul_div,le_div_iff₀ (by positivity)]
    have t : (3*(c:ℝ)*J+1)*Q ≤ (A:ℝ)^2*W := by exact_mod_cast low
    apply t.trans;rw [mul_assoc]
    exact le_mul_of_one_le_left (by positivity) (by exact_mod_cast kp)
  have u : 24*k*A^2*L^10 ≤ Q := by
    apply le_trans _ s.upper
    gcongr <;> omega
  have r : 24*a*L^10 ≤ 1 := by
    unfold a;rw [← mul_div_assoc,div_mul_eq_mul_div,div_le_one (by positivity),← mul_assoc]
    exact_mod_cast u
  refine ⟨l,?_⟩
  linarith only [mul_le_mul_of_nonneg_right (show 3*(c:ℝ)*J ≤ a*W by linarith)
    (by positivity : 0 ≤ (L:ℝ)^10),mul_le_mul_of_nonneg_right r (Nat.cast_nonneg W)]

theorem square_digitAC (s : ReadyAC A Q W J H L c) (low : (3*c*J+1)*Q ≤ A^2*W)
    (hk : K ≤ W) (u v r t : ℝ) {k : ℕ} (kp : 0<k) (kh : k≤H) :
    ‖weightedAC J K (phaseAC c W u v) (fun i => k*digitAC A Q 2 r t i)‖ ≤ J*(8*W/(L:ℝ)) := by
  obtain ⟨a,b⟩ := square_coeffAC s low kp kh
  have eq (i : ℕ) : k*digitAC A Q 2 r t i =
      (k:ℝ)*A^2/Q*i^2+(2*(k:ℝ)*A*r/Q)*i+k*(r^2/Q+t) := by unfold digitAC;ring
  simp_rw [eq]
  exact square_waveAC s.jp s.lp s.room hk c u v _ _ a b

theorem cube_digitAC (s : ReadyAC A Q W J H L c) (low : Q ≤ A^2*W^2)
    (hk : K ≤ W) (u v r t : ℝ) {k : ℕ} (kp : 0<k) (kh : k≤H) :
    ‖weightedAC J K (phaseAC c W u v) (fun i => k*digitAC A Q 3 r t i)‖ ≤ J*(11*W/(L:ℝ)) := by
  have qp := s.qp
  have ap := s.ap
  have l : 1 ≤ (k:ℝ)*A^3/Q*W^2 := by
    rw [div_mul_eq_mul_div,one_le_div (by positivity)]
    have v : Q ≤ k*A^3*W^2 := by
      apply low.trans;apply Nat.mul_le_mul_right
      exact (Nat.pow_le_pow_right ap (by decide : 2 ≤ 3)).trans (Nat.le_mul_of_pos_left _ kp)
    exact_mod_cast v
  have h : 24*((k:ℝ)*A^3/Q)*L^14 ≤ 1 := by
    rw [← mul_div_assoc,div_mul_eq_mul_div,div_le_one (by positivity),← mul_assoc]
    exact_mod_cast (show 24*k*A^3*L^14 ≤ Q by apply le_trans _ s.upper;gcongr)
  have eq (i : ℕ) : k*digitAC A Q 3 r t i =
      (k:ℝ)*A^3/Q*i^3+(3*(k:ℝ)*A^2*r/Q)*i^2+(3*(k:ℝ)*A*r^2/Q)*i+k*(r^3/Q+t) := by unfold digitAC;ring
  simp_rw [eq]
  exact cube_waveAC s.jp s.lp s.room hk c u v _ _ _ l h

end Mid
end Cost
end
end AuxNiceness.C3

/- StrideAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem signed_lineAC (hn : 0<N) (hl : 0<L) (J : ℕ) (f : ℕ → ℝ) {a : ℝ}
    (he : ∀ i, f (i+1)-f i=a) (ha : (L:ℝ)^2 ≤ |a| *N) (hu : 2*|a| ≤ 1) :
    ‖∑ i ∈ range J, turnZ (f i)‖ ≤ 5*N/(L:ℝ)^2 := by
  rcases le_total 0 a with h|h
  · rw [abs_of_nonneg h] at ha hu
    exact line_interval hn hl J f he ha hu
  rw [abs_of_nonpos h] at ha hu
  have v := line_interval hn hl J (fun i => -f i) (a:=-a) (fun i => by linarith [he i]) ha hu
  simpa only [turn_neg,← map_sum,RCLike.norm_conj] using v

theorem modular_strideAC (hn : 0<N) (hl : 0<L) (hj : J ≤ N)
    (hd : 6*(D*L^2)*L^3 ≤ N) (a b c : ℝ) (p : ℤ)
    (ha : 1 ≤ |D*a-p| *N) (hu : 4*|D*a-p| *L^4 ≤ 1) :
    ‖∑ i ∈ range J, turnZ (a*i^2+b*i+c)‖ ≤ 8*N/(L:ℝ) := by
  let f := fun i : ℕ => a*i^2+b*i+c
  rw [show (8:ℝ)=5+3 by norm_num]
  apply stride_bound hl hj hd (by norm_num) (fun i => turnZ (f i)) (fun _ => turn_norm _)
  intro y v hv hv'
  let z := fun i : ℕ => (2*p*L^2*v*i:ℤ)
  let g := fun i => f (i+D*L^2*(y+v)) + -f (i+D*L^2*y) - (z i:ℝ)
  have e (i : ℕ) : turnZ (f (i+D*L^2*(y+v))) * cj (turnZ (f (i+D*L^2*y))) = turnZ (g i) := by
    unfold g;rw [← turn_neg,← turn_add,sub_eq_add_neg,turn_add _ (-((z i):ℝ)),turn_neg (z i),turn_int,map_one,mul_one]
  simp_rw [e]
  apply signed_lineAC hn hl J g (a:=2*(D*a-p)*L^2*v)
  · intro i;unfold g z f;push_cast;ring
  · rw [abs_mul,abs_mul,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ) ≤ 2),
      abs_of_nonneg (sq_nonneg (L:ℝ)),abs_of_nonneg (show (0:ℝ) ≤ v from Nat.cast_nonneg _)]
    have h : (1:ℝ) ≤ v := by exact_mod_cast hv
    have t := mul_le_mul ha h (by norm_num) (by positivity)
    linarith only [mul_le_mul_of_nonneg_right t (sq_nonneg (L:ℝ)),sq_nonneg (L:ℝ)]
  · rw [abs_mul,abs_mul,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ) ≤ 2),
      abs_of_nonneg (sq_nonneg (L:ℝ)),abs_of_nonneg (show (0:ℝ) ≤ v from Nat.cast_nonneg _)]
    have h : (v:ℝ) ≤ L^2 := by exact_mod_cast hv'
    linarith only [hu,mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ |D*a-p| *L^2)]

end Mid
end Cost
end
end AuxNiceness.C3

/- NoSmallAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem no_smallAC {r e : ℕ} (hw : W=2^e) (ht : T=2^r) (h : A*T ∣ W)
    {a : ℤ} (ha : ¬ (A:ℤ) ∣ a) {m : ℕ} (mp : 0<m) (mu : m<T) :
    ¬ (W:ℤ) ∣ a*m := by
  intro k
  have t := drop_shift hw ht (fun d => (Nat.le_of_dvd mp d).not_gt mu) k
  have l : (A:ℤ)*T ∣ a*T := dvd_trans (by exact_mod_cast h : (A:ℤ)*T ∣ (W:ℤ)) t
  obtain ⟨k,hk⟩ := l
  apply ha;refine ⟨k,?_⟩
  apply mul_right_cancel₀ (by exact_mod_cast (mp.trans mu).ne' : (T:ℤ) ≠ 0)
  rw [hk];ring

theorem nonzeroAC (wp : 0<W) (m : ℕ) (a p : ℤ) (h : ¬ (W:ℤ) ∣ a*m) :
    1 ≤ |m*((a:ℝ)/W)-p| * W := by
  have z : a*m-p*W ≠ 0 := by
    intro e;apply h;exact ⟨p,by rw [mul_comm (W:ℤ)];exact sub_eq_zero.mp e⟩
  have u : (1:ℤ) ≤ |a*m-p*W| := by have := abs_pos.mpr z;omega
  have e : |m*((a:ℝ)/W)-p| * W = |(a:ℝ)*m-p*W| := by
    conv_lhs => rhs;rw [← abs_of_pos (by positivity : 0 < (W:ℝ))]
    rw [← abs_mul];congr 1;field_simp
  rw [e];exact_mod_cast u

end Mid
end Cost
end
end AuxNiceness.C3

/- SlopeAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

structure BoxAC (W A L : ℕ) : Prop where
  lp : 0<L
  room : 24*L^9 ≤ W
  powers : ∃ e r : ℕ, W=2^e ∧ 4*L^4 < 2^r ∧ A*2^r ∣ W

theorem rationalAC (s : BoxAC W A L) (hk : K ≤ W)
    {a : ℤ} (ha : ¬ (A:ℤ) ∣ a) (b c : ℝ) :
    ‖∑ i ∈ range K, turnZ (a/(W:ℝ)*i^2+b*i+c)‖ ≤ 8*W/(L:ℝ) := by
  have lp := s.lp
  have wp : 0<W := lt_of_lt_of_le (by positivity) s.room
  obtain ⟨e,r,hw,hr,hd⟩ := s.powers
  obtain ⟨m,mp,mu,p,h⟩ := dirichletAB (by positivity : 0<4*L^4) (a/(W:ℝ))
  have ne := no_smallAC hw rfl hd ha mp (mu.trans_lt hr)
  have t : 6*(m*L^2)*L^3 ≤ W := by
    apply le_trans _ s.room
    apply le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left 6 (Nat.mul_le_mul_right (L^2) mu)))
    exact le_of_eq (by ring)
  apply modular_strideAC wp lp hk t _ _ _ p (nonzeroAC wp m a p ne)
  push_cast at h
  rw [le_div_iff₀ (by positivity)] at h
  linarith only [h]

def slopeAC (A W : ℕ) (a : ℤ) (b c : ℝ) (i : ℕ) :=
  (A*a:ℤ)/(W:ℝ)*i^2+b*i+c

theorem slope_testAC (s : BoxAC W A L) (hk : K ≤ W) (hj : 0<J)
    {c : ℕ} (cp : 0<c) (hc : 3*c*J ≤ A) (u v : ℝ) (a : ℤ) (b t : ℝ) :
    ‖weightedAC J K (phaseAC c W u v) (slopeAC A W a b t) -
      ∑ i ∈ range K, turnZ (slopeAC A W a b t i)‖ ≤ J*(8*W/(L:ℝ)) := by
  apply transferAC hj
  intro j h
  by_cases z : j=0
  · simp only [z,Int.cast_zero,zero_mul,zero_add,ite_true,sub_self,norm_zero];positivity
  rw [ite_eq_right z,sub_zero]
  have nz : ¬ (A:ℤ) ∣ 3*(c:ℤ)*j+A*a := by
    intro d
    have l : (A:ℤ) ∣ 3*(c:ℤ)*j := (dvd_add_left (dvd_mul_right _ a)).mp d
    have r := Int.le_of_dvd (abs_pos.mpr (mul_ne_zero
      (by positivity : (3:ℤ)*c ≠ 0) z)) (show (A:ℤ) ∣ |3*(c:ℤ)*j| by rcases le_total 0 (3*(c:ℤ)*j) with y|y;rw [abs_of_nonneg y];exact l;rw [abs_of_nonpos y];exact dvd_neg.mpr l)
    rw [abs_mul,abs_of_nonneg (show (0:ℤ) ≤ 3*c by positivity)] at r
    exact (not_lt_of_ge r) ((mul_lt_mul_of_pos_left h (by positivity)).trans_le (by exact_mod_cast hc))
  apply le_trans _ (rationalAC s hk nz (j*u+b) (j*v+t))
  apply le_of_eq;apply congrArg Norm.norm;apply sum_congr rfl;intro i _
  unfold phaseAC slopeAC;apply congrArg turnZ;push_cast;ring

end Mid
end Cost
end
end AuxNiceness.C3

/- ActualAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable {c : ℕ}
theorem evenAC (J : ℕ) (x : ℝ) : fejAB J (-x) = fejAB J x := by
  simp only [fejAB,mul_neg,turn_neg,← map_sum,RCLike.norm_conj]

theorem actualAC (J A Q W c x : ℕ) (ap : 0<A) (qp : 0<Q) (wp : 0<W) :
    ∃ u v : ℝ, ∀ i : ℕ, fejAB J (deltaAB (A^2*Q*W) (Q*c) (A*i+x)) =
      fejAB J (phaseAC c W u v i) := by
  refine ⟨(6*(x:ℝ)*c+3*Q*(c:ℝ)^2)/(A*W:ℝ),-deltaAB (A^2*Q*W) (Q*c) x,?_⟩
  intro i
  rw [← evenAC J (deltaAB _ _ _)]
  apply congrArg (fejAB J)
  unfold phaseAC deltaAB cubePhaseAB;push_cast;field_simp;ring

def smallAC (J K H : ℕ) (x f : ℕ → ℝ) (a : ℝ) :=
  ∀ d : ℕ, 0<d → d<H → ‖weightedAC J K x (fun i => d*f i)‖ ≤ a

theorem actual_digitAC (s : ReadyAC A Q W J H L c) (qp : 0<P)
    (hk : K ≤ W) (x : ℕ) (r t : ℝ) (a : ℕ)
    (h : (a=2 ∧ (3*c*J+1)*Q ≤ A^2*W) ∨ (a=3 ∧ Q ≤ A^2*W^2)) :
    smallAC J K H (fun i => deltaAB (A^2*P*W) (P*c) (A*i+x))
      (digitAC A Q a r t) (J*(11*W/(L:ℝ))) := by
  have lp : 0<L := by have := s.lp;omega
  obtain ⟨u,v,e⟩ := actualAC J A P W c x s.ap qp (lt_of_lt_of_le (by positivity) s.room)
  intro d dp dh
  simp only [weightedAC,e]
  rcases h with ⟨rfl,l⟩|⟨rfl,l⟩
  · apply (square_digitAC s l hk u v r t dp dh.le).trans
    gcongr;norm_num
  · exact cube_digitAC s l hk u v r t dp dh.le

theorem actual_slopeAC (s : BoxAC W A L) (ap : 0<A) (qp : 0<P) (hk : K ≤ W)
    (hj : 0<J) (cp : 0<c) (hc : 3*c*J ≤ A) (x : ℕ) (a : ℤ) (b t : ℝ) :
    ‖∑ i ∈ range K, ((fejAB J (deltaAB (A^2*P*W) (P*c) (A*i+x)):ℂ)-1)*
      turnZ (slopeAC A W a b t i)‖ ≤ J*(8*W/(L:ℝ)) := by
  have lp := s.lp
  obtain ⟨u,v,e⟩ := actualAC J A P W c x ap qp (lt_of_lt_of_le (by positivity) s.room)
  simp only [e,sub_mul,one_mul,sum_sub_distrib]
  exact slope_testAC s hk hj cp hc u v a b t

end Mid
end Cost
end
end AuxNiceness.C3

/- TranslateAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable {x f : ℕ → ℝ} {a : ℝ}
theorem smallAC.translate (h : smallAC J K H x f a) (t : ℝ) :
    smallAC J K H x (fun i => f i-t) a := by
  intro d hp hu
  have e : weightedAC J K x (fun i => d*(f i-t)) =
      weightedAC J K x (fun i => d*f i)*turnZ (-(d*t)) := by
    unfold weightedAC;rw [sum_mul]
    apply sum_congr rfl;intro i _;dsimp only;rw [mul_sub,sub_eq_add_neg,turn_add,mul_assoc]
  rw [e,norm_mul,turn_norm,mul_one];exact h d hp hu

theorem smallAC.congr (h : smallAC J K H x f a) {g : ℕ → ℝ}
    (e : ∀ i, ∃ p : ℤ, f i=g i+p) : smallAC J K H x g a := by
  intro d hp hu
  have eq (i) : turnZ (d*f i) = turnZ (d*g i) := by
    obtain ⟨p,r⟩ := e i
    rw [r,mul_add,turn_add,show (d:ℝ)*p=((d*p:ℤ):ℝ) by push_cast;rfl,turn_int,mul_one]
  have t := h d hp hu
  simp only [weightedAC,eq] at t;exact t

theorem smooth_slotAC (h : smallAC J K H x f a) (ha : 0 ≤ a) (hp : 0<H)
    (j M : ℕ) (hm : 0<M) :
    |(∑ i ∈ range K, fejAB J (x i)*weight M H j (f i))-
      (∑ i ∈ range K, fejAB J (x i))/M| ≤ H*a/M := by
  have e (i) : weight M H j (f i) = fejAB H (f i-j/(M:ℝ))/M := by
    rw [← evenAC,neg_sub,fejAB,weight,ray]
    ring
  simp_rw [e,← mul_div_assoc]
  have t := doubleAC (fun i => fejAB J (x i)) hp (fun i => f i-j/(M:ℝ)) K ha
    (h.translate (j/(M:ℝ)))
  rw [show ∀ F : ℕ → ℝ, (∑ i ∈ range K, F i/M) = (∑ i ∈ range K, F i)/M by
    intro F;simp only [div_eq_mul_inv,← sum_mul],← sub_div,abs_div,abs_of_pos (by positivity : 0 < (M:ℝ))]
  exact div_le_div_of_nonneg_right t (by positivity)

end Mid
end Cost
end
end AuxNiceness.C3

/- CoverAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def coverAC (M : ℕ) (l h : ℕ) := (range (min M l)) ∪ Ico h M

theorem rotate_realAC (hm : 0<M) {n : ℕ} (hn : n<M) (f : ℕ → ℝ) :
    ∑ i ∈ range M, f ((n+i)%M) = ∑ i ∈ range M, f i := by
  simpa only [Complex.re_sum,Complex.ofReal_re] using
    congrArg Complex.re (rotate_sum hm hn (fun i => (f i:ℂ)))

theorem wrapAC {n i : ℕ} (hn : n<M) (hi : i<M) :
    (n+i)%M=if n+i<M then n+i else n+i-M := by
  split
  · exact Nat.mod_eq_of_lt (by omega)
  · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)]

theorem cover_boundAC (hp : 0<H) (hu : H ≤ M) (rp : 0<R)
    {n : ℕ} (hn : n<M) {I : Finset ℕ} (sub : I ⊆ range M)
    (h : ∀ i<M, min i (M-i) ≤ R → (n+i)%M ∈ I) :
    1 ≤ (∑ j ∈ I, weight M H j (n/(M:ℝ))) + 48*(M:ℝ)/(R*H) := by
  have hm := hp.trans_le hu
  let g := fun j => if j ∈ I then weight M H j (n/(M:ℝ)) else 0
  have eq : ∑ j ∈ I, weight M H j (n/(M:ℝ)) = ∑ i ∈ range M, g ((n+i)%M) := by
    rw [rotate_realAC hm hn];unfold g;rw [← sum_filter,filter_mem_eq_inter,inter_eq_right.mpr sub]
  rw [eq,← kernel_sum hm hu hp]
  apply le_trans _ (add_le_add le_rfl (far_budget hm hp rp))
  rw [← sum_add_distrib];apply sum_le_sum;intro i hi
  unfold g farK
  by_cases l : min i (M-i) ≤ R
  · rw [ite_eq_left (h i (mem_range.mp hi) l),shift_weight hm H,ite_eq_right (not_lt.mpr l),add_zero]
  rw [ite_eq_left (not_le.mp l)]
  apply le_add_of_nonneg_left
  split
  · unfold weight;positivity
  · exact le_rfl

theorem cover_propsAC (M l h : ℕ) :
    coverAC M l h ⊆ range M ∧ (coverAC M l h).card ≤ l+(M-h) := by
  constructor
  · intro i hi;simp only [coverAC,mem_union,mem_Ico,mem_range] at hi ⊢;omega
  · apply (card_union_le _ _).trans;rw [card_range,Nat.card_Ico];omega

end Mid
end Cost
end
end AuxNiceness.C3

/- CapAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {x : ℕ → ℝ} {n : ℕ → ℕ} {a : ℝ}

def massAC (J K : ℕ) (x : ℕ → ℝ) := ∑ i ∈ range K, fejAB J (x i)
def errorAC (M H R : ℕ) (a m : ℝ) :=
  H*a + (2*R/(M:ℝ)+48*M/(R*(H:ℝ)))*m

theorem cover_sumAC (hp : 0<H) (hu : H ≤ M) (rp : 0<R) (ha : 0≤a)
    (h : smallAC J K H x (fun i => n i/(M:ℝ)) a)
    (hn : ∀ i, n i<M) (I U : Finset ℕ) (hi : I ⊆ range K) (hs : U ⊆ range M)
    (l : ℕ) (hc : U.card ≤ l+2*R)
    (ht : ∀ i ∈ I, ∀ j<M, min j (M-j) ≤ R → (n i+j)%M ∈ U) :
    ∑ i ∈ I, fejAB J (x i) ≤ l/(M:ℝ)*massAC J K x+errorAC M H R a (massAC J K x) := by
  have mp := hp.trans_le hu
  let t := 48*(M:ℝ)/(R*H)
  let w := fun i => fejAB J (x i)
  let b := fun i j => weight M H j (n i/(M:ℝ))
  have c (i) (hi' : i ∈ I) :
      w i ≤ (∑ j ∈ U, w i*b i j)+t*w i := by
    rw [← mul_sum,mul_comm t,← mul_add]
    exact le_mul_of_one_le_right (fej_posAB _ _) (cover_boundAC hp hu rp (hn i) hs (ht i hi'))
  apply (sum_le_sum c).trans
  have v : 0 ≤ t := by unfold t;positivity
  apply (sum_le_sum_of_subset_of_nonneg hi (fun i _ _ => add_nonneg
    (sum_nonneg (fun j _ => mul_nonneg (fej_posAB _ _) (by unfold b weight;positivity)))
    (mul_nonneg v (fej_posAB _ _)))).trans
  rw [sum_add_distrib,sum_comm,← mul_sum]
  let m := massAC J K x
  have z : 0≤m := sum_nonneg fun _ _ => fej_posAB _ _
  have d (j : ℕ) (_ : j ∈ U) : ∑ i ∈ range K, w i*b i j ≤ m/M+H*a/M := by
    have u := (abs_le.mp (smooth_slotAC h ha hp j M mp)).2
    exact sub_le_iff_le_add'.mp u
  apply (add_le_add (sum_le_sum d) le_rfl).trans
  rw [sum_const,nsmul_eq_mul,mul_add]
  have h₁ : (U.card:ℝ) ≤ l+2*(R:ℝ) := by exact_mod_cast hc
  have h₂ : (U.card:ℝ) ≤ M := by exact_mod_cast ((card_le_card hs).trans (card_range _).le)
  apply (add_le_add (add_le_add (mul_le_mul_of_nonneg_right h₁ (by positivity : 0 ≤ m/M))
    (mul_le_mul_of_nonneg_right h₂ (by positivity : 0 ≤ H*a/M))) le_rfl).trans
  change (l+2*(R:ℝ))*(m/M)+M*(H*a/M)+t*m ≤ l/(M:ℝ)*m+errorAC M H R a m
  exact le_of_eq (by unfold errorAC t;field_simp;ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- IntervalAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {x : ℕ → ℝ} {n : ℕ → ℕ} {a : ℝ}

def prefixAC (J K : ℕ) (x : ℕ → ℝ) (n : ℕ → ℕ) (l : ℕ) :=
  ∑ i ∈ (range K).filter (fun i => n i<l), fejAB J (x i)

theorem prefix_boundAC (hp : 0<H) (hu : H ≤ M) (rp : 0<R) (ha : 0≤a)
    (h : smallAC J K H x (fun i => n i/(M:ℝ)) a)
    (hn : ∀ i, n i<M) (l : ℕ) (hl : l≤M) :
    |prefixAC J K x n l-l/(M:ℝ)*massAC J K x| ≤ errorAC M H R a (massAC J K x) := by
  have hm := hp.trans_le hu
  have a₁ : prefixAC J K x n l ≤ l/(M:ℝ)*massAC J K x+errorAC M H R a (massAC J K x) := by
    obtain ⟨hs,hc⟩ := cover_propsAC M (l+R) (M-R)
    apply cover_sumAC hp hu rp ha h hn _ _ (filter_subset _ _) hs l (by omega)
    intro i hi j hj hv
    have := (mem_filter.mp hi).2
    have nh := hn i
    rw [wrapAC (hn i) hj]
    simp only [coverAC,mem_union,mem_range,mem_Ico]
    split <;> omega
  obtain ⟨hs,hc⟩ := cover_propsAC M R (l-R)
  let I := (range K).filter (fun i => ¬ n i<l)
  have a₂ := cover_sumAC hp hu rp ha h hn I _ (filter_subset _ _) hs (M-l) (by omega) (by
    intro i hi j hj hv
    have := (mem_filter.mp hi).2
    have nh := hn i
    rw [wrapAC (hn i) hj]
    simp only [coverAC,mem_union,mem_range,mem_Ico]
    split <;> omega)
  have e : prefixAC J K x n l + ∑ i ∈ I, fejAB J (x i) = massAC J K x :=
    sum_filter_add_sum_filter_not _ _ _
  rw [Nat.cast_sub hl,sub_div,div_self (by positivity)] at a₂
  exact abs_le.mpr (by constructor <;> linarith)

def countAC (J K : ℕ) (x : ℕ → ℝ) (n : ℕ → ℕ) (l r : ℕ) :=
  ∑ i ∈ (range K).filter (fun i => l ≤ n i ∧ n i<r), fejAB J (x i)

theorem intervalAC (hp : 0<H) (hu : H ≤ M) (rp : 0<R) (ha : 0≤a)
    (h : smallAC J K H x (fun i => n i/(M:ℝ)) a)
    (hn : ∀ i, n i<M) (l r : ℕ) (hl : l ≤ r) (hr : r≤M) :
    |countAC J K x n l r-((r-l:ℕ):ℝ)/M*massAC J K x| ≤
      2*errorAC M H R a (massAC J K x) := by
  have eq : countAC J K x n l r = prefixAC J K x n r - prefixAC J K x n l := by
    simp only [countAC,prefixAC,sum_filter,← sum_sub_distrib]
    apply sum_congr rfl;intro i _
    split_ifs <;> simp_all <;> omega
  rw [eq,Nat.cast_sub hl,sub_div,sub_mul]
  have a1 := abs_le.mp (prefix_boundAC hp hu rp ha h hn l (hl.trans hr))
  have a2 := abs_le.mp (prefix_boundAC hp hu rp ha h hn r hr)
  exact abs_le.mpr (by constructor <;> linarith)

end Mid
end Cost
end
end AuxNiceness.C3

/- GridAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def residueAC (A Q a : ℕ) (r : ℤ) (i : ℕ) := (((A*i+r:ℤ)^a)%Q).toNat

theorem residue_ltAC (qp : 0<Q) (A a : ℕ) (r : ℤ) (i : ℕ) : residueAC A Q a r i < Q := by
  have h := Int.emod_lt_of_pos ((A*i+r:ℤ)^a) (by exact_mod_cast qp : 0<(Q:ℤ))
  unfold residueAC;omega

theorem residue_eqAC (qp : 0<Q) (A a : ℕ) (r : ℤ) (i : ℕ) :
    ∃ p : ℤ, digitAC A Q a r 0 i = (residueAC A Q a r i:ℝ)/Q+p := by
  let z := (A*i+r:ℤ)^a
  refine ⟨z/Q,?_⟩
  have e : (residueAC A Q a r i:ℝ)+(Q:ℝ)*((z/Q:ℤ):ℝ) = (z:ℝ) := by
    have u : (residueAC A Q a r i:ℤ)+(Q:ℤ)*(z/Q)=z := by
      change ((z%Q).toNat:ℤ)+(Q:ℤ)*(z/Q)=z
      rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast qp.ne'))]
      exact Int.emod_add_mul_ediv _ _
    exact_mod_cast u
  have t : (z:ℝ) = ((A:ℝ)*i+r)^a := by unfold z;push_cast;rfl
  rw [digitAC,add_zero,← t]
  field_simp;linarith

variable {c : ℕ}
def diffAC (A P W c x i : ℕ) := deltaAB (A^2*P*W) (P*c) (A*i+x)

theorem digit_intervalAC (s : ReadyAC A Q W J H L c) (pp : 0<P)
    (hk : K ≤ W) (x : ℕ) (r : ℤ) (a : ℕ)
    (h : (a=2 ∧ (3*c*J+1)*Q ≤ A^2*W) ∨ (a=3 ∧ Q ≤ A^2*W^2))
    (hp : H ≤ Q) (rp : 0<R) (l u : ℕ) (hl : l≤u) (hu : u≤Q) :
    let f := diffAC A P W c x
    |countAC J K f (residueAC A Q a r) l u - ((u-l:ℕ):ℝ)/Q*massAC J K f| ≤
      2*errorAC Q H R (J*(11*W/(L:ℝ))) (massAC J K f) := by
  have m := (actual_digitAC s pp hk x r 0 a h).congr (residue_eqAC s.qp A a r)
  exact intervalAC s.hp hp rp (by positivity) m (residue_ltAC s.qp A a r) l u hl hu

end Mid
end Cost
end
end AuxNiceness.C3

/- RatesAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem error_rateAC (ht : 32 ≤ T) (th : T^2 ≤ H) (hq : H ≤ Q)
    (hl : 11*J*H*T ≤ L) (_jp : 0<J) (lp : 0<L)
    {m : ℝ} (mp : 0≤m) (mu : m ≤ 2*W) :
    errorAC Q H (radiusW Q T) (J*(11*W/(L:ℝ))) m ≤ 6150*(W:ℝ)/T := by
  let r := radiusW Q T
  obtain ⟨rp,_,a,b⟩ := radius_bounds ht (th.trans hq)
  have tp : 0<T := by omega
  have hp : 0<H := lt_of_lt_of_le (by positivity) th
  have qp := hp.trans_le hq
  have z : 48*(Q:ℝ)/(r*H) ≤ 3072/(T:ℝ) := by
    apply le_trans _ (tail_rate tp rp (by decide : 0<1) b)
    simp only [one_mul,mul_one,Nat.cast_pow]
    gcongr
    exact_mod_cast th
  have u : 2*(r:ℝ)/Q ≤ 1/(T:ℝ) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have v : 32*(T:ℝ)*r ≤ Q := by exact_mod_cast a
    linarith [show 0 ≤ (T:ℝ)*r by positivity]
  have v : H*(J*(11*W/(L:ℝ))) ≤ (W:ℝ)/T := by
    rw [← mul_div_assoc,← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity)]
    have j : 11*(J:ℝ)*H*T ≤ L := by exact_mod_cast hl
    linarith only [mul_le_mul_of_nonneg_left j (Nat.cast_nonneg W)]
  unfold errorAC
  apply (add_le_add v (mul_le_mul (add_le_add u z) mu mp (by positivity))).trans
  field_simp;linarith

theorem section12_intervalAC {c : ℕ} (s : ReadyAC A Q W J H L c) (pp : 0<P)
    (cp : 0<c) (hr : 36*J*c*L^10 ≤ W)
    (ht : 32 ≤ T) (th : T^2 ≤ H) (hq : H ≤ Q) (hl : 11*J*H*T ≤ L)
    (hk : K ≤ W) (x : ℕ) (r : ℤ) (a : ℕ)
    (h : (a=2 ∧ (3*c*J+1)*Q ≤ A^2*W) ∨ (a=3 ∧ Q ≤ A^2*W^2))
    (l u : ℕ) (hlu : l≤u) (hu : u≤Q) :
    |countAC J K (diffAC A P W c x) (residueAC A Q a r) l u -
      ((u-l:ℕ):ℝ)/Q*K| ≤ 12301*(W:ℝ)/T := by
  let f := diffAC A P W c x
  have lp : 0<L := by have := s.lp;omega
  have tp : 0<T := by omega
  have v : 8*J*T ≤ L := by
    apply le_trans _ hl
    exact Nat.mul_le_mul_right _ ((Nat.mul_le_mul_right _ (by decide : 8≤11)).trans (Nat.le_mul_of_pos_right _ s.hp))
  have b : |massAC J K f-K| ≤ (W:ℝ)/T := by
    apply (quadratic_massAB cp s.ap pp s.jp s.lp s.room hk hr rfl x).trans
    rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right (by exact_mod_cast v : 8*(J:ℝ)*T ≤ L) (Nat.cast_nonneg W)]
  have m : massAC J K f ≤ 2*W := by
    have e : (W:ℝ)/T ≤ W := div_le_self (by positivity) (by exact_mod_cast tp)
    linarith [(abs_le.mp b).2,(by exact_mod_cast hk : (K:ℝ) ≤ W)]
  have d := error_rateAC ht th hq hl s.jp lp (sum_nonneg fun i _ => fej_posAB _ _) m
  have rp := (radius_bounds ht (th.trans hq)).1
  have a₁ := digit_intervalAC s pp hk x r a h hq rp l u hlu hu
  have r1 : ((u-l:ℕ):ℝ)/Q ≤ 1 := div_le_one_of_le₀
    (by exact_mod_cast ((Nat.sub_le u l).trans hu)) (by positivity)
  have e := (mul_le_of_le_one_left (abs_nonneg (massAC J K f-K)) r1).trans b
  rw [← abs_of_nonneg (show 0 ≤ ((u-l:ℕ):ℝ)/Q by positivity),← abs_mul] at e
  unfold f at *
  simp only [massAC,div_eq_mul_inv] at a₁ e d ⊢
  apply abs_le.mpr
  constructor <;> linarith only [d,abs_le.mp a₁,abs_le.mp e]

end Mid
end Cost
end
end AuxNiceness.C3

/- ScaleAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable {c : ℕ}
structure ScaleAC (R W L J c : ℕ) : Prop where
  base : 36≤R
  depth : R^430 ≤ L
  room : L^16 ≤ W
  jp : 0<J
  cp : 0<c
  j : J≤R^5
  shift : c≤R^17

set_option exponentiation.threshold 512 in
theorem ScaleAC.le (s : ScaleAC R W L J c) {i : ℕ} (h : i≤430) : R^i ≤ L :=
  (Nat.pow_le_pow_right (by have := s.base;omega) h).trans s.depth

theorem ScaleAC.aux (s : ScaleAC R W L J c) : 0<R ∧ R≤L ∧ 36≤L ∧ L≤W := by
  have b := s.base
  have l : R≤L := by simpa using s.le (by decide : 1≤430)
  exact ⟨by omega,l,by omega,(Nat.le_self_pow (by decide : 16 ≠ 0) L).trans s.room⟩

theorem ScaleAC.ready (s : ScaleAC R W L J c) (q : W≤Q) :
    ReadyAC (R^42) Q W J (R^300) L c := by
  obtain ⟨r,_,l,w⟩ := s.aux
  have lp : 0<L := by omega
  refine ⟨by omega,s.jp,by omega,by positivity,by positivity,s.room,?_⟩
  apply le_trans _ (s.room.trans q)
  have h : 24*R^300*(R^42)^3 ≤ L := by
    apply le_trans _ (s.le (by decide : 427≤430))
    apply (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (le_trans (by decide : 24≤36) s.base))).trans
    exact le_of_eq (by ring)
  apply (Nat.mul_le_mul_right _ h).trans
  rw [← pow_succ'];exact Nat.pow_le_pow_right lp (by decide)

theorem ScaleAC.shift_cap (s : ScaleAC R W L J c) :
    3*c*J+1 ≤ R^40 := by
  have b := s.base
  have r : 0<R := by omega
  have a : 4*c*J ≤ R^40 := by
    calc
      _ ≤ R*R^17*R^5 := Nat.mul_le_mul (Nat.mul_le_mul (by omega) s.shift) s.j
      _ = R^23 := by ring
      _ ≤ _ := Nat.pow_le_pow_right r (by decide)
  have h := Nat.mul_pos s.cp s.jp
  linarith

theorem ScaleAC.mass (s : ScaleAC R W L J c) : 36*J*c*L^10 ≤ W := by
  obtain ⟨r,_,l,_⟩ := s.aux
  have h : 36*J*c ≤ L := by
    apply (Nat.mul_le_mul (Nat.mul_le_mul s.base s.j) s.shift).trans
    rw [show R*R^5*R^17=R^23 by ring];exact s.le (by decide)
  apply (Nat.mul_le_mul_right _ h).trans
  rw [← pow_succ'];exact (Nat.pow_le_pow_right (by omega : 0<L) (by decide : 11≤16)).trans s.room

theorem ScaleAC.freq (s : ScaleAC R W L J c) : 11*J*R^300*R^120 ≤ L := by
  apply le_trans _ (s.le (by decide : 426≤430))
  apply (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul
    (le_trans (by decide : 11≤36) s.base) s.j))).trans
  exact le_of_eq (by ring)

theorem ScaleAC.box (s : ScaleAC R W L J c) {i j u : ℕ} (ru : R=2^u) (wi : W=2^i) (lj : L=2^j) :
    BoxAC W (R^42) L := by
  obtain ⟨_,_,l,_⟩ := s.aux
  have lp : 0<L := by omega
  refine ⟨lp,?_,i,j*5,wi,?_,?_⟩
  · apply le_trans _ s.room
    apply (Nat.mul_le_mul_right _ (by omega : 24≤L)).trans
    rw [← pow_succ'];exact Nat.pow_le_pow_right lp (by decide)
  · rw [pow_mul,← lj,pow_succ' L 4]
    exact Nat.mul_lt_mul_of_pos_right (by omega) (by positivity)
  · rw [pow_mul,← lj]
    have h : L^6 ≤ W := (Nat.pow_le_pow_right lp (by decide : 6≤16)).trans s.room
    have t : R^42 ∣ L := by
      have a := s.le (by decide : 42≤430)
      rw [ru,lj,← pow_mul] at a ⊢
      exact pow_dvd_pow _ ((Nat.pow_le_pow_iff_right (by decide : 1<2)).mp a)
    exact dvd_trans (mul_dvd_mul t (dvd_refl _)) (by
      rw [← pow_succ',wi,lj,← pow_mul]
      rw [wi,lj,← pow_mul] at h
      exact pow_dvd_pow _ ((Nat.pow_le_pow_iff_right (by decide : 1<2)).mp h))

end Mid
end Cost
end
end AuxNiceness.C3

/- ApplicationAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable {c : ℕ}
theorem ScaleAC.valid (s : ScaleAC R W L J c) (a : ℕ)
    (h : (a=2 ∧ Q ≤ W*R^44) ∨ (a=3 ∧ Q ≤ (R^42*W)^2)) :
    (a=2 ∧ (3*c*J+1)*Q ≤ (R^42)^2*W) ∨ (a=3 ∧ Q ≤ (R^42)^2*W^2) := by
  rcases h with ⟨e,b⟩|⟨e,b⟩
  · exact Or.inl ⟨e,(Nat.mul_le_mul s.shift_cap b).trans (le_of_eq (by ring))⟩
  · rw [mul_pow] at b;exact Or.inr ⟨e,b⟩

set_option exponentiation.threshold 512 in
theorem distributionAC (s : ScaleAC R W L J c) (pp : 0<P)
    (q : W≤Q) (a : ℕ)
    (h : (a=2 ∧ Q ≤ W*R^44) ∨ (a=3 ∧ Q ≤ (R^42*W)^2))
    (hk : K ≤ W) (x : ℕ) (r : ℤ) (l u : ℕ) (hlu : l≤u) (hu : u≤Q) :
    |countAC J K (diffAC (R^42) P W c x) (residueAC (R^42) Q a r) l u -
      ((u-l:ℕ):ℝ)/Q*K| ≤ 12301*(W:ℝ)/(R:ℝ)^120 := by
  have rp := s.aux.1
  have ht : 32 ≤ R^120 := (le_trans (by decide : 32≤36) s.base).trans (Nat.le_self_pow (by decide) R)
  have th : (R^120)^2 ≤ R^300 := by rw [← pow_mul];exact Nat.pow_le_pow_right rp (by decide)
  have hq := (s.le (by decide : 300≤430)).trans (s.aux.2.2.2.trans q)
  simpa only [Nat.cast_pow] using section12_intervalAC (s.ready q) pp s.cp s.mass ht th hq s.freq
    hk x r a (s.valid a h) l u hlu hu

theorem edgeAC (s : ScaleAC R W L J c) (pp : 0<P)
    (q : W≤Q) (a : ℕ)
    (h : (a=2 ∧ Q ≤ W*R^44) ∨ (a=3 ∧ Q ≤ (R^42*W)^2))
    (hk : K ≤ W) (x : ℕ) (r t : ℝ)
    (hp : 0<H) (hu : H ≤ R^300)
    (I : Finset ℕ) (hi : I ⊆ range K)
    (near : ∀ i ∈ I, ∃ p : ℤ, 32*H*|digitAC (R^42) Q a r t i-p| ≤ 1) :
    ∑ i ∈ I, fejAB J (diffAC (R^42) P W c x i) ≤ 12*(W:ℝ)/H := by
  have b := s.ready q
  have lp : 0<L := by have := b.lp;omega
  have g := actual_digitAC b pp hk x r t a (s.valid a h)
  have m := boundaryAC hp _ _ _ _ (by positivity : 0 ≤ (J:ℝ)*(11*W/(L:ℝ)))
    (fun d dp dh => g d dp (dh.trans_le hu)) I hi near
  have le : 11*J*H ≤ L := by
    apply le_trans _ s.freq
    apply le_trans (Nat.mul_le_mul_left (11*J) hu)
    exact Nat.le_mul_of_pos_right _ (pow_pos s.aux.1 _)
  have f : H*(J*(11*W/(L:ℝ))) ≤ W := by
    rw [← mul_div_assoc,← mul_div_assoc,div_le_iff₀ (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right (by exact_mod_cast le : 11*(J:ℝ)*H ≤ L) (Nat.cast_nonneg W)]
  have l : 8*J ≤ L := (Nat.mul_le_mul_right _ (by decide : 8≤11)).trans
    ((Nat.le_mul_of_pos_right _ hp).trans le)
  have z := quadratic_massAB s.cp b.ap pp s.jp b.lp s.room hk s.mass rfl x
  have u : J*(8*(W:ℝ)/L) ≤ W := by
    rw [← mul_div_assoc,div_le_iff₀ (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right (by exact_mod_cast l : 8*(J:ℝ) ≤ L) (Nat.cast_nonneg W)]
  apply m.trans;apply div_le_div_of_nonneg_right _ (by positivity)
  linarith only [u,(abs_le.mp z).2,f,(by exact_mod_cast hk : (K:ℝ) ≤ W)]

end Mid
end Cost
end
end AuxNiceness.C3

/- RemoveAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def polyAC (A W x : ℕ) (a : ℤ) (b t : ℝ) (i : ℕ) :=
  (a:ℝ)/(A*W:ℝ)*((A:ℝ)*i+x)^2 + b*(A*i+x:ℝ)+t

theorem poly_testAC {c : ℕ} (s : BoxAC W A L) (ap : 0<A) (qp : 0<P) (hk : K ≤ W)
    (hj : 0<J) (cp : 0<c) (hc : 3*c*J ≤ A) (x : ℕ) (a : ℤ) (b t : ℝ) :
    ‖∑ i ∈ range K, ((fejAB J (diffAC A P W c x i):ℂ)-1)*
      turnZ (polyAC A W x a b t i)‖ ≤ J*(8*W/(L:ℝ)) := by
  have lp := s.lp
  have wp : 0<W := lt_of_lt_of_le (by positivity) s.room
  have e (i) : polyAC A W x a b t i =
      slopeAC A W a (2*(a:ℝ)*(x:ℝ)/W+b*A) ((a:ℝ)/(A*W:ℝ)*(x:ℝ)^2+b*x+t) i := by
    unfold polyAC slopeAC;push_cast;field_simp;ring
  simp_rw [e]
  exact actual_slopeAC s ap qp hk hj cp hc x a _ _

theorem slope_seriesAC {c u j e : ℕ} (s : ScaleAC R W L J c) (ru : R=2^u)
    (we : W=2^e) (lj : L=2^j) (pp : 0<P) (hk : K≤W) (x : ℕ)
    {ι : Type} (I : Finset ι) (coeff : ι → ℂ) (a : ι → ℤ) (b t : ι → ℝ) :
    ‖∑ i ∈ range K, ((fejAB J (diffAC (R^42) P W c x i):ℂ)-1)*
        ∑ l ∈ I, coeff l * turnZ (polyAC (R^42) W x (a l) (b l) (t l) i)‖ ≤
        (∑ l ∈ I, ‖coeff l‖)*(J*(8*W/(L:ℝ))) := by
  have rp := s.aux.1
  have l : 3*c*J ≤ R^42 := (Nat.le_succ _).trans
    (s.shift_cap.trans (Nat.pow_le_pow_right rp (by decide)))
  simp only [mul_sum]
  rw [sum_comm,sum_mul]
  apply (norm_sum_le _ _).trans
  apply sum_le_sum;intro q _
  simp_rw [mul_left_comm _ (coeff q),← mul_sum]
  rw [norm_mul]
  exact mul_le_mul_of_nonneg_left (poly_testAC (s.box ru we lj) (by positivity) pp hk
    s.jp s.cp l x _ _ _) (norm_nonneg _)

end Mid
end Cost
end
end AuxNiceness.C3

/- DirAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def dirAC (J : ℕ) (x : ℝ) := ‖∑ i ∈ range J, turnZ (i*x)‖

theorem dir_capAC (J : ℕ) (x : ℝ) : dirAC J x ≤ J := by
  apply (norm_sum_le _ _).trans;simp [turn_norm]

theorem dir_nearAC (J : ℕ) (x : ℝ) : ∃ p : ℤ, dirAC J x*|x-p| ≤ 5 := by
  let m := ⌊x⌋
  have l : (m:ℝ) ≤ x := Int.floor_le _
  have u : x < (m:ℝ)+1 := Int.lt_floor_add_one _
  let a := min (x-m) (m+1-x:ℝ)
  have p : 0≤a := le_min (by linarith) (by linarith)
  have e : dirAC J x*a ≤ 5 := by
    rcases p.eq_or_lt with z|z
    · rw [← z,mul_zero];norm_num
    have h₁ : a ≤ x-m := min_le_left _ _
    have h₂ : a ≤ m+1-x := min_le_right _ _
    cases J with
    | zero => simp [dirAC]
    | succ j =>
      unfold dirAC
      rw [show range (j+1)=Icc 0 j by ext;simp]
      have b (i : ℕ) : ((i+1:ℕ):ℝ)*x-i*x=x := by push_cast;ring
      have h := first_difference (fun i => i*x) m z (Nat.zero_le j)
        (fun i _ => by rw [b];constructor <;> linarith)
        (fun _ _ => by rw [b,b])
      apply (mul_le_mul_of_nonneg_right h p).trans
      rw [add_mul,div_mul_cancel₀ _ z.ne'];linarith
  rcases min_choice (x-m) (m+1-x:ℝ) with h|h
  · refine ⟨m,?_⟩;rw [abs_of_nonneg (by linarith),← h];exact e
  · refine ⟨m+1,?_⟩
    rw [Int.cast_add,Int.cast_one,abs_of_nonpos (by linarith),neg_sub,← h];exact e

theorem choose_twoAC {v : ℝ} (h : 160 ≤ v) :
    ∃ k : ℕ, 160*(2:ℝ)^k ≤ v ∧ v ≤ 320*(2:ℝ)^k := by
  have e : ∃ k : ℕ, v < 160*(2:ℝ)^k := by
    obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt (v/160) (by norm_num : (1:ℝ)<2)
    exact ⟨k,by linarith⟩
  have u := Nat.find_spec e
  have p : Nat.find e ≠ 0 := by intro z;rw [z,pow_zero] at u;linarith
  refine ⟨Nat.find e-1,le_of_not_gt (Nat.find_min e (by omega : Nat.find e-1<Nat.find e)),?_⟩
  have r : (2:ℝ)^Nat.find e=(2:ℝ)^(Nat.find e-1)*2 := by rw [← pow_succ,Nat.sub_add_cancel (by omega)]
  rw [r] at u;linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- DyadicAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def levelsAC (J s : ℕ) := (range (s+1)).filter (fun k => 2^k ≤ J)

theorem dir_majorAC {s : ℕ} (hj : 0<J) (hs : J ≤ 2^s) (x : ℝ) :
    dirAC J x ≤ 1280*∑ k ∈ levelsAC J s, fejAB (2^k) x := by
  have one (k : ℕ) (hk : 2^k ≤ J) :
      fejAB (2^k) x ≤ ∑ i ∈ levelsAC J s, fejAB (2^i) x := by
    have a := (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp (hk.trans hs)
    exact single_le_sum (f:=fun i => fejAB (2^i) x) (fun _ _ => fej_posAB _ _)
      (show k ∈ levelsAC J s from mem_filter.mpr ⟨mem_range.mpr (by omega),hk⟩)
  rcases le_total (dirAC J x) 160 with h|h
  · have e := one 0 (by rw [pow_zero];omega)
    have z : fejAB (2^0) x = 1 := by simp [fejAB,turnZ]
    linarith
  obtain ⟨k,a,b⟩ := choose_twoAC h
  obtain ⟨p,d⟩ := dir_nearAC J x
  have m : 2^k ≤ J := by
    have t := dir_capAC J x
    exact_mod_cast (show (2:ℝ)^k ≤ J by linarith [show 0<(2:ℝ)^k by positivity])
  have q : 32*((2^k:ℕ):ℝ)*|x-p| ≤ 1 := by
    push_cast
    linarith only [d,mul_le_mul_of_nonneg_right a (abs_nonneg (x-p))]
  have u := nearAC (by positivity : 0<(2:ℕ)^k) (x:=x) ⟨p,q⟩
  rw [Nat.cast_pow,Nat.cast_ofNat] at u
  linarith only [b,u,one k m]

theorem dir_sumAC {s : ℕ} (hj : 0<J) (hs : J ≤ 2^s) (I : Finset ℕ)
    (x g : ℕ → ℝ) (hg : ∀ i ∈ I, 0 ≤ g i) {C : ℝ} (hc : 0 ≤ C)
    (h : ∀ j, 0<j → j≤J → ∑ i ∈ I, g i*fejAB j (x i) ≤ C) :
    ∑ i ∈ I, g i*dirAC J (x i) ≤ 1280*(s+1:ℝ)*C := by
  apply (sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left (dir_majorAC hj hs (x i)) (hg i hi))).trans
  simp only [mul_left_comm (g _) 1280,← mul_sum]
  have t : ∑ i ∈ I, g i * ∑ k ∈ levelsAC J s, fejAB (2^k) (x i) ≤ (s+1:ℝ)*C := by
    simp_rw [mul_sum]
    rw [sum_comm]
    apply (sum_le_sum (fun k hk => h (2^k) (by positivity) (mem_filter.mp hk).2)).trans
    rw [sum_const,nsmul_eq_mul]
    apply mul_le_mul_of_nonneg_right _ hc
    exact_mod_cast ((card_filter_le _ _).trans (card_range _).le : (levelsAC J s).card ≤ s+1)
  rw [mul_assoc];exact mul_le_mul_of_nonneg_left t (by norm_num)

end Mid
end Cost
end
end AuxNiceness.C3

/- FinalAC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable {c : ℕ}
theorem distribution_intervalAC (s : ScaleAC R W L J c) (pp : 0<P)
    (q : W≤Q) (a : ℕ)
    (h : (a=2 ∧ Q ≤ W*R^44) ∨ (a=3 ∧ Q ≤ (R^42*W)^2))
    (x : ℕ) (r : ℤ) (l u : ℕ) (hlu : l≤u) (hu : u≤Q)
    (i j : ℕ) (ij : i≤j) (jw : j≤W) :
    let y := residueAC (R^42) Q a r
    let f := diffAC (R^42) P W c x
    |(∑ k ∈ (Ico i j).filter (fun k => l ≤ y k ∧ y k<u), fejAB J (f k)) -
      ((u-l:ℕ):ℝ)/Q*((j-i:ℕ):ℝ)| ≤ 24602*(W:ℝ)/(R:ℝ)^120 := by
  intro y f
  have t := abs_le.mp (distributionAC s pp q a h jw x r l u hlu hu)
  have b := abs_le.mp (distributionAC s pp q a h (ij.trans jw) x r l u hlu hu)
  simp only [countAC,sum_filter,div_eq_mul_inv] at t b
  rw [sum_filter,sum_Ico_eq_sub _ ij,Nat.cast_sub ij]
  unfold y f
  simp only [div_eq_mul_inv]
  exact abs_le.mpr (by constructor <;> linarith only [t,b])

set_option exponentiation.threshold 33000 in
theorem actual_scaleAC (rb : 36≤R) (hw : R^32032 ≤ W) (jp : 0<J) (cp : 0<c)
    (ju : J≤R^5) (cu : c≤R^17) : ScaleAC R W (R^2002) J c := by
  refine ⟨rb,Nat.pow_le_pow_right (by omega) (by decide),?_,jp,cp,ju,cu⟩
  rw [← pow_mul];exact hw

theorem long_roomAC (hb : 2 ≤ b) (h : 32075*g ≤ L) :
    (b^g)^32032 ≤ b^(L-43*g) := by
  rw [← pow_mul];apply Nat.pow_le_pow_right (by omega);omega

theorem polynomial_feeAC {u j e : ℕ} (s : ScaleAC R W L J c)
    (ru : R=2^u) (we : W=2^e) (lj : L=2^j) (pp : 0<P) (x : ℕ)
    {ι : Type} (I : Finset ι) (coeff : ι → ℂ) (a : ι → ℤ) (b t : ι → ℝ)
    (l r : ℕ) (lr : l≤r) (rw' : r≤W) :
    ‖∑ i ∈ Ico l r, ((fejAB J (diffAC (R^42) P W c x i):ℂ)-1)*
        ∑ q ∈ I, coeff q * turnZ (polyAC (R^42) W x (a q) (b q) (t q) i)‖ ≤
        2*((∑ q ∈ I, ‖coeff q‖)*(J*(8*W/(L:ℝ)))) := by
  rw [sum_Ico_eq_sub _ lr,two_mul]
  exact (norm_sub_le _ _).trans (add_le_add
    (slope_seriesAC s ru we lj pp rw' x I coeff a b t)
    (slope_seriesAC s ru we lj pp (lr.trans rw') x I coeff a b t))

end Mid
end Cost
end
end AuxNiceness.C3


























































