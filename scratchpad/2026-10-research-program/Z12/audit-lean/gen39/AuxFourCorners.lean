import AuxMiddle

/- KernelX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

def ray (M H i : ℕ) (x : ℝ) := ∑ j ∈ range H, turnZ (j*(i/(M:ℝ)-x))
def weight (M H i : ℕ) (x : ℝ) := ‖ray M H i x‖^2 / ((M:ℝ)*H)
def blurX (M H : ℕ) (f : ℕ → ℂ) (x : ℝ) :=
  ∑ i ∈ range M, (weight M H i x:ℂ)*f i

theorem partition {M H : ℕ} (hm : 0 < M) (hh : 0 < H) (hu : H ≤ M) (x : ℝ) :
    ∑ i ∈ range M, weight M H i x = 1 := by
  let c := fun j : ℕ => if j < H then turnZ (-(j*x)) else 0
  have e (i) : ray M H i x = polySum M (range M) id c i := by
    unfold ray polySum
    rw [← sum_subset (range_mono hu) (f:=fun j => c j * rootZ M^(id j*i)) (by
      intro j _ hj;simp [c,show ¬ j < H by simpa using hj])]
    apply sum_congr rfl
    intro j hj
    rw [id_eq,root_turn,show c j = turnZ (-(j*x)) by simp [c,mem_range.mp hj],← turn_add]
    push_cast
    congr 1
    ring
  have h : ∑ j ∈ range M, Complex.normSq (c j) = (H:ℝ) := by
    rw [← sum_subset (range_mono hu) (f:=fun j => Complex.normSq (c j)) (by
      intro j _ hj;simp [c,show ¬ j < H by simpa using hj])]
    have he (j) (hj : j ∈ range H) : Complex.normSq (c j) = 1 := by
      simp [c,mem_range.mp hj,← Complex.sq_norm,turn_norm]
    rw [sum_congr rfl he];simp
  simp only [weight,e,Complex.sq_norm,div_eq_mul_inv,← sum_mul,scalar_parseval hm,h]
  exact mul_inv_cancel₀ (by positivity)

theorem capX {M H : ℕ} (hm : 0 < M) (hh : 0 < H) (hu : H ≤ M)
    {f : ℕ → ℂ} {C : ℝ} (hf : ∀ i < M, ‖f i‖ ≤ C) (x : ℝ) :
    ‖blurX M H f x‖ ≤ C := by
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=∑ i ∈ range M, weight M H i x * C)
  · apply sum_le_sum
    intro i hi
    have hw : 0 ≤ weight M H i x := by unfold weight;positivity
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg hw]
    exact mul_le_mul_of_nonneg_left (hf i (mem_range.mp hi)) hw
  rw [← sum_mul,partition hm hh hu,one_mul]

theorem weight_series (M H i : ℕ) (x : ℝ) :
    (weight M H i x:ℂ) = ∑ j ∈ range H, ∑ k ∈ range H,
      (turnZ (((j:ℝ)-k)*(i/(M:ℝ))) / ((M:ℂ)*H)) * turnZ (((k:ℝ)-j)*x) := by
  simp only [weight,Complex.sq_norm,Complex.ofReal_div,Complex.ofReal_mul,Complex.ofReal_natCast,
    ← Complex.mul_conj,ray,map_sum,sum_mul_sum]
  simp only [div_eq_mul_inv,sum_mul]
  apply sum_congr rfl
  intro j _
  apply sum_congr rfl
  intro k _
  rw [mul_right_comm _ (_ * _)⁻¹,← turn_neg,← turn_add,← turn_add]
  congr 2
  ring

end Mid
end Cost
end
end AuxNiceness.C3

/- SpanX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

inductive SpanX {X α : Type} (e : α → X → ℂ) (P : α → Prop) : (X → ℂ) → Prop
  | atom (i : α) (h : P i) (c : ℂ) : SpanX e P (fun x => c * e i x)
  | sum {ι : Type} (S : Finset ι) (f : ι → X → ℂ) (h : ∀ i ∈ S, SpanX e P (f i)) :
      SpanX e P (fun x => ∑ i ∈ S, f i x)

variable {X Y α β γ : Type} {e : α → X → ℂ} {P : α → Prop} {f : X → ℂ}
  {g : β → X → ℂ} {Q : β → Prop} {u : X → ℂ} {w : γ → X → ℂ} {R : γ → Prop}

theorem SpanX.scale (h : SpanX e P f) (a : ℂ) : SpanX e P (fun x => a*f x) := by
  induction h with
  | atom i hi c => simpa only [mul_assoc] using SpanX.atom (e:=e) i hi (a*c)
  | sum S b _ ih =>
    simp only [mul_sum]
    exact .sum S (fun i x => a*b i x) ih

theorem SpanX.product (hf : SpanX e P f) (hu : SpanX g Q u)
    (h : ∀ i, P i → ∀ j, Q j → SpanX w R (fun x => e i x*g j x)) :
    SpanX w R (fun x => f x*u x) := by
  induction hf with
  | sum S a _ ih =>
    simp only [sum_mul]
    exact .sum S (fun i x => a i x*u x) ih
  | atom i hi c =>
    induction hu with
    | sum S a _ ih =>
      simp only [mul_sum]
      exact .sum S (fun j x => c*e i x*a j x) ih
    | atom j hj d =>
      simp only [mul_mul_mul_comm c _ d]
      exact (h i hi j hj).scale _

theorem SpanX.collect (hf : SpanX e P f) (S : Finset α) (hs : ∀ i, P i → i ∈ S) :
    ∃ a : α → ℂ, ∀ x, f x = ∑ i ∈ S, a i * e i x := by
  induction hf with
  | atom i hi c =>
    refine ⟨fun j => if i=j then c else 0,?_⟩
    intro x
    simp [ite_mul,hs i hi]
  | @sum ι U b _ ih =>
    have aux (i : ι) : ∃ a : α → ℂ, ∀ x, i ∈ U → b i x = ∑ j ∈ S, a j * e j x := by
      by_cases h : i ∈ U
      · obtain ⟨a,ha⟩ := ih i h
        exact ⟨a,fun x _ => ha x⟩
      exact ⟨0,fun _ h' => (h h').elim⟩
    choose a ha using aux
    refine ⟨fun j => ∑ i ∈ U, a i j,?_⟩
    intro x
    simp only [sum_mul]
    rw [sum_comm (s:=S)]
    exact sum_congr rfl (fun i hi => ha i x hi)

theorem SpanX.pull {w : β → Y → ℂ} (hf : SpanX e P f) (L : Y → X)
    (h : ∀ i, P i → SpanX w Q (fun y => e i (L y))) : SpanX w Q (fun y => f (L y)) := by
  induction hf with
  | atom i hi c => exact (h i hi).scale c
  | sum S b _ ih => exact .sum S (fun i y => b i (L y)) ih

theorem SpanX.conjugate (hf : SpanX e P f)
    (h : ∀ i, P i → SpanX g Q (fun x => (starRingEnd ℂ) (e i x))) :
    SpanX g Q (fun x => (starRingEnd ℂ) (f x)) := by
  induction hf with
  | atom i hi c => simp only [map_mul];exact (h i hi).scale _
  | sum S b _ ih =>
    simp only [map_sum]
    exact .sum S (fun i x => (starRingEnd ℂ) (b i x)) ih

end Mid
end Cost
end
end AuxNiceness.C3

/- BoxX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

abbrev SpaceX := ℝ × ℝ × ℝ
def waveX (p : ToneW) (x : SpaceX) := turnZ (p.a*x.1 + p.k*x.2.1 + p.l*x.2.2)
def boxX (A K : ℝ) (p : ToneW) := |(p.a:ℝ)| ≤ A ∧ |(p.k:ℝ)| ≤ K ∧ |(p.l:ℝ)| ≤ K
abbrev BandX (A K : ℝ) := SpanX waveX (boxX A K)
variable {A K D L : ℝ} {f g : SpaceX → ℂ}

theorem pureX {p : ToneW} (h : boxX A K p) : BandX A K (waveX p) := by
  simpa only [one_mul] using SpanX.atom (e:=waveX) p h 1

theorem timesX (hf : BandX A K f) (hg : BandX D L g) :
    BandX (A+D) (K+L) (fun x => f x*g x) := by
  apply hf.product hg
  intro p hp q hq
  let r : ToneW := ⟨p.a+q.a,p.k+q.k,p.l+q.l⟩
  have h : boxX (A+D) (K+L) r := by
    simp only [boxX,r,Int.cast_add]
    exact ⟨(abs_add_le _ _).trans (add_le_add hp.1 hq.1),
      (abs_add_le _ _).trans (add_le_add hp.2.1 hq.2.1),
      (abs_add_le _ _).trans (add_le_add hp.2.2 hq.2.2)⟩
  have e : (fun x => waveX p x*waveX q x) = waveX r := by
    funext x
    simp only [waveX,r,Int.cast_add,← turn_add]
    congr 1;ring
  rw [e];exact pureX h

theorem starX (hf : BandX A K f) :
    BandX A K (fun x => (starRingEnd ℂ) (f x)) := by
  apply hf.conjugate
  intro p hp
  let r : ToneW := ⟨-p.a,-p.k,-p.l⟩
  have e : (fun x => (starRingEnd ℂ) (waveX p x)) = waveX r := by
    funext x
    simp only [waveX,r,Int.cast_neg,← turn_neg]
    congr 1;ring
  rw [e]
  exact pureX (by simpa [boxX,r] using hp)

theorem widenX (hf : BandX A K f) (ha : A ≤ D) (hk : K ≤ L) : BandX D L f := by
  exact hf.pull id (fun _ h => pureX ⟨h.1.trans ha,h.2.1.trans hk,h.2.2.trans hk⟩)

def shearX (b v u : ℤ) (d : SpaceX) (x : SpaceX) : SpaceX :=
  (b*x.1+d.1,x.2.1+v*x.1+d.2.1,x.2.2+u*x.1+d.2.2)

