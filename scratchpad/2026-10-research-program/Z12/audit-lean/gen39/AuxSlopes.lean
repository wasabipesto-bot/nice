import AuxShiftLaws

/- GaussAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def cleanAG (W L : ℕ) (a b : ℤ) :=
  (∀ n : ℕ, 0<n → n ≤ L^2 → ¬ (W:ℤ) ∣ 2*a*n) ∨
  ((W:ℤ) ∣ a ∧ ¬ (W:ℤ) ∣ b)

theorem residueAG (hw : 0<W) (a : ℤ) : (W:ℤ) ∣ a-modW W a := by
  rw [modW,Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))]
  exact ⟨a/W,by linarith [Int.emod_add_mul_ediv a W]⟩

theorem mod_zeroAG (hw : 0<W) (a : ℤ) : W ∣ modW W a ↔ (W:ℤ) ∣ a := by
  have u := residueAG hw a
  constructor
  · intro h
    have z : (W:ℤ) ∣ (modW W a:ℤ) := by exact_mod_cast h
    simpa using dvd_add u z
  intro h
  have z := Int.dvd_sub h u
  rw [sub_sub_cancel] at z
  exact_mod_cast z

theorem gcdAG (hw : 0<W) {a : ℤ}
    (h : ∀ n : ℕ, 0<n → n ≤ L^2 → ¬ (W:ℤ) ∣ 2*a*n) :
    L^2 * Nat.gcd W (2*modW W a) ≤ W := by
  let A := 2*modW W a
  let g := Nat.gcd W A
  let m := W/g
  have e : m*g=W := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have mp : 0<m := Nat.pos_of_mul_pos_right (e.symm ▸ hw : 0<m*g)
  have u : W ∣ A*m := by
    obtain ⟨c,hc⟩ := show g ∣ A from Nat.gcd_dvd_right _ _
    exact ⟨c,by rw [hc,← e];ring⟩
  have z : (W:ℤ) ∣ 2*(modW W a:ℤ)*m := by unfold A at u;exact_mod_cast u
  have v : (W:ℤ) ∣ 2*a*m := by
    rw [show 2*a*m = 2*(a-modW W a)*m+2*(modW W a:ℤ)*m by ring]
    exact dvd_add (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (residueAG hw a) _) _) z
  have b : L^2 ≤ m := le_of_not_ge fun t => h m mp t v
  exact (Nat.mul_le_mul_right g b).trans e.le

theorem gaussAG (hw : 0<W) (hl : 0<L) {a b : ℤ} (h : cleanAG W L a b) :
    ‖∑ i ∈ range W, chirp W (modW W a) (modW W b) 0 i‖ ≤ W/(L:ℝ) := by
  rcases h with u|⟨u,v⟩
  · have z := quadratic_energy hw (modW W a) (modW W b) 0
    rw [Complex.normSq_eq_norm_sq] at z
    have e : (L:ℝ)^2 * Nat.gcd W (2*modW W a) ≤ W := by exact_mod_cast gcdAG hw u
    apply (le_div_iff₀ (by positivity : (0:ℝ)<L)).mpr
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow]
    linarith [mul_le_mul_of_nonneg_right z (sq_nonneg (L:ℝ)),
      mul_le_mul_of_nonneg_right e (Nat.cast_nonneg (α:=ℝ) W)]
  rw [chirp_zeroW (q:=1) hw (by rw [mul_one];exact (mod_zeroAG hw a).mpr u)
    (by rw [mul_one,mod_zeroAG hw];exact v),norm_zero]
  positivity

end Mid
end Cost
end
end AuxNiceness.C3

/- TransferAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def phaseAG (A W x : ℕ) (a b : ℤ) (t : ℝ) := polyAC A W x a (b/((A:ℝ)*W)) t

theorem chirpAG (ha : 0<A) (hw : 0<W) (x : ℕ) (a b : ℤ) (t : ℝ) (i : ℕ) :
    turnZ (phaseAG A W x a b t i) = turnZ (phaseAG A W x a b t 0)*
      chirp W (modW W (a*A)) (modW W (2*a*x+b)) 0 i := by
  have h : phaseAG A W x a b t i = phaseAG A W x a b t 0 +
      ((((a*A:ℤ):ℝ)*(i^2:ℕ)/W)+(((2*a*x+b:ℤ):ℝ)*i/W)) := by
    unfold phaseAG polyAC;push_cast;field_simp;ring
  rw [h,turn_add,turn_add,mod_turn hw,mod_turn hw,chirp,add_zero,pow_add]

theorem phase_sumAG (ha : 0<A) (hw : 0<W) (hl : 0<L)
    {a b : ℤ} {x : ℕ} (t : ℝ) (h : cleanAG W L (a*A) (2*a*x+b)) :
    ‖∑ i ∈ range W, turnZ (phaseAG A W x a b t i)‖ ≤ W/(L:ℝ) := by
  rw [sum_congr rfl (fun i _ => chirpAG ha hw x a b t i),← mul_sum,norm_mul,turn_norm,one_mul]
  exact gaussAG hw hl h

def lossAG (W J L : ℕ) := (W:ℝ)+J*(8*W/(L:ℝ))

theorem feeAG {c u j e : ℕ} (s : ScaleAC R W L J c) (ru : R=2^u)
    (we : W=2^e) (lj : L=2^j) (pp : 0<P) (x : ℕ)
    (a b : ℤ) (t : ℝ) :
    ‖weightedAC J W (diffAC (R^42) P W c x) (phaseAG (R^42) W x a b t) -
      ∑ i ∈ range W, turnZ (phaseAG (R^42) W x a b t i)‖ ≤ J*(8*W/(L:ℝ)) := by
  have z := slope_seriesAC s ru we lj pp (le_refl W) x ({()} : Finset Unit)
    (fun _ => 1) (fun _ => a) (fun _ => b/((↑(R^42:ℕ):ℝ)*W)) (fun _ => t)
  simpa only [weightedAC,phaseAG,sum_singleton,norm_one,one_mul,sub_mul,sum_sub_distrib] using z

theorem totalAG {c u j e : ℕ} (s : ScaleAC R W L J c) (ru : R=2^u)
    (we : W=2^e) (lj : L=2^j) (pp : 0<P) (x : ℕ) :
    |massAC J W (diffAC (R^42) P W c x)-W| ≤ J*(8*W/(L:ℝ)) := by
  have z := feeAG s ru we lj pp x 0 0 0
  have one : turnZ 0 = 1 := by simpa using turn_int 0
  simp [phaseAG,polyAC,weightedAC,one,← Complex.ofReal_sum] at z
  rw [← Real.norm_eq_abs,← Complex.norm_real,Complex.ofReal_sub,Complex.ofReal_natCast]
  exact z

end Mid
end Cost
end
end AuxNiceness.C3

/- BoundAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def fitsAG (A W x T M : ℕ) (f : ℕ → ℝ) :=
  ∃ (a b : ℤ) (t : ℝ), f = phaseAG A W x a b t ∧
    ∀ d : ℕ, 0<d → d<T → cleanAG W M (d*a*A) (2*(d*a)*x+d*b)

def costAG (W J L M : ℕ) := (W:ℝ)/M+J*(8*W/(L:ℝ))

theorem smallAG {c u j e x : ℕ} (s : ScaleAC R W L J c) (ru : R=2^u)
    (we : W=2^e) (lj : L=2^j) (pp : 0<P) (mp : 0<M)
    {f : ℕ → ℝ} (h : fitsAG (R^42) W x T M f) :
    smallAC J W T (diffAC (R^42) P W c x) f (costAG W J L M) := by
  obtain ⟨a,b,t,rfl,h⟩ := h
  intro d dp dt
  have rp := s.aux.1
  have wp : 0<W := we.symm ▸ (by positivity : 0<(2:ℕ)^e)
  have z := phase_sumAG (by positivity : 0<R^42) wp mp (d*t) (h d dp dt)
  have y := feeAG s ru we lj pp x (d*a) (d*b) (d*t)
  have eq : (fun i => (d:ℝ)*phaseAG (R^42) W x a b t i) =
      phaseAG (R^42) W x (d*a) (d*b) (d*t) := by
    funext i;unfold phaseAG polyAC;push_cast;ring
  rw [eq]
  unfold costAG
  linarith [norm_sub_norm_le (weightedAC J W (diffAC (R^42) P W c x)
    (phaseAG (R^42) W x (d*a) (d*b) (d*t)))
    (∑ i ∈ range W, turnZ (phaseAG (R^42) W x (d*a) (d*b) (d*t) i))]

theorem cost_rateAG {c : ℕ} (s : ScaleAC R W L J c) :
    costAG W J L (R^300) ≤ 2*W/(R:ℝ)^300 := by
  have rp := s.aux.1
  have lp := lt_of_lt_of_le rp s.aux.2.1
  have e : J*8*R^300 ≤ L := by
    have z : 8≤R := by have := s.base;omega
    apply (Nat.mul_le_mul_right _ (Nat.mul_le_mul s.j z)).trans
    rw [show R^5*R*R^300 = R^306 by ring]
    exact s.le (by decide)
  have u : (J:ℝ)*8*R^300 ≤ L := by exact_mod_cast e
  unfold costAG
  rw [Nat.cast_pow,show 2*W/(R:ℝ)^300 = W/(R:ℝ)^300+W/(R:ℝ)^300 by ring]
  apply add_le_add le_rfl
  rw [← mul_div_assoc]
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  linarith [mul_le_mul_of_nonneg_right u (Nat.cast_nonneg (α:=ℝ) W)]

end Mid
end Cost
end
end AuxNiceness.C3

/- BadAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def clearAG (T : ℕ) (y : ℝ) := ∀ p : ℤ, 1 < 32*(T:ℝ)*|y-p|

theorem clear_dirAG {y : ℝ} (_ht : 0<T) (h : clearAG T y) (H : ℕ) :
    dirAC H y ≤ 160*T := by
  obtain ⟨p,hp⟩ := dir_nearAC H y
  have a := mul_le_mul_of_nonneg_left (h p).le
    (show 0≤dirAC H y from norm_nonneg _)
  linarith [mul_le_mul_of_nonneg_left hp (Nat.cast_nonneg (α:=ℝ) T)]

variable {ι : Type}

def badAG (W T : ℕ) (I : Finset ι) (f : ι → ℕ → ℝ) :=
  (range W).filter fun i => ¬ ∀ q ∈ I, clearAG T (f q i)

