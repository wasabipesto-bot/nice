import AuxCentered

/- GridAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

def piecesAI (d t : ℕ) := range ((d+t-1)/t)
def lenAI (d t j : ℕ) := min t (d-j*t)
theorem pieceAI (ht : 0<t) : j ∈ piecesAI d t ↔ j*t<d := by
  rw [piecesAI,mem_range,← Nat.succ_le_iff,Nat.le_div_iff_mul_le ht, Nat.succ_mul]
  omega

theorem localAI (ht : 0<t) (hi : a<d) :
    a/t ∈ piecesAI d t ∧ a%t < lenAI d t (a/t) := by
  have e := Nat.mod_add_div a t
  rw [mul_comm t] at e
  rw [pieceAI ht,lenAI,lt_min_iff]
  exact ⟨by omega,Nat.mod_lt _ ht,by omega⟩

theorem offsetAI (hi : a<lenAI d t j) :
    j*t+a<d ∧ (j*t+a)/t=j ∧ (j*t+a)%t=a := by
  rw [lenAI,lt_min_iff] at hi
  have ht : 0<t := by omega
  rw [add_comm,Nat.add_mul_div_right _ _ ht,Nat.div_eq_of_lt hi.1,Nat.add_mul_mod_self_right,
    Nat.mod_eq_of_lt hi.1]
  omega

def insideAI (C : Finset ℕ) (d t j : ℕ) :=
  (range (lenAI d t j)).filter fun i => j*t+i ∈ C

theorem coverAI (ht : 0<t) (C : Finset ℕ) (h : C ⊆ range d) :
    ∑ j ∈ piecesAI d t, (insideAI C d t j).card = C.card := by

  rw [card_eq_sum_card_fiberwise (s:=C) (t:=piecesAI d t) (f:=fun i => i/t)
    (fun i hi => (localAI ht (mem_range.mp (h hi))).1)]
  apply sum_congr rfl
  intro j _
  apply card_bij (fun i _ => j*t+i)
  · intro i hi
    obtain ⟨a,b⟩ := mem_filter.mp hi
    exact mem_filter.mpr ⟨b,(offsetAI (mem_range.mp a)).2.1⟩
  · intro i _ i' _ e; exact Nat.add_left_cancel e
  intro i hi
  obtain ⟨a,b⟩ := mem_filter.mp hi
  have e : j*t+i%t=i := by rw [← b,mul_comm,add_comm,Nat.mod_add_div]
  refine ⟨i%t,mem_filter.mpr ⟨mem_range.mpr ?_,e.symm ▸ a⟩,e⟩
  rw [← b];exact (localAI ht (mem_range.mp (h a))).2

theorem splitAI (ht : 0<t) (f : ℕ → ℂ) :
    ∏ j ∈ piecesAI d t, ∏ i ∈ range (lenAI d t j), f (j*t+i) = ∏ i ∈ range d, f i := by
  rw [← prod_fiberwise_of_maps_to (s:=range d) (t:=piecesAI d t) (g:=fun i => i/t)
    (fun i hi => (localAI ht (mem_range.mp hi)).1) f]
  apply prod_congr rfl
  intro j _
  apply prod_bij (fun i _ => j*t+i)
  · intro i hi
    obtain ⟨a,b,_⟩ := offsetAI (mem_range.mp hi)
    exact mem_filter.mpr ⟨mem_range.mpr a,b⟩
  · intro i _ i' _ e; exact Nat.add_left_cancel e
  · intro i hi
    obtain ⟨a,b⟩ := mem_filter.mp hi
    rw [← b]
    exact ⟨i%t,mem_range.mpr (localAI ht (mem_range.mp a)).2,
      by rw [mul_comm,add_comm,Nat.mod_add_div]⟩
  exact fun _ _ => rfl

theorem chooseAI (ht : 0<t) (C : Finset ℕ) (h : C ⊆ range d) (cp : C.Nonempty) :
    ∃ j ∈ piecesAI d t, (insideAI C d t j).Nonempty ∧
      C.card ≤ (piecesAI d t).card*(insideAI C d t j).card := by
  obtain ⟨i,hi⟩ := cp
  obtain ⟨j,hj,e⟩ := exists_max_image (piecesAI d t) (fun j => (insideAI C d t j).card)
    ⟨_,(localAI ht (mem_range.mp (h hi))).1⟩
  have a := sum_le_sum e
  rw [coverAI ht C h,sum_const,smul_eq_mul] at a
  exact ⟨j,hj,card_pos.mp (Nat.pos_of_mul_pos_left ((card_pos.mpr ⟨i,hi⟩).trans_le a)),a⟩

end Mid
end Cost
end
end AuxNiceness.C3

/- BandAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

structure WeightsAI (b : ℕ) where
  f : ℕ → ℕ → ℂ
  cap : ∀ i, ∀ x<b, ‖f i x‖≤1

variable [NeZero b]
def sliceAI (f : WeightsAI b) (a : ℕ) := fun i => f.f (a+i)
def placeAI (a d t j : ℕ) := a+min (j*t) d
def bandAI (hm : M=b^m) (fit : a+d≤2*m) (hr : r=2 ∨ r=3)
    (f : WeightsAI b) (t j : ℕ) : BandAB M where
  start := b^(placeAI a d t j)
  width := b^(lenAI d t j)
  degree := r
  pos := pow_pos (NeZero.pos b) _
  fits := by
    rw [hm,← pow_add,← pow_mul,mul_comm m]
    apply pow_dvd_pow
    unfold placeAI lenAI
    omega
  power := hr
  weight := fun x => wordW b (lenAI d t j) (sliceAI f (placeAI a d t j)) x
  cap := by
    intro x
    unfold wordW
    rw [norm_prod]
    exact Finset.prod_le_one₀ (fun _ _ => norm_nonneg _) (fun i _ => f.cap _ _ (Nat.mod_lt _ (NeZero.pos b)))

def rawAI (b a d r n : ℕ) (f : WeightsAI b) :=
  ∏ i ∈ range d, f.f (a+i) (dig b (n^r) (a+i))

theorem evalAI (f : WeightsAI b) (a d x : ℕ) :
    wordW b d (sliceAI f a) (windowAB (b^a) (b^d) x) =
      ∏ i ∈ range d, f.f (a+i) (dig b x (a+i)) := by
  have z : windowAB (b^a) (b^d) x = ((x/b^a%b^d:ℕ):ℤ) := by
    simp [windowAB,Int.natCast_emod,Int.natCast_ediv]
  rw [z,wordW,Int.cast_natCast,ZMod.val_natCast,Nat.mod_mod]
  apply prod_congr rfl
  intro i hi
  have e := digit_shift (NeZero.pos b) (mem_range.mp hi) (x/b^a%b^d) (x/b^a/b^d)
  rw [Nat.mod_add_div] at e
  rw [← e]
  simp [sliceAI,dig,pow_add,Nat.div_div_eq_div_mul]

