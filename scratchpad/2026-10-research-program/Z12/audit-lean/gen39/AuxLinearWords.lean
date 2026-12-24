import AuxUntwisted

/- LinearAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

def windowAB (D W : ℕ) (x : ℤ) := x / (D:ℤ) % (W:ℤ)

theorem window_addAB (hd : 0 < D) (x t : ℤ) :
    windowAB D W (x + D*W*t) = windowAB D W x := by
  unfold windowAB
  rw [mul_assoc,Int.add_mul_ediv_left _ _ (by exact_mod_cast hd.ne'),Int.add_mul_emod_self_left]

theorem linearAB (hd : 0 < D) (h : D*W ∣ P^2) (a z : ℤ) (j : ℕ) (hj : j=2 ∨ j=3) :
    windowAB D W ((a+P*z)^j) = windowAB D W (a^j + j*a^(j-1)*P*z) := by
  obtain ⟨k,hk⟩ := h
  have e : (P:ℤ)^2 = D*W*(k:ℤ) := by exact_mod_cast hk
  rcases hj with rfl|rfl
  · rw [← window_addAB hd (a^2 + (2:ℕ)*a^((2:ℕ)-1)*P*z) ((k:ℤ)*z^2)]
    congr 1;push_cast;ring_nf;rw [e];ring
  · rw [← window_addAB hd (a^3 + (3:ℕ)*a^((3:ℕ)-1)*P*z) ((k:ℤ)*z^2*(3*a+P*z))]
    congr 1;push_cast
    linear_combination (3*a*z^2+P*z^3)*e

structure BandAB (P : ℕ) where
  start : ℕ
  width : ℕ
  degree : ℕ
  pos : 0 < start
  fits : start*width ∣ P^2
  power : degree=2 ∨ degree=3
  weight : ℤ → ℂ
  cap : ∀ i, ‖weight i‖ ≤ 1

def digitAB (d : BandAB P) (n : ℤ) := d.weight (windowAB d.start d.width (n^d.degree))
def lineAB (d : BandAB P) (a z : ℤ) := d.weight (windowAB d.start d.width
  (a^d.degree + d.degree*a^(d.degree-1)*P*z))

variable {ι : Type}
def productAB (I : Finset ι) (d : ι → BandAB P) (n : ℤ) := ∏ i ∈ I, digitAB (d i) n
def wordAB (I : Finset ι) (d : ι → BandAB P) (a z : ℤ) := ∏ i ∈ I, lineAB (d i) a z

theorem exactAB (I : Finset ι) (d : ι → BandAB P) (a z : ℤ) :
    productAB I d (a+P*z) = wordAB I d a z := by
  apply prod_congr rfl;intro i _
  unfold digitAB lineAB
  rw [linearAB (d i).pos (d i).fits _ _ _ (d i).power]

theorem product_capAB (I : Finset ι) (d : ι → BandAB P) (n : ℤ) :
    ‖productAB I d n‖ ≤ 1 := by
  unfold productAB;rw [norm_prod]
  induction I using Finset.induction_on with
  | empty => simp
  | @insert i I hi ih =>
    rw [prod_insert hi]
    exact (mul_le_of_le_one_left (prod_nonneg fun _ _ => norm_nonneg _) ((d i).cap _)).trans ih

def fourAB (f : ℤ → ℂ) (x h v : ℤ) := (f x*cj (f (x+h)))*cj (f (x+v)*cj (f (x+v+h)))

theorem four_wordsAB (I : Finset ι) (d : ι → BandAB P) (x h v z : ℤ) :
    fourAB (productAB I d) (x+P*z) h v = fourAB (fun a => wordAB I d a z) x h v := by
  unfold fourAB
  rw [add_right_comm x _ h,add_right_comm x _ v,add_right_comm (x+v) _ h]
  simp only [exactAB]

end Mid
end Cost
end
end AuxNiceness.C3

/- PadAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

def padAB (L : ℕ) (f : ℕ → ℂ) (i : ℕ) := if L ≤ i then f (i-L) else 0

theorem translateAB (f : ℕ → ℂ) (hf : ∀ i, L ≤ i → f i = 0) {a : ℕ} (ha : a ≤ L) :
    ∑ i ∈ range (2*L), padAB L f (i+a) = ∑ i ∈ range L, f i := by
  rw [show 2*L=L-a+(L+a) by omega,sum_range_add,sum_range_add (n:=L)]
  have u : ∑ i ∈ range (L-a), padAB L f (i+a) = 0 := by
    apply sum_eq_zero;intro i hi;rw [mem_range] at hi
    exact ite_eq_right (by omega : ¬ L ≤ i+a)
  have v (i : ℕ) : padAB L f (L-a+i+a) = f i := by
    rw [padAB,ite_eq_left (by omega),show L-a+i+a-L=i by omega]
  simp only [u,zero_add,v]
  rw [sum_eq_zero (s:=range a) (f:=fun i => f (L+i)) (fun i _ => hf _ (by omega)),add_zero]

theorem pad_pairAB (f : ℕ → ℂ) (hf : ∀ i, L ≤ i → f i = 0) {a : ℕ} (ha : a ≤ L) (d : ℕ) :
    ∑ i ∈ range (2*L), (padAB L f (i+a) * cj (padAB L f (i+a+d))).re =
      ∑ i ∈ range L, (f i * cj (f (i+d))).re := by
  have e := translateAB (fun i => f i * cj (f (i+d))) (fun i hi => by rw [hf i hi,zero_mul]) ha
  rw [← Complex.re_sum,← Complex.re_sum,← e]
  congr 1;apply sum_congr rfl;intro i _
  by_cases h : L ≤ i+a
  · simp only [padAB,ite_eq_left h,ite_eq_left (show L ≤ i+a+d by omega),
      show i+a+d-L=i+a-L+d by omega]
  · simp [padAB,h]

end Mid
end Cost
end
end AuxNiceness.C3

/- LiftAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

theorem liftAB (f : ℕ → ℂ) (hf : ∀ i, L ≤ i → f i = 0) {m : ℕ} (hm : m*S ≤ L) :
    (S:ℝ)^2 * ‖∑ i ∈ range L, f i‖^2 ≤
      4*L*∑ d ∈ range S, ((S-d:ℕ):ℝ)*∑ i ∈ range L, (f i * cj (f (i+m*d))).re := by
  let a := fun i s => padAB L f (i+m*s)
  have h (s : ℕ) (hs : s < S) : m*s ≤ L := (Nat.mul_le_mul_left _ hs.le).trans hm
  have eq : (∑ i ∈ range (2*L), ∑ s ∈ range S, a i s) = (S:ℂ)*∑ i ∈ range L, f i := by
    rw [sum_comm]
    rw [sum_congr rfl (fun s hs => translateAB f hf (h s (mem_range.mp hs)))]
    simp
  have u := remove_weight (range (2*L)) (fun _ => 1) (fun i => ∑ s ∈ range S, a i s) (by simp)
  simp only [one_mul,card_range,eq,norm_mul,Complex.norm_natCast,mul_pow] at u
  apply u.trans
  apply (mul_le_mul_of_nonneg_left (sum_le_sum (s:=range (2*L)) (fun i _ => triangleY S (a i)))
    (Nat.cast_nonneg (2*L))).trans
  rw [← mul_sum,sum_comm (s:=range (2*L))]
  have step (d : ℕ) (hd : d ∈ range S) :
      (∑ i ∈ range (2*L), ∑ s ∈ range (S-d), (a i s*cj (a i (s+d))).re) =
      ((S-d:ℕ):ℝ)*∑ i ∈ range L, (f i*cj (f (i+m*d))).re := by
    rw [sum_comm]
    have v (s : ℕ) (hs : s ∈ range (S-d)) :
        ∑ i ∈ range (2*L), (a i s*cj (a i (s+d))).re =
          ∑ i ∈ range L, (f i*cj (f (i+m*d))).re := by
      rw [mem_range] at hs hd
      simpa only [a,mul_add,← add_assoc] using pad_pairAB f hf (h s (by omega)) (m*d)
    rw [sum_congr rfl v,sum_const,card_range,nsmul_eq_mul]
  rw [sum_congr rfl step]
  push_cast;exact le_of_eq (by ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- ClassAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

def stepAB (Q : ℕ) (m : ℕ → ℕ) (d n : ℕ) := Q*(m (n%Q)*d)

theorem classAB (_hq : 0<Q) (U f : ℕ → ℂ) (hu : ∀ i, ‖U i‖ ≤ 1)
    (hf : ∀ i, Q*L ≤ i → f i = 0) (m : ℕ → ℕ) (hm : ∀ i, m i*S ≤ L) :
    (S:ℝ)^2 * ‖∑ n ∈ range (Q*L), U (n%Q)*f n‖^2 ≤
      4*(Q*L:ℝ)*∑ d ∈ range S, ((S-d:ℕ):ℝ)*
        ∑ n ∈ range (Q*L), (f n*cj (f (n+stepAB Q m d n))).re := by
  let F := fun x i => f (Q*i+x)
  have md (x i : ℕ) (hx : x ∈ range Q) : (Q*i+x)%Q=x := by
    rw [add_comm,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (mem_range.mp hx)]
  have eq : ∑ n ∈ range (Q*L), U (n%Q)*f n =
      ∑ x ∈ range Q, U x*∑ i ∈ range L, F x i := by
    rw [complex_blocks,sum_comm]
    apply sum_congr rfl;intro x hx;rw [mul_sum]
    apply sum_congr rfl;intro i _;rw [md x i hx]
  rw [eq]
  have h := remove_weight (range Q) U (fun x => ∑ i ∈ range L, F x i) (fun x _ => hu x)
  rw [card_range] at h
  apply (mul_le_mul_of_nonneg_left h (sq_nonneg (S:ℝ))).trans
  rw [mul_left_comm, mul_sum (range Q) _ ((S:ℝ)^2)]
  have v (x : ℕ) (i : ℕ) (hi : L ≤ i) : F x i = 0 :=
    hf _ ((Nat.mul_le_mul_left Q hi).trans (Nat.le_add_right _ _))
  apply (mul_le_mul_of_nonneg_left (sum_le_sum (s:=range Q) (fun x _ => liftAB (F x) (v x) (hm x)))
    (Nat.cast_nonneg Q)).trans
  rw [← mul_sum,sum_comm (s:=range Q),← mul_assoc,show (Q:ℝ)*(4*L)=4*(Q*L:ℝ) by ring]
  apply le_of_eq;congr 1
  apply sum_congr rfl;intro d _;rw [← mul_sum,real_blocks,sum_comm (s:=range L)]
  congr 1;apply sum_congr rfl;intro x hx
  apply sum_congr rfl;intro i _
  rw [stepAB,md x i hx,show Q*i+x+Q*(m x*d)=Q*(i+m x*d)+x by ring]

end Mid
end Cost
end
end AuxNiceness.C3

/- KernelAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

abbrev ModesAB (J : ℕ) := range J ×ˢ range J
def waveAB (p : ℕ × ℕ) (t : ℝ) := turnZ ((p.1-(p.2:ℝ))*t)
def fejAB (J : ℕ) (t : ℝ) := ‖∑ q ∈ range J, turnZ (q*t)‖^2/(J:ℝ)

theorem fej_posAB (J : ℕ) (t : ℝ) : 0 ≤ fejAB J t := by unfold fejAB;positivity

theorem wave_sumAB (J : ℕ) (x y : ℝ) :
    ∑ p ∈ ModesAB J, waveAB p x*cj (waveAB p y) = ((J:ℂ)*fejAB J (x-y)) := by
  have h (i j : ℕ) : waveAB (i,j) x*cj (waveAB (i,j) y) =
      turnZ (i*(x-y))*cj (turnZ (j*(x-y))) := by
    unfold waveAB;rw [← turn_neg,← turn_add,← turn_neg,← turn_add]
    congr 1;ring
  by_cases z : J=0
  · simp [z,ModesAB]
  rw [ModesAB,sum_product]
  simp_rw [h]
  rw [← sum_mul_sum,← map_sum,Complex.mul_conj,Complex.normSq_eq_norm_sq,fejAB,
    Complex.ofReal_div,Complex.ofReal_natCast,mul_div_cancel₀ _ (by exact_mod_cast z : (J:ℂ) ≠ 0)]

theorem kernel_pairAB (J : ℕ) (x y : ℝ) (a b : ℂ) :
    ∑ p ∈ ModesAB J, ((a*waveAB p x)*cj (b*waveAB p y)).re =
      (J:ℝ)*(fejAB J (x-y)*(a*cj b).re) := by
  have h p : a*waveAB p x*cj (b*waveAB p y) =
      (waveAB p x*cj (waveAB p y))*(a*cj b) := by rw [map_mul];ring
  simp_rw [h]
  rw [← Complex.re_sum,← sum_mul,wave_sumAB,mul_assoc]
  simp

end Mid
end Cost
end
end AuxNiceness.C3

/- EnergyAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

def smoothAB (J : ℕ) (c : ℕ × ℕ → ℂ) (x : ℝ) :=
  (∑ p ∈ ModesAB J, c p*waveAB p x)/(J:ℂ)

theorem energyAB (hj : 0<J) (c : ℕ × ℕ → ℂ)
    (hc : ∑ p ∈ ModesAB J, ‖c p‖^2 ≤ J) (f : ℕ → ℂ) (x : ℕ → ℝ) (N : ℕ) :
    (J:ℝ)*‖∑ n ∈ range N, f n*smoothAB J c (x n)‖^2 ≤
    ∑ p ∈ ModesAB J, ‖∑ n ∈ range N, f n*waveAB p (x n)‖^2 := by
  let z := fun p => ∑ n ∈ range N, f n*waveAB p (x n)
  have eq : ∑ n ∈ range N, f n*smoothAB J c (x n) =
      (∑ p ∈ ModesAB J, c p*z p)/(J:ℂ) := by
    simp only [smoothAB,div_eq_mul_inv,← mul_assoc,← sum_mul]
    congr 1;unfold z;simp only [mul_sum];rw [sum_comm];apply sum_congr rfl;intro p _;apply sum_congr rfl;intro n _;ring
  rw [eq,norm_div,Complex.norm_natCast,div_pow,← mul_div_assoc,div_le_iff₀ (by positivity)]
  have h := pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le (ModesAB J) (fun p => c p*z p)) 2
  simp only [norm_mul] at h
  have a := h.trans ((sum_mul_sq_le_sq_mul_sq _ _ _).trans
    (mul_le_mul_of_nonneg_right hc (sum_nonneg fun _ _ => sq_nonneg _)))
  apply (mul_le_mul_of_nonneg_left a (Nat.cast_nonneg J)).trans
  exact le_of_eq (by unfold z;ring)

def verticalAB (N Q J : ℕ) (m : ℕ → ℕ) (f : ℕ → ℂ) (x : ℕ → ℝ) (d : ℕ) :=
  ∑ n ∈ range N, fejAB J (x n-x (n+stepAB Q m d n))*(f n*cj (f (n+stepAB Q m d n))).re

theorem collectAB (Q L J S : ℕ) (m : ℕ → ℕ) (f : ℕ → ℂ) (x : ℕ → ℝ) :
    (∑ p ∈ ModesAB J, ∑ d ∈ range S, ((S-d:ℕ):ℝ)*
      ∑ n ∈ range (Q*L), ((f n*waveAB p (x n))*cj
       (f (n+stepAB Q m d n)*waveAB p (x (n+stepAB Q m d n)))).re) =
      (J:ℝ)*∑ d ∈ range S, ((S-d:ℕ):ℝ)*verticalAB (Q*L) Q J m f x d := by
  rw [sum_comm,mul_sum];apply sum_congr rfl;intro d _
  rw [← mul_sum,sum_comm,mul_left_comm (J:ℝ),verticalAB,mul_sum (range (Q*L))]
  simp_rw [kernel_pairAB]
  simp only [← mul_sum]

end Mid
end Cost
end
end AuxNiceness.C3

/- VerticalAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

theorem vertical_boundAB (hq : 0<Q) (hj : 0<J) (U f : ℕ → ℂ) (hu : ∀ i, ‖U i‖ ≤ 1)
    (hf : ∀ i, Q*L ≤ i → f i = 0) (m : ℕ → ℕ) (hm : ∀ i, m i*S ≤ L)
    (c : ℕ × ℕ → ℂ) (hc : ∑ p ∈ ModesAB J, ‖c p‖^2 ≤ J) (x : ℕ → ℝ) :
    (S:ℝ)^2*‖∑ n ∈ range (Q*L), U (n%Q)*f n*smoothAB J c (x n)‖^2 ≤
      4*(Q*L:ℝ)*∑ d ∈ range S, ((S-d:ℕ):ℝ)*verticalAB (Q*L) Q J m f x d := by
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ)<J)
  rw [mul_left_comm]
  apply (mul_le_mul_of_nonneg_left (energyAB hj c hc (fun n => U (n%Q)*f n) x (Q*L))
    (sq_nonneg (S:ℝ))).trans
  rw [mul_sum]
  have a p := classAB hq U (fun n => f n*waveAB p (x n)) hu
    (fun i hi => by rw [hf i hi,zero_mul]) m hm
  simp only [mul_assoc (U _)]
  apply (sum_le_sum (s:=ModesAB J) (fun p _ => a p)).trans
  rw [← mul_sum,collectAB,mul_left_comm (J:ℝ)]

