import AuxCarries

/- KernelW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
def invW (i : ℕ) := 1/((i:ℝ)+1)

theorem harmonicW (s : ℕ) : ∑ i ∈ range (2^s), invW i ≤ (s:ℝ)+1 := by
  induction s with
  | zero => simp [invW]
  | succ s ih =>
    rw [pow_succ,mul_two,sum_range_add,Nat.cast_succ]
    apply add_le_add ih
    apply le_trans (b:=∑ _i ∈ range (2^s), 1/((2:ℝ)^s))
    · apply sum_le_sum
      intro i _
      unfold invW
      push_cast
      exact one_div_le_one_div_of_le (by positivity) (by linarith [Nat.cast_nonneg (α:=ℝ) i])
    rw [sum_const,nsmul_eq_mul,card_range,Nat.cast_pow,Nat.cast_ofNat,mul_one_div_cancel (by positivity)]

theorem root_normW (b i : ℕ) : ‖rootZ b ^ i‖ = 1 := by
  have h := root_norm b i
  rw [← Complex.sq_norm] at h
  nlinarith [norm_nonneg (rootZ b ^ i)]

def waveW (b : ℕ) (z : ℂ) (l i : ℕ) :=
  (∑ d ∈ range l, (z*(starRingEnd ℂ) (rootZ b ^ i))^d) / (b:ℂ)

theorem nearW {b : ℕ} (hb : 0 < b) {z : ℂ} (hz : ‖z‖=1) :
    ∃ j : ℕ, ∃ u : ℂ, z = u * rootZ b ^ j ∧ ‖u‖=1 ∧
      ∀ i : ℕ, ‖rootZ b^i-1‖ ≤ 2*‖u*(starRingEnd ℂ) (rootZ b^i)-1‖ := by
  obtain ⟨j,_,hj⟩ := exists_min_image (range b) (fun i => ‖z-rootZ b^i‖) ⟨0,mem_range.mpr hb⟩
  let u := z*(starRingEnd ℂ) (rootZ b^j)
  have he : z = u * rootZ b^j := by
    unfold u
    rw [mul_assoc,mul_comm ((starRingEnd ℂ) _),Complex.mul_conj,← Complex.sq_norm,root_normW]
    simp
  refine ⟨j,u,he,by unfold u;rw [norm_mul,hz,Complex.norm_conj,root_normW,one_mul],?_⟩
  intro i
  have h := hj ((i+j)%b) (mem_range.mpr (Nat.mod_lt _ hb))
  rw [root_period hb,pow_add,he,← sub_mul, norm_mul,root_normW,mul_one,
    show u*rootZ b^j-rootZ b^j = (u-1)*rootZ b^j by ring,norm_mul,root_normW,mul_one] at h
  have h' : ‖u*(starRingEnd ℂ) (rootZ b^i)-1‖ = ‖u-rootZ b^i‖ := by
    conv_lhs => rw [← mul_one ‖_‖,← root_normW b i,← norm_mul,sub_mul,mul_assoc,
      mul_comm ((starRingEnd ℂ) _),Complex.mul_conj,← Complex.sq_norm,root_normW]
    simp
  rw [h']
  have ht := norm_sub_le (rootZ b^i-u) (1-u)
  rw [sub_sub_sub_cancel_right,norm_sub_rev _ u,norm_sub_rev (1:ℂ) u] at ht
  linarith only [ht,h]
end Carry
end Cost
end
end AuxNiceness.C3

/- WaveW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
theorem massW {b s l : ℕ} (hb : 0 < b) (hs : b ≤ 2^s) (hl : l ≤ b)
    {u : ℂ} (hu : ‖u‖=1)
    (hn : ∀ i : ℕ, ‖rootZ b^i-1‖ ≤ 2*‖u*(starRingEnd ℂ) (rootZ b^i)-1‖) :
    ∑ i ∈ range b, ‖waveW b u l i‖ ≤ 10*((s:ℝ)+1) := by
  have hh : ∑ i ∈ range b, invW i ≤ (s:ℝ)+1 :=
    (sum_le_sum_of_subset_of_nonneg (range_mono hs) (fun _ _ _ => by unfold invW;positivity)).trans (harmonicW s)
  apply le_trans (b:=∑ i ∈ range b, 5*(invW i+invW (b-1-i)))
  · apply sum_le_sum
    intro i hi
    have hi' := mem_range.mp hi
    let z := u*(starRingEnd ℂ) (rootZ b^i)
    let S := ∑ d ∈ range l, z^d
    have hz : ‖z‖=1 := by unfold z;rw [norm_mul,hu,Complex.norm_conj,root_normW,one_mul]
    have h₁ : ‖S‖ ≤ b := by
      apply (norm_sum_le _ _).trans
      simp only [norm_pow,hz,one_pow,sum_const,card_range,nsmul_eq_mul,mul_one]
      exact_mod_cast hl
    have h₂ : ‖S‖ * ‖z-1‖ ≤ 2 := by
      unfold S
      rw [← norm_mul,geom_sum_mul]
      apply (norm_sub_le _ _).trans
      rw [norm_one,norm_pow,hz,one_pow];norm_num
    let m := min i (b-i)
    have hm : (m:ℝ) ≤ b * (2*‖z-1‖) := by
      apply le_trans _ (mul_le_mul_of_nonneg_left (hn i) (Nat.cast_nonneg (α:=ℝ) b))
      apply le_of_sq_le_sq _ (by positivity)
      rw [mul_pow,Complex.sq_norm]
      exact chord hb hi'
    have ht : ‖waveW b u l i‖ ≤ 5*invW m := by
      unfold waveW invW
      rw [norm_div,Complex.norm_natCast,← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity)]
      change ‖S‖*((m:ℝ)+1) ≤ _
      linarith only [h₁,mul_le_mul_of_nonneg_left hm (norm_nonneg S),
        mul_le_mul_of_nonneg_left h₂ (Nat.cast_nonneg (α:=ℝ) b)]
    apply ht.trans
    apply mul_le_mul_of_nonneg_left _ (by norm_num)
    rcases min_choice i (b-i) with h|h
    · unfold m;rw [h];exact le_add_of_nonneg_right (by unfold invW;positivity)
    unfold m;rw [h]
    apply le_add_of_nonneg_of_le (by unfold invW;positivity)
    unfold invW
    exact one_div_le_one_div_of_le (by positivity) (by gcongr;omega)
  rw [← mul_sum,sum_add_distrib,sum_range_reflect]
  linarith only [hh]