theorem bands_eqAI (hm : M=b^m) (fit : a+d≤2*m) (hr : r=2 ∨ r=3)
    (f : WeightsAI b) (ht : 0<t) (n : ℕ) :
    productAB (piecesAI d t) (bandAI hm fit hr f t) n = rawAI b a d r n f := by
  unfold productAB rawAI
  rw [← splitAI ht]
  apply prod_congr rfl
  intro j hj
  have e : placeAI a d t j = a+j*t := by
    rw [placeAI,min_eq_left (pieceAI ht |>.mp hj).le]
  simp only [digitAB,bandAI,e,← Nat.cast_pow,evalAI,add_assoc]

end Mid
end Cost
end
end AuxNiceness.C3

/- LayoutAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

structure LayoutAI (L g t : ℕ) : Prop where
  lg : g=L/10000000
  tg : t=g/1000
  tp : 0<t

abbrev loAI (L g : ℕ) := L-40*g
abbrev cubeAI (L g : ℕ) := L+38*g
def indicesAI (L g t : ℕ) :=
  (piecesAI (41*g) t).disjSum (piecesAI (cubeAI L g) t)

variable (l : LayoutAI L g t)
include l
theorem lengthsAI : loAI L g +41*g ≤ 2*(L-g) ∧
    loAI L g + cubeAI L g ≤ 2*(L-g) ∧ 32075*g ≤ L := by
  obtain ⟨_,_,_⟩ := l
  unfold loAI cubeAI
  omega

theorem countAI : (indicesAI L g t).card ≤ 100000000000 := by
  rw [indicesAI,card_disjSum,piecesAI,piecesAI,card_range,card_range]
  have e : ∀ n, n≤2*L → (n+t-1)/t < 50000000000 := by
    intro n hn
    rw [Nat.div_lt_iff_lt_mul l.tp]
    obtain ⟨_,_,_⟩ := l
    omega
  have h := lengthsAI l
  unfold cubeAI at *
  have := e (41*g) (by omega)
  have := e (L+38*g) (by omega)
  omega

def centralAI (L g : ℕ) (C : Finset ℕ) :=
  ∀ i ∈ C, L≤100*(i-40*g) ∧ 100*(i-40*g)≤99*L

theorem selectAI (C : Finset ℕ) (h : centralAI L g C) (hp : C.Nonempty) :
    ∃ j ∈ piecesAI (cubeAI L g) t,
      let q := j*t+lenAI (cubeAI L g) t j-39*g
      1000*g ≤ q ∧ q+1000*g ≤ L ∧
      C.card ≤ 100000000000*(insideAI C (cubeAI L g) t j).card := by
  have z := countAI l
  rw [indicesAI,card_disjSum] at z
  have y := lengthsAI l
  obtain ⟨lg,tg,tp⟩ := l
  have sub : C ⊆ range (cubeAI L g) := by
    intro i hi
    have := h i hi
    rw [mem_range];unfold cubeAI;omega
  obtain ⟨j,hj,⟨i,hi⟩,e⟩ := chooseAI tp C sub hp
  obtain ⟨a,b⟩ := mem_filter.mp hi
  have := h _ b
  rw [mem_range,lenAI] at a
  refine ⟨j,hj,?_,?_,e.trans (Nat.mul_le_mul_right _ (by omega))⟩ <;> unfold lenAI <;> omega
omit l

end Mid
end Cost
end
end AuxNiceness.C3

/- PairsAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

variable [NeZero b] {q : ℕ}
variable (l : LayoutAI L g t) (hm : M=b^(L-g)) (f h : WeightsAI b)

def pairAI : ℕ ⊕ ℕ → BandAB M :=
  Sum.elim (bandAI hm (lengthsAI l).1 (Or.inl rfl) f t)
    (bandAI hm (lengthsAI l).2.1 (Or.inr rfl) h t)

theorem pair_eqAI (n : ℕ) :
    productAB (indicesAI L g t) (pairAI l hm f h) n =
    rawAI b (loAI L g) (41*g) 2 n f * rawAI b (loAI L g) (cubeAI L g) 3 n h := by
  rw [productAB,indicesAI, prod_disjSum]
  exact congrArg₂ (· * ·) (bands_eqAI hm (lengthsAI l).1 (Or.inl rfl) f l.tp n)
    (bands_eqAI hm (lengthsAI l).2.1 (Or.inr rfl) h l.tp n)

include l in
theorem othersAI (j : ℕ) : 0 < ((indicesAI L g t).erase (.inr j)).card ∧
    4*((indicesAI L g t).erase (.inr j)).card+2 ∈ Icc 2 10000000000000 := by
  have a : ((indicesAI L g t).erase (.inr j)).card ≤ (indicesAI L g t).card := card_erase_le
  have b := countAI l
  constructor
  · apply card_pos.mpr
    refine ⟨Sum.inl 0,mem_erase.mpr ⟨by simp,?_⟩⟩
    rw [indicesAI,inl_mem_disjSum,pieceAI l.tp]
    obtain ⟨_,_,_⟩ := l;omega
  rw [mem_Icc];omega

theorem targetAI (hj : j ∈ piecesAI (cubeAI L g) t)
    (eq : q=j*t+lenAI (cubeAI L g) t j-39*g) (low : 1000*g ≤ q)
    (uq : U*b^q=M) :
    TargetAH M (b^q) (b^lenAI (cubeAI L g) t j) U
      (wordW b _ (sliceAI h (loAI L g+j*t))) (pairAI l hm f h (.inr j)) := by
  have e : placeAI (loAI L g) (cubeAI L g) t j = loAI L g+j*t := by
    rw [placeAI,min_eq_left ((pieceAI l.tp).mp hj).le]
  refine ⟨rfl,rfl,uq,?_,?_⟩
  · change b^placeAI _ _ _ _ * _ = _
    rw [e,hm,← pow_add,← pow_add]
    congr 1
    have := (lengthsAI l).2.2
    obtain ⟨_,_,_⟩ := l
    unfold loAI;omega
  intro x
  simp only [pairAI,Sum.elim_inr,bandAI,e]
  rw [Int.emod_def,Int.cast_sub,Int.cast_mul,Int.cast_natCast,ZMod.natCast_self,zero_mul,sub_zero]

