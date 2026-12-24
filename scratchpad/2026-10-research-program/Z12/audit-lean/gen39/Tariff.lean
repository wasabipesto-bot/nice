import TariffBase

/-! Extracted from Zeolite’s Nice3-proof by spectrum/extract.py, with a new
geometric sum proof and a renamed namespace. See that script for hashes. -/
noncomputable section
namespace Niceness.SparseWork
open Finset Real Niceness.C3 Niceness.Audit.Joint
open scoped Classical
variable {b m j k s n a Q J L u v Z A x y : ℕ}
local notation "cj" => starRingEnd ℂ
/- HeightAL -/

def smallAL (A Z : ℕ) := (range A).filter (fun x : ℕ => ¬ high A x Z)

theorem witnessAL (h : x ∈ smallAL A Z) :
    ∃ q p : ℤ, 1≤q ∧ q≤Z ∧ |q*x-p*A|≤Z := by
  have e := (mem_filter.mp h).2
  rw [high_iff] at e
  push Not at e
  obtain ⟨q,hq,p,t⟩ := e
  obtain ⟨w,z⟩ := max_le_iff.mp t
  refine ⟨q,p,by omega,by exact_mod_cast w,?_⟩
  exact_mod_cast z

theorem narrowAL {d : ℕ} (hx : x ∈ smallAL A Z) (hy : y ∈ smallAL A Z)
    (near : |(x:ℤ)-y|≤d) (room : Z*Z*d+2*Z*Z<A) : |(x:ℤ)-y|≤2*Z := by
  obtain ⟨q,p,qp,qu,h⟩ := witnessAL hx
  obtain ⟨r,t,rp,ru,g⟩ := witnessAL hy
  have q0 : 0<q := by omega
  have r0 : 0<r := by omega
  have v : |(p*r-t*q)*(A:ℤ)| < A := by
    rw [show (p*r-t*q)*(A:ℤ)=q*r*(x-y)-r*(q*x-p*A)+q*(r*y-t*A) by ring]
    refine (abs_add_le _ _).trans_lt ((add_le_add_left (abs_sub _ _) _).trans_lt ?_)
    rw [abs_mul,abs_mul,abs_mul,abs_mul,abs_of_pos q0,abs_of_pos r0]
    have z := mul_le_mul (mul_le_mul qu ru r0.le (by positivity)) near (abs_nonneg _) (by positivity)
    have u := mul_le_mul ru h (abs_nonneg _) (by positivity)
    have w := mul_le_mul qu g (abs_nonneg _) (by positivity)
    linarith [show (Z:ℤ)*Z*d+2*Z*Z<A by exact_mod_cast room]
  rw [abs_mul,abs_of_nonneg (Int.natCast_nonneg A)] at v
  have f : p*r=t*q := by
    by_contra ne
    have u : 1≤|p*r-t*q| := by exact Int.add_one_le_of_lt (abs_pos.mpr (sub_ne_zero.mpr ne))
    exact (not_le.mpr v) (le_mul_of_one_le_left (by positivity) u)
  have e : q*r*|(x:ℤ)-y|≤(r+q)*Z := by
    rw [← abs_of_pos (mul_pos q0 r0),← abs_mul,show q*r*((x:ℤ)-y)=
        r*(q*x-p*A)-q*(r*y-t*A) by linear_combination (A:ℤ)*f]
    refine (abs_sub _ _).trans ?_
    rw [abs_mul,abs_mul,abs_of_pos q0,abs_of_pos r0,add_mul]
    exact add_le_add (mul_le_mul_of_nonneg_left h r0.le) (mul_le_mul_of_nonneg_left g q0.le)
  apply le_of_mul_le_mul_left _ (mul_pos q0 r0)
  refine e.trans ?_
  have l : r+q≤q*r*2 := by nlinarith
  linarith [mul_le_mul_of_nonneg_right l (Int.natCast_nonneg Z)]


/- EndsAL -/

