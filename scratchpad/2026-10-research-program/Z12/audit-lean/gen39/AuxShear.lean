import AuxSpatial

/- ChirpZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}

def quadZ (u : ℕ) (p : ToneW) := 3*p.k*u
def linZ (D u : ℕ) (p : ToneW) := (2*p.a+3*p.l*D*u)*u
def multZ (M D u : ℕ) (p : ToneW) :=
  (∑ x ∈ range M, chirp M (modW M (quadZ u p)) (modW M (linZ D u p)) 0 x) / (M:ℂ)
def shearZ (D u : ℕ) (p : ToneW) : ToneW := ⟨p.a+3*p.l*D*u,p.k,p.l⟩
def keepZ (M R : ℕ) (p : ToneW) :=
  tightV M R p ∧ p.l=0 ∧ (M:ℤ) ∣ 4*p.a*R^3

theorem vertical_waveZ (hb : 0 < B) (ht : 0 < T) (hD : B=D*T^2)
    (p : ToneW) (u x : ℕ) (z : SpaceX) :
    waveX p (shearX 1 0 (3*(u:ℤ)*D) (verticalX B T u x) z) =
      chirp (B*T) (modW (B*T) (quadZ u p)) (modW (B*T) (linZ D u p)) 0 x *
      waveX (shearZ D u p) z := by
  have m := Nat.mul_pos hb ht
  rw [chirp,add_zero,pow_add,← mod_turn m,← mod_turn m,waveX,waveX,← turn_add,← turn_add]
  congr 1
  have hd : 0 < D := Nat.pos_of_ne_zero (by intro h;rw [h,zero_mul] at hD;omega)
  simp only [shearX,verticalX,shearZ,quadZ,linZ,hD]
  push_cast
  field_simp
  ring

theorem mult_energyZ (hm : 0 < M) (D u : ℕ) (p : ToneW) :
    ‖multZ M D u p‖^2 ≤ (Nat.gcd M (2*modW M (quadZ u p)):ℝ)/M := by
  simp only [multZ,norm_div,Complex.norm_natCast,div_pow,← Complex.normSq_eq_norm_sq]
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  apply (mul_le_mul_of_nonneg_right (quadratic_energy hm _ _ _) (by positivity)).trans
  exact le_of_eq (by ring)

theorem capZ (hm : 0 < M) (D u : ℕ) (p : ToneW) : ‖multZ M D u p‖^2 ≤ 1 := by
  apply (mult_energyZ hm D u p).trans
  rw [div_le_one (by positivity)]
  exact Nat.cast_le.mpr (Nat.le_of_dvd hm (Nat.gcd_dvd_left _ _))

theorem looseZ (hm : M=2^e) (hr : R=2^r) (hu : ¬ R ∣ u)
    (D : ℕ) (hk : ¬ tightV M R p) : R*‖multZ M D u p‖^2 ≤ 1 := by
  have hp : 0 < M := by rw [hm];positivity
  apply (mul_le_mul_of_nonneg_left (mult_energyZ hp D u p) (Nat.cast_nonneg R)).trans
  rw [← mul_div_assoc,div_le_one (by positivity),← Nat.cast_mul,Nat.cast_le]
  rcases loss_dichotomy (A:=2*modW M (quadZ u p)) hm hr with h|h
  · exact h
  exfalso
  apply hk
  have a : M ∣ modW M (quadZ u p)*(2*R) := by convert h using 1;ring
  rw [modW_dvd hp] at a
  have b : (M:ℤ) ∣ 6*p.k*R*u := by
    unfold quadZ at a;push_cast at a;convert a using 1;ring
  unfold tightV
  convert drop_shift hm hr hu b using 1;ring

theorem forceZ (hm : M=2^e) (hr : R=2^r) (hu : ¬ R ∣ u)
    (hk : tightV M R p) (hv : multZ M D u p ≠ 0) :
    (M:ℤ) ∣ 2*(R:ℤ)^3*(2*p.a+3*p.l*D*u) := by
  have hp : 0 < M := by rw [hm];positivity
  have hq : M ∣ modW M (quadZ u p)*(2*R^2) := by
    rw [modW_dvd hp];unfold quadZ;push_cast
    convert dvd_mul_of_dvd_left hk (u:ℤ) using 1;ring
  have ht : M ∣ modW M (linZ D u p)*(2*R^2) := by
    by_contra hn; apply hv;rw [multZ,chirp_zeroW hp hq hn,zero_div]
  rw [modW_dvd hp] at ht
  have a : (M:ℤ) ∣ (2*(R:ℤ)^2*(2*p.a+3*p.l*D*u))*u := by
    unfold linZ at ht;push_cast at ht;convert ht using 1;ring
  convert drop_shift hm hr hu a using 1;ring

end Mid
end Cost
end
end AuxNiceness.C3

/- SparseZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}

variable {A : ℝ}
def fitsZ (D u : ℕ) (A : ℝ) (p : ToneW) :=
  |(p.a:ℝ)| ≤ A ∧ |((shearZ D u p).a:ℝ)| ≤ A

theorem separateZ (hm : M=2^e) (hr : R=2^r) (hd : 0 < D)
    (hA : 4*(R:ℝ)^5*A < M*T) (hk : tightV M R p) (hn : ¬ keepZ M R p)
    (hu : ¬ R ∣ u) (hv : ¬ R ∣ v) (h : v ≤ u) (hl : T ≤ u*R)
    (hf : fitsZ D u A p) (a : multZ M D u p ≠ 0) (b : multZ M D v p ≠ 0) :
    R ∣ u-v := by
  have i := forceZ hm hr hu hk a
  have j := forceZ hm hr hv hk b
  have lp : p.l ≠ 0 := by
    intro m;apply hn;refine ⟨hk,m,?_⟩;rw [m] at i;convert i using 1; ring
  by_contra g
  have z : (M:ℤ) ∣ 6*(R:ℤ)^3*p.l*D*↑(u-v:ℕ) := by
    rw [Nat.cast_sub h];convert dvd_sub i j using 1;ring
  have z' : (M:ℤ) ∣ 6*(R:ℤ)^4*p.l*D := by
    convert drop_shift hm hr g z using 1; ring
  have rp : 0 < R := by rw [hr];positivity
  have mag : (M:ℝ) ≤ |6*(R:ℝ)^4*p.l*D| := by
    have a' := Nat.le_of_dvd (Int.natAbs_pos.mpr (by positivity)) (Int.natAbs_dvd_natAbs.mpr z')
    have b' : (M:ℤ) ≤ |6*(R:ℤ)^4*p.l*D| := by
      simpa only [Int.natAbs_natCast,Int.natCast_natAbs] using (Int.ofNat_le.mpr a')
    exact_mod_cast b'
  have lim : |3*(p.l:ℝ)*D*u| ≤ 2*A := by
    have k := abs_sub ((shearZ D u p).a:ℝ) (p.a:ℝ)
    apply le_trans _ (show |((shearZ D u p).a:ℝ)|+|(p.a:ℝ)| ≤ 2*A by linarith [hf.1,hf.2])
    convert k using 2
    simp [shearZ]
  have l : (T:ℝ) ≤ u*(R:ℝ) := by exact_mod_cast hl
  apply (not_le.mpr hA)
  calc
    _ ≤ |6*(R:ℝ)^4*p.l*D| *(u*(R:ℝ)) := by gcongr
    _ = 2*(R:ℝ)^5*|3*(p.l:ℝ)*D*u| := by
      simp only [abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) _),abs_of_nonneg (by positivity : 0 ≤ (R:ℝ)^4)]
      norm_num;ring
    _ ≤ 2*(R:ℝ)^5*(2*A) := by gcongr
    _ = _ := by ring

end Mid
end Cost
end
end AuxNiceness.C3

/- MeanZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {B T D M R e r t u v Y L N P : ℕ} {p q : ToneW} {E : ℝ}

def gatedZ (M D u : ℕ) (A : ℝ) (p : ToneW) :=
  if fitsZ D u A p then multZ M D u p else 0

theorem shear_meanZ (hm : M=2^e) (hr : R=2^r) (hd : 0 < D) (ht : 0 < T)
    (hRT : R ∣ T) {A : ℝ} (hA : 4*(R:ℝ)^5*A < M*T) (hn : ¬ keepZ M R p) :
    (R:ℝ)*(∑ u ∈ range T, ‖gatedZ M D u A p‖^2) ≤ 4*T := by
  have hp : 0 < M := by rw [hm];positivity
  have hR : 0 < R := by rw [hr];positivity
  have rt := Nat.le_of_dvd ht hRT
  let f := fun u => ‖gatedZ M D u A p‖^2
  have hf (u) : f u ≤ ‖multZ M D u p‖^2 := by
    unfold f gatedZ;split
    · exact le_rfl
    simp
  have hc (s : Finset ℕ) : ∑ u ∈ s, f u ≤ (s.card:ℝ) := by
    simpa using sum_le_sum (s:=s) fun u _ => (hf u).trans (capZ hp D u p)
  have charge (s : Finset ℕ) (h : s.card ≤ T/R+1) :
      (R:ℝ)*(∑ u ∈ s, f u) ≤ 2*T := by
    apply (mul_le_mul_of_nonneg_left ((hc s).trans (Nat.cast_le.mpr h)) (Nat.cast_nonneg R)).trans
    exact_mod_cast (show R*(T/R+1) ≤ 2*T by rw [mul_add,mul_one,Nat.mul_div_cancel' hRT];omega)
  rw [← sum_filter_add_sum_filter_not (range T) (fun u => R ∣ u),mul_add]
  have z : (R:ℝ)*(∑ u ∈ (range T).filter (fun u => R ∣ u), f u) ≤ T := by
    apply (mul_le_mul_of_nonneg_left ((hc _).trans (Nat.cast_le.mpr (multiplesV hR hRT))) (Nat.cast_nonneg R)).trans
    exact_mod_cast Nat.mul_div_le T R
  let S := (range T).filter (fun u => ¬ R ∣ u)
  change (R:ℝ)*_ + R*(∑ u ∈ S, f u) ≤ _
  apply le_trans (b:=(T:ℝ)+3*T) _ (by right;ring)
  apply add_le_add z
  by_cases hk : tightV M R p
  · rw [← sum_filter_add_sum_filter_not S (fun u => T ≤ u*R),mul_add]
    rw [show 3*(T:ℝ)=2*T+T by ring]
    apply add_le_add
    · let W := (S.filter (fun u => T ≤ u*R)).filter (fun u => gatedZ M D u A p ≠ 0)
      have hw : ∑ u ∈ S.filter (fun u => T ≤ u*R), f u = ∑ u ∈ W, f u := by
        symm;apply sum_filter_of_ne; intro u _ h g;apply h;simp [f,g]
      rw [hw]
      apply charge
      simpa only [one_mul] using spaced_shifts hR (by decide : 0 < 1) W
        (fun _ h => (mem_filter.mp (mem_filter.mp (mem_filter.mp h).1).1).1)
        (by
          intro u hu v hv le
          simp only [W,S,mem_filter,gatedZ,ne_eq,ite_eq_right_iff,not_imp] at hu hv
          rw [one_mul]
          exact separateZ hm hr hd hA hk hn hu.1.1.2 hv.1.1.2 le hu.1.2 hu.2.1 hu.2.2 hv.2.2)
    · have l : (S.filter (fun u => ¬ T ≤ u*R)).card ≤ T/R := by
        rw [← card_range (T/R)]
        apply card_le_card;intro u hu;rw [mem_range,Nat.lt_div_iff_mul_lt_of_dvd hR.ne' hRT]
        exact lt_of_not_ge (mem_filter.mp hu).2
      apply (mul_le_mul_of_nonneg_left ((hc _).trans (Nat.cast_le.mpr l)) (Nat.cast_nonneg R)).trans
      exact_mod_cast Nat.mul_div_le T R
  rw [mul_sum]
  apply (sum_le_sum fun u hu => (mul_le_mul_of_nonneg_left (hf u) (Nat.cast_nonneg R)).trans
    (looseZ hm hr (mem_filter.mp hu).2 D hk)).trans
  rw [sum_const,nsmul_eq_mul,mul_one]
  exact (Nat.cast_le.mpr ((card_filter_le _ _).trans (card_range T).le)).trans (by linarith)

end Mid
end Cost
end
end AuxNiceness.C3

/- DigitZ -/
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

theorem charZ (hm : 0 < M) (k : ℤ) (n : ℕ) :
    χ M (modW M k) n = turnZ ((k:ℝ)*n/M) := (mod_turn hm k n).symm

theorem aliasZ (hd : 0 < D) (hm : 0 < M) (k : ℤ) (f : ℕ → ℂ) :
    ‖dft (D*M) (liftStep D M f) (modW (D*M) k)‖ ≤ ‖dft M f (modW M k)‖ := by
  apply (alias_le hd hm f _).trans
  have eq : modW (D*M) k % M = modW M k := by
    apply (Nat.cast_injective (R:=ℤ))
    unfold modW
    rw [Int.natCast_emod,Int.toNat_of_nonneg (Int.emod_nonneg _ (by positivity)),
      Int.toNat_of_nonneg (Int.emod_nonneg _ (by positivity)),Int.emod_emod_of_dvd _ (by
        rw [Nat.cast_mul];exact dvd_mul_left _ _)]
  rw [eq]

theorem lowZ (hb : 0 < B) (ht : 0 < T) (hk : (B:ℤ) ∣ k)
    (f : ℕ → ℂ) (h : ∀ r < T, ∑ i ∈ range B, f (r+T*i) = 0) :
    dft (B*T) f (modW (B*T) k) = 0 := by
  obtain ⟨a,rfl⟩ := hk
  have c (i r : ℕ) : χ (B*T) (modW (B*T) (B*a)) (T*i+r) = χ (B*T) (modW (B*T) (B*a)) r := by
    rw [charZ (by positivity),charZ (by positivity)]
    rw [show ((B*a:ℤ):ℝ)*(T*i+r:ℕ)/(B*T:ℕ) =
        ((B*a:ℤ):ℝ)*r/(B*T:ℕ)+((a*i:ℤ):ℝ) by push_cast;field_simp;ring,turn_add,turn_int,mul_one]
  rw [dft]
  conv => lhs;arg 1;arg 1;arg 1;rw [mul_comm]
  rw [complex_blocks,sum_comm]
  suffices (∑ r ∈ range T, ∑ i ∈ range B, f (T*i+r)*cc (χ (B*T) (modW (B*T) (B*a)) (T*i+r))) = 0 by
    rw [this,zero_div]
  apply sum_eq_zero;intro r hr
  simp only [c,← sum_mul]
  simp only [add_comm _ r,h r (mem_range.mp hr),zero_mul]

theorem highZ (hb : 0 < B) (ht : 0 < T) (l : ℤ)
    (f : ℕ → ℂ) (hf : ∀ i, ‖f i‖ ≤ 2) (h : ∀ q, ∑ i ∈ range B, f (B*q+i) = 0) :
    ‖dft (B*T) f (modW (B*T) l)‖ ≤ 32*|(l:ℝ)| / T := by
  let c := χ (B*T) (modW (B*T) l)
  have s (q i : ℕ) (hi : i < B) : ‖c (B*q+i)-c (B*q)‖ ≤ 16*|(l:ℝ)| / T := by
    unfold c
    rw [charZ (by positivity),charZ (by positivity)]
    apply (turn_lip _ _).trans
    rw [← sub_div,← mul_sub,Nat.cast_add,add_sub_cancel_left,abs_div,abs_mul,
      abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) i),abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) (B*T)),Nat.cast_mul]
    apply le_trans (b:=16*(|(l:ℝ)| *B/(B*T)))
    · have : (i:ℝ) ≤ B := by exact_mod_cast hi.le
      gcongr
    right;field_simp
  rw [dft,complex_blocks,norm_div,Complex.norm_natCast,div_le_iff₀ (by positivity)]
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=∑ _ ∈ range T, ∑ _ ∈ range B, 2*(16*|(l:ℝ)| / T))
  · apply sum_le_sum;intro q _
    have z : (∑ i ∈ range B, f (B*q+i)*cc (c (B*q))) = 0 := by rw [← sum_mul,h,zero_mul]
    rw [← sub_zero (∑ i ∈ range B, _),← z,← sum_sub_distrib]
    apply (norm_sum_le _ _).trans
    apply sum_le_sum;intro i hi
    rw [← mul_sub,← map_sub,norm_mul,Complex.norm_conj]
    exact mul_le_mul (hf _) (s q i (mem_range.mp hi)) (norm_nonneg _) (by norm_num)
  simp only [sum_const,card_range,nsmul_eq_mul,Nat.cast_mul]
  right;ring