end Mid
end Cost
end
end AuxNiceness.C3

/- CellsAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

theorem positive_csAB {ι : Type} (I : Finset ι) (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (a f : ι → ℂ) (ha : ∀ i, ‖a i‖ ≤ 1) :
    ‖∑ i ∈ I, (w i:ℂ)*(a i*f i)‖^2 ≤
      (∑ i ∈ I, w i)*∑ i ∈ I, w i*‖f i‖^2 := by
  have l : ‖∑ i ∈ I, (w i:ℂ)*(a i*f i)‖ ≤ ∑ i ∈ I, √(w i)*(√(w i)*‖f i‖) := by
    apply (norm_sum_le _ _).trans
    apply sum_le_sum;intro i _
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (hw i),norm_mul,
      ← mul_assoc √(w i),Real.mul_self_sqrt (hw i)]
    exact mul_le_mul_of_nonneg_left (mul_le_of_le_one_left (norm_nonneg _) (ha i)) (hw i)
  apply (pow_le_pow_left₀ (norm_nonneg _) l 2).trans
  simpa only [mul_pow,Real.sq_sqrt (hw _)] using
    sum_mul_sq_le_sq_mul_sq I (fun i => √(w i)) (fun i => √(w i)*‖f i‖)

def cellAB (K R Y : ℕ) (w : ℕ → ℝ) (a : ℕ → ℕ → ℂ) (f : ℕ → ℕ → ℕ → ℂ) :=
  ∑ k ∈ range K, ∑ z ∈ range R, (w k:ℂ)*(a k z*∑ y ∈ range Y, f k y z)

theorem cell_csAB (K R Y : ℕ) (w : ℕ → ℝ) (hw : ∀ k, 0 ≤ w k)
    (a : ℕ → ℕ → ℂ) (ha : ∀ k z, ‖a k z‖ ≤ 1) (f : ℕ → ℕ → ℕ → ℂ) :
    ‖cellAB K R Y w a f‖^2 ≤ ((∑ k ∈ range K, w k)*R)*
      ∑ k ∈ range K, w k*∑ z ∈ range R, ‖∑ y ∈ range Y, f k y z‖^2 := by
  have h := positive_csAB (range K ×ˢ range R) (fun i => w i.1) (fun _ => hw _)
    (fun i => a i.1 i.2) (fun i => ∑ y ∈ range Y, f i.1 y i.2) (fun _ => ha _ _)
  simpa only [cellAB,sum_product,sum_const,card_range,nsmul_eq_mul,← mul_sum,
    mul_comm (R:ℝ),← sum_mul] using h

end Mid
end Cost
end
end AuxNiceness.C3

/- HorizontalAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

def rowAB (R : ℕ) (f : ℕ → ℕ → ℕ → ℂ) (k y v : ℕ) :=
  ‖∑ z ∈ range R, f k y z*cj (f k (y+v) z)‖

theorem horizontalAB (R Y : ℕ) (f : ℕ → ℕ → ℕ → ℂ) (k : ℕ)
    (hf : ∀ y z, ‖f k y z‖ ≤ 1) :
    ∑ z ∈ range R, ‖∑ y ∈ range Y, f k y z‖^2 ≤
      2*((Y:ℝ)*R+∑ v ∈ (range Y).erase 0, ∑ y ∈ range Y, rowAB R f k y v) := by
  by_cases hy : Y=0
  · simp [hy]
  apply (sum_le_sum (s:=range R) (fun z _ => triangleY Y (fun y => f k y z))).trans
  rw [← mul_sum,sum_comm]
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  rw [← add_sum_erase _ _ (mem_range.mpr (Nat.pos_of_ne_zero hy))]
  apply add_le_add
  · rw [sum_comm,Nat.sub_zero]
    have e (y z : ℕ) : (f k y z*cj (f k (y+0) z)).re ≤ 1 := by
      apply (Complex.re_le_norm _).trans
      rw [norm_mul,RCLike.norm_conj];exact (mul_le_of_le_one_left (norm_nonneg _) (hf _ _)).trans (hf _ _)
    simpa only [sum_const,card_range,nsmul_eq_mul,mul_one] using
      sum_le_sum (s:=range Y) (fun y _ => sum_le_sum (s:=range R) (fun z _ => e y z))
  · apply sum_le_sum;intro v _
    rw [sum_comm]
    apply le_trans _ (sum_le_sum_of_subset_of_nonneg (range_mono (Nat.sub_le Y v))
      (fun _ _ _ => norm_nonneg _))
    apply sum_le_sum;intro y _
    rw [← Complex.re_sum];apply Complex.re_le_norm

theorem horizontal_totalAB (K R Y : ℕ) (w : ℕ → ℝ) (hw : ∀ k, 0 ≤ w k)
    (a : ℕ → ℕ → ℂ) (ha : ∀ k z, ‖a k z‖ ≤ 1) (f : ℕ → ℕ → ℕ → ℂ)
    (hf : ∀ k y z, ‖f k y z‖ ≤ 1) :
    ‖cellAB K R Y w a f‖^2 ≤ ((∑ k ∈ range K, w k)*R)*
      (2*((∑ k ∈ range K, w k)*(Y*R:ℝ) +
       ∑ v ∈ (range Y).erase 0, ∑ k ∈ range K, w k*∑ y ∈ range Y, rowAB R f k y v)) := by
  apply (cell_csAB K R Y w hw a ha f).trans
  apply mul_le_mul_of_nonneg_left _ (mul_nonneg (sum_nonneg fun _ _ => hw _) (Nat.cast_nonneg _))
  apply (sum_le_sum (s:=range K) (fun k _ =>
    mul_le_mul_of_nonneg_left (horizontalAB R Y f k (hf k)) (hw k))).trans
  simp only [mul_left_comm (w _) 2,← mul_sum,mul_add,sum_add_distrib,← sum_mul]
  rw [sum_comm (s:= (range Y).erase 0)]
  simp only [← mul_sum]
  exact le_rfl

end Mid
end Cost
end
end AuxNiceness.C3

/- RowsAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB P)

def pairAB (Y : ℕ) (h : ℕ → ℕ) (k y z : ℕ) :=
  let n : ℤ := ((Y*k+y:ℕ):ℤ)+P*z
  productAB I Dg n*cj (productAB I Dg (n+h k))

def wordsCostAB (R Y : ℕ) (h : ℕ → ℕ) (k y v : ℕ) :=
  ‖∑ z ∈ range R, fourAB (fun a => wordAB I Dg a z) (Y*k+y:ℕ) (h k) v‖

theorem row_wordsAB (R Y : ℕ) (h : ℕ → ℕ) (k y v : ℕ) :
    rowAB R (pairAB I Dg Y h) k y v = wordsCostAB I Dg R Y h k y v := by
  unfold rowAB wordsCostAB
  congr 1;apply sum_congr rfl;intro z _
  rw [← four_wordsAB];unfold fourAB pairAB
  simp only [Nat.cast_add,Nat.cast_mul]
  rw [show (Y:ℤ)*k+((y:ℤ)+v)+P*z=Y*k+y+P*z+v by ring]

def chargeAB (K R Y : ℕ) (w : ℕ → ℝ) (h : ℕ → ℕ) :=
  ((∑ k ∈ range K, w k)*R)*(2*((∑ k ∈ range K, w k)*(Y*R:ℝ) +
       ∑ v ∈ (range Y).erase 0, ∑ k ∈ range K, w k*∑ y ∈ range Y, wordsCostAB I Dg R Y h k y v))

theorem words_boundAB (K R Y : ℕ) (w : ℕ → ℝ) (hw : ∀ k, 0 ≤ w k)
    (a : ℕ → ℕ → ℂ) (ha : ∀ k z, ‖a k z‖ ≤ 1) (h : ℕ → ℕ) :
    ‖cellAB K R Y w a (pairAB I Dg Y h)‖^2 ≤ chargeAB I Dg K R Y w h := by
  have u : ∀ k y z, ‖pairAB I Dg Y h k y z‖ ≤ 1 := by
    intro k y z;simp only [pairAB,norm_mul,RCLike.norm_conj]
    exact (mul_le_of_le_one_left (norm_nonneg _) (product_capAB I Dg _)).trans (product_capAB I Dg _)
  simpa only [chargeAB,row_wordsAB] using horizontal_totalAB K R Y w hw a ha _ u

end Mid
end Cost
end
end AuxNiceness.C3

/- SelectAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