theorem endsAL (bp : 0<b) (zp : 0<Z) (hu : 4*Z^2≤b^u) (hv : 4*Z≤b^v)
    (hx : x∈smallAL (b^m) Z) (hy : y∈smallAL (b^m) Z)
    (top : x/b^(m-u)=y/b^(m-u)) (bot : x%b^v=y%b^v) : x=y := by
  let d := b^(m-u)
  have dp : 0<d := pow_pos bp _
  have h : |(x:ℤ)-y|<d := by
    change x/d=y/d at top
    have e := Nat.mod_add_div x d
    rw [top] at e
    have := Nat.mod_add_div y d
    have := Nat.mod_lt x dp
    have := Nat.mod_lt y dp
    rw [abs_lt];omega
  have w : |(x:ℤ)-y|<b^v := by
    by_cases t : m-u≤v
    · exact h.trans_le (by exact_mod_cast Nat.pow_le_pow_right bp t)
    have e : 4*Z^2*d≤b^m := by
      have p := Nat.mul_le_mul_right d hu
      unfold d at p ⊢
      rwa [← pow_add,Nat.add_sub_of_le (by omega : u≤ m)] at p
    have r : Z*Z*d+2*Z*Z<b^m := by
      have l : Z*Z≤Z*Z*d := Nat.le_mul_of_pos_right _ dp
      nlinarith [show 0<Z*Z by positivity]
    exact (narrowAL hx hy h.le r).trans_lt (by exact_mod_cast (show 2*Z<b^v by omega))
  have e : (b:ℤ)^v ∣ (x:ℤ)-y := by
    have a := Nat.mod_add_div x (b^v)
    have c := Nat.mod_add_div y (b^v)
    rw [bot] at a
    refine ⟨(x/b^v:ℕ)-(↑(y/b^v:ℕ):ℤ),?_⟩
    have u := congrArg (fun n : ℕ => (n:ℤ)) a
    have t := congrArg (fun n : ℕ => (n:ℤ)) c
    push_cast at u t ⊢
    linarith
  by_contra ne
  have p : (x:ℤ)-y≠0 := by omega
  exact (not_le.mpr w) (Int.le_of_dvd (abs_pos.mpr p) (by rcases le_total 0 ((x:ℤ)-y) with h|h;rw [abs_of_nonneg h];exact e;rw [abs_of_nonpos h];exact dvd_neg.mpr e))



/- DigitsAL -/

def edgeAL (m u v : ℕ) := range (min m u) ∪ Ico (m-v) m
theorem edge_subAL (m u v : ℕ) : edgeAL m u v ⊆ range m := by
  intro i h
  simp only [edgeAL,mem_union,mem_range,mem_Ico] at h
  rw [mem_range];omega

theorem digits_modAL (b x y v : ℕ)
    (h : ∀ i < v, x/b^i%b=y/b^i%b) : x%b^v=y%b^v := by
  induction v with
  | zero => simp [Nat.mod_one]
  | succ v ih =>
    have e := h v (by omega)
    rw [pow_succ]
    have a := Nat.mod_add_div (x%(b^v*b)) (b^v)
    have d := Nat.mod_add_div (y%(b^v*b)) (b^v)
    rw [Nat.mod_mul_right_mod,Nat.mod_mul_right_div_self,e,ih (fun i hi => h i (by omega))] at a
    rw [Nat.mod_mul_right_mod,Nat.mod_mul_right_div_self] at d
    exact a.symm.trans d

def keyAL (b m u v x : ℕ) := fun i (_ : i ∈ edgeAL m u v) => x/b^(m-1-i)%b

theorem key_injAL (bp : 0<b) (zp : 0<Z) (hu : 4*Z^2≤b^u) (hv : 4*Z≤b^v) :
    Set.InjOn (keyAL b m u v) (smallAL (b^m) Z) := by
  intro x hx y hy e
  have ux := mem_range.mp (mem_filter.mp hx).1
  have uy := mem_range.mp (mem_filter.mp hy).1
  have f (j : ℕ) (hj : j< m) (h : m-u≤j ∨ j<v) : x/b^j%b=y/b^j%b := by
    have w : m-1-j∈edgeAL m u v := by
      simp only [edgeAL,mem_union,mem_range,mem_Ico];omega
    have t := congrFun (congrFun e (m-1-j)) w
    unfold keyAL at t
    rwa [show m-1-(m-1-j)=j by omega] at t
  apply endsAL bp zp hu hv hx hy
  · have u₁ : x/b^(m-u)<b^m := (Nat.div_le_self _ _).trans_lt ux
    have u₂ : y/b^(m-u)<b^m := (Nat.div_le_self _ _).trans_lt uy
    rw [← Nat.mod_eq_of_lt u₁,← Nat.mod_eq_of_lt u₂]
    apply digits_modAL
    intro i _
    rw [Nat.div_div_eq_div_mul,Nat.div_div_eq_div_mul,← pow_add]
    by_cases a : m-u+i< m
    · exact f _ a (by omega)
    have p := Nat.pow_le_pow_right bp (not_lt.mp a)
    rw [Nat.div_eq_of_lt (ux.trans_le p),Nat.div_eq_of_lt (uy.trans_le p)]
  apply digits_modAL
  intro i hi
  by_cases t : i< m
  · exact f _ t (by omega)
  have p := Nat.pow_le_pow_right bp (not_lt.mp t)
  rw [Nat.div_eq_of_lt (ux.trans_le p),Nat.div_eq_of_lt (uy.trans_le p)]



/- SumAL -/