end Mid
end Cost
end
end AuxNiceness.C3

/- FilterZ -/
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

theorem residueZ (hm : 0 < M) (k : ℤ) : modW M k < M := by
  unfold modW
  have := Int.emod_lt_of_pos k (by exact_mod_cast hm : (0:ℤ)<M)
  omega

theorem extractZ (hm : 0 < M) (k : ℤ) (a : ℕ → ℂ) :
    dft M (fun x => ∑ i ∈ range M, a i * χ M i x) (modW M k) = a (modW M k) := by
  rw [dft,div_eq_iff (by exact_mod_cast hm.ne' : (M:ℂ) ≠ 0)]
  simp only [sum_mul,mul_assoc]
  rw [sum_comm]
  simp only [← mul_sum]
  rw [sum_eq_single_of_mem _ (mem_range.mpr (residueZ hm k))]
  · simp only [χ,root_orthogonal hm (residueZ hm k) (residueZ hm k),↓reduceIte]
  intro i hi ne
  simp only [χ,root_orthogonal hm (mem_range.mp hi) (residueZ hm k),ne,↓reduceIte,Nat.cast_zero,mul_zero]

theorem contractZ (hm : 0 < M) (hv : 0 < V) (h : V ≤ M) (k : ℤ) (f : ℕ → ℂ) :
    ‖dft M (fun x => blurX M V f (x/(M:ℝ))) (modW M k)‖ ≤ ‖dft M f (modW M k)‖ := by
  have eq : (fun x : ℕ => blurX M V f (x/(M:ℝ))) = filtered M V f := by
    funext x;exact exact_filter hm V f x
  rw [eq,show filtered M V f = _ from funext (filtered_eq hm V f),extractZ hm,spectrum,norm_mul]
  have hs := symbol_bound hm h hv (modW M k)
  rw [Complex.normSq_eq_norm_sq] at hs
  exact mul_le_of_le_one_right (norm_nonneg _) (le_of_sq_le_sq (by simpa using hs) (by norm_num))

theorem exchangeZ (M S U j : ℕ) (z : ℝ) (f : ℕ → ℕ → ℂ) :
    dft M (fun x => blurX S U (fun i => f i x) z) j =
      blurX S U (fun i => dft M (f i) j) z := by
  simp only [dft,blurX,div_eq_mul_inv,sum_mul,mul_assoc,mul_sum]
  rw [sum_comm]

theorem swapZ (M V : ℕ) (f : ℕ → ℕ → ℂ) (y z : ℝ) :
    blurX M V (fun i => blurX M V (f i) z) y =
    blurX M V (fun i => blurX M V (fun j => f j i) y) z := by
  simp only [blurX,mul_sum];rw [sum_comm]
  apply sum_congr rfl;intro _ _;apply sum_congr rfl;intro _ _;ring

def highSliceZ (M : ℕ) (l : ℤ) (f : SpaceX → ℂ) (x y : ℝ) :=
  dft M (fun i => f (x,y,i/(M:ℝ))) (modW M l)
def lowSliceZ (M : ℕ) (k : ℤ) (f : SpaceX → ℂ) (x y : ℝ) :=
  dft M (fun i => f (x,i/(M:ℝ),y)) (modW M k)

theorem high_filterZ (hd : 0 < D) (hb : 0 < B) (ht : 0 < T)
    (hu : 0 < U) (hv : 0 < V) (hs : U ≤ D*T^2) (hm : V ≤ D*(B*T))
    (hf : ∀ i j k, ‖F i j k‖ ≤ 2) (hc : ∀ i j q, ∑ r ∈ range B, F i j (B*q+r) = 0)
    (l : ℤ) (x y : ℝ) :
    ‖highSliceZ (D*(B*T)) l (smoothX (D*T^2) (D*(B*T)) U V
      (tableY D (T^2) (B*T) F)) x y‖ ≤ 32*|(l:ℝ)| / T := by
  unfold highSliceZ smoothX
  rw [exchangeZ]
  apply capX (by positivity) hu hs
  intro i _
  rw [exchangeZ]
  apply capX (by positivity) hv hm
  intro j _
  apply (contractZ (by positivity) hv hm _ _).trans
  exact (aliasZ hd (Nat.mul_pos hb ht) l (F (i/D%T^2) (j/D%(B*T)))).trans
    (highZ hb ht l _ (hf _ _) (hc _ _))

theorem low_filterZ (hd : 0 < D) (hb : 0 < B) (ht : 0 < T)
    (hu : 0 < U) (hv : 0 < V) (hs : U ≤ D*T^2) (hm : V ≤ D*(B*T))
    (hc : ∀ i j r, r < T → ∑ a ∈ range B, F i (r+T*a) j = 0)
    (hk : (B:ℤ) ∣ k) (x y : ℝ) :
    lowSliceZ (D*(B*T)) k (smoothX (D*T^2) (D*(B*T)) U V
      (tableY D (T^2) (B*T) F)) x y = 0 := by
  apply norm_le_zero_iff.mp
  unfold lowSliceZ smoothX
  rw [exchangeZ]
  apply capX (by positivity) hu hs
  intro i _
  conv => lhs;arg 1;arg 2;ext n;rw [swapZ]
  rw [exchangeZ]
  apply capX (by positivity) hv hm
  intro j _
  apply (contractZ (by positivity) hv hm _ _).trans
  apply (aliasZ hd (Nat.mul_pos hb ht) k (fun c => F (i/D%T^2) c (j/D%(B*T)))).trans
  rw [lowZ hb ht hk _ (hc _ _),norm_zero]

end Mid
end Cost
end
end AuxNiceness.C3

/- OrthZ -/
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

variable {A K C : ℝ} {I : Finset ToneW} {a : ToneW → ℂ}
def embedZ (p : ToneW) : Mode := ⟨0,0,p.a,p.k,p.l⟩
def tonesZ (A K : ℝ) :=
  (width A ×ˢ width K ×ˢ width K).image (fun z => (⟨z.1,z.2.1,z.2.2⟩ : ToneW))

theorem tones_memZ : p ∈ tonesZ A K ↔ boxX A K p := by
  cases p
  simp [tonesZ,boxX,width_mem]

theorem spatial_orthZ (hm : 0 < M) (hl : 0 < L)
    (ha : |(p.a:ℝ)| + |(q.a:ℝ)| < L) (hk : |(p.k:ℝ)| + |(q.k:ℝ)| < L)
    (hh : |(p.l:ℝ)| + |(q.l:ℝ)| < L) :
    (∑ x ∈ nodes M L, waveX p (sampleX L x).2.2 * cc (waveX q (sampleX L x).2.2)) =
      if p=q then ((nodes M L).card:ℂ) else 0 := by
  have e : codeX L (embedZ p) = codeX L (embedZ q) ↔ p=q := by
    refine ⟨fun h => ?_,fun h => by rw [h]⟩
    simp only [codeX,embedZ,Prod.mk.injEq] at h
    have a := mod_injL ha h.2.2.1
    have b := mod_injL hk h.2.2.2.1
    have c := mod_injL hh h.2.2.2.2
    cases p;cases q;simp_all only
  have z := tensor_orth hm hl (code_mem hl (p:=embedZ p) hm) (code_mem hl (p:=embedZ q) hm)
  have w (p : ToneW) (x : DomainX) : modeX M (embedZ p) x = waveX p x.2.2 := by
    simp [modeX,embedZ,χ,show turnZ 0 = 1 by simp [turnZ]]
  simpa only [← tensor_eval hl,w,e] using z

theorem bounded_energyZ (hs : ∀ p ∈ I, boxX A K p)
    (h : ∀ z, ‖∑ p ∈ I, a p * waveX p z‖ ≤ C) :
    ∑ p ∈ I, ‖a p‖^2 ≤ C^2 := by
  obtain ⟨L,l⟩ := exists_nat_gt (2*(|A|+|K|))
  have hl : 0 < L := by exact_mod_cast (show (0:ℝ) < L by linarith [abs_nonneg A,abs_nonneg K])
  refine orth_energy I (nodes 1 L) (by simp [nodes,hl]) a
    (fun p x => waveX p (sampleX L x).2.2) ?_ (fun x _ => h _)
  intro p hp q hq
  obtain ⟨a,b,c⟩ := hs p hp
  obtain ⟨d,e,f⟩ := hs q hq
  apply spatial_orthZ (by decide) hl <;> linarith [le_abs_self A,le_abs_self K,abs_nonneg A,abs_nonneg K]

theorem extract_waveZ (hm : 0 < M) (k : ℤ) (g : ToneW → ℤ)
    (b : ToneW → ℂ) (I : Finset ToneW)
    (h : ∀ p ∈ I, |(g p:ℝ)| + |(k:ℝ)| < M) :
    dft M (fun i => ∑ p ∈ I, b p * turnZ ((g p:ℝ)*i/M)) (modW M k) =
      ∑ p ∈ I.filter (fun p => g p=k), b p := by
  rw [dft,div_eq_iff (by exact_mod_cast hm.ne' : (M:ℂ) ≠ 0),sum_filter]
  simp only [sum_mul,mul_assoc,← charZ hm]
  rw [sum_comm]
  apply sum_congr rfl;intro p hp
  have e : modW M (g p)=modW M k ↔ g p=k := ⟨mod_injL (h p hp),congrArg _⟩
  rw [← mul_sum]
  simp only [χ,root_orthogonal hm (residueZ hm _) (residueZ hm _),e]
  split <;> simp

end Mid
end Cost
end
end AuxNiceness.C3

/- SliceZ -/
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

theorem high_energyZ (hm : 0 < M) (hs : ∀ p ∈ I, boxX A K p)
    (he : ∀ z, f z = ∑ p ∈ I, a p * waveX p z)
    (h : ∀ p ∈ I, |(p.l:ℝ)| + |(l:ℝ)| < M)
    (hf : ∀ x y, ‖highSliceZ M l f x y‖ ≤ C) :
    ∑ p ∈ I.filter (fun p => p.l=l), ‖a p‖^2 ≤ C^2 := by
  apply bounded_energyZ (fun p hp => hs p (mem_filter.mp hp).1)
  intro z
  let b := fun p => a p * turnZ (p.a*z.1+p.k*z.2.1)
  have eq (i : ℕ) : f (z.1,z.2.1,i/(M:ℝ)) =
      ∑ p ∈ I, b p * turnZ ((p.l:ℝ)*i/M) := by
    rw [he];apply sum_congr rfl;intro p _
    simp only [b,waveX,← mul_assoc,← mul_div_assoc,turn_add]
  have d := hf z.1 z.2.1
  simp only [highSliceZ,eq,extract_waveZ hm l ToneW.l b I h] at d
  have w : (∑ p ∈ I.filter (fun p => p.l=l), a p * waveX p z) =
      (∑ p ∈ I.filter (fun p => p.l=l), b p)*turnZ (l*z.2.2) := by
    rw [sum_mul];apply sum_congr rfl;intro p hp
    rw [waveX,(mem_filter.mp hp).2,turn_add,mul_assoc]
  rw [w,norm_mul,turn_norm,mul_one];exact d

theorem low_zeroZ (hm : 0 < M) (hs : ∀ p ∈ I, boxX A K p)
    (he : ∀ z, f z = ∑ p ∈ I, a p * waveX p z)
    (h : ∀ p ∈ I, |(p.k:ℝ)| + |(k:ℝ)| < M)
    (hf : ∀ x y, lowSliceZ M k f x y = 0) (hp : p ∈ I) (hk : p.k=k) : a p = 0 := by
  have d : ∑ p ∈ I.filter (fun p => p.k=k), ‖a p‖^2 ≤ (0:ℝ)^2 := by
    apply bounded_energyZ (fun p hp => hs p (mem_filter.mp hp).1)
    intro z
    let b := fun p => a p * turnZ (p.a*z.1+p.l*z.2.2)
    have eq (i : ℕ) : f (z.1,i/(M:ℝ),z.2.2) =
        ∑ p ∈ I, b p * turnZ ((p.k:ℝ)*i/M) := by
      rw [he];apply sum_congr rfl;intro p _
      simp only [b,waveX,mul_assoc,← turn_add]
      congr 2;ring
    have c := hf z.1 z.2.2
    simp only [lowSliceZ,eq,extract_waveZ hm k ToneW.k b I h] at c
    have w : (∑ p ∈ I.filter (fun p => p.k=k), a p * waveX p z) =
        (∑ p ∈ I.filter (fun p => p.k=k), b p)*turnZ (k*z.2.1) := by
      rw [sum_mul];apply sum_congr rfl;intro p hp
      simp only [b,waveX,(mem_filter.mp hp).2,mul_assoc,← turn_add]
      congr 2;ring
    simp [w,c]
  have b := (single_le_sum (f:=fun p => ‖a p‖^2) (fun _ _ => sq_nonneg _)
    (mem_filter.mpr ⟨hp,hk⟩)).trans d
  exact norm_eq_zero.mp (le_antisymm (le_of_sq_le_sq b le_rfl) (norm_nonneg _))

end Mid
end Cost
end
end AuxNiceness.C3

/- CenterZ -/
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

variable {W : ℕ}
theorem mesh_roomZ (sc : Scale N B T P W E) :
    4*(degC B T E:ℝ) < ((N^2*(B*T):ℕ):ℝ) := by
  have h := sc.large
  have ep : 0 < E := by linarith
  have hb := sc.bp
  have ht := sc.tp
  have c : E^10 ≤ N := by
    apply le_trans _ (sc.realfit (i:=0) (j:=1) (by decide) (by decide))
    rw [pow_zero,one_mul,pow_one]
    exact (pow_le_pow_right₀ (by linarith) (by decide : 10 ≤ 100000)).trans sc.slack
  have l : 4*E^8 ≤ E^10 := by
    rw [show E^10=E^2*E^8 by ring];gcongr;nlinarith
  have n : 1 < (N:ℝ) := by linarith [le_self_pow₀ (by linarith : 1 ≤ E) (by decide : 10 ≠ 0)]
  push_cast
  calc
    _ ≤ 4*((B:ℝ)*T*E^8) := mul_le_mul_of_nonneg_left (Nat.floor_le (by positivity)) (by norm_num)
    _ = 4*E^8*(B*T) := by ring
    _ < _ := mul_lt_mul_of_pos_right ((l.trans c).trans_lt (by nlinarith)) (by positivity)

def baseZ (B T : ℕ) (E : ℝ) := tonesZ (degS T E) (2*degC B T E)

theorem centeredZ (sc : Scale N B T P W E) (ht : T^2 ≤ B)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) :
    ∃ a b : ToneW → ℂ,
      (∀ z, modelY N B T E (lowPart B T F) z = ∑ p ∈ baseZ B T E, a p * waveX p z) ∧
      (∀ z, modelY N B T E (topPart B T F) z = ∑ p ∈ baseZ B T E, b p * waveX p z) ∧
      (∀ p ∈ baseZ B T E, (B:ℤ) ∣ p.k → a p = 0) ∧
      (∀ l : ℤ, ∑ p ∈ (baseZ B T E).filter (fun p => p.l=l), ‖b p‖^2 ≤
        (32*|(l:ℝ)| / T)^2) := by
  have m (G : Test) : ∃ a : ToneW → ℂ, ∀ z, modelY N B T E G z =
      ∑ p ∈ baseZ B T E, a p * waveX p z :=
    (smoothX_band _ _ _ _ _).collect _ (fun _ h => tones_memZ.mpr h)
  obtain ⟨a,ea⟩ := m (lowPart B T F)
  obtain ⟨b,eb⟩ := m (topPart B T F)
  have box (p) (hp : p ∈ baseZ B T E) := tones_memZ.mp hp
  have room := mesh_roomZ sc
  have np := sc.np
  have t := sc.tp
  have d := sc.bp
  obtain ⟨hu,hv,hs,hm⟩ := lengthsY sc ht
  refine ⟨a,b,ea,eb,?_,?_⟩
  · intro p hp h
    apply low_zeroZ (M:=N^2*(B*T)) (by positivity) box ea _
      (low_filterZ (by positivity) d t hu hv hs hm (low_center d F) h) hp rfl
    intro q hq;linarith [(box p hp).2.1,(box q hq).2.1]
  intro l
  by_cases hl : |(l:ℝ)| ≤ 2*degC B T E
  · apply high_energyZ (M:=N^2*(B*T)) (by positivity) box eb _
      (high_filterZ (by positivity) d t hu hv hs hm
        (fun i j k => (centered_bounds B T F hf i j k).2) (top_center d F) l)
    intro q hq;linarith [(box q hq).2.2]
  have z : (baseZ B T E).filter (fun p => p.l=l) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro p h
    exact hl ((mem_filter.mp h).2 ▸ (box p (mem_filter.mp h).1).2.2)
  rw [z,sum_empty];positivity

end Mid
end Cost
end
end AuxNiceness.C3

/- DiscardZ -/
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
variable {c : ℕ → ToneW → ℂ} {J : ℕ}
def termZ (P M D u n : ℕ) (c : ℕ → ToneW → ℂ) (p : ToneW) :=
  c n (shearZ D u p) * cc (c (n+P*u) p * multZ M D u p)

def colZ (P T M D u : ℕ) (c : ℕ → ToneW → ℂ) (s : Finset ToneW) :=
  ∑ n ∈ range (P*(T-u)), ∑ p ∈ s, termZ P M D u n c p

structure GroupZ (A : ℝ) (I : Finset ToneW) (c : ℕ → ToneW → ℂ) : Prop where
  support : ∀ p ∈ I, |(p.a:ℝ)| ≤ A
  outside : ∀ n p, p ∉ I → c n p = 0
  energy : ∀ n, ∑ p ∈ I, ‖c n p‖^2 ≤ 1

theorem shear_injZ (D u : ℕ) : Function.Injective (shearZ D u) := by
  rintro ⟨a,k,l⟩ ⟨b,i,j⟩ h
  simp only [shearZ,ToneW.mk.injEq] at h
  obtain ⟨h,rfl,rfl⟩ := h
  simp_all

theorem GroupZ.one (g : GroupZ A I c) (P M D u n J : ℕ) (s : Finset ToneW) :
    2*(J:ℝ)*‖∑ p ∈ s, termZ P M D u n c p‖ ≤ 1 +
      ∑ p ∈ s, (J:ℝ)^2*‖gatedZ M D u A p‖^2*‖c (n+P*u) p‖^2 := by
  have z : ∑ p ∈ s, ‖c n (shearZ D u p)‖^2 ≤ 1 := by
    rw [← sum_image (g:=shearZ D u) (f:=fun p => ‖c n p‖^2) (shear_injZ D u).injOn]
    apply le_trans (b:=∑ p ∈ s.image (shearZ D u) ∪ I, ‖c n p‖^2)
    · exact sum_le_sum_of_subset_of_nonneg subset_union_left (fun _ _ _ => sq_nonneg _)
    rw [← sum_subset subset_union_right (fun p _ h => by rw [g.outside n p h];simp)]
    exact g.energy n
  apply le_trans _ (add_le_add z le_rfl)
  apply (mul_le_mul_of_nonneg_left (norm_sum_le _ _) (by positivity)).trans
  rw [mul_sum,← sum_add_distrib]
  apply sum_le_sum;intro p _
  have eq : termZ P M D u n c p =
      c n (shearZ D u p)*cc (c (n+P*u) p * gatedZ M D u A p) := by
    by_cases hp : p ∈ I
    · by_cases hq : shearZ D u p ∈ I
      · rw [termZ,gatedZ,ite_eq_left (show fitsZ D u A p from ⟨g.support p hp,g.support _ hq⟩)]
      simp [termZ,g.outside _ _ hq]
    simp [termZ,g.outside _ _ hp]
  rw [eq,norm_mul,Complex.norm_conj,norm_mul]
  linarith only [sq_nonneg (‖c n (shearZ D u p)‖-J*‖gatedZ M D u A p‖*‖c (n+P*u) p‖)]

theorem GroupZ.column (g : GroupZ A I c) (P M D J : ℕ) (hu : u < T) (s : Finset ToneW) :
    2*(J:ℝ)*‖colZ P T M D u c s‖ ≤ ((P*T:ℕ):ℝ) +
      ∑ p ∈ s, (J:ℝ)^2*‖gatedZ M D u A p‖^2*(∑ n ∈ range (P*T), ‖c n p‖^2) := by
  unfold colZ
  apply (mul_le_mul_of_nonneg_left (norm_sum_le _ _) (by positivity)).trans
  rw [mul_sum]
  apply (sum_le_sum fun n _ => g.one P M D u n J s).trans
  rw [sum_add_distrib,sum_comm (t:=s),sum_const,card_range,nsmul_eq_mul,mul_one]
  apply add_le_add (Nat.cast_le.mpr (Nat.mul_le_mul_left P (Nat.sub_le _ _)))
  apply sum_le_sum;intro p _
  rw [← mul_sum]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply interval_cap (e:=fun n => ‖c n p‖^2) (fun _ => sq_nonneg _)
  rw [← mul_add,Nat.add_sub_of_le hu.le]

theorem GroupZ.discard (g : GroupZ A I c) (hm : M=2^e) (hr : R=2^r) (hd : 0 < D)
    (ht : 0 < T) (hRT : R ∣ T) (hA : 4*(R:ℝ)^5*A < M*T) (hJ : J^2 ≤ R) (P : ℕ) :
    2*(J:ℝ)*(∑ u ∈ range T, ‖colZ P T M D u c (I.filter (fun p => ¬ keepZ M R p))‖) ≤
      5*T*↑(P*T:ℕ) := by
  let s := I.filter (fun p => ¬ keepZ M R p)
  let w := fun p => ∑ n ∈ range (P*T), ‖c n p‖^2
  have ws : ∑ p ∈ s, w p ≤ ((P*T:ℕ):ℝ) := by
    unfold w; rw [sum_comm]
    apply le_trans (b:=∑ _ ∈ range (P*T), (1:ℝ))
    · exact sum_le_sum fun n _ => (sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
        (fun _ _ _ => sq_nonneg _)).trans (g.energy n)
    simp
  have z := sum_le_sum (s:=range T) fun u hu => g.column P M D J (mem_range.mp hu) s
  rw [← mul_sum,sum_add_distrib,sum_const,card_range,nsmul_eq_mul,sum_comm (t:=s)] at z
  have b (p) (hp : p ∈ s) :
      ∑ u ∈ range T, (J:ℝ)^2*‖gatedZ M D u A p‖^2*w p ≤ 4*T*w p := by
    rw [← sum_mul,← mul_sum]
    apply mul_le_mul_of_nonneg_right _ (sum_nonneg fun _ _ => sq_nonneg _)
    exact (mul_le_mul_of_nonneg_right (by exact_mod_cast hJ : (J:ℝ)^2 ≤ R)
      (sum_nonneg fun _ _ => sq_nonneg _)).trans (shear_meanZ hm hr hd ht hRT hA (mem_filter.mp hp).2)
  apply z.trans
  apply add_le_add le_rfl (sum_le_sum b) |>.trans
  rw [← mul_sum]
  linarith only [mul_le_mul_of_nonneg_left ws (Nat.cast_nonneg (α:=ℝ) T)]

end Mid
end Cost
end
end AuxNiceness.C3

/- GramZ -/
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
variable {c : ℕ → ToneW → ℂ} {J : ℕ}
def enoughZ (L D u : ℕ) (I : Finset ToneW) := ∀ p ∈ I, ∀ q ∈ I,
    |(q.a:ℝ)| + |((shearZ D u p).a:ℝ)| < L ∧
    |(q.k:ℝ)| + |((shearZ D u p).k:ℝ)| < L ∧
    |(q.l:ℝ)| + |((shearZ D u p).l:ℝ)| < L

theorem split_gridZ (M L : ℕ) (g : DomainX → ℂ) (x : ℝ) :
    mixX M L g x = (∑ r ∈ range M, ∑ w ∈ nodes 1 L,
      g (r,x,(sampleX L w).2.2))/((M:ℂ)*(nodes 1 L).card) := by
  simp only [mixX,nodes,sampleX,sum_product,card_product,card_range,range_one,sum_singleton]
  simp

theorem gramZ (g : GroupZ A I c) (hl : 0 < L) (h : enoughZ L D u I)
    (n : ℕ) (hp : p ∈ I) :
    (∑ w ∈ nodes 1 L, (∑ q ∈ I, c n q * waveX q (sampleX L w).2.2) *
       cc (waveX (shearZ D u p) (sampleX L w).2.2)) =
      c n (shearZ D u p) * (nodes 1 L).card := by
  simp only [sum_mul,mul_assoc]
  rw [sum_comm]
  simp only [← mul_sum]
  have z (q) (hq : q ∈ I) := spatial_orthZ (by decide : 0 < 1) hl
    (h p hp q hq).1 (h p hp q hq).2.1 (h p hp q hq).2.2
  by_cases k : shearZ D u p ∈ I
  · rw [sum_eq_single_of_mem _ k,z _ k,ite_eq_left rfl]
    intro q hq hne;rw [z _ hq,ite_eq_right hne,mul_zero]
  rw [g.outside n _ k,zero_mul]
  apply sum_eq_zero
  intro q hq
  rw [z _ hq,ite_eq_right (by intro e;exact k (e ▸ hq)),mul_zero]

theorem mix_pairZ (g : GroupZ A I c) (hb : 0 < B) (ht : 0 < T) (hd : T^2 ∣ B)
    (hl : 0 < L) (h : enoughZ L (B/T^2) u I)
    (n : ℕ) (x : ℝ)
    (a : ∀ z, pairX B T v (4*x) f z = ∑ p ∈ I, c n p * waveX p z)
    (b : ∀ z, pairX B T v (4*x+(u:ℝ)/T) f z = ∑ p ∈ I, c (n+P*u) p * waveX p z) :
    mixX (B*T) L (targetX B T u v f) x = ∑ p ∈ I, termZ P (B*T) (B/T^2) u n c p := by
  let H := (nodes 1 L).card
  let D := B/T^2
  let m := fun r p => chirp (B*T) (modW (B*T) (quadZ u p)) (modW (B*T) (linZ D u p)) 0 r
  have hp : 0 < H := by simp [H,nodes,hl]
  have r (i) (hi : i ∈ range (B*T)) :
      (∑ w ∈ nodes 1 L, targetX B T u v f (i,x,(sampleX L w).2.2)) =
      ∑ p ∈ I, c n (shearZ D u p) * cc (c (n+P*u) p * m i p) * H := by
    have d : B = B/T^2*T^2 := (Nat.div_mul_cancel hd).symm
    simp only [targetX,fourX,Nat.mod_eq_of_lt (mem_range.mp hi),Int.cast_natCast,a,b,
      vertical_waveZ hb ht d,map_sum,mul_sum]
    rw [sum_comm]
    apply sum_congr rfl;intro p hp'
    have z := gramZ g hl h n hp'
    rw [show c n (shearZ D u p) * cc (c (n+P*u) p * m i p) * H =
      c n (shearZ D u p) * (nodes 1 L).card * cc (c (n+P*u) p * m i p) by unfold H;ring,← z,sum_mul]
    apply sum_congr rfl;intro w _
    simp only [map_mul,m,D];ring
  rw [split_gridZ,sum_congr rfl r,sum_comm,div_eq_mul_inv,sum_mul]
  apply sum_congr rfl; intro p _
  rw [← div_eq_mul_inv,← sum_mul,← mul_sum,← map_sum,← mul_sum]
  change c n (shearZ D u p) * cc (c (n+P*u) p * ∑ i ∈ range (B*T), m i p) * (H:ℂ) /
    ((↑(B*T:ℕ):ℂ)*H) = c n (shearZ D u p) * cc (c (n+P*u) p * ((∑ i ∈ range (B*T), m i p) / (↑(B*T:ℕ):ℂ)))
  rw [map_mul,map_mul,map_div₀,Complex.conj_natCast]
  have hh : (H:ℂ) ≠ 0 := by exact_mod_cast hp.ne'
  field_simp

end Mid
end Cost
end
end AuxNiceness.C3

/- PairsZ -/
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

def indexZ (B T v : ℕ) (i : ToneW × ToneW) : ToneW :=
  ⟨((B/T:ℕ):ℤ)*(i.1.a-i.2.a)-3*i.2.k*v,i.1.k-i.2.k,i.1.l-i.2.l⟩

def phaseZ (B T v : ℕ) (x : ℝ) (q : ToneW) :=
  -(2*q.a*v/(T:ℝ)+3*q.k*(v:ℝ)^2/B)*x - 3*q.l*v/(T:ℝ)*x^2

def indicesZ (B T v : ℕ) (I : Finset ToneW) := (I ×ˢ I).image (indexZ B T v)
def groupZ (N B T v : ℕ) (I : Finset ToneW) (a : ToneW → ℂ) (n : ℕ) (p : ToneW) :=
  ∑ i ∈ (I ×ˢ I).filter (fun i => indexZ B T v i=p),
    (a i.1 * cc (a i.2)) * turnZ (phaseZ B T v (n/(N:ℝ)) i.2)

theorem hWaveZ (B T v : ℕ) (x : ℝ) (p q : ToneW) (z : SpaceX) :
    waveX p (shearX (B/T:ℕ) 0 0 (0,0,0) z) *
      cc (waveX q (shearX (B/T:ℕ) (3*(v:ℤ)) 0 (horizontalX B T v x) z)) =
    turnZ (phaseZ B T v x q) * waveX (indexZ B T v (p,q)) z := by
  simp only [waveX,shearX,indexZ,horizontalX,phaseZ,← turn_neg,← turn_add]
  congr 1;push_cast;ring

theorem pair_seriesZ (he : ∀ z, f z = ∑ p ∈ I, a p * waveX p z)
    (N B T v n : ℕ) (z : SpaceX) :
    pairX B T v (n/(N:ℝ)) f z = ∑ p ∈ indicesZ B T v I, groupZ N B T v I a n p * waveX p z := by
  have hm : ∀ i ∈ I ×ˢ I, indexZ B T v i ∈ indicesZ B T v I := fun i h => mem_image_of_mem _ h
  simp only [pairX,he,map_sum,sum_mul_sum]
  rw [← sum_product' (s:=I) (t:=I),← sum_fiberwise_of_maps_to hm]
  apply sum_congr rfl;intro p _
  rw [groupZ,sum_mul]
  apply sum_congr rfl;intro i hi
  rw [← (mem_filter.mp hi).2,mul_assoc (a i.1 * _),← hWaveZ B T v _ i.1 i.2,map_mul]
  ring

def reachZ (B T Y : ℕ) (A K : ℝ) := 2*A*↑(B/T:ℕ)+3*K*Y
theorem reach_boundZ (hs : ∀ p ∈ I, boxX A K p) (hv : v ≤ Y)
    (hp : p ∈ indicesZ B T v I) : boxX (reachZ B T Y A K) (2*K) p := by
  obtain ⟨⟨i,j⟩,h,rfl⟩ := mem_image.mp hp
  obtain ⟨a,b,c⟩ := hs i (mem_product.mp h).1
  obtain ⟨d,e,f⟩ := hs j (mem_product.mp h).2
  simp only [boxX,indexZ,reachZ]
  simp only [Int.cast_sub, Int.cast_mul, Int.cast_natCast, Int.cast_ofNat]
  refine ⟨?_,(abs_sub _ _).trans (by linarith),(abs_sub _ _).trans (by linarith)⟩
  apply (abs_sub _ _).trans
  rw [abs_mul,abs_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) (B/T)),
      abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) v),abs_of_pos (by norm_num : (0:ℝ)<3),mul_comm (2*A)]
  have l := (abs_sub (i.a:ℝ) j.a).trans (by linarith : |(i.a:ℝ)|+|(j.a:ℝ)| ≤ 2*A)
  have w : (v:ℝ) ≤ Y := by exact_mod_cast hv
  have : 0 ≤ K := (abs_nonneg _).trans e
  gcongr