theorem moveX (hf : BandX A K f) (b v u : ℤ) (d : SpaceX) :
    BandX (A*|(b:ℝ)| + K*|(v:ℝ)| + K*|(u:ℝ)|) K (fun x => f (shearX b v u d x)) := by
  apply hf.pull
  intro p hp
  let r : ToneW := ⟨p.a*b+p.k*v+p.l*u,p.k,p.l⟩
  have hr : boxX (A*|(b:ℝ)| + K*|(v:ℝ)| + K*|(u:ℝ)|) K r := by
    refine ⟨?_,hp.2⟩
    simp only [r,Int.cast_add,Int.cast_mul]
    apply (abs_add_le _ _).trans
    apply add_le_add
    · apply (abs_add_le _ _).trans
      rw [abs_mul,abs_mul]
      exact add_le_add (mul_le_mul_of_nonneg_right hp.1 (abs_nonneg _))
        (mul_le_mul_of_nonneg_right hp.2.1 (abs_nonneg _))
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_right hp.2.2 (abs_nonneg _)
  have e : (fun x => waveX p (shearX b v u d x)) = fun x => waveX p d * waveX r x := by
    funext x
    simp only [waveX,shearX,r,Int.cast_add,Int.cast_mul,← turn_add]
    congr 1;ring
  rw [e];exact (pureX hr).scale _

end Mid
end Cost
end
end AuxNiceness.C3

/- SmoothX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

theorem weight_band {M H i : ℕ} {A K : ℝ} (z : SpaceX → ℝ) (p : ℤ → ToneW)
    (hp : ∀ j : ℤ, |(j:ℝ)| ≤ H → boxX A K (p j))
    (he : ∀ j x, waveX (p j) x = turnZ (j*z x)) :
    BandX A K (fun x => (weight M H i (z x):ℂ)) := by
  simp only [weight_series]
  refine .sum (range H) (fun j x => ∑ k ∈ range H, (turnZ (((j:ℝ)-k)*(i/(M:ℝ))) / ((M:ℂ)*H)) * turnZ (((k:ℝ)-j)*z x)) ?_
  intro j hj
  refine .sum (range H) (fun k x => (turnZ (((j:ℝ)-k)*(i/(M:ℝ))) / ((M:ℂ)*H)) * turnZ (((k:ℝ)-j)*z x)) ?_
  intro k hk
  have hu : |(((k:ℤ)-j:ℤ):ℝ)| ≤ H := by
    exact_mod_cast (show |(k:ℤ)-j| ≤ H by
      rw [abs_le];have := mem_range.mp hj;have := mem_range.mp hk;omega)
  have e : (fun x => turnZ (((k:ℝ)-j)*z x)) = waveX (p (k-j)) := by
    funext x;rw [he];push_cast;rfl
  have h := pureX (hp _ hu)
  rw [← e] at h
  exact h.scale _

def smoothX (S M U V : ℕ) (F : Test) (x : SpaceX) :=
  blurX S U (fun i => blurX M V (fun j => blurX M V (F i j) x.2.2) x.2.1) x.1

theorem smoothX_cap {S M U V : ℕ} (hu : 0 < U) (hv : 0 < V) (hs : U ≤ S) (hm : V ≤ M)
    {F : Test} {C : ℝ} (hf : ∀ i < S, ∀ j < M, ∀ k < M, ‖F i j k‖ ≤ C)
    (x : SpaceX) : ‖smoothX S M U V F x‖ ≤ C := by
  have hp := hv.trans_le hm
  exact capX (hu.trans_le hs) hu hs (fun i hi =>
    capX hp hv hm (fun j hj => capX hp hv hm (hf i hi j hj) _) _) _

theorem smoothX_band (S M U V : ℕ) (F : Test) :
    BandX U (2*V) (smoothX S M U V F) := by
  have a (i : ℕ) : BandX U 0 (fun x => (weight S U i x.1:ℂ)) :=
    weight_band (fun x => x.1) (fun j => ⟨j,0,0⟩)
      (by intro j h;simp [boxX,h]) (by intros;simp [waveX])
  have b (j : ℕ) : BandX 0 V (fun x => (weight M V j x.2.1:ℂ)) :=
    weight_band (fun x => x.2.1) (fun j => ⟨0,j,0⟩)
      (by intro j h;simp [boxX,h]) (by intros;simp [waveX])
  have c (k : ℕ) : BandX 0 V (fun x => (weight M V k x.2.2:ℂ)) :=
    weight_band (fun x => x.2.2) (fun j => ⟨0,0,j⟩)
      (by intro j h;simp [boxX,h]) (by intros;simp [waveX])
  have h (i j : ℕ) : BandX 0 V (fun x => blurX M V (F i j) x.2.2) := by
    refine SpanX.sum (e:=waveX) (P:=boxX _ _) (range M) (fun k (x : SpaceX) => (weight M V k x.2.2:ℂ)*F i j k) ?_
    intro k _
    simpa only [mul_comm (F i j k)] using (c k).scale (F i j k)
  have g (i : ℕ) : BandX 0 (2*V) (fun x =>
      blurX M V (fun j => blurX M V (F i j) x.2.2) x.2.1) := by
    refine SpanX.sum (e:=waveX) (P:=boxX _ _) (range M) (fun j (x : SpaceX) => (weight M V j x.2.1:ℂ)*blurX M V (F i j) x.2.2) ?_
    intro j _
    simpa only [two_mul,zero_add] using timesX (b j) (h i j)
  refine SpanX.sum (e:=waveX) (P:=boxX _ _) (range S) (fun i (x : SpaceX) => (weight S U i x.1:ℂ)*
    blurX M V (fun j => blurX M V (F i j) x.2.2) x.2.1) ?_
  intro i _
  simpa only [add_zero,zero_add] using timesX (a i) (g i)

end Mid
end Cost
end
end AuxNiceness.C3

/- CornersX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

def horizontalX (B T : ℕ) (v : ℤ) (ξ : ℝ) : SpaceX :=
  (2*ξ*v/T,3*(v:ℝ)^2*ξ/B,3*ξ^2*v/T)
def verticalX (B T : ℕ) (u : ℤ) (r : ℕ) : SpaceX :=
  (2*(r:ℝ)*u/(T*B),3*(r:ℝ)^2*u/(T*B),3*(r:ℝ)*u^2/T^3)
def pairX (B T : ℕ) (v : ℤ) (ξ : ℝ) (f : SpaceX → ℂ) (x : SpaceX) :=
  f (shearX (B/T:ℕ) 0 0 (0,0,0) x) *
    (starRingEnd ℂ) (f (shearX (B/T:ℕ) (3*v) 0 (horizontalX B T v ξ) x))
def fourX (B T : ℕ) (u v : ℤ) (f : SpaceX → ℂ) (r : ℕ) (ξ : ℝ) (x : SpaceX) :=
  pairX B T v ξ f x * (starRingEnd ℂ) (pairX B T v (ξ+u/T) f
    (shearX 1 0 (3*u*((B/T^2:ℕ):ℤ)) (verticalX B T u r) x))

variable {B T : ℕ} {u v : ℤ} {f : SpaceX → ℂ} {A K : ℝ}

theorem four_cap (hf : ∀ x, ‖f x‖ ≤ 2) (B T : ℕ) (u v : ℤ) (r : ℕ) (ξ : ℝ) (x : SpaceX) :
    ‖fourX B T u v f r ξ x‖ ≤ 16 := by
  have h (a : ℝ) (y) : ‖pairX B T v a f y‖ ≤ 4 := by
    rw [pairX,norm_mul,Complex.norm_conj]
    exact (mul_le_mul (hf _) (hf _) (norm_nonneg _) (by norm_num)).trans (by norm_num)
  rw [fourX,norm_mul,Complex.norm_conj]
  exact (mul_le_mul (h _ _) (h _ _) (norm_nonneg _) (by norm_num)).trans (by norm_num)