theorem chargeAL (bp : 0<b) (zp : 0<Z) (hu : 4*Z^2≤b^u) (hv : 4*Z≤b^v)
    (p w : ℕ → ℕ → ℝ) (pc : ∀ x i, 0≤p x i ∧ p x i≤1) (wp : ∀ i j, 0≤w i j)
    (bound : ∀ x i, i< m → p x i ≤ w i (x/b^(m-1-i)%b)) :
    ∑ x ∈ smallAL (b^m) Z, ∏ i ∈ range m, p x i ≤
    ∏ i ∈ edgeAL m u v, ∑ j ∈ range b, w i j := by
  rw [prod_sum]
  apply sum_le_sum_of_injOn (keyAL b m u v) (key_injAL bp zp hu hv)
  · intro c hc
    obtain ⟨x,_,rfl⟩ := mem_image.mp hc
    exact mem_pi.mpr (fun i _ => mem_range.mpr (Nat.mod_lt _ bp))
  · intro x _
    refine (prod_le_prod_of_subset_of_le_one₀ (edge_subAL m u v)
      (fun i _ => (pc x i).1) (fun i _ _ => (pc x i).2)).trans ?_
    rw [← prod_attach]
    apply prod_le_prod₀
    · exact fun i _ => (pc x i.val).1
    exact fun i _ => bound x i (mem_range.mp (edge_subAL _ _ _ i.2))
  exact fun _ _ _ => prod_nonneg fun i _ => wp _ _

theorem edge_costAL {R : ℝ} (hr : 1≤R) (bp : 1≤b)
    (f : ℕ → ℕ) (w : ℕ → ℕ → ℝ) (wp : ∀ i j, 0≤w i j)
    (bound : ∀ i, (∑ j ∈ range b, w i j)≤R*b^f i)
    (h : ∑ i ∈ edgeAL m u v, f i ≤ n) :
    ∏ i ∈ edgeAL m u v, ∑ j ∈ range b, w i j ≤ R^(u+v)*(b:ℝ)^n := by
  refine (prod_le_prod₀ (fun i _ => sum_nonneg fun j _ => wp i j) (fun i _ => bound i)).trans ?_
  rw [prod_mul_distrib,prod_const,prod_pow_eq_pow_sum]
  have c : (edgeAL m u v).card≤u+v := by
    apply (card_union_le _ _).trans
    rw [card_range,Nat.card_Ico];omega
  exact mul_le_mul (pow_le_pow_right₀ hr c)
    (pow_le_pow_right₀ (by exact_mod_cast bp : (1:ℝ)≤b) h) (by positivity) (by positivity)


/- RotateAL -/

def rotAL (b : ℕ) (q : ℤ) (d : ℕ) := (((d:ℤ)-q)%b).toNat

theorem rot_eqAL (bp : 0<b) (q : ℤ) (d : ℕ) :
    (rotAL b q d:ℤ) = ((d:ℤ)-q)%b := by
  rw [rotAL,Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))]

theorem rot_ltAL (bp : 0<b) (q : ℤ) (d : ℕ) : rotAL b q d<b := by
  have := Int.emod_lt_of_pos ((d:ℤ)-q) (by omega : 0<(b:ℤ))
  rw [← rot_eqAL bp] at this;omega

theorem rot_injAL (bp : 0<b) (q : ℤ) : Set.InjOn (rotAL b q) (range b) := by
  intro i hi j hj e
  have h := congrArg (fun d : ℕ => (d:ℤ)) e
  rw [rot_eqAL bp,rot_eqAL bp] at h
  have a := congrArg (fun t : ℤ => (t+q)%b) h
  simp only [Int.emod_add_emod,sub_add_cancel,← Int.natCast_emod,
    Nat.mod_eq_of_lt (mem_range.mp hi),Nat.mod_eq_of_lt (mem_range.mp hj)] at a
  omega

theorem rot_modAL (bp : 0<b) (q : ℤ) (d : ℕ) : rotAL b q (d%b)=rotAL b q d := by
  apply Int.ofNat_inj.mp
  rw [rot_eqAL bp,rot_eqAL bp,Int.natCast_emod,sub_eq_add_neg,sub_eq_add_neg,Int.emod_add_emod]