theorem widthAI (sp : 256 ≤ S) (tu : T≤S) (tp : 0<T) (k : K≤S) :
    (K:ℝ)≤8*S^3*(1/(32*T)) := by
  rw [← mul_div_assoc]
  apply (le_div_iff₀ (by positivity : (0:ℝ)<32*T)).mpr
  have a : (T:ℝ)≤S := by exact_mod_cast tu
  have c : (K:ℝ)≤S := by exact_mod_cast k
  have u : (4:ℝ)≤S := by exact_mod_cast (show 4≤S by omega)
  linarith [mul_le_mul c a (by positivity) (by positivity),
    mul_le_mul_of_nonneg_right u (sq_nonneg (S:ℝ))]

end Mid
end Cost
end
end AuxNiceness.C3

/- ShapeAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

variable [NeZero b] {q : ℕ}
variable (l : LayoutAI L g t) (hm : M=b^(L-g)) (f h : WeightsAI b)

theorem neighborsAI (eq : q=j*t+lenAI (cubeAI L g) t j-39*g) (low : 1000*g ≤ q)
    (uq : U*b^q=M) (sp : 256≤b^t) (tu : T≤b^t) (tp : 0<T) :
    ∀ i ∈ (indicesAI L g t).erase (.inr j),
      shapeAH (b^g) (b^(L-43*g)) U (b^lenAI (cubeAI L g) t j)
        (b^t) (1/(32*T)) (pairAI l hm f h i) := by
  have bp := NeZero.pos b
  have lg := (lengthsAI l).2.2
  have gp : 0<g := by have := l.tp;have := l.tg;omega
  have w : ∀ d k, ((b^lenAI d t k:ℕ):ℝ)≤8*(↑(b^t:ℕ):ℝ)^3*(1/(32*T)) :=
    fun d k => widthAI sp tu tp (Nat.pow_le_pow_right bp (min_le_left _ _))
  have z : ∀ d k, b^(L-43*g)≤b^placeAI (loAI L g) d t k := by
    intro d k
    apply Nat.pow_le_pow_right bp
    unfold placeAI loAI;omega
  intro i hi
  obtain ⟨ne,hi⟩ := mem_erase.mp hi
  cases i with
  | inl k =>
    refine ⟨w (41*g) k,Or.inl rfl,z (41*g) k,Or.inl ⟨rfl,?_⟩⟩
    change b^placeAI _ _ _ _ ≤ _
    rw [← pow_mul,← pow_add]
    apply Nat.pow_le_pow_right bp
    unfold placeAI loAI;omega
  | inr k =>
    rw [indicesAI,inr_mem_disjSum,pieceAI l.tp] at hi
    refine ⟨w (cubeAI L g) k,?_,z (cubeAI L g) k,Or.inr ⟨rfl,?_⟩⟩
    · apply disjoint_radixAH bp hm uq _ (l:=placeAI (loAI L g) (cubeAI L g) t k)
        (t:=lenAI (cubeAI L g) t k) rfl rfl
      right
      have e : k≠j := fun h => ne (congrArg Sum.inr h)
      unfold placeAI lenAI loAI
      unfold lenAI at eq
      rcases lt_or_gt_of_ne e with a|a
      · have u := Nat.mul_le_mul_right t (Nat.succ_le_of_lt a)
        rw [Nat.succ_mul] at u;omega
      have u := Nat.mul_le_mul_right t (Nat.succ_le_of_lt a)
      rw [Nat.succ_mul] at u;omega
    change b^placeAI _ _ _ _ ≤ _
    rw [← pow_mul,← pow_add,← pow_mul]
    apply Nat.pow_le_pow_right bp
    unfold placeAI loAI cubeAI;omega

end Mid
end Cost
end
end AuxNiceness.C3

/- ScaleAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

variable [NeZero b] {q : ℕ}
variable (l : LayoutAI L g t) (hm : M=b^(L-g)) (f h : WeightsAI b)

abbrev gridAI (b L g : ℕ) := b^(g/2)*b^(L-g-g/2)
include l

theorem grid_eqAI (b : ℕ) : gridAI b L g=b^(L-g) := by
  have := (lengthsAI l).2.2
  rw [gridAI,← pow_add];congr 1;omega