theorem four_band (B T : ℕ) (u v : ℤ) (hf : BandX A K f) (r : ℕ) (ξ : ℝ) :
    BandX (4*A*(↑(B/T:ℕ):ℝ)+6*K*|(v:ℝ)|+6*K*|(u:ℝ)| *(↑(B/T^2:ℕ):ℝ)) (4*K)
      (fourX B T u v f r ξ) := by
  have h (a : ℝ) : BandX (2*A*(↑(B/T:ℕ):ℝ)+3*K*|(v:ℝ)|) (2*K) (pairX B T v a f) := by
    unfold pairX
    apply widenX (timesX (moveX hf _ _ _ _) (starX (moveX hf _ _ _ _)))
    · simp only [Int.cast_natCast,Int.cast_mul,Int.cast_ofNat,Int.cast_zero]
      rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) _),abs_zero,abs_of_pos (by norm_num : (0:ℝ)<3)]
      exact le_of_eq (by ring)
    exact le_of_eq (by ring)
  unfold fourX
  apply widenX (timesX (h _) (starX (moveX (h _) _ _ _ _)))
  · simp only [Int.cast_natCast,Int.cast_mul,Int.cast_ofNat,Int.cast_zero,Int.cast_one]
    rw [abs_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) _),abs_zero,abs_one,
      abs_of_pos (by norm_num : (0:ℝ)<3)]
    exact le_of_eq (by ring)
  exact le_of_eq (by ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- SupportX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

variable {B T U V : ℕ} {u v : ℤ} {E : ℝ}

structure PlanX (B T U V : ℕ) (E : ℝ) : Prop where
  t : 0 < T
  fit : T^2 ≤ B
  large : 2 ≤ E
  lo : (U:ℝ) ≤ T^2*E^8
  hi : (V:ℝ) ≤ B*T*E^8

theorem div_size (B T : ℕ) : (T:ℝ)*↑(B/T:ℕ) ≤ B := by
  exact_mod_cast Nat.mul_div_le B T

theorem PlanX.support (h : PlanX B T U V E)
    (hu : |(u:ℝ)| ≤ T) (hv : |(v:ℝ)| ≤ T) {f : SpaceX → ℂ} (hf : BandX U (2*V) f)
    (r : ℕ) (ξ : ℝ) :
    BandX ((B:ℝ)^2*E^16) (B*T*E^16) (fourX B T u v f r ξ) := by
  have ep : 0 < E := by linarith [h.large]
  have hE : 32*E^8 ≤ E^16 := by
    rw [show E^16=E^8*E^8 by ring]
    exact mul_le_mul_of_nonneg_right ((by norm_num : (32:ℝ) ≤ 2^8).trans
      (pow_le_pow_left₀ (by norm_num) h.large 8)) (by positivity)
  have ht : (T:ℝ)^2 ≤ B := by exact_mod_cast h.fit
  have ht' : (T:ℝ) ≤ B := by
    have : 1 ≤ (T:ℝ) := by exact_mod_cast (show 1 ≤ T from h.t)
    nlinarith
  have a : (U:ℝ)*↑(B/T:ℕ) ≤ B^2*E^8 := by
    have p := mul_le_mul ht' (div_size B T) (by positivity) (by positivity)
    linarith only [mul_le_mul_of_nonneg_right h.lo (Nat.cast_nonneg (α:=ℝ) (B/T)),
      mul_le_mul_of_nonneg_right p (by positivity : 0 ≤ E^8)]
  have b : (V:ℝ)*|(v:ℝ)| ≤ B^2*E^8 := by
    linarith only [mul_le_mul h.hi hv (abs_nonneg _) (by positivity),
      mul_le_mul_of_nonneg_left ht (by positivity : 0 ≤ B*E^8)]
  have c : (V:ℝ)*|(u:ℝ)| *↑(B/T^2:ℕ) ≤ B^2*E^8 := by
    have q := div_size B (T^2)
    rw [Nat.cast_pow] at q
    linarith only [mul_le_mul_of_nonneg_right (mul_le_mul h.hi hu (abs_nonneg _) (by positivity))
      (Nat.cast_nonneg (α:=ℝ) (B/T^2)),mul_le_mul_of_nonneg_left q (by positivity : 0 ≤ B*E^8)]
  apply widenX (four_band B T u v hf r ξ)
  · linarith only [a,b,c,mul_le_mul_of_nonneg_left hE (sq_nonneg (B:ℝ)),show 0 ≤ (B:ℝ)^2*E^8 by positivity]
  linarith only [h.hi,mul_le_mul_of_nonneg_left hE (by positivity : 0 ≤ (B:ℝ)*T),
    show 0 ≤ (B:ℝ)*T*E^8 by positivity]

end Mid
end Cost
end
end AuxNiceness.C3

/- JoinX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

abbrev DomainX := ℕ × ℝ × SpaceX
def modeX (D : ℕ) (p : Mode) (x : DomainX) :=
  χ D p.j x.1 * turnZ (p.m*x.2.1) * waveX ⟨p.a,p.k,p.l⟩ x.2.2
abbrev FullX (B T : ℕ) (E : ℝ) := SpanX (modeX (B*T)) (supported B T E)

variable {B T M H : ℕ} {E : ℝ}

theorem join_wave {g : SpaceX → ℂ}
    (hg : BandX ((B:ℝ)^2*E^16) (B*T*E^16) g)
    {j : ℕ} (hj : j < B*T) {m : ℤ} (hm : |(m:ℝ)| ≤ B*T*E^60) :
    FullX B T E (fun x => χ (B*T) j x.1 * turnZ (m*x.2.1) * g x.2.2) := by
  induction hg with
  | atom i hi c =>
    let p : Mode := ⟨j,m,i.a,i.k,i.l⟩
    have h : supported B T E p := ⟨hj,hm,hi⟩
    have e := SpanX.atom (e:=modeX (B*T)) p h c
    simp only [mul_left_comm (_ * turnZ _) c]
    exact e
  | sum S b _ ih =>
    simp only [mul_sum]
    exact SpanX.sum S (fun i (x : DomainX) => χ (B*T) j x.1 * turnZ (m*x.2.1) * b i x.2.2) ih

theorem join_slow (hh : (H:ℝ) ≤ B*T*E^60) {g : SpaceX → ℂ}
    (hg : BandX ((B:ℝ)^2*E^16) (B*T*E^16) g) (i : ℕ) {j : ℕ} (hj : j < B*T) :
    FullX B T E (fun x => χ (B*T) j x.1 * (weight M H i x.2.1:ℂ) * g x.2.2) := by
  simp only [weight_series,mul_sum,sum_mul]
  let a := fun l k : ℕ => turnZ (((l:ℝ)-k)*(i/(M:ℝ))) / ((M:ℂ)*H)
  let f := fun l k (x : DomainX) => χ (B*T) j x.1 * (a l k * turnZ (((k:ℝ)-l)*x.2.1))*g x.2.2
  refine SpanX.sum (range H) (fun l x => ∑ k ∈ range H, f l k x) ?_
  intro l hl
  refine SpanX.sum (range H) (f l) ?_
  intro k hk
  have hu : |(((k:ℤ)-l:ℤ):ℝ)| ≤ H := by
    exact_mod_cast (show |(k:ℤ)-l| ≤ H by
      rw [abs_le];have := mem_range.mp hl;have := mem_range.mp hk;omega)
  have h := (join_wave hg hj (hu.trans hh)).scale (a l k)
  simpa only [f,Int.cast_sub,Int.cast_natCast,mul_left_comm (χ _ _ _) (a l k),mul_assoc] using h

def sliceX (D M H : ℕ) (g : ℕ → ℕ → SpaceX → ℂ) (x : DomainX) :=
  blurX M H (fun i => g (x.1%D) i x.2.2) x.2.1

theorem slice_band (hd : 0 < B*T) (hh : (H:ℝ) ≤ B*T*E^60)
    (g : ℕ → ℕ → SpaceX → ℂ)
    (hg : ∀ r i, BandX ((B:ℝ)^2*E^16) (B*T*E^16) (g r i)) :
    FullX B T E (sliceX (B*T) M H g) := by
  let D := B*T
  let δ := fun r k : ℕ => if r=k then (1:ℂ) else 0
  let F := fun r j i (x : DomainX) => dft D (δ r) j *
    (χ D j x.1 * (weight M H i x.2.1:ℂ) * g r i x.2.2)
  have eq : sliceX D M H g = fun x => ∑ r ∈ range D, ∑ j ∈ range D, ∑ i ∈ range M, F r j i x := by
    funext x
    have e (r j) : (∑ i ∈ range M, F r j i x) = dft D (δ r) j * χ D j x.1 *
        blurX M H (fun i => g r i x.2.2) x.2.1 := by simp only [F,blurX,mul_sum,mul_assoc]
    simp only [e,← sum_mul,dft_inverse (show 0 < D from hd)]
    simp [δ,ite_mul,Nat.mod_lt x.1 hd,sliceX,D]
  rw [eq]
  refine SpanX.sum (range D) (fun r x => ∑ j ∈ range D, ∑ i ∈ range M, F r j i x) ?_
  intro r _
  refine SpanX.sum (range D) (fun j x => ∑ i ∈ range M, F r j i x) ?_
  intro j hj
  refine SpanX.sum (range M) (F r j) ?_
  intro i _
  exact (join_slow (M:=M) hh (hg r i) i (mem_range.mp hj)).scale _

end Mid
end Cost
end
end AuxNiceness.C3

/- OrthX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

abbrev GridX := ℕ × ℕ × ℕ × ℕ × ℕ
def nodes (D L : ℕ) := range D ×ˢ range L ×ˢ range L ×ˢ range L ×ˢ range L
def sampleX (L : ℕ) (x : GridX) : DomainX :=
  (x.1,x.2.1/(L:ℝ),x.2.2.1/(L:ℝ),x.2.2.2.1/(L:ℝ),x.2.2.2.2/(L:ℝ))
def codeX (L : ℕ) (p : Mode) : GridX :=
  (p.j,modW L p.m,modW L p.a,modW L p.k,modW L p.l)
def tensorX (D L : ℕ) (p x : GridX) :=
  χ D p.1 x.1 * (χ L p.2.1 x.2.1 * (χ L p.2.2.1 x.2.2.1 *
    (χ L p.2.2.2.1 x.2.2.2.1 * χ L p.2.2.2.2 x.2.2.2.2)))

theorem tensor_eval {L : ℕ} (hl : 0 < L) (D : ℕ) (p : Mode) (x : GridX) :
    modeX D p (sampleX L x) = tensorX D L (codeX L p) x := by
  simp only [modeX,sampleX,tensorX,codeX,waveX,turn_add,← mul_div_assoc,mod_turn hl,χ,mul_assoc]

theorem tensor_orth {L D : ℕ} (hd : 0 < D) (hl : 0 < L) {p q : GridX}
    (hp : p ∈ nodes D L) (hq : q ∈ nodes D L) :
    ∑ x ∈ nodes D L, tensorX D L p x * (starRingEnd ℂ) (tensorX D L q x) =
      if p=q then ((nodes D L).card:ℂ) else 0 := by
  simp only [nodes,mem_product,mem_range] at hp hq
  obtain ⟨a,b,c,d,e⟩ := hp
  obtain ⟨f,g,h,i,j⟩ := hq
  let z := fun m r s x => χ m r x * (starRingEnd ℂ) (χ m s x)
  have eq (x : GridX) : tensorX D L p x * (starRingEnd ℂ) (tensorX D L q x) =
      z D p.1 q.1 x.1 * (z L p.2.1 q.2.1 x.2.1 * (z L p.2.2.1 q.2.2.1 x.2.2.1 *
      (z L p.2.2.2.1 q.2.2.2.1 x.2.2.2.1 * z L p.2.2.2.2 q.2.2.2.2 x.2.2.2.2))) := by
    simp only [tensorX,z,map_mul]
    ac_rfl
  have hs {m r s : ℕ} (hm : 0 < m) (hr : r < m) (ht : s < m) :
      (∑ x ∈ range m, z m r s x) = if r=s then (m:ℂ) else 0 := by
    simpa [z,χ,apply_ite Nat.cast] using root_orthogonal hm hr ht
  have iff : p=q ↔ p.1=q.1 ∧ p.2.1=q.2.1 ∧ p.2.2.1=q.2.2.1 ∧ p.2.2.2.1=q.2.2.2.1 ∧
      p.2.2.2.2=q.2.2.2.2 := by simp only [Prod.ext_iff]
  simp only [eq,nodes,sum_product,← mul_sum,← sum_mul]
  simp only [hs hd a f,hs hl b g,hs hl c h,
    hs hl d i,hs hl e j,card_product,card_range,Nat.cast_mul,iff,ite_mul,mul_ite,zero_mul,mul_zero,ite_and]
  split_ifs <;> rfl

theorem code_mem {L D : ℕ} (hl : 0 < L) {p : Mode} (hp : p.j < D) :
    codeX L p ∈ nodes D L := by
  have h (i : ℤ) : modW L i < L := by
    unfold modW
    have := Int.emod_lt_of_pos i (by exact_mod_cast hl : (0:ℤ)<L)
    omega
  simp [nodes,codeX,h,hp]

end Mid
end Cost
end
end AuxNiceness.C3

/- EnergyX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

theorem orth_energy {α X : Type} (S : Finset α) (U : Finset X) (hu : 0 < U.card)
    (a : α → ℂ) (e : α → X → ℂ) {C : ℝ}
    (ho : ∀ p ∈ S, ∀ q ∈ S, ∑ x ∈ U, e p x * (starRingEnd ℂ) (e q x) =
      if p=q then (U.card:ℂ) else 0)
    (hf : ∀ x ∈ U, ‖∑ p ∈ S, a p * e p x‖ ≤ C) :
    ∑ p ∈ S, ‖a p‖^2 ≤ C^2 := by
  let F := fun x => ∑ p ∈ S, a p * e p x
  have h (p) (hp : p ∈ S) :
      ∑ x ∈ U, (a p*e p x)*(starRingEnd ℂ) (F x) =
        U.card*(‖a p‖^2:ℝ) := by
    simp only [F,map_sum,map_mul,mul_sum]
    rw [sum_comm]
    simp only [mul_mul_mul_comm (a p) (e p _) ((starRingEnd ℂ) (a _)),← mul_sum]
    rw [sum_eq_single_of_mem p hp]
    · rw [ho p hp p hp,ite_eq_left rfl,Complex.mul_conj,← Complex.sq_norm,mul_comm]
    intro q hq hn
    rw [ho p hp q hq,ite_eq_right hn.symm,mul_zero]
  have eq : ∑ x ∈ U, ‖F x‖^2 = U.card * ∑ p ∈ S, ‖a p‖^2 := by
    apply Complex.ofReal_injective
    rw [Complex.ofReal_sum,Complex.ofReal_mul,Complex.ofReal_natCast,Complex.ofReal_sum,mul_sum]
    simp only [Complex.sq_norm,← Complex.mul_conj]
    have H (x) : F x * (starRingEnd ℂ) (F x) =
        ∑ p ∈ S, (a p*e p x)*(starRingEnd ℂ) (F x) := (sum_mul _ _ _)
    simp only [H]
    rw [sum_comm]
    apply sum_congr rfl
    intro p hp
    simpa only [Complex.sq_norm,← Complex.mul_conj] using h p hp
  apply le_of_mul_le_mul_left _ (by exact_mod_cast hu : (0:ℝ) < U.card)
  rw [← eq,← nsmul_eq_mul,← sum_const]
  exact sum_le_sum (fun x hx => pow_le_pow_left₀ (norm_nonneg _) (hf x hx) 2)

variable {B T : ℕ} {E : ℝ}

set_option linter.constructorNameAsVariable false in
theorem code_injective (B T : ℕ) (E : ℝ) :
    ∃ L : ℕ, 0 < L ∧ ∀ p q : Mode, supported B T E p → supported B T E q →
      codeX L p = codeX L q → p=q := by
  obtain ⟨L,hL⟩ := exists_nat_gt (2*((B:ℝ)*T*E^60+B^2*E^16+B*T*E^16))
  have a : 0 ≤ (B:ℝ)*T*E^60 := by positivity
  have b : 0 ≤ (B:ℝ)^2*E^16 := by positivity
  have c : 0 ≤ (B:ℝ)*T*E^16 := by positivity
  refine ⟨L,by exact_mod_cast (show (0:ℝ)<L by linarith),?_⟩
  rintro ⟨j,m,r,k,l⟩ ⟨j',m',r',k',l'⟩ hp hq he
  simp only [codeX,Prod.mk.injEq] at he
  simp only [supported] at hp hq
  obtain ⟨ej,em,er,ek,el⟩ := he
  obtain ⟨_,h₁,h₂,h₃,h₄⟩ := hp
  obtain ⟨_,g₁,g₂,g₃,g₄⟩ := hq
  have qm := mod_injL (by linarith : |(m:ℝ)| + |(m':ℝ)| < L) em
  have qr := mod_injL (by linarith : |(r:ℝ)| + |(r':ℝ)| < L) er
  have qk := mod_injL (by linarith : |(k:ℝ)| + |(k':ℝ)| < L) ek
  have ql := mod_injL (by linarith : |(l:ℝ)| + |(l':ℝ)| < L) el
  simp [ej,qm,qr,qk,ql]

theorem mode_energyX (hd : 0 < B*T) (S : Finset Mode)
    (hs : ∀ p ∈ S, supported B T E p) (a : Mode → ℂ) {C : ℝ}
    (hf : ∀ x, ‖∑ p ∈ S, a p * modeX (B*T) p x‖ ≤ C) : ∑ p ∈ S, ‖a p‖^2 ≤ C^2 := by
  obtain ⟨L,hl,hi⟩ := code_injective B T E
  refine orth_energy S (nodes (B*T) L) (by simp only [nodes,card_product,card_range];positivity)
    a (fun p x => modeX (B*T) p (sampleX L x)) ?_ (fun x _ => hf _)
  intro p hp q hq
  have e : codeX L p = codeX L q ↔ p=q := ⟨hi p q (hs p hp) (hs q hq),congrArg _⟩
  simp only [tensor_eval hl,tensor_orth hd hl (code_mem hl (hs p hp).1) (code_mem hl (hs q hq).1),e]

end Mid
end Cost
end
end AuxNiceness.C3

/- ExpandX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

def pool (B T : ℕ) (E : ℝ) : Finset Mode :=
  (range (B*T) ×ˢ width (B*T*E^60) ×ˢ width (B^2*E^16) ×ˢ width (B*T*E^16) ×ˢ
    width (B*T*E^16)).image (fun x => ⟨x.1,x.2.1,x.2.2.1,x.2.2.2.1,x.2.2.2.2⟩)

theorem pool_iff (B T : ℕ) (E : ℝ) (p : Mode) : p ∈ pool B T E ↔ supported B T E p := by
  constructor
  · intro h
    obtain ⟨⟨j,m,a,k,l⟩,hx,rfl⟩ := mem_image.mp h
    simpa only [mem_product,mem_range,width_mem,supported] using hx
  intro h
  exact mem_image.mpr ⟨(p.j,p.m,p.a,p.k,p.l),by simpa only [mem_product,mem_range] using bounds h,rfl⟩

def foldX (N i : ℕ) : ℝ := if i ≤ N then i/(N:ℝ) else (4-i/(N:ℝ))/3

def polished (N B T H : ℕ) (u v : ℤ) (f : SpaceX → ℂ) :=
  sliceX (B*T) (4*N) H (fun r i => fourX B T u v f r (foldX N i))

variable {N B T H S M U V : ℕ} {u v : ℤ} {E : ℝ}

structure ReadyX (N B T H S M U V : ℕ) (E : ℝ) (u v : ℤ) (F : Test) : Prop
    extends PlanX B T U V E where
  up : 0 < U
  vp : 0 < V
  sizeS : U ≤ S
  sizeM : V ≤ M
  pos : 0 < H
  sizeH : H ≤ 4*N
  freq : (H:ℝ) ≤ B*T*E^60
  du : |(u:ℝ)| ≤ T
  dv : |(v:ℝ)| ≤ T
  cap : ∀ i < S, ∀ j < M, ∀ k < M, ‖F i j k‖ ≤ 2

structure ExpansionX (B T : ℕ) (E : ℝ) (G : DomainX → ℂ) where
  a : Mode → ℂ
  energy : ∑ p ∈ pool B T E, ‖a p‖^2 ≤ (16:ℝ)^2
  eval : ∀ x, G x = ∑ p ∈ pool B T E, a p * modeX (B*T) p x

theorem expansionX {F : Test} (h : ReadyX N B T H S M U V E u v F) :
    Nonempty (ExpansionX B T E (polished N B T H u v (smoothX S M U V F))) := by
  have hd : 0 < B*T := Nat.mul_pos ((pow_pos h.t 2).trans_le h.fit) h.t
  have band : FullX B T E (polished N B T H u v (smoothX S M U V F)) :=
    slice_band hd h.freq _ (fun _ _ => h.toPlanX.support h.du h.dv (smoothX_band S M U V F) _ _)
  have hs : ∀ p ∈ pool B T E, supported B T E p := fun p => (pool_iff B T E p).mp
  obtain ⟨a,ha⟩ := band.collect (pool B T E) (fun p => (pool_iff B T E p).mpr)
  refine ⟨a,mode_energyX hd _ hs a ?_,ha⟩
  intro x
  rw [← ha]
  exact capX (h.pos.trans_le h.sizeH) h.pos h.sizeH
    (fun i _ => four_cap (smoothX_cap h.up h.vp h.sizeS h.sizeM h.cap) _ _ _ _ _ (foldX N i) x.2.2) _

end Mid
end Cost
end
end AuxNiceness.C3

/- PathX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

def pathX (N B T n : ℕ) : DomainX :=
  (n,n/(4*(N:ℝ)),(n:ℝ)^2/(N*B),(n:ℝ)^3/(N*B),(n:ℝ)^3/(N^2*T))

theorem alongX (N B T n : ℕ) (p : Mode) (θ : ℝ) :
    modeX (B*T) p (pathX N B T n) * turnZ (θ*n) =
      turnZ (((p.k:ℝ)/(N*B)+p.l/((N:ℝ)^2*T))*n^3+
        p.a/((N:ℝ)*B)*n^2+(θ+plain N B T p)*n+0) := by
  simp only [modeX,pathX,waveX,χ,root_turn,← turn_add,plain,Nat.cast_mul]
  congr 1
  ring

theorem runX (N B T x y : ℕ) (S : Finset Mode) (a : Mode → ℂ) (θ : ℝ) :
    (∑ n ∈ Ico x y, (∑ p ∈ S, a p * modeX (B*T) p (pathX N B T n))*turnZ (θ*n)) =
      ∑ p ∈ S, a p * intervalMode N B T x y p (θ+plain N B T p) 0 := by
  simp only [sum_mul,mul_assoc,alongX,intervalMode,mul_sum]
  rw [sum_comm]

variable {N B T A V W x y : ℕ} {u v κ : ℤ} {E : ℝ} {G : DomainX → ℂ}

def twistX (A B T : ℕ) (κ u v : ℤ) := ((6*u*v:ℤ):ℝ)*κ/(A*((B*T:ℕ):ℝ))

theorem ExpansionX.twist (e : ExpansionX B T E G) (h : Scale N B T V W E)
    (hx : x ≤ y) (hy : y ≤ N) (ha : 0 < A) (hn : N=A*B^2) (hh : high A κ (cutoff E))
    (hu : |(u:ℝ)| ≤ T) (hv : |(v:ℝ)| ≤ T) (hz : u*v ≠ 0) :
    ‖∑ n ∈ Ico x y, G (pathX N B T n) * turnZ (twistX A B T κ u v*n)‖ ≤
      2*(33*16*N/E^73000 + 20*16*N/E^33968) := by
  have eq (p : Mode) : twistX A B T κ u v + plain N B T p = slope A B T κ u v p.j p.m := by
    unfold twistX plain slope
    rw [hn]
    push_cast
    ring
  simp only [e.eval,runX,eq]
  exact twisted_interval h hx hy ha hn hh hu hv hz _ (fun p => (pool_iff B T E p).mp)
    e.a (fun _ => 0) (by norm_num) e.energy

def keptX (B T : ℕ) (E : ℝ) (a : Mode → ℂ) (x : DomainX) :=
  ∑ p ∈ pool B T E with retained p, a p * modeX (B*T) p x

theorem ExpansionX.drop (e : ExpansionX B T E G) (h : Scale N B T V W E)
    (hx : x ≤ y) (hy : y ≤ N) :
    ‖(∑ n ∈ Ico x y, G (pathX N B T n)) -
      ∑ n ∈ Ico x y, keptX B T E e.a (pathX N B T n)‖ ≤ 2*(53*16*N/E^73000) := by
  have r (S) := runX N B T x y S e.a 0
  have z : turnZ 0 = 1 := by simp [turnZ]
  simp only [zero_mul,z,mul_one,zero_add] at r
  simp only [e.eval,keptX,r]
  exact replace_interval h hx hy _ (fun p => (pool_iff B T E p).mp)
    e.a (fun _ => 0) (by norm_num) e.energy

end Mid
end Cost
end
end AuxNiceness.C3

/- MeanX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

def eraseX (p : Mode) : Mode := ⟨p.j,0,p.a,p.k,p.l⟩
def originX : Mode := ⟨0,0,0,0,0⟩
def mixX (D L : ℕ) (G : DomainX → ℂ) (t : ℝ) :=
  (∑ x ∈ nodes D L, G ((sampleX L x).1,t,(sampleX L x).2.2))/((nodes D L).card:ℂ)

variable {B T N V W : ℕ} {E : ℝ} {G : DomainX → ℂ}

theorem retained_mean (hd : 0 < B*T) (E : ℝ) :
    ∃ L : ℕ, 0 < L ∧ ∀ p ∈ pool B T E, ∀ x : DomainX,
      mixX (B*T) L (modeX (B*T) p) x.2.1 =
        if retained p then modeX (B*T) p x else 0 := by
  obtain ⟨L,hl,hi⟩ := code_injective B T E
  have hz : turnZ 0 = 1 := by simp [turnZ]
  have z : supported B T E originX := by
    simp only [supported,originX,Int.cast_zero,abs_zero]
    exact ⟨hd,by positivity,by positivity,by positivity,by positivity⟩
  refine ⟨L,hl,?_⟩
  intro p hp x
  have h := (pool_iff B T E p).mp hp
  have he : supported B T E (eraseX p) := by
    refine ⟨h.1,?_,h.2.2⟩
    simp only [eraseX,Int.cast_zero,abs_zero];positivity
  have eq : codeX L (eraseX p) = codeX L originX ↔ retained p := by
    rw [show codeX L (eraseX p) = codeX L originX ↔ eraseX p = originX from
      ⟨hi _ _ he z,congrArg _⟩]
    simp only [eraseX,originX,Mode.mk.injEq,retained]
    tauto
  have a := tensor_orth hd hl (code_mem hl he.1) (code_mem hl z.1)
  simp only [← tensor_eval hl,eq] at a
  have b (w : DomainX) : modeX (B*T) originX w = 1 := by
    simp [modeX,originX,waveX,χ,hz]
  simp only [b,map_one,mul_one] at a
  have t (w : DomainX) : modeX (B*T) p (w.1,x.2.1,w.2.2) =
      turnZ (p.m*x.2.1) * modeX (B*T) (eraseX p) w := by
    simp only [modeX,eraseX,Int.cast_zero,zero_mul,hz,mul_one]
    ring
  unfold mixX
  simp only [t,← mul_sum,a]
  by_cases hr : retained p
  · have hn : (nodes (B*T) L).card ≠ 0 := by
      simp only [nodes,card_product,card_range];positivity
    rw [ite_eq_left hr,ite_eq_left hr,mul_div_cancel_right₀ _ (by exact_mod_cast hn : ((nodes (B*T) L).card:ℂ) ≠ 0)]
    obtain ⟨k,l,a',j⟩ := hr
    simp [modeX,eraseX,waveX,k,l,a',j,χ,hz]
  simp [hr]

theorem ExpansionX.mix (e : ExpansionX B T E G) (h : Scale N B T V W E) :
    ∃ L : ℕ, 0 < L ∧ ∀ x y : ℕ, x ≤ y → y ≤ N →
    ‖(∑ n ∈ Ico x y, G (pathX N B T n)) -
      ∑ n ∈ Ico x y, mixX (B*T) L G (n/(4*(N:ℝ)))‖ ≤ 2*(53*16*N/E^73000) := by
  obtain ⟨L,hl,he⟩ := retained_mean (Nat.mul_pos h.bp h.tp) E
  have eq (x : DomainX) : mixX (B*T) L G x.2.1 = keptX B T E e.a x := by
    unfold mixX keptX
    simp only [e.eval]
    rw [sum_comm,sum_filter]
    simp only [div_eq_mul_inv,sum_mul,← mul_sum]
    apply sum_congr rfl
    intro p hp
    have hh := he p hp x
    simp only [mixX,div_eq_mul_inv] at hh
    rw [mul_assoc,hh]
    split <;> simp
  refine ⟨L,hl,?_⟩
  intro x y hx hy
  have ee (n : ℕ) := eq (pathX N B T n)
  simp only [pathX] at ee
  simpa only [pathX,ee] using e.drop h hx hy

end Mid
end Cost
end
end AuxNiceness.C3

/- RayX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

variable {M H : ℕ}

theorem ray_parse (hm : 0 < M) (hu : H ≤ M) (x y : ℝ) :
    ∑ i ∈ range M, ‖ray M H i x - ray M H i y‖^2 ≤
      M*H*(16*H* |x-y|)^2 := by
  let b := fun j : ℕ => turnZ (-(j*x))-turnZ (-(j*y))
  let c := fun j : ℕ => if j < H then b j else 0
  have e (i) : ray M H i x-ray M H i y = polySum M (range M) id c i := by
    unfold ray polySum
    rw [← sum_subset (range_mono hu) (f:=fun j => c j * rootZ M^(id j*i)) (by
      intro j _ hj;simp [c,show ¬ j < H by simpa using hj]),← sum_sub_distrib]
    apply sum_congr rfl
    intro j hj
    rw [id_eq,root_turn,show c j = b j by simp [c,mem_range.mp hj]]
    unfold b
    rw [sub_mul,← turn_add,← turn_add,Nat.cast_mul]
    congr 2 <;> ring
  simp only [e,Complex.sq_norm,scalar_parseval hm]
  rw [← sum_subset (range_mono hu) (f:=fun j => Complex.normSq (c j)) (by
    intro j _ hj;simp [c,show ¬ j < H by simpa using hj]),mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply le_trans (b:=∑ _j ∈ range H, (16*H* |x-y|)^2)
  · apply sum_le_sum
    intro j hj
    have hj' : (j:ℝ) ≤ H := by exact_mod_cast (mem_range.mp hj).le
    rw [← Complex.sq_norm,show c j=b j by simp [c,mem_range.mp hj]]
    apply pow_le_pow_left₀ (norm_nonneg _)
    apply (turn_lip _ _).trans
    rw [show -(j*x) - -(j*y) = -(j*(x-y)) by ring,abs_neg,abs_mul,
      abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) j),← mul_assoc]
    gcongr
  simp

theorem ray_norm (hm : 0 < M) (hh : 0 < H) (hu : H ≤ M) (x : ℝ) :
    ∑ i ∈ range M, ‖ray M H i x‖^2 = M*(H:ℝ) := by
  have h := partition hm hh hu x
  simp only [weight,div_eq_mul_inv,← sum_mul] at h
  rw [← div_eq_mul_inv] at h
  exact (div_eq_one_iff_eq (by positivity)).mp h

theorem weight_lip (hm : 0 < M) (hh : 0 < H) (hu : H ≤ M) (x y : ℝ) :
    ∑ i ∈ range M, |weight M H i x-weight M H i y| ≤ 32*H* |x-y| := by
  let d := fun i => ‖ray M H i x-ray M H i y‖
  have h (z) : ∑ i ∈ range M, d i * ‖ray M H i z‖ ≤ (M:ℝ)*H*(16*H* |x-y|) := by
    apply le_of_sq_le_sq _ (by positivity)
    apply (sum_mul_sq_le_sq_mul_sq (range M) d (fun i => ‖ray M H i z‖)).trans
    rw [ray_norm hm hh hu]
    apply (mul_le_mul_of_nonneg_right (ray_parse hm hu x y) (by positivity : 0 ≤ (M:ℝ)*H)).trans_eq
    ring
  have he (i : ℕ) : |weight M H i x-weight M H i y| * ((M:ℝ)*H) ≤
      d i*‖ray M H i x‖ + d i*‖ray M H i y‖ := by
    rw [weight,weight,← sub_div,abs_div,abs_of_pos (by positivity : 0 < (M:ℝ)*H),
      div_mul_cancel₀ _ (by positivity),sq_sub_sq,abs_mul,abs_of_nonneg (by positivity :
        0 ≤ ‖ray M H i x‖ + ‖ray M H i y‖),← mul_add,mul_comm]
    exact mul_le_mul_of_nonneg_right (abs_norm_sub_norm_le _ _) (by positivity)
  apply le_of_mul_le_mul_right _ (by positivity : 0 < (M:ℝ)*H)
  rw [sum_mul]
  apply (sum_le_sum (fun i _ => he i)).trans
  rw [sum_add_distrib]
  linarith only [h x,h y]

end Mid
end Cost
end
end AuxNiceness.C3

/- LipX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

variable {S M U V H : ℕ}

theorem blur_lip (hm : 0 < M) (hh : 0 < H) (hu : H ≤ M) (x y : ℝ)
    (f g : ℕ → ℂ) (hf : ∀ i < M, ‖f i‖ ≤ 2) {d : ℝ} (hd : ∀ i < M, ‖f i-g i‖ ≤ d) :
    ‖blurX M H f x-blurX M H g y‖ ≤ 64*H* |x-y|+d := by
  apply (norm_sub_le_norm_sub_add_norm_sub _ (blurX M H f y) _).trans
  apply add_le_add
  · unfold blurX
    rw [← sum_sub_distrib]
    apply (norm_sum_le _ _).trans
    apply le_trans (b:=∑ i ∈ range M, |weight M H i x-weight M H i y| *2)
    · apply sum_le_sum
      intro i hi
      rw [← sub_mul,norm_mul,← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs]
      exact mul_le_mul_of_nonneg_left (hf i (mem_range.mp hi)) (abs_nonneg _)
    rw [← sum_mul]
    linarith only [weight_lip hm hh hu x y]
  have e : blurX M H f y-blurX M H g y = blurX M H (fun i => f i-g i) y := by
    simp only [blurX,mul_sub,sum_sub_distrib]
  rw [e]
  exact capX hm hh hu hd y

theorem smooth_lip (hu : 0 < U) (hv : 0 < V) (hs : U ≤ S) (hm : V ≤ M)
    {F : Test} (hf : ∀ i < S, ∀ j < M, ∀ k < M, ‖F i j k‖ ≤ 2) (x y : SpaceX) :
    ‖smoothX S M U V F x-smoothX S M U V F y‖ ≤
      64*U* |x.1-y.1|+(64*V* |x.2.1-y.2.1|+64*V* |x.2.2-y.2.2|) := by
  have hp := hv.trans_le hm
  unfold smoothX
  apply blur_lip (hu.trans_le hs) hu hs
  · intro i hi
    exact capX hp hv hm (fun j hj => capX hp hv hm (hf i hi j hj) _) _
  intro i hi
  apply blur_lip hp hv hm
  · intro j hj
    exact capX hp hv hm (hf i hi j hj) _
  intro j hj
  simpa only [add_zero] using blur_lip hp hv hm x.2.2 y.2.2 (F i j) (F i j)
    (hf i hi j hj) (d:=0) (by simp)

theorem conjugate_product {a b c d : ℂ} {R : ℝ} (ha : ‖a‖ ≤ R) (hd : ‖d‖ ≤ R) :
    ‖a*(starRingEnd ℂ) b-c*(starRingEnd ℂ) d‖ ≤ R*‖b-d‖ + ‖a-c‖*R := by
  rw [show a*(starRingEnd ℂ) b-c*(starRingEnd ℂ) d =
    a*(starRingEnd ℂ) (b-d)+(a-c)*(starRingEnd ℂ) d by rw [map_sub];ring]
  apply (norm_add_le _ _).trans
  rw [norm_mul,norm_mul,Complex.norm_conj,Complex.norm_conj]
  exact add_le_add (mul_le_mul_of_nonneg_right ha (norm_nonneg _))
    (mul_le_mul_of_nonneg_left hd (norm_nonneg _))

end Mid
end Cost
end
end AuxNiceness.C3

/- ShiftX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T H S M U V : ℕ} {u v : ℤ} {E : ℝ} {F : Test}

theorem ReadyX.pair_lip (h : ReadyX N B T H S M U V E u v F)
    {x y : ℝ} (hx : |x| ≤ 2) (hy : |y| ≤ 2) (z : SpaceX) :
    ‖pairX B T v x (smoothX S M U V F) z - pairX B T v y (smoothX S M U V F) z‖ ≤
      2176*B*T*E^8* |x-y| := by
  have tp := h.t
  have bp := (pow_pos tp 2).trans_le h.fit
  have ht : (T:ℝ)^2 ≤ B := by exact_mod_cast h.fit
  have tb : (T:ℝ) ≤ B := by
    have : 1 ≤ (T:ℝ) := by exact_mod_cast (show 1 ≤ T from tp)
    nlinarith
  have ep : 0 < E := by linarith [h.large]
  have a : (U:ℝ)* |(v:ℝ)| /T ≤ B*T*E^8 := by
    rw [div_le_iff₀ (by positivity)]
    apply (mul_le_mul h.lo h.dv (abs_nonneg _) (by positivity)).trans
    linarith only [mul_le_mul_of_nonneg_right tb (by positivity : 0 ≤ (T:ℝ)^2*E^8)]
  have b : (V:ℝ)*(v:ℝ)^2/B ≤ B*T*E^8 := by
    rw [div_le_iff₀ (by positivity)]
    have e := (pow_le_pow_left₀ (abs_nonneg _) h.dv 2).trans ht
    rw [sq_abs] at e
    exact mul_le_mul h.hi e (sq_nonneg _) (by positivity)
  have c : (V:ℝ)* |(v:ℝ)| /T ≤ B*T*E^8 :=
    (div_le_iff₀ (by positivity)).mpr (mul_le_mul h.hi h.dv (abs_nonneg _) (by positivity))
  have e : |x^2-y^2| ≤ 4* |x-y| := by
    rw [sq_sub_sq,abs_mul]
    exact mul_le_mul_of_nonneg_right ((abs_add_le _ _).trans (by linarith)) (abs_nonneg _)
  have cap := smoothX_cap h.up h.vp h.sizeS h.sizeM h.cap
  unfold pairX
  apply (conjugate_product (cap _) (cap _)).trans
  rw [sub_self,norm_zero,zero_mul,add_zero]
  apply (mul_le_mul_of_nonneg_left
    (smooth_lip h.up h.vp h.sizeS h.sizeM h.cap _ _) (by norm_num : (0:ℝ) ≤ 2)).trans
  simp only [shearX,horizontalX,add_sub_add_left_eq_sub,← sub_div,← mul_sub,
    ← sub_mul,abs_div,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) T),
    abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) B),abs_of_pos (by norm_num : (0:ℝ)<2),
    abs_of_pos (by norm_num : (0:ℝ)<3),abs_of_nonneg (sq_nonneg (v:ℝ))]
  have g := mul_le_mul_of_nonneg_right e (by positivity : 0 ≤ (V:ℝ)* |(v:ℝ)| /T)
  simp only [div_eq_mul_inv] at a b c g ⊢
  linarith only [mul_le_mul_of_nonneg_right a (abs_nonneg (x-y)),
    mul_le_mul_of_nonneg_right b (abs_nonneg (x-y)),mul_le_mul_of_nonneg_right c (abs_nonneg (x-y)),
    g]

theorem ReadyX.four_lip (h : ReadyX N B T H S M U V E u v F)
    {x y : ℝ} (hx : |x| ≤ 1) (hy : |y| ≤ 1) (r : ℕ) (z : SpaceX) :
    ‖fourX B T u v (smoothX S M U V F) r x z - fourX B T u v (smoothX S M U V F) r y z‖ ≤
      17408*B*T*E^8* |x-y| := by
  have cap := smoothX_cap h.up h.vp h.sizeS h.sizeM h.cap
  have hc (a : ℝ) (w) : ‖pairX B T v a (smoothX S M U V F) w‖ ≤ 4 := by
    rw [pairX,norm_mul,Complex.norm_conj]
    exact (mul_le_mul (cap _) (cap _) (norm_nonneg _) (by norm_num)).trans (by norm_num)
  have ht := h.t
  have e : |(u:ℝ)/T| ≤ 1 := by
    rw [abs_div,abs_of_pos (by positivity : 0 < (T:ℝ)),div_le_one (by positivity)]
    exact h.du
  have g {a : ℝ} (ha : |a| ≤ 1) : |a+u/T| ≤ 2 :=
    (abs_add_le _ _).trans (by linarith)
  unfold fourX
  apply (conjugate_product (hc _ _) (hc _ _)).trans
  apply (add_le_add (mul_le_mul_of_nonneg_left (h.pair_lip (g hx) (g hy) _) (by norm_num : (0:ℝ) ≤ 4))
    (mul_le_mul_of_nonneg_right (h.pair_lip (hx.trans (by norm_num)) (hy.trans (by norm_num)) _)
      (by norm_num : (0:ℝ) ≤ 4))).trans
  rw [add_sub_add_right_eq_sub]
  exact le_of_eq (by ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- MomentX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

open Carry
variable {M H s : ℕ}

theorem shift_weight {n i : ℕ} (hm : 0 < M) (H : ℕ) :
    weight M H ((n+i)%M) (n/(M:ℝ)) = kernel M H i := by
  have he (j : ℕ) : turnZ (j*((((n+i)%M:ℕ):ℝ)/M-n/(M:ℝ))) = (rootZ M^i)^j := by
    let d := (n+i)/M
    have e : (((n+i)%M:ℕ):ℝ) + M*(d:ℝ) = n+(i:ℝ) := by exact_mod_cast Nat.mod_add_div (n+i) M
    rw [← pow_mul,root_turn,Nat.cast_mul]
    have t : turnZ (-((j:ℝ)*d)) = 1 := by
      simpa using turn_int (-((j:ℤ)*d))
    rw [show j*((((n+i)%M:ℕ):ℝ)/M-n/(M:ℝ)) = i*j/(M:ℝ)+ -(j*(d:ℝ)) by
          rw [eq_sub_of_add_eq e];field_simp;ring,turn_add,t,mul_one]
  simp only [weight,ray,he,kernel,fejerRaw,Complex.sq_norm]

theorem rotate_sum (hm : 0 < M) {n : ℕ} (hn : n < M) (f : ℕ → ℂ) :
    ∑ i ∈ range M, f ((n+i)%M) = ∑ i ∈ range M, f i := by
  have e (i) (hi : i < M) : (n+i)%M = if n+i<M then n+i else n+i-M := by
    split
    · exact Nat.mod_eq_of_lt (by omega)
    rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)]
  apply sum_bij (fun i _ => (n+i)%M)
  · exact fun _ _ => mem_range.mpr (Nat.mod_lt _ hm)
  · intro i hi j hj
    rw [e i (mem_range.mp hi),e j (mem_range.mp hj)]
    have := mem_range.mp hi;have := mem_range.mp hj
    split_ifs <;> omega
  · intro j hj
    have h := mem_range.mp hj
    by_cases h' : n ≤ j
    · exact ⟨j-n,mem_range.mpr (by omega),by rw [e _ (by omega),ite_eq_left (by omega)];omega⟩
    exact ⟨M+j-n,mem_range.mpr (by omega),by rw [e _ (by omega),ite_eq_right (by omega)];omega⟩
  intros;rfl

theorem shifted_blur (hm : 0 < M) {n : ℕ} (hn : n < M) (H : ℕ) (f : ℕ → ℂ) :
    blurX M H f (n/(M:ℝ)) = filtered M H f n := by
  unfold blurX
  rw [← rotate_sum hm hn]
  simp only [shift_weight hm,filtered]

def distX (M i : ℕ) := ((min i (M-i):ℕ):ℝ)

theorem momentX (hm : 0 < M) (hp : 0 < H) (hs : M ≤ 2^s) :
    ∑ i ∈ range M, kernel M H i * distX M i ≤ 16*M*((s:ℝ)+1)/H := by
  have hh : ∑ i ∈ range M, invW i ≤ (s:ℝ)+1 :=
    (sum_le_sum_of_subset_of_nonneg (range_mono hs) (fun _ _ _ => by unfold invW;positivity)).trans (harmonicW s)
  apply le_trans (b:=∑ i ∈ range M, (8*(M:ℝ)/H)*(invW i+invW (M-1-i)))
  · apply sum_le_sum
    intro i hi
    let d := min i (M-i)
    have e : kernel M H i * distX M i ≤ (8*(M:ℝ)/H)*invW d := by
      change kernel M H i * (d:ℝ) ≤ _
      by_cases hd : d=0
      · rw [hd,Nat.cast_zero,mul_zero];unfold invW;positivity
      have h : 1 ≤ (d:ℝ) := by exact_mod_cast (show 1 ≤ d by omega)
      have a : 0 ≤ fejerRaw M H i := Complex.normSq_nonneg _
      have g : fejerRaw M H i * (d:ℝ)^2 ≤ 4*(M:ℝ)^2 := fejer_decay hm (mem_range.mp hi) H
      rw [kernel,invW,div_mul_eq_mul_div,div_mul_div_comm,mul_one,div_le_div_iff₀ (by positivity) (by positivity)]
      linarith only [mul_le_mul_of_nonneg_right g (Nat.cast_nonneg (α:=ℝ) H),
        mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ fejerRaw M H i * d * H)]
    apply e.trans
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    unfold d
    rcases min_choice i (M-i) with h|h
    · rw [h];exact le_add_of_nonneg_right (by unfold invW;positivity)
    rw [h]
    apply le_add_of_nonneg_of_le (by unfold invW;positivity)
    unfold invW
    exact one_div_le_one_div_of_le (by positivity) (by gcongr;omega)
  rw [← mul_sum,sum_add_distrib,sum_range_reflect]
  apply (mul_le_mul_of_nonneg_left (add_le_add hh hh) (by positivity : 0 ≤ 8*(M:ℝ)/H)).trans_eq
  ring

end Mid
end Cost
end
end AuxNiceness.C3

/- SlowX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T H S M U V : ℕ} {u v : ℤ} {E : ℝ} {F : Test}

theorem fold_bound (hn : 0 < N) {i : ℕ} (hi : i < 4*N) :
    |foldX N i| ≤ 1 := by
  have h : (i:ℝ) < 4*N := by exact_mod_cast hi
  unfold foldX
  rw [abs_le]
  split
  · have e : (i:ℝ) ≤ N := by exact_mod_cast (by assumption : i ≤ N)
    constructor <;> field_simp <;> linarith
  · have e : (N:ℝ) ≤ i := by exact_mod_cast (show N ≤ i by omega)
    constructor <;> field_simp <;> linarith

theorem fold_distance {n i : ℕ} (hn : 0 < N) (hx : n ≤ N) (hi : i < 4*N) :
    |foldX N ((n+i)%(4*N)) - n/(N:ℝ)| ≤ distX (4*N) i/N := by
  let j := (n+i)%(4*N)
  have hj : j = if n+i < 4*N then n+i else n+i-4*N := by
    unfold j
    split
    · exact Nat.mod_eq_of_lt (by omega)
    rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)]
  let d := min i (4*N-i)
  have e : |foldX N j*N - n| ≤ (d:ℝ) := by
    rw [abs_le,foldX]
    split
    · rw [div_mul_cancel₀ _ (by positivity)]
      have a : -(d:ℤ) ≤ (j:ℤ)-n := by unfold d;split_ifs at hj <;> omega
      have b : (j:ℤ)-n ≤ d := by unfold d;split_ifs at hj <;> omega
      exact ⟨by exact_mod_cast a,by exact_mod_cast b⟩
    rw [show (4-j/(N:ℝ))/3*N=(4*N-j)/3 by field_simp]
    have a : -(3*(d:ℤ)) ≤ 4*(N:ℤ)-j-3*n := by unfold d;split_ifs at hj <;> omega
    have b : 4*(N:ℤ)-j-3*n ≤ 3*d := by unfold d;split_ifs at hj <;> omega
    have a' : -(3*(d:ℝ)) ≤ 4*(N:ℝ)-j-3*n := by exact_mod_cast a
    have b' : 4*(N:ℝ)-j-3*n ≤ 3*d := by exact_mod_cast b
    constructor <;> linarith
  rw [le_div_iff₀ (by positivity),show ∀ x : ℝ, |x| * N = |x*N| by intro x;rw [abs_mul,abs_of_pos (by positivity : (0:ℝ)<N)],sub_mul,div_mul_cancel₀ _ (by positivity)]
  exact e