def distAL (b i : ℕ) := min i (b-i)
theorem distAL_le (bp : 0<b) (q : ℤ) (d : ℕ) (z : ℤ) :
    (distAL b (rotAL b q d):ℝ) ≤ |(d:ℝ)-q+z*b| := by
  have e := Int.emod_add_mul_ediv ((d:ℤ)-q) b
  rw [← rot_eqAL bp] at e
  have r := rot_ltAL bp q d
  suffices a : (distAL b (rotAL b q d):ℤ) ≤ |(d:ℤ)-q+z*b| by exact_mod_cast a
  rw [← e,show (rotAL b q d:ℤ)+b*((d-q)/b)+z*b =
    rotAL b q d + (b:ℤ)*(((d:ℤ)-q)/b+z) by ring]
  unfold distAL
  rcases le_or_gt 0 (((d:ℤ)-q)/b+z) with h|h
  · exact le_trans (by have := mul_nonneg (Int.natCast_nonneg b) h;omega) (le_abs_self _)
  have := mul_le_mul_of_nonneg_left (show ((d:ℤ)-q)/b+z≤ -1 by omega) (Int.natCast_nonneg b)
  exact le_trans (by omega) (neg_le_abs _)

theorem kernelAL (bp : 0<b) (bs : b≤2^s) (q : ℤ) :
    ∑ d ∈ range b, 15*invW (distAL b (rotAL b q d)) ≤ 30*((s:ℝ)+1) := by
  have h : ∑ i ∈ range b, invW i ≤ (s:ℝ)+1 :=
    (sum_le_sum_of_subset_of_nonneg (range_mono bs) (fun _ _ _ => by unfold invW;positivity)).trans (harmonicW s)
  have v (i) (hi : i∈range b) : 15*invW (distAL b i)≤15*(invW i+invW (b-1-i)) := by
    have t := mem_range.mp hi
    unfold distAL
    rcases min_choice i (b-i) with e|e
    · rw [e];unfold invW;gcongr;exact le_add_of_nonneg_right (by positivity)
    rw [e];apply mul_le_mul_of_nonneg_left _ (by norm_num)
    apply le_add_of_nonneg_of_le (by unfold invW;positivity)
    unfold invW;apply one_div_le_one_div_of_le (by positivity);gcongr;omega
  refine (sum_le_sum_of_injOn (g:=fun i => 15*(invW i+invW (b-1-i))) (rotAL b q) (rot_injAL bp q)
    (image_subset_iff.mpr (fun i _ => mem_range.mpr (rot_ltAL bp _ _)))
    (fun i _ => v _ (mem_range.mpr (rot_ltAL bp q i)))
    (by intros;unfold invW;positivity)).trans ?_
  rw [← mul_sum,sum_add_distrib,sum_range_reflect]
  linarith


/- PhaseAL -/

def phAL (b m x i : ℕ) := freqAJ b (-((x:ℝ)/(b:ℝ)^m)) i
def betaAL (β : ℝ) (d : ℕ) := turnZ (β*d)
def majorAL (b : ℕ) (β : ℝ) (d : ℕ) := 15*invW (distAL b (rotAL b ⌊β*b⌋ d))

theorem digit_gapAL (bp : 0<b) (hi : j< m) (x : ℕ) (β : ℝ) (z : ℤ) :
    (distAL b (rotAL b ⌊β*b⌋ (x/b^(m-1-j)%b)):ℝ) ≤
    (b:ℝ)*|β+phAL b m x j-z|+1 := by
  let P := b^(m-1-j)
  have pp : 0<P := pow_pos bp _
  have eq : (b:ℝ)^m=(b:ℝ)^j*b*P := by
    unfold P;rw [Nat.cast_pow,← pow_succ,← pow_add,show j+1+(m-1-j)=m by omega]
  have e : (b:ℝ)*phAL b m x j = -(x/(P:ℝ)) := by
    rw [phAL,freqAJ,eq];field_simp
  have v : (↑(x/P:ℕ):ℝ) ≤ x/(P:ℝ) := by
    apply (le_div_iff₀ (by positivity : (0:ℝ)<P)).mpr
    exact_mod_cast Nat.div_mul_le_self x P
  have u : x/(P:ℝ)<(↑(x/P:ℕ):ℝ)+1 := by
    apply (div_lt_iff₀ (by positivity : (0:ℝ)<P)).mpr
    exact_mod_cast (Nat.div_lt_iff_lt_mul pp).mp (Nat.lt_succ_self (x/P))
  rw [rot_modAL bp]
  refine (distAL_le bp ⌊β*b⌋ (x/P) z).trans ?_
  rw [abs_le]
  have l := mul_le_mul_of_nonneg_left (le_abs_self (β+phAL b m x j-z)) (Nat.cast_nonneg (α:=ℝ) b)
  have r := mul_le_mul_of_nonneg_left (neg_le_abs (β+phAL b m x j-z)) (Nat.cast_nonneg (α:=ℝ) b)
  constructor <;> linarith [Int.floor_le (β*b),Int.lt_floor_add_one (β*b)]

theorem beta_capAL (β : ℝ) (d : ℕ) : ‖betaAL β d‖≤1 := (turn_norm _).le