theorem baseAI (big : 256≤b) (dy : ∃ e, b=2^e) (low : 1000*g≤q) (up : q+1000*g≤L) :
    BaseAG (b^g) (b^(L-43*g)) (b^q) (b^(L-g-q)) := by
  have gp : 0<g := by have := l.tp;have := l.tg;omega
  have := (lengthsAI l).2.2
  have bp := NeZero.pos b
  refine ⟨le_trans (by omega : 36≤b) (Nat.le_self_pow gp.ne' _),?_,?_,?_,
    pow_pos bp _,pow_pos bp _⟩
  · obtain ⟨e,rfl⟩ := dy;exact ⟨e*g,(pow_mul _ _ _).symm⟩
  · rw [← pow_mul];apply pow_dvd_pow;omega
  rw [← pow_mul,← pow_add,← pow_add];congr 1;omega

theorem scalesAI (big : 256≤b) (up : q+1000*g≤L) (kt : k≤t) :
    224≤b^(g/2) ∧ (b^(g/2))^2≤b^g ∧
    b^(g/2)*b^(42*g-g/2)=(b^g)^42 ∧
    b^(L-g-g/2)=b^(42*g-g/2)*b^(L-82*g)*(b^g)^39 ∧
    b^(L-43*g)=b^(L-82*g)*(b^g)^39 ∧
    (b^g)^32032≤b^(L-43*g) ∧
    gridAI b L g=b^k*b^(L-g-k) ∧
    gridAI b L g=(b^g)^78*b^q*b^(L-g-78*g-q) ∧
    256≤b^t ∧ (b^t)^100≤b^g ∧
    b^(L-g-q)*b^q=gridAI b L g := by
  have bp := NeZero.pos b
  rw [grid_eqAI l]
  have := (lengthsAI l).2.2
  obtain ⟨lg,tg,tp⟩ := l
  simp only [← pow_mul,← pow_add]
  refine ⟨le_trans (by omega : 224≤b) (Nat.le_self_pow (by omega) _),Nat.pow_le_pow_right bp ?_,
    ?_,?_,?_,Nat.pow_le_pow_right bp ?_,?_,?_,big.trans (Nat.le_self_pow tp.ne' _),
    Nat.pow_le_pow_right bp ?_,?_⟩ <;> first | omega | congr 1;omega

omit l

end Mid
end Cost
end
end AuxNiceness.C3

/- FixedAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

variable [NeZero b] {q : ℕ}
variable (l : LayoutAI L g t) (hm : M=b^(L-g)) (f h : WeightsAI b)

def rawSumAI (L g : ℕ) (f h : WeightsAI b) (Z U₀ F : ℕ → ℂ) (ξ : ℝ) :=
  ∑ n ∈ range (b^L), U₀ (n%b^(loAI L g))*(Z n*turnZ (ξ*n)*
    (rawAI b (loAI L g) (41*g) 2 n f * rawAI b (loAI L g) (cubeAI L g) 3 n h))*
      F (n^3/(b^(L-g))^2%(b^g)^3)

theorem raw_eqAI (Z U₀ F : ℕ → ℂ) (ξ : ℝ) :
    inputAB (Y:=b^(g/2)) (K:=b^(L-g-g/2)) (indicesAI L g t) (pairAI l (grid_eqAI l b) f h)
      (b^g) ((b^g)^42*b^(L-82*g)) ((b^g)^3) Z U₀ F ξ = rawSumAI L g f h Z U₀ F ξ := by
  have := (lengthsAI l).2.2
  have a : gridAI b L g*b^g=b^L := by rw [grid_eqAI l,← pow_add];congr 1;omega
  have e : (b^g)^42*b^(L-82*g)=b^(loAI L g) := by
    rw [← pow_mul,← pow_add];unfold loAI;congr 1;omega
  unfold inputAB rawSumAI
  rw [a,e]
  apply sum_congr rfl
  intro n _
  have p := grid_eqAI l b; unfold gridAI at p; rw [pair_eqAI,p]

variable {s₀ : ℕ} {C : Finset ℕ}
def designatedAI (L g s₀ r : ℕ) (h : WeightsAI b) (C : Finset ℕ) :=
  ∀ i ∈ C, ∃ D, familyZ b s₀ r D ∧ h.f (loAI L g+i) = centeredDigitW b D

include l in
theorem fixedAI (big : 256≤b) (dy : ∃ e, b=2^e) (hb : b≤2^s₀)
    (hc : centralAI L g C) (cp : C.Nonempty) (ch : designatedAI L g s₀ 10000000000000 h C)
    (tp : 0<T) (tu : T≤b^t)
    (th : ∀ i : ℕ, i≤10000000000000 → T^(40*i) ≤ b^(C.card/100000000000))
    (contr : ∀ i≤10000000000000, (contractionAH s₀ i)^40 * (2:ℝ)^s₀ ≤ 1)
    {ε : ℝ} (ep : 0≤ε) (eu : ε≤1) (y : 1/((b^(g/2):ℕ):ℝ)≤ε^4)
    (cost : ∀ s : ℕ, s≤10000000000000 → constantAH s/3 ≤ ε^(4*2^s)*T)
    (Z U₀ F : ℕ → ℂ) (hZ : ∀ i, ‖Z i‖≤1) (hU : ∀ i, ‖U₀ i‖≤1) (hF : ∀ i, ‖F i‖≤1) (ξ : ℝ) :
    ‖rawSumAI L g f h Z U₀ F ξ‖ ≤
      2*((b^(g/2):ℕ):ℝ)*(jumpsY (b^L) Z).card+((b^L:ℕ):ℝ)*(39000*ε) := by
  obtain ⟨j,hj,low,up,dense⟩ := selectAI l C hc cp
  let m := lenAI (cubeAI L g) t j
  let q := j*t+m-39*g
  have kt : m≤t := min_le_left _ _
  have bp := NeZero.pos b
  obtain ⟨yp,yr,yb,nw,wv,room,hd,hz,sp,sr,uq⟩ := scalesAI l big up kt
  have hm := grid_eqAI l b
  have dw : ∃ e, b^(L-43*g)=2^e := by
    obtain ⟨e,rfl⟩ := dy;exact ⟨e*(L-43*g),(pow_mul _ _ _).symm⟩
  have hi : insideAI C (cubeAI L g) t j ⊆ range m := filter_subset _ _
  have he : ∀ i ∈ insideAI C (cubeAI L g) t j, ∃ D, familyZ b s₀ 10000000000000 D ∧
      sliceAI h (loAI L g+j*t) i = centeredDigitW b D := by
    intro i hi
    simpa only [sliceAI,add_assoc] using ch _ (mem_filter.mp hi).2
  obtain ⟨ne,hr⟩ := othersAI l j
  have a := (mem_Icc.mp hr).2
  have ht := (th _ a).trans (Nat.pow_le_pow_right bp (by omega : C.card/100000000000 ≤ (insideAI C (cubeAI L g) t j).card))
  have mem : Sum.inr j ∈ indicesAI L g t := inr_mem_disjSum.mpr hj
  have z := dense_productAH yp yr (pow_pos bp _) yb nw wv room dw
    (baseAI l big dy low up) hd hz sp sr tp tu (Nat.pow_le_pow_right bp kt)
    (pairAI l hm f h) mem ne hb hr _ (fun _ _ _ e => h.cap _ _ e)
    hi he (targetAI l hm f h hj rfl low uq) (neighborsAI l hm f h rfl low uq sp tu tp)
    Z U₀ F hZ hU hF ξ ε ep eu y (contr _ a) ht (cost _ (by omega))
  have gL := (lengthsAI l).2.2
  have e : gridAI b L g*b^g=b^L := by rw [hm,← pow_add];congr 1;omega
  unfold gridAI at e
  rw [raw_eqAI l f h,← Nat.cast_mul,← Nat.cast_mul,e] at z
  exact z

end Mid
end Cost
end
end AuxNiceness.C3

/- BudgetAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

def lossAI (r : ℕ) := 4*2^r+1
def divisorAI (r c : ℕ) := lossAI r * ((40*r+1)*100000000000*(c+1))

theorem allowanceAI (r c : ℕ) :
    0<divisorAI r c ∧ ∀ L n : ℕ, divisorAI r c ≤ L → L ≤ c*n →
    let a := L/divisorAI r c
    let u := a*lossAI r
    0<a ∧ u≤L/10000000/1000 ∧ 4*a≤L/10000000/2 ∧
    ∀ i≤r, u*(40*i) ≤ n/100000000000 := by
  have p : 0<lossAI r := by unfold lossAI;omega
  have z : 0<divisorAI r c := by unfold divisorAI;positivity
  refine ⟨z,?_⟩
  intro L n dl cn a u
  have ap : 0<a := Nat.div_pos dl z
  have h : u*(40*r+1)*100000000000*(c+1)≤L := by
    have e := Nat.div_mul_le_self L (divisorAI r c)
    simpa only [u,a,divisorAI,mul_assoc] using e
  have x : u*(40*r+1)*100000000000 ≤ L := by
    rw [Nat.mul_succ] at h;omega
  have y : u*(40*r+1)*100000000000 ≤ n := by
    apply Nat.le_of_mul_le_mul_right _ (Nat.succ_pos c)
    exact h.trans (cn.trans (by rw [mul_comm c,Nat.mul_succ];omega))
  have w : a ≤ u := by exact Nat.le_mul_of_pos_right a p
  have xx : u≤u*(40*r+1) := Nat.le_mul_of_pos_right _ (by omega)
  refine ⟨ap,by omega,by omega,?_⟩
  intro i hi
  rw [Nat.le_div_iff_mul_le (by decide : 0<100000000000)]
  exact le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left u
    ((Nat.mul_le_mul_left 40 hi).trans (Nat.le_succ _)))) y