theorem blur_error {s n : ℕ} (hn : 0 < N) (hx : n ≤ N) (hs : 4*N ≤ 2^s)
    (hh : H ≤ 4*N) (hp : 0 < H) (g : ℝ → ℂ) {C : ℝ} (hc : 0 ≤ C)
    (hg : ∀ a b, |a| ≤ 1 → |b| ≤ 1 → ‖g a-g b‖ ≤ C* |a-b|) :
    ‖blurX (4*N) H (fun i => g (foldX N i)) (n/(4*(N:ℝ))) - g (n/(N:ℝ))‖ ≤
      64*C*((s:ℝ)+1)/H := by
  have hm : 0 < 4*N := by omega
  have he : |n/(N:ℝ)| ≤ 1 := by
    rw [abs_of_nonneg (by positivity),div_le_one (by positivity)]
    exact_mod_cast hx
  have e : g (n/(N:ℝ)) = ∑ i ∈ range (4*N), (kernel (4*N) H i:ℂ)*g (n/(N:ℝ)) := by
    rw [← sum_mul,← Complex.ofReal_sum,kernel_sum hm hh hp,Complex.ofReal_one,one_mul]
  rw [← show ((4*N:ℕ):ℝ) = 4*N by push_cast;rfl,shifted_blur hm (by omega),filtered]
  conv_lhs => arg 1;rhs;rw [e]
  rw [← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=∑ i ∈ range (4*N), kernel (4*N) H i * distX (4*N) i * (C/N))
  · apply sum_le_sum
    intro i hi
    rw [← mul_sub,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (kernel_pos _ _ _)]
    have a := hg _ _ (fold_bound hn (Nat.mod_lt (n+i) hm)) he
    apply (mul_le_mul_of_nonneg_left (a.trans (mul_le_mul_of_nonneg_left
      (fold_distance hn hx (mem_range.mp hi)) hc)) (kernel_pos (4*N) H i)).trans_eq
    ring
  rw [← sum_mul]
  apply (mul_le_mul_of_nonneg_right (momentX hm hp hs) (by positivity : 0 ≤ C/N)).trans_eq
  push_cast
  field_simp
  ring