theorem dirichletAB (hM : 0<M) (x : ℝ) :
    ∃ m : ℕ, 0<m ∧ m ≤ M ∧ ∃ p : ℤ, |(m:ℝ)*x-p| ≤ 1/(M:ℝ) := by
  let a (i : ℕ) := Int.fract (i*x)*(M:ℝ)
  let f (i : ℕ) := ⌊a i⌋₊
  have nn (i : ℕ) : 0 ≤ a i := mul_nonneg (Int.fract_nonneg _) (Nat.cast_nonneg _)
  have h : Set.MapsTo f (range (M+1) : Finset ℕ) (range M : Finset ℕ) := by
    intro i _
    apply mem_range.mpr
    apply (Nat.floor_lt (nn i)).mpr
    exact mul_lt_of_lt_one_left (by positivity) (Int.fract_lt_one _)
  obtain ⟨i,hi,j,hj,ne,e⟩ := exists_ne_map_eq_of_card_lt_of_maps_to (by simp) h
  have u (i j : ℕ) (hi : i ∈ range (M+1)) (lt : j < i) (e : f i=f j) :
      ∃ m : ℕ, 0<m ∧ m ≤ M ∧ ∃ p : ℤ, |(m:ℝ)*x-p| ≤ 1/(M:ℝ) := by
    rw [mem_range] at hi
    refine ⟨i-j,by omega,by omega,⌊i*x⌋-⌊j*x⌋,?_⟩
    have v (k : ℕ) : (f k:ℝ) ≤ a k ∧ a k < (f k:ℝ)+1 :=
      ⟨Nat.floor_le (nn _),Nat.lt_floor_add_one _⟩
    have b := v i
    rw [e] at b
    have d : |a i-a j| ≤ 1 := abs_le.mpr (by constructor <;> linarith [v j])
    rw [le_div_iff₀ (by positivity),← abs_of_pos (by positivity : (0:ℝ)<M),← abs_mul]
    convert d using 2
    unfold a Int.fract;rw [Nat.cast_sub lt.le,Int.cast_sub];ring
  rcases ne.lt_or_gt with l|l
  · exact u j i hj l e.symm
  · exact u i j hi l e

end Mid
end Cost
end
end AuxNiceness.C3

/- SlotAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

def slotAB (Y W : ℕ) (m : ℕ → ℕ) (i : ℕ) := m (i/Y%W)
def locAB (Y K k y z : ℕ) := Y*K*z+(Y*k+y)

theorem loc_divAB (hy : 0 < Y) (K k y z : ℕ) (h : y < Y) :
    locAB Y K k y z/Y = K*z+k := by
  rw [locAB,show Y*K*z+(Y*k+y)=y+Y*(K*z+k) by ring,Nat.add_mul_div_left _ _ hy,
    Nat.div_eq_of_lt h,zero_add]

theorem loc_stepAB (hy : 0 < Y) (hq : Y*W ∣ Q) (hp : Q ∣ Y*K)
    (m : ℕ → ℕ) (d k y z : ℕ) (h : y < Y) :
    stepAB Q (slotAB Y W m) d (locAB Y K k y z) = Q*(m (k%W)*d) := by
  have v (n : ℕ) : n/Y%W = n%(Y*W)/Y := (Nat.mod_mul_right_div_self _ _ _).symm
  have a : Y*W ∣ Y*K*z := dvd_mul_of_dvd_left (dvd_trans hq hp) _
  rw [stepAB,slotAB,v,Nat.mod_mod_of_dvd _ hq,locAB,Nat.add_mod,
    Nat.mod_eq_zero_of_dvd a,zero_add,Nat.mod_mod,← v,add_comm (Y*k),
    Nat.add_mul_div_left _ _ hy,Nat.div_eq_of_lt h,zero_add]

theorem choose_slotAB (hy : 0 < Y) (hw : 0 < W) (hm : 0 < M)
    (room : 6*M^2 ≤ W) :
    ∃ m : ℕ → ℕ, (∀ i, 0 < m i ∧ m i ≤ M) ∧
      ∀ k y : ℕ, y < Y → ∃ p : ℤ,
        |6*(m (k%W):ℝ)*(Y*k+y:ℕ)/(Y*W:ℝ)-p| ≤ 2/(M:ℝ) := by
  choose m a b p c using fun i : ℕ => dirichletAB hm (6*(i:ℝ)/W)
  refine ⟨m,fun i => ⟨a i,b i⟩,?_⟩
  intro k y h
  let q : ℕ := k/W
  refine ⟨p (k%W)+6*(m (k%W):ℤ)*(q:ℤ),?_⟩
  have d : (k:ℝ) = ((k%W:ℕ):ℝ) + (W:ℝ)*((k/W:ℕ):ℝ) := by exact_mod_cast (Nat.mod_add_div k W).symm
  let t := m (k%W)
  have u : 6*(t:ℝ)*y/(Y*W:ℝ) ≤ 1/(M:ℝ) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity),one_mul]
    calc
      _ ≤ 6*(M:ℝ)*Y*M := by gcongr;exact b _
      _ = Y*(6*(M:ℝ)^2) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (by exact_mod_cast room) (Nat.cast_nonneg _)
  push_cast
  have eq : 6*(t:ℝ)*(Y*(k:ℝ)+y)/(Y*W:ℝ) -
      ((p (k%W):ℝ)+6*t*(q:ℝ)) =
      ((t:ℝ)*(6*((k%W:ℕ):ℝ)/W)-p (k%W)) + 6*t*y/(Y*W:ℝ) := by
    field_simp
    linear_combination 6*t*Y*d
  rw [eq]
  apply (abs_add_le _ _).trans
  rw [abs_of_nonneg (by positivity : 0 ≤ 6*(t:ℝ)*y/(Y*W:ℝ))]
  exact (add_le_add (c _) u).trans (le_of_eq (by ring))

end Mid
end Cost
end
end AuxNiceness.C3

/- FreezeAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))

def signalAB (Z : ℕ → ℂ) (ξ : ℝ) (n : ℕ) :=
  Z (n/Y)*turnZ (ξ*n)*productAB I Dg n

def factorAB (Y K : ℕ) (Z : ℕ → ℂ) (ξ : ℝ) (h : ℕ → ℕ) (k z : ℕ) :=
  Z (K*z+k)*cj (Z (K*z+k+h k/Y))*turnZ (-(ξ*h k))

theorem factor_capAB (Z : ℕ → ℂ) (hz : ∀ i, ‖Z i‖ ≤ 1) (ξ : ℝ) (h : ℕ → ℕ) (k z : ℕ) :
    ‖factorAB Y K Z ξ h k z‖ ≤ 1 := by
  rw [factorAB,norm_mul,norm_mul,RCLike.norm_conj,turn_norm,mul_one]
  exact (mul_le_of_le_one_left (norm_nonneg _) (hz _)).trans (hz _)

theorem signal_capAB (Z : ℕ → ℂ) (hz : ∀ i, ‖Z i‖ ≤ 1) (ξ : ℝ) (n : ℕ) :
    ‖signalAB I Dg Z ξ n‖ ≤ 1 := by
  rw [signalAB,norm_mul,norm_mul,turn_norm,mul_one]
  exact (mul_le_of_le_one_left (norm_nonneg _) (hz _)).trans (product_capAB _ _ _)

theorem signal_pairAB (hy : 0 < Y) (Z : ℕ → ℂ) (ξ : ℝ) (h : ℕ → ℕ)
    (hh : ∀ k, Y ∣ h k) (k y z : ℕ) (hY : y < Y) :
    signalAB I Dg Z ξ (locAB Y K k y z)*cj (signalAB I Dg Z ξ (locAB Y K k y z+h k)) =
    factorAB Y K Z ξ h k z*pairAB I Dg Y h k y z := by
  have v : (locAB Y K k y z+h k)/Y=K*z+k+h k/Y := by
    conv_lhs => rw [← Nat.mul_div_cancel' (hh k),Nat.add_mul_div_left _ _ hy,loc_divAB hy K k y z hY]
  have e (n : ℕ) : turnZ (ξ*n)*cj (turnZ (ξ*((n+h k:ℕ):ℝ))) = turnZ (-(ξ*h k)) := by
    rw [← turn_neg,← turn_add,Nat.cast_add];congr 1;ring
  unfold signalAB factorAB pairAB
  rw [v,loc_divAB hy K k y z hY,← e (locAB Y K k y z),map_mul,map_mul]
  have a : ((locAB Y K k y z):ℤ) = ((Y*k+y:ℕ):ℤ)+((Y*K:ℕ):ℤ)*z := by
    rw [locAB,Nat.cast_add,Nat.cast_mul (Y*K),add_comm]
  rw [Nat.cast_add (locAB Y K k y z) (h k) (R:=ℤ),a]
  ring

theorem boxesAB (Y K R : ℕ) (f : ℕ → ℝ) :
    ∑ n ∈ range (Y*K*R), f n =
     ∑ k ∈ range K, ∑ z ∈ range R, ∑ y ∈ range Y, f (locAB Y K k y z) := by
  rw [real_blocks,sum_comm (s:=range K)]
  apply sum_congr rfl;intro z _;rw [real_blocks];rfl

end Mid
end Cost
end
end AuxNiceness.C3

/- BridgeAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))

def heightAB (Q W : ℕ) (m : ℕ → ℕ) (d k : ℕ) := Q*(m (k%W)*d)
def kernelAB (J : ℕ) (x : ℕ → ℝ) (s n : ℕ) := fejAB J (x n-x (n+s))
def frozenAB (J Y : ℕ) (x : ℕ → ℝ) (h : ℕ → ℕ) (k : ℕ) :=
  kernelAB J x (h k) (Y*k)
def driftAB (K R J Y : ℕ) (x : ℕ → ℝ) (h : ℕ → ℕ) :=
  ∑ k ∈ range K, ∑ z ∈ range R, ∑ y ∈ range Y,
    |kernelAB J x (h k) (locAB Y K k y z)-frozenAB J Y x h k|

theorem replaceAB (p q : ℝ) (a b : ℂ) (ha : ‖a‖ ≤ 1) (hb : ‖b‖ ≤ 1) :
    p*(a*cj b).re ≤ ((q:ℂ)*(a*cj b)).re + |p-q| := by
  have l : |(a*cj b).re| ≤ 1 := by
    apply (Complex.abs_re_le_norm _).trans
    rw [norm_mul,RCLike.norm_conj]
    exact (mul_le_of_le_one_left (norm_nonneg _) ha).trans hb
  have e := mul_le_of_le_one_right (abs_nonneg (p-q)) l
  rw [← abs_mul] at e
  simp only [Complex.re_ofReal_mul]
  linarith [(le_abs_self _).trans e]

theorem bridgeAB (hy : 0<Y) (hq : Y*W ∣ Q) (hp : Q ∣ Y*K)
    (Z : ℕ → ℂ) (hz : ∀ i, ‖Z i‖ ≤ 1) (ξ : ℝ)
    (x : ℕ → ℝ) (m : ℕ → ℕ) (R J d : ℕ) :
    verticalAB (Y*K*R) Q J (slotAB Y W m) (signalAB I Dg Z ξ) x d ≤
    √(chargeAB I Dg K R Y (frozenAB J Y x (heightAB Q W m d)) (heightAB Q W m d)) +
      driftAB K R J Y x (heightAB Q W m d) := by
  let h := heightAB Q W m d
  let w := frozenAB J Y x h
  let a := factorAB Y K Z ξ h
  let C := cellAB K R Y w a (pairAB I Dg Y h)
  have u : C.re ≤ √(chargeAB I Dg K R Y w h) := by
    apply (Complex.re_le_norm C).trans
    rw [← Real.sqrt_sq (norm_nonneg C)]
    exact Real.sqrt_le_sqrt (words_boundAB I Dg K R Y w (fun _ => fej_posAB _ _) a
      (factor_capAB Z hz ξ h) h)
  apply le_trans _ (add_le_add_left u _)
  rw [verticalAB,boxesAB]
  unfold C cellAB driftAB
  simp only [Complex.re_sum,mul_sum,← sum_add_distrib]
  apply sum_le_sum;intro k _
  apply sum_le_sum;intro z _
  apply sum_le_sum;intro y hy'
  have r := mem_range.mp hy'
  have hd (k) : Y ∣ h k := dvd_mul_of_dvd_left (dvd_trans (dvd_mul_right _ W) hq) _
  have step : stepAB Q (slotAB Y W m) d (locAB Y K k y z) = h k := loc_stepAB hy hq hp m d k y z r
  rw [step,← signal_pairAB I Dg hy Z ξ h hd k y z r]
  exact replaceAB _ _ _ _ (signal_capAB I Dg Z hz ξ _) (signal_capAB I Dg Z hz ξ _)

end Mid
end Cost
end
end AuxNiceness.C3

/- ReduceAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))

theorem diagAB (N Q J : ℕ) (m : ℕ → ℕ) (f : ℕ → ℂ) (hf : ∀ n, ‖f n‖ ≤ 1)
    (x : ℕ → ℝ) : verticalAB N Q J m f x 0 ≤ (N:ℝ)*J := by
  have e : fejAB J 0 = J := by
    simp [fejAB,turnZ,pow_two]
  have u (n : ℕ) : (f n*cj (f n)).re ≤ 1 := by
    apply (Complex.re_le_norm _).trans
    rw [norm_mul,RCLike.norm_conj]
    exact (mul_le_of_le_one_left (norm_nonneg _) (hf _)).trans (hf _)
  simp only [verticalAB,stepAB,mul_zero,add_zero,sub_self,e]
  simpa only [sum_const,card_range,nsmul_eq_mul] using
    sum_le_sum (s:=range N) (fun n _ => mul_le_of_le_one_right (Nat.cast_nonneg J) (u n))

def costAB (R Q W J : ℕ) (m : ℕ → ℕ) (x : ℕ → ℝ) (d : ℕ) :=
  let h := heightAB Q W m d
  √(chargeAB I Dg K R Y (frozenAB J Y x h) h) + driftAB K R J Y x h