end Mid
end Cost
end
end AuxNiceness.C3

/- GridZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

variable {u v x y s A : ℕ} {κ : ℤ}
def wideZ (B T L : ℕ) (E : ℝ) :=
  0 < L ∧ ∀ p q : Mode, supported B T E p → supported B T E q → codeX L p = codeX L q → p=q

set_option maxRecDepth 4096 in
theorem wide_gridZ (B T : ℕ) (E : ℝ) (C : ℝ) :
    ∃ L : ℕ, C < L ∧ wideZ B T L E := by
  let Q : ℝ := 2*((B:ℝ)*T*E^60+B^2*E^16+B*T*E^16)
  have both (x y : ℝ) : ∃ l : ℕ, x < l ∧ y < l := by
    obtain ⟨l,h⟩ := exists_nat_gt (max x y)
    exact ⟨l,(le_max_left x y).trans_lt h,(le_max_right x y).trans_lt h⟩
  obtain ⟨L,cl,hL⟩ := both C Q
  unfold Q at hL
  have a : 0 ≤ (B:ℝ)*T*E^60 := by positivity
  have b : 0 ≤ (B:ℝ)^2*E^16 := by positivity
  have c : 0 ≤ (B:ℝ)*T*E^16 := by positivity
  refine ⟨L,cl,by exact_mod_cast (show (0:ℝ)<L by linarith),?_⟩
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