theorem weightAL (bp : 0<b) (hi : j< m) (x : ℕ) (β : ℝ) :
    ‖normalizedAK b (betaAL β) (phAL b m x j)‖ ≤ majorAL b β (x/b^(m-1-j)%b) := by
  let t := distAL b (rotAL b ⌊β*b⌋ (x/b^(m-1-j)%b))
  change _ ≤ 15*(1/((t:ℝ)+1))
  by_cases a : (t:ℝ)≤2
  · refine (unitAK bp (fun i _ => beta_capAL β i) _).trans ?_
    rw [← mul_div_assoc,le_div_iff₀ (by positivity : (0:ℝ)<t+1)];linarith
  have tp : 0<(t:ℝ)-1 := by linarith
  have g (z : ℤ) : ((t:ℝ)-1)/b≤|β+phAL b m x j-z| := by
    apply (div_le_iff₀ (by positivity : (0:ℝ)<b)).mpr
    have e : (t:ℝ)≤_ := digit_gapAL bp hi x β z
    linarith
  have h := separated (by positivity) g b 0
  simp only [add_zero,add_mul,turn_add] at h
  rw [normalizedAK,norm_div,Complex.norm_natCast]
  refine (div_le_div_of_nonneg_right h (Nat.cast_nonneg (α:=ℝ) b)).trans ?_
  field_simp
  linarith


/- ProductAL -/

def priceAL (s : ℕ) := 30*((s:ℝ)+1)
def tariffAL (b _s n : ℕ) (β : ℝ) (d : ℕ) := if n=0 then majorAL b β d else 1
def massAL (b m Z : ℕ) (f : ℕ → ℕ → ℂ) :=
  ∑ x ∈ smallAL (b^m) Z, ‖sampleAK b m f ((x:ℝ)/(b:ℝ)^m)‖

theorem price_oneAL (s : ℕ) : 1≤priceAL s := by unfold priceAL;linarith [Nat.cast_nonneg (α:=ℝ) s]

theorem tariff_boundAL (bp : 0<b) (bs : b≤2^s) (n : ℕ) (β : ℝ) :
    ∑ d ∈ range b, tariffAL b s n β d ≤ priceAL s*b^n := by
  by_cases h : n=0
  · simpa only [tariffAL,h,↓reduceIte,pow_zero,mul_one,majorAL,priceAL] using kernelAL bp bs ⌊β*b⌋
  simp only [tariffAL,h,↓reduceIte,sum_const,card_range,nsmul_eq_mul,mul_one]
  exact (by exact_mod_cast Nat.le_self_pow h b : (b:ℝ)≤(b:ℝ)^n).trans
    (le_mul_of_one_le_left (by positivity) (price_oneAL _))

theorem productAL (bp : 0<b) (bs : b≤2^s) (zp : 0<Z) (hu : 4*Z^2≤b^u) (hv : 4*Z≤b^v)
    (f : ℕ → ℕ → ℂ) (pc : ∀ i, ∀ d < b, ‖f i d‖≤1)
    (F : ℕ → ℕ) (quiet : ∀ i< m, F i=0 → ∃ β, f i=betaAL β)
    (h : ∑ i ∈ edgeAL m u v, F i ≤ n) :
    massAL b m Z f ≤ priceAL s^(u+v)*(b:ℝ)^n := by
  have e : ∀ i, ∃ β, i< m → F i=0 → f i=betaAL β := by
    intro i
    by_cases a : i< m ∧ F i=0
    · obtain ⟨β,v⟩ := quiet i a.1 a.2
      exact ⟨β,fun _ _ => v⟩
    exact ⟨0,fun p q => (a ⟨p,q⟩).elim⟩
  choose β t using e
  let w := fun i => tariffAL b s (F i) (β i)
  have wp (i d) : 0≤w i d := by
    unfold w tariffAL majorAL invW;split <;> positivity
  unfold massAL
  simp_rw [sample_normAK bp]
  refine (chargeAL (m:=m) bp zp hu hv (fun x i => ‖normalizedAK b (f i) (phAL b m x i)‖) w
    (fun x i => ⟨norm_nonneg _,unitAK bp (pc i) _⟩) wp ?_).trans
    (edge_costAL (price_oneAL s) bp F w wp (fun i => tariff_boundAL bp bs _ _) h)
  intro x i hi
  unfold w tariffAL
  split
  · rename_i u
    rw [t i hi u]
    exact weightAL bp hi _ _
  exact unitAK bp (pc i) _



/- PriceAL -/