theorem reductionAB (hy : 0<Y) (hq : Y*W ∣ Q) (hp : Q ∣ Y*K)
    (hn : Y*K*R = Q*L) (qp : 0<Q) (hj : 0<J) (hs : 0<S)
    (Z : ℕ → ℂ) (hz : ∀ i, ‖Z i‖ ≤ 1) (hz' : ∀ i, K*R ≤ i → Z i = 0) (ξ : ℝ)
    (U : ℕ → ℂ) (hu : ∀ i, ‖U i‖ ≤ 1)
    (m : ℕ → ℕ) (hm : ∀ i, m i*S ≤ L)
    (c : ℕ × ℕ → ℂ) (hc : ∑ p ∈ ModesAB J, ‖c p‖^2 ≤ J) (x : ℕ → ℝ) :
    (S:ℝ)^2*‖∑ n ∈ range (Y*K*R), U (n%Q)*signalAB I Dg Z ξ n*smoothAB J c (x n)‖^2 ≤
      4*((Y*K*R:ℕ):ℝ)*((S:ℝ)*((Y*K*R:ℕ)* (J:ℝ))+
        ∑ d ∈ (range S).erase 0, ((S-d:ℕ):ℝ)*costAB I Dg R Q W J m x d) := by
  have hf (i : ℕ) (hi : Q*L ≤ i) : signalAB I Dg Z ξ i = 0 := by
    have v : K*R ≤ i/Y := (Nat.le_div_iff_mul_le hy).mpr (by
      rw [mul_comm,← mul_assoc,hn];exact hi)
    rw [signalAB,hz' _ v,zero_mul,zero_mul]
  have u := vertical_boundAB qp hj U _ hu hf (slotAB Y W m) (fun _ => hm _) c hc x
  rw [← hn,← Nat.cast_mul,← hn] at u
  apply u.trans
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [← add_sum_erase _ _ (mem_range.mpr hs),Nat.sub_zero]
  apply add_le_add
  · exact mul_le_mul_of_nonneg_left (diagAB _ _ _ _ _ (signal_capAB I Dg Z hz ξ) _) (Nat.cast_nonneg _)
  · apply sum_le_sum;intro d _
    exact mul_le_mul_of_nonneg_left (bridgeAB I Dg hy hq hp Z hz ξ x m R J d) (Nat.cast_nonneg _)

end Mid
end Cost
end
end AuxNiceness.C3

/- FourierAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

def coeffAB (M : ℕ) (f : ℕ → ℂ) (p : ℕ × ℕ) :=
  (∑ i ∈ range M, f i*turnZ (((p.2:ℝ)-p.1)*(i/(M:ℝ))))/(M:ℂ)

theorem expandAB (M J : ℕ) (f : ℕ → ℂ) (x : ℝ) :
    blurX M J f x = smoothAB J (coeffAB M f) x := by
  unfold blurX smoothAB
  rw [ModesAB,sum_product,sum_comm (s:=range J)]
  simp only [weight_series,sum_mul]
  rw [sum_comm (s:=range M)]
  simp only [div_eq_mul_inv,sum_mul]
  apply sum_congr rfl;intro j _
  rw [sum_comm]
  apply sum_congr rfl;intro k _
  simp only [coeffAB,waveAB,div_eq_mul_inv,sum_mul]
  apply sum_congr rfl;intro i _
  rw [mul_inv_rev];ring

theorem parsevalAB (hm : 0<M) (hj : J ≤ M) (f : ℕ → ℂ) (hf : ∀ i, ‖f i‖ ≤ 1) :
    ∑ p ∈ ModesAB J, ‖coeffAB M f p‖^2 ≤ J := by
  rw [ModesAB,sum_product]
  have h (k : ℕ) : ∑ j ∈ range J, ‖coeffAB M f (k,j)‖^2 ≤ 1 := by
    let c := fun i : ℕ => f i * turnZ (-(k*(i/(M:ℝ))))
    have eq (j : ℕ) : coeffAB M f (k,j) = polySum M (range M) id c j / M := by
      unfold coeffAB polySum
      congr 1;apply sum_congr rfl;intro i _
      simp only [id_eq,c,root_turn,mul_assoc,← turn_add,Nat.cast_mul]
      congr 2;ring
    have cap : ∑ i ∈ range M, Complex.normSq (c i) ≤ M := by
      have v (i) : Complex.normSq (c i) ≤ 1 := by
        simp only [c,← Complex.sq_norm,norm_mul,turn_norm,mul_one]
        simpa using pow_le_pow_left₀ (norm_nonneg _) (hf i) 2
      simpa using sum_le_sum (s:=range M) (fun i _ => v i)
    apply le_trans (sum_le_sum_of_subset_of_nonneg (range_mono hj) (fun _ _ _ => sq_nonneg _))
    simp only [eq,norm_div,Complex.norm_natCast,div_pow,Complex.sq_norm]
    simp only [div_eq_mul_inv,
      ← sum_mul,scalar_parseval hm]
    rw [← div_eq_mul_inv,div_le_iff₀ (by positivity),one_mul,pow_two]
    exact mul_le_mul_of_nonneg_left cap (Nat.cast_nonneg _)
  simpa using sum_le_sum (s:=range J) (fun i _ => h i)

end Mid
end Cost
end
end AuxNiceness.C3

/- BoundaryAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ
variable {T : ℕ}
theorem wide_blurAB (s : SizeW P T L J) (hd₁ : L^2 ≤ D) (hk : 0 < K)
    (hlow : K*L^2 ≤ H) (hhigh : H ≤ D*K)
    {x : ℕ → ℕ} (hx : WeylTest (D) J (2*(P*T)) L x) :
    ∑ n ∈ range J, blur (D) K H (radiusW (D) L) (x n) ≤
      38000*(P:ℝ)*T/L := by
  have hl := s.aux.2.1
  obtain ⟨hr,ht,hw,hd⟩ := radius_bounds s.large hd₁
  have hp : 0 < D := (by positivity : 0 < L^2).trans_le hd₁
  have hh : 0 < H := lt_of_lt_of_le (by positivity) hlow
  apply (blur_sum hp hk hhigh hh s.length hl ht hw hr hx).trans
  have hj : (J:ℝ) ≤ 2*(P*T:ℝ) := by exact_mod_cast s.length
  have e : 48*↑(D*K:ℕ)/(radiusW (D) L*(H:ℝ)) ≤ 3072/(L:ℝ) := by
    apply le_trans _ (tail_rate hl hr hk hd)
    apply div_le_div_of_nonneg_left (by positivity) (by positivity)
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast hlow) (by positivity)
  apply (add_le_add le_rfl (mul_le_mul (mul_le_mul_of_nonneg_left hj
    (by norm_num : (0:ℝ) ≤ 6)) e (by positivity) (by positivity))).trans
  push_cast
  simp only [div_eq_mul_inv]
  linarith only [show 0 ≤ (P:ℝ)*T*(L:ℝ)⁻¹ by positivity]

theorem cubic_testAB (s : SizeW P R L J) (room : 24*R*L^11 ≤ P) :
    WeylTest (P^2) J (2*(P*R)) L (fun n => n^3) := by
  intro v hv hu
  have lp := s.aux.2.1
  have pp : 0<P := lt_of_lt_of_le (by positivity) s.room
  have rp := s.block
  have lo : 1 ≤ 2*((v:ℝ)/((P^2:ℕ):ℝ))*(2*(P*R:ℕ):ℝ)^2 := by
    push_cast;field_simp
    have a : (1:ℝ) ≤ v := by exact_mod_cast hv
    have b : (1:ℝ) ≤ R := by exact_mod_cast rp
    nlinarith [show 1 ≤ (v:ℝ)*R^2 from one_le_mul_of_one_le_of_one_le a (one_le_pow₀ b)]
  have hi : 12*((v:ℝ)/((P^2:ℕ):ℝ))*(2*(P*R:ℕ):ℝ)*L^10 ≤ 1 := by
    push_cast;field_simp
    have h : 24*(R:ℝ)*L^11 ≤ P := by exact_mod_cast room
    calc
      _ = 24*(R:ℝ)*v*L^10 := by ring
      _ ≤ 24*(R:ℝ)*L*L^10 := by gcongr
      _ = 24*(R:ℝ)*L^11 := by ring
      _ ≤ _ := h
  have h := high_cubic ((by decide : 12 ≤ 32).trans s.large) s.roomN s.length
    (a:=(v:ℝ)/((P^2:ℕ):ℝ)) (by push_cast at *;exact lo) (by push_cast at *;exact hi) 0 0 0
  simp only [zero_mul,add_zero] at h
  simp only [χ,root_turn,Nat.cast_mul,Nat.cast_pow]
  simpa only [Nat.cast_mul,Nat.cast_pow,div_eq_mul_inv,mul_right_comm (v:ℝ)] using h

end Mid
end Cost
end
end AuxNiceness.C3

/- TopAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

def freezeAB (Y H : ℕ) (Z : ℕ → ℂ) (i : ℕ) := if i < H then Z (Y*i) else 0

theorem freeze_capAB (Y H : ℕ) (Z : ℕ → ℂ) (hz : ∀ i, ‖Z i‖ ≤ 1) (i : ℕ) :
    ‖freezeAB Y H Z i‖ ≤ 1 := by
  unfold freezeAB;split
  · apply hz
  · simp

theorem freeze_errorAB (hy : 0<Y) (H : ℕ) (Z : ℕ → ℂ) (hz : ∀ i, ‖Z i‖ ≤ 1) :
    ∑ n ∈ range (Y*H), ‖Z n-freezeAB Y H Z (n/Y)‖ ≤ 2*Y*(jumpsY (Y*H) Z).card := by
  let g := fun i => ‖Z (i+1)-Z i‖
  have b : ∑ i ∈ range (Y*H), g i ≤ 2*(jumpsY (Y*H) Z).card := by
    rw [jumpsY,mul_comm (2:ℝ),← nsmul_eq_mul,← sum_const,sum_filter]
    apply sum_le_sum;intro i _
    split
    · exact (norm_sub_le _ _).trans (by linarith [hz (i+1),hz i])
    · rename_i h; simp [g,not_ne_iff.mp h]
  rw [show (2:ℝ)*Y*(jumpsY (Y*H) Z).card = Y*(2:ℝ)*(jumpsY (Y*H) Z).card by ring,mul_assoc]
  apply le_trans _ (mul_le_mul_of_nonneg_left b (Nat.cast_nonneg _))
  rw [real_blocks,real_blocks,mul_sum]
  apply sum_le_sum;intro k hk
  rw [← nsmul_eq_mul,← card_range Y,← sum_const,card_range]
  apply sum_le_sum;intro y hy'
  have e : (Y*k+y)/Y=k := by
    rw [add_comm,Nat.add_mul_div_left _ _ hy,Nat.div_eq_of_lt (mem_range.mp hy'),zero_add]
  rw [e,freezeAB,ite_eq_left (mem_range.mp hk)]
  have l := norm_sum_le (range y) (fun i => Z (Y*k+(i+1))-Z (Y*k+i))
  rw [sum_range_sub (fun i => Z (Y*k+i)),add_zero] at l
  simp only [← add_assoc] at l
  exact l.trans (sum_le_sum_of_subset_of_nonneg (range_mono (mem_range.mp hy').le)
    (fun _ _ _ => norm_nonneg _))

def cubePhaseAB (M n : ℕ) := ((n^3:ℕ):ℝ)/M

theorem smooth_errorAB (s : SizeW P R L (P*R)) (room : 24*R*L^11 ≤ P)
    (hk : 0 < K) (hlow : K*L^2 ≤ J) (hhigh : J ≤ P^2*K)
    (F : ℕ → ℂ) (hf : ∀ i, ‖F i‖ ≤ 1) :
    ∑ n ∈ range (P*R), ‖F (n^3/P^2%K)-
      smoothAB J (coeffAB (P^2*K) (liftStep (P^2) K F)) (cubePhaseAB (P^2*K) n)‖ ≤
      38000*(P:ℝ)*R/L := by
  have lp := s.aux.2.1
  have pp : 0<P := lt_of_lt_of_le (by positivity) s.room
  have l : L ≤ P := (Nat.le_self_pow (by decide : 16 ≠ 0) L).trans s.room
  have jp : 0<J := lt_of_lt_of_le (by positivity) hlow
  apply le_trans _ (wide_blurAB s (Nat.pow_le_pow_left l 2) hk hlow hhigh (cubic_testAB s room))
  apply sum_le_sum;intro n _
  rw [← expandAB,cubePhaseAB,exact_filter (by positivity)]
  exact blur_step (by positivity) hhigh jp hf _ _

end Mid
end Cost
end
end AuxNiceness.C3

/- StartAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))

def inputAB (R Q H : ℕ) (Z U F : ℕ → ℂ) (ξ : ℝ) :=
  ∑ n ∈ range (Y*K*R), U (n%Q)*(Z n*turnZ (ξ*n)*productAB I Dg n)*F (n^3/(Y*K)^2%H)

def modifiedAB (R Q H J : ℕ) (Z U F : ℕ → ℂ) (ξ : ℝ) :=
  ∑ n ∈ range (Y*K*R), U (n%Q)*signalAB I Dg (freezeAB Y (K*R) Z) ξ n*
    smoothAB J (coeffAB ((Y*K)^2*H) (liftStep ((Y*K)^2) H F)) (cubePhaseAB ((Y*K)^2*H) n)

theorem input_errorAB (hy : 0<Y) (s : SizeW (Y*K) R L (Y*K*R)) (room : 24*R*L^11 ≤ Y*K)
    (hh : 0<H) (lo : H*L^2 ≤ J) (hi : J ≤ (Y*K)^2*H)
    (Z U F : ℕ → ℂ) (hz : ∀ i, ‖Z i‖ ≤ 1) (hu : ∀ i, ‖U i‖ ≤ 1)
    (hf : ∀ i, ‖F i‖ ≤ 1) (ξ : ℝ) (Q : ℕ) :
    ‖inputAB I Dg R Q H Z U F ξ - modifiedAB I Dg R Q H J Z U F ξ‖ ≤
      2*Y*(jumpsY (Y*K*R) Z).card+38000*((Y*K:ℕ):ℝ)*R/L := by
  have t := freeze_errorAB hy (K*R) Z hz
  rw [← mul_assoc Y K R] at t
  apply le_trans _ (add_le_add t (smooth_errorAB s room hh lo hi F hf))
  rw [inputAB,modifiedAB,← sum_sub_distrib,← sum_add_distrib]
  apply (norm_sum_le _ _).trans
  apply sum_le_sum;intro n _
  let a := U (n%Q)
  let z := freezeAB Y (K*R) Z (n/Y)
  let r := turnZ (ξ*n)
  let g := productAB I Dg n
  let f := F (n^3/(Y*K)^2%H)
  let u := smoothAB J (coeffAB ((Y*K)^2*H) (liftStep ((Y*K)^2) H F)) (cubePhaseAB ((Y*K)^2*H) n)
  change ‖a*(Z n*r*g)*f-a*(z*r*g)*u‖ ≤ ‖Z n-z‖+‖f-u‖
  rw [show a*(Z n*r*g)*f-a*(z*r*g)*u = a*(r*g)*f*(Z n-z)+a*(z*r*g)*(f-u) by ring]
  apply (norm_add_le _ _).trans
  have unit (v w : ℂ) (hv : ‖v‖ ≤ 1) (hw : ‖w‖ ≤ 1) : ‖v*w‖ ≤ 1 := by
    rw [norm_mul];exact (mul_le_of_le_one_left (norm_nonneg _) hv).trans hw
  rw [norm_mul _ (Z n-z),norm_mul _ (f-u)]
  have gc := product_capAB I Dg n
  have rc : ‖r‖ ≤ 1 := (turn_norm _).le
  exact add_le_add
    (mul_le_of_le_one_left (norm_nonneg _) (unit _ _ (unit _ _ (hu _) (unit _ _ rc gc)) (hf _)))
    (mul_le_of_le_one_left (norm_nonneg _) (unit _ _ (hu _)
      (unit _ _ (unit _ _ (freeze_capAB Y (K*R) Z hz _) rc) gc)))

end Mid
end Cost
end
end AuxNiceness.C3

/- FdiffAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

theorem ray_moveAB (J : ℕ) (x y : ℝ) (a : ℤ) :
    |‖∑ q ∈ range J, turnZ (q*x)‖-‖∑ q ∈ range J, turnZ (q*y)‖| ≤
      16*(J:ℝ)^2*|x-y-a| := by
  apply (abs_norm_sub_norm_le _ _).trans
  rw [← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  have h (q : ℕ) (hq : q ∈ range J) :
      ‖turnZ (q*x)-turnZ (q*y)‖ ≤ 16*J*|x-y-a| := by
    have e : turnZ (q*y) = turnZ (q*y + ((q*a:ℤ):ℝ)) := by rw [turn_add,turn_int,mul_one]
    rw [e]
    apply (turn_lip _ _).trans
    rw [show (q:ℝ)*x-(q*y+((q*a:ℤ):ℝ))=q*(x-y-a) by push_cast;ring,
      abs_mul,abs_of_nonneg (Nat.cast_nonneg q),← mul_assoc]
    gcongr;exact (mem_range.mp hq).le
  apply (sum_le_sum h).trans
  rw [sum_const,card_range,nsmul_eq_mul];exact le_of_eq (by ring)

theorem move_sqAB {x y j e : ℝ} (hx : 0≤x) (hy : 0≤y) (hj : 0<j) (he : 0≤e)
    (hu : e≤1) (h : |x-y| ≤ e*√j) :
    |x^2/j-y^2/j| ≤ 2*e*(1+y^2/j) := by
  rw [← sub_div,abs_div,abs_of_pos hj,div_le_iff₀ hj] 
  rw [sq_sub_sq,abs_mul,abs_of_nonneg (add_nonneg hx hy)]
  have v := (abs_le.mp h).2
  have c : x+y ≤ 2*y+√j := by
    linarith [mul_le_of_le_one_left (Real.sqrt_nonneg j) hu]
  rw [mul_comm (x+y)]
  apply (mul_le_mul h c (by positivity) (by positivity)).trans
  have d : √j*(2*y+√j) ≤ 2*(j+y^2) := by
    nlinarith [sq_nonneg (y-√j),Real.sq_sqrt hj.le]
  rw [mul_assoc]
  apply (mul_le_mul_of_nonneg_left d he).trans
  exact le_of_eq (by field_simp)

theorem moveAB (hj : 0<J) {x y e : ℝ} (he : 0 ≤ e) (hu : e ≤ 1)
    (h : ∃ a : ℤ, 16*(J:ℝ)^2*|x-y-a| ≤ e*√(J:ℝ)) :
    |fejAB J x-fejAB J y| ≤ 2*e*(1+fejAB J y) := by
  obtain ⟨a,ha⟩ := h
  exact move_sqAB (norm_nonneg _) (norm_nonneg _) (by positivity) he hu
    ((ray_moveAB J x y a).trans ha)

end Mid
end Cost
end
end AuxNiceness.C3

/- PhaseAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

def deltaAB (D h n : ℕ) := cubePhaseAB D n - cubePhaseAB D (n+h)

theorem horizontal_moveAB {n h y : ℕ} (hd : 0<D) (hn : n ≤ N)
    (hh : h ≤ N) (hy : y ≤ N) :
    |deltaAB D h (n+y)-deltaAB D h n| ≤ 12*(h:ℝ)*N*y/D := by
  unfold deltaAB cubePhaseAB;push_cast
  have e : (n:ℝ) ≤ N := by exact_mod_cast hn
  have f : (h:ℝ) ≤ N := by exact_mod_cast hh
  have g : (y:ℝ) ≤ N := by exact_mod_cast hy
  rw [show ((n:ℝ)+y)^3/D-(n+y+h:ℝ)^3/D-(n^3/(D:ℝ)-(n+h:ℝ)^3/D) =
    -(3*h*y*(2*(n:ℝ)+y+h)/D) by ring,abs_neg,abs_of_nonneg (by positivity)]
  apply div_le_div_of_nonneg_right _ (by positivity)
  apply (mul_le_mul_of_nonneg_left (show 2*(n:ℝ)+y+h ≤ 4*N by linarith)
    (by positivity : 0 ≤ 3*(h:ℝ)*y)).trans
  exact le_of_eq (by ring)

theorem vertical_idAB {U A : ℕ} (hq : 0<Q) (hu : 0<U) (ha : 0<A)
    (hp : P=Q*U) (hd : D=Q^2*(U*A)) (x z c : ℕ) :
    deltaAB D (Q*c) (P*z+x)-deltaAB D (Q*c) x =
      -(6*(c:ℝ)*x*z/A + 3*c*P*(z:ℝ)^2/A + 3*(c:ℝ)^2*P*z/(U*A:ℝ)) := by
  unfold deltaAB cubePhaseAB
  rw [hp,hd];push_cast;field_simp;ring

theorem vertical_moveAB {U A m x d z : ℕ} (hq : 0<Q) (hu : 0<U) (ha : 0<A)
    (hp : P=Q*U) (hd : D=Q^2*(U*A)) (hv : U*A ∣ P)
    (hm : ∃ p : ℤ, |6*(m:ℝ)*x/A-p| ≤ 2/(M:ℝ)) :
    ∃ a : ℤ, |deltaAB D (Q*(m*d)) (P*z+x)-deltaAB D (Q*(m*d)) x-a| ≤
      2*(d:ℝ)*z/M := by
  obtain ⟨p,hp'⟩ := hm
  obtain ⟨t,ht⟩ := hv
  refine ⟨-(p*d*z+3*(m*d:ℤ)*U*t*z^2+3*(m*d:ℤ)^2*t*z),?_⟩
  rw [vertical_idAB hq hu ha hp hd,ht]
  push_cast
  have h := mul_le_mul_of_nonneg_right hp' (by positivity : 0 ≤ (d:ℝ)*z)
  rw [← abs_of_nonneg (by positivity : 0 ≤ (d:ℝ)*z),← abs_mul,abs_of_nonneg (by positivity : 0 ≤ (d:ℝ)*z)] at h
  apply le_trans _ (h.trans (le_of_eq (by ring)))
  rw [← abs_neg];apply le_of_eq;congr 1;field_simp;ring

end Mid
end Cost
end
end AuxNiceness.C3

/- SetupAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

structure SetupAB (Y K R Q W M S J H L V B : ℕ) : Prop where
  yp : 0<Y
  wp : 0<W
  mp : 0<M
  sp : 0<S
  qp : 0<Q
  vp : 0<V
  hp : 0<H
  phase : (Y*K)^2*H=Q^2*(V*(Y*W))
  split : Y*K=Q*V
  reserve : V*(Y*W) ∣ Y*K
  cell : Y*W ∣ Q
  lifts : Y*K*R=Q*B
  enough : M*S ≤ B
  choose : 6*M^2 ≤ W
  size : SizeW (Y*K) R L (Y*K*R)
  room : 24*R*L^11 ≤ Y*K
  low : H*L^2 ≤ J
  high : J ≤ (Y*K)^2*H

variable {V B : ℕ} {e : ℝ}

def feeAB (Y K R Q M S H : ℕ) :=
  12*((Q*(M*S):ℕ):ℝ)*(Y*K*R:ℕ)*Y/((Y*K)^2*H:ℕ) + 2*(S:ℝ)*R/M

def GoodAB (Y W M : ℕ) (m : ℕ → ℕ) :=
  (∀ i, 0 < m i ∧ m i ≤ M) ∧
  ∀ k y : ℕ, y < Y → ∃ p : ℤ,
        |6*(m (k%W):ℝ)*(Y*k+y:ℕ)/(Y*W:ℝ)-p| ≤ 2/(M:ℝ)

theorem SetupAB.move (s : SetupAB Y K R Q W M S J H L V B)
    {m : ℕ → ℕ} (hm : GoodAB Y W M m) {k y z d : ℕ}
    (hk : k<K) (hy : y<Y) (hz : z<R) (hd : d<S) :
    ∃ a : ℤ, |deltaAB ((Y*K)^2*H) (heightAB Q W m d k) (locAB Y K k y z) -
      deltaAB ((Y*K)^2*H) (heightAB Q W m d k) (Y*k)-a| ≤ feeAB Y K R Q M S H := by
  have v := hm.2 k 0 s.yp
  simp only [add_zero,← Nat.cast_mul Y W] at v
  obtain ⟨a,ha⟩ := vertical_moveAB (z:=z) (d:=d) s.qp s.vp (Nat.mul_pos s.yp s.wp)
    s.split s.phase s.reserve v
  have u : heightAB Q W m d k ≤ Q*(M*S) :=
    Nat.mul_le_mul_left _ (Nat.mul_le_mul (hm.1 _).2 hd.le)
  have w : Q*(M*S) ≤ Y*K*R := s.lifts ▸ Nat.mul_le_mul_left _ s.enough
  have kp : 0<K := by omega
  have yp := s.yp
  have rp := s.size.block
  have h1 : Y*K*z + Y*k ≤ Y*K*R := calc
    _ ≤ Y*K*z + Y*K := Nat.add_le_add_left (Nat.mul_le_mul_left _ hk.le) _
    _ = Y*K*(z+1) := (Nat.mul_succ _ _).symm
    _ ≤ _ := Nat.mul_le_mul_left _ hz
  have h2 : Y ≤ Y*K*R := (Nat.le_mul_of_pos_right _ kp).trans (Nat.le_mul_of_pos_right _ rp)
  have dp : 0 < (Y*K)^2*H := Nat.mul_pos (by positivity) s.hp
  have c := horizontal_moveAB dp h1 (u.trans w) (hy.le.trans h2)
  refine ⟨a,?_⟩
  rw [locAB,← add_assoc,(show ∀ x y z a : ℝ, x-y-a=(x-z)+(z-y-a) by intros;ring) _ _ (deltaAB ((Y*K)^2*H) (heightAB Q W m d k) (Y*K*z+Y*k))]
  apply (abs_add_le _ _).trans
  apply add_le_add
  · apply c.trans;gcongr
  · apply ha.trans;gcongr

end Mid
end Cost
end
end AuxNiceness.C3

/- DriftAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))
variable {V B : ℕ} {e : ℝ}

theorem SetupAB.jp (s : SetupAB Y K R Q W M S J H L V B) : 0<J :=
  lt_of_lt_of_le (Nat.mul_pos s.hp (pow_pos s.size.aux.2.1 2)) s.low

def massAB (K R Y : ℕ) (w : ℕ → ℝ) := ∑ k ∈ range K, (R:ℝ)*(Y*(1+w k))

theorem drift_boundAB (s : SetupAB Y K R Q W M S J H L V B)
    {m : ℕ → ℕ} (hm : GoodAB Y W M m) {d : ℕ} (hd : d<S)
    (he : 0 ≤ e) (hu : e ≤ 1) (fee : 16*(J:ℝ)^2*feeAB Y K R Q M S H ≤ e*√(J:ℝ)) :
    driftAB K R J Y (cubePhaseAB ((Y*K)^2*H)) (heightAB Q W m d) ≤
      2*e*massAB K R Y (frozenAB J Y (cubePhaseAB ((Y*K)^2*H)) (heightAB Q W m d)) := by
  rw [driftAB,massAB,mul_sum]
  apply sum_le_sum;intro k hk
  let w := frozenAB J Y (cubePhaseAB ((Y*K)^2*H)) (heightAB Q W m d) k
  let f := fun z y => kernelAB J (cubePhaseAB ((Y*K)^2*H)) (heightAB Q W m d k) (locAB Y K k y z)
  have l (z) (hz : z ∈ range R) (y) (hy : y ∈ range Y) :
      |f z y-w| ≤ 2*e*(1+w) := by
    obtain ⟨a,ha⟩ := s.move hm (mem_range.mp hk) (mem_range.mp hy) (mem_range.mp hz) hd
    exact moveAB s.jp he hu ⟨a,(mul_le_mul_of_nonneg_left ha (by positivity : 0 ≤ 16*(J:ℝ)^2)).trans fee⟩
  apply (sum_le_sum (fun z hz => sum_le_sum (l z hz))).trans
  rw [sum_const,card_range,nsmul_eq_mul,sum_const,card_range,nsmul_eq_mul]
  exact le_of_eq (by unfold w;ring)

def priceAB (R Q W J H : ℕ) (m : ℕ → ℕ) (e : ℝ) (d : ℕ) :=
  let h := heightAB Q W m d
  let w := frozenAB J Y (cubePhaseAB ((Y*K)^2*H)) h
  √(chargeAB I Dg K R Y w h)+2*e*massAB K R Y w

def billAB (R Q W J H S : ℕ) (m : ℕ → ℕ) (e : ℝ) :=
  4*((Y*K*R:ℕ):ℝ)*((S:ℝ)*((Y*K*R:ℕ)*(J:ℝ))+
        ∑ d ∈ (range S).erase 0, ((S-d:ℕ):ℝ)*priceAB I Dg R Q W J H m e d)

end Mid
end Cost
end
end AuxNiceness.C3

/- MainAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))
variable {V B : ℕ} {e : ℝ}