theorem grid_meanZ (hd : 0 < B*T) (w : wideZ B T L E) :
    ∀ p ∈ pool B T E, ∀ x : DomainX,
      mixX (B*T) L (modeX (B*T) p) x.2.1 =
        if retained p then modeX (B*T) p x else 0 := by
  obtain ⟨hl,hi⟩ := w
  have hz : turnZ 0 = 1 := by simp [turnZ]
  have z : supported B T E originX := by
    simp only [supported,originX,Int.cast_zero,abs_zero]
    exact ⟨hd,by positivity,by positivity,by positivity,by positivity⟩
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

theorem mix_gridZ {G : DomainX → ℂ} (w : wideZ B T L E) (e : ExpansionX B T E G) (h : Scale N B T V W E) :
    ∀ x y : ℕ, x ≤ y → y ≤ N →
    ‖(∑ n ∈ Ico x y, G (pathX N B T n)) -
      ∑ n ∈ Ico x y, mixX (B*T) L G (n/(4*(N:ℝ)))‖ ≤ 2*(53*16*N/E^73000) := by
  have he := grid_meanZ (Nat.mul_pos h.bp h.tp) w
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
  intro x y hx hy
  have ee (n : ℕ) := eq (pathX N B T n)
  simp only [pathX] at ee
  simpa only [pathX,ee] using e.drop h hx hy

theorem plain_gridZ (w : wideZ B T L E) (sc : Scale N B T R W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (hu : u ≤ T) (hv : v ≤ T)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E) :
    ∀ x y : ℕ, x ≤ y → y ≤ N →
      ‖(∑ n ∈ Ico x y, blockY P u v (smoothedY N B T E F) n) -
        ∑ n ∈ Ico x y, mixX (B*T) L (targetY N B T E u v F) (n/(4*(N:ℝ)))‖ ≤
        5*N/E^50 := by
  obtain ⟨a,b⟩ := meshY sc.np sc.tp sc.bp
  have h := ScaleX_ready sc (Nat.le_of_dvd sc.bp htb) a b
    (u:=u) (v:=v) (by simpa using hu) (by simpa using hv)
    (F:=tableY (N^2) (T^2) (B*T) F) (fun _ _ _ _ _ _ => (hf _ _ _).trans (by norm_num))
  obtain ⟨e⟩ := expansionX h
  intro x y hx hy
  have z := sum_cornerY sc hn htb hpb hf hu hv hx hy 0
  simp only [zero_mul,show turnZ 0 = 1 by simp [turnZ],mul_one] at z
  have d := mix_gridZ w e sc x y hx hy
  have ep : 0 < E := by linarith
  have r := (pass_mix hy (Nat.mul_pos sc.bp sc.tp) w.1 _ _ (by positivity) (fun _ hn r z =>
    (h.transfer hs hn r z).trans (rateX sc.bp sc.tp he hw)) d).trans (error_plainX N he)
  change ‖(∑ n ∈ Ico x y, targetY N B T E u v F (pathX N B T n)) - ∑ n ∈ Ico x y, mixX (B*T) L (targetY N B T E u v F) (n/(4*(N:ℝ)))‖ ≤ 3*N/E^50 at r
  exact ((norm_sub_le_norm_sub_add_norm_sub _ _ _).trans (add_le_add z r)).trans (by right;ring)

theorem signed_gridZ {s : ℕ} (w : wideZ B T L E) (sc : Scale N B T R W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (hy : Y ≤ T)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E) :
    fourth P T Y (fun w y z => smoothedY N B T E F (w+y+P*z)) ≤
      4*(aggregateY P N B T Y E F (fun _ _ => L) + Y*(T:ℝ)*Y*(5*N/E^50+2*Y)) := by
  have h (u v : ℕ) := plain_gridZ w sc hn htb hpb hf (min_le_right u T) (min_le_right v T) he hs hw
  let f := smoothedY N B T E F
  have cf (i) : ‖f i‖ ≤ 1 := capY sc (Nat.le_of_dvd sc.bp htb) hf _
  have r (v : ℕ) (hv : v ∈ range Y) (u : ℕ) (hu : u ∈ range T) :
      (∑ y ∈ range (Y-v), ∑ n ∈ range (P*(T-u)), (blockY P u v f (n+y)).re) ≤
        ((Y-v:ℕ):ℝ)*gridMeanY P N B T E F u v L + Y*(5*N/E^50+2*Y) := by
    have b := h u v 0 (P*(T-u)) (by omega) (by rw [hn];exact Nat.mul_le_mul_left P (Nat.sub_le _ _))
    rw [min_eq_left (mem_range.mp hu).le,min_eq_left ((mem_range.mp hv).le.trans hy),
      Nat.Ico_zero_eq_range] at b
    have d := (Complex.re_le_norm _).trans b
    rw [Complex.sub_re] at d
    let G := gridMeanY P N B T E F u v L
    have z : (∑ n ∈ range (P*(T-u)), (blockY P u v f n).re) ≤ G + 5*N/E^50 := by
      rw [← Complex.re_sum,add_comm]
      exact sub_le_iff_le_add.mp d
    apply le_trans (b:=∑ _ ∈ range (Y-v), (G + (5*N/E^50+2*Y)))
    · apply sum_le_sum;intro y yy
      apply (signed_edgeY _ _ (fun i => (blockY P u v f i).re)
        (fun i => (Complex.abs_re_le_norm _).trans (block_capY cf _ _ _ _))).trans
      rw [← add_assoc]
      exact add_le_add z (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr
        ((mem_range.mp yy).le.trans (Nat.sub_le _ _))) (by norm_num))
    rw [sum_const,card_range,nsmul_eq_mul,mul_add]
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.sub_le _ _)) (by positivity))
  apply (rectY P T Y f).trans
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  apply (sum_le_sum fun v hv => sum_le_sum fun u hu => r v hv u hu).trans
  simp only [aggregateY,sum_add_distrib,sum_const,card_range,nsmul_eq_mul]
  right;ring