theorem budgetAI (r : ℕ) :
    ∃ N : ℕ, ∀ b≥N, ∀ a : ℕ, 0<a → ∀ s≤r,
      constantAH s/3 ≤ (1/(b:ℝ)^a)^(4*2^s)*((b^(a*lossAI r):ℕ):ℝ) := by
  obtain ⟨i,_,hi⟩ := exists_max_image (range (r+1)) (fun i => constantAH i/3)
    ⟨0,mem_range.mpr (by omega)⟩
  obtain ⟨n,hn⟩ := exists_nat_gt (constantAH i/3)
  refine ⟨n+1,?_⟩
  intro b hb a ha s hs
  have bp : 0<b := by omega
  have e : constantAH s/3 ≤ (b:ℝ) :=
    (hi s (mem_range.mpr (by omega))).trans (hn.le.trans (by exact_mod_cast (by omega : n≤b)))
  rw [one_div,inv_pow,inv_mul_eq_div]
  apply (le_div_iff₀ (by positivity : (0:ℝ)<((b:ℝ)^a)^(4*2^s))).mpr
  refine (mul_le_mul_of_nonneg_right e (by positivity)).trans ?_
  rw [Nat.cast_pow,← pow_mul,← pow_succ']
  apply pow_le_pow_right₀ (by exact_mod_cast bp : (1:ℝ)≤b)
  unfold lossAI
  rw [Nat.mul_succ]
  exact Nat.add_le_add (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide : 0<2) hs))) ha

end Mid
end Cost
end
end AuxNiceness.C3

/- UniformAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

theorem ratesAI (r c : ℕ) :
    ∃ D N : ℕ, 0<D ∧ ∀ b≥N, ∀ L n : ℕ, D≤L → L≤c*n →
    let g := L/10000000
    let t := g/1000
    let ε := 1/(b:ℝ)^(L/D)
    LayoutAI L g t ∧ 0≤ε ∧ ε≤1 ∧ 1/((b^(g/2):ℕ):ℝ)≤ε^4 ∧
    ∃ T : ℕ, 0<T ∧ T≤b^t ∧
    (∀ i≤r, T^(40*i) ≤ b^(n/100000000000)) ∧
    (∀ s≤r, constantAH s/3 ≤ ε^(4*2^s)*T) := by
  obtain ⟨z,h⟩ := allowanceAI r c
  obtain ⟨N,e⟩ := budgetAI r
  refine ⟨divisorAI r c,N+1,z,?_⟩
  intro b hb L n dl cn g t ε
  have bp : 0<b := by omega
  obtain ⟨ap,u,y,v⟩ := h L n dl cn
  have p : 0<lossAI r := by unfold lossAI;omega
  have o : (1:ℝ)≤b := by exact_mod_cast bp
  refine ⟨⟨rfl,rfl,(Nat.mul_pos ap p).trans_le u⟩,by unfold ε;positivity,
    (div_le_iff₀ (by positivity : (0:ℝ)<(b:ℝ)^(L/divisorAI r c))).mpr (by rw [one_mul];exact one_le_pow₀ o),?_,
    b^(L/divisorAI r c*lossAI r),pow_pos bp _,Nat.pow_le_pow_right bp u,?_,e b (by omega) _ ap⟩
  · unfold ε
    rw [one_div,one_div,inv_pow,← pow_mul,Nat.cast_pow]
    apply (inv_le_inv₀ (by positivity) (by positivity)).mpr
    apply pow_le_pow_right₀ o;rw [mul_comm];exact y
  intro i hi
  rw [← pow_mul];exact Nat.pow_le_pow_right bp (v _ hi)

variable [NeZero b]
def coreAI (L : ℕ) (C : Finset ℕ) :=
  ∀ i ∈ C, L≤100*i ∧ 100*i≤99*L

def movedAI (g : ℕ) (C : Finset ℕ) := C.map ⟨fun i => 40*g+i,fun _ _ e => Nat.add_left_cancel e⟩

theorem moved_okAI {C : Finset ℕ} {s : ℕ} (gl : 40*g≤L) (h : WeightsAI b)
    (hc : coreAI L C) (ch : ∀ i ∈ C, ∃ D, familyZ b s r D ∧ h.f (L+i)=centeredDigitW b D) :
    centralAI L g (movedAI g C) ∧ designatedAI L g s r h (movedAI g C) := by
  constructor <;> intro x hx <;> obtain ⟨i,hi,rfl⟩ := mem_map.mp hx
  · change L≤100*(40*g+i-40*g) ∧ 100*(40*g+i-40*g)≤99*L
    simpa using hc i hi
  change ∃ D, familyZ b s r D ∧ h.f (L-40*g+(40*g+i))=centeredDigitW b D
  rw [show L-40*g+(40*g+i)=L+i by omega]
  exact ch i hi

end Mid
end Cost
end
end AuxNiceness.C3

/- ApplyAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