theorem sectionElevenAB (s : SetupAB Y K R Q W M S J H L V B)
    (he : 0 ≤ e) (hu : e ≤ 1) (fee : 16*(J:ℝ)^2*feeAB Y K R Q M S H ≤ e*√(J:ℝ)) :
    ∃ m : ℕ → ℕ, GoodAB Y W M m ∧
    ∀ Z U F : ℕ → ℂ, (∀ i, ‖Z i‖ ≤ 1) → (∀ i, ‖U i‖ ≤ 1) →
    (∀ i, ‖F i‖ ≤ 1) → ∀ ξ : ℝ,
    ‖inputAB I Dg R Q H Z U F ξ‖ ≤
      2*Y*(jumpsY (Y*K*R) Z).card+38000*((Y*K:ℕ):ℝ)*R/L+
      √(billAB I Dg R Q W J H S m e)/S := by
  obtain ⟨m,a,c⟩ := choose_slotAB s.yp s.wp s.mp s.choose
  have hm : GoodAB Y W M m := ⟨a,c⟩
  refine ⟨m,hm,?_⟩
  intro Z U F hz hu' hf ξ
  have q : Q ∣ Y*K := ⟨V,s.split⟩
  have mS (i) : m i*S ≤ B := (Nat.mul_le_mul_right _ (a i).2).trans s.enough
  have z (i : ℕ) (hi : K*R ≤ i) : freezeAB Y (K*R) Z i = 0 := ite_eq_right (not_lt.mpr hi)
  have p := parsevalAB (s.jp.trans_le s.high) s.high (liftStep ((Y*K)^2) H F) (fun _ => hf _)
  have u := reductionAB I Dg s.yp s.cell q s.lifts s.qp s.jp s.sp _
    (freeze_capAB Y (K*R) Z hz) z ξ U hu' m mS _ p (cubePhaseAB ((Y*K)^2*H))
  have b : (S:ℝ)^2*‖modifiedAB I Dg R Q H J Z U F ξ‖^2 ≤ billAB I Dg R Q W J H S m e := by
    apply u.trans
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    apply add_le_add le_rfl
    apply sum_le_sum;intro d hd
    apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
    exact add_le_add le_rfl (drift_boundAB s hm (mem_range.mp (mem_erase.mp hd).2) he hu fee)
  apply (norm_le_norm_sub_add _ (modifiedAB I Dg R Q H J Z U F ξ)).trans
  apply add_le_add (input_errorAB I Dg s.yp s.size s.room s.hp s.low s.high Z U F hz hu' hf ξ Q)
  rw [le_div_iff₀ (by exact_mod_cast s.sp : 0 < (S:ℝ)),mul_comm]
  rw [← mul_pow] at b
  simpa only [Real.sqrt_sq (show 0 ≤ (S:ℝ)*‖modifiedAB I Dg R Q H J Z U F ξ‖ by positivity)]
    using Real.sqrt_le_sqrt b

end Mid
end Cost
end
end AuxNiceness.C3

/- ScalesAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

theorem scalesAB (hy : 224 ≤ Y) (yr : Y^2 ≤ R) (dp : 0<D)
    (yw : Y*W=R^42) (k : K=W*D*R^39) :
    SetupAB Y K R (R^42*D) W (R^12) (R^4*Y) (R^4) (R^3) Y (R^39) (R^40) := by
  have yp : 0<Y := by omega
  have y : Y ≤ R := (Nat.le_self_pow (by decide : 2 ≠ 0) Y).trans yr
  have rp : 0<R := yp.trans_le y
  have w : 6*R^24 ≤ W := by
    apply Nat.le_of_mul_le_mul_left _ yp
    rw [yw]
    calc
      _ ≤ R*(R*R^24) := by gcongr;omega
      _ = R^26 := by ring
      _ ≤ _ := Nat.pow_le_pow_right rp (by decide)
  have p : Y*K=R^42*D*R^39 := by rw [k,← mul_assoc,← mul_assoc,yw]
  have u : R^81 ≤ Y*K := by
    rw [p,show R^81=R^42*R^39 by ring]
    exact Nat.mul_le_mul_right _ (Nat.le_mul_of_pos_right _ dp)
  have l : Y^16 ≤ Y*K := (Nat.pow_le_pow_left y 16).trans
    ((Nat.pow_le_pow_right rp (by decide : 16 ≤ 81)).trans u)
  refine ⟨yp,lt_of_lt_of_le (by positivity) w,by positivity,by positivity,by positivity,
    by positivity,by positivity,?_,p,?_,?_,?_,?_,?_,⟨by omega,rp,l,by omega⟩,?_,?_,?_⟩
  · rw [p,yw];ring
  · rw [p,yw];exact ⟨D,by ring⟩
  · rw [yw];exact dvd_mul_right _ _
  · rw [p];ring
  · apply (Nat.mul_le_mul_left (R^12) (Nat.mul_le_mul_left (R^4) y)).trans
    rw [show R^12*(R^4*R)=R^17 by ring];exact Nat.pow_le_pow_right rp (by decide)
  · rw [← pow_mul];exact w
  · apply le_trans _ u
    calc
      _ ≤ R*R*R^11 := by gcongr;omega
      _ = R^13 := by ring
      _ ≤ _ := Nat.pow_le_pow_right rp (by decide)
  · rw [pow_succ R 3];exact Nat.mul_le_mul_left _ yr
  · rw [pow_succ' R 3]
    apply Nat.mul_le_mul_right
    exact (Nat.le_self_pow (by decide : 81 ≠ 0) R).trans (u.trans (Nat.le_self_pow (by decide) _))

end Mid
end Cost
end
end AuxNiceness.C3

/- RatesAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

theorem fee_boundAB (hy : 224 ≤ Y) (yr : Y^2 ≤ R) (dp : 0<D)
    (yw : Y*W=R^42) (k : K=W*D*R^39) :
    16*((R^4:ℕ):ℝ)^2*feeAB Y K R (R^42*D) (R^12) (R^4*Y) (R^3) ≤
      (224/(Y:ℝ))*√((R^4:ℕ):ℝ) := by
  have yp : 0<Y := by omega
  have y : Y ≤ R := (Nat.le_self_pow (by decide : 2 ≠ 0) Y).trans yr
  have rp : 0<R := yp.trans_le y
  have p : Y*K=R^42*D*R^39 := by rw [k,← mul_assoc,← mul_assoc,yw]
  have a : (Y:ℝ)^2 ≤ R := by exact_mod_cast yr
  have b : (Y:ℝ)^3 ≤ (R:ℝ)^19 := by
    apply (pow_le_pow_left₀ (Nat.cast_nonneg Y) (by exact_mod_cast y : (Y:ℝ) ≤ R) 3).trans
    exact pow_le_pow_right₀ (by exact_mod_cast rp : 1 ≤ (R:ℝ)) (by decide)
  unfold feeAB;rw [p];push_cast
  rw [show (R:ℝ)^4=((R:ℝ)^2)^2 by ring,Real.sqrt_sq (by positivity)]
  calc
    _ = 192*(Y:ℝ)^2/(R:ℝ)^17 + 32*Y*R := by field_simp;ring
    _ ≤ 192*(R:ℝ)^2/Y + 32*(R:ℝ)^2/Y := by
      apply add_le_add
      · field_simp
        nlinarith only [b]
      · field_simp
        nlinarith only [a]
    _ = _ := by ring

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))