theorem comparison_gridZ {s : ℕ} (w : wideZ B T L E) (sc : Scale N B T R W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (hy : Y ≤ T) (yp : 0 < Y) (hp : Y ≤ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (a Z : ℕ → ℂ) (ha : ∀ i, ‖a i‖ ≤ 1) (hz : ∀ i, ‖Z i‖ ≤ 1) :
      (lossFreeY P N B T Y E F a Z*Y)^4 ≤
        ((P:ℝ)*Y)^2 * (P*(T*T:ℝ)*
          (4*(aggregateY P N B T Y E F (fun _ _ => L) + Y*(T:ℝ)*Y*(5*N/E^50+2*Y)))) := by
  have q := signed_gridZ w sc hn htb hpb hf hy he hs hw
  let Z' := extendY N Z
  let f := smoothedY N B T E F
  have hz' (i) : ‖Z' i‖ ≤ 1 := hz _
  have t := Nat.le_of_dvd sc.bp htb
  have cf (i) : ‖f i‖ ≤ 1 := capY sc t hf _
  have eq : (∑ n ∈ range N, a (n%P)*Z n*testY P N B T F n) =
      ∑ n ∈ range N, a (n%P)*Z' n*testY P N B T F n := by
    apply sum_congr rfl;intro i hi
    have := mem_range.mp hi
    simp [Z',extendY,min_eq_left (by omega : i ≤ N-1)]
  have b := weightedY sc hn t (by linarith) hf (fun i => a (i%P)*Z' i) (fun i => by
    rw [norm_mul];exact (mul_le_of_le_one_left (norm_nonneg _) (ha _)).trans (hz' _))
  have m := (norm_le_norm_sub_add _ _).trans (add_le_add b (freezeY hn yp a Z' f ha hz' cf))
  have c := cutY (T:=T) hp Z' hz'
  have j : ((jumpsY (P*(T+1)) Z').card:ℝ) ≤ (jumpsY (N-1) Z).card := Nat.cast_le.mpr (countY _ _ _)
  have l : lossFreeY P N B T Y E F a Z*Y ≤ ‖slide P T Y a (rowsY P Z') (rowsY P f)‖ := by
    rw [← le_div_iff₀ (by positivity),lossFreeY,eq]
    apply max_le (by positivity)
    rw [sub_le_iff_le_add',add_assoc]
    apply m.trans
    exact add_le_add le_rfl (add_le_add (c.trans (add_le_add le_rfl
      (mul_le_mul_of_nonneg_left j (by positivity)))) le_rfl)
  apply (pow_le_pow_left₀ (mul_nonneg (le_max_left _ _) (Nat.cast_nonneg Y)) l 4).trans
  apply (double_cauchy P T Y (fun w y => a (w+y)) (rowsY P Z') (fun w y z => f (w+y+P*z))
    (fun _ _ _ _ => ha _) (fun _ _ _ _ => hz' _)).trans
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left q (by positivity)) (by positivity)

end Mid
end Cost
end
end AuxNiceness.C3

/- ColumnZ -/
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

variable {c : ℕ → ToneW → ℂ}

theorem group_readyZ (hs : ∀ p ∈ I, boxX A K p) (hf : ∀ z, ‖f z‖ ≤ 1)
    (he : ∀ z, f z = ∑ p ∈ I, a p * waveX p z) (hv : v ≤ Y) (N B T : ℕ) :
    GroupZ (reachZ B T Y A K) (indicesZ B T v I) (groupZ N B T v I a) := by
  refine ⟨fun _ h => (reach_boundZ hs hv h).1,?_,?_⟩
  · intro n p hp
    apply sum_eq_zero;intro i hi
    exact (hp (mem_image.mpr ⟨i,(mem_filter.mp hi).1,(mem_filter.mp hi).2⟩)).elim
  intro n
  rw [← one_pow 2]
  apply bounded_energyZ (fun p h => reach_boundZ hs hv h)
  intro z
  rw [← pair_seriesZ he,pairX,norm_mul,Complex.norm_conj]
  exact (mul_le_of_le_one_left (norm_nonneg _) (hf _)).trans (hf _)

theorem column_eqZ (g : GroupZ A I c) (hb : 0 < B) (ht : 0 < T) (hp : 0 < P)
    (hd : T^2 ∣ B) (hn : N=P*T) (hl : 0 < L) (h : enoughZ L (B/T^2) u I)
    (he : ∀ (n : ℕ) z, pairX B T v (n/(N:ℝ)) (modelY N B T E F) z = ∑ p ∈ I, c n p * waveX p z) :
    gridMeanY P N B T E F u v L = (colZ P T (B*T) (B/T^2) u c I).re := by
  unfold gridMeanY colZ
  congr 1
  apply sum_congr rfl;intro n _
  have t : 4*((n:ℝ)/(4*N)) = n/(N:ℝ) := by ring
  have m : (n/(N:ℝ)) + u/(T:ℝ) = ((n+P*u:ℕ):ℝ)/N := by
    rw [hn];push_cast;field_simp
  apply mix_pairZ (v:=v) g hb ht hd hl h
  · intro z;rw [t,he]
  intro z;rw [t,m,he]

def sizeGridZ (D T : ℕ) (A K : ℝ) := 2*|A| + 3*|K| *D*T + 2*|K|

theorem enough_ofZ (hs : ∀ p ∈ I, boxX A K p) (hu : u ≤ T)
    (hl : sizeGridZ D T A K < L) : enoughZ L D u I := by
  intro p hp q hq
  obtain ⟨a,b,c⟩ := hs p hp
  obtain ⟨d,e,f⟩ := hs q hq
  simp only [shearZ,Int.cast_add,Int.cast_mul,Int.cast_natCast,Int.cast_ofNat]
  have m : |3*(p.l:ℝ)*D*u| ≤ 3*|K| *D*T := by
    rw [abs_mul,abs_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) u),
      abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) D),abs_of_pos (by norm_num : (0:ℝ)<3)]
    have k := c.trans (le_abs_self K)
    gcongr
  have x := abs_add_le (p.a:ℝ) (3*(p.l:ℝ)*D*u)
  unfold sizeGridZ at hl
  have y : 0 ≤ 3*|K| *D*T := by positivity
  refine ⟨?_,?_,?_⟩ <;> linarith [abs_nonneg K,abs_nonneg A,le_abs_self A,le_abs_self K]

end Mid
end Cost
end
end AuxNiceness.C3

/- AggregateZ -/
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
variable {c : ℕ → ToneW → ℂ} {J : ℕ}

def savedZ (P T M D R : ℕ) (c : ℕ → ToneW → ℂ) (I : Finset ToneW) :=
  ∑ u ∈ range T, (colZ P T M D u c (I.filter (keepZ M R))).re

theorem totalZ (g : GroupZ A I c) (hm : M=2^e) (hr : R=2^r) (hd : 0 < D)
    (ht : 0 < T) (hRT : R ∣ T) (hA : 4*(R:ℝ)^5*A < M*T) (hj : 0 < J) (hJ : J^2 ≤ R) (P : ℕ) :
    (∑ u ∈ range T, (colZ P T M D u c I).re) ≤
      savedZ P T M D R c I + 5*T*↑(P*T:ℕ)/(2*J:ℝ) := by
  have d := g.discard hm hr hd ht hRT hA hJ P
  rw [mul_comm] at d
  have h (u) : colZ P T M D u c I = colZ P T M D u c (I.filter (keepZ M R)) +
      colZ P T M D u c (I.filter (fun p => ¬ keepZ M R p)) := by
    unfold colZ;rw [← sum_add_distrib]
    apply sum_congr rfl;intro n _
    exact (sum_filter_add_sum_filter_not I (keepZ M R) _).symm
  simp only [h,Complex.add_re,sum_add_distrib,savedZ]
  apply add_le_add le_rfl
  exact (sum_le_sum fun _ _ => Complex.re_le_norm _).trans ((le_div_iff₀ (by positivity)).mpr d)

def retained_sumZ (P N B T Y R : ℕ) (I : Finset ToneW) (a : ToneW → ℂ) :=
  ∑ v ∈ range Y, ((Y-v:ℕ):ℝ)*savedZ P T (B*T) (B/T^2) R (groupZ N B T v I a) (indicesZ B T v I)

theorem aggregateZ (hn : N=P*T) (hp : 0 < P) (ht : 0 < T) (hb : 0 < B) (hd : T^2 ∣ B)
    (hs : ∀ p ∈ I, boxX A K p) (hf : ∀ z, ‖modelY N B T E F z‖ ≤ 1)
    (he : ∀ z, modelY N B T E F z = ∑ p ∈ I, a p * waveX p z)
    (hm : B*T=2^e) (hr : R=2^r) (hRT : R ∣ T)
    (hA : 4*(R:ℝ)^5*reachZ B T Y A K < ↑(B*T:ℕ)*T)
    (hj : 0 < J) (hJ : J^2 ≤ R) (hl : 0 < L)
    (hx : sizeGridZ (B/T^2) T (reachZ B T Y A K) (2*K) < L) :
    aggregateY P N B T Y E F (fun _ _ => L) ≤ retained_sumZ P N B T Y R I a +
      (Y:ℝ)^2*(5*T*N/(2*J:ℝ)) := by
  have d := Nat.div_pos (Nat.le_of_dvd hb hd) (pow_pos ht 2)
  have z (v) (hv : v ∈ range Y) :
      (∑ u ∈ range T, gridMeanY P N B T E F u v L) ≤
        savedZ P T (B*T) (B/T^2) R (groupZ N B T v I a) (indicesZ B T v I) +
        5*T*N/(2*J:ℝ) := by
    have g := group_readyZ hs hf he (mem_range.mp hv).le N B T
    have w := totalZ g hm hr d ht hRT hA hj hJ P
    rw [← hn] at w
    apply le_trans _ w
    apply le_of_eq;apply sum_congr rfl;intro u hu
    exact column_eqZ g hb ht hp hd hn hl
      (enough_ofZ (fun p h => reach_boundZ hs (mem_range.mp hv).le h) (mem_range.mp hu).le hx)
      (pair_seriesZ he N B T v)
  have q : (Y:ℝ)^2*(5*T*N/(2*J:ℝ)) =
      ∑ _ ∈ range Y, Y*(5*T*N/(2*J:ℝ)) := by simp [pow_two,mul_assoc]
  rw [aggregateY,retained_sumZ,q,← sum_add_distrib]
  apply sum_le_sum;intro v hv
  rw [← mul_sum]
  apply (mul_le_mul_of_nonneg_left (z v hv) (Nat.cast_nonneg (Y-v))).trans
  rw [mul_add]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.sub_le _ _)) (by positivity))

end Mid
end Cost
end
end AuxNiceness.C3

/- KeptZ -/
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

variable {J W Q s : ℕ}

theorem comparison_keptZ (sc : Scale N B T Q W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (hy : Y ≤ T) (yp : 0 < Y) (hp : Y ≤ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (U₀ Z : ℕ → ℂ) (ha : ∀ i, ‖U₀ i‖ ≤ 1) (hz : ∀ i, ‖Z i‖ ≤ 1)
    (hi : ∀ p ∈ I, boxX A K p)
    (hf' : ∀ z, modelY N B T E F z = ∑ p ∈ I, a p * waveX p z)
    (hm : B*T=2^e) (hr : R=2^r) (hRT : R ∣ T)
    (hA : 4*(R:ℝ)^5*reachZ B T Y A K < ↑(B*T:ℕ)*T)
    (hj : 0 < J) (hJ : J^2 ≤ R) :
    (lossFreeY P N B T Y E F U₀ Z*Y)^4 ≤
        ((P:ℝ)*Y)^2 * (P*(T*T:ℝ)*
          (4*(retained_sumZ P N B T Y R I a + (Y:ℝ)^2*(5*T*N/(2*J:ℝ)) +
            Y*(T:ℝ)*Y*(5*N/E^50+2*Y)))) := by
  obtain ⟨L,l,w⟩ := wide_gridZ B T E (sizeGridZ (B/T^2) T (reachZ B T Y A K) (2*K))
  have z := aggregateZ hn (yp.trans_le hp) sc.tp sc.bp htb hi
    (capY sc (Nat.le_of_dvd sc.bp htb) hf) hf' hm hr hRT hA hj hJ w.1 l
  apply (comparison_gridZ w sc hn htb hpb hf hy yp hp he hs hw U₀ Z ha hz).trans
  gcongr

theorem low_shiftsZ (hm : B*T=2^e) (ht : T=2^t) (hr : 0 < R)
    (p : ToneW) (hk : ¬ (B:ℤ) ∣ q.k) (Y : ℕ) :
    ((range Y).filter (fun v => keepZ (B*T) R (indexZ B T v (p,q)))).card ≤
      12*R^3*Y/T+1 := by
  have tp : 0 < T := by rw [ht];positivity
  apply spaced_shifts tp (by positivity) _ (filter_subset _ _)
  intro v hv w hw le
  have z := dvd_sub (mem_filter.mp hw).2.2.2 (mem_filter.mp hv).2.2.2
  simp only [indexZ] at z
  have h : (↑(B*T:ℕ):ℤ) ∣ q.k*↑(12*R^3*(v-w):ℕ) := by
    rw [Nat.cast_mul (12*R^3),Nat.cast_sub le,Nat.cast_mul 12,Nat.cast_pow,Nat.cast_ofNat]
    convert z using 1;ring
  by_contra g
  have k := drop_shift hm ht g h
  rw [Nat.cast_mul] at k
  exact hk (Int.dvd_of_mul_dvd_mul_right (by positivity : (T:ℤ) ≠ 0) k)

theorem retained_shapeZ (hp : keepZ (B*T) R (indexZ B T v (p,q))) :
    p.l=q.l ∧ (↑(B*T:ℕ):ℤ) ∣ 6*(p.k-q.k)*R^2 ∧
      (↑(B*T:ℕ):ℤ) ∣ 4*(((B/T:ℕ):ℤ)*(p.a-q.a)-3*q.k*v)*R^3 :=
  ⟨sub_eq_zero.mp hp.2.1,hp.1,hp.2.2⟩

theorem high_tailZ (ht : 0 < T) (h : ∀ l : ℤ,
    ∑ p ∈ I.filter (fun p => p.l=l), ‖a p‖^2 ≤ (32*|(l:ℝ)| / T)^2)
    {H : ℝ} (hh : 1 ≤ H) :
    ∑ p ∈ I.filter (fun p => |(p.l:ℝ)| ≤ H), ‖a p‖^2 ≤ 3072*H^3/(T:ℝ)^2 := by
  have j : ∀ p ∈ I.filter (fun p => |(p.l:ℝ)| ≤ H), p.l ∈ width H :=
    fun _ hp => width_mem.mpr (mem_filter.mp hp).2
  rw [← sum_fiberwise_of_maps_to j]
  apply le_trans (b:=∑ _ ∈ width H, (32*H/(T:ℝ))^2)
  · apply sum_le_sum;intro l hl
    apply le_trans _ ((h l).trans (show (32*|(l:ℝ)| / T)^2 ≤ (32*H/(T:ℝ))^2 by
      have := width_mem.mp hl;gcongr))
    exact sum_le_sum_of_subset_of_nonneg (fun _ h => mem_filter.mpr
      ⟨(mem_filter.mp (mem_filter.mp h).1).1,(mem_filter.mp h).2⟩) (fun _ _ _ => sq_nonneg _)
  rw [sum_const,nsmul_eq_mul]
  apply (mul_le_mul_of_nonneg_right (width_card hh) (sq_nonneg _)).trans
  right;ring

end Mid
end Cost
end
end AuxNiceness.C3

/- RoomZ -/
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

set_option maxRecDepth 8192 in
theorem reach_okZ (hb : 0 < B) (ht : 0 < T) (he : 32 ≤ E)
    {d : ℕ} (hd : 174 < d) (hy : 0 < Y) (h : (Y:ℝ)*E^d ≤ T) (hr : (R:ℝ) ≤ E^33) :
    4*(R:ℝ)^5*reachZ B T Y (degS T E) (2*degC B T E) < ↑(B*T:ℕ)*T := by
  have ep : 0 < E := by linarith
  have e1 : 1 ≤ E := by linarith
  have y : (1:ℝ) ≤ Y := by exact_mod_cast hy
  have l : (degS T E:ℝ) * ↑(B/T:ℕ) ≤ (B:ℝ)*T*E^8 := by
    calc
      _ ≤ (T:ℝ)^2*E^8*↑(B/T:ℕ) :=
        mul_le_mul_of_nonneg_right (Nat.floor_le (by positivity)) (by positivity)
      _ = ((T:ℝ)*↑(B/T:ℕ))*T*E^8 := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (div_size B T)
        (by positivity)) (by positivity)
  have c : (degC B T E:ℝ) ≤ B*T*E^8 := Nat.floor_le (by positivity)
  have bound : reachZ B T Y (degS T E) (2*degC B T E) ≤ 8*B*T*E^8*Y := by
    unfold reachZ
    linarith only [l,mul_le_mul_of_nonneg_right c (Nat.cast_nonneg Y),
      le_mul_of_one_le_right (by positivity : 0 ≤ (B:ℝ)*T*E^8) y]
  have f : 32*E^173 < E^d := by
    calc
      _ ≤ E*E^173 := mul_le_mul_of_nonneg_right he (by positivity)
      _ = E^174 := by ring
      _ < _ := pow_lt_pow_right₀ (by linarith) hd
  rw [Nat.cast_mul]
  calc
    _ ≤ 4*(E^33)^5*(8*B*T*E^8*Y) := mul_le_mul
        (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hr 5) (by norm_num)) bound
          (by unfold reachZ;positivity) (by positivity)
    _ = (B:ℝ)*T*((Y:ℝ)*(32*E^173)) := by ring
    _ < _ := by
      have aux (x y : ℝ) (f : x < y) (h : (Y:ℝ)*y ≤ T) : (B:ℝ)*T*(Y*x) < B*(T:ℝ)*T := by
        have z : (Y:ℝ)*x < Y*y := mul_lt_mul_of_pos_left f (by positivity)
        exact mul_lt_mul_of_pos_left (z.trans_le h) (by positivity)
      exact aux (32*E^173) (E^d) f h

theorem differenceZ (ht : 0 < T) (hb : 0 < B) (hd : T ∣ B)
    {i j : ToneW × ToneW}
    (a : keepZ (B*T) R (indexZ B T v i)) (b : keepZ (B*T) R (indexZ B T v j))
    (k : i.2.k=j.2.k) :
    (T:ℤ)^2 ∣ 4*(i.1.a-i.2.a-(j.1.a-j.2.a))*R^3 := by
  have z := dvd_sub a.2.2 b.2.2
  simp only [indexZ,k] at z
  have d := Nat.div_pos (Nat.le_of_dvd hb hd) ht
  have m : (↑(B*T:ℕ):ℤ) = ↑(B/T:ℕ)*(T:ℤ)^2 := by
    exact_mod_cast (show B*T = B/T*T^2 by rw [pow_two,← mul_assoc,Nat.div_mul_cancel hd])
  rw [m] at z
  apply Int.dvd_of_mul_dvd_mul_left (by exact_mod_cast d.ne' : (↑(B/T:ℕ):ℤ) ≠ 0)
  convert z using 1;ring

theorem high_rateZ (ht : E^8000 ≤ (T:ℝ)) (he : 2 ≤ E)
    (h : ∀ l : ℤ, ∑ p ∈ I.filter (fun p => p.l=l), ‖a p‖^2 ≤ (32*|(l:ℝ)| / T)^2) :
    ∑ p ∈ I.filter (fun p => |(p.l:ℝ)| ≤ E^4000), ‖a p‖^2 ≤ 3072/E^4000 := by
  have ep : 0 < E := by linarith
  have tp : 0 < T := by exact_mod_cast (show (0:ℝ) < T from lt_of_lt_of_le (by positivity) ht)
  apply (high_tailZ tp h (one_le_pow₀ (by linarith : 1 ≤ E))).trans
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  calc
    _ = 3072*(E^8000)^2 := by ring
    _ ≤ _ := by gcongr

end Mid
end Cost
end
end AuxNiceness.C3

/- CurvatureZ -/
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

variable {J : ℕ} {α β H : ℝ}
def arcZ (N : ℕ) (α β γ : ℝ) (i : ℕ) :=
  α*((i:ℝ)/N)^2+β*(i/(N:ℝ))+γ

theorem stepZ (N : ℕ) (α β γ : ℝ) (i : ℕ) :
    deltaF (arcZ N α β γ) i = α*(2*i+1)/(N:ℝ)^2 + β/N := by
  unfold deltaF arcZ;push_cast;ring

theorem arc_posZ (hn : 0 < N) (hj : J ≤ N) (ha : 0 ≤ α) (hh : 0 < H)
    (hN : H ≤ N) (h : 4*α+2*|β| ≤ N) (hz : H^2 ≤ α ∨ 4*α+H ≤ |β|) (γ : ℝ) :
    ‖∑ i ∈ range J, turnZ (arcZ N α β γ i)‖ ≤ 27*N/H := by
  let f := arcZ N α β γ
  have np : (0:ℝ) < N := by positivity
  have a (i) (hi : i ∈ range J) :
      β/N ≤ deltaF f i ∧ deltaF f i ≤ (2*α+β)/N := by
    have l : (i:ℝ)+1 ≤ N := by exact_mod_cast (mem_range.mp hi).trans_le hj
    unfold f;rw [stepZ]
    refine ⟨le_add_of_nonneg_left (by positivity),?_⟩
    rw [add_div (2*α)]
    apply add_le_add _ le_rfl
    field_simp
    nlinarith
  have b (i) (hi : i ∈ range J) : |deltaF f i| ≤ 1/2 := by
    rw [abs_le]
    exact ⟨le_trans ((le_div_iff₀ np).mpr (by linarith [(abs_le.mp (le_refl |β|)).1])) (a i hi).1,
      (a i hi).2.trans ((div_le_iff₀ np).mpr (by linarith [le_abs_self β]))⟩
  have eq (i j) : deltaF f j-deltaF f i = 2*α/((N:ℝ)^2)*((j:ℝ)-i) := by
    unfold f;rw [stepZ,stepZ];ring
  rcases hz with h₁|h₁
  · have hp : 0 < (H/N)^2 := by positivity
    have sep : separatedInc f J ((H/N)^2) := by
      intro i _ j _ le
      rw [eq,div_pow]
      exact mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right (by linarith) (by positivity))
        (sub_nonneg.mpr (Nat.cast_le.mpr le))
    apply (second_difference_sum hp sep (R:=1) (fun i hi => (b i hi).trans (by norm_num))).trans
    rw [Real.sqrt_sq (by positivity)]
    push_cast;field_simp;linarith
  have m : ∃ k : ℤ, ∀ i ∈ range J, (k:ℝ)+H/N ≤ deltaF f i ∧ deltaF f i ≤ k+1-H/N := by
    have e : H/N ≤ 1/2 := (div_le_iff₀ np).mpr (by linarith)
    rcases le_total 0 β with bp|bp
    · rw [abs_of_nonneg bp] at h₁
      refine ⟨0,?_⟩; intro i hi;push_cast
      exact ⟨by rw [zero_add];exact (div_le_div_of_nonneg_right (by linarith) np.le).trans (a i hi).1,
        by linarith [(abs_le.mp (b i hi)).2]⟩
    rw [abs_of_nonpos bp] at h₁
    refine ⟨-1,?_⟩;intro i hi;push_cast
    refine ⟨by linarith [(abs_le.mp (b i hi)).1],(a i hi).2.trans ?_⟩
    rw [neg_add_cancel,zero_sub,← neg_div]
    exact div_le_div_of_nonneg_right (by linarith) np.le
  obtain ⟨k,m⟩ := m
  have l := increment_band f k (by positivity : 0 < H/N) (N:=J) (by
    intro i _ j _ le
    rw [← sub_nonneg,eq]
    exact mul_nonneg (by positivity) (sub_nonneg.mpr (Nat.cast_le.mpr le)))
  rw [filter_true_of_mem m] at l
  apply l.trans;field_simp;linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- ArcZ -/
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

variable {J : ℕ} {α β δ H : ℝ}

theorem arc_boundZ (hn : 0 < N) (hj : J ≤ N) (hh : 0 < H)
    (hN : H ≤ N) (h : 4*|α| +2*|β| ≤ N) (hz : H^2 ≤ |α| ∨ 4*|α| +H ≤ |β|) (γ : ℝ) :
    ‖∑ i ∈ range J, turnZ (arcZ N α β γ i)‖ ≤ 27*N/H := by
  rcases le_total 0 α with ha|ha
  · rw [abs_of_nonneg ha] at h hz
    exact arc_posZ hn hj ha hh hN h hz γ
  rw [abs_of_nonpos ha] at h hz
  rw [flip_sum]
  have x (i) : -arcZ N α β γ i = arcZ N (-α) (-β) (-γ) i := by unfold arcZ;ring
  simp only [x]
  exact arc_posZ hn hj (neg_nonneg.mpr ha) hh hN (by rwa [abs_neg]) (by rwa [abs_neg]) _

def nearZ (T : ℕ) (β δ H : ℝ) := (range T).filter (fun u : ℕ => |β+δ*u| ≤ 5*H^2)

theorem stationaryZ (hh : 1 ≤ H) (ht : H ≤ T) (hd : 10*H^3 ≤ T*|δ|) (β : ℝ) :
    ((nearZ T β δ H).card:ℝ) ≤ 2*T/H := by
  have ep : 0 < H := by linarith
  have dp : 0 < |δ| := by
    by_contra! h
    have l := mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg (α:=ℝ) T) h
    exact not_le.mpr (by positivity : 0 < 10*H^3) (hd.trans l)
  apply (spaced_count _ (fun i => |δ| *i) dp (by positivity : 0 ≤ 10*H^2) ?_ ?_).trans
  · rw [le_div_iff₀ ep,add_mul,one_mul,div_mul_eq_mul_div]
    have a : 10*H^2*H/|δ| ≤ T := (div_le_iff₀ dp).mpr (by linarith)
    linarith
  · intros;right;ring
  intro i hi j hj _
  obtain ⟨a,b⟩ := abs_le.mp (mem_filter.mp hi).2
  obtain ⟨c,d⟩ := abs_le.mp (mem_filter.mp hj).2
  rcases le_total 0 δ with h|h
  · rw [abs_of_nonneg h];linarith
  rw [abs_of_nonpos h];linarith

theorem oscillationZ (hn : 0 < N) (hh : 1 ≤ H) (hN : H ≤ N) (ht : H ≤ T)
    (hd : 10*H^3 ≤ T*|δ|) (h : ∀ (u : ℕ), u < T → 4*|α| +2*|β+δ*u| ≤ N)
    (γ : ℕ → ℝ) (m : ℕ → ℕ) (hm : ∀ u < T, m u ≤ N) :
    (∑ u ∈ range T, ‖∑ i ∈ range (m u), turnZ (arcZ N α (β+δ*u) (γ u) i)‖) ≤
      29*T*N/H := by
  have ep : 0 < H := by linarith
  let f := fun u : ℕ => ‖∑ i ∈ range (m u), turnZ (arcZ N α (β+δ*u) (γ u) i)‖
  rw [← sum_filter_add_sum_filter_not (range T) (fun u : ℕ => |β+δ*u| ≤ 5*H^2)]
  have a : ∑ u ∈ nearZ T β δ H, f u ≤ 2*T/H*N := by
    apply le_trans (b:=∑ _ ∈ nearZ T β δ H, (N:ℝ))
    · apply sum_le_sum;intro u hu
      apply (norm_sum_le _ _).trans
      simp only [turn_norm,sum_const,card_range,nsmul_eq_mul,mul_one]
      exact Nat.cast_le.mpr (hm _ (mem_range.mp (mem_filter.mp hu).1))
    rw [sum_const,nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (stationaryZ hh ht hd β) (by positivity)
  apply le_trans (b:=2*T/H*N+T*(27*N/H))
  · apply add_le_add a
    apply le_trans (b:=∑ _ ∈ (range T).filter (fun u : ℕ => ¬ |β+δ*u| ≤ 5*H^2), 27*N/H)
    · apply sum_le_sum;intro u hu
      have l := mem_range.mp (mem_filter.mp hu).1
      apply arc_boundZ hn (hm _ l) ep hN (h _ l)
      by_cases b : H^2 ≤ |α|
      · exact Or.inl b
      right;nlinarith [(mem_filter.mp hu).2]
    rw [sum_const,nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr ((card_filter_le _ _).trans (card_range T).le)) (by positivity)
  right;ring

end Mid
end Cost
end
end AuxNiceness.C3

/- PhaseZ -/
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

variable {H : ℝ}
def driftZ (B T v : ℕ) (p : ToneW) := 2*p.a*v/(T:ℝ)+3*p.k*(v:ℝ)^2/B
def alphaZ (T v : ℕ) (p q : ToneW) := 3*((q.l:ℝ)-p.l)*v/T
def betaZ (B T v : ℕ) (p q : ToneW) := driftZ B T v q - driftZ B T v p
def deltaZ (T v : ℕ) (q : ToneW) := 6*(q.l:ℝ)*v/T^2

theorem arc_identityZ (hp : 0 < P) (ht : 0 < T) (hn : N=P*T)
    (B v u n : ℕ) (p q : ToneW) :
    turnZ (phaseZ B T v (n/(N:ℝ)) p) * cc (turnZ (phaseZ B T v ((n+P*u:ℕ)/(N:ℝ)) q)) =
      turnZ (arcZ N (alphaZ T v p q) (betaZ B T v p q+deltaZ T v q*u)
        (-phaseZ B T v (u/(T:ℝ)) q) n) := by
  have m : ((n+P*u:ℕ):ℝ)/N = (n/(N:ℝ)) + u/(T:ℝ) := by rw [hn];push_cast;field_simp
  rw [m,← turn_neg,← turn_add]
  congr 1
  unfold phaseZ arcZ alphaZ betaZ deltaZ driftZ
  ring

def pairSumZ (N P B T v u : ℕ) (p q : ToneW) :=
  ∑ n ∈ range (P*(T-u)), turnZ (phaseZ B T v (n/(N:ℝ)) p) *
    cc (turnZ (phaseZ B T v ((n+P*u:ℕ)/(N:ℝ)) q))

def regularZ (N B T v : ℕ) (H : ℝ) (p q : ToneW) :=
  10*H^3 ≤ T*|deltaZ T v q| ∧
    ∀ u : ℕ, u < T → 4*|alphaZ T v p q| +2*|betaZ B T v p q+deltaZ T v q*u| ≤ N

theorem pair_oscZ (hp : 0 < P) (ht : 0 < T) (hn : N=P*T)
    (hh : 1 ≤ H) (hN : H ≤ N) (hT : H ≤ T) (h : regularZ N B T v H p q) :
    ∑ u ∈ range T, ‖pairSumZ N P B T v u p q‖ ≤ 29*T*N/H := by
  simp only [pairSumZ,arc_identityZ hp ht hn]
  exact oscillationZ (by rw [hn];positivity) hh hN hT h.1 h.2
    (fun u => -phaseZ B T v (u/(T:ℝ)) q) (fun u => P*(T-u))
    (fun u _ => by rw [hn];exact Nat.mul_le_mul_left P (Nat.sub_le _ _))

end Mid
end Cost
end
end AuxNiceness.C3

/- SlopeZ -/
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

theorem slope_limitZ (hb : 0 < B) (ht : 0 < T) (hv : v ≤ T) (hu : u ≤ T)
    (hp : boxX K K p) (hq : boxX K K q) :
    4*|alphaZ T v p q| + 2*|betaZ B T v p q+deltaZ T v q*u| ≤ 56*K*T^2 := by
  have t : (1:ℝ) ≤ T := by exact_mod_cast ht
  have b : (1:ℝ) ≤ B := by exact_mod_cast hb
  have w : (v:ℝ) ≤ T := by exact_mod_cast hv
  have y : (u:ℝ) ≤ T := by exact_mod_cast hu
  have c : 0 ≤ K := (abs_nonneg _).trans hp.1
  have vv : (v:ℝ) ≤ (T:ℝ)^2 := w.trans (le_self_pow₀ t (by decide))
  have d (i) (hi : boxX K K i) : |driftZ B T v i| ≤ 5*K*T^2 := by
    unfold driftZ
    apply (abs_add_le _ _).trans
    simp only [abs_div,abs_mul,abs_pow,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) _)]
    norm_num
    have a := hi.1
    have e := hi.2.1
    apply (add_le_add (div_le_self (by positivity) t) (div_le_self (by positivity) b)).trans
    calc
      _ ≤ 2*K*T^2 + 3*K*T^2 := by gcongr
      _ = _ := by ring
  have a : |alphaZ T v p q| ≤ 6*K*T^2 := by
    simp only [alphaZ,abs_div,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) _)]
    norm_num
    have m := (abs_sub (q.l:ℝ) p.l).trans (show |(q.l:ℝ)| + |(p.l:ℝ)| ≤ 2*K by linarith [hp.2.2,hq.2.2])
    apply (div_le_self (by positivity) t).trans
    rw [show (6:ℝ)*K=3*(2*K) by ring]
    gcongr
  have z : |deltaZ T v q*u| ≤ 6*K*T^2 := by
    simp only [deltaZ,abs_mul,abs_div,abs_pow,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) _)]
    norm_num
    have m := hq.2.2
    apply (mul_le_mul_of_nonneg_right (div_le_self (by positivity) (one_le_pow₀ t)) (by positivity)).trans
    rw [pow_two,← mul_assoc (6*K)]
    gcongr
  unfold betaZ
  linarith only [a,d p hp,d q hq,z,abs_sub (driftZ B T v q) (driftZ B T v p),
    abs_add_le (driftZ B T v q-driftZ B T v p) (deltaZ T v q*u)]