theorem uniformAI (c : ℕ) :
    ∃ D N : ℕ, 0<D ∧
    ∀ (b s L : ℕ) [NeZero b], N≤b → D≤L → b=2^s →
    ∀ (f h : WeightsAI b) (C : Finset ℕ), L ≤ c*C.card → coreAI L C →
    (∀ i ∈ C, ∃ E, familyZ b s 10000000000000 E ∧ h.f (L+i)=centeredDigitW b E) →
    ∀ Z U₀ F : ℕ → ℂ, (∀ i, ‖Z i‖≤1) → (∀ i, ‖U₀ i‖≤1) → (∀ i, ‖F i‖≤1) →
    ∀ ξ : ℝ, let g := L/10000000
    ‖rawSumAI L g f h Z U₀ F ξ‖ ≤
      2*((b^(g/2):ℕ):ℝ)*(jumpsY (b^L) Z).card+((b^L:ℕ):ℝ)*(39000*(1/(b:ℝ)^(L/D))) := by
  obtain ⟨D,N,dp,h⟩ := ratesAI 10000000000000 c
  obtain ⟨n,cn⟩ := contraction_boundAH 10000000000000
  refine ⟨D,N+256+2^n,dp,?_⟩
  intro b s L _ nb dl bs f w C den core ch Z U₀ F hZ hU hF ξ g
  have ns : n≤s := (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp (by rw [← bs];omega)
  obtain ⟨l,ep,eu,y,T,tp,tu,th,cost⟩ := h b (((Nat.le_add_right N 256).trans (Nat.le_add_right _ _)).trans nb) L C.card dl den
  have cp : (movedAI g C).Nonempty := by
    apply card_pos.mp
    rw [movedAI,card_map]
    exact Nat.pos_of_mul_pos_left ((dp.trans_le dl).trans_le den)
  obtain ⟨hc,he⟩ := moved_okAI (g:=g) (by unfold g;omega) w core ch
  exact fixedAI l f w (((Nat.le_add_left 256 N).trans (Nat.le_add_right _ _)).trans nb) ⟨s,bs⟩ bs.le hc cp he tp tu
    (by simpa only [movedAI,card_map] using th) (cn s ns) ep eu y cost Z U₀ F hZ hU hF ξ

end Mid
end Cost
end
end AuxNiceness.C3

/- JumpAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

theorem absorbAI {p : ℕ} (hb : 39002≤b) (hj : j≤b^(L-g+p))
    (gl : g≤L) (u : g/2+p+k+1≤g) (w : k+1≤a) :
    2*((b^(g/2):ℕ):ℝ)*j+((b^L:ℕ):ℝ)*(39000*(1/(b:ℝ)^a)) ≤
      (b:ℝ)^L/(b:ℝ)^k := by
  have bp : 0<b := by omega
  have br : (1:ℝ)≤b := by exact_mod_cast bp
  have t : ((b:ℝ)^(g/2)*j)*(b:ℝ)^(k+1)≤(b:ℝ)^L := by
    have e : (j:ℝ)≤(b:ℝ)^(L-g+p) := by exact_mod_cast hj
    refine (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left e
      (by positivity : (0:ℝ)≤(b:ℝ)^(g/2))) (by positivity : (0:ℝ)≤(b:ℝ)^(k+1))).trans ?_
    rw [← pow_add,← pow_add];apply pow_le_pow_right₀ br;omega
  have e : (1/(b:ℝ)^a)*(b:ℝ)^(k+1)≤1 := by
    rw [div_mul_eq_mul_div,one_mul]
    exact (div_le_one (by positivity)).mpr (pow_le_pow_right₀ br w)
  push_cast
  apply (le_div_iff₀ (by positivity : (0:ℝ)<(b:ℝ)^k)).mpr
  apply le_of_mul_le_mul_right _ (by positivity : (0:ℝ)<b)
  rw [pow_succ] at t e
  linarith [mul_le_mul_of_nonneg_left e (by positivity : (0:ℝ)≤(b:ℝ)^L),
    mul_le_mul_of_nonneg_left (by exact_mod_cast hb : (39002:ℝ)≤b)
      (by positivity : (0:ℝ)≤(b:ℝ)^L)]

theorem dense_uniformAI (c p : ℕ) :
    ∃ D N : ℕ, 0<D ∧
    ∀ (b s L : ℕ) [NeZero b], N≤b → D≤L → b=2^s →
    ∀ (f h : WeightsAI b) (C : Finset ℕ), L ≤ c*C.card → coreAI L C →
    (∀ i ∈ C, ∃ E, familyZ b s 10000000000000 E ∧ h.f (L+i)=centeredDigitW b E) →
    ∀ Z U₀ F : ℕ → ℂ, (∀ i, ‖Z i‖≤1) → (∀ i, ‖U₀ i‖≤1) → (∀ i, ‖F i‖≤1) →
    ∀ ξ : ℝ, let g := L/10000000
    (jumpsY (b^L) Z).card ≤ b^(L-g+p) →
    ‖rawSumAI L g f h Z U₀ F ξ‖ ≤ (b:ℝ)^L/(b:ℝ)^(L/D) := by
  obtain ⟨d,N,dp,h⟩ := uniformAI c
  let D := 2*d+100000000*(p+1)
  have dD : 2*d≤D := Nat.le_add_right _ _
  have pd : 100000000*(p+1)≤D := Nat.le_add_left _ _
  have dd : 100000000≤D := by omega
  refine ⟨D,N+39002,by omega,?_⟩
  intro b s L _ nb dl bs f w C den core ch Z U₀ F hZ hU hF ξ g hj
  refine (h b s L (by omega) (by omega) bs f w C den core ch Z U₀ F hZ hU hF ξ).trans
    (absorbAI (b:=b) (g:=g) (L:=L) (p:=p) ((Nat.le_add_left _ _).trans nb) hj (Nat.div_le_self _ _) ?_ ?_)
  · have e := (Nat.mul_le_mul_left (L/D) dd).trans (Nat.div_mul_le_self L D)
    change L/10000000/2+p+L/D+1≤L/10000000;omega
  have ap := Nat.div_pos dl (by omega : 0<D)
  rw [Nat.le_div_iff_mul_le dp]
  have e := (Nat.mul_le_mul_left (L/D) dD).trans (Nat.div_mul_le_self L D)
  rw [← mul_assoc] at e
  exact (Nat.mul_le_mul_right d (by omega : L/D+1≤L/D*2)).trans e

end Mid
end Cost
end
end AuxNiceness.C3

/- CutsAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

theorem jumpsAI {Z : ℕ → ℂ} (hb : 18≤b) (hg : g≤rootLen b)
    (same : ∀ n m, n≤m → cuts b g n=cuts b g m → Z n=Z m) :
    (jumpsY (b^rootLen b) Z).card ≤ b^(rootLen b-g+2) := by
  let L := rootLen b
  let P := b^(L-g)
  have bp : 1<b := by omega
  have p : 0<P := pow_pos (by omega) _
  have top : b^L ≤ P*(b^g+1) := by
    rw [Nat.mul_succ]
    have e : P*b^g=b^L := by unfold P;rw [← pow_add,Nat.sub_add_cancel hg]
    omega
  have a : ∀ i ∈ jumpsY (b^L) Z, cuts b g i < cuts b g (i+1) := by
    intro i hi
    exact lt_of_le_of_ne (cuts_mono bp _ (by omega)) (fun e => (mem_filter.mp hi).2 (same _ _ (by omega) e).symm)
  have v : ∀ i ∈ jumpsY (b^L) Z, ∀ j, i<j → cuts b g i < cuts b g j :=
    fun i hi j ij => (a i hi).trans_le (cuts_mono bp _ ij)
  have count : (jumpsY (b^L) Z).card ≤ (range (cuts b g (b^L))).card := by
    apply card_le_card_of_injOn (cuts b g)
    · intro i hi
      exact mem_range.mpr (v i hi _ (mem_range.mp (mem_filter.mp hi).1))
    intro i hi j hj e
    rcases lt_trichotomy i j with h|h|h
    · exact False.elim ((v i hi _ h).ne e)
    · exact h
    exact False.elim ((v j hj _ h).ne e.symm)
  rw [card_range] at count
  refine (count.trans ((cuts_mono bp _ top).trans (cuts_limit hb hg))).trans ?_
  rw [pow_add]
  change 5*(L+1)+12*P ≤ P*b^2
  have l : L≤b := by unfold L rootLen;omega
  have u : 5*(L+1)+12 ≤ b^2 := by nlinarith
  have w := Nat.mul_le_mul_left P u
  nlinarith [Nat.le_mul_of_pos_left (5*(L+1)) p]