end Mid
end Cost
end
end AuxNiceness.C3

/- TransferX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T H S M U V : ℕ} {u v : ℤ} {E : ℝ} {F : Test}

def targetX (B T : ℕ) (u v : ℤ) (f : SpaceX → ℂ) (x : DomainX) :=
  fourX B T u v f (x.1%(B*T)) (4*x.2.1) x.2.2
def errX (B T H s : ℕ) (E : ℝ) :=
  64*(17408*(B:ℝ)*T*E^8)*((s:ℝ)+1)/H

variable {s : ℕ}
theorem ReadyX.transfer (h : ReadyX N B T H S M U V E u v F)
    (hs : 4*N ≤ 2^s) {n : ℕ} (hn : n ≤ N) (r : ℕ) (z : SpaceX) :
    ‖polished N B T H u v (smoothX S M U V F) (r,n/(4*(N:ℝ)),z) -
      targetX B T u v (smoothX S M U V F) (r,n/(4*(N:ℝ)),z)‖ ≤ errX B T H s E := by
  have np : 0 < N := by have := h.sizeH;have := h.pos;omega
  simp only [polished,sliceX,targetX,show 4*(n/(4*(N:ℝ)))=n/(N:ℝ) by field_simp]
  exact blur_error np hn hs h.sizeH h.pos
    (fun a => fourX B T u v (smoothX S M U V F) (r%(B*T)) a z)
    (by positivity) (fun _ _ a b => h.four_lip a b _ _)