theorem slope_roomZ {W : ℕ} (sc : Scale N B T P W E) (ht : T^2 ≤ B)
    (hv : v ≤ T) (hu : u ≤ T) (hp : p ∈ baseZ B T E) (hq : q ∈ baseZ B T E) :
    4*|alphaZ T v p q| + 2*|betaZ B T v p q+deltaZ T v q*u| ≤ N := by
  have e : 1 ≤ E := by linarith [sc.large]
  have ep : 0 < E := by linarith
  have t : (1:ℝ) ≤ T := by exact_mod_cast sc.tp
  have d : (B:ℝ)*T*E^8 ≤ (P:ℝ)^2*W :=
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ e (by decide : 8 ≤ 16)) (by positivity)).trans
      sc.costs.2.2.2.2.1
  have k (p) (h : p ∈ baseZ B T E) : boxX (2*((P:ℝ)^2*W)) (2*((P:ℝ)^2*W)) p := by
    obtain ⟨a,b,c⟩ := tones_memZ.mp h
    have j : (degC B T E:ℝ) ≤ (P:ℝ)^2*W := (Nat.floor_le (by positivity)).trans d
    have l : (degS T E:ℝ) ≤ (P:ℝ)^2*W := by
      apply (Nat.floor_le (by positivity : 0 ≤ (T:ℝ)^2*E^8)).trans
      apply le_trans _ d
      exact mul_le_mul_of_nonneg_right ((by exact_mod_cast ht : (T:ℝ)^2 ≤ B).trans
        (le_mul_of_one_le_right (by positivity) t)) (by positivity)
    exact ⟨by linarith,by linarith,by linarith⟩
  apply (slope_limitZ sc.bp sc.tp hv hu (k p hp) (k q hq)).trans
  apply le_trans _ (sc.realfit (i:=2) (j:=5) (by decide) (by decide))
  have w : (24:ℝ) ≤ W := by exact_mod_cast sc.wp
  have a : (112:ℝ) ≤ (W:ℝ)^2 := by nlinarith
  have b : (T:ℝ) ≤ W := by exact_mod_cast sc.t
  calc
    _ = 112*((P:ℝ)^2*W)*T^2 := by ring
    _ ≤ (W:ℝ)^2*((P:ℝ)^2*W)*W^2 := by gcongr
    _ = _ := by ring

end Mid
end Cost
end
end AuxNiceness.C3

/- SpeedZ -/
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

theorem fastZ {h d m : ℕ} (he : 2 ≤ E) (hh : 3*h+d+1 ≤ m)
    (ht : 0 < T) (hl : E^m ≤ |(q.l:ℝ)|) (hv : (T:ℝ) ≤ v*E^d) :
    10*(E^h)^3 ≤ T*|deltaZ T v q| := by
  have e : 1 ≤ E := by linarith
  have ep : 0 < E := by linarith
  simp only [deltaZ,abs_div,abs_mul,abs_pow,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) _)]
  norm_num
  have a : 10*(E^h)^3*E^d ≤ 6*|(q.l:ℝ)| := by
    calc
      _ ≤ 6*E^(3*h+d+1) := by
        rw [pow_succ E (3*h+d),pow_add,mul_comm 3 h,pow_mul]
        linarith only [mul_le_mul_of_nonneg_right he (by positivity : 0 ≤ (E^h)^3*E^d),
          show 0 ≤ (E^h)^3*E^d by positivity]
      _ ≤ _ := mul_le_mul_of_nonneg_left ((pow_le_pow_right₀ e hh).trans hl) (by norm_num)
  have b : 10*(E^h)^3*T ≤ 6*|(q.l:ℝ)| *v := by
    apply (mul_le_mul_of_nonneg_left hv (by positivity : 0 ≤ 10*(E^h)^3)).trans
    rw [mul_comm (v:ℝ),← mul_assoc]
    exact mul_le_mul_of_nonneg_right a (by positivity)
  field_simp
  linarith