theorem componentsAI (hb : 1<b) (h : a≤d) (he : cuts b g a=cuts b g d) :
    len b (a^2)=len b (d^2) ∧ len b (a^3)=len b (d^3) ∧
    a^2/b^(rootLen b+g)=d^2/b^(rootLen b+g) ∧
    a^3/b^(2*rootLen b+g)=d^3/b^(2*rootLen b+g) := by
  have h₁ := Nat.pow_le_pow_left h 2
  have h₂ := Nat.pow_le_pow_left h 3
  have := len_le hb h₁
  have := len_le hb h₂
  have := Nat.div_le_div_right (c:=b^(rootLen b+g)) h₁
  have := Nat.div_le_div_right (c:=b^(2*rootLen b+g)) h₂
  unfold cuts at he
  omega

end Mid
end Cost
end
end AuxNiceness.C3

/- DigitsAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

variable [NeZero b] {q : ℕ}
variable (l : LayoutAI L g t) (hm : M=b^(L-g)) (f h : WeightsAI b)

def partAI (f : WeightsAI b) (a d x : ℕ) :=
  ∏ i ∈ range d, f.f (a+i) (dig b x i)

theorem part_capAI (a d x : ℕ) : ‖partAI f a d x‖≤1 := by
  rw [partAI,norm_prod]
  exact prod_le_one₀ (fun _ _ => norm_nonneg _) (fun i _ => f.cap _ _ (Nat.mod_lt _ (NeZero.pos b)))

theorem part_modAI (a d x : ℕ) : partAI f a d (x%b^d)=partAI f a d x := by
  apply prod_congr rfl
  intro i hi
  have e := digit_shift (NeZero.pos b) (mem_range.mp hi) (x%b^d) (x/b^d)
  rw [Nat.mod_add_div] at e
  rw [e]

theorem part_lowAI (a n r : ℕ) : partAI f 0 a ((n%b^a)^r)=partAI f 0 a (n^r) := by
  rw [← part_modAI f 0 a ((n%b^a)^r),← Nat.pow_mod,part_modAI]

omit [NeZero b] in
theorem part_rawAI (a d n r : ℕ) : partAI f a d (n^r/b^a)=rawAI b a d r n f := by
  simp only [partAI,rawAI,dig,Nat.div_div_eq_div_mul,pow_add]

omit [NeZero b] in
theorem part_joinAI (a d k n r : ℕ) :
    rawAI b a (d+k) r n f = rawAI b a d r n f * rawAI b (a+d) k r n f := by
  simp only [rawAI,prod_range_add,add_assoc]

def topAI (f h : WeightsAI b) (g : ℕ) (G : ℕ → ℕ → ℂ) (n : ℕ) :=
  let L := rootLen b
  let x := len b (n^2)
  let y := len b (n^3)
  if x+y=b then G x y * partAI f (L+g) (x-(L+g)) (n^2/b^(L+g)) *
    partAI h (2*L+g) (y-(2*L+g)) (n^3/b^(2*L+g)) else 0

def lowAI (f h : WeightsAI b) (a n : ℕ) := partAI f 0 a (n^2)*partAI h 0 a (n^3)

def bridgeAI (h : WeightsAI b) (L g n : ℕ) := partAI h (2*(L-g)) (3*g) n

omit [NeZero b] in
theorem top_jumpsAI (hb : 18≤b) (hg : g≤rootLen b) (G : ℕ → ℕ → ℂ) :
    (jumpsY (b^rootLen b) (topAI f h g G)).card ≤ b^(rootLen b-g+2) := by
  apply jumpsAI hb hg
  intro n m hn e
  obtain ⟨a,b,c,d⟩ := componentsAI (by omega) hn e
  simp only [topAI,a,b,c,d]

omit [NeZero b] in
theorem roomAI (hb : 18≤b) (gl : 40*g≤rootLen b) (hn : a<b^rootLen b)
    (e : len b (a^2)+len b (a^3)=b) :
    rootLen b+g ≤ len b (a^2) ∧ 2*rootLen b+g ≤ len b (a^3) := by
  have u (i : ℕ) (hi : 0 < i) : len b (a^i) ≤ rootLen b*i := by
    apply digits_short (by omega)
    rw [pow_mul];exact Nat.pow_lt_pow_left hn hi.ne'
  have := u 2 (by decide)
  have := u 3 (by decide)
  unfold rootLen at *
  omega

end Mid
end Cost
end
end AuxNiceness.C3

/- CanonicalAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

variable [NeZero b] {q : ℕ}
variable (l : LayoutAI L g t) (hm : M=b^(L-g)) (f h : WeightsAI b)

def canonicalAI (f h : WeightsAI b) (G : ℕ → ℕ → ℂ) (ξ : ℝ) :=
  ∑ n ∈ range (b^rootLen b),
    if len b (n^2)+len b (n^3)=b then
      G (len b (n^2)) (len b (n^3)) * turnZ (ξ*n) *
      rawAI b 0 (len b (n^2)) 2 n f * rawAI b 0 (len b (n^3)) 3 n h else 0

omit [NeZero b] in
theorem part_endAI (n r : ℕ) (e : a+d=k) (hk : k≤m) :
    rawAI b 0 m r n f =
    rawAI b 0 a r n f * rawAI b a d r n f * rawAI b k (m-k) r n f := by
  have h := part_joinAI f 0 k (m-k) n r
  rw [Nat.add_sub_of_le hk,zero_add] at h
  rw [h,← e,part_joinAI f 0 a d,zero_add]