theorem mix_error {D L : ℕ} (hd : 0 < D) (hl : 0 < L)
    (f g : DomainX → ℂ) (t δ : ℝ) (h : ∀ r z, ‖f (r,t,z)-g (r,t,z)‖ ≤ δ) :
    ‖mixX D L f t - mixX D L g t‖ ≤ δ := by
  have hp : 0 < (nodes D L).card := by simp only [nodes,card_product,card_range];positivity
  rw [mixX,mixX,← sub_div,norm_div,Complex.norm_natCast,div_le_iff₀ (by positivity),
    ← sum_sub_distrib,mul_comm δ,← nsmul_eq_mul,← sum_const]
  exact (norm_sum_le _ _).trans (sum_le_sum (fun _ _ => h _ _))

theorem range_error {x y : ℕ} (hy : y ≤ N) (f g : ℕ → ℂ) {δ : ℝ} (hp : 0 ≤ δ)
    (h : ∀ n ≤ N, ‖f n-g n‖ ≤ δ) :
    ‖(∑ n ∈ Ico x y, f n)-(∑ n ∈ Ico x y, g n)‖ ≤ N*δ := by
  rw [← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  apply (sum_le_sum (s:=Ico x y) (fun i hi => h i ((mem_Ico.mp hi).2.le.trans hy))).trans
  rw [sum_const,nsmul_eq_mul,Nat.card_Ico]
  exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (by omega)) hp