theorem inverseW {b l x : ℕ} (hb : 0 < b) (hl : l ≤ b) (hx : x < b) (u : ℂ) :
    (∑ i ∈ range b, waveW b u l i * (rootZ b ^ i)^x) = if x < l then u^x else 0 := by
  have hdiv (f : ℕ → ℂ) : ∑ i ∈ range b, f i / (b:ℂ) = (∑ i ∈ range b, f i)/b := by simp only [div_eq_mul_inv,sum_mul]
  simp only [waveW,div_mul_eq_mul_div,hdiv,sum_mul,mul_pow,← map_pow,← pow_mul]
  rw [sum_comm]
  have h (d : ℕ) (hd : d ∈ range l) :
      (∑ i ∈ range b, u^d*(starRingEnd ℂ) (rootZ b^(i*d))*rootZ b^(i*x)) =
      if x=d then u^x*b else 0 := by
    simp only [mul_assoc,mul_comm ((starRingEnd ℂ) _),Nat.mul_comm _ d,Nat.mul_comm _ x,← mul_sum]
    rw [root_orthogonal hb hx ((mem_range.mp hd).trans_le hl)]
    split <;> simp_all
  rw [sum_congr rfl h,sum_ite_eq]
  simp only [mem_range]
  split
  · exact mul_div_cancel_right₀ _ (by exact_mod_cast hb.ne' : (b:ℂ) ≠ 0)
  simp

theorem seriesW {b s l : ℕ} (hb : 0 < b) (hs : b ≤ 2^s) (hl : l ≤ b)
    {z : ℂ} (hz : ‖z‖=1) :
    ∃ (a v : Fin b → ℂ), (∑ i, ‖a i‖) ≤ 10*((s:ℝ)+1) ∧
      (∀ i, v i ^ b=1) ∧ (∀ i, ‖v i‖=1) ∧
      (∀ i, ∃ j < b, v i = rootZ b ^ j) ∧
      ∀ x < b, (if x<l then z^x else 0) = ∑ i, a i*(v i)^x := by
  obtain ⟨j,u,he,hu,hn⟩ := nearW hb hz
  refine ⟨fun i => waveW b u l i, fun i => rootZ b^i.val * rootZ b^j,?_,?_,?_,?_,?_⟩
  · rw [Fin.sum_univ_eq_sum_range (fun i => ‖waveW b u l i‖)]
    exact massW hb hs hl hu hn
  · intro i
    simp only [mul_pow,← pow_mul,(root_order hb _).mpr (dvd_mul_left b _),one_mul]
  · intro i
    rw [norm_mul,root_normW,root_normW,one_mul]
  · intro i
    exact ⟨(i.val+j)%b,Nat.mod_lt _ hb,by rw [root_period hb,pow_add]⟩
  · intro x hx
    rw [he,Fin.sum_univ_eq_sum_range (fun i => waveW b u l i*(rootZ b^i*rootZ b^j)^x)]
    simp only [mul_pow,← mul_assoc,← sum_mul,inverseW hb hl hx]
    split <;> simp
end Carry
end Cost
end
end AuxNiceness.C3

/- AlgebraW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
variable {b r s : ℕ} [NeZero b]

structure AtomW (b r : ℕ) [NeZero b] where
  χ : Finset (Fin r) → ZMod b → ℂ
  add : ∀ A x y, χ A (x+y) = χ A x*χ A y
  unit : ∀ A x, χ A x*(starRingEnd ℂ) (χ A x) = 1

def evW (p : AtomW b r) (w : Input b r) := ∏ A, sign A (p.χ A (pointF w A))

def HasW (f : Input b r → ℂ) (M : ℝ) :=
  ∃ (n : ℕ) (a : Fin n → ℂ) (p : Fin n → AtomW b r),
    (∑ i, ‖a i‖) ≤ M ∧ ∀ w, f w = ∑ i, a i * evW (p i) w

theorem buildW {α : Type} [Fintype α] {f : Input b r → ℂ} {M : ℝ}
    (a : α → ℂ) (p : α → AtomW b r) (ha : ∑ i, ‖a i‖ ≤ M)
    (he : ∀ w, f w = ∑ i, a i * evW (p i) w) : HasW f M := by
  let e := (Fintype.equivFin α).symm
  refine ⟨_,fun i => a (e i),fun i => p (e i),?_,?_⟩
  · rwa [e.sum_comp (fun i => ‖a i‖)]
  intro w
  rw [e.sum_comp (fun i => a i * evW (p i) w),he]

theorem sumW {α : Type} [Fintype α] (a : α → ℂ) (f : α → Input b r → ℂ)
    {M K : ℝ} (hm : 0 ≤ M) (h : ∀ i, HasW (f i) M) (hk : ∑ i, ‖a i‖ ≤ K) :
    HasW (fun w => ∑ i, a i * f i w) (K*M) := by
  unfold HasW at h
  choose n c p hc hp using h
  refine buildW (fun i : Σ j, Fin (n j) => a i.1 * c i.1 i.2) (fun i => p i.1 i.2) ?_ ?_
  · apply le_trans _ (mul_le_mul_of_nonneg_right hk hm)
    rw [Fintype.sum_sigma,sum_mul]
    apply sum_le_sum
    intro i _
    simp only [norm_mul,← mul_sum]
    exact mul_le_mul_of_nonneg_left (hc i) (norm_nonneg _)
  intro w
  rw [Fintype.sum_sigma]
  simp only [hp,mul_sum,mul_assoc]

def pairW (p q : AtomW b r) : AtomW b r where
  χ A x := p.χ A x * q.χ A x
  add A x y := by rw [p.add,q.add];ring
  unit A x := by rw [map_mul,mul_mul_mul_comm,p.unit,q.unit,one_mul]

theorem mulW {f g : Input b r → ℂ} {M K : ℝ} (hf : HasW f M) (hg : HasW g K) :
    HasW (fun w => f w * g w) (M*K) := by
  obtain ⟨n,a,p,ha,hp⟩ := hf
  obtain ⟨m,c,q,hc,hq⟩ := hg
  refine buildW (fun i : Fin n × Fin m => a i.1 * c i.2)
    (fun i => pairW (p i.1) (q i.2)) ?_ ?_
  · simp only [Fintype.sum_prod_type,norm_mul,← mul_sum,← sum_mul]
    exact mul_le_mul ha hc (by positivity) ((by positivity : 0 ≤ ∑ i, ‖a i‖).trans ha)
  intro w
  rw [hp,hq,sum_mul_sum,Fintype.sum_prod_type]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  rw [mul_mul_mul_comm,evW,evW,← prod_mul_distrib]
  congr 1
  apply prod_congr rfl
  intro A _
  simp only [pairW,sign]
  split <;> simp

theorem constW (b r : ℕ) [NeZero b] {z : ℂ} (hz : ‖z‖ ≤ 1) :
    HasW (fun _ : Input b r => z) 1 := by
  refine buildW (fun _ : Unit => z) (fun _ => ⟨fun _ _ => 1,by simp,by simp⟩) (by simpa) ?_
  intro w
  simp [evW,sign]

theorem prodW {α : Type} (S : Finset α) (f : α → Input b r → ℂ)
    {M : ℝ} (h : ∀ i, HasW (f i) M) :
    HasW (fun w => ∏ i ∈ S, f i w) (M^S.card) := by
  induction S using Finset.induction_on with
  | empty => simpa using constW b r (z:=1) (by simp)
  | @insert i S hi ih =>
    simp only [prod_insert hi,card_insert_of_notMem hi,pow_succ']
    exact mulW (h i) ih

end Carry
end Cost
end
end AuxNiceness.C3

/- DigitW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
variable {b r s : ℕ} [NeZero b]

omit [NeZero b] in
theorem remW {v : ℂ} (hv : v^b=1) (x : ℕ) : v^(x%b) = v^x := by
  conv_rhs => rw [← Nat.mod_add_div x b,pow_add,pow_mul,hv,one_pow,mul_one]

theorem unitW {v : ℂ} (hu : ‖v‖=1) : v*(starRingEnd ℂ) v = 1 := by
  rw [Complex.mul_conj,← Complex.sq_norm,hu];simp

theorem vertexW (A : Finset (Fin r)) {v : ℂ} (hv : v^b=1) (hu : ‖v‖=1) :
    HasW (fun w : Input b r => v^(pointF w A).val) 1 := by
  let p : AtomW b r := {
    χ := fun U x => if U=A then sign A (v^x.val) else 1
    add := by
      intro U x y
      by_cases h : U=A
      · simp only [h,ite_true,ZMod.val_add,remW hv,pow_add,sign]
        split <;> simp
      simp [h]
    unit := by
      intro U x
      apply unitW
      simp [sign,apply_ite norm,norm_pow,hu] }
  refine buildW (fun _ : Unit => (1:ℂ)) (fun _ => p) (by simp) ?_
  intro w
  simp only [Fintype.sum_unique,one_mul,evW]
  rw [prod_eq_single A]
  · simp only [p,ite_true,sign]
    split <;> simp
  · intro U _ hh
    simp [p,hh,sign]
  simp

theorem baseW (r : ℕ) {v : ℂ} (hv : v^b=1) (hu : ‖v‖=1) :
    HasW (fun w : Input b r => v^w.1.val) 1 := by
  simpa [pointF] using vertexW (∅ : Finset (Fin r)) hv hu

theorem shiftW (i : Fin r) {v : ℂ} (hv : v^b=1) (hu : ‖v‖=1) :
    HasW (fun w : Input b r => v^(w.2 i).val) 1 := by
  have h := mulW (vertexW {i} hv hu) (baseW r (v:=(starRingEnd ℂ) v)
    (by rw [← map_pow,hv,map_one]) (by rw [Complex.norm_conj,hu]))
  have eq (w : Input b r) :
      v^(pointF w {i}).val * ((starRingEnd ℂ) v)^w.1.val = v^(w.2 i).val := by
    simp only [pointF,sum_singleton,ZMod.val_add,remW hv,pow_add,← map_pow]
    rw [mul_right_comm,unitW (by rw [norm_pow,hu,one_pow]),one_mul]
  simpa only [eq,one_mul] using h

def logW (s : ℕ) := 10*((s:ℝ)+1)

theorem digitW (hs : b ≤ 2^s) (g : Input b r → ℕ) (hg : ∀ w, g w < b)
    (hat : ∀ v : ℂ, v^b=1 → ‖v‖=1 → HasW (fun w => v^(g w)) 1)
    {z : ℂ} (hz : ‖z‖=1) : HasW (fun w => z^(g w)) (logW s) := by
  obtain ⟨a,v,ha,hv,hu,_,he⟩ := seriesW (NeZero.pos b) hs le_rfl hz
  have h := sumW a (fun i w => v i^(g w)) zero_le_one
    (fun i => hat _ (hv i) (hu i)) ha
  have e (w) := he (g w) (hg w)
  simp only [ite_eq_left (hg _)] at e
  simpa only [← e,mul_one,logW] using h

end Carry
end Cost
end
end AuxNiceness.C3

/- JointW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
variable {b r s : ℕ} [NeZero b]

theorem jointW (hs : b ≤ 2^s) (c : State (Fin r))
    (z : Finset (Fin r) → ℂ) (hz : ∀ A, ‖z A‖=1) :
    HasW (fun w : Input b r => ∏ A, z A ^ value (toDraw (Fin r) b w) c A)
      (logW s^(r+1)) := by
  let u := ∏ A, z A
  let v := fun i : Fin r => ∏ A : Finset (Fin r), if i ∈ A then z A else 1
  let t := ∏ A, z A ^ c A
  have hu : ‖u‖ = 1 := by simp [u,norm_prod,hz]
  have hv (i) : ‖v i‖ = 1 := by simp [v,norm_prod,apply_ite norm,hz]
  have ht : ‖t‖ = 1 := by simp [t,norm_prod,norm_pow,hz]
  have h₁ := digitW hs (fun w : Input b r => w.1.val) (fun w => ZMod.val_lt _)
    (fun _ => baseW r) hu
  have h₂ := prodW univ (fun i (w : Input b r) => v i^(w.2 i).val) (fun i =>
    digitW hs (fun w : Input b r => (w.2 i).val) (fun w => ZMod.val_lt _)
      (fun _ => shiftW i) (hv i))
  have h := mulW (mulW h₁ h₂) (constW b r ht.le)
  have e (w : Input b r) :
      u^w.1.val * (∏ i, v i^(w.2 i).val) * t =
      ∏ A, z A ^ value (toDraw (Fin r) b w) c A := by
    unfold u v t
    simp only [← prod_pow]
    rw [prod_comm (s:=univ) (t:=univ) (f:=fun i A =>
      (if i ∈ A then z A else 1)^(w.2 i).val),← prod_mul_distrib,← prod_mul_distrib]
    apply prod_congr rfl
    intro A _
    simp only [ite_pow,one_pow,← prod_filter,prod_pow_eq_pow_sum,← pow_add]
    simp [value,toDraw]
  simpa only [e,mul_one,card_univ,Fintype.card_fin,← pow_succ'] using h

theorem intervalW {B : ℕ} (hb : 0 < B) (hs : B ≤ 2^s) (l h : ℕ) (hl : l ≤ h) :
    ∃ a v : (Fin B ⊕ Fin B) → ℂ, (∑ i, ‖a i‖) ≤ 2*logW s ∧
    (∀ i, ‖v i‖=1) ∧ ∀ x < B, (if l ≤ x ∧ x < h then (1:ℂ) else 0) =
      ∑ i, a i * v i ^ x := by
  obtain ⟨a,v,ha,_,hv,_,he⟩ := seriesW hb hs (min_le_right h B) (norm_one (α:=ℂ))
  obtain ⟨d,u,hd,_,hu,_,hf⟩ := seriesW hb hs (min_le_right l B) (norm_one (α:=ℂ))
  refine ⟨Sum.elim a (fun i => -d i),Sum.elim v u,?_,?_,?_⟩
  · simp only [Fintype.sum_sum_type,Sum.elim_inl,Sum.elim_inr,norm_neg,two_mul]
    exact add_le_add ha hd
  · rintro (i|i)
    exact hv i
    exact hu i
  intro x hx
  simp only [Fintype.sum_sum_type,Sum.elim_inl,Sum.elim_inr,neg_mul,sum_neg_distrib,
    ← he x hx,← hf x hx,lt_min_iff,hx,and_true,one_pow]
  split_ifs <;> first | omega | norm_num

end Carry
end Cost
end
end AuxNiceness.C3

/- RowW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
variable {b r s : ℕ} [NeZero b]

def costW (s r : ℕ) := (2*logW (r+2+s))^(2^r)*logW s^(r+1)
def massRowW (s r : ℕ) := ((r:ℝ)+1)^(2^r)*costW s r

theorem transitionW (hs : b ≤ 2^s) {c : State (Fin r)} (hc : legal c)
    (d : State (Fin r)) : ∃ e : Expansion b r c d, ∑ i, ‖e.a i‖ ≤ costW s r := by
  let B := (r+2)*b
  have hb := NeZero.pos b
  have hB : 0 < B := by unfold B;positivity
  have hS : B ≤ 2^(r+2+s) := by
    rw [pow_add]
    exact Nat.mul_le_mul Nat.lt_two_pow_self.le hs
  choose a v ha hv he using fun A => intervalW hB hS (d A*b) ((d A+1)*b)
    (Nat.mul_le_mul_right b (Nat.le_succ _))
  let J := Finset (Fin r) → Fin B ⊕ Fin B
  let u := fun j : J => ∏ A, a A (j A)
  let z := fun (j : J) A => v A (j A)
  have hu : ∑ j, ‖u j‖ ≤ (2*logW (r+2+s))^(2^r) := by
    unfold u
    simp only [norm_prod]
    apply le_trans (le_of_eq (Fintype.prod_sum (κ:=fun _ : Finset (Fin r) => Fin B ⊕ Fin B) (fun A i => ‖a A i‖)).symm)
    apply le_trans (Finset.prod_le_prod₀ (fun _ _ => sum_nonneg fun _ _ => norm_nonneg _) (fun A _ => ha A))
    simp
  have h := sumW u _ (by unfold logW;positivity : 0 ≤ logW s^(r+1))
    (fun j => jointW hs c (z j) (fun A => hv A _)) hu
  obtain ⟨n,α,p,hα,hp⟩ := h
  refine ⟨⟨n,α,fun i => (p i).χ,fun i => (p i).add,fun i => (p i).unit,?_⟩,hα⟩
  intro w
  apply Eq.trans _ (hp w)
  let x := toDraw (Fin r) b w
  have hx (A : Finset (Fin r)) : value x c A < B := by
    have : A.card ≤ r := by simpa using card_le_univ A
    exact (value_bound hb x hc A).trans_le (Nat.mul_le_mul_right b (by omega))
  have E : (∏ A, if d A*b ≤ value x c A ∧ value x c A < (d A+1)*b then (1:ℂ) else 0) =
      if next x c = d then 1 else 0 := by
    rw [prod_ite_zero,prod_const_one]
    have heq : next x c = d ↔ ∀ A ∈ (univ : Finset (Finset (Fin r))),
        d A*b ≤ value x c A ∧ value x c A < (d A+1)*b := by
      constructor
      · rintro rfl A _
        exact ⟨Nat.div_mul_le_self _ _,(Nat.div_lt_iff_lt_mul hb).mp (Nat.lt_succ_self _)⟩
      intro h
      funext A
      exact Nat.div_eq_of_lt_le (h A (mem_univ _)).1 (h A (mem_univ _)).2
    simp only [heq]
    split <;> rfl
  apply E.symm.trans
  simp only [he _ _ (hx _),Fintype.prod_sum,prod_mul_distrib]
  rfl

theorem countW {c : State (Fin r)} (hc : legal c) :
    (states b c).card ≤ (r+1)^(2^r) := by
  let f := fun d : State (Fin r) => fun A => (⟨d A % (r+1),Nat.mod_lt _ (by omega)⟩ : Fin (r+1))
  have h (d) (hd : d ∈ states b c) (A) : (f d A).val = d A := by
    obtain ⟨w,_,rfl⟩ := mem_image.mp hd
    have : A.card ≤ r := by simpa using card_le_univ A
    exact Nat.mod_eq_of_lt (Nat.lt_succ_of_le ((next_legal (NeZero.pos b) w hc A).trans this))
  apply le_trans (card_le_card_of_injOn (s:=states b c) (t:=univ) f (fun _ _ => mem_univ _) ?_)
  · simp
  intro d hd e he eq
  funext A
  rw [← h d hd A,← h e he A,eq]

theorem windowsW (hs : b ≤ 2^s) {c : State (Fin r)} (hc : legal c) :
    rowExpansion b r c (massRowW s r) := by
  choose e he using transitionW hs hc
  refine ⟨e,?_⟩
  apply le_trans (sum_le_sum (fun d _ => he d))
  rw [sum_const,nsmul_eq_mul,massRowW]
  apply mul_le_mul_of_nonneg_right _ (by unfold costW logW;positivity)
  exact_mod_cast countW (b:=b) hc

end Carry
end Cost
end
end AuxNiceness.C3

/- RateW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
variable {b r s : ℕ} [NeZero b]

theorem quadraticW (t : ℕ) (ht : 4 ≤ t) : t^2 ≤ 2^t := by
  induction t, ht using Nat.le_induction with
  | base => norm_num
  | succ t ht ih => rw [pow_succ 2 t];nlinarith

theorem linearW (a d : ℕ) (hd : 0 < d) :
    ∃ N, ∀ s ≥ N, 20*((a:ℝ)+s+1) ≤ 2^(s/d) := by
  refine ⟨(40*(a+d+1))*d,?_⟩
  intro s hs
  let t := s/d
  have ht : 40*(a+d+1) ≤ t := (Nat.le_div_iff_mul_le hd).mpr hs
  have h : s < (t+1)*d := (Nat.div_lt_iff_lt_mul hd).mp (Nat.lt_succ_self _)
  have e : 20*(a+s+1) ≤ 2^t := by
    apply le_trans _ (quadraticW t (by omega))
    nlinarith [Nat.mul_le_mul_right t ht]
  exact_mod_cast e

theorem absorbW (k q : ℕ) (hq : 0 < q) :
    ∃ N, ∀ s ≥ N, ∀ r ≤ k, massRowW s r ≤ 2^(s/q) := by
  let D := 2^k + 2^k + (k+1)
  obtain ⟨N,hN⟩ := linearW (k+2) (D*q) (by unfold D;positivity)
  refine ⟨N,?_⟩
  intro s hs r hr
  let t := s/(D*q)
  have h := hN s hs
  push_cast at h
  have hkr : (r:ℝ) ≤ k := by exact_mod_cast hr
  have h₁ : (r:ℝ)+1 ≤ 2^t := by unfold t;linarith [Nat.cast_nonneg (α:=ℝ) s]
  have h₂ : 2*logW (r+2+s) ≤ 2^t := by unfold logW t;push_cast;linarith
  have h₃ : logW s ≤ 2^t := by unfold logW t;linarith [Nat.cast_nonneg (α:=ℝ) k]
  unfold massRowW costW
  apply le_trans (mul_le_mul (pow_le_pow_left₀ (by positivity) h₁ (2^r))
    (mul_le_mul (pow_le_pow_left₀ (by unfold logW;positivity) h₂ (2^r))
      (pow_le_pow_left₀ (by unfold logW;positivity) h₃ (r+1))
      (by unfold logW;positivity) (by positivity)) (by unfold logW;positivity) (by positivity))
  rw [← pow_add,← pow_add,← pow_mul]
  apply pow_le_pow_right₀ (by norm_num)
  apply (Nat.le_div_iff_mul_le hq).mpr
  rw [Nat.mul_assoc]
  apply le_trans _ (Nat.div_mul_le_self s (D*q))
  apply Nat.mul_le_mul_left
  apply Nat.mul_le_mul_right
  have : 2^r ≤ (2:ℕ)^k := Nat.pow_le_pow_right (by decide) hr
  unfold D
  omega

def rateW (s : ℕ) := 1/(2:ℝ)^(s/36)

theorem rate_boundW (k : ℕ) :
    ∃ N, ∀ s ≥ N, ∀ r ≤ k, massRowW s r * energyLimitZ s ≤ rateW s := by
  obtain ⟨N,h⟩ := absorbW k 36 (by decide)
  refine ⟨N,?_⟩
  intro s hs r hr
  unfold rateW energyLimitZ
  rw [← mul_div_assoc,mul_one,div_le_div_iff₀ (by positivity) (by positivity),one_mul]
  apply le_trans (mul_le_mul_of_nonneg_right (h s hs r hr) (by positivity))
  rw [← pow_add]
  exact pow_le_pow_right₀ (by norm_num) (by omega)

theorem liftW {k : ℕ} {D : Finset ℕ} (hs : b ≤ 2^s)
    (hd : familyZ b s k D) (hr : r ∈ Icc 2 k)
    (h : massRowW s r * energyLimitZ s ≤ rateW s)
    {m : ℕ} (f : ℕ → Weight (Fin r)) (hf : ∀ i < m, ∀ A d, d < b → ‖f i A d‖ ≤ 1)
    {I : Finset ℕ} (hi : I ⊆ range m) (ha : ∀ i ∈ I, f i = centeredWeight b r D) :
    ‖cyclic b m f‖ / (Fintype.card (Input (b^m) r):ℝ) ≤ rateW s ^ I.card := by
  apply (lift hd hr (by unfold massRowW costW logW;positivity)
    (fun _ hc => windowsW hs hc) f hf hi ha).trans
  exact pow_le_pow_left₀ (by unfold massRowW costW logW energyLimitZ;positivity) h _

end Carry
end Cost
end
end AuxNiceness.C3

/- ComplexW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
variable {b r s : ℕ} [NeZero b]

def factorsW (r : ℕ) (f : ℕ → ℂ) : Weight (Fin r) := fun A d => sign A (f d)

def energyW (b r : ℕ) [NeZero b] (f : ℕ → ℂ) :=
  ‖box (fun _ : Finset (Fin r) => fun x : ZMod b => f x.val)‖ / (Fintype.card (Input b r):ℝ)

theorem expandW (f : ℕ → ℂ) {c d : State (Fin r)} (e : Expansion b r c d) :
    entry b (factorsW r f) c d =
      ∑ j, e.a j * box (fun A x => e.χ j A x * f (x+c A).val) := by
  rw [entry,sum_filter,← Equiv.sum_comp (toDraw (Fin r) b)]
  simp only [box,mul_sum]
  conv_rhs => rw [sum_comm]
  apply sum_congr rfl
  intro w _
  have h (P : Prop) [Decidable P] (z : ℂ) : (if P then z else 0) = (if P then 1 else 0)*z := by split <;> simp
  rw [h,e.eval,sum_mul]
  apply sum_congr rfl
  intro j _
  rw [mul_assoc,one,← prod_mul_distrib]
  congr 1
  apply prod_congr rfl
  intro A _
  rw [factorsW,digit_residue]
  unfold sign
  split <;> simp

theorem complexRowW (hs : b ≤ 2^s) (hr : 2 ≤ r) (f : ℕ → ℂ)
    {c : State (Fin r)} (hc : legal c) :
    rowCost b (factorsW r f) c ≤
      (Fintype.card (Draw (Fin r) b):ℝ)*(massRowW s r * energyW b r f) := by
  obtain ⟨e,he⟩ := windowsW hs hc
  let i : Fin r := ⟨0,by omega⟩
  let j : Fin r := ⟨1,by omega⟩
  have hij : i ≠ j := by intro h;have := congrArg Fin.val h;change 0=1 at this;omega
  let R := ‖box (fun _ : Finset (Fin r) => fun x : ZMod b => f x.val)‖
  apply le_trans (b:=(∑ d ∈ states b c, ∑ l, ‖(e d).a l‖)*R)
  · rw [sum_mul]
    apply sum_le_sum
    intro d _
    rw [expandW f (e d),sum_mul]
    apply (norm_sum_le _ _).trans
    apply sum_le_sum
    intro l _
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_left (translated hij ((e d).χ l) (fun x => f x.val)
      ((e d).add l) ((e d).unit l) (fun A => c A)) (norm_nonneg _)
  apply (mul_le_mul_of_nonneg_right he (norm_nonneg _)).trans_eq
  rw [← Fintype.card_congr (toDraw (Fin r) b),energyW,mul_left_comm]
  exact congrArg _ (mul_div_cancel₀ _ (by positivity)).symm

def wordW (b m : ℕ) [NeZero (b^m)] (f : ℕ → ℕ → ℂ) (x : ZMod (b^m)) :=
  ∏ j ∈ range m, f j (dig b x.val j)

theorem wordBoundW (hs : b ≤ 2^s) (hr : 2 ≤ r)
    {m : ℕ} (f : ℕ → ℕ → ℂ) (hf : ∀ i < m, ∀ d < b, ‖f i d‖ ≤ 1)
    {I : Finset ℕ} (hi : I ⊆ range m) {ρ : ℝ} (hp : 0 ≤ ρ)
    (ha : ∀ i ∈ I, massRowW s r * energyW b r (f i) ≤ ρ) :
    ‖box (fun _ : Finset (Fin r) => wordW b m f)‖ /
      (Fintype.card (Input (b^m) r):ℝ) ≤ ρ^I.card := by
  have eq : box (fun _ : Finset (Fin r) => wordW b m f) =
      cyclic b m (fun j => factorsW r (f j)) := by
    unfold box cyclic
    apply sum_congr rfl
    intro w _
    apply prod_congr rfl
    intro A _
    by_cases h : Even A.card <;> simp [wordW,factorsW,sign,h]
  rw [eq]
  apply cyclic_bound (NeZero.pos b) _ _ hi hp
  · intro i h c hc
    exact (complexRowW hs hr (f i) hc).trans (mul_le_mul_of_nonneg_left (ha i h) (by positivity))
  intro i h A d hd
  unfold factorsW sign
  split <;> simpa using hf i h d hd

end Carry
end Cost
end
end AuxNiceness.C3

/- MixedW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
variable {b r s : ℕ} [NeZero b]

theorem mixedW (hs : b ≤ 2^s) (hr : 2 ≤ r)
    {m : ℕ} (f : Finset (Fin r) → ℕ → ℕ → ℂ)
    (hf : ∀ A, ∀ i < m, ∀ d < b, ‖f A i d‖ ≤ 1)
    (I : Finset (Fin r) → Finset ℕ) (hi : ∀ A, I A ⊆ range m)
    {ρ : ℝ} (hp : 0 ≤ ρ)
    (ha : ∀ A, ∀ i ∈ I A, massRowW s r * energyW b r (f A i) ≤ ρ)
    (t : Finset (Fin r) → ZMod (b^m)) :
    (‖box (fun A x => wordW b m (f A) (x+t A))‖ /
      (Fintype.card (Input (b^m) r):ℝ))^(2^r) ≤ ρ^(∑ A, (I A).card) := by
  let i : Fin r := ⟨0,by omega⟩
  let j : Fin r := ⟨1,by omega⟩
  have hij : i ≠ j := by intro h;have := congrArg Fin.val h;change 0=1 at this;omega
  let N : ℝ := Fintype.card (Input (b^m) r)
  have hN : 0 < N := by unfold N;positivity
  let F := fun (A : Finset (Fin r)) x => wordW b m (f A) (x+t A)
  have h (A : Finset (Fin r)) : ‖box (fun _ : Finset (Fin r) => F A)‖ ≤ ρ^(I A).card*N := by
    have e := Gowers.twist hij (fun _ : ZMod (b^m) => (1:ℂ)) (wordW b m (f A))
      (by simp) (by simp) (t A)
    simp only [one_mul] at e
    unfold F
    rw [e]
    exact (div_le_iff₀ hN).mp (wordBoundW hs hr (f A) (hf A) (hi A) hp (ha A))
  rw [div_pow,div_le_iff₀ (pow_pos hN _)]
  have hh := cauchy F
  rw [Fintype.card_fin] at hh
  apply hh.trans
  apply (prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun A _ => h A)).trans_eq
  rw [prod_mul_distrib,prod_pow_eq_pow_sum,prod_const,card_univ,Fintype.card_finset,Fintype.card_fin]

def centeredDigitW (b : ℕ) (D : Finset ℕ) (d : ℕ) :=
  (digitF D ((rootLen b:ℝ)/b) d:ℂ)

theorem centeredEnergyW {k : ℕ} {D : Finset ℕ} (hd : familyZ b s k D)
    (hr : r ∈ Icc 2 k) :
    energyW b r (centeredDigitW b D) < energyLimitZ s := by
  have h := family_twist hd hr (fun _ _ => 1) (by simp) (by simp) (fun _ => 0)
  simpa only [add_zero,one_mul,energyW,centeredDigitW] using h

theorem familyMixedW (k : ℕ) :
    ∃ N, ∀ s ≥ N, ∀ (b : ℕ) [NeZero b], b ≤ 2^s → ∀ r ∈ Icc 2 k, ∀ m : ℕ,
      ∀ f : Finset (Fin r) → ℕ → ℕ → ℂ,
      (∀ A, ∀ i < m, ∀ d < b, ‖f A i d‖ ≤ 1) →
      ∀ I : Finset (Fin r) → Finset ℕ, (∀ A, I A ⊆ range m) →
      (∀ A, ∀ i ∈ I A, ∃ D, familyZ b s k D ∧ f A i = centeredDigitW b D) →
      ∀ t : Finset (Fin r) → ZMod (b^m),
      (‖box (fun A x => wordW b m (f A) (x+t A))‖ /
        (Fintype.card (Input (b^m) r):ℝ))^(2^r) ≤ rateW s^(∑ A, (I A).card) := by
  obtain ⟨N,hN⟩ := rate_boundW k
  refine ⟨N,?_⟩
  intro s hs b _ hb r hr m f hf I hi ha t
  apply mixedW hb (mem_Icc.mp hr).1 f hf I hi (by unfold rateW;positivity) _ t
  intro A i h
  obtain ⟨D,hd,he⟩ := ha A i h
  rw [he]
  exact (mul_le_mul_of_nonneg_left (centeredEnergyW hd hr).le
    (by unfold massRowW costW logW;positivity)).trans (hN s hs r (mem_Icc.mp hr).2)

end Carry
end Cost
end
end AuxNiceness.C3

/- MaskW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
variable {b r s : ℕ} [NeZero b]

def maskFactorsW (b n : ℕ) (I : Finset ℕ) (i : ℕ) : ℕ → ℂ :=
  if i ∈ I then centeredDigitW b (leftoverZ b n) else fun _ => 1

def maskWordW (b m : ℕ) [NeZero (b^m)] (n : ℕ) (I : Finset ℕ) :=
  wordW b m (maskFactorsW b n I)

theorem maskProductW {m : ℕ} (n : ℕ) {I : Finset ℕ} (hi : I ⊆ range m)
    (x : ZMod (b^m)) :
    maskWordW b m n I x = ∏ i ∈ I, centeredDigitW b (leftoverZ b n) (dig b x.val i) := by
  have eq : (range m).filter (fun i => i ∈ I) = I := by
    ext i
    simp only [mem_filter,and_iff_right_iff_imp]
    exact fun h => hi h
  simp only [maskWordW,wordW,maskFactorsW,ite_apply,← prod_filter,eq]

theorem middleDigitsW (hb : 18 ≤ b) (n : ℕ) {I : Finset ℕ} (hi : I ⊆ range (rootLen b)) :
    maskWordW b (rootLen b) n I ((n^3 / b^rootLen b : ℕ) : ZMod (b^rootLen b)) =
      ((∏ i ∈ I, AuxNiceness.C3.centered ((rootLen b:ℝ)/b) b i n : ℝ):ℂ) := by
  rw [maskProductW n hi,ZMod.val_natCast,Complex.ofReal_prod]
  apply prod_congr rfl
  intro i hi'
  let y := n^3 / b^rootLen b
  have h : dig b (y % b^rootLen b) i = dig b y i :=
    (digit_shift (NeZero.pos b) (mem_range.mp (hi hi')) (y % b^rootLen b)
      (y / b^rootLen b)).symm.trans (by rw [Nat.mod_add_div])
  rw [h,centeredZ hb]
  simp only [centeredDigitW,y,dig,Nat.div_div_eq_div_mul,pow_add]

omit [NeZero b] in
theorem maskUnitW (hb : 18 ≤ b) (n : ℕ) (I : Finset ℕ) (i d : ℕ) :
    ‖maskFactorsW b n I i d‖ ≤ 1 := by
  have h : (rootLen b:ℝ)/b ≤ 1/2 := by
    rw [div_le_div_iff₀ (by positivity) (by positivity),one_mul]
    exact_mod_cast (show rootLen b * 2 ≤ b by unfold rootLen;omega)
  unfold maskFactorsW
  split
  · rw [centeredDigitW,Complex.norm_real,Real.norm_eq_abs]
    exact digit_unitF (by positivity) h _ _
  simp

theorem rootWordsW (k : ℕ) :
    ∃ N, ∀ s ≥ N, ∀ (b : ℕ) [NeZero b], b = 2^s → ∀ r ∈ Icc 2 k, ∀ m : ℕ,
      ∀ n : Finset (Fin r) → ℕ, (∀ A, n A ∈ rootsZ b s k) →
      ∀ I : Finset (Fin r) → Finset ℕ, (∀ A, I A ⊆ range m) →
      ∀ t : Finset (Fin r) → ZMod (b^m),
      (‖box (fun A x => maskWordW b m (n A) (I A) (x+t A))‖ /
        (Fintype.card (Input (b^m) r):ℝ))^(2^r) ≤ rateW s^(∑ A, (I A).card) := by
  obtain ⟨N,hN⟩ := familyMixedW k
  refine ⟨N+18,?_⟩
  intro s hs b _ he r hr m n hn I hi t
  have hb : 18 ≤ b := he.symm ▸ (show 18 ≤ s by omega).trans Nat.lt_two_pow_self.le
  apply hN s (by omega) b he.le r hr m (fun A => maskFactorsW b (n A) (I A))
    (fun A i _ d _ => maskUnitW hb _ _ i d) I hi _ t
  intro A i h
  exact ⟨leftoverZ b (n A),(mem_filter.mp (hn A)).2.2,by simp [maskFactorsW,h]⟩

end Carry
end Cost
end
end AuxNiceness.C3

/- PowerW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
variable {b r s : ℕ} [NeZero b]

theorem halfLossW (k q : ℕ) (hq : 0 < q) :
    ∃ N, ∀ s ≥ N, ∀ r ≤ k, massRowW s r ^ (2*q) ≤ (2:ℝ)^s := by
  obtain ⟨N,h⟩ := absorbW k (2*q) (by omega)
  refine ⟨N,?_⟩
  intro s hs r hr
  apply (pow_le_pow_left₀ (by unfold massRowW costW logW;positivity) (h s hs r hr) (2*q)).trans
  rw [← pow_mul]
  exact pow_le_pow_right₀ (by norm_num) (Nat.div_mul_le_self _ _)

theorem powerMixedW {m q : ℕ} (hq : 0 < q) (he : b = 2^s) (hr : 2 ≤ r)
    (hm : massRowW s r ^ (2*q) ≤ (2:ℝ)^s)
    (f : Finset (Fin r) → ℕ → ℕ → ℂ)
    (hf : ∀ A, ∀ i < m, ∀ d < b, ‖f A i d‖ ≤ 1)
    (I : Finset (Fin r) → Finset ℕ) (hi : ∀ A, I A ⊆ range m)
    (ha : ∀ A, ∀ i ∈ I A, energyW b r (f A i)^q * b ≤ 1)
    (t : Finset (Fin r) → ZMod (b^m)) :
    (‖box (fun A x => wordW b m (f A) (x+t A))‖ /
      (Fintype.card (Input (b^m) r):ℝ))^(2^r * (2*q)) * (b:ℝ)^(∑ A, (I A).card) ≤ 1 := by
  let S := (univ : Finset (Finset (Fin r))).sigma I
  let g := fun j : Σ _ : Finset (Fin r), ℕ => massRowW s r * energyW b r (f j.1 j.2)
  obtain ⟨ρ,hρ,hmax⟩ := exists_max_image (insert 0 (S.image g)) id ⟨0,mem_insert_self ..⟩
  have hp : 0 ≤ ρ := hmax 0 (mem_insert_self ..)
  have h : ρ^(2*q)*(b:ℝ) ≤ 1 := by
    rcases mem_insert.mp hρ with h|h
    · subst ρ
      simp [hq.ne']
    obtain ⟨⟨A,i⟩,hx,rfl⟩ := mem_image.mp h
    have e := ha A i (mem_sigma.mp hx).2
    have hM : massRowW s r ^ (2*q) ≤ (b:ℝ) := by
      rw [he,Nat.cast_pow,Nat.cast_ofNat];exact hm
    unfold g
    rw [mul_pow]
    apply (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right hM (by unfold energyW;positivity)) (by positivity)).trans
    rw [Nat.mul_comm 2 q,pow_mul,show ∀ x : ℝ, (b:ℝ)*x^2*b = (x*b)^2 by intro x;ring]
    exact pow_le_one₀ (by unfold energyW;positivity) e
  have H := mixedW he.le hr f hf I hi hp (fun A i h =>
    hmax (g ⟨A,i⟩) (mem_insert_of_mem (mem_image_of_mem g (mem_sigma.mpr ⟨mem_univ _,h⟩)))) t
  rw [pow_mul]
  apply (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) H (2*q)) (by positivity)).trans
  rw [← pow_mul,Nat.mul_comm _ (2*q),pow_mul,← mul_pow]
  exact pow_le_one₀ (by positivity) h

end Carry
end Cost
end
end AuxNiceness.C3

/- ApplicationW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
variable {b r s : ℕ} [NeZero b]

theorem sectionNineW (k : ℕ) :
    ∃ N, ∀ s ≥ N, ∀ (b : ℕ) [NeZero b], b = 2^s → ∀ r ∈ Icc 2 k, ∀ m : ℕ,
      ∀ n : Finset (Fin r) → ℕ, (∀ A, n A ∈ rootsZ b s k) →
      ∀ I : Finset (Fin r) → Finset ℕ, (∀ A, I A ⊆ range m) →
      ∀ t : Finset (Fin r) → ZMod (b^m),
      (‖box (fun A x => maskWordW b m (n A) (I A) (x+t A))‖ /
        (Fintype.card (Input (b^m) r):ℝ))^(2^r * 40) * (b:ℝ)^(∑ A, (I A).card) ≤ 1 := by
  obtain ⟨N,hN⟩ := halfLossW k 20 (by decide)
  refine ⟨N+180,?_⟩
  intro s hs b _ he r hr m n hn I hi t
  have hb : 18 ≤ b := he.symm ▸ (show 18 ≤ s by omega).trans Nat.lt_two_pow_self.le
  apply powerMixedW (q:=20) (by decide) he (mem_Icc.mp hr).1 (hN s (by omega) r (mem_Icc.mp hr).2)
    (fun A => maskFactorsW b (n A) (I A)) (fun A i _ d _ => maskUnitW hb _ _ i d) I hi _ t
  intro A i h
  have hd : familyZ b s k (leftoverZ b (n A)) := (mem_filter.mp (hn A)).2.2
  simp only [maskFactorsW,h,ite_true]
  exact (mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (by unfold energyW;positivity) (centeredEnergyW hd hr).le 20)
    (Nat.cast_nonneg _)).trans (energy_rateZ he (by omega))
end Carry
end Cost
end
end AuxNiceness.C3

/- BiasW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
open Gowers
variable {b r s : ℕ} [NeZero b]

def meanW (D : Finset ℕ) (z : ℂ) := (∑ d ∈ D, z^d)/(D.card:ℂ)

theorem gridW (b : ℕ) (D : Finset ℕ) (j : ℕ) :
    ‖meanW D (rootZ b^j)‖ = biasZ b D j := by
  unfold meanW biasZ
  rw [norm_div,Complex.norm_natCast]
  have h (d : ℕ) : (rootZ b^j)^d = turnZ (d*((j:ℝ)/b)) := by
    rw [← pow_mul,root_turn,Nat.cast_mul,mul_comm (j:ℝ),mul_div_assoc]
  simp only [h]

omit [NeZero b] in
theorem offGridW (hb : 0 < b) (hs : b ≤ 2^s) {D : Finset ℕ} (hd : D ⊆ range b)
    (hn : D.Nonempty) {R : ℝ} (hr : 0 ≤ R) (hg : ∀ j, 0 < j → j < b → biasZ b D j ≤ R)
    {z : ℂ} (hz : ‖z‖=1) :
    ‖meanW D z - meanW (range b) z‖ ≤ logW s * R := by
  obtain ⟨a,v,ha,_,_,hv,he⟩ := seriesW hb hs le_rfl hz
  have eq (S : Finset ℕ) (hS : S ⊆ range b) :
      meanW S z = ∑ i, a i * meanW S (v i) := by
    have h (d) (h : d ∈ S) : z^d = ∑ i, a i * (v i)^d := by
      have ht := mem_range.mp (hS h)
      simpa only [ite_eq_left ht] using he d ht
    unfold meanW
    rw [sum_congr rfl h,sum_comm]
    simp only [div_eq_mul_inv,sum_mul,mul_assoc,mul_sum]
  rw [eq D hd,eq (range b) (by rfl),← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  apply le_trans _ (mul_le_mul_of_nonneg_right ha hr)
  rw [sum_mul]
  apply sum_le_sum
  intro i _
  rw [← mul_sub,norm_mul]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  obtain ⟨j,hj,ej⟩ := hv i
  rw [ej]
  by_cases h : j=0
  · have hd' : D.card ≠ 0 := hn.card_pos.ne'
    simpa [meanW,h,hd',hb.ne'] using hr
  have e := root_orthogonal hb hj hb
  simp only [zero_mul,pow_zero,map_one,mul_one,h,ite_false, pow_mul] at e
  have e' : meanW (range b) (rootZ b ^ j) = 0 := by rw [meanW,e,Nat.cast_zero,zero_div]
  rw [e',sub_zero,gridW]
  exact hg _ (Nat.pos_of_ne_zero h) hj

end Carry
end Cost
end
end AuxNiceness.C3

/- ActiveW -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Carry
variable {b s : ℕ}

theorem farW (hb : 0 < b) (hs : b ≤ 2^s) {D : Finset ℕ} (hd : D ⊆ range b)
    (hn : D.Nonempty) {R : ℝ} (hr : 0 ≤ R) (hg : ∀ j, 0 < j → j < b → biasZ b D j ≤ R)
    {z : ℂ} (hz : ‖z‖=1) (h : z ≠ 1) :
    ‖meanW D z‖ ≤ logW s * R + 2/((b:ℝ)*‖z-1‖) := by
  apply (norm_le_norm_sub_add (meanW D z) (meanW (range b) z)).trans
  apply add_le_add (offGridW hb hs hd hn hr hg hz)
  rw [meanW,card_range,norm_div,Complex.norm_natCast,
    div_le_div_iff₀ (by positivity) (mul_pos (by positivity) (norm_pos_iff.mpr (sub_ne_zero.mpr h))),
    mul_comm (b:ℝ),← mul_assoc,← norm_mul,geom_sum_mul]
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  apply (norm_sub_le _ _).trans
  rw [norm_pow,hz,one_pow,norm_one];norm_num

theorem nearGridW {D : Finset ℕ} (hd : D ⊆ range b) (hn : D.Nonempty)
    {z : ℂ} (hz : ‖z‖=1) (j : ℕ) :
    ‖meanW D z‖ ≤ biasZ b D j + b*‖z-rootZ b^j‖ := by
  let v := rootZ b^j
  have hh (i : ℕ) : ‖z^i-v^i‖ ≤ i*‖z-v‖ := by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [pow_succ,pow_succ,show z^i*z-v^i*v = z^i*(z-v)+(z^i-v^i)*v by ring]
      apply (norm_add_le _ _).trans
      rw [norm_mul,norm_mul,norm_pow,hz,one_pow,one_mul,show ‖v‖=1 from root_normW b j,mul_one,
        Nat.cast_succ,add_mul,one_mul,add_comm]
      exact add_le_add_left ih _
  rw [← gridW,add_comm]
  apply (norm_le_norm_sub_add (meanW D z) (meanW D v)).trans
  apply add_le_add_left
  rw [meanW,meanW,← sub_div,← sum_sub_distrib,norm_div,Complex.norm_natCast,
    div_le_iff₀ (by exact_mod_cast hn.card_pos : (0:ℝ) < D.card),mul_comm _ (D.card:ℝ)]
  apply (norm_sum_le _ _).trans
  rw [← nsmul_eq_mul,← sum_const]
  apply sum_le_sum
  intro i hi
  exact (hh i).trans (mul_le_mul_of_nonneg_right (by exact_mod_cast (mem_range.mp (hd hi)).le) (norm_nonneg _))

theorem familyOffGridW [NeZero b] {k : ℕ} {D : Finset ℕ}
    (he : b = 2^s) (hd : familyZ b s k D) (hn : D.Nonempty)
    {z : ℂ} (hz : ‖z‖=1) :
    ‖meanW D z - meanW (range b) z‖ ≤ logW s * (1/(2:ℝ)^(s/4)) := by
  apply offGridW (NeZero.pos b) he.le hd.1 hn (by positivity) _ hz
  intro j hj hu
  have h := hd.2.2.2.1 j hj hu
  apply le_of_pow_le_pow_left₀ (n:=4) (by positivity) (by positivity)
  rw [div_pow,one_pow,← pow_mul,le_div_iff₀ (by positivity)]
  apply le_trans _ h
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [he,Nat.cast_pow,Nat.cast_ofNat]
  exact pow_le_pow_right₀ (by norm_num) (by omega)

end Carry
end Cost
end
end AuxNiceness.C3














