theorem high_pairZ {W : ℕ} (sc : Scale N B T P W E) (ht : T^2 ≤ B)
    (hp : 0 < R) (hn : N=R*T) (hv : v ≤ T)
    (hi : p ∈ baseZ B T E) (hj : q ∈ baseZ B T E)
    (hl : E^4000 ≤ |(q.l:ℝ)|) (hv' : (T:ℝ) ≤ v*E^1811) (ht' : E^600 ≤ (T:ℝ)) :
    ∑ u ∈ range T, ‖pairSumZ N R B T v u p q‖ ≤ 29*T*N/E^600 := by
  have a : (T:ℝ) ≤ N := by exact_mod_cast (show T ≤ N by rw [hn];exact Nat.le_mul_of_pos_left T hp)
  apply pair_oscZ hp sc.tp hn (one_le_pow₀ (by linarith [sc.large])) (ht'.trans a) ht'
  exact ⟨fastZ sc.large (by decide) sc.tp hl hv',fun _ h => slope_roomZ sc ht hv h.le hi hj⟩

end Mid
end Cost
end
end AuxNiceness.C3

/- BlockZ -/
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

def fiberZ (B T v : ℕ) (I : Finset ToneW) (p : ToneW) :=
  (I ×ˢ I).filter (fun i => indexZ B T v i=p)
def coeffZ (a : ToneW → ℂ) (i : ToneW × ToneW) := a i.1 * cc (a i.2)
def massZ (s : Finset (ToneW × ToneW)) (a : ToneW → ℂ) := ∑ i ∈ s, ‖coeffZ a i‖
def partialZ (N B T v : ℕ) (s : Finset (ToneW × ToneW)) (a : ToneW → ℂ) (n : ℕ) :=
  ∑ i ∈ s, coeffZ a i * turnZ (phaseZ B T v (n/(N:ℝ)) i.2)

theorem expand_pairZ (s t : Finset (ToneW × ToneW)) (a : ToneW → ℂ) (N P B T v u : ℕ) :
    (∑ n ∈ range (P*(T-u)), partialZ N B T v s a n * cc (partialZ N B T v t a (n+P*u))) =
    ∑ i ∈ s, ∑ j ∈ t, coeffZ a i * cc (coeffZ a j) * pairSumZ N P B T v u i.2 j.2 := by
  simp only [partialZ,map_sum,sum_mul_sum]
  rw [sum_comm]
  apply sum_congr rfl;intro i _
  rw [sum_comm]
  apply sum_congr rfl;intro j _
  rw [pairSumZ,mul_sum]
  apply sum_congr rfl;intro n _
  rw [map_mul];ring

theorem pair_massZ (s t : Finset (ToneW × ToneW)) (a : ToneW → ℂ) (N P B T v : ℕ)
    (h : ∀ i ∈ s, ∀ j ∈ t, ∑ u ∈ range T, ‖pairSumZ N P B T v u i.2 j.2‖ ≤ C) :
    (∑ u ∈ range T, ‖∑ n ∈ range (P*(T-u)),
       partialZ N B T v s a n * cc (partialZ N B T v t a (n+P*u))‖) ≤
      massZ s a * massZ t a * C := by
  simp only [expand_pairZ]
  apply le_trans (b:=∑ u ∈ range T, ∑ i ∈ s, ∑ j ∈ t,
    ‖coeffZ a i‖ * ‖coeffZ a j‖ * ‖pairSumZ N P B T v u i.2 j.2‖)
  · apply sum_le_sum;intro u _
    apply (norm_sum_le _ _).trans
    apply sum_le_sum;intro i _
    apply (norm_sum_le _ _).trans
    simp only [norm_mul,Complex.norm_conj,le_refl]
  rw [sum_comm,massZ,massZ,sum_mul,sum_mul]
  apply sum_le_sum;intro i hi
  rw [sum_comm,mul_sum,sum_mul]
  apply sum_le_sum;intro j hj
  rw [← mul_sum]
  exact mul_le_mul_of_nonneg_left (h i hi j hj) (by positivity)

theorem pair_trivialZ (hn : N=P*T) (B v : ℕ) (p q : ToneW) :
    ∑ u ∈ range T, ‖pairSumZ N P B T v u p q‖ ≤ (T:ℝ)*N := by
  apply le_trans (b:=∑ _ ∈ range T, (N:ℝ))
  · apply sum_le_sum;intro u _
    apply (norm_sum_le _ _).trans
    simp only [norm_mul,Complex.norm_conj,turn_norm,sum_const,card_range,nsmul_eq_mul,mul_one]
    rw [hn];exact Nat.cast_le.mpr (Nat.mul_le_mul_left _ (Nat.sub_le _ _))
  simp

def shortZ (s : Finset (ToneW × ToneW)) (E : ℝ) :=
  s.filter (fun i => |(i.2.l:ℝ)| ≤ E^4000)

theorem high_blockZ {W : ℕ} (sc : Scale N B T R W E) (ht : T^2 ≤ B)
    (hp : 0 < P) (hn : N=P*T) (hv : v ≤ T)
    (hv' : (T:ℝ) ≤ v*E^1811) (ht' : E^600 ≤ (T:ℝ))
    (s : Finset (ToneW × ToneW)) (hs : ∀ i ∈ s, i.2 ∈ baseZ B T E) (a : ToneW → ℂ) :
    (∑ u ∈ range T, ‖∑ n ∈ range (P*(T-u)),
       partialZ N B T v s a n * cc (partialZ N B T v s a (n+P*u))‖) ≤
      massZ s a * massZ (shortZ s E) a * (T*(N:ℝ)) + massZ s a * massZ s a * (29*T*N/E^600) := by
  let l := s.filter (fun i => ¬ |(i.2.l:ℝ)| ≤ E^4000)
  have w (n) : partialZ N B T v s a n =
      partialZ N B T v (shortZ s E) a n + partialZ N B T v l a n :=
    (sum_filter_add_sum_filter_not s (fun i => |(i.2.l:ℝ)| ≤ E^4000) _).symm
  have x := pair_massZ s (shortZ s E) a N P B T v (fun _ _ _ _ => pair_trivialZ hn B v _ _)
  have y := pair_massZ s l a N P B T v (C:=29*T*N/E^600) (fun i hi j hj =>
    high_pairZ sc ht hp hn hv (hs i hi) (hs j (mem_filter.mp hj).1)
      (le_of_not_ge (mem_filter.mp hj).2) hv' ht')
  have z : massZ l a ≤ massZ s a :=
    sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun _ _ _ => norm_nonneg _)
  have m : 0 ≤ massZ s a := sum_nonneg fun _ _ => norm_nonneg _
  apply le_trans _ (add_le_add x (y.trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left z m) (by positivity))))
  rw [← sum_add_distrib];apply sum_le_sum;intro u _
  have e (n) := w (n+P*u)
  simp only [e,map_add,mul_add,sum_add_distrib]
  exact norm_add_le _ _

end Mid
end Cost
end
end AuxNiceness.C3

/- SavedZ -/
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

theorem retain_capZ {c : ℕ → ToneW → ℂ} (hm : 0 < M) (P T D R : ℕ)
    (I : Finset ToneW) :
    savedZ P T M D R c I ≤
      ∑ p ∈ I.filter (keepZ M R), ∑ u ∈ range T,
        ‖∑ n ∈ range (P*(T-u)), c n p * cc (c (n+P*u) p)‖ := by
  rw [savedZ,sum_comm (s:=I.filter (keepZ M R))]
  apply sum_le_sum;intro u _
  rw [colZ,sum_comm,Complex.re_sum]
  apply sum_le_sum;intro p hp
  have eq : shearZ D u p = p := by
    have l := (mem_filter.mp hp).2.2.1
    cases p; simp_all only [shearZ,mul_zero,zero_mul,add_zero]
  have b : ‖multZ M D u p‖ ≤ 1 :=
    le_of_sq_le_sq (by simpa using capZ hm D u p) (by norm_num)
  simp only [termZ,eq,map_mul,← mul_assoc,← sum_mul]
  apply (Complex.re_le_norm _).trans
  rw [norm_mul,Complex.norm_conj]
  exact mul_le_of_le_one_right (norm_nonneg _) b

def costZ (B T v R : ℕ) (E : ℝ) (a : ToneW → ℂ) (small : Bool) :=
  let I := baseZ B T E
  ∑ p ∈ (indicesZ B T v I).filter (keepZ (B*T) R),
    let s := fiberZ B T v I p
    massZ (if small then shortZ s E else s) a

theorem high_savedZ {W : ℕ} (sc : Scale N B T P W E) (ht : T^2 ≤ B)
    {Q : ℕ} (hp : 0 < Q) (hn : N=Q*T) (hv : v ≤ T)
    (hv' : (T:ℝ) ≤ v*E^1811) (ht' : E^600 ≤ (T:ℝ))
    (R : ℕ) (a : ToneW → ℂ) :
    savedZ Q T (B*T) (B/T^2) R (groupZ N B T v (baseZ B T E) a) (indicesZ B T v (baseZ B T E)) ≤
      costZ B T v R E a false * costZ B T v R E a true * (T*(N:ℝ)) +
      costZ B T v R E a false * costZ B T v R E a false * (29*T*N/E^600) := by
  let I := baseZ B T E
  let s := (indicesZ B T v I).filter (keepZ (B*T) R)
  let w := fun p => massZ (fiberZ B T v I p) a
  let b := fun p => massZ (shortZ (fiberZ B T v I p) E) a
  have d (p) : 0 ≤ w p := sum_nonneg (fun _ _ => norm_nonneg _)
  have e (p) : 0 ≤ b p := sum_nonneg (fun _ _ => norm_nonneg _)
  apply (retain_capZ (Nat.mul_pos sc.bp sc.tp) Q T (B/T^2) R _).trans
  change _ ≤ (∑ p ∈ s, w p)*(∑ p ∈ s, b p)*(T*(N:ℝ)) +
    (∑ p ∈ s, w p)*(∑ p ∈ s, w p)*(29*T*N/E^600)
  rw [sum_mul,sum_mul,sum_mul (f:=w),sum_mul,← sum_add_distrib]
  apply sum_le_sum;intro p h
  apply (high_blockZ sc ht hp hn hv hv' ht' (fiberZ B T v I p)
    (fun i hi => (mem_product.mp (mem_filter.mp hi).1).2) a).trans
  exact add_le_add
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (single_le_sum (fun i _ => e i) h) (d p)) (by positivity))
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (single_le_sum (fun i _ => d i) h) (d p)) (by positivity))

end Mid
end Cost
end
end AuxNiceness.C3

/- BinZ -/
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

theorem bin_memZ {x m : ℤ} (hm : 0 < m) (h : |(x:ℝ)| ≤ m*C) :
    x/m ∈ width (C+1) := by
  have a := Int.emod_add_mul_ediv x m
  have b : (x%m:ℤ) ≥ 0 := Int.emod_nonneg _ hm.ne'
  have c := Int.emod_lt_of_pos x hm
  have d : (x:ℝ) = ((x%m:ℤ):ℝ) + m*((x/m:ℤ):ℝ) := by exact_mod_cast a.symm
  have z : (0:ℝ) ≤ ((x%m:ℤ):ℝ) := by exact_mod_cast b
  have y : ((x%m:ℤ):ℝ) < m := by exact_mod_cast c
  have t : (0:ℝ) < m := by exact_mod_cast hm
  rw [width_mem,abs_le]
  obtain ⟨u,v⟩ := abs_le.mp h
  constructor <;> apply le_of_mul_le_mul_left _ t <;> linarith

theorem bin_eqZ {x y m : ℤ} (h : m ∣ x-y) (e : x/m=y/m) : x=y := by
  have c : y%m=x%m := Int.modEq_iff_dvd.mpr h
  have d := Int.emod_add_mul_ediv y m
  rw [c,← e,Int.emod_add_mul_ediv] at d
  exact d

def keyZ (B T R : ℕ) (i : ToneW × ToneW) :=
  (6*(i.1.k-i.2.k)*(R:ℤ)^2/(↑(B*T:ℕ):ℤ),4*(i.1.a-i.2.a)*(R:ℤ)^3/(T:ℤ)^2)

def binsZ (R : ℕ) (E : ℝ) :=
  width (24*(R:ℝ)^2*E^8+1) ×ˢ width (8*(R:ℝ)^3*E^8+1)

theorem key_memZ (hb : 0 < B) (ht : 0 < T) {i : ToneW × ToneW}
    (hi : i ∈ baseZ B T E ×ˢ baseZ B T E) (R : ℕ) :
    keyZ B T R i ∈ binsZ R E := by
  obtain ⟨x,y,_⟩ := tones_memZ.mp (mem_product.mp hi).1
  obtain ⟨z,w,_⟩ := tones_memZ.mp (mem_product.mp hi).2
  have u : (degS T E:ℝ) ≤ T^2*E^8 := Nat.floor_le (by positivity)
  have b : (degC B T E:ℝ) ≤ B*T*E^8 := Nat.floor_le (by positivity)
  apply mem_product.mpr
  constructor
  · apply bin_memZ (by positivity)
    push_cast
    rw [abs_mul,abs_mul,abs_of_nonneg (by positivity : (0:ℝ) ≤ R^2)]
    norm_num
    linarith only [mul_le_mul_of_nonneg_right (show |(i.1.k:ℝ)-i.2.k| ≤ 4*(B:ℝ)*T*E^8
      by linarith [abs_sub (i.1.k:ℝ) i.2.k]) (by positivity : 0 ≤ (R:ℝ)^2)]
  apply bin_memZ (by positivity)
  push_cast
  rw [abs_mul,abs_mul,abs_of_nonneg (by positivity : (0:ℝ) ≤ R^3)]
  norm_num
  linarith only [mul_le_mul_of_nonneg_right (show |(i.1.a:ℝ)-i.2.a| ≤ 2*(T:ℝ)^2*E^8
    by linarith [abs_sub (i.1.a:ℝ) i.2.a]) (by positivity : 0 ≤ (R:ℝ)^3)]

theorem key_injZ (ht : 0 < T) (hb : 0 < B) (hd : T ∣ B) (hr : 0 < R)
    {i j : ToneW × ToneW}
    (a : keepZ (B*T) R (indexZ B T v i)) (b : keepZ (B*T) R (indexZ B T v j))
    (h : keyZ B T R i = keyZ B T R j) (e : i.1=j.1 ∨ i.2=j.2) : i=j := by
  obtain ⟨al,ak,_⟩ := retained_shapeZ a
  obtain ⟨bl,bk,_⟩ := retained_shapeZ b
  have k := bin_eqZ (dvd_sub ak bk) (congrArg Prod.fst h)
  have kn : i.1.k-i.2.k=j.1.k-j.2.k := by
    exact mul_left_cancel₀ (by norm_num : (6:ℤ) ≠ 0) (mul_right_cancel₀ (by positivity : (R:ℤ)^2 ≠ 0) k)
  have kl : i.2.k=j.2.k := by rcases e with e|e <;> simp_all
  have d := differenceZ ht hb hd a b kl
  have y : (T:ℤ)^2 ∣ 4*(i.1.a-i.2.a)*(R:ℤ)^3 - 4*(j.1.a-j.2.a)*(R:ℤ)^3 := by
    convert d using 1;ring
  have m := bin_eqZ y (congrArg Prod.snd h)
  have l : i.1.a-i.2.a=j.1.a-j.2.a :=
    mul_left_cancel₀ (by norm_num : (4:ℤ) ≠ 0) (mul_right_cancel₀ (by positivity : (R:ℤ)^3 ≠ 0) m)
  rcases i with ⟨⟨ia,ik,il⟩,⟨ia',ik',il'⟩⟩
  rcases j with ⟨⟨ja,jk,jl⟩,⟨ja',jk',jl'⟩⟩
  simp only [Prod.mk.injEq,ToneW.mk.injEq] at al bl kn kl l e ⊢
  omega

end Mid
end Cost
end
end AuxNiceness.C3

/- PriceZ -/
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

def aliveZ (B T v R : ℕ) (E : ℝ) (small : Bool) :=
  ((baseZ B T E) ×ˢ (baseZ B T E)).filter (fun i =>
    keepZ (B*T) R (indexZ B T v i) ∧ (small = true → |(i.2.l:ℝ)| ≤ E^4000))

theorem alive_massZ (B T v R : ℕ) (E : ℝ) (a : ToneW → ℂ) (small : Bool) :
    costZ B T v R E a small = massZ (aliveZ B T v R E small) a := by
  let s := aliveZ B T v R E small
  have h : ∀ i ∈ s, indexZ B T v i ∈ (indicesZ B T v (baseZ B T E)).filter (keepZ (B*T) R) :=
    fun i hi => mem_filter.mpr ⟨mem_image_of_mem _ (mem_filter.mp hi).1,(mem_filter.mp hi).2.1⟩
  unfold costZ massZ
  rw [← sum_fiberwise_of_maps_to h]
  apply sum_congr rfl;intro p hp
  have m := (mem_filter.mp hp).2
  apply sum_congr _ (fun _ _ => rfl)
  ext i
  cases small <;> simp [fiberZ,shortZ,s,aliveZ] <;> grind

theorem side_costZ (hb : 0 < B) (ht : 0 < T) (hd : T ∣ B) (hr : 0 < R)
    (small : Bool) (s : ToneW × ToneW → ToneW)
    (hs : s=Prod.fst ∨ s=Prod.snd)
    (h : ∀ i ∈ aliveZ B T v R E small, s i ∈ I) (a : ToneW → ℂ) :
    (∑ i ∈ aliveZ B T v R E small, ‖a (s i)‖^2) ≤
      (binsZ R E).card * (∑ p ∈ I, ‖a p‖^2) := by
  let f := fun i => (keyZ B T R i,s i)
  have m : Set.InjOn f (↑(aliveZ B T v R E small)) := by
    intro i hi j hj e
    apply key_injZ ht hb hd hr (mem_filter.mp hi).2.1 (mem_filter.mp hj).2.1 (congrArg Prod.fst e)
    have k : s i=s j := congrArg Prod.snd e
    rcases hs with rfl|rfl
    · exact Or.inl k
    exact Or.inr k
  have sub : (aliveZ B T v R E small).image f ⊆ binsZ R E ×ˢ I := by
    intro b h'
    obtain ⟨i,hi,rfl⟩ := mem_image.mp h'
    exact mem_product.mpr ⟨key_memZ hb ht (mem_filter.mp hi).1 R,h i hi⟩
  have r := sum_le_sum_of_subset_of_nonneg (f:=fun x => ‖a x.2‖^2) sub (fun _ _ _ => sq_nonneg _)
  rw [sum_image m,sum_product] at r
  simp only [sum_const,nsmul_eq_mul] at r
  exact r