theorem cheapAL (k : ℕ) :
    ∃ N, ∀ s≥N, priceAL s^(4*k)≤(2:ℝ)^s := by
  have t := tendsto_pow_const_div_const_pow_of_one_lt (4*k) (by norm_num : (1:ℝ)<2)
  obtain ⟨N,h⟩ := Filter.eventually_atTop.1 (t.eventually (gt_mem_nhds
    (by positivity : (0:ℝ)<1/60^(4*k))))
  refine ⟨N+1,?_⟩
  intro s hs
  have e : priceAL s≤60*s := by
    unfold priceAL
    linarith [show (1:ℝ)≤ s by exact_mod_cast (by omega : 1≤ s)]
  refine (pow_le_pow_left₀ (by unfold priceAL;positivity) e (4*k)).trans ?_
  have u : (s:ℝ)^(4*k)/2^s<1/60^(4*k) := h s (by omega)
  rw [div_lt_div_iff₀ (by positivity) (by positivity),one_mul,mul_comm] at u
  rw [mul_pow];exact u.le

def lengthAL (b n : ℕ) := Nat.log b n + 1
theorem sizeAL (hb : 1<b) (hp : 0<n) :
    n≤b^lengthAL b n ∧ b^lengthAL b n≤b*n := by
  refine ⟨(Nat.lt_pow_succ_log_self hb _).le,?_⟩
  rw [lengthAL,pow_succ']
  exact Nat.mul_le_mul_left b (Nat.pow_log_le_self b hp.ne')

theorem spaceAL (hb : 1<b) (u v : ℕ)
    (hu : b^u≤b*(4*Z^2)) (hv : b^v≤b*(4*Z)) :
    (b:ℝ)^(u+v) ≤ (b:ℝ)^6*Z^3 := by
  have h : 16≤b^4 := by exact Nat.pow_le_pow_left hb 4
  suffices e : b^(u+v)≤b^6*Z^3 by exact_mod_cast e
  rw [pow_add]
  refine (Nat.mul_le_mul hu hv).trans ?_
  linarith [Nat.mul_le_mul_right (b^2*Z^3) h]



/- RateAL -/

def billAL (b k Z : ℕ) := (b:ℝ)^8*exp (4*log Z/k)
theorem rateAL (hb : 1<b) (zp : 0<Z) (kp : 0<k) (thin : k*n≤L)
    (room : (b:ℝ)^L ≤ (b:ℝ)^6*Z^3) (cheap : priceAL s^(4*k)≤(b:ℝ)) :
    priceAL s^L*(b:ℝ)^n ≤ billAL b k Z := by
  have bo : (1:ℝ)≤b := by exact_mod_cast hb.le
  have zo : (1:ℝ)≤Z := by exact_mod_cast zp
  have p : 0≤priceAL s := (zero_le_one.trans (price_oneAL _))
  unfold billAL
  apply le_of_pow_le_pow_left₀ (by positivity : (4:ℕ)*k≠0) (by positivity)
  rw [mul_pow,mul_pow,← pow_mul, mul_comm L, pow_mul,← pow_mul (b:ℝ) n,← pow_mul (b:ℝ) 8]
  have w : n*(4*k)≤L*4 := by linarith [Nat.mul_le_mul_left 4 thin]
  refine (mul_le_mul (pow_le_pow_left₀ (by positivity) cheap L) (pow_le_pow_right₀ bo w)
    (by positivity) (by positivity)).trans ?_
  rw [pow_mul (b:ℝ) L,show (b:ℝ)^L*((b:ℝ)^L)^4=((b:ℝ)^L)^5 by ring]
  refine (pow_le_pow_left₀ (by positivity) room 5).trans ?_
  rw [mul_pow,← pow_mul,← pow_mul,← exp_nat_mul]
  have t : ((4*k:ℕ):ℝ)*(4*log Z/k)=16*log Z := by push_cast;field_simp;ring
  rw [t,show exp (16*log Z)=(Z:ℝ)^16 by
    simpa [exp_log (by positivity : (0:ℝ)<Z)] using exp_nat_mul (log Z) 16]
  exact mul_le_mul (pow_le_pow_right₀ bo (by omega)) (pow_le_pow_right₀ zo (by decide))
    (by positivity) (by positivity)

def sparseAL (m k : ℕ) (F : ℕ → ℕ) :=
  ∀ j≤ m, k*(∑ i ∈ range j, F i)≤j ∧ k*(∑ i ∈ range j, F (m-1-i))≤j

theorem edge_sparseAL {F : ℕ → ℕ} (h : sparseAL m k F) (u v : ℕ) :
    k*(∑ i ∈ edgeAL m u v, F i) ≤ u+v := by
  have a := (h (min m u) (min_le_left _ _)).1
  have c := (h (m-(m-v)) (by omega)).2
  have t : ∑ i ∈ Ico (m-v) m, F i = ∑ i ∈ range (m-(m-v)), F (m-1-i) := by
    rw [sum_Ico_eq_sum_range,← sum_range_reflect]
    apply sum_congr rfl
    intro i hi
    rw [mem_range] at hi
    congr 1;omega
  rw [← t] at c
  have e := sum_union_inter (s₁:=range (min m u)) (s₂:=Ico (m-v) m) (f:=F)
  unfold edgeAL
  have w := congrArg (fun x : ℕ => k*x) e
  simp only [mul_add] at w
  omega


/- BoundAL -/

def fourierAL (A : ℕ) (f : ℕ → ℂ) (x : ℕ) :=
  (∑ n ∈ range A, f n*cj (turnZ ((x/(A:ℝ))*n)))/(A:ℂ)

def lowMassAL (A Z : ℕ) (f : ℕ → ℂ) :=
  ∑ x ∈ smallAL A Z, ‖fourierAL A f x‖

theorem boundAL (hb : 1<b) (he : b=2^s) (kp : 0<k) (zp : 0<Z)
    (cheap : priceAL s^(4*k)≤(b:ℝ))
    (f : ℕ → ℕ → ℂ) (pc : ∀ i, ∀ d < b, ‖f i d‖≤1)
    (F : ℕ → ℕ) (quiet : ∀ i< m, F i=0 → ∃ β, f i=betaAL β)
    (h : sparseAL m k F) :
    lowMassAL (b^m) Z (digitsAJ b m f) ≤ billAL b k Z := by
  obtain ⟨hu,uu⟩ := sizeAL hb (by positivity : 0<4*Z^2)
  obtain ⟨hv,vv⟩ := sizeAL hb (by positivity : 0<4*Z)
  have e := productAL (m:=m) (by omega : 0<b) he.le zp hu hv f pc F quiet (le_refl _)
  unfold lowMassAL fourierAL
  simp only [Nat.cast_pow]
  have t := e.trans (rateAL hb zp kp (edge_sparseAL h _ _) (spaceAL hb _ _ uu vv) cheap)
  simpa only [massAL,sampleAK,Nat.cast_pow] using t

theorem combineAL {ι : Type} (I : Finset ι) (w : ι → ℂ) (f : ι → ℕ → ℂ)
    {R B : ℝ} (bp : 0≤B) (h : ∑ i ∈ I, ‖w i‖≤R)
    (cap : ∀ i ∈ I, lowMassAL A Z (f i)≤B) :
    lowMassAL A Z (fun n => ∑ i ∈ I, w i*f i n) ≤ R*B := by
  have e (x : ℕ) : fourierAL A (fun n => ∑ i ∈ I, w i*f i n) x =
      ∑ i ∈ I, w i*fourierAL A (f i) x := by
    simp only [fourierAL,div_eq_mul_inv,sum_mul,mul_sum]
    rw [sum_comm]
    apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    intro n _
    ring
  unfold lowMassAL
  simp_rw [e]
  refine (sum_le_sum (fun x _ => norm_sum_le _ _)).trans ?_
  rw [sum_comm]
  refine le_trans ?_ (mul_le_mul_of_nonneg_right h bp)
  rw [sum_mul]
  apply sum_le_sum
  intro i hi
  simp only [norm_mul,← mul_sum]
  exact mul_le_mul_of_nonneg_left (cap i hi) (norm_nonneg _)

theorem digit_phaseAL (b : ℕ) (t : ℝ) (x n : ℕ) :
    digitsAJ b n (fun i => betaAL (t*b^i)) x = turnZ (t*↑(x%b^n:ℕ)) := by
  induction n with
  | zero => simp [digitsAJ,Nat.mod_one,turnZ]
  | succ n ih =>
    unfold digitsAJ at *
    rw [prod_range_succ,ih];simp only [betaAL];rw [← turn_add,pow_succ]
    have e := Nat.mod_add_div (x%(b^n*b)) (b^n)
    rw [Nat.mod_mul_right_mod,Nat.mod_mul_right_div_self] at e
    rw [← e,Nat.cast_add,Nat.cast_mul,Nat.cast_pow,dig];ring_nf


/- SpliceAL -/

def spliceAL (a m : ℕ) (f g : ℕ → ℕ → ℂ) :=
  fun i => if a ≤ i ∧ i < a+m then g (i-a) else f i

theorem splitAL (b a m x : ℕ) (f : ℕ → ℕ → ℂ) :
    digitsAJ b (a+m) f x = digitsAJ b a f x *
      digitsAJ b m (fun i => f (a+i)) (x/b^a) := by
  simp only [digitsAJ,prod_range_add,dig,Nat.div_div_eq_div_mul,pow_add]

theorem splice_eqAL (b a m x : ℕ) (f g : ℕ → ℕ → ℂ) :
    digitsAJ b (a+m+a) (spliceAL a m f g) x =
    digitsAJ b a f x * digitsAJ b m g (x/b^a) *
    digitsAJ b a (fun i => f (a+m+i)) (x/b^(a+m)) := by
  rw [splitAL,splitAL]
  have h : (fun i => spliceAL a m f g (a+m+i)) = (fun i => f (a+m+i)) := by
    funext i
    rw [spliceAL,ite_eq_right (by omega)]
  rw [h]
  congr 1
  apply congrArg₂ (· * ·)
  · apply prod_congr rfl
    intro i hi
    have := mem_range.mp hi
    simp only [spliceAL,ite_eq_right (by omega : ¬(a ≤ i ∧ i < a+m))]
  apply prod_congr rfl
  intro i hi
  have := mem_range.mp hi
  simp only [spliceAL,ite_eq_left (by omega : a≤a+i ∧ a+i < a+m),Nat.add_sub_cancel_left]

def toneAL (b a m : ℕ) (f : ℕ → ℕ → ℂ) (θ : ℝ) :=
  spliceAL a m f (fun i => betaAL (θ*b^i))

theorem tone_boundAL (hb : 1<b) (he : b=2^s) (kp : 0<k) (zp : 0<Z)
    (cheap : priceAL s^(4*k)≤(b:ℝ))
    (f : ℕ → ℕ → ℂ) (pc : ∀ i, ∀ d < b, ‖f i d‖≤1)
    (F : ℕ → ℕ) (quiet : ∀ i < a+m+a, F i=0 → ∃ β, f i=betaAL β)
    (h : sparseAL (a+m+a) k F) (θ : ℝ) :
    lowMassAL (b^(a+m+a)) Z (digitsAJ b (a+m+a) (toneAL b a m f θ)) ≤ billAL b k Z := by
  apply boundAL hb he kp zp cheap _ _ F _ h
  · intro i d hd
    unfold toneAL spliceAL;split
    · exact beta_capAL _ _
    exact pc i d hd
  intro i hi e
  unfold toneAL spliceAL;split
  · exact ⟨_,rfl⟩
  exact quiet i hi e


/- ProjectedAL -/

def projectedAL (Θ : Finset ℝ) (b a m : ℕ) (f : ℕ → ℕ → ℂ) (n : ℕ) :=
  digitsAJ b a f n *
    projectAJ Θ (b^m) (digitsAJ b m (fun i => f (a+i))) (n/b^a%b^m) *
    digitsAJ b a (fun i => f (a+m+i)) (n/b^(a+m))

theorem projected_eqAL (Θ : Finset ℝ) (b a m : ℕ) (f : ℕ → ℕ → ℂ) :
    projectedAL Θ b a m f = fun n =>
      ∑ θ ∈ Θ, sampleAK b m (fun i => f (a+i)) θ * digitsAJ b (a+m+a) (toneAL b a m f θ) n := by
  funext n
  rw [projectedAL,projectAJ,mul_sum,sum_mul]
  apply sum_congr rfl
  intro θ _
  rw [toneAL,splice_eqAL,digit_phaseAL,sampleAK]
  ring

theorem projected_boundAL {Θ : Finset ℝ} (hb : 1<b) (he : b=2^s) (kp : 0<k) (zp : 0<Z)
    (cheap : priceAL s^(4*k)≤(b:ℝ))
    (f : ℕ → ℕ → ℂ) (pc : ∀ i, ∀ d < b, ‖f i d‖≤1)
    (F : ℕ → ℕ) (quiet : ∀ i < a+m+a, F i=0 → ∃ β, f i=betaAL β)
    (h : sparseAL (a+m+a) k F)
    (mass : ∑ θ ∈ Θ, ‖sampleAK b m (fun i => f (a+i)) θ‖≤2) :
    lowMassAL (b^(a+m+a)) Z (projectedAL Θ b a m f) ≤ 2*billAL b k Z := by
  rw [projected_eqAL]
  exact combineAL Θ _ (fun θ => digitsAJ b (a+m+a) (toneAL b a m f θ))
    (by unfold billAL;positivity) mass (fun θ _ => tone_boundAL hb he kp zp cheap f pc F quiet h θ)

theorem flagsAL {w : ℕ} {I : Finset ℕ} (h : thinAK I k L w) (hw : 2*w≤L) :
    sparseAL (L-2*w) k (fun i => flagAK I (w+i)) := by
  intro j hj
  obtain ⟨a,c⟩ := h j hj
  refine ⟨a,?_⟩
  have e : ∑ i ∈ range j, flagAK I (w+(L-2*w-1-i)) = hitsAK (revAK L I) w j := by
    apply sum_congr rfl
    intro i hi
    have := mem_range.mp hi
    unfold revAK
    congr 1;omega
  rw [e];exact c


end Niceness.SparseWork