theorem pass_twist {x y : ℕ} (hy : y ≤ N) (f g : DomainX → ℂ) (θ : ℝ)
    {δ R : ℝ} (hp : 0 ≤ δ)
    (h : ∀ n ≤ N, ‖f (pathX N B T n)-g (pathX N B T n)‖ ≤ δ)
    (hf : ‖∑ n ∈ Ico x y, f (pathX N B T n) * turnZ (θ*n)‖ ≤ R) :
    ‖∑ n ∈ Ico x y, g (pathX N B T n) * turnZ (θ*n)‖ ≤ R+N*δ := by
  rw [add_comm]
  apply (norm_le_norm_sub_add _ _).trans (add_le_add _ hf)
  apply range_error hy _ _ hp
  intro n hn
  rw [← sub_mul,norm_mul,turn_norm,mul_one,norm_sub_rev]
  exact h n hn

theorem pass_mix {x y L : ℕ} (hy : y ≤ N) (hd : 0 < B*T) (hl : 0 < L)
    (f g : DomainX → ℂ) {δ R : ℝ} (hp : 0 ≤ δ)
    (h : ∀ n : ℕ, n ≤ N → ∀ r z, ‖f (r,n/(4*(N:ℝ)),z)-g (r,n/(4*(N:ℝ)),z)‖ ≤ δ)
    (hf : ‖(∑ n ∈ Ico x y, f (pathX N B T n)) -
      ∑ n ∈ Ico x y, mixX (B*T) L f (n/(4*(N:ℝ)))‖ ≤ R) :
    ‖(∑ n ∈ Ico x y, g (pathX N B T n)) -
      ∑ n ∈ Ico x y, mixX (B*T) L g (n/(4*(N:ℝ)))‖ ≤ R+2*N*δ := by
  have a := range_error (x:=x) hy (fun n => f (pathX N B T n)) (fun n => g (pathX N B T n))
    hp (fun _ hn => h _ hn _ _)
  have b := range_error (x:=x) hy (fun n => mixX (B*T) L f (n/(4*(N:ℝ))))
    (fun n => mixX (B*T) L g (n/(4*(N:ℝ)))) hp (fun _ hn => mix_error hd hl f g _ _ (h _ hn))
  rw [norm_sub_rev] at a
  rw [show R+2*N*δ=N*δ+(R+N*δ) by ring]
  exact (norm_sub_le_norm_sub_add_norm_sub _ _ _).trans (add_le_add a
    ((norm_sub_le_norm_sub_add_norm_sub _ _ _).trans (add_le_add hf b)))