theorem bad_sumAG (tp : 0<T) (I : Finset ι) (f : ι → ℕ → ℝ)
    (x : ℕ → ℝ) {a : ℝ} (ha : 0≤a) (h : ∀ q ∈ I, smallAC J W T x (f q) a) :
    (∑ i ∈ badAG W T I f, fejAB J (x i)) ≤
      4*I.card*(massAC J W x+T*a)/T := by
  have z (i : ℕ) (hi : i ∈ badAG W T I f) :
      fejAB J (x i)*T ≤ ∑ q ∈ I, 4*(fejAB J (x i)*fejAB T (f q i)) := by
    have u := (mem_filter.mp hi).2
    unfold clearAG at u;push Not at u
    obtain ⟨q,hq,p,hp⟩ := u
    have e := nearAC tp (x:=f q i) ⟨p,hp⟩
    refine le_trans ?_ (single_le_sum (f:=fun q => 4*(fejAB J (x i)*fejAB T (f q i)))
      (fun q _ => mul_nonneg (by norm_num) (mul_nonneg (fej_posAB _ _) (fej_posAB _ _))) hq)
    linarith [mul_le_mul_of_nonneg_left e (fej_posAB J (x i))]
  apply (le_div_iff₀ (by positivity : (0:ℝ)<T)).mpr
  rw [sum_mul]
  refine (sum_le_sum z).trans ?_
  rw [sum_comm]
  have y (q) (hq : q ∈ I) :
      (∑ i ∈ badAG W T I f, 4*(fejAB J (x i)*fejAB T (f q i))) ≤
        4*(massAC J W x+T*a) := by
    rw [← mul_sum]
    apply mul_le_mul_of_nonneg_left _ (by norm_num)
    refine le_trans (sum_le_sum_of_subset_of_nonneg (filter_subset _ (range W))
      (fun _ _ _ => mul_nonneg (fej_posAB _ _) (fej_posAB _ _))) ?_
    have g := doubleAC (fun i => fejAB J (x i)) tp (f q) W ha (h q hq)
    unfold massAC;linarith [(abs_le.mp g).2]
  refine (sum_le_sum y).trans ?_
  rw [sum_const,nsmul_eq_mul];exact le_of_eq (by ring)

theorem outsideAG (I : Finset ι) (f : ι → ℕ → ℝ) {i : ℕ}
    (hi : i<W) (h : i ∉ badAG W T I f) (tp : 0<T) (q : ι) (hq : q ∈ I) (N : ℕ) :
    dirAC N (f q i) ≤ 160*T := by
  apply clear_dirAG tp
  by_contra u
  exact h (mem_filter.mpr ⟨mem_range.mpr hi,fun z => u (z q hq)⟩)

end Mid
end Cost
end
end AuxNiceness.C3

/- ArithmeticAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024

structure BaseAG (R W Q U : ℕ) : Prop where
  big : 36 ≤ R
  dy : ∃ k : ℕ, R = 2^k
  den : R^730 ∣ Q
  eq : U*Q = R^42*W
  up : 0<U
  wp : 0<W

theorem small_dvdAG {m : ℕ} {a : ℤ} (z : a ≠ 0) (h : |a| < (m:ℤ)) : ¬ (m:ℤ) ∣ a := by
  intro e
  have t := Int.le_of_dvd (abs_pos.mpr z) ((dvd_abs _ _).mpr e)
  exact (not_lt.mpr t) h

theorem BaseAG.qp {U : ℕ} (s : BaseAG R W Q U) : 0<Q := by
  have h := s.big
  have := s.wp
  have : 0<R := by omega
  have t : 0<U*Q := by rw [s.eq];positivity
  exact Nat.pos_of_mul_pos_left t

theorem BaseAG.clear {U : ℕ} (s : BaseAG R W Q U) {a : ℤ} :
    ((R:ℤ)^42*W ∣ a) ↔ ((U:ℤ)*Q ∣ a) := by
  rw [show (U:ℤ)*Q = (R:ℤ)^42*W by exact_mod_cast s.eq]

theorem scale_mulAG (hr : 36≤R) {d n : ℕ} (dp : 0<d) (du : d≤R^2)
    (np : 0<n) (nu : n≤(R^300)^2) :
    0 < 6*(d:ℤ)*(R:ℤ)^84*n ∧ 6*(d:ℤ)*R^84*n < (R:ℤ)^700 := by
  have hp : 0<R := by omega
  constructor
  · positivity
  have a : 6*d*R^84*n ≤ R*R^2*R^84*(R^300)^2 :=
    Nat.mul_le_mul (Nat.mul_le_mul_right _ (Nat.mul_le_mul (by omega) du)) nu
  rw [show R*R^2*R^84*(R^300)^2=R^687 by ring] at a
  exact_mod_cast a.trans_lt (Nat.pow_lt_pow_right (by omega : 1<R) (by decide : 687<700))

theorem tinyAG {r s C : ℤ} {U V : ℕ} (hr : 36≤R) (up : 0<U)
    (hu : |r|≤(R:ℤ)) (hv : |s|≤(R:ℤ)) (hc : 0<C) (hm : C<(R:ℤ)^700)
    (h : V ≤ U*R^10) :
    |C*(r*U+s*V)| < (U:ℤ)*R^730 := by
  have rp : 1<(R:ℤ) := by omega
  have a : |r*(U:ℤ)+s*V| ≤ (U:ℤ)*R^12 := by
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_mul,abs_of_nonneg (Int.natCast_nonneg U),abs_of_nonneg (Int.natCast_nonneg V)]
    have e := mul_le_mul_of_nonneg_left (show (V:ℤ)≤U*(R:ℤ)^10 by exact_mod_cast h) (by omega : (0:ℤ)≤R)
    have b := mul_le_mul_of_nonneg_left (pow_le_pow_right₀ rp.le (by decide : 1≤11)) (Int.natCast_nonneg U)
    have c := mul_le_mul_of_nonneg_right (by omega : (2:ℤ)≤R) (by positivity : (0:ℤ)≤U*(R:ℤ)^11)
    linarith [mul_le_mul_of_nonneg_right hu (Int.natCast_nonneg U),
      mul_le_mul_of_nonneg_right hv (Int.natCast_nonneg V)]
  rw [abs_mul,abs_of_pos hc]
  refine (mul_le_mul_of_nonneg_left a hc.le).trans_lt ?_
  have b := mul_lt_mul_of_pos_right hm (by positivity : (0:ℤ)<U*(R:ℤ)^12)
  have c := mul_le_mul_of_nonneg_left (pow_le_pow_right₀ rp.le (by decide : 712≤730)) (Int.natCast_nonneg U)
  linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- SeparateAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

def ratioAG (R U V : ℕ) := V ≤ U*R^10 ∨ U*R^10 ∣ V

theorem ratio_powAG {a b c : ℕ} (hr : R=2^a) (hu : U=2^b) (hv : V=2^c) :
    ratioAG R U V := by
  unfold ratioAG
  rw [hu,hv,hr,← pow_mul,← pow_add]
  rcases le_total c (b+a*10) with h|h
  · exact Or.inl (Nat.pow_le_pow_right (by decide) h)
  exact Or.inr (pow_dvd_pow _ h)