theorem canonical_eqAI (hb : 18≤b) (gl : 40*g≤rootLen b) (G : ℕ → ℕ → ℂ) (ξ : ℝ) :
    canonicalAI f h G ξ = rawSumAI (rootLen b) g f h (topAI f h g G)
      (lowAI f h (loAI (rootLen b) g)) (bridgeAI h (rootLen b) g) ξ := by
  apply sum_congr rfl
  intro n hn
  simp only [topAI,lowAI,bridgeAI,part_lowAI,part_rawAI]
  by_cases e : len b (n^2)+len b (n^3)=b
  · obtain ⟨x,y⟩ := roomAI hb gl (mem_range.mp hn) e
    have a : loAI (rootLen b) g+41*g=rootLen b+g := by unfold loAI;omega
    have c : loAI (rootLen b) g+cubeAI (rootLen b) g=2*(rootLen b-g) := by
      unfold loAI cubeAI;omega
    have u : loAI (rootLen b) g+(cubeAI (rootLen b) g+3*g)=2*rootLen b+g := by omega
    have v : (b^g)^3=b^(3*g) := by rw [← pow_mul,mul_comm]
    have z : (b^(rootLen b-g))^2=b^(2*(rootLen b-g)) := by rw [← pow_mul,mul_comm]
    rw [ite_eq_left e,ite_eq_left e,part_endAI f n 2 a x,part_endAI h n 3 u y,
      part_joinAI h _ (cubeAI _ _) (3*g),c]
    rw [v,z,part_modAI,part_rawAI]
    have low (w : WeightsAI b) (d r : ℕ) : partAI w 0 d (n^r) = rawAI b 0 d r n w := by simpa using part_rawAI w 0 d n r
    rw [low f _ 2,low h _ 3]
    ring
  simp [e]

end Mid
end Cost
end
end AuxNiceness.C3

/- EndAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

theorem bounded_mulAI {x y : ℂ} (hx : ‖x‖≤1) (hy : ‖y‖≤1) : ‖x*y‖≤1 := by
  rw [norm_mul]
  exact (mul_le_mul hx hy (norm_nonneg _) (by norm_num)).trans (by norm_num)

theorem section15AI (c : ℕ) :
    ∃ D N : ℕ, 0<D ∧
    ∀ (b s : ℕ) [NeZero b], N≤b → b=2^s →
    ∀ (f h : WeightsAI b) (C : Finset ℕ), rootLen b ≤ c*C.card → coreAI (rootLen b) C →
    (∀ i ∈ C, ∃ E, familyZ b s 10000000000000 E ∧ h.f (rootLen b+i)=centeredDigitW b E) →
    ∀ G : ℕ → ℕ → ℂ, (∀ i j, ‖G i j‖≤1) → ∀ ξ : ℝ,
    ‖canonicalAI f h G ξ‖ ≤ (b:ℝ)^rootLen b/(b:ℝ)^(rootLen b/D) := by
  obtain ⟨D,N,dp,w⟩ := dense_uniformAI c 2
  refine ⟨D,N+18+5*D,dp,?_⟩
  intro b s _ nb bs f h C den core ch G hG ξ
  let g := rootLen b/10000000
  have hb : 18≤b := by omega
  have gl : 40*g≤rootLen b := by unfold g;omega
  rw [canonical_eqAI f h hb gl]
  refine w b s (rootLen b) (by omega) (by unfold rootLen;omega) bs f h C den core ch
    _ _ _ ?_ ?_ ?_ ξ (top_jumpsAI f h hb (by omega) G)
  · intro n
    simp only [topAI]
    split
    · exact bounded_mulAI (bounded_mulAI (hG _ _) (part_capAI f _ _ _)) (part_capAI h _ _ _)
    simp
  · intro n
    exact bounded_mulAI (part_capAI f _ _ _) (part_capAI h _ _ _)
  exact fun n => part_capAI h _ _ _

end Mid
end Cost
end
end AuxNiceness.C3

/- ExpAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

theorem exp_costAI (dp : 0<D) (A : ℝ) (ha : 0≤A) :
    ∃ N : ℕ, ∀ b≥N, exp (A*b) ≤ (b:ℝ)^(rootLen b/D) := by
  obtain ⟨n,hn⟩ := exists_nat_gt (exp (A*(12*D)))
  refine ⟨n+12*D,?_⟩
  intro b hb
  have bp : 0<b := by omega
  have v : A*(12*D) ≤ log b := (le_log_iff_exp_le (by positivity : (0:ℝ)<b)).mpr
    (hn.le.trans (by exact_mod_cast (show n≤b by omega)))
  have e := Nat.mod_add_div (rootLen b) D
  have h := Nat.mod_lt (rootLen b) dp
  have y : b≤12*D*(rootLen b/D) := by
    rw [mul_assoc]
    unfold rootLen at *;omega
  have w : (b:ℝ)≤12*D*((rootLen b/D:ℕ):ℝ) := by exact_mod_cast y
  rw [← Real.exp_log (by positivity : (0:ℝ)<(b:ℝ)^(rootLen b/D)),Real.log_pow]
  apply exp_le_exp.mpr
  linarith [mul_le_mul_of_nonneg_left w ha,
    mul_le_mul_of_nonneg_right v (Nat.cast_nonneg (α:=ℝ) (rootLen b/D))]

theorem exponentialAI (c : ℕ) (A : ℝ) (ha : 0≤A) :
    ∃ N : ℕ, ∀ (b s : ℕ) [NeZero b], N≤b → b=2^s →
    ∀ (f h : WeightsAI b) (C : Finset ℕ), rootLen b ≤ c*C.card → coreAI (rootLen b) C →
    (∀ i ∈ C, ∃ E, familyZ b s 10000000000000 E ∧ h.f (rootLen b+i)=centeredDigitW b E) →
    ∀ G : ℕ → ℕ → ℂ, (∀ i j, ‖G i j‖≤1) → ∀ ξ : ℝ,
    ‖canonicalAI f h G ξ‖ / (b:ℝ)^rootLen b ≤ exp (-(A*b)) := by
  obtain ⟨D,N,dp,w⟩ := section15AI c
  obtain ⟨M,e⟩ := exp_costAI dp A ha
  refine ⟨N+M,?_⟩
  intro b s _ nb bs f h C den core ch G hG ξ
  have bp : 0<b := NeZero.pos b
  rw [exp_neg,div_le_iff₀ (by positivity : (0:ℝ)<(b:ℝ)^rootLen b),inv_mul_eq_div]
  exact (w b s (by omega) bs f h C den core ch G hG ξ).trans
    (div_le_div_of_nonneg_left (by positivity) (exp_pos _) (e b (by omega)))

end Mid
end Cost
end
end AuxNiceness.C3












