theorem four_linear_wordsAB (hy : 224 ≤ Y) (yr : Y^2 ≤ R) (dp : 0<D)
    (yw : Y*W=R^42) (k : K=W*D*R^39) :
    ∃ m : ℕ → ℕ, GoodAB Y W (R^12) m ∧
    ∀ Z U F : ℕ → ℂ, (∀ i, ‖Z i‖ ≤ 1) → (∀ i, ‖U i‖ ≤ 1) →
    (∀ i, ‖F i‖ ≤ 1) → ∀ ξ : ℝ,
    ‖inputAB I Dg R (R^42*D) (R^3) Z U F ξ‖ ≤
      2*Y*(jumpsY (Y*K*R) Z).card+38000*((Y*K:ℕ):ℝ)*R/Y+
      √(billAB I Dg R (R^42*D) W (R^4) (R^3) (R^4*Y) m (224/Y))/(R^4*Y:ℕ) := by
  exact sectionElevenAB I Dg (scalesAB hy yr dp yw k) (by positivity)
    (div_le_one_of_le₀ (by exact_mod_cast hy) (Nat.cast_nonneg _)) (fee_boundAB hy yr dp yw k)

end Mid
end Cost
end
end AuxNiceness.C3

/- RestoreAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))
variable {V B : ℕ} {e : ℝ}

def omegaAB (J Y : ℕ) (x : ℕ → ℝ) (h : ℕ → ℕ) (k y : ℕ) :=
  kernelAB J x (h k) (Y*k+y)

theorem restoreAB (s : SetupAB Y K R Q W M S J H L V B)
    {m : ℕ → ℕ} (hm : GoodAB Y W M m) {d : ℕ} (hd : d<S)
    (he : 0 ≤ e) (hu : e ≤ 1) (fee : 16*(J:ℝ)^2*feeAB Y K R Q M S H ≤ e*√(J:ℝ))
    (k y : ℕ) (hk : k<K) (hy : y<Y) :
    frozenAB J Y (cubePhaseAB ((Y*K)^2*H)) (heightAB Q W m d) k ≤
      3*omegaAB J Y (cubePhaseAB ((Y*K)^2*H)) (heightAB Q W m d) k y+2*e := by
  obtain ⟨a,ha⟩ := s.move hm hk hy s.size.block hd
  rw [locAB,mul_zero,zero_add] at ha
  let h := heightAB Q W m d k
  let x := deltaAB ((Y*K)^2*H) h (Y*k)
  let t := deltaAB ((Y*K)^2*H) h (Y*k+y)
  have v : |x-t-(-a:ℤ)| ≤ feeAB Y K R Q M S H := by
    rw [Int.cast_neg,show x-t- -(a:ℝ)= -(t-x-a) by ring,abs_neg];exact ha
  have b := moveAB s.jp (x:=x) (y:=t) he hu
    ⟨-a,(mul_le_mul_of_nonneg_left v (by positivity : 0 ≤ 16*(J:ℝ)^2)).trans fee⟩
  change fejAB J x ≤ 3*fejAB J t+2*e
  linarith [(abs_le.mp b).2,mul_le_of_le_one_left (fej_posAB J t) hu]