theorem priceZ (hb : 0 < B) (ht : 0 < T) (hd : T ∣ B) (hr : 0 < R)
    (small : Bool) (h : ∀ i ∈ aliveZ B T v R E small, i.1 ∈ I ∧ i.2 ∈ I)
    (a : ToneW → ℂ) :
    costZ B T v R E a small ≤ (binsZ R E).card * (∑ p ∈ I, ‖a p‖^2) := by
  have x := side_costZ hb ht hd hr small Prod.fst (Or.inl rfl) (fun i hi => (h i hi).1) a
  have y := side_costZ hb ht hd hr small Prod.snd (Or.inr rfl) (fun i hi => (h i hi).2) a
  rw [alive_massZ,massZ]
  have d := add_le_add x y
  rw [← sum_add_distrib] at d
  apply le_of_mul_le_mul_left _ (by norm_num : (0:ℝ)<2)
  rw [mul_sum,two_mul ((binsZ R E).card * _ : ℝ)]
  apply le_trans _ d
  apply sum_le_sum;intro i _
  rw [coeffZ,norm_mul,Complex.norm_conj]
  nlinarith [sq_nonneg (‖a i.1‖-‖a i.2‖)]

theorem bins_boundZ (he : 2 ≤ E) (hr : (R:ℝ) ≤ E^33) :
    ((binsZ R E).card:ℝ) ≤ E^195 := by
  have e : 1 ≤ E := by linarith
  have ep : 0 < E := by linarith
  rw [binsZ,card_product,Nat.cast_mul]
  apply (mul_le_mul (width_card (by simpa using
    (show 0 ≤ 24*(R:ℝ)^2*E^8 by positivity)))
    (width_card (by simpa using (show 0 ≤ 8*(R:ℝ)^3*E^8 by positivity))) (by positivity) (by positivity)).trans
  have a : 24*(R:ℝ)^2*E^8+1 ≤ 25*E^74 := by
    have h : (R:ℝ)^2*E^8 ≤ E^74 := by
      apply (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) hr 2) (by positivity : 0 ≤ E^8)).trans
      right;ring
    linarith [one_le_pow₀ e (n:=74)]
  have b : 8*(R:ℝ)^3*E^8+1 ≤ 9*E^107 := by
    have h : (R:ℝ)^3*E^8 ≤ E^107 := by
      apply (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) hr 3) (by positivity : 0 ≤ E^8)).trans
      right;ring
    linarith [one_le_pow₀ e (n:=107)]
  calc
    _ ≤ 3*(25*E^74)*(3*(9*E^107)) := by gcongr
    _ = 2025*E^181 := by ring
    _ ≤ E^14*E^181 := by
      have h := pow_le_pow_left₀ (by norm_num) he 14
      gcongr;norm_num at h;linarith
    _ = _ := by ring

end Mid
end Cost
end
end AuxNiceness.C3

/- PaidZ -/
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

theorem absorbZ {x y n : ℝ} (he : 2 ≤ E) (hn : 0 ≤ n) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (a : x ≤ E^195) (b : y ≤ E^195*(3072/E^4000)) :
    x*y*n + x*x*(29*n/E^600) ≤ 3101*n/E^210 := by
  have ep : 0 < E := by linarith
  have e : 1 ≤ E := by linarith
  have c : y ≤ E^195*(3072/E^600) := by
    apply b.trans
    exact mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_left (by norm_num) (by positivity)
      (pow_le_pow_right₀ e (by decide))) (by positivity)
  calc
    _ ≤ E^195*(E^195*(3072/E^600))*n + E^195*E^195*(29*n/E^600) := by gcongr
    _ = _ := by field_simp;ring

theorem high_paidZ {W Q : ℕ} (sc : Scale N B T Q W E) (ht : T^2 ≤ B) (hd : T ∣ B)
    (hp : 0 < P) (hn : N=P*T) (hv : v ≤ T) (hv' : (T:ℝ) ≤ v*E^1811)
    (ht' : E^8000 ≤ (T:ℝ)) (hr : 0 < R) (hr' : (R:ℝ) ≤ E^33)
    (a : ToneW → ℂ) (ha : ∑ p ∈ baseZ B T E, ‖a p‖^2 ≤ 1)
    (hl : ∀ l : ℤ, ∑ p ∈ (baseZ B T E).filter (fun p => p.l=l), ‖a p‖^2 ≤ (32*|(l:ℝ)| / T)^2) :
    savedZ P T (B*T) (B/T^2) R (groupZ N B T v (baseZ B T E) a) (indicesZ B T v (baseZ B T E)) ≤
      3101*((T:ℝ)*N)/E^210 := by
  have e : 1 ≤ E := by linarith [sc.large]
  have t := (pow_le_pow_right₀ e (by decide : 600 ≤ 8000)).trans ht'
  have x := bins_boundZ sc.large hr'
  have m (b) : 0 ≤ costZ B T v R E a b := by
    rw [alive_massZ];exact sum_nonneg (fun _ _ => norm_nonneg _)
  apply (high_savedZ sc ht hp hn hv hv' t R a).trans
  rw [mul_assoc 29]
  apply absorbZ sc.large (by positivity) (m _) (m _)
  · apply (priceZ sc.bp sc.tp hd hr false
      (I:=baseZ B T E) (fun _ h => mem_product.mp (mem_filter.mp h).1) a).trans
    exact (mul_le_of_le_one_right (by positivity) ha).trans x
  have l := high_rateZ ht' sc.large hl
  apply (priceZ sc.bp sc.tp hd hr true
    (I:=(baseZ B T E).filter (fun p => |(p.l:ℝ)| ≤ E^4000)) _ a).trans
  · exact mul_le_mul x l (sum_nonneg fun _ _ => sq_nonneg _) (by have := sc.large;positivity)
  intro i hi
  obtain ⟨h,k,b⟩ := mem_filter.mp hi
  have z := b rfl
  exact ⟨mem_filter.mpr ⟨(mem_product.mp h).1,by rwa [(retained_shapeZ k).1]⟩,
    mem_filter.mpr ⟨(mem_product.mp h).2,z⟩⟩

end Mid
end Cost
end
end AuxNiceness.C3

/- SmallZ -/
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

theorem saved_capZ {c : ℕ → ToneW → ℂ} (g : GroupZ A I c)
    (hm : 0 < M) (P T D R : ℕ) : savedZ P T M D R c I ≤ (T:ℝ)*↑(P*T:ℕ) := by
  have b (n u) : ‖∑ p ∈ I.filter (keepZ M R), termZ P M D u n c p‖ ≤ 1 := by
    have l := g.one P M D u n 1 (I.filter (keepZ M R))
    simp only [Nat.cast_one,one_pow,one_mul,mul_one] at l
    have y : (∑ p ∈ I.filter (keepZ M R),
        ‖gatedZ M D u A p‖^2*‖c (n+P*u) p‖^2) ≤ 1 := by
      apply le_trans _ (g.energy (n+P*u))
      apply le_trans _ (sum_le_sum_of_subset_of_nonneg (filter_subset (keepZ M R) I) (fun _ _ _ => sq_nonneg _))
      apply sum_le_sum;intro p _
      apply mul_le_of_le_one_left (sq_nonneg _)
      unfold gatedZ;split
      · exact capZ hm D u p
      simp
    linarith only [l,y]
  apply le_trans (b:=∑ _ ∈ range T, ((P*T:ℕ):ℝ))
  · apply sum_le_sum;intro u _
    apply (Complex.re_le_norm _).trans
    apply (norm_sum_le _ _).trans
    apply (sum_le_sum (fun n _ => b n u)).trans
    rw [sum_const,card_range,nsmul_eq_mul,mul_one]
    exact Nat.cast_le.mpr (Nat.mul_le_mul_left _ (Nat.sub_le _ _))
  simp

theorem cut_sumZ (g : ℕ → ℝ) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (Y J : ℕ) (a : ∀ v < Y, g v ≤ x) (b : ∀ v < Y, J ≤ v → g v ≤ y) :
    ∑ v ∈ range Y, ((Y-v:ℕ):ℝ)*g v ≤ (Y:ℝ)*J*x+Y^2*y := by
  rw [← sum_filter_add_sum_filter_not (range Y) (fun v => v < J)]
  apply add_le_add
  · apply le_trans (b:=∑ _ ∈ (range Y).filter (fun v => v < J), (Y:ℝ)*x)
    · apply sum_le_sum;intro v h
      exact (mul_le_mul_of_nonneg_left (a v (mem_range.mp (mem_filter.mp h).1)) (by positivity)).trans
        (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.sub_le _ _)) hx)
    have h : ((range Y).filter (fun v => v < J)).card ≤ J := by
      apply le_trans _ (card_range J).le;exact card_le_card fun i hi => mem_range.mpr (mem_filter.mp hi).2
    rw [sum_const,nsmul_eq_mul]
    exact (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr h) (by positivity : 0 ≤ (Y:ℝ)*x)).trans (by right;ring)
  apply le_trans (b:=∑ _ ∈ (range Y).filter (fun v => ¬ v < J), (Y:ℝ)*y)
  · apply sum_le_sum;intro v h
    exact (mul_le_mul_of_nonneg_left (b v (mem_range.mp (mem_filter.mp h).1)
      (le_of_not_gt (mem_filter.mp h).2)) (by positivity)).trans
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.sub_le _ _)) hy)
  rw [sum_const,nsmul_eq_mul]
  exact (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr ((card_filter_le _ _).trans (card_range Y).le))
    (by positivity : 0 ≤ (Y:ℝ)*y)).trans (by right;ring)

theorem high_totalZ {Q W : ℕ} (sc : Scale N B T Q W E) (ht : T^2 ≤ B) (hd : T ∣ B)
    (hp : 0 < P) (hn : N=P*T) (hy : Y ≤ T)
    (ht' : E^8000 ≤ (T:ℝ)) (hr : 0 < R) (hr' : (R:ℝ) ≤ E^33)
    (hf : ∀ z, ‖f z‖ ≤ 1) (he : ∀ z, f z = ∑ p ∈ baseZ B T E, a p * waveX p z)
    (hl : ∀ l : ℤ, ∑ p ∈ (baseZ B T E).filter (fun p => p.l=l), ‖a p‖^2 ≤ (32*|(l:ℝ)| / T)^2) :
    retained_sumZ P N B T Y R (baseZ B T E) a ≤
      (Y:ℝ)*⌈(T:ℝ)/E^1811⌉₊*(T*(N:ℝ))+Y^2*(3101*((T:ℝ)*N)/E^210) := by
  have ha : ∑ p ∈ baseZ B T E, ‖a p‖^2 ≤ 1 := by
    simpa using bounded_energyZ (I:=baseZ B T E) (a:=a) (fun _ h => tones_memZ.mp h)
      (C:=1) (fun z => by rw [← he];apply hf)
  have ep : 0 < E := by linarith [sc.large]
  unfold retained_sumZ
  apply cut_sumZ _ (by positivity) (by positivity)
  · intro v h
    have g := group_readyZ (fun _ h => tones_memZ.mp h) hf he h.le N B T
    simpa only [← hn,baseZ] using saved_capZ g (Nat.mul_pos sc.bp sc.tp) P T (B/T^2) R
  intro v hv h
  exact high_paidZ sc ht hd hp hn (hv.le.trans hy)
    ((div_le_iff₀ (by positivity)).mp (Nat.ceil_le.mp h)) ht' hr hr' a ha hl

end Mid
end Cost
end
end AuxNiceness.C3

/- UpperZ -/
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

variable {J W Q s : ℕ}

def upperZ (B T : ℕ) (F : Test) : Test := fun i j k => topPart B T F i j k / 2
theorem upper_readyZ (hb : 0 < B) (T : ℕ) (hf : ∀ i j k, ‖F i j k‖ ≤ 1) :
    (∀ i j k, ‖upperZ B T F i j k‖ ≤ 1) ∧
    (∀ i j q, ∑ r ∈ range B, upperZ B T F i j (B*q+r) = 0) := by
  constructor
  · intro i j k
    rw [upperZ,norm_div]
    norm_num
    linarith [(centered_bounds B T F hf i j k).2]
  intro i j q
  simp only [upperZ,div_eq_mul_inv,← sum_mul,top_center hb,zero_mul]

theorem comparison_highZ (sc : Scale N B T Q W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1)
    (hc : ∀ i j q, ∑ r ∈ range B, F i j (B*q+r) = 0)
    (hy : Y ≤ T) (yp : 0 < Y) (hp : Y ≤ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (U₀ Z : ℕ → ℂ) (ha : ∀ i, ‖U₀ i‖ ≤ 1) (hz : ∀ i, ‖Z i‖ ≤ 1)
    (hm : B*T=2^e) (hr : R=2^r) (hRT : R ∣ T)
    (ht' : E^8000 ≤ (T:ℝ)) (hr' : (R:ℝ) ≤ E^33)
    {d : ℕ} (hd : 174 < d) (hY : (Y:ℝ)*E^d ≤ T)
    (hj : 0 < J) (hJ : J^2 ≤ R) :
    (lossFreeY P N B T Y E F U₀ Z*Y)^4 ≤
        ((P:ℝ)*Y)^2 * (P*(T*T:ℝ)*
          (4*((Y:ℝ)*⌈(T:ℝ)/E^1811⌉₊*(T*(N:ℝ))+Y^2*(3101*((T:ℝ)*N)/E^210)
            + (Y:ℝ)^2*(5*T*N/(2*J:ℝ)) + Y*(T:ℝ)*Y*(5*N/E^50+2*Y)))) := by
  have ht := Nat.le_of_dvd sc.bp htb
  have t := sc.tp
  have b := sc.bp
  have np := sc.np
  have h : ∃ a : ToneW → ℂ, ∀ z, modelY N B T E F z =
      ∑ p ∈ baseZ B T E, a p * waveX p z :=
    (smoothX_band _ _ _ _ _).collect _ (fun _ h => tones_memZ.mpr h)
  obtain ⟨a,f⟩ := h
  have box (p) (hp : p ∈ baseZ B T E) := tones_memZ.mp hp
  have room := mesh_roomZ sc
  obtain ⟨hu,hv,hS,hM⟩ := lengthsY sc ht
  have l (j : ℤ) : ∑ p ∈ (baseZ B T E).filter (fun p => p.l=j), ‖a p‖^2 ≤
      (32*|(j:ℝ)| / T)^2 := by
    by_cases hl : |(j:ℝ)| ≤ 2*degC B T E
    · apply high_energyZ (M:=N^2*(B*T)) (by positivity) box f _
        (high_filterZ (by positivity) b t hu hv hS hM
          (fun i j k => (hf i j k).trans (by norm_num)) hc j)
      intro q hq;linarith [(box q hq).2.2]
    have z : (baseZ B T E).filter (fun p => p.l=j) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro p h
      exact hl ((mem_filter.mp h).2 ▸ (box p (mem_filter.mp h).1).2.2)
    rw [z,sum_empty];positivity
  have hA := reach_okZ b t (by linarith) hd yp hY hr'
  have w := high_totalZ sc ht (dvd_trans (dvd_pow_self T (by decide : 2 ≠ 0)) htb)
    (yp.trans_le hp) hn hy ht' (by rw [hr];positivity : 0 < R) hr' (capY sc ht hf) f l
  apply (comparison_keptZ sc hn htb hpb hf hy yp hp he hs hw U₀ Z ha hz box f hm hr hRT hA hj hJ).trans
  gcongr

end Mid
end Cost
end
end AuxNiceness.C3























































