theorem separateAG (s : BaseAG R W Q U) {r j C : ℤ} (v : V ≤ U*R^10 ∨ (U*R^10 ∣ V ∧ r≠0)) (hr : |r|≤(R:ℤ)) (hj : |j|≤(R:ℤ))
    (hc : 0<C) (hm : C<(R:ℤ)^700) (z : r*U+j*V ≠ 0) :
    ¬ (R:ℤ)^42*W ∣ C*(r*U+j*V) := by
  rw [s.clear]
  intro h
  have up := s.up
  have e := s.big
  have rp : 1<(R:ℤ) := by omega
  have den : (R:ℤ)^730 ∣ Q := by exact_mod_cast s.den
  rcases v with v|⟨⟨d,vd⟩,zr⟩
  · have l := tinyAG e up hr hj hc hm v
    have u : ((U*R^730:ℕ):ℤ) ∣ C*(r*U+j*V) := by
      push_cast;exact dvd_trans (mul_dvd_mul_left _ den) h
    exact small_dvdAG (mul_ne_zero hc.ne' z) (by push_cast;exact l) u
  rw [vd,show r*(U:ℤ)+j*↑(U*R^10*d) = (U:ℤ)*(r+j*R^10*d) by push_cast;ring,
    mul_left_comm C] at h
  have t := (mul_dvd_mul_iff_left (by positivity : (U:ℤ)≠0)).mp h
  have u := dvd_trans (pow_dvd_pow (R:ℤ) (by decide : 700+10≤730)) (dvd_trans den t)
  obtain ⟨k,hk⟩ := s.dy
  have q : (R:ℤ)^700 ∣ C ∨ (R:ℤ)^10 ∣ r+j*R^10*d := by
    rw [hk] at u ⊢
    push_cast at u ⊢
    rw [← pow_mul,show k*710=k*700+k*10 by ring] at u
    rw [← pow_mul,← pow_mul]
    simpa only [pow_mul] using dyadic_split (k*700) (k*10) _ _ u
  rcases q with q|q
  · exact (not_lt.mpr (Int.le_of_dvd hc q)) hm
  have b : (R:ℤ)^10 ∣ r := by
    simpa using Int.dvd_sub q (dvd_mul_of_dvd_left (dvd_mul_left ((R:ℤ)^10) j) d)
  have y := Int.le_of_dvd (abs_pos.mpr zr) ((dvd_abs _ _).mpr b)
  have g := pow_lt_pow_right₀ rp (by decide : 1<10)
  rw [pow_one] at g
  exact (not_lt.mpr (y.trans hr)) g

end Mid
end Cost
end
end AuxNiceness.C3

/- CoeffAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

theorem quadAG (s : BaseAG R W Q U) {r j : ℤ}
    (hv : V ≤ U*R^10 ∨ (U*R^10 ∣ V ∧ r≠0)) (hr : |r|≤(R:ℤ)) (hj : |j|≤(R:ℤ))
    (z : r*U+j*V ≠ 0) {d : ℕ} (dp : 0<d) (du : d≤R^2) (b : ℤ) :
    cleanAG W (R^300) (d*(3*(r*U+j*V))*(R^42:ℕ)) b := by
  left;intro n np nu h
  obtain ⟨p,m⟩ := scale_mulAG s.big dp du np nu
  apply separateAG s hv hr hj p m z
  convert mul_dvd_mul_left ((R:ℤ)^42) h using 1
  push_cast;ring

theorem linearAG (s : BaseAG R W Q U) {r v : ℤ} (hr : |r|≤(R:ℤ)) (hv : |v|≤(R:ℤ))
    (rp : r≠0) (vp : v≠0) {d : ℕ} (dp : 0<d) (du : d≤R^2) :
    ¬ (W:ℤ) ∣ d*(-6*r*U*v) := by
  intro h
  have up := s.up
  have e := s.big
  have hp : 0<R := by omega
  have a := mul_dvd_mul_left ((R:ℤ)^42) h
  rw [s.clear,show (R:ℤ)^42*(d*(-6*r*U*v)) = U*(-6*(d:ℤ)*r*v*R^42) by ring] at a
  have b := (mul_dvd_mul_iff_left (by positivity : (U:ℤ)≠0)).mp a
  have hu := dvd_trans (show (R:ℤ)^730 ∣ Q by exact_mod_cast s.den) b
  have z : -6*(d:ℤ)*r*v*R^42 ≠ 0 := by
    apply mul_ne_zero (mul_ne_zero (mul_ne_zero (by positivity) rp) vp) (by positivity)
  have w := Int.le_of_dvd (abs_pos.mpr z) ((dvd_abs _ _).mpr hu)
  simp only [abs_mul,abs_neg,abs_of_nonneg (Int.natCast_nonneg _),abs_pow] at w
  norm_num at w
  have t : (6:ℤ)*d*|r| *|v| *R^42 ≤ (R:ℤ)*R^2*R*R*R^42 := by
    gcongr <;> first | omega | exact_mod_cast du
  have g := pow_lt_pow_right₀ (by omega : (1:ℤ)<R) (by decide : 47<730)
  linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- SlopeAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

def cubeAG (A W x U : ℕ) (v : ℤ) (i : ℕ) :=
  3*(U:ℝ)*((A:ℝ)*i+x+v)^2/(A*W:ℝ)

def squareAG (A W x V : ℕ) (v : ℤ) (i : ℕ) :=
  2*(V:ℝ)*((A:ℝ)*i+x+v)/(A*W:ℝ)

def mixAG (f g : ℕ → ℝ) (r j : ℤ) (i : ℕ) := r*f i+j*g i

theorem cube_fitAG (s : BaseAG R W Q U) {r j y : ℤ}
    (hv : V ≤ U*R^10 ∨ (U*R^10 ∣ V ∧ r≠0)) (hr : |r|≤(R:ℤ)) (hj : |j|≤(R:ℤ))
    (hz : r*U+j*V = 0 → r≠0 ∧ ∃ v : ℤ, v ≠ 0 ∧ |v| ≤ (R:ℤ) ∧ (W:ℤ) ∣ V*(y-v))
    (x : ℕ) (ht : T ≤ R^2) :
    fitsAG (R^42) W x T (R^300)
      (mixAG (cubeAG (R^42) W x U 0) (cubeAG (R^42) W x V y) r j) := by
  refine ⟨3*(r*U+j*V),6*j*V*y,3*j*V*(y:ℝ)^2/((R:ℝ)^42*W),?_,?_⟩
  · funext i
    unfold mixAG cubeAG phaseAG polyAC;push_cast;ring
  intro d dp du
  by_cases h : r*U+j*V=0
  · obtain ⟨rp,v,vp,vb,dv⟩ := hz h
    rw [h];simp only [mul_zero,zero_mul,zero_add]
    right;refine ⟨dvd_zero _,?_⟩
    intro e
    apply linearAG s hr vb rp vp dp (du.le.trans ht)
    have z := Int.dvd_sub e (dvd_mul_of_dvd_right dv (6*(d:ℤ)*j))
    convert z using 1
    linear_combination -6*(d:ℤ)*v*h
  exact quadAG s hv hr hj h dp (du.le.trans ht) _

theorem square_fitAG (s : BaseAG R W Q U) {r : ℤ} (hr : |r|≤(R:ℤ)) (rp : r≠0)
    (j y : ℤ) (x : ℕ) (ht : T ≤ R^2) :
    fitsAG (R^42) W x T (R^300)
      (mixAG (cubeAG (R^42) W x U 0) (squareAG (R^42) W x V y) r j) := by
  refine ⟨3*(r*U+0*U),2*j*V,2*j*V*(y:ℝ)/((R:ℝ)^42*W),?_,?_⟩
  · funext i
    unfold mixAG cubeAG squareAG phaseAG polyAC;push_cast;ring
  intro d dp du
  have up := s.up
  have rp' : 0<R := by have := s.big;omega
  exact quadAG s (Or.inl (Nat.le_mul_of_pos_right _ (by positivity))) hr
    (by simp : |(0:ℤ)| ≤ R) (by simp [rp,up.ne']) dp (du.le.trans ht) _

end Mid
end Cost
end
end AuxNiceness.C3

/- FamilyAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

abbrev KeyAG := (ℕ → ℝ) × ℤ × ℤ

def axisAG (B : ℕ) := Icc (-(B:ℤ)) (B:ℤ)

def readAG (f : ℕ → ℝ) (p : KeyAG) := mixAG f p.1 p.2.1 p.2.2

def familyAG (A W x T M B : ℕ) (f : ℕ → ℝ) (I : Finset (ℕ → ℝ)) :=
  (I ×ˢ (axisAG B ×ˢ axisAG B)).filter (fun p => fitsAG A W x T M (readAG f p))

theorem family_cardAG (A W x T M B : ℕ) (f : ℕ → ℝ) (I : Finset (ℕ → ℝ)) :
    (familyAG A W x T M B f I).card ≤ I.card*(2*B+1)^2 := by
  have z : (axisAG B).card = 2*B+1 := by rw [axisAG,Int.card_Icc];omega
  unfold familyAG
  refine (card_filter_le _ _).trans ?_
  rw [card_product,card_product,z,pow_two]

def protectedAG (A W x T M B : ℕ) (f : ℕ → ℝ) (I : Finset (ℕ → ℝ)) (i : ℕ) :=
  ∀ g ∈ I, ∀ r j : ℤ, r.natAbs ≤ B → j.natAbs ≤ B →
    fitsAG A W x T M (mixAG f g r j) →
    ∀ n : ℕ, dirAC n (r*f i+j*g i) ≤ 160*T

def exceptAG (A W x T M B : ℕ) (f : ℕ → ℝ) (I : Finset (ℕ → ℝ)) :=
  badAG W T (familyAG A W x T M B f I) (readAG f)

theorem simultaneousAG {x i : ℕ} {I : Finset (ℕ → ℝ)} {f : ℕ → ℝ}
    (hi : i<W) (h : i ∉ exceptAG A W x T M B f I) (tp : 0<T) :
    protectedAG A W x T M B f I i := by
  intro g hg r j hr hj hf n
  apply outsideAG _ _ hi h tp (g,r,j) _ n
  exact mem_filter.mpr ⟨mem_product.mpr ⟨hg,mem_product.mpr
    ⟨mem_Icc.mpr (by dsimp;omega),mem_Icc.mpr (by dsimp;omega)⟩⟩,hf⟩

theorem exceptionalAG {c u j e : ℕ} (s : ScaleAC R W L J c) (ru : R=2^u)
    (we : W=2^e) (lj : L=2^j) (pp : 0<P) (x : ℕ) (tp : 0<T)
    (ht : T≤R^2) (B : ℕ) (f : ℕ → ℝ) (I : Finset (ℕ → ℝ)) :
    (∑ i ∈ exceptAG (R^42) W x T (R^300) B f I, fejAB J (diffAC (R^42) P W c x i)) ≤
      20*I.card*(2*(B:ℝ)+1)^2*W/T := by
  have rp := s.aux.1
  let F := familyAG (R^42) W x T (R^300) B f I
  let y := diffAC (R^42) P W c x
  have z := bad_sumAG (W:=W) (J:=J) tp F (readAG f) y
    (by unfold costAG;positivity : 0≤costAG W J L (R^300))
    (fun q hq => smallAG s ru we lj pp (by positivity) (mem_filter.mp hq).2)
  have a := cost_rateAG s
  have b := (abs_le.mp (totalAG s ru we lj pp x)).2
  have u : T ≤ R^300 := ht.trans (Nat.pow_le_pow_right rp (by decide))
  have tu : (T:ℝ) ≤ (R:ℝ)^300 := by exact_mod_cast u
  have q : T*costAG W J L (R^300) ≤ 2*(W:ℝ) := by
    apply (mul_le_mul_of_nonneg_left a (Nat.cast_nonneg _)).trans
    rw [← mul_div_assoc]
    apply (div_le_iff₀ (by positivity : (0:ℝ)<R^300)).mpr
    linarith [mul_le_mul_of_nonneg_right tu (Nat.cast_nonneg (α:=ℝ) W)]
  have m : massAC J W y+T*costAG W J L (R^300) ≤ 5*W := by
    have ac : 0 ≤ costAG W J L (R^300) := by unfold costAG;positivity
    have c1 := le_mul_of_one_le_left ac (by exact_mod_cast tp : (1:ℝ)≤T)
    unfold costAG at c1 q ⊢
    unfold y
    linarith [show (0:ℝ) ≤ W/((R^300:ℕ):ℝ) by positivity]
  have fc : (F.card:ℝ) ≤ I.card*(2*(B:ℝ)+1)^2 := by exact_mod_cast family_cardAG (R^42) W x T (R^300) B f I
  refine z.trans (div_le_div_of_nonneg_right ?_ (by positivity))
  linarith [mul_le_mul_of_nonneg_left m (Nat.cast_nonneg (α:=ℝ) F.card),
    mul_le_mul_of_nonneg_right fc (Nat.cast_nonneg (α:=ℝ) W)]

end Mid
end Cost
end
end AuxNiceness.C3

/- SceneAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

variable {x i : ℕ} {I : Finset (ℕ → ℝ)}

structure SceneAG (R W Q U x T S H i : ℕ) (I : Finset (ℕ → ℝ)) : Prop where
  base : BaseAG R W Q U
  limit : S^10 ≤ R
  degree : T ≤ R^2
  enough : 160*T*S^20 ≤ H
  sp : 0<S
  ok : protectedAG (R^42) W x T (R^300) (S^10) (cubeAG (R^42) W x U 0) I i

theorem sizeAG {r : ℤ} (h : r.natAbs ≤ S^10) (l : S^10 ≤ R) : |r| ≤ (R:ℤ) := by
  rw [← Int.natCast_natAbs];exact_mod_cast h.trans l

theorem SceneAG.mode (s : SceneAG R W Q U x T S H i I) {g : ℕ → ℝ} (hg : g ∈ I)
    {ex : ℤ → ℤ → Prop}
    (h : ∀ r j : ℤ, r≠0 → |r|≤(R:ℤ) → |j|≤(R:ℤ) → ¬ ex r j →
      fitsAG (R^42) W x T (R^300) (mixAG (cubeAG (R^42) W x U 0) g r j)) :
    modesAF H S (cubeAG (R^42) W x U 0 i) (g i) ex := by
  intro r j rp hr hj he
  refine (s.ok g hg r j hr hj (h r j rp (sizeAG hr s.limit) (sizeAG hj s.limit) he) H).trans ?_
  have := s.sp
  apply (le_div_iff₀ (by positivity : (0:ℝ)<S^20)).mpr
  exact_mod_cast s.enough

theorem SceneAG.paired (s : SceneAG R W Q U x T S H i I) {v : ℤ}
    (vp : v≠0) (vb : |v|≤(R:ℤ)) (hg : cubeAG (R^42) W x U v ∈ I)
    {r j : ℤ} (hr : r.natAbs ≤ S^10) (hj : j.natAbs ≤ S^10) (hz : r≠0 ∨ j≠0)
    (N : ℕ) :
    dirAC N (r*cubeAG (R^42) W x U 0 i+j*cubeAG (R^42) W x U v i) ≤ 160*T := by
  have rp : 0<R := by have := s.base.big;omega
  apply s.ok _ hg _ _ hr hj _ N
  apply cube_fitAG s.base (Or.inl (Nat.le_mul_of_pos_right U (by positivity)))
    (sizeAG hr s.limit) (sizeAG hj s.limit) _ x s.degree
  intro e
  refine ⟨?_,v,vp,vb,by simp⟩
  intro z
  have u := s.base.up
  simp [z,u.ne'] at e
  exact hz.elim (fun h => h z) (fun h => h e)

theorem SceneAG.square (s : SceneAG R W Q U x T S H i I) {y : ℤ}
    (h : squareAG (R^42) W x V y ∈ I) :
    alternativesAF H S K D (cubeAG (R^42) W x U 0 i) (squareAG (R^42) W x V y i) := by
  left;apply s.mode h
  exact fun _ j rp hr _ _ => square_fitAG s.base hr rp j y x s.degree

theorem SceneAG.cross (s : SceneAG R W Q U x T S H i I) {y v : ℤ}
    (h : cubeAG (R^42) W x V y ∈ I) (a : ratioAG R U V)
    (vp : v≠0) (vb : |v|≤(R:ℤ)) (hd : (W:ℤ) ∣ V*(y-v)) :
    alternativesAF H S K D (cubeAG (R^42) W x U 0 i) (cubeAG (R^42) W x V y i) := by
  left;apply s.mode h
  intro r j rp hr hj _
  exact cube_fitAG s.base (a.imp_right (fun q => ⟨q,rp⟩)) hr hj
    (fun _ => ⟨rp,v,vp,vb,hd⟩) x s.degree

end Mid
end Cost
end
end AuxNiceness.C3

/- AdjacentAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

variable {x i : ℕ} {I : Finset (ℕ → ℝ)}

theorem SceneAG.far (s : SceneAG R W Q U x T S H i I) {y : ℤ}
    (h : cubeAG (R^42) W x V y ∈ I) (a : R*V<U) :
    alternativesAF H S K D (cubeAG (R^42) W x U 0 i) (cubeAG (R^42) W x V y i) := by
  left;apply s.mode h
  intro r j rp hr hj _
  have l : 0<R := by have := s.base.big;omega
  have b : V ≤ U*R^10 := (Nat.le_mul_of_pos_left V l).trans
    (a.le.trans (Nat.le_mul_of_pos_right U (by positivity)))
  apply cube_fitAG s.base (Or.inl b) hr hj _ x s.degree
  intro z
  have e := congrArg abs (show r*(U:ℤ) = -(j*V) by linarith)
  rw [abs_neg,abs_mul,abs_mul,abs_of_nonneg (Int.natCast_nonneg U),
    abs_of_nonneg (Int.natCast_nonneg V)] at e
  have p : (1:ℤ) ≤ |r| := by have := abs_pos.mpr rp;omega
  exfalso
  linarith [mul_le_mul_of_nonneg_right p (Int.natCast_nonneg U),
    mul_le_mul_of_nonneg_right hj (Int.natCast_nonneg V),show (R:ℤ)*V<U by exact_mod_cast a]

theorem SceneAG.lower (s : SceneAG R W Q U x T S H i I) {y : ℤ} {d : ℕ}
    (h : cubeAG (R^42) W x V y ∈ I) (a : ratioAG R U V) (vd : V=U*d) (kd : K ∣ d) :
    alternativesAF H S K D (cubeAG (R^42) W x U 0 i) (cubeAG (R^42) W x V y i) := by
  refine Or.inr (Or.inl ⟨d,kd,s.mode h ?_⟩)
  intro r j rp hr hj ne
  apply cube_fitAG s.base (a.imp_right (fun q => ⟨q,rp⟩)) hr hj _ x s.degree
  intro z
  exfalso;apply ne
  have up := s.base.up
  apply mul_right_cancel₀ (by positivity : (U:ℤ) ≠ 0)
  rw [vd] at z;push_cast at z;linarith

theorem upper_relationAG (s : BaseAG R W Q U) {y : ℤ} {d : ℕ} (ud : U=V*d)
    (hy : (R:ℤ)^42*W ∣ U*y) (x i : ℕ) :
    ∃ n : ℤ, cubeAG (R^42) W x U 0 i = d*cubeAG (R^42) W x V y i+n := by
  obtain ⟨m,hm⟩ := hy
  refine ⟨-3*m*(2*((R:ℤ)^42*i+x)+y),?_⟩
  have rp : 0<R := by have := s.big;omega
  have wp := s.wp
  rw [ud] at hm ⊢
  have z : (V:ℝ)*d*y = R^42*(W:ℝ)*m := by exact_mod_cast hm
  unfold cubeAG
  push_cast;field_simp
  linear_combination -1*(2*((R:ℝ)^42*i+x)+y)*z

theorem SceneAG.upper (s : SceneAG R W Q U x T S H i I) {y : ℤ} {d : ℕ}
    (h : cubeAG (R^42) W x V y ∈ I) (ud : U=V*d) (dd : D≤d)
    (hy : (R:ℤ)^42*W ∣ U*y) :
    alternativesAF H S K D (cubeAG (R^42) W x U 0 i) (cubeAG (R^42) W x V y i) := by
  refine Or.inr (Or.inr ⟨d,dd,upper_relationAG s.base ud hy x i,s.mode h ?_⟩)
  intro r j rp hr hj ne
  have up := s.base.up
  have vp : 0<V := Nat.pos_of_mul_pos_right (ud ▸ up : 0<V*d)
  have dp : 0<d := Nat.pos_of_mul_pos_left (ud ▸ up : 0<V*d)
  have l : 0<R := by have := s.base.big;omega
  have b : V ≤ U*R^10 := (Nat.le_mul_of_pos_right V dp).trans
    (ud.ge.trans (Nat.le_mul_of_pos_right U (by positivity)))
  apply cube_fitAG s.base (Or.inl b) hr hj _ x s.degree
  intro z
  exfalso;apply ne
  apply mul_right_cancel₀ (by positivity : (V:ℤ) ≠ 0)
  rw [ud] at z;push_cast at z;linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- SlotAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable {w : ℕ → ℝ} {n : ℕ → ℕ} {a : ℝ}
def slotLossAG (M H R : ℕ) (a m : ℝ) :=
  a + (2*R/(M:ℝ)+48*M/(R*(H:ℝ)))*m
theorem cover_sumAG (hp : 0<H) (hu : H ≤ M) (rp : 0<R) (ha : 0≤a)
    (hw : ∀ i, 0≤w i) (h : ∀ j : ℕ, (∑ i ∈ range K, w i*weight M H j (n i/(M:ℝ))) ≤
      (∑ i ∈ range K, w i)/M+a/M)
    (hn : ∀ i, n i<M) (I U : Finset ℕ) (hi : I ⊆ range K) (hs : U ⊆ range M)
    (l : ℕ) (hc : U.card ≤ l+2*R)
    (ht : ∀ i ∈ I, ∀ j<M, min j (M-j) ≤ R → (n i+j)%M ∈ U) :
    ∑ i ∈ I, w i ≤ l/(M:ℝ)*(∑ i ∈ range K, w i)+slotLossAG M H R a ((∑ i ∈ range K, w i)) := by
  have mp := hp.trans_le hu
  let t := 48*(M:ℝ)/(R*H)
  let b := fun i j => weight M H j (n i/(M:ℝ))
  have c (i) (hi' : i ∈ I) :
      w i ≤ (∑ j ∈ U, w i*b i j)+t*w i := by
    rw [← mul_sum,mul_comm t,← mul_add]
    exact le_mul_of_one_le_right (hw _) (cover_boundAC hp hu rp (hn i) hs (ht i hi'))
  apply (sum_le_sum c).trans
  have v : 0 ≤ t := by unfold t;positivity
  apply (sum_le_sum_of_subset_of_nonneg hi (fun i _ _ => add_nonneg
    (sum_nonneg (fun j _ => mul_nonneg (hw _) (by unfold b weight;positivity)))
    (mul_nonneg v (hw _)))).trans
  rw [sum_add_distrib,sum_comm,← mul_sum]
  let m := (∑ i ∈ range K, w i)
  have z : 0≤m := sum_nonneg fun _ _ => hw _
  have d (j : ℕ) (_ : j ∈ U) : ∑ i ∈ range K, w i*b i j ≤ m/M+a/M := by
    exact h j
  apply (add_le_add (sum_le_sum d) le_rfl).trans
  rw [sum_const,nsmul_eq_mul,mul_add]
  have h₁ : (U.card:ℝ) ≤ l+2*(R:ℝ) := by exact_mod_cast hc
  have h₂ : (U.card:ℝ) ≤ M := by exact_mod_cast ((card_le_card hs).trans (card_range _).le)
  apply (add_le_add (add_le_add (mul_le_mul_of_nonneg_right h₁ (by positivity : 0 ≤ m/M))
    (mul_le_mul_of_nonneg_right h₂ (by positivity : 0 ≤ a/M))) le_rfl).trans
  change (l+2*(R:ℝ))*(m/M)+M*(a/M)+t*m ≤ l/(M:ℝ)*m+slotLossAG M H R a m
  exact le_of_eq (by unfold slotLossAG t;field_simp;ring)

def prefixAG (K : ℕ) (w : ℕ → ℝ) (n : ℕ → ℕ) (l : ℕ) :=
  ∑ i ∈ (range K).filter (fun i => n i<l), w i

theorem prefix_boundAG (hp : 0<H) (hu : H ≤ M) (rp : 0<R) (ha : 0≤a)
    (hw : ∀ i, 0≤w i) (h : ∀ j : ℕ, (∑ i ∈ range K, w i*weight M H j (n i/(M:ℝ))) ≤
      (∑ i ∈ range K, w i)/M+a/M)
    (hn : ∀ i, n i<M) (l : ℕ) (hl : l≤M) :
    |prefixAG K w n l-l/(M:ℝ)*(∑ i ∈ range K, w i)| ≤ slotLossAG M H R a ((∑ i ∈ range K, w i)) := by
  have hm := hp.trans_le hu
  have a₁ : prefixAG K w n l ≤ l/(M:ℝ)*(∑ i ∈ range K, w i)+slotLossAG M H R a ((∑ i ∈ range K, w i)) := by
    obtain ⟨hs,hc⟩ := cover_propsAC M (l+R) (M-R)
    apply cover_sumAG hp hu rp ha hw h hn _ _ (filter_subset _ _) hs l (by omega)
    intro i hi j hj hv
    have := (mem_filter.mp hi).2
    have nh := hn i
    rw [wrapAC (hn i) hj]
    simp only [coverAC,mem_union,mem_range,mem_Ico]
    split <;> omega
  obtain ⟨hs,hc⟩ := cover_propsAC M R (l-R)
  let I := (range K).filter (fun i => ¬ n i<l)
  have a₂ := cover_sumAG hp hu rp ha hw h hn I _ (filter_subset _ _) hs (M-l) (by omega) (by
    intro i hi j hj hv
    have := (mem_filter.mp hi).2
    have nh := hn i
    rw [wrapAC (hn i) hj]
    simp only [coverAC,mem_union,mem_range,mem_Ico]
    split <;> omega)
  have e : prefixAG K w n l + ∑ i ∈ I, w i = (∑ i ∈ range K, w i) :=
    sum_filter_add_sum_filter_not _ _ _
  rw [Nat.cast_sub hl,sub_div,div_self (by positivity)] at a₂
  exact abs_le.mpr (by constructor <;> linarith)


end Mid
end Cost
end
end AuxNiceness.C3

/- JointAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def jointAG (K M H : ℕ) (n m : ℕ → ℕ) (E : ℝ) :=
  ∀ r s : ℤ, |r| < H → |s| < H → r≠0 ∨ s≠0 →
    ‖∑ i ∈ range K, turnZ (r*(n i/(M:ℝ))+s*(m i/(M:ℝ)))‖ ≤ E

variable {n m : ℕ → ℕ} {E : ℝ}

theorem joint_shiftAG (h : jointAG K M H n m E) (r s : ℤ) (hr : |r| < H)
    (hs : |s| < H) (z : r≠0 ∨ s≠0) (t : ℝ) :
    ‖∑ i ∈ range K, turnZ (r*(n i/(M:ℝ)-t)+s*(m i/(M:ℝ)))‖ ≤ E := by
  have e (x y : ℝ) : (r:ℝ)*(x-t)+s*y = (r*x+s*y)+ -(r*t) := by ring
  simp only [e,turn_add,← sum_mul,norm_mul,turn_norm,mul_one]
  simpa only [turn_add] using h r s hr hs z

theorem joint_massAG (h : jointAG K M H n m E) (hp : 0<H) (he : 0≤E) (t : ℝ) :
    |massAC H K (fun i => n i/(M:ℝ)-t)-K| ≤ H*E := by
  have a := transferAC hp K (fun i => n i/(M:ℝ)-t) (fun _ => 0) (K:ℂ) (a:=E) (by
    intro r hr
    by_cases z : r=0
    · subst r;simp [turnZ,he]
    simpa [z] using joint_shiftAG h r 0 hr (by simp [hp]) (Or.inl z) t)
  rw [← Real.norm_eq_abs,← Complex.norm_real,Complex.ofReal_sub,Complex.ofReal_natCast]
  simpa [massAC,weightedAC,turnZ,← Complex.ofReal_sum] using a

theorem joint_sliceAG (h : jointAG K M H n m E) (hp : 0<H) (t : ℝ) :
    smallAC H K H (fun i => n i/(M:ℝ)-t) (fun i => m i/(M:ℝ)) (H*E) := by
  intro d dp du
  have a := transferAC hp K (fun i => n i/(M:ℝ)-t) (fun i => d*(m i/(M:ℝ))) 0 (a:=E) (by
    intro r hr
    simpa using joint_shiftAG h r d hr (by simpa using du) (Or.inr (by omega)) t)
  simpa using a

def stripAG (K M H R : ℕ) (E : ℝ) := H*E+errorAC M H R (H*E) (K+H*E)

theorem strip_boundAG (h : jointAG K M H n m E) (hp : 0<H) (hu : H≤M) (rp : 0<R)
    (he : 0≤E) (hm : ∀ i, m i<M) (t : ℝ) (l : ℕ) (hl : l≤M) :
    |(∑ i ∈ (range K).filter (fun i => l ≤ m i), fejAB H (n i/(M:ℝ)-t))-
      (1-l/(M:ℝ))*K| ≤ stripAG K M H R E := by
  let x := fun i => n i/(M:ℝ)-t
  have z := abs_le.mp (joint_massAG h hp he t)
  have a := abs_le.mp (prefix_boundAC hp hu rp (by positivity) (joint_sliceAG h hp t) hm l hl)
  have b : prefixAC H K x m l + (∑ i ∈ (range K).filter (fun i => l ≤ m i), fejAB H (x i)) =
      massAC H K x := by
    simp only [prefixAC,massAC,sum_filter,← sum_add_distrib]
    apply sum_congr rfl;intro i _;split_ifs <;> first | omega | simp_all
  have mp := hp.trans_le hu
  have v : 0 ≤ 1-l/(M:ℝ) := sub_nonneg.mpr ((div_le_one (by positivity)).mpr (by exact_mod_cast hl))
  have c : errorAC M H R (H*E) (massAC H K x) ≤ errorAC M H R (H*E) (K+H*E) := by
    unfold errorAC
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_left (by unfold x;linarith) (by positivity))
  have y := mul_le_mul_of_nonneg_left z.1 v
  have w := mul_le_mul_of_nonneg_left z.2 v
  unfold stripAG;unfold x at b c
  apply abs_le.mpr;constructor <;> linarith [show 0≤l/(M:ℝ)*(H*E) by positivity]

end Mid
end Cost
end
end AuxNiceness.C3

/- TailAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable {n m : ℕ → ℕ} {E : ℝ}

def bitAG (m : ℕ → ℕ) (l i : ℕ) : ℝ := if l ≤ m i then 1 else 0
theorem bit_posAG (m : ℕ → ℕ) (l i : ℕ) : 0 ≤ bitAG m l i := by unfold bitAG;split <;> simp

theorem marginalAG (h : jointAG K M H n m E) (hp : 0<H) (hu : H≤M) (rp : 0<R)
    (he : 0≤E) (hm : ∀ i, m i<M) (l : ℕ) (hl : l≤M) :
    |(∑ i ∈ range K, bitAG m l i)-(1-l/(M:ℝ))*K| ≤ errorAC M H R E K := by
  have y : smallAC 1 K H (fun _ => 0) (fun i => m i/(M:ℝ)) E := by
    intro d dp du
    have a : fejAB 1 0 = 1 := by simp [fejAB,turnZ]
    simpa [weightedAC,a] using h 0 d (by simp [hp]) (by simpa using du) (Or.inr (by omega))
  have z := prefix_boundAC hp hu rp he y hm l hl
  have a : fejAB 1 0 = 1 := by simp [fejAB,turnZ]
  have b : prefixAC 1 K (fun _ => 0) m l + (∑ i ∈ range K, bitAG m l i) = K := by
    rw [show (K:ℝ) = ∑ _i ∈ range K, (1:ℝ) by simp]
    rw [prefixAC,sum_filter,← sum_add_distrib]
    apply sum_congr rfl;intro i _
    simp only [bitAG,a];split_ifs <;> first | omega | simp
  have u : massAC 1 K (fun _ => 0) = K := by simp [massAC,a]
  rw [u] at z
  apply abs_le.mpr;constructor <;> linarith [abs_le.mp z]

def rectLossAG (K M H R : ℕ) (E : ℝ) :=
  slotLossAG M H R (stripAG K M H R E+errorAC M H R E K) K + errorAC M H R E K

theorem tail_pairAG (h : jointAG K M H n m E) (hp : 0<H) (hu : H≤M) (rp : 0<R)
    (he : 0≤E) (hn : ∀ i, n i<M) (hm : ∀ i, m i<M) (k l : ℕ) (hk : k≤M) (hl : l≤M) :
    |(∑ i ∈ range K, bitAG n k i*bitAG m l i)-(1-k/(M:ℝ))*(1-l/(M:ℝ))*K| ≤
      rectLossAG K M H R E := by
  let w := bitAG m l
  let Z := ∑ i ∈ range K, w i
  let a := stripAG K M H R E+errorAC M H R E K
  have mp := hp.trans_le hu
  have t : |Z-(1-l/(M:ℝ))*K| ≤ errorAC M H R E K := marginalAG h hp hu rp he hm l hl
  have slot (j : ℕ) : (∑ i ∈ range K, w i*weight M H j (n i/(M:ℝ))) ≤ Z/M+a/M := by
    have e (i) : weight M H j (n i/(M:ℝ)) = fejAB H (n i/(M:ℝ)-j/(M:ℝ))/M := by
      rw [← evenAC,neg_sub,fejAB,weight,ray];ring
    simp only [e,← mul_div_assoc]
    simp only [div_eq_mul_inv,← sum_mul,← add_mul]
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    have z := (abs_le.mp (strip_boundAG h hp hu rp he hm (j/(M:ℝ)) l hl)).2
    rw [sum_filter] at z
    simp only [div_eq_mul_inv] at z t
    simp only [w,bitAG,ite_mul,one_mul,zero_mul]
    unfold a;linarith [(abs_le.mp t).1]
  have ap : 0 ≤ a := by unfold a stripAG errorAC;positivity
  have u := abs_le.mp (prefix_boundAG hp hu rp ap (bit_posAG m l) slot hn k hk)
  have b : prefixAG K w n k + (∑ i ∈ range K, bitAG n k i*bitAG m l i) = Z := by
    unfold Z prefixAG
    rw [sum_filter,← sum_add_distrib]
    apply sum_congr rfl;intro i _
    unfold w bitAG;split_ifs <;> first | omega | norm_num
  have zu : Z ≤ K := by
    have e := sum_le_sum (s:=range K) (fun i _ => (show w i ≤ 1 by unfold w bitAG;split <;> simp))
    simpa using e
  have y : slotLossAG M H R a Z ≤ slotLossAG M H R a K := by
    unfold slotLossAG;gcongr
  have v : 0 ≤ 1-k/(M:ℝ) := sub_nonneg.mpr ((div_le_one (by positivity)).mpr (by exact_mod_cast hk))
  have g := mul_le_mul_of_nonneg_left (abs_le.mp t).1 v
  have f := mul_le_mul_of_nonneg_left (abs_le.mp t).2 v
  have r : 0≤k/(M:ℝ)*errorAC M H R E K := by unfold errorAC;positivity
  change _ ≤ slotLossAG M H R a K + errorAC M H R E K
  unfold Z w at *
  apply abs_le.mpr;constructor <;> linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- DiscAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable [NeZero M]

def startAG (M i : ℕ) := if i=M then 0 else i+1

theorem start_leAG {i : ℕ} (h : i ∈ (cyclicAE M).I) : startAG M i ≤ M := by
  simp only [CycleAE.I,mem_insert,mem_range,ZMod.card] at h
  unfold startAG;split <;> omega

theorem bit_tailAG (i : ℕ) (x : ZMod M) :
    (cyclicAE M).tail i x = ((if startAG M i ≤ x.val then 1 else 0 : ℝ):ℂ) := by
  simp only [CycleAE.tail,cyclicAE,ZMod.card,startAG]
  split_ifs <;> first | omega | simp

theorem mean_tailAG {i : ℕ} (h : i ∈ (cyclicAE M).I) :
    meanAE ((cyclicAE M).tail i) = ((1-startAG M i/(M:ℝ):ℝ):ℂ) := by
  have mp := NeZero.pos M
  let k := startAG M i
  have hk : k≤M := start_leAG h
  let f (x : ZMod M) : ℝ := if k≤x.val then 1 else 0
  have e : (∑ x, f x) = (M:ℝ)-k := by
    rw [← (cyclicAE M).sum,ZMod.card]
    have u : ∑ j ∈ range M, f (j • (cyclicAE M).d) = ∑ j ∈ range M, if k≤j then (1:ℝ) else 0 := by
      apply sum_congr rfl;intro j hj
      simp [f,cyclicAE,ZMod.val_natCast,Nat.mod_eq_of_lt (mem_range.mp hj)]
    rw [u,← sum_filter,show (range M).filter (fun j => k≤j) = Ico k M by ext;simp [and_comm],
      sum_const,nsmul_eq_mul,Nat.card_Ico,Nat.cast_sub hk,mul_one]
  unfold meanAE
  simp only [bit_tailAG,← Complex.ofReal_sum,ZMod.card]
  change ((∑ x, f x:ℝ):ℂ)/M = _
  rw [e];unfold k;push_cast;rw [sub_div,div_self (by exact_mod_cast (NeZero.ne M) : (M:ℂ) ≠ 0)]

theorem discAG {E : ℝ} (x y : ℤ →+ ZMod M) (kp : 0<K) (hp : 0<H) (hu : H≤M)
    (rp : 0<R) (he : 0≤E)
    (h : jointAG K M H (fun i => (x i).val) (fun i => (y i).val) E) :
    discAE K x y (cyclicAE M) (cyclicAE M) (rectLossAG K M H R E/K) := by
  intro i hi j hj
  let a := startAG M i
  let b := startAG M j
  have z := tail_pairAG h hp hu rp he (fun _ => ZMod.val_lt _) (fun _ => ZMod.val_lt _)
    a b (start_leAG hi) (start_leAG hj)
  rw [errAE,mean_tailAG hi,mean_tailAG hj]
  simp only [bit_tailAG,← Complex.ofReal_mul,← Complex.ofReal_sum]
  rw [← Complex.ofReal_natCast,← Complex.ofReal_div,← Complex.ofReal_sub,Complex.norm_real,
    Real.norm_eq_abs,div_sub' (by positivity : (K:ℝ)≠0),abs_div,abs_of_pos (by positivity : (0:ℝ)<K)]
  rw [mul_comm (K:ℝ)]
  exact div_le_div_of_nonneg_right z (by positivity)

end Mid
end Cost
end
end AuxNiceness.C3

/- RationalAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

variable {x i : ℕ} {I : Finset (ℕ → ℝ)}

variable [NeZero M]

theorem slope_modAG (X : ℤ) (n : ℕ) :
    ∃ a : ℤ, (slopeAF M X n).val/(M:ℝ) = n*(X/(M:ℝ)) + a := by
  have z : (M:ℤ) ∣ ((slopeAF M X n).val:ℤ)-n*X := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
    simp [slopeAF]
  obtain ⟨a,ha⟩ := z
  refine ⟨a,?_⟩
  have hm := NeZero.pos M
  have he : ((slopeAF M X n).val:ℝ)-n*X = M*(a:ℝ) := by exact_mod_cast ha
  field_simp;linarith

omit [NeZero M] in
theorem joint_of_dirAG (X Y : ℤ) (u v : ℕ → ℕ) (hu : ∀ n, ∃ a : ℤ, u n/(M:ℝ) = n*(X/(M:ℝ)) + a) (hv : ∀ n, ∃ b : ℤ, v n/(M:ℝ) = n*(Y/(M:ℝ)) + b) {E : ℝ}
    (h : ∀ r j : ℤ, |r|<H → |j|<H → r≠0 ∨ j≠0 →
      dirAC K (r*(X/(M:ℝ))+j*(Y/(M:ℝ))) ≤ E) :
    jointAG K M H u v E := by
  intro r j hr hj hz
  refine le_trans (le_of_eq ?_) (h r j hr hj hz)
  unfold dirAC
  apply congrArg norm;apply sum_congr rfl;intro n _
  obtain ⟨a,ha⟩ := hu n
  obtain ⟨b,hb⟩ := hv n
  rw [ha,hb,show (r:ℝ)*(n*(X/(M:ℝ))+a)+j*(n*(Y/(M:ℝ))+b) =
    n*(r*(X/(M:ℝ))+j*(Y/(M:ℝ)))+((r*a+j*b:ℤ):ℝ) by push_cast;ring,
    turn_add,turn_int,mul_one]

def numeratorAG (A x U : ℕ) (v : ℤ) (i : ℕ) : ℤ := 3*U*((A:ℤ)*i+x+v)^2

theorem cube_gridAG (A W x U : ℕ) (v : ℤ) (i : ℕ) :
    cubeAG A W x U v i = numeratorAG A x U v i / ((A*W:ℕ):ℝ) := by
  unfold cubeAG numeratorAG;push_cast;rfl

theorem SceneAG.disc (s : SceneAG R W Q U x T S H i I) [NeZero (R^42*W)] {v : ℤ}
    (vp : v≠0) (vb : |v|≤(R:ℤ)) (hg : cubeAG (R^42) W x U v ∈ I)
    (d : ℕ) (dp : 0<d) (hu : S^10 ≤ R^42*W) :
    discAE R (slopeAF (R^42*W) (numeratorAG (R^42) x U 0 i))
      (slopeAF (R^42*W) (numeratorAG (R^42) x U v i))
      (cyclicAE (R^42*W)) (cyclicAE (R^42*W))
      (rectLossAG R (R^42*W) (S^10) d (160*T)/R) := by
  have sp := s.sp
  have rp : 0<R := by have := s.base.big;omega
  apply discAG _ _ rp (by positivity) hu dp (by positivity)
  apply joint_of_dirAG _ _ _ _ (slope_modAG _) (slope_modAG _)
  intro r j hr hj hz
  rw [← cube_gridAG,← cube_gridAG]
  exact s.paired vp vb hg (by rw [← Int.natCast_natAbs] at hr;omega)
    (by rw [← Int.natCast_natAbs] at hj;omega) hz R

end Mid
end Cost
end
end AuxNiceness.C3

/- RateAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem rect_rateAG {Z : ℕ} {E : ℝ} (kp : 0<K) (zp : 0<Z) (mp : 0<M)
    (dp : 0<D) (hz : Z^2 ≤ H) (low : M ≤ Z*D) (high : Z*D ≤ 2*M)
    (ep : 0≤E) (e : Z*(H:ℝ)^2*E ≤ K) :
    rectLossAG K M H D E/K ≤ 264/(Z:ℝ) := by
  have hp : 0<H := lt_of_lt_of_le (by positivity) hz
  have l : (M:ℝ)≤Z*(D:ℝ) := by exact_mod_cast low
  have u : (Z:ℝ)*D ≤ 2*M := by exact_mod_cast high
  have a : (Z:ℝ)^2 ≤ H := by exact_mod_cast hz
  let b := 2*D/(M:ℝ)+48*M/(D*(H:ℝ))
  have b1 : (Z:ℝ)*(2*D/(M:ℝ)) ≤ 4 := by
    rw [← mul_div_assoc];apply (div_le_iff₀ (by positivity : (0:ℝ)<M)).mpr;linarith
  have b2 : (Z:ℝ)*(48*M/(D*(H:ℝ))) ≤ 48 := by
    rw [← mul_div_assoc];apply (div_le_iff₀ (by positivity : (0:ℝ)<D*(H:ℝ))).mpr
    linarith [mul_le_mul_of_nonneg_left l (Nat.cast_nonneg (α:=ℝ) Z),
      mul_le_mul_of_nonneg_right a (Nat.cast_nonneg (α:=ℝ) D)]
  have bu : (Z:ℝ)*b≤52 := by unfold b;linarith
  have z : (1:ℝ)≤Z := by exact_mod_cast zp
  have h : (1:ℝ)≤H := by exact_mod_cast hp
  have h1 : (Z:ℝ)*H*E ≤ K := by
    refine le_trans ?_ e
    gcongr
    exact le_self_pow₀ h (by decide)
  have h2 : (H:ℝ)*E ≤ K := by
    linarith [mul_le_mul_of_nonneg_right z (by positivity : (0:ℝ)≤H*E)]
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  have c := mul_le_mul_of_nonneg_right bu (by positivity : (0:ℝ)≤K+H*E)
  have d := mul_le_mul_of_nonneg_right bu (Nat.cast_nonneg (α:=ℝ) K)
  change ((H*E+(H*(H*E)+b*(K+H*E))+(H*E+b*K)+b*K)+(H*E+b*K))*Z ≤ _
  linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- DegreeAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

def degreeAG (S : ℕ) := S^30/160

theorem degree_boundsAG (sp : 256≤S) :
    0<degreeAG S ∧ 160*degreeAG S ≤ S^30 ∧ S^30 ≤ 320*degreeAG S := by
  have a : S≤S^30 := Nat.le_self_pow (by decide) _
  have b : 160≤S^30 := by omega
  unfold degreeAG
  omega

theorem padAG (Z M : ℕ) (zp : 0<Z) (h : Z≤M) :
    0<M/Z+1 ∧ M≤Z*(M/Z+1) ∧ Z*(M/Z+1) ≤ 2*M := by
  have a := Nat.div_add_mod M Z
  have b := Nat.mod_lt M zp
  constructor
  · exact Nat.succ_pos _
  rw [mul_add,mul_one];omega

theorem rateAG (sp : 256 ≤ S) (sr : S^100 ≤ R) (sm : S^10 ≤ M) :
    rectLossAG R M (S^10) (M/S^4+1) (160*degreeAG S)/R ≤ 264/(S:ℝ)^4 := by
  have hp : 0<S := by omega
  have mp := lt_of_lt_of_le (by positivity : 0<S^10) sm
  have rp := lt_of_lt_of_le (by positivity : 0<S^100) sr
  obtain ⟨p,l,u⟩ := padAG (S^4) M (by positivity)
    ((Nat.pow_le_pow_right hp (by decide : 4≤10)).trans sm)
  rw [← Nat.cast_pow]
  apply rect_rateAG rp (by positivity) mp p (by rw [← pow_mul];exact Nat.pow_le_pow_right hp (by decide)) l u (by positivity)
  have v := Nat.mul_le_mul_left (S^4*(S^10)^2) (degree_boundsAG sp).2.1
  rw [show S^4*(S^10)^2*S^30 = S^54 by ring] at v
  exact_mod_cast v.trans ((Nat.pow_le_pow_right hp (by decide : 54≤100)).trans sr)

theorem family_rateAG (sp : 256≤S) (C W : ℕ) :
    20*(C:ℝ)*(2*((S^10:ℕ):ℝ)+1)^2*W/degreeAG S ≤ 57600*C*W/(S:ℝ)^10 := by
  obtain ⟨p,_,h⟩ := degree_boundsAG sp
  have hp : 0<S := by omega
  have z : (S:ℝ)^30 ≤ 320*degreeAG S := by exact_mod_cast h
  have b : (1:ℝ)≤(S:ℝ)^10 := by exact_mod_cast (show 1≤S^10 from Nat.pow_pos hp)
  push_cast
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  have a := pow_le_pow_left₀ (by positivity : (0:ℝ)≤2*S^10+1)
    (show 2*(S:ℝ)^10+1 ≤ 3*S^10 by linarith) 2
  linarith [mul_le_mul_of_nonneg_right a (by positivity : (0:ℝ)≤C*W*(S:ℝ)^10),
    mul_le_mul_of_nonneg_right z (by positivity : (0:ℝ)≤C*(W:ℝ))]

end Mid
end Cost
end
end AuxNiceness.C3

/- FinalAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

variable {x i : ℕ} {I : Finset (ℕ → ℝ)}

theorem section15AG {c u j e : ℕ} (s : ScaleAC R W L J c) (ru : R=2^u)
    (we : W=2^e) (lj : L=2^j) (pp : 0<P) (b : BaseAG R W Q U)
    (sp : 256≤S) (sr : S^100 ≤ R) (x : ℕ) (I : Finset (ℕ → ℝ)) :
    ∃ B : Finset ℕ, (∑ i ∈ B, fejAB J (diffAC (R^42) P W c x i)) ≤
        57600*I.card*W/(S:ℝ)^10 ∧
      ∀ i<W, i ∉ B → SceneAG R W Q U x (degreeAG S) S R.sqrt i I := by
  have hp : 0<S := by omega
  have rp := s.aux.1
  obtain ⟨tp,t,_⟩ := degree_boundsAG sp
  have a : S^10 ≤ R := (Nat.pow_le_pow_right hp (by decide : 10≤100)).trans sr
  have u : degreeAG S ≤ R^2 := by
    have h : S^30 ≤ R := (Nat.pow_le_pow_right hp (by decide : 30≤100)).trans sr
    exact (show degreeAG S ≤ R by omega).trans (Nat.le_self_pow (by decide) _)
  have z : 160*degreeAG S*S^20 ≤ R.sqrt := by
    apply (Nat.le_sqrt).mpr
    rw [← pow_two]
    apply le_trans (Nat.pow_le_pow_left (Nat.mul_le_mul_right _ t) 2)
    rwa [show (S^30*S^20)^2=S^100 by ring]
  refine ⟨_,(exceptionalAG s ru we lj pp x tp u (S^10) (cubeAG (R^42) W x U 0) I).trans
    (family_rateAG sp I.card W),?_⟩
  exact fun i hi he => ⟨b,a,u,z,hp,simultaneousAG hi he tp⟩

theorem SceneAG.rectangle (s : SceneAG R W Q U x (degreeAG S) S H i I)
    [NeZero (R^42*W)] {v : ℤ} (vp : v≠0) (vb : |v|≤(R:ℤ))
    (hg : cubeAG (R^42) W x U v ∈ I) (sp : 256≤S) (sr : S^100≤R) :
    discAE R (slopeAF (R^42*W) (numeratorAG (R^42) x U 0 i))
      (slopeAF (R^42*W) (numeratorAG (R^42) x U v i))
      (cyclicAE (R^42*W)) (cyclicAE (R^42*W)) (264/(S:ℝ)^4) := by
  have sm := s.limit.trans ((Nat.le_self_pow (by decide : 42≠0) R).trans
    (Nat.le_mul_of_pos_right _ s.base.wp))
  intro a ha b hb
  exact (s.disc vp vb hg _ (Nat.succ_pos _) sm a ha b hb).trans (rateAG sp sr sm)

end Mid
end Cost
end
end AuxNiceness.C3

/- DeltaAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

variable {x i : ℕ} {I : Finset (ℕ → ℝ)}

def separationAG (A Q x : ℕ) (v : ℤ) (i : ℕ) :=
  3*(v:ℝ)*((A:ℝ)*i+x)^2/Q

theorem delta_fitAG (s : BaseAG R W Q U) {v : ℤ} (vp : v≠0) (vb : |v|≤(R:ℤ)^17)
    (x : ℕ) (ht : T≤R^2) :
    fitsAG (R^42) W x T (R^300) (separationAG (R^42) Q x v) := by
  have rp : 0<R := by have := s.big;omega
  have up := s.up
  have wp := s.wp
  have qp := s.qp
  refine ⟨3*v*U,0,0,?_,?_⟩
  · funext i
    unfold phaseAG separationAG polyAC
    rw [show ((↑(R^42:ℕ):ℝ)*W) = U*(Q:ℝ) by exact_mod_cast s.eq.symm]
    push_cast;field_simp;ring
  intro d dp du
  left;intro n np nu h
  obtain ⟨p,m⟩ := scale_mulAG s.big dp (du.le.trans ht) np nu
  let C := 6*(d:ℤ)*R^84*n
  have e := mul_dvd_mul_left ((R:ℤ)^42) h
  push_cast at e
  rw [s.clear,show (R:ℤ)^42*(2*(d*(3*v*U)*(R:ℤ)^42)*n) = (U:ℤ)*(C*v) by unfold C;ring] at e
  have y := (mul_dvd_mul_iff_left (by positivity : (U:ℤ)≠0)).mp e
  have g := dvd_trans (show (R:ℤ)^730 ∣ Q by exact_mod_cast s.den) y
  have a := Int.le_of_dvd (abs_pos.mpr (mul_ne_zero (show C≠0 from p.ne') vp)) ((dvd_abs _ _).mpr g)
  rw [abs_mul,abs_of_pos (show 0<C from p)] at a
  have b : C*|v| ≤ (R:ℤ)^700 * R^17 := mul_le_mul m.le vb (abs_nonneg _) (by positivity)
  rw [← pow_add] at b
  exact (not_lt.mpr (a.trans b)) (pow_lt_pow_right₀ (by have := s.big;omega : (1:ℤ)<R) (by decide))

theorem total_boundAG {c u j e : ℕ} (s : ScaleAC R W L J c) (ru : R=2^u)
    (we : W=2^e) (lj : L=2^j) (pp : 0<P) (x : ℕ) :
    massAC J W (diffAC (R^42) P W c x) ≤ 3*W := by
  have a := (abs_le.mp (totalAG s ru we lj pp x)).2
  have z := cost_rateAG s
  have rp := s.aux.1
  have t : 2*W/(R:ℝ)^300 ≤ 2*W :=
    div_le_self (by positivity) (one_le_pow₀ (by exact_mod_cast rp))
  unfold costAG at z
  linarith [show (0:ℝ)≤W/((R^300:ℕ):ℝ) by positivity]

end Mid
end Cost
end
end AuxNiceness.C3

/- ArcAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

def arcAG (W K : ℕ) (f : ℕ → ℝ) (b : ℝ) :=
  (range W).filter fun i => edgeAD (1/(K:ℝ)) (f i-b)

theorem arc_boundAG {c u j e : ℕ} (s : ScaleAC R W L J c) (ru : R=2^u)
    (we : W=2^e) (lj : L=2^j) (pp : 0<P) (x : ℕ) (kp : 0<K) (ku : K≤R^2)
    {f : ℕ → ℝ} (h : fitsAG (R^42) W x (R^2) (R^300) f) (b : ℝ) :
    (∑ i ∈ arcAG W K f b, fejAB J (diffAC (R^42) P W c x i)) ≤ 1280*W/(K:ℝ) := by
  let y := diffAC (R^42) P W c x
  have rp := s.aux.1
  let Z := ∑ i ∈ arcAG W K f b, fejAB J (y i)
  have zp : 0≤Z := sum_nonneg fun _ _ => fej_posAB _ _
  have m : massAC J W y ≤ 3*W := total_boundAG s ru we lj pp x
  apply (le_div_iff₀ (by positivity : (0:ℝ)<K)).mpr
  change Z*K ≤ _
  by_cases k : K<32
  · have z : Z ≤ massAC J W y :=
      sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun _ _ _ => fej_posAB _ _)
    linarith [mul_le_mul_of_nonneg_left (show (K:ℝ)≤32 by exact_mod_cast k.le) zp,
      Nat.cast_nonneg (α:=ℝ) W]
  let t := K/32
  have tp : 0<t := by unfold t;omega
  have tu : 32*t≤K := by unfold t;omega
  have tk : K ≤ 64*t := by unfold t;omega
  have tr : t≤R^2 := by omega
  have a := (smallAG s ru we lj pp (by positivity) h).translate b
  have z := doubleAC (fun i => fejAB J (y i)) tp (fun i => f i-b) W
    (by unfold costAG;positivity : 0≤costAG W J L (R^300))
    (fun d dp du => a d dp (du.trans_le tr))
  have e : Z*t ≤ 4*∑ i ∈ range W, fejAB J (y i)*fejAB t (f i-b) := by
    unfold Z
    rw [sum_mul,mul_sum]
    refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg (show arcAG W K f b ⊆ range W from filter_subset _ _)
      (fun i _ _ => mul_nonneg (by norm_num) (mul_nonneg (fej_posAB _ _) (fej_posAB _ _))))
    apply sum_le_sum;intro i hi
    obtain ⟨p,hp⟩ := (mem_filter.mp hi).2
    have l : 32*(t:ℝ)*|f i-b-p| ≤ 1 := by
      have w := mul_le_mul_of_nonneg_left hp (by positivity : (0:ℝ)≤32*t)
      refine w.trans ?_
      rw [← mul_div_assoc,mul_one]
      apply (div_le_one (by positivity)).mpr;exact_mod_cast tu
    linarith [mul_le_mul_of_nonneg_left (nearAC tp (x:=f i-b) ⟨p,l⟩) (fej_posAB J (y i))]
  have q : t*costAG W J L (R^300) ≤ 2*(W:ℝ) := by
    refine (mul_le_mul_of_nonneg_left (cost_rateAG s) (Nat.cast_nonneg _)).trans ?_
    rw [← mul_div_assoc];apply (div_le_iff₀ (by positivity : (0:ℝ)<R^300)).mpr
    have u : (t:ℝ) ≤ (R:ℝ)^300 := by exact_mod_cast tr.trans (Nat.pow_le_pow_right rp (by decide : 2≤300))
    linarith [mul_le_mul_of_nonneg_right u (Nat.cast_nonneg (α:=ℝ) W)]
  unfold massAC at m
  linarith [(abs_le.mp z).2,mul_le_mul_of_nonneg_left (show (K:ℝ)≤64*t by exact_mod_cast tk) zp]

end Mid
end Cost
end
end AuxNiceness.C3

/- PairAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable [NeZero K]

theorem directionAG (n : ℕ) (f : ZMod K → ℂ) :
    (∑ d, √(powerAE (n+1) (diffAE d f))) ≤ K*√(powerAE (n+2) f) := by
  let g (d : ZMod K) := √(powerAE (n+1) (diffAE d f))
  have a := sum_mul_sq_le_sq_mul_sq univ (fun _ : ZMod K => (1:ℝ)) g
  simp only [g,one_mul,one_pow,sum_const,card_univ,nsmul_eq_mul,mul_one,ZMod.card,
    Real.sq_sqrt (power_posAE _ _)] at a
  have kp := NeZero.pos K
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow,Real.sq_sqrt (power_posAE (n+1) f)]
  conv_rhs => rhs;rw [powerAE,ZMod.card]
  refine a.trans (le_of_eq ?_)
  field_simp

theorem weighted_pairAG (w : ℕ → ℝ) (d : ℕ → ZMod K)
    (n : ℕ) (f : ZMod K → ℂ) (C : ℝ)
    (h : ∀ k, (∑ i ∈ (range W).filter fun i => d i = k, w i) ≤ C/K) (hc : 0≤C) :
    (∑ i ∈ range W, w i*√(powerAE (n+1) (diffAE (d i) f))) ≤ C*√(powerAE (n+2) f) := by
  have kp := NeZero.pos K
  let g (k : ZMod K) := √(powerAE (n+1) (diffAE k f))
  have a := sum_le_sum (s:=univ) (fun k _ => mul_le_mul_of_nonneg_right (h k)
    (show 0 ≤ g k from Real.sqrt_nonneg _))
  simp only [sum_mul,sum_filter,← mul_sum] at a
  rw [sum_comm] at a
  simp only [ite_mul,zero_mul,sum_ite_eq,mem_univ,ite_true] at a
  exact a.trans ((mul_le_mul_of_nonneg_left (directionAG n f) (by positivity : 0≤C/K)).trans
    (le_of_eq (by field_simp)))

def sepIndexAG (K : ℕ) (p q : ℝ) : ZMod K := ((⌊q⌋-⌊p⌋:ℤ):ZMod K)

theorem sep_arcAG {p q δ : ℝ} (h : ∃ a : ℤ, (q-p)/K = δ+a) :
    edgeAD (1/(K:ℝ)) (δ-(sepIndexAG K p q).val/(K:ℝ)) := by
  have kp := NeZero.pos K
  obtain ⟨a,ha⟩ := h
  have z : (K:ℤ) ∣ ⌊q⌋-⌊p⌋-(sepIndexAG K p q).val := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd];simp [sepIndexAG]
  obtain ⟨m,hm⟩ := z
  refine ⟨m-a,?_⟩
  have u : (⌊q⌋:ℝ)-⌊p⌋-(sepIndexAG K p q).val = K*(m:ℝ) := by exact_mod_cast hm
  have b := (div_eq_iff (by positivity : (K:ℝ) ≠ 0)).mp ha
  rw [Int.cast_sub,abs_le]
  have e : δ-(sepIndexAG K p q).val/(K:ℝ)-(m-a) =
      (q-⌊q⌋-(p-⌊p⌋))/(K:ℝ) := by field_simp;linarith
  rw [e,← neg_div]
  constructor <;> apply div_le_div_of_nonneg_right _ (by positivity : (0:ℝ)≤K) <;>
    linarith [Int.floor_le p,Int.floor_le q,Int.lt_floor_add_one p,Int.lt_floor_add_one q]

end Mid
end Cost
end
end AuxNiceness.C3

/- WordAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

variable [NeZero K] [NeZero M]

def wordAG (f : ZMod K → ℂ) (p : ℝ) (x : ZMod M) :=
  f (⌊x.val*(K:ℝ)/M+p⌋ : ℤ)

def twinsAG (f : ZMod K → ℂ) (p q : ℝ) (x : ZMod M) :=
  wordAG f p x*cj (wordAG f q x)

theorem word_shiftAG (hd : M=K*D) (p : ℝ) (x : ZMod M) (a : ZMod K) (f : ZMod K → ℂ) :
    wordAG f p (x+embedAF hd a) = f (a+((⌊x.val*(K:ℝ)/M+p⌋:ℤ):ZMod K)) := by
  let y := x+embedAF hd a
  have e : embedAF hd a = (a.val:ZMod M)*D := by
    conv_lhs => rw [← ZMod.natCast_zmod_val a,← Int.cast_natCast]
    unfold embedAF;rw [ZMod.lift_coe];simp [slopeAF]
  have z : (M:ℤ) ∣ (y.val:ℤ)-x.val-a.val*D := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd];simp [y,e]
  obtain ⟨m,hm⟩ := z
  have t : (y.val:ℝ)-x.val-a.val*D = M*(m:ℝ) := by exact_mod_cast hm
  have mp := NeZero.pos M
  have r : (M:ℝ)=K*(D:ℝ) := by exact_mod_cast hd
  have u : y.val*(K:ℝ)/M+p = x.val*(K:ℝ)/M+p+((a.val+m*K:ℤ):ℝ) := by
    push_cast;field_simp
    linear_combination (K:ℝ)*t - (a.val:ℝ)*r
  change f ((⌊y.val*(K:ℝ)/M+p⌋:ℤ):ZMod K) = _
  rw [u,Int.floor_add_intCast]
  simp [add_comm]

theorem twin_energyAG (hd : M=K*D) (p q : ℝ) (x : ZMod M) (f : ZMod K → ℂ) (n : ℕ) :
    powerAE n (sliceAE (embedAF hd) (twinsAG f p q) x) =
      powerAE n (diffAE (sepIndexAG K (x.val*(K:ℝ)/M+p) (x.val*(K:ℝ)/M+q)) f) := by
  rw [← power_shiftAE n ((⌊x.val*(K:ℝ)/M+p⌋:ℤ):ZMod K) (diffAE _ f)]
  congr 1;funext a
  simp only [sliceAE,twinsAG,word_shiftAG,diffAE,sepIndexAG,Int.cast_sub]
  rw [add_assoc,add_sub_cancel]

end Mid
end Cost
end
end AuxNiceness.C3

/- AverageAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

variable [NeZero K] [NeZero M]

theorem pair_averageAG {c u j e : ℕ} (s : ScaleAC R W L J c) (ru : R=2^u)
    (we : W=2^e) (lj : L=2^j) (pp : 0<P) (x : ℕ) (ku : K≤R^2)
    (hd : M=K*D) (f : ZMod K → ℂ) (n : ℕ)
    (p q δ : ℕ → ℝ) (hf : fitsAG (R^42) W x (R^2) (R^300) δ)
    (he : ∀ i ∈ range W, ∃ a : ℤ, (q i-p i)/K=δ i+a) (z : ZMod M) :
    (∑ i ∈ range W, fejAB J (diffAC (R^42) P W c x i)*
      √(powerAE (n+1) (sliceAE (embedAF hd) (twinsAG f (p i) (q i)) z))) ≤
      1280*W*√(powerAE (n+2) f) := by
  simp only [twin_energyAG]
  apply weighted_pairAG _ _ _ _ _ _ (by positivity)
  intro k
  have kp := NeZero.pos K
  refine le_trans (sum_le_sum_of_subset_of_nonneg ?_ (fun _ _ _ => fej_posAB _ _))
    (arc_boundAG s ru we lj pp x kp ku hf (k.val/(K:ℝ)))
  intro i hi
  obtain ⟨hh,rfl⟩ := mem_filter.mp hi
  apply mem_filter.mpr;refine ⟨hh,?_⟩
  apply sep_arcAG
  simpa only [add_sub_add_left_eq_sub] using he i hh

theorem pair_gridAG {c u j e : ℕ} (s : ScaleAC R W L J c) (ru : R=2^u)
    (we : W=2^e) (lj : L=2^j) (pp : 0<P) (x : ℕ) (ku : K≤R^2)
    (hd : M=K*D) (f : ZMod K → ℂ) (n : ℕ)
    (p q δ : ℕ → ℝ) (hf : fitsAG (R^42) W x (R^2) (R^300) δ)
    (he : ∀ i ∈ range W, ∃ a : ℤ, (q i-p i)/K=δ i+a) :
    (∑ i ∈ range W, fejAB J (diffAC (R^42) P W c x i)*
      ∑ z : ZMod M, (1/(Fintype.card (ZMod M):ℝ))*
        √(powerAE (n+1) (sliceAE (embedAF hd) (twinsAG f (p i) (q i)) z))) ≤
      1280*W*√(powerAE (n+2) f) := by
  simp only [mul_sum,mul_left_comm (fejAB _ _) (1/_)]
  rw [sum_comm]
  simp only [← mul_sum]
  have mp := NeZero.pos M
  have z := sum_le_sum (s:=univ) (fun z _ => pair_averageAG s ru we lj pp x ku hd f n p q δ hf he z)
  rw [sum_const,card_univ,nsmul_eq_mul,ZMod.card] at z
  rw [ZMod.card]
  exact (mul_le_mul_of_nonneg_left z (by positivity : (0:ℝ) ≤ 1/M)).trans (le_of_eq (by field_simp))

end Mid
end Cost
end
end AuxNiceness.C3

/- SeparationAG -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
set_option exponentiation.threshold 1024
variable {U V : ℕ}

def interceptAG (K A M Q x : ℕ) (v : ℤ) (i : ℕ) :=
  (K:ℝ)*((A:ℝ)*i+x+v)^3/(M*(Q:ℝ))

theorem separation_eqAG {Z : ℕ} (kp : 0<K) (rp : 0<R) (qp : 0<Q) (zp : 0<Z)
    (x : ℕ) (v : ℤ) (i : ℕ) :
    ∃ a : ℤ, (interceptAG K (R^42) (R^78*Q*Z) Q x ((R:ℤ)^39*Q*Z*v) i -
      interceptAG K (R^42) (R^78*Q*Z) Q x 0 i)/K =
      separationAG (R^42) (R^39*Q) x v i + a := by
  refine ⟨(Z:ℤ)*v^2*(3*((R:ℤ)^42*i+x)+(R:ℤ)^39*Q*Z*v),?_⟩
  unfold interceptAG separationAG
  push_cast
  field_simp
  ring

theorem separation_averageAG {c u j e Z : ℕ} [NeZero K] [NeZero M]
    (s : ScaleAC R W L J c) (ru : R=2^u) (we : W=2^e) (lj : L=2^j)
    (pp : 0<P) (x : ℕ) (ku : K≤R^2) (hd : M=K*D)
    (f : ZMod K → ℂ) (n : ℕ) (base : BaseAG R W (R^39*Q) U)
    (hz : M=R^78*Q*Z) {v : ℤ} (vp : v≠0) (vb : |v|≤(R:ℤ)^17) :
    (∑ i ∈ range W, fejAB J (diffAC (R^42) P W c x i)*
      ∑ z : ZMod M, (1/(Fintype.card (ZMod M):ℝ))*
        √(powerAE (n+1) (sliceAE (embedAF hd) (twinsAG f
          (interceptAG K (R^42) M Q x 0 i)
          (interceptAG K (R^42) M Q x ((R:ℤ)^39*Q*Z*v) i)) z))) ≤
      1280*W*√(powerAE (n+2) f) := by
  have qp : 0<Q := Nat.pos_of_mul_pos_left base.qp
  have zp : 0<Z := Nat.pos_of_mul_pos_left (hz ▸ NeZero.pos M : 0<R^78*Q*Z)
  apply pair_gridAG s ru we lj pp x ku hd f n _ _ _ (delta_fitAG base vp vb x le_rfl)
  intro i _
  rw [hz]
  exact separation_eqAG (NeZero.pos K) s.aux.1 qp zp x v i

end Mid
end Cost
end
end AuxNiceness.C3









































