end Mid
end Cost
end
end AuxNiceness.C3

/- ChooseX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T H S M U V : ℕ} {u v : ℤ} {E : ℝ} {F : Test}

def degS (T : ℕ) (E : ℝ) := ⌊(T:ℝ)^2*E^8⌋₊
def degC (B T : ℕ) (E : ℝ) := ⌊(B:ℝ)*T*E^8⌋₊
def degH (B T : ℕ) (E : ℝ) := ⌊(B:ℝ)*T*E^60⌋₊

variable {P Q s : ℕ}
theorem ScaleX_ready (h : Scale N B T P Q E) (ht : T^2 ≤ B)
    (hs : N ≤ S) (hm : N ≤ M) (hu : |(u:ℝ)| ≤ T) (hv : |(v:ℝ)| ≤ T)
    (hf : ∀ i < S, ∀ j < M, ∀ k < M, ‖F i j k‖ ≤ 2) :
    ReadyX N B T (degH B T E) S M (degS T E) (degC B T E) E u v F := by
  have e : 1 ≤ E := by linarith [h.large]
  have ep : 0 < E := by linarith
  have b : (1:ℝ) ≤ B := by exact_mod_cast (show 1 ≤ B from h.bp)
  have t : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T from h.tp)
  have a : (T:ℝ)^2*E^8 ≤ B*T*E^8 := by
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    exact (show (T:ℝ)^2 ≤ B by exact_mod_cast ht).trans (le_mul_of_one_le_right (by positivity) t)
  have c : (B:ℝ)*T*E^8 ≤ B*T*E^60 :=
    mul_le_mul_of_nonneg_left (pow_le_pow_right₀ e (by decide)) (by positivity)
  have d : (B:ℝ)*T*E^60 ≤ N := by
    apply le_trans _ (h.realfit (i:=2) (j:=1) (by decide) (by decide))
    rw [pow_one,mul_assoc]
    have te := mul_le_mul_of_nonneg_right h.time (by positivity : 0 ≤ E^60)
    rw [← pow_add] at te
    exact mul_le_mul (by exact_mod_cast h.b)
      (te.trans ((pow_le_pow_right₀ e (by decide : 8001+60 ≤ 100000)).trans h.slack))
      (by positivity) (by positivity)
  have p : 1 ≤ (T:ℝ)^2*E^8 := one_le_mul_of_one_le_of_one_le (one_le_pow₀ t) (one_le_pow₀ e)
  have floor_le {x : ℝ} (hx : 1 ≤ x) (hn : x ≤ N) : ⌊x⌋₊ ≤ N :=
    Nat.cast_le (α:=ℝ) |>.mp ((Nat.floor_le (by linarith : 0 ≤ x)).trans hn)
  refine ⟨⟨h.tp,ht,h.large,Nat.floor_le (by positivity),Nat.floor_le (by positivity)⟩,
    Nat.floor_pos.mpr p,Nat.floor_pos.mpr (p.trans a),
    (floor_le p (a.trans (c.trans d))).trans hs,(floor_le (p.trans a) (c.trans d)).trans hm,
    Nat.floor_pos.mpr (p.trans (a.trans c)),(floor_le (p.trans (a.trans c)) d).trans (by omega),
    Nat.floor_le (by positivity),hu,hv,hf⟩

theorem rateX (hb : 0 < B) (ht : 0 < T) (he : 2228224 ≤ E) (hs : (s:ℝ)+1 ≤ E) :
    errX B T (degH B T E) s E ≤ 1/E^50 := by
  have ep : 0 < E := by linarith
  have p : 1 ≤ E := by linarith
  have b : (1:ℝ) ≤ B := by exact_mod_cast (show 1 ≤ B from hb)
  have t : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T from ht)
  have a : 1 ≤ (B:ℝ)*T*E^60 := one_le_mul_of_one_le_of_one_le
    (one_le_mul_of_one_le_of_one_le b t) (one_le_pow₀ p)
  have l : 1 ≤ (degH B T E:ℝ) := by
    exact_mod_cast (show 1 ≤ degH B T E from Nat.floor_pos.mpr a)
  have u : (B:ℝ)*T*E^60 ≤ 2*degH B T E := by
    have h := Nat.lt_floor_add_one ((B:ℝ)*T*E^60)
    unfold degH at l ⊢
    linarith
  unfold errX
  rw [div_le_div_iff₀ (by linarith) (by positivity)]
  have q := mul_le_mul he hs (by positivity) (by positivity)
  have g := mul_le_mul_of_nonneg_right q (by positivity : 0 ≤ (B:ℝ)*T*E^58)
  linarith only [g,u]

end Mid
end Cost
end
end AuxNiceness.C3

/- ApplyX -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T H S M U V : ℕ} {u v : ℤ} {E : ℝ} {F : Test}

def comparisonX (B T S M : ℕ) (E : ℝ) (u v : ℤ) (F : Test) :=
  targetX B T u v (smoothX S M (degS T E) (degC B T E) F)

theorem smallX (N : ℕ) (he : 2228224 ≤ E) {d : ℕ} (hd : 51 ≤ d) :
    (N:ℝ)/E^d ≤ N/E^50/2228224 := by
  have ep : 0 < E := by linarith
  have h : E^50*2228224 ≤ E^d := by
    apply (mul_le_mul_of_nonneg_left he (by positivity : 0 ≤ E^50)).trans
    rw [← pow_succ]
    exact pow_le_pow_right₀ (by linarith) hd
  calc
    _ ≤ (N:ℝ)/(E^50*2228224) := div_le_div_of_nonneg_left (by positivity) (by positivity) h
    _ = _ := by ring

theorem error_twistX (N : ℕ) (he : 2228224 ≤ E) :
    2*(33*16*N/E^73000+20*16*N/E^33968)+N*(1/E^50) ≤ 2*N/E^50 := by
  have hp : 0 < E := by linarith
  have a := smallX N he (by decide : 51 ≤ 73000)
  have b := smallX N he (by decide : 51 ≤ 33968)
  simp only [div_eq_mul_inv] at a b ⊢
  linarith only [a,b,(by positivity : 0 ≤ (N:ℝ)*(E^50)⁻¹)]

theorem error_plainX (N : ℕ) (he : 2228224 ≤ E) :
    2*(53*16*N/E^73000)+2*N*(1/E^50) ≤ 3*N/E^50 := by
  have hp : 0 < E := by linarith
  have a := smallX N he (by decide : 51 ≤ 73000)
  simp only [div_eq_mul_inv] at a ⊢
  linarith only [a,(by positivity : 0 ≤ (N:ℝ)*(E^50)⁻¹)]

variable {s P Q A : ℕ} {κ : ℤ}

theorem short_twistX (sc : Scale N B T P Q E) (ht : T^2 ≤ B) (he : 2228224 ≤ E)
    (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (ha : 0 < A) (hn : N=A*B^2) (hh : high A κ (cutoff E))
    (hu : |(u:ℝ)| ≤ T) (hv : |(v:ℝ)| ≤ T) (hz : u*v ≠ 0)
    (hS : N ≤ S) (hM : N ≤ M) (hf : ∀ i < S, ∀ j < M, ∀ k < M, ‖F i j k‖ ≤ 2)
    {x y : ℕ} (hx : x ≤ y) (hy : y ≤ N) :
    ‖∑ n ∈ Ico x y, comparisonX B T S M E u v F (pathX N B T n) *
      turnZ (twistX A B T κ u v*n)‖ ≤ 2*N/E^50 := by
  have h := ScaleX_ready sc ht hS hM hu hv hf
  obtain ⟨e⟩ := expansionX h
  have ep : 0 < E := by linarith
  apply le_trans _ (error_twistX N he)
  exact pass_twist hy _ _ _ (by positivity) (fun n hn' =>
    (h.transfer hs hn' n (pathX N B T n).2.2).trans (rateX sc.bp sc.tp he hw))
    (e.twist sc hx hy ha hn hh hu hv hz)

theorem short_plainX (sc : Scale N B T P Q E) (ht : T^2 ≤ B) (he : 2228224 ≤ E)
    (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (hu : |(u:ℝ)| ≤ T) (hv : |(v:ℝ)| ≤ T)
    (hS : N ≤ S) (hM : N ≤ M) (hf : ∀ i < S, ∀ j < M, ∀ k < M, ‖F i j k‖ ≤ 2) :
    ∃ L : ℕ, 0 < L ∧ ∀ x y : ℕ, x ≤ y → y ≤ N →
      ‖(∑ n ∈ Ico x y, comparisonX B T S M E u v F (pathX N B T n)) -
        ∑ n ∈ Ico x y, mixX (B*T) L (comparisonX B T S M E u v F) (n/(4*(N:ℝ)))‖ ≤
        3*N/E^50 := by
  have h := ScaleX_ready sc ht hS hM hu hv hf
  obtain ⟨e⟩ := expansionX h
  have ep : 0 < E := by linarith
  obtain ⟨L,hl,hm⟩ := e.mix sc
  refine ⟨L,hl,?_⟩
  intro x y hx hy
  apply le_trans _ (error_plainX N he)
  exact pass_mix hy (Nat.mul_pos sc.bp sc.tp) hl _ _ (by positivity) (fun _ hn r z =>
    (h.transfer hs hn r z).trans (rateX sc.bp sc.tp he hw)) (hm x y hx hy)

end Mid
end Cost
end
end AuxNiceness.C3

































