theorem cost_capAB (R : ℕ) (h : ℕ → ℕ) (k y v : ℕ) :
    wordsCostAB I Dg R Y h k y v ≤ R := by
  rw [← row_wordsAB,rowAB]
  have u (y z) : ‖pairAB I Dg Y h k y z‖ ≤ 1 := by
    simp only [pairAB,norm_mul,RCLike.norm_conj]
    exact (mul_le_of_le_one_left (norm_nonneg _) (product_capAB I Dg _)).trans (product_capAB I Dg _)
  apply (norm_sum_le _ _).trans
  have b (z) : ‖pairAB I Dg Y h k y z*cj (pairAB I Dg Y h k (y+v) z)‖ ≤ 1 := by
    rw [norm_mul,RCLike.norm_conj]
    exact (mul_le_of_le_one_left (norm_nonneg _) (u _ _)).trans (u _ _)
  simpa using sum_le_sum (s:=range R) (fun z _ => b z)

def weightedWordsAB (R : ℕ) (w : ℕ → ℕ → ℝ) (h : ℕ → ℕ) (v : ℕ) :=
  ∑ k ∈ range K, ∑ y ∈ range Y, w k y*wordsCostAB I Dg R Y h k y v

theorem payAB (R : ℕ) (w : ℕ → ℕ → ℝ) (h : ℕ → ℕ) (u : ℕ → ℝ)
    (he : 0≤e) (hc : ∀ k y, k<K → y<Y → u k ≤ 3*w k y+2*e) (v : ℕ) :
    ∑ k ∈ range K, u k*∑ y ∈ range Y, wordsCostAB I Dg R Y h k y v ≤
      3*weightedWordsAB I Dg R w h v+2*e*Y*K*R := by
  have a (k) (hk : k ∈ range K) (y) (hy : y ∈ range Y) :
      u k*wordsCostAB I Dg R Y h k y v ≤
      3*(w k y*wordsCostAB I Dg R Y h k y v)+2*e*R := by
    apply (mul_le_mul_of_nonneg_right (hc k y (mem_range.mp hk) (mem_range.mp hy))
      (by unfold wordsCostAB;positivity : 0 ≤ wordsCostAB I Dg R Y h k y v)).trans
    rw [add_mul,mul_assoc 3]
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_left (cost_capAB I Dg R h k y v) (by positivity))
  simp only [mul_sum]
  apply (sum_le_sum (fun k hk => sum_le_sum (a k hk))).trans
  simp only [sum_add_distrib,← mul_sum,sum_const,card_range,nsmul_eq_mul]
  exact le_of_eq (by unfold weightedWordsAB;ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- PayAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))
variable {V B : ℕ} {e : ℝ}

theorem restore_massAB (hy : 0<Y) (w : ℕ → ℕ → ℝ) (u : ℕ → ℝ)
    (hu : e ≤ 1) (hc : ∀ k y, k<K → y<Y → u k ≤ 3*w k y+2*e)
    (hw : ∑ k ∈ range K, ∑ y ∈ range Y, w k y ≤ 2*Y*(K:ℝ)) :
    ∑ k ∈ range K, u k ≤ 8*K := by
  have a := sum_le_sum (s:=range K) (fun k hk => sum_le_sum (s:=range Y)
    (fun y hy' => hc k y (mem_range.mp hk) (mem_range.mp hy')))
  simp only [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,← mul_sum] at a
  apply le_of_mul_le_mul_left _ (by positivity : 0 < (Y:ℝ))
  linarith only [a,hw,mul_le_of_le_one_right (by positivity : 0 ≤ (K:ℝ)*Y) hu]

def rateAB (Y : ℕ) (e δ : ℝ) := 16*(8/(Y:ℝ)+3*δ+2*e)

theorem pay_chargeAB (hy : 0<Y) (R : ℕ) (w : ℕ → ℕ → ℝ) (h : ℕ → ℕ)
    (u : ℕ → ℝ) (up : ∀ k, 0 ≤ u k) (us : ∑ k ∈ range K, u k ≤ 8*K)
    (he : 0≤e) (hc : ∀ k y, k<K → y<Y → u k ≤ 3*w k y+2*e)
    {δ : ℝ} (dp : 0 ≤ δ)
    (hw : ∀ v, 0<v → v<Y → weightedWordsAB I Dg R w h v ≤ δ*(Y*K*R:ℝ)) :
    chargeAB I Dg K R Y u h ≤ (Y*K*R:ℝ)^2*rateAB Y e δ := by
  have a (v : ℕ) (hv : v ∈ (range Y).erase 0) :
      ∑ k ∈ range K, u k*∑ y ∈ range Y, wordsCostAB I Dg R Y h k y v ≤
        3*(δ*(Y*K*R:ℝ))+2*e*Y*K*R := by
    apply (payAB I Dg R w h u he hc v).trans
    exact add_le_add (mul_le_mul_of_nonneg_left (hw v (Nat.pos_of_ne_zero (mem_erase.mp hv).1)
      (mem_range.mp (mem_erase.mp hv).2)) (by norm_num)) le_rfl
  have b := sum_le_sum a
  rw [sum_const,nsmul_eq_mul] at b
  have l := b.trans (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr
    (show ((range Y).erase 0).card ≤ Y by exact card_erase_le.trans (card_range Y).le)) (by positivity))
  have nn : 0 ≤ ∑ k ∈ range K, u k := sum_nonneg fun _ _ => up _
  unfold chargeAB
  apply le_trans (mul_le_mul (mul_le_mul_of_nonneg_right us (Nat.cast_nonneg R))
    (mul_le_mul_of_nonneg_left (add_le_add (mul_le_mul_of_nonneg_right us
      (by positivity : 0 ≤ (Y:ℝ)*R)) l) (by norm_num : (0:ℝ) ≤ 2))
    (by exact mul_nonneg (by norm_num) (add_nonneg (by positivity) (sum_nonneg fun _ _ => sum_nonneg fun k _ => mul_nonneg (up k) (sum_nonneg fun _ _ => norm_nonneg _)))) (by positivity))
  exact le_of_eq (by unfold rateAB;field_simp;ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- TaskAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))
variable {V B : ℕ} {e : ℝ}

def taskAB (R Q W J H S : ℕ) (m : ℕ → ℕ) (δ : ℝ) :=
  ∀ d, 0<d → d<S →
    let h := heightAB Q W m d
    let w := omegaAB J Y (cubePhaseAB ((Y*K)^2*H)) h
    (∑ k ∈ range K, ∑ y ∈ range Y, w k y ≤ 2*Y*(K:ℝ)) ∧
    ∀ v, 0<v → v<Y → weightedWordsAB I Dg R w h v ≤ δ*(Y*K*R:ℝ)

def rowRateAB (Y : ℕ) (e δ : ℝ) := √(rateAB Y e δ)+18*e

theorem price_boundAB (s : SetupAB Y K R Q W M S J H L V B)
    {m : ℕ → ℕ} (hm : GoodAB Y W M m) {d : ℕ} (hd0 : 0<d) (hd : d<S)
    (he : 0 ≤ e) (hu : e ≤ 1) (fee : 16*(J:ℝ)^2*feeAB Y K R Q M S H ≤ e*√(J:ℝ))
    {δ : ℝ} (dp : 0 ≤ δ) (t : taskAB I Dg R Q W J H S m δ) :
    priceAB I Dg R Q W J H m e d ≤ (Y*K*R:ℝ)*rowRateAB Y e δ := by
  let h := heightAB Q W m d
  let w := omegaAB J Y (cubePhaseAB ((Y*K)^2*H)) h
  let u := frozenAB J Y (cubePhaseAB ((Y*K)^2*H)) h
  have c := restoreAB s hm hd he hu fee
  have a := restore_massAB s.yp w u hu c (t d hd0 hd).1
  have l := pay_chargeAB I Dg s.yp R w h u (fun _ => fej_posAB _ _) a he c dp (t d hd0 hd).2
  have z : massAB K R Y u ≤ R*(Y*(K+8*(K:ℝ))) := by
    simp only [massAB,← mul_sum,sum_add_distrib,sum_const,card_range,nsmul_eq_mul,mul_one]
    gcongr
  apply le_trans (add_le_add (Real.sqrt_le_sqrt l) (mul_le_mul_of_nonneg_left z
    (by positivity : 0 ≤ 2*e)))
  rw [Real.sqrt_mul (by positivity),Real.sqrt_sq (by positivity)]
  exact le_of_eq (by unfold rowRateAB;ring)

theorem bill_boundAB {m : ℕ → ℕ} {δ : ℝ} (he : 0 ≤ e) (jy : S=J*Y)
    (hy : 0<Y) (hj : 0<J)
    (h : ∀ d, 0<d → d<S → priceAB I Dg R Q W J H m e d ≤ (Y*K*R:ℝ)*rowRateAB Y e δ) :
    √(billAB I Dg R Q W J H S m e)/S ≤
      (Y*K*R:ℝ)*√(4*(1/(Y:ℝ)+rowRateAB Y e δ)) := by
  have rp : 0 ≤ rowRateAB Y e δ := by unfold rowRateAB;positivity
  have sp : 0<S := by rw [jy];positivity
  have a (d) (hd : d ∈ (range S).erase 0) :
      ((S-d:ℕ):ℝ)*priceAB I Dg R Q W J H m e d ≤ S*((Y*K*R:ℝ)*rowRateAB Y e δ) :=
    (mul_le_mul_of_nonneg_left (h d (Nat.pos_of_ne_zero (mem_erase.mp hd).1)
      (mem_range.mp (mem_erase.mp hd).2)) (Nat.cast_nonneg _)).trans
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.sub_le _ _)) (by positivity))
  have b := sum_le_sum a
  rw [sum_const,nsmul_eq_mul] at b
  have l := b.trans (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr
    (show ((range S).erase 0).card ≤ S from card_erase_le.trans (card_range S).le)) (by positivity))
  rw [div_le_iff₀ (by positivity),billAB]
  apply (Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left (add_le_add le_rfl l) (by positivity))).trans
  rw [show 4*((Y*K*R:ℕ):ℝ)*((S:ℝ)*((Y*K*R:ℕ)*(J:ℝ))+S*(S*((Y*K*R:ℝ)*rowRateAB Y e δ))) =
    (Y*K*R*(S:ℝ))^2*(4*(1/(Y:ℝ)+rowRateAB Y e δ)) by rw [jy];push_cast;field_simp,
    Real.sqrt_mul (by positivity),Real.sqrt_sq (by positivity)]
  exact le_of_eq (by ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- EndAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))
variable {V B : ℕ} {e : ℝ}

def finalRateAB (Y : ℕ) (δ : ℝ) :=
  38000/(Y:ℝ)+√(4*(1/(Y:ℝ)+rowRateAB Y (224/Y) δ))

theorem section11AB (hy : 224 ≤ Y) (yr : Y^2 ≤ R) (dp : 0<D)
    (yw : Y*W=R^42) (k : K=W*D*R^39) :
    ∃ m : ℕ → ℕ, GoodAB Y W (R^12) m ∧
    ∀ δ : ℝ, 0 ≤ δ → taskAB I Dg R (R^42*D) W (R^4) (R^3) (R^4*Y) m δ →
    ∀ Z U F : ℕ → ℂ, (∀ i, ‖Z i‖ ≤ 1) → (∀ i, ‖U i‖ ≤ 1) →
    (∀ i, ‖F i‖ ≤ 1) → ∀ ξ : ℝ,
    ‖inputAB I Dg R (R^42*D) (R^3) Z U F ξ‖ ≤
      2*Y*(jumpsY (Y*K*R) Z).card+(Y*K*R:ℝ)*finalRateAB Y δ := by
  obtain ⟨m,hm,a⟩ := four_linear_wordsAB I Dg hy yr dp yw k
  refine ⟨m,hm,?_⟩
  intro δ de t Z U F hz hu hf ξ
  have s := scalesAB hy yr dp yw k
  have h := bill_boundAB I Dg (by positivity : 0 ≤ 224/(Y:ℝ)) (rfl : R^4*Y=R^4*Y) s.yp s.jp
    (fun _ h₀ h₁ => price_boundAB I Dg s hm h₀ h₁ (by positivity)
      (div_le_one_of_le₀ (by exact_mod_cast hy) (Nat.cast_nonneg _)) (fee_boundAB hy yr dp yw k) de t)
  apply (a Z U F hz hu hf ξ).trans
  apply (add_le_add le_rfl h).trans
  exact le_of_eq (by unfold finalRateAB;push_cast;ring)

theorem shift_sizeAB (hy : 224 ≤ Y) (yr : Y^2 ≤ R) 
    {m : ℕ → ℕ} (hm : GoodAB Y W (R^12) m) {d : ℕ} (hd : 0<d) (hu : d<R^4*Y) (i : ℕ) :
    1 ≤ m i*d ∧ m i*d ≤ R^17 := by
  have y : Y ≤ R := (Nat.le_self_pow (by decide : 2 ≠ 0) Y).trans yr
  have _yp : 0<Y := by omega
  refine ⟨Nat.mul_pos (hm.1 i).1 hd,?_⟩
  apply (Nat.mul_le_mul (hm.1 i).2 (hu.le.trans (Nat.mul_le_mul_left _ y))).trans
  exact le_of_eq (by ring)

theorem radixAB (hb : 2 ≤ b) (hg : 82*g ≤ L) :
    let R := b^g
    let Y := b^(g/2)
    let W := b^(42*g-g/2)
    let D := b^(L-82*g)
    let K := b^(L-g-g/2)
    Y^2 ≤ R ∧ 0<D ∧ Y*W=R^42 ∧ K=W*D*R^39 ∧
    Y*K=b^(L-g) ∧ Y*K*R=b^L ∧ R^42*D=b^(L-40*g) ∧ (Y*K)^2*R^3=(b^L)^2*R := by
  dsimp only
  simp only [← pow_mul,← pow_add]
  refine ⟨Nat.pow_le_pow_right (by omega) (by omega),by positivity,?_,?_,?_,?_,?_,?_⟩ <;>
    congr 1 <;> omega

theorem band_fitsAB {i t : ℕ} (hi : i+t ≤ 2*(L-g)) :
    b^i*b^t ∣ (b^(L-g))^2 := by
  rw [← pow_add,← pow_mul];exact pow_dvd_pow _ (by omega)

end Mid
end Cost
end
end AuxNiceness.C3

/- MassAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

theorem positive_waveAB (hj : 0<J) (x : ℕ → ℝ) (N : ℕ) {a : ℝ}
    (ha : 0≤a) (h : ∀ d : ℕ, 0<d → d<J → ‖∑ i ∈ range N, turnZ (d*x i)‖ ≤ a) :
    |∑ i ∈ range N, fejAB J (x i) - (N:ℝ)| ≤ J*a := by
  let f := fun (i j : ℕ) => ∑ n ∈ range N, waveAB (i,j) (x n)
  have e : ∑ i ∈ range J, ∑ j ∈ range J, f i j =
      (J:ℂ)*↑(∑ n ∈ range N, fejAB J (x n)) := by
    unfold f
    rw [← sum_product' (range J) (range J),sum_comm,Complex.ofReal_sum,mul_sum]
    apply sum_congr rfl;intro n _
    simpa [waveAB,turnZ] using wave_sumAB J (x n) 0
  have b (i j : ℕ) (l : j < i) (hi : i<J) : ‖f i j‖ ≤ a := by
    have t := h (i-j) (by omega) (by omega)
    simp only [Nat.cast_sub l.le] at t
    exact t
  have c (i) (hi : i ∈ range J) (j) (hj' : j ∈ range J) :
      ‖f i j-(if i=j then (N:ℂ) else 0)‖ ≤ a := by
    by_cases z : i=j
    · subst j;simpa [f,waveAB,turnZ] using ha
    rw [ite_eq_right z,sub_zero]
    rcases lt_or_gt_of_ne z with l|l
    · have u : f i j = cj (f j i) := by
        unfold f;rw [map_sum];apply sum_congr rfl;intro n _
        unfold waveAB;rw [← turn_neg];congr 1;ring
      rw [u,RCLike.norm_conj];exact b j i l (mem_range.mp hj')
    · exact b i j l (mem_range.mp hi)
  have v := (norm_sum_le (range J) (fun i => ∑ j ∈ range J, (f i j -
    (if i=j then (N:ℂ) else 0)))).trans (sum_le_sum (fun i hi =>
      (norm_sum_le _ _).trans (sum_le_sum (c i hi))))
  simp only [sum_sub_distrib,e,sum_ite_eq,sum_const,card_range,nsmul_eq_mul] at v
  have t : (∑ i ∈ range J, if i ∈ range J then (N:ℂ) else 0) = (J:ℂ)*N := by
    rw [sum_congr rfl (g:=fun _ => (N:ℂ)) (fun _ hi => ite_eq_left hi)];simp
  rw [t,← mul_sub,norm_mul,Complex.norm_natCast,← Complex.ofReal_natCast N,
    ← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs] at v
  exact le_of_mul_le_mul_left v (by positivity : 0 < (J:ℝ))

end Mid
end Cost
end
end AuxNiceness.C3

/- QuadAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

theorem quadratic_massAB {c A : ℕ} (hc : 0<c) (hp : 0<A) (hq : 0<Q)
    (hj : 0<J) (hl : 12 ≤ L) (hn : L^16 ≤ N) (hK : K ≤ N)
    (hr : 36*J*c*L^10 ≤ N) (hd : D=A^2*Q*N) (x : ℕ) :
    |∑ i ∈ range K, fejAB J (deltaAB D (Q*c) (A*i+x)) - (K:ℝ)| ≤
      J*(8*(N:ℝ)/L) := by
  apply positive_waveAB hj _ _ (by positivity)
  intro d dp dj
  have lp : 0<L := by omega
  have np : 0<N := lt_of_lt_of_le (by positivity) hn
  let a := 3*(d:ℝ)*c/N
  let b' := (d:ℝ)*(6*x*c+3*Q*(c:ℝ)^2)/(A*N:ℝ)
  let c' := -(d:ℝ)*deltaAB D (Q*c) x
  have lo : 1 ≤ 2*a*N := by
    unfold a
    rw [← mul_div_assoc,div_mul_cancel₀ _ (by positivity)]
    exact_mod_cast (show 1 ≤ 2*(3*d*c) by exact Nat.one_le_of_lt (by positivity))
  have hi : 12*a*L^10 ≤ 1 := by
    unfold a
    rw [← mul_div_assoc,div_mul_eq_mul_div,div_le_one (by positivity)]
    have h : 36*(d:ℝ)*c*L^10 ≤ N := by
      exact_mod_cast le_trans (Nat.mul_le_mul_right (L^10)
        (Nat.mul_le_mul_right c (Nat.mul_le_mul_left 36 dj.le))) hr
    linarith
  have t := low_quadratic hl hn hK lo hi b' c'
  have e (i : ℕ) : (d:ℝ)*deltaAB D (Q*c) (A*i+x) =
      -(a*i^2+b'*i+c') := by
    unfold a b' c' deltaAB cubePhaseAB
    rw [hd];push_cast;field_simp;ring
  simp_rw [e,turn_neg]
  rw [← map_sum,RCLike.norm_conj]
  exact t

theorem mass_fullAB {c A : ℕ} (hc : 0<c) (hp : 0<A) (hq : 0<Q)
    (hj : 0<J) (hl : 12 ≤ L) (hn : L^16 ≤ N) (h : 8*J ≤ L)
    (hr : 36*J*c*L^10 ≤ N) (hd : D=A^2*Q*N) (x : ℕ) :
    ∑ i ∈ range N, fejAB J (deltaAB D (Q*c) (A*i+x)) ≤ 2*N := by
  have l := quadratic_massAB hc hp hq hj hl hn le_rfl hr hd x
  have p : 0<(L:ℝ) := by exact_mod_cast (by omega : 0<L)
  have u : J*(8*(N:ℝ)/L) ≤ N := by
    rw [← mul_div_assoc,div_le_iff₀ p]
    have v : 8*(J:ℝ) ≤ L := by exact_mod_cast h
    linarith [mul_le_mul_of_nonneg_left v (Nat.cast_nonneg N)]
  linarith [(abs_le.mp l).2]

end Mid
end Cost
end
end AuxNiceness.C3

/- ActualAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

theorem actual_massAB (hy : 224 ≤ Y) (yr : Y^2 ≤ R) (dp : 0<D)
    (yw : Y*W=R^42) (k : K=W*D*R^39) (big : R^80 ≤ D*R^39)
    {m : ℕ → ℕ} (hm : GoodAB Y W (R^12) m) {d : ℕ} (hd : 0<d) (hu : d<R^4*Y) :
    ∑ i ∈ range K, ∑ y ∈ range Y,
      omegaAB (R^4) Y (cubePhaseAB ((Y*K)^2*R^3)) (heightAB (R^42*D) W m d) i y ≤
      2*Y*(K:ℝ) := by
  have s := scalesAB hy yr dp yw k
  have rp := s.size.block
  have r : 224 ≤ R := hy.trans ((Nat.le_self_pow (by decide : 2 ≠ 0) Y).trans yr)
  let T := D*R^39
  have kt : K=W*T := by unfold T;rw [k,mul_assoc]
  have l : 12 ≤ R^5 := (by omega : 12 ≤ R).trans (Nat.le_self_pow (by decide) _)
  have n : (R^5)^16 ≤ T := by rw [← pow_mul];exact big
  have g : 8*R^4 ≤ R^5 := by rw [pow_succ' R 4];gcongr;omega
  have eq : (Y*K)^2*R^3=(Y*W)^2*(R^42*D)*T := by
    rw [s.split,yw];unfold T;ring
  let w := omegaAB (R^4) Y (cubePhaseAB ((Y*K)^2*R^3)) (heightAB (R^42*D) W m d)
  have a (i y : ℕ) (hi : i ∈ range W) :
      ∑ z ∈ range T, w (W*z+i) y ≤ 2*T := by
    obtain ⟨cp,cu⟩ := shift_sizeAB hy yr hm hd hu i
    have u : 36*R^4*(m i*d)*(R^5)^10 ≤ T := by
      calc
        _ ≤ R*R^4*R^17*(R^5)^10 := by gcongr;omega
        _ = R^72 := by ring
        _ ≤ R^80 := Nat.pow_le_pow_right rp (by decide)
        _ ≤ T := big
    have v (z : ℕ) : w (W*z+i) y =
        fejAB (R^4) (deltaAB ((Y*K)^2*R^3) ((R^42*D)*(m i*d)) (Y*W*z+(Y*i+y))) := by
      unfold w omegaAB heightAB
      rw [add_comm (W*z),Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (mem_range.mp hi),
        show Y*(i+W*z)+y=Y*W*z+(Y*i+y) by ring];rfl
    simp_rw [v]
    exact mass_fullAB cp (Nat.mul_pos s.yp s.wp) s.qp s.jp l n g u eq _
  change ∑ i ∈ range K, ∑ y ∈ range Y, w i y ≤ _
  rw [kt,real_blocks,sum_comm]
  have b := sum_le_sum (s:=range W) (fun i hi => sum_le_sum (s:=range Y) (fun y _ => a i y hi))
  apply le_trans _ (b.trans (le_of_eq (by simp only [sum_const,nsmul_eq_mul,card_range,Nat.cast_mul];ring)))
  exact le_of_eq (sum_congr rfl fun _ _ => sum_comm)

end Mid
end Cost
end
end AuxNiceness.C3

/- ConclusionAB -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g : ℕ}
local notation "cj" => starRingEnd ℂ

variable {ι : Type} (I : Finset ι) (Dg : ι → BandAB (Y*K))
variable {V B : ℕ} {e : ℝ}
theorem section11_finalAB (hy : 224 ≤ Y) (yr : Y^2 ≤ R) (dp : 0<D)
    (yw : Y*W=R^42) (k : K=W*D*R^39) (big : R^80 ≤ D*R^39) :
    ∃ m : ℕ → ℕ, GoodAB Y W (R^12) m ∧
    ∀ δ : ℝ, 0 ≤ δ →
      (∀ d, 0<d → d<R^4*Y →
        let h := heightAB (R^42*D) W m d
        let w := omegaAB (R^4) Y (cubePhaseAB ((Y*K)^2*R^3)) h
        ∀ v, 0<v → v<Y → weightedWordsAB I Dg R w h v ≤ δ*(Y*K*R:ℝ)) →
    ∀ Z U F : ℕ → ℂ, (∀ i, ‖Z i‖ ≤ 1) → (∀ i, ‖U i‖ ≤ 1) →
    (∀ i, ‖F i‖ ≤ 1) → ∀ ξ : ℝ,
    ‖inputAB I Dg R (R^42*D) (R^3) Z U F ξ‖ ≤
      2*Y*(jumpsY (Y*K*R) Z).card+(Y*K*R:ℝ)*finalRateAB Y δ := by
  obtain ⟨m,hm,h⟩ := section11AB I Dg hy yr dp yw k
  refine ⟨m,hm,?_⟩
  intro δ de cost
  exact h δ de (fun d hd hu => ⟨actual_massAB hy yr dp yw k big hm hd hu,cost d hd hu⟩)

theorem radix_roomAB (hb : 2≤b) (hg : 123*g ≤ L) :
    (b^g)^80 ≤ b^(L-82*g)*(b^g)^39 := by
  rw [← pow_mul,← pow_mul,← pow_add]
  exact Nat.pow_le_pow_right (by omega) (by omega)

theorem interval_massAB {c A : ℕ} (hc : 0<c) (hp : 0<A) (hq : 0<Q)
    (hj : 0<J) (hl : 12 ≤ L) (hn : L^16 ≤ N)
    (hr : 36*J*c*L^10 ≤ N) (hd : D=A^2*Q*N) (x l r : ℕ) (le : l ≤ r) (re : r ≤ N) :
    |∑ i ∈ Ico l r, fejAB J (deltaAB D (Q*c) (A*i+x)) - ((r-l:ℕ):ℝ)| ≤
      J*(8*(N:ℝ)/L) := by
  have a := sum_range_add (fun i => fejAB J (deltaAB D (Q*c) (A*i+x))) l (r-l)
  rw [Nat.add_sub_of_le le] at a
  rw [sum_Ico_eq_sub _ le,a,add_sub_cancel_left]
  have v (i : ℕ) : A*(l+i)+x=A*i+(A*l+x) := by ring
  simp_rw [v]
  exact quadratic_massAB hc hp hq hj hl hn ((Nat.sub_le r l).trans re) hr hd (A*l+x)

end Mid
end Cost
end
end AuxNiceness.C3









































































