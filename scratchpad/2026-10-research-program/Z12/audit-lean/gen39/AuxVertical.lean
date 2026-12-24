import AuxWeyl

/- PowV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem loss_dichotomy {M R A e r : ℕ} (hm : M=2^e) (hr : R=2^r) :
    R*Nat.gcd M A ≤ M ∨ M ∣ A*R := by
  let g := Nat.gcd M A
  let d := M/g
  have h : g*d=M := Nat.mul_div_cancel' (Nat.gcd_dvd_left M A)
  obtain ⟨i,_,hi⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp
    (show d ∣ 2^e from hm ▸ (show d ∣ M from ⟨g,by rw [mul_comm,h]⟩))
  rcases le_total r i with he|he
  · left
    have ht : R ≤ d := by rw [hr,hi];exact Nat.pow_le_pow_right (by decide) he
    exact (Nat.mul_le_mul_right g ht).trans_eq ((mul_comm _ _).trans h)
  right
  have ht : d ∣ R := by rw [hr,hi];exact pow_dvd_pow _ he
  exact h ▸ (show g*d ∣ A*R from mul_dvd_mul (Nat.gcd_dvd_right _ _) ht)

theorem drop_shift {M R u e r : ℕ} (hm : M=2^e) (hr : R=2^r) (hu : ¬ R ∣ u)
    {a : ℤ} (h : (M:ℤ) ∣ a*u) : (M:ℤ) ∣ a*R := by
  have hp : 0 < M := by rw [hm];positivity
  let A := a.natAbs
  have ha : M ∣ A*u := by simpa only [Int.natAbs_mul,Int.natAbs_natCast] using
    Int.natAbs_dvd_natAbs.mpr h
  let g := Nat.gcd M A
  let d := M/g
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ hp
  have hd : g*d=M := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have ht : d ∣ u := by
    apply (Nat.coprime_div_gcd_div_gcd hg).dvd_of_dvd_mul_left
    apply Nat.dvd_of_mul_dvd_mul_left hg
    rw [Nat.mul_div_cancel' (Nat.gcd_dvd_left M A),← mul_assoc,
        Nat.mul_div_cancel' (Nat.gcd_dvd_right M A)]
    exact ha
  have hh : d ∣ 2^e := by rw [← hm];exact ⟨g,by rw [mul_comm,hd]⟩
  obtain ⟨i,_,hi⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hh
  have hw : d ∣ R := by
    rw [hr,hi]
    apply pow_dvd_pow
    by_contra! he
    apply hu
    apply dvd_trans _ ht
    rw [hr,hi];exact pow_dvd_pow _ he.le
  apply Int.natAbs_dvd_natAbs.mp
  simp only [Int.natAbs_mul,Int.natAbs_natCast]
  exact hd ▸ (show g*d ∣ A*R from mul_dvd_mul (Nat.gcd_dvd_right _ _) hw)

theorem modW_dvd {M q : ℕ} (hm : 0 < M) (a : ℤ) :
    M ∣ modW M a*q ↔ (M:ℤ) ∣ a*q := by
  have he : Int.ModEq M (modW M a:ℤ) a := by
    unfold Int.ModEq modW
    rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega)),Int.emod_emod]
  rw [← Int.natCast_dvd_natCast,Int.natCast_mul,← Int.modEq_zero_iff_dvd,← Int.modEq_zero_iff_dvd]
  exact ⟨fun h => (he.mul_right _).symm.trans h,fun h => (he.mul_right _).trans h⟩
end Cost
end
end AuxNiceness.C3

/- SingleV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def vertV (P B u : ℕ) (p : ToneW) := verticalW B (shiftedW p P B u 0)
def tightV (B R : ℕ) (p : ToneW) := (B:ℤ) ∣ 6*p.k*R^2
def keepV (B R : ℕ) (p : ToneW) := tightV B R p ∧ p.l=0 ∧ (B:ℤ)^3 ∣ 4*p.a*R^3

theorem vert_cap {B : ℕ} (hb : 0 < B) (P u : ℕ) (p : ToneW) : ‖vertV P B u p‖^2 ≤ 1 := by
  apply (vertical_energy hb _).trans
  rw [div_le_one (by positivity)]
  exact Nat.cast_le.mpr (Nat.le_of_dvd (by positivity) (Nat.gcd_dvd_left _ _))

theorem loose_energy {B R e r u : ℕ} (hb : B=2^e) (hr : R=2^r) (hu : ¬ R ∣ u)
    (P : ℕ) {p : ToneW} (hk : ¬ tightV B R p) :
    R*‖vertV P B u p‖^2 ≤ 1 := by
  let h := shiftedW p P B u 0
  have hp : 0 < B := by rw [hb];positivity
  have hm : B^3 = 2^(e*3) := by rw [hb,pow_mul]
  apply (mul_le_mul_of_nonneg_left (vertical_energy hp h) (Nat.cast_nonneg R)).trans
  rw [← mul_div_assoc,div_le_one (by positivity)]
  rw [← Nat.cast_mul,Nat.cast_le]
  rcases loss_dichotomy (A:=2*modW (B^3) h.Q) hm hr with hd|hd
  · exact hd
  exfalso
  apply hk
  have hv : B^3 ∣ modW (B^3) h.Q*(2*R) := by rw [show modW (B^3) h.Q*(2*R)=2*modW (B^3) h.Q*R by ring];exact hd
  rw [modW_dvd (by positivity)] at hv
  change (↑(B^3:ℕ):ℤ) ∣ 3*p.k*u*(B:ℤ)^2*↑(2*R:ℕ) at hv
  push_cast at hv
  have he : (B:ℤ) ∣ 6*p.k*R*u := by
    apply Int.dvd_of_mul_dvd_mul_left (by positivity : (B:ℤ)^2 ≠ 0)
    convert hv using 1 <;> ring
  have he' := drop_shift hb hr hu he
  unfold tightV
  convert he' using 1;ring

theorem tight_div {B R e r u : ℕ} (hb : B=2^e) (hr : R=2^r) (hu : ¬ R ∣ u)
    (P : ℕ) {p : ToneW} (hk : tightV B R p) (hv : vertV P B u p ≠ 0) :
    (B:ℤ)^3 ∣ 2*(R:ℤ)^3*(2*p.a+3*p.l*u) := by
  let h := shiftedW p P B u 0
  have hp : 0 < B := by rw [hb];positivity
  have hm : B^3 = 2^(e*3) := by rw [hb,pow_mul]
  have hq : B^3 ∣ modW (B^3) h.Q*(2*R^2) := by
    rw [modW_dvd (by positivity)]
    unfold h shiftedW
    dsimp only
    push_cast
    convert mul_dvd_mul hk (dvd_mul_left ((B:ℤ)^2) (u:ℤ)) using 1 <;> ring
  have ht : B^3 ∣ modW (B^3) h.T*(2*R^2) := by
    by_contra hn
    exact hv (vertical_zero hp h hq hn)
  rw [modW_dvd (by positivity)] at ht
  have hh : (↑(B^3:ℕ):ℤ) ∣ (2*R^2*(2*p.a+3*p.l*u))*u := by
    have hx : (↑(B^3:ℕ):ℤ) ∣ 6*p.k*R^2*(P*u^2*B^2:ℤ) := by
      rw [Nat.cast_pow,pow_succ' (B:ℤ) 2]
      exact mul_dvd_mul hk (dvd_mul_left _ _)
    have hz := dvd_sub ht hx
    unfold h shiftedW at hz
    dsimp only at hz
    push_cast at hz
    rw [Nat.cast_pow]
    convert hz using 1; ring
  have hs := drop_shift hm hr hu hh
  rw [Nat.cast_pow] at hs
  convert hs using 1;ring
end Cost
end
end AuxNiceness.C3

/- SparseV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem single_shift {B R e r P : ℕ} (hb : B=2^e) (hr : R=2^r)
    {p : ToneW} (hk : tightV B R p) (hn : ¬ keepV B R p)
    (hl : 6*(R:ℝ)^3*|(p.l:ℝ)| < (B:ℝ)^2) :
    ((range B).filter (fun u => (¬ R ∣ u) ∧ vertV P B u p ≠ 0)).card ≤ 1 := by
  apply card_le_one.mpr
  intro u hu v hv
  obtain ⟨hu,hu',hu''⟩ := mem_filter.mp hu
  obtain ⟨hv,hv',hv''⟩ := mem_filter.mp hv
  have h := tight_div hb hr hu' P hk hu''
  have h' := tight_div hb hr hv' P hk hv''
  have h₀ : p.l ≠ 0 := by
    intro he
    apply hn
    refine ⟨hk,he,?_⟩
    rw [he] at h
    convert h using 1;ring
  have hd : (B:ℤ)^3 ∣ 6*(R:ℤ)^3*p.l*((u:ℤ)-v) := by
    convert dvd_sub h h' using 1;ring
  have hr' : 0 < R := by rw [hr];positivity
  have hp : 0 < B := by rw [hb];positivity
  have ht : |(u:ℝ)-v| ≤ B := by
    have a : (u:ℝ) ≤ B := Nat.cast_le.mpr (mem_range.mp hu).le
    have b : (v:ℝ) ≤ B := Nat.cast_le.mpr (mem_range.mp hv).le
    rw [abs_le];constructor <;> linarith
  have hs : |(6:ℝ)*R^3*p.l*((u:ℝ)-v)| < (B:ℝ)^3 := by
    rw [abs_mul,abs_mul,abs_of_nonneg (by positivity : (0:ℝ) ≤ 6*R^3),pow_succ (B:ℝ) 2]
    exact (mul_le_mul_of_nonneg_left ht (by positivity)).trans_lt (mul_lt_mul_of_pos_right hl (by positivity))
  have hi : |(6:ℤ)*R^3*p.l*((u:ℤ)-v)| < (B:ℤ)^3 := by exact_mod_cast hs
  have he := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd (by
    have he' : |(6:ℤ)*R^3*p.l*((u:ℤ)-v)| < |(B:ℤ)^3| := by rwa [abs_of_nonneg (by positivity : (0:ℤ) ≤ (B:ℤ)^3)]
    simpa only [← Int.natCast_natAbs,Int.ofNat_lt] using he')
  have hh : (6:ℤ)*R^3*p.l ≠ 0 := mul_ne_zero (by positivity) h₀
  exact_mod_cast sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left hh)

theorem multiplesV {B R : ℕ} (hr : 0 < R) (hd : R ∣ B) :
    ((range B).filter (fun u => R ∣ u)).card ≤ B/R := by
  rw [← card_range (B/R)]
  apply card_le_card_of_injOn (fun u => u/R)
  · intro u hu
    apply mem_range.mpr;rw [Nat.div_lt_iff_lt_mul hr,Nat.div_mul_cancel hd]
    exact mem_range.mp (mem_filter.mp hu).1
  intro u hu v hv h
  exact (Nat.div_mul_cancel (mem_filter.mp hu).2).symm.trans
    ((congrArg (· * R) h).trans (Nat.div_mul_cancel (mem_filter.mp hv).2))
end Cost
end
end AuxNiceness.C3

/- MeanV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem vertical_mean {B R e r : ℕ} (hb : B=2^e) (hr : R=2^r) (hd : R ∣ B)
    (P : ℕ) {p : ToneW} (hn : ¬ keepV B R p)
    (hl : 6*(R:ℝ)^3*|(p.l:ℝ)| < (B:ℝ)^2) :
    (R:ℝ)*(∑ u ∈ range B, ‖vertV P B u p‖^2) ≤ 2*B := by
  have hp : 0 < B := by rw [hb];positivity
  have hR : 0 < R := by rw [hr];positivity
  let f := fun u => ‖vertV P B u p‖^2
  have hc (s : Finset ℕ) : ∑ u ∈ s, f u ≤ (s.card:ℝ) := by
    simpa using sum_le_sum (s:=s) fun u _ => vert_cap hp P u p
  rw [← sum_filter_add_sum_filter_not (range B) (fun u => R ∣ u),mul_add,two_mul]
  apply add_le_add
  · apply (mul_le_mul_of_nonneg_left ((hc _).trans (Nat.cast_le.mpr (multiplesV hR hd)))
      (Nat.cast_nonneg R)).trans
    exact_mod_cast Nat.mul_div_le B R
  by_cases hk : tightV B R p
  · let S := (range B).filter (fun u => ¬ R ∣ u)
    have he : ∑ u ∈ S, f u = ∑ u ∈ S.filter (fun u => vertV P B u p ≠ 0), f u := by
      symm;apply sum_filter_of_ne
      intro u _ h hu;apply h;simp [f,hu]
    rw [he]
    have ht : (S.filter (fun u => vertV P B u p ≠ 0)).card ≤ 1 := by
      unfold S;rw [filter_filter];exact single_shift hb hr hk hn hl
    apply (mul_le_mul_of_nonneg_left ((hc _).trans (Nat.cast_le.mpr ht)) (Nat.cast_nonneg R)).trans
    rw [Nat.cast_one,mul_one];exact Nat.cast_le.mpr (Nat.le_of_dvd hp hd)
  rw [mul_sum]
  apply (sum_le_sum fun u hu => loose_energy hb hr (mem_filter.mp hu).2 P hk).trans
  rw [sum_const,nsmul_eq_mul,mul_one]
  exact Nat.cast_le.mpr ((card_filter_le _ _).trans (card_range B).le)

end Cost
end
end AuxNiceness.C3

/- ShearV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def addV (p q : ToneW) : ToneW := ⟨p.a+q.a,p.k+q.k,p.l+q.l⟩
def shearV (u : ℕ) (p : ToneW) : ToneW := ⟨p.a+3*p.l*u,p.k,p.l⟩
def dualV (u : ℕ) (p : ToneW) : ToneW := ⟨-(p.a+3*p.l*u),-p.k,-p.l⟩
def hV (B v : ℕ) (p : ToneW) : ToneW := ⟨p.a+3*p.k*B^2*v,p.k,p.l⟩
def phV (P B n u v : ℕ) (p : ToneW) := (shiftedW p P B u v).slow (P*B) n

theorem dual_inj (u : ℕ) : Function.Injective (dualV u) := by
  rintro ⟨a,k,l⟩ ⟨b,j,m⟩ h
  simp only [dualV,ToneW.mk.injEq,neg_inj] at h
  obtain ⟨ha,rfl,rfl⟩ := h
  rw [add_right_cancel ha]

theorem phase_join (P B n u : ℕ) (p q : ToneW) :
    phV P B n u 0 (addV p q) = phV P B n u 0 p * phV P B n u 0 q := by
  simp only [phV,AtomW.slow,shiftedW,addV,← turn_add,Int.cast_add]
  congr 1
  ring

theorem phase_origin (P B n : ℕ) (p : ToneW) : phV P B n 0 0 p = 1 := by
  simp [phV,AtomW.slow,shiftedW,turnZ]

set_option maxHeartbeats 1200000 in
theorem phase_transport {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (n u v : ℕ) (p : ToneW) :
    phV P B n u v p = phV P B (n+P*u) 0 v p * phV P B n u 0 (hV B v p) := by
  simp only [phV,AtomW.slow,shiftedW,hV,← turn_add]
  congr 1
  push_cast
  field_simp
  ring

theorem phase_norm (P B n u v : ℕ) (p : ToneW) : ‖phV P B n u v p‖ = 1 := turn_norm _

theorem dual_match (p q : ToneW) (u : ℕ) :
    ((addV p (shearV u q)).mode 0).mean = if p = dualV u q then 1 else 0 := by
  obtain ⟨a,k,l⟩ := p
  obtain ⟨b,j,m⟩ := q
  simp only [addV,shearV,dualV,ToneW.mode,ModeW.mean,ToneW.mk.injEq,and_true]
  congr 1
  exact propext (by omega)
end Cost
end
end AuxNiceness.C3

/- FactorV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def pairV (f : SeriesW ι) (B v : ℕ) (i : ι × ι) :=
  addV (f.tone i.1) (hV B v (f.tone i.2))
def ampV (f : SeriesW ι) (P B v n : ℕ) (i : ι × ι) :=
  f.coeff i.1 * f.coeff i.2 * phV P B n 0 v (f.tone i.2)
def mulV (P B n u : ℕ) (q : ToneW) := phV P B n u 0 q * vertV P B u q
def crossV (i j : ι × ι) := ((i.1,j.1),(i.2,j.2))

theorem fold_tone (f : SeriesW ι) (P B u v : ℕ) (i j : ι × ι) :
    (foldW f P B u v (crossV i j)).p = addV (pairV f B v i) (shearV u (pairV f B v j)) := by
  simp only [foldW,crossV,AtomW.join,shiftedW,addV,pairV,hV,shearV,ToneW.mk.injEq]
  constructor
  · ring
  constructor <;> ring

theorem fold_residue (f : SeriesW ι) (P B u v : ℕ) (i j : ι × ι) :
    (foldW f P B u v (crossV i j)).fast B =
      (shiftedW (pairV f B v j) P B u 0).fast B := by
  funext r
  have hq : (foldW f P B u v (crossV i j)).Q = (shiftedW (pairV f B v j) P B u 0).Q := by
    simp only [foldW,crossV,AtomW.join,shiftedW,pairV,addV,hV];ring
  have ht : (foldW f P B u v (crossV i j)).T = (shiftedW (pairV f B v j) P B u 0).T := by
    simp only [foldW,crossV,AtomW.join,shiftedW,pairV,addV,hV];ring
  rw [AtomW.fast,AtomW.fast,hq,ht]

theorem slow_join (a b : AtomW) (N n : ℕ) :
    (a.join b).slow N n = a.slow N n*b.slow N n := by
  rw [AtomW.slow,AtomW.slow,AtomW.slow,← turn_add]
  simp only [AtomW.join]
  congr 1;ring

theorem fold_weight (f : SeriesW ι) {P B : ℕ} (hp : 0 < P) (hb : 0 < B)
    (u v n : ℕ) (i j : ι × ι) :
    (productsW f P B u v).weight (crossV i j) n =
      ampV f P B v n i * ampV f P B v (n+P*u) j * phV P B n u 0 (pairV f B v j) := by
  simp only [productsW,foldW,crossV,slow_join,ampV,pairV,phase_join]
  simp only [← phV.eq_def,phase_origin]
  rw [phase_transport hp hb n u v (f.tone j.2)]
  ring

theorem factor_ideal (f : SeriesW ι) {P B : ℕ} (hp : 0 < P) (hb : 0 < B)
    (u v n : ℕ) (i j : ι × ι) :
    let F := productsW f P B u v
    F.weight (crossV i j) n * (F.tone (crossV i j)).average B (F.residue (crossV i j)) =
    (if pairV f B v i = dualV u (pairV f B v j) then ampV f P B v n i else 0) *
      (ampV f P B v (n+P*u) j * mulV P B n u (pairV f B v j)) := by
  dsimp only
  rw [fold_weight f hp hb]
  simp only [productsW,ToneW.average,fold_residue,fold_tone,dual_match,mulV,vertV,verticalW]
  split <;> ring
end Cost
end
end AuxNiceness.C3

/- GroupV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def pairsV (f : SeriesW ι) := f.terms ×ˢ f.terms
def modesV (f : SeriesW ι) (B v : ℕ) := (pairsV f).image (pairV f B v)
def groupV (f : SeriesW ι) (P B v n : ℕ) (p : ToneW) :=
  ∑ i ∈ (pairsV f).filter (fun i => pairV f B v i=p), ampV f P B v n i
def partV (f : SeriesW ι) (P B u v n : ℕ) (q : ToneW) :=
  groupV f P B v n (dualV u q) * (groupV f P B v (n+P*u) q * mulV P B n u q)

theorem transposeV (s : Finset ι) (F : (ι × ι) × (ι × ι) → ℂ) :
    ∑ i ∈ (s ×ˢ s) ×ˢ (s ×ˢ s), F i =
    ∑ j ∈ s ×ˢ s, ∑ i ∈ s ×ˢ s, F (crossV i j) := by
  rw [sum_comm (s:=s ×ˢ s)]
  simp only [sum_product,crossV]
  apply sum_congr rfl;intro a _
  rw [sum_comm]

theorem regroupV (f : SeriesW ι) (B v n P : ℕ) (H : ToneW → ℂ) :
    ∑ i ∈ pairsV f, H (pairV f B v i) * ampV f P B v n i =
      ∑ p ∈ modesV f B v, H p * groupV f P B v n p := by
  have hm : ∀ i ∈ pairsV f, pairV f B v i ∈ modesV f B v := fun i h => mem_image_of_mem _ h
  rw [← sum_fiberwise_of_maps_to hm]
  apply sum_congr rfl;intro p _
  rw [groupV,mul_sum]
  apply sum_congr rfl;intro i hi
  rw [(mem_filter.mp hi).2]

theorem grouped_ideal (f : SeriesW ι) {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (u v n : ℕ) :
    (productsW f P B u v).ideal B n = ∑ q ∈ modesV f B v, partV f P B u v n q := by
  let H := fun q => groupV f P B v n (dualV u q) * mulV P B n u q
  unfold FamilyW.ideal
  rw [show (productsW f P B u v).terms = (f.terms ×ˢ f.terms) ×ˢ (f.terms ×ˢ f.terms) by rfl,transposeV f.terms]
  refine Eq.trans ?_ ((regroupV f B v (n+P*u) P H).trans ?_)
  · apply sum_congr rfl;intro j _
    simp only [factor_ideal f hp hb,← sum_mul,← sum_filter]
    unfold H groupV pairsV
    ring
  apply sum_congr rfl;intro q _
  unfold H partV
  ring
end Cost
end
end AuxNiceness.C3

/- GramV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
local notation "cc" => starRingEnd ℂ
variable {ι : Type}
def minusV (p q : ToneW) : ToneW := ⟨p.a-q.a,p.k-q.k,p.l-q.l⟩
def gramV (f : SeriesW ι) (P B v : ℕ) : FamilyW ((ι × ι) × (ι × ι)) :=
  ⟨pairsV f ×ˢ pairsV f,fun i => minusV (pairV f B v i.1) (pairV f B v i.2),
   fun i n => ampV f P B v n i.1 * cc (ampV f P B v n i.2),fun _ _ => 1⟩

theorem level_wave (p : ToneW) {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (v n : ℕ) :
    (p.mode 0).wave (P*B) B (n+v) = phV P B n 0 v p * ((hV B v p).mode 0).wave (P*B) B n := by
  have h := shifted_exact p hp hb 0 v n
  have ht : (shiftedW p P B 0 v).p = hV B v p := by simp [shiftedW,hV]
  have he : (shiftedW p P B 0 v).fast B (n%B^3) = 1 := by simp [AtomW.fast,shiftedW,turnZ]
  rw [AtomW.eval,ToneW.value,ht,he,one_mul,mul_zero,add_zero] at h
  exact h.symm

theorem add_wave (p q : ToneW) (N B n : ℕ) :
    ((addV p q).mode 0).wave N B n = (p.mode 0).wave N B n * (q.mode 0).wave N B n := by
  simp only [ToneW.mode,ModeW.wave,jointW,addV,← turn_add,Int.cast_add,Nat.cast_zero]
  congr 1;ring

theorem minus_wave (p q : ToneW) (N B n : ℕ) :
    ((minusV p q).mode 0).wave N B n =
      (p.mode 0).wave N B n * cc ((q.mode 0).wave N B n) := by
  simp only [ToneW.mode,ModeW.wave,jointW,minusV,← turn_neg,← turn_add,Int.cast_sub,Nat.cast_zero]
  congr 1;ring

theorem horizontal_eval (f : SeriesW ι) {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (v n : ℕ) :
    f.eval (P*B) B n * f.eval (P*B) B (n+v) =
    ∑ i ∈ pairsV f, ampV f P B v n i * ((pairV f B v i).mode 0).wave (P*B) B n := by
  rw [SeriesW.eval,SeriesW.eval,sum_mul_sum,pairsV,sum_product]
  apply sum_congr rfl;intro i _
  apply sum_congr rfl;intro j _
  simp only [level_wave _ hp hb v n,pairV,ampV,add_wave]
  ring

theorem gram_actual (f : SeriesW ι) {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (v n : ℕ) :
    (gramV f P B v).actual (P*B) B n =
    (‖f.eval (P*B) B n * f.eval (P*B) B (n+v)‖^2:ℝ) := by
  rw [horizontal_eval f hp hb,← Complex.normSq_eq_norm_sq,← Complex.mul_conj,map_sum,sum_mul_sum]
  simp only [FamilyW.actual,gramV,sum_product,ToneW.value,one_mul,minus_wave,map_mul]
  apply sum_congr rfl;intro i _
  apply sum_congr rfl;intro j _
  ring
end Cost
end
end AuxNiceness.C3

/- GramMeanV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
local notation "cc" => starRingEnd ℂ
variable {ι : Type}
def energyV (f : SeriesW ι) (P B v n : ℕ) :=
  ∑ p ∈ modesV f B v, ‖groupV f P B v n p‖^2

theorem gram_diag (p q : ToneW) {B : ℕ} (hb : 0 < B) :
    (minusV p q).average B (fun _ => 1) = if q=p then 1 else 0 := by
  obtain ⟨a,k,l⟩ := p
  obtain ⟨b,j,m⟩ := q
  rw [ToneW.average,sum_const,card_range,nsmul_eq_mul,mul_one,div_self (by exact_mod_cast (pow_pos hb 3).ne' : (↑(B^3:ℕ):ℂ) ≠ 0),one_mul]
  simp only [minusV,ToneW.mode,ModeW.mean,ToneW.mk.injEq,and_true]
  congr 1;exact propext (by omega)

theorem gram_ideal (f : SeriesW ι) {B : ℕ} (hb : 0 < B) (P v n : ℕ) :
    (gramV f P B v).ideal B n = (energyV f P B v n:ℂ) := by
  let H := fun p => cc (groupV f P B v n p)
  simp only [FamilyW.ideal,gramV,sum_product,gram_diag _ _ hb]
  refine Eq.trans ?_ ((regroupV f B v n P H).trans ?_)
  · apply sum_congr rfl;intro i _
    unfold H groupV
    rw [map_sum,sum_mul,sum_filter]
    apply sum_congr rfl;intro j _
    split <;> ring
  rw [energyV,Complex.ofReal_sum]
  apply sum_congr rfl;intro p _
  rw [← Complex.normSq_eq_norm_sq,← Complex.mul_conj,mul_comm]

def gramAtom (f : SeriesW ι) (P B v : ℕ) (i j : ι × ι) : AtomW :=
  let a := shiftedW (f.tone i.2) P B 0 v
  let b := shiftedW (f.tone j.2) P B 0 v
  ⟨minusV (pairV f B v i) (pairV f B v j),0,0,a.x-b.x,a.y-b.y,a.z-b.z⟩

theorem gram_limit {P B v : ℕ} (hp : 0 < P) (hb : 0 < B) (hv : v ≤ B)
    {f : SeriesW ι} (hf : SmallW f B) {i j : ι × ι} (hi : i ∈ pairsV f) (hj : j ∈ pairsV f) :
    (gramAtom f P B v i j).limit (80*(B:ℝ)^8) := by
  let A := fun i : ι × ι => AtomW.join (shiftedW (f.tone i.1) P B 0 0) (shiftedW (f.tone i.2) P B 0 v)
  have hh (i : ι × ι) (h : i ∈ pairsV f) : (A i).limit (40*(B:ℝ)^8) := by
    obtain ⟨h₁,h₂⟩ := mem_product.mp h
    have hu (x : ι) (hx : x ∈ f.terms) (t : ℕ) (ht : t ≤ B) :=
      shift_limit hp hb (Nat.zero_le _) ht (hf.tone x hx).1 (hf.tone x hx).2.1 (hf.tone x hx).2.2
    rw [show 40*(B:ℝ)^8=20*B^8+20*B^8 by ring]
    exact join_limit (hu _ h₁ _ (Nat.zero_le _)) (hu _ h₂ _ hv)
  have ha := hh i hi
  have hc := hh j hj
  have hd {x y : ℝ} (hx : |x| ≤ 40*(B:ℝ)^8) (hy : |y| ≤ 40*(B:ℝ)^8) :
      |x-y| ≤ 80*(B:ℝ)^8 := (abs_sub _ _).trans (by linarith)
  constructor
  · simpa [A,gramAtom,AtomW.join,minusV,pairV,addV,hV,shiftedW] using hd ha.a hc.a
  · simpa [A,gramAtom,AtomW.join,minusV,pairV,addV,hV,shiftedW] using hd ha.k hc.k
  · simpa [A,gramAtom,AtomW.join,minusV,pairV,addV,hV,shiftedW] using hd ha.l hc.l
  · simpa [A,gramAtom,AtomW.join,shiftedW] using hd ha.x hc.x
  simpa [A,gramAtom,AtomW.join,shiftedW] using hd ha.y hc.y
end Cost
end
end AuxNiceness.C3

/- ControlV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
local notation "cc" => starRingEnd ℂ
theorem weight_gram {ι : Type} (f : SeriesW ι) (P B v : ℕ) (i : (ι × ι) × (ι × ι)) :
    (gramV f P B v).weight i = fun n =>
      (f.coeff i.1.1*f.coeff i.1.2)*cc (f.coeff i.2.1*f.coeff i.2.2) *
        (gramAtom f P B v i.1 i.2).slow (P*B) n := by
  funext n
  simp only [gramV,ampV,phV,gramAtom,AtomW.slow,map_mul,← turn_neg]
  rw [show ∀ a b c d : ℂ, a*b*(c*d)=a*c*(b*d) by intros;ring]
  rw [← turn_add]
  congr 2
  ring

theorem gram_control {ι : Type} {P B v : ℕ} (hp : 0 < P) (hb : 24 ≤ B)
    (hv : v ≤ B) {f : SeriesW ι} (hf : SmallW f B) :
    (gramV f P B v).control B (P*B) 72 := by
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
    have h := gram_limit hp hb' hv hf (mem_product.mp hi).1 (mem_product.mp hi).2
    exact ⟨h.a.trans h₃,h.k.trans h₃,h.l.trans h₃,by change 0 < B^3;positivity⟩
  · intro i _ r
    exact (norm_one (α:=ℂ)).le
  have hc (i) (hi : i ∈ (gramV f P B v).terms) :
      varW ((gramV f P B v).weight i) (P*B) ≤ (B:ℝ)^12 := by
    have hh (x y : ι) : ‖f.coeff x*f.coeff y‖ ≤ 1 := by
      rw [norm_mul]
      exact (mul_le_of_le_one_right (norm_nonneg _) (hf.coeff _)).trans (hf.coeff _)
    apply le_trans _ h₂
    rw [weight_gram]
    apply slow_var (gram_limit hp hb' hv hf (mem_product.mp hi).1 (mem_product.mp hi).2) le_rfl
    rw [norm_mul,Complex.norm_conj]
    exact (mul_le_of_le_one_right (norm_nonneg _) (hh _ _)).trans (hh _ _)
  apply (sum_le_sum hc).trans
  rw [sum_const,nsmul_eq_mul]
  have ht : (gramV f P B v).terms.card ≤ B^60 := by
    simp only [gramV,pairsV,card_product]
    rw [show B^60=(B^15*B^15)*(B^15*B^15) by ring]
    exact Nat.mul_le_mul (Nat.mul_le_mul hf.count hf.count) (Nat.mul_le_mul hf.count hf.count)
  apply (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr ht) (by positivity : 0 ≤ (B:ℝ)^12)).trans
  rw [Nat.cast_pow,← pow_add]

end Cost
end
end AuxNiceness.C3

/- EnergyV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}

theorem energy_sum {P B v : ℕ} (hp : 0 < P) (hb : 24 ≤ B)
    (hn : (B^(72+1+6))^16 ≤ P*B) (hv : v ≤ B)
    {f : SeriesW ι} (hf : SmallW f B) (hu : ∀ n, ‖f.eval (P*B) B n‖ ≤ 1) :
    ∑ n ∈ range (P*B), energyV f P B v n ≤ 2*↑(P*B:ℕ) := by
  have hb' : 0 < B := by omega
  have h := family_saving (m:=72) (r:=1) hb hn le_rfl (gram_control hp hb hv hf)
  simp only [gram_actual f hp hb',gram_ideal f hb',← Complex.ofReal_sum,← Complex.ofReal_sub,
    Complex.norm_real,Real.norm_eq_abs,pow_one] at h
  have h₁ (n) : ‖f.eval (P*B) B n * f.eval (P*B) B (n+v)‖^2 ≤ 1 := by
    rw [norm_mul]
    exact pow_le_one₀ (by positivity) ((mul_le_of_le_one_right (norm_nonneg _) (hu _)).trans (hu _))
  have h₂ := sum_le_sum (s:=range (P*B)) fun n _ => h₁ n
  rw [sum_const,card_range,nsmul_eq_mul,mul_one] at h₂
  have h₃ := div_le_self (Nat.cast_nonneg (α:=ℝ) (P*B)) (by exact_mod_cast hb' : (1:ℝ) ≤ B)
  linarith only [(abs_le.mp h).1,h₂,h₃]

theorem group_out (f : SeriesW ι) (P B v n : ℕ) {p : ToneW} (h : p ∉ modesV f B v) :
    groupV f P B v n p = 0 := by
  apply sum_eq_zero
  intro i hi
  obtain ⟨hi,he⟩ := mem_filter.mp hi
  exact (h (mem_image.mpr ⟨i,hi,he⟩)).elim

theorem dual_energy (f : SeriesW ι) (P B v n u : ℕ) (s : Finset ToneW) :
    ∑ q ∈ s, ‖groupV f P B v n (dualV u q)‖^2 ≤ energyV f P B v n := by
  rw [← sum_image (g:=dualV u) (f:=fun p => ‖groupV f P B v n p‖^2) (dual_inj u).injOn]
  let S := s.image (dualV u)
  let T := modesV f B v
  apply le_trans (b:=∑ p ∈ S ∪ T, ‖groupV f P B v n p‖^2)
  · exact sum_le_sum_of_subset_of_nonneg subset_union_left (fun _ _ _ => sq_nonneg _)
  exact le_of_eq (sum_subset subset_union_right (fun p _ h => by rw [group_out f _ _ _ _ h];simp)).symm

theorem group_shift (f : SeriesW ι) (P B v u : ℕ) (hu : u < B) (p : ToneW) :
    ∑ n ∈ range (P*(B-u)), ‖groupV f P B v (n+P*u) p‖^2 ≤
      ∑ n ∈ range (P*B), ‖groupV f P B v n p‖^2 := by
  apply interval_cap (e:=fun n => ‖groupV f P B v n p‖^2) (fun _ => sq_nonneg _)
  rw [← mul_add,Nat.add_sub_of_le hu.le]
end Cost
end
end AuxNiceness.C3

/- LossV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def massV (f : SeriesW ι) (P B v : ℕ) (s : Finset ToneW) :=
  ∑ u ∈ range B, ‖∑ n ∈ range (P*(B-u)), ∑ q ∈ s, partV f P B u v n q‖

def EGroup (f : SeriesW ι) (P B v : ℕ) (q : ToneW) :=
  ∑ n ∈ range (P*B), ‖groupV f P B v n q‖^2

theorem loss_one (f : SeriesW ι) (P B v u n D : ℕ) (s : Finset ToneW) :
    2*(D:ℝ)*‖∑ q ∈ s, partV f P B u v n q‖ ≤ energyV f P B v n +
      ∑ q ∈ s, D^2*‖vertV P B u q‖^2*‖groupV f P B v (n+P*u) q‖^2 := by
  apply le_trans _ (add_le_add (dual_energy f P B v n u s) le_rfl)
  apply (mul_le_mul_of_nonneg_left (norm_sum_le _ _) (by positivity)).trans
  rw [mul_sum,← sum_add_distrib]
  apply sum_le_sum;intro q _
  rw [partV,mulV,norm_mul,norm_mul,norm_mul,phase_norm,one_mul]
  linarith only [sq_nonneg (‖groupV f P B v n (dualV u q)‖-
    D*‖vertV P B u q‖*‖groupV f P B v (n+P*u) q‖)]

theorem loss_column (f : SeriesW ι) (P B v u D : ℕ) (hu : u < B) (s : Finset ToneW) :
    2*(D:ℝ)*‖∑ n ∈ range (P*(B-u)), ∑ q ∈ s, partV f P B u v n q‖ ≤
      (∑ n ∈ range (P*B), energyV f P B v n) +
      ∑ q ∈ s, D^2*‖vertV P B u q‖^2*EGroup f P B v q := by
  apply (mul_le_mul_of_nonneg_left (norm_sum_le _ _) (by positivity)).trans
  rw [mul_sum]
  apply (sum_le_sum fun n _ => loss_one f P B v u n D s).trans
  rw [sum_add_distrib,sum_comm (t:=s)]
  apply add_le_add
  · exact sum_le_sum_of_subset_of_nonneg (range_mono (Nat.mul_le_mul_left P (Nat.sub_le _ _)))
      (fun _ _ _ => sum_nonneg fun _ _ => sq_nonneg _)
  apply sum_le_sum;intro q _
  rw [← mul_sum]
  exact mul_le_mul_of_nonneg_left (group_shift f P B v u hu q) (by positivity)

theorem loss_total {f : SeriesW ι} {P B v D : ℕ} {s : Finset ToneW} (hs : s ⊆ modesV f B v)
    (he : ∑ n ∈ range (P*B), energyV f P B v n ≤ 2*↑(P*B:ℕ))
    (hm : ∀ q ∈ s, (D:ℝ)^2*(∑ u ∈ range B, ‖vertV P B u q‖^2) ≤ 2*B) :
    D*massV f P B v s ≤ 3*(B:ℝ)*↑(P*B:ℕ) := by
  have h : ∑ q ∈ s, EGroup f P B v q ≤ 2*↑(P*B:ℕ) := by
    unfold EGroup
    rw [sum_comm]
    apply le_trans _ he
    apply sum_le_sum;intro n _
    exact sum_le_sum_of_subset_of_nonneg hs (fun _ _ _ => sq_nonneg _)
  have ht := sum_le_sum (s:=range B) fun u hu => loss_column f P B v u D (mem_range.mp hu) s
  rw [← mul_sum,sum_add_distrib,sum_const,card_range,nsmul_eq_mul,sum_comm (t:=s)] at ht
  have hr (q) (hq : q ∈ s) : (∑ u ∈ range B, (D:ℝ)^2*‖vertV P B u q‖^2*EGroup f P B v q) ≤
      2*B*EGroup f P B v q := by
    rw [← sum_mul,← mul_sum]
    exact mul_le_mul_of_nonneg_right (hm q hq) (sum_nonneg fun _ _ => sq_nonneg _)
  have hx := ht.trans (add_le_add (mul_le_mul_of_nonneg_left he (Nat.cast_nonneg B)) (sum_le_sum hr))
  rw [← mul_sum] at hx
  unfold massV
  linarith only [hx,mul_le_mul_of_nonneg_left h (Nat.cast_nonneg B)]
end Cost
end
end AuxNiceness.C3

/- CutV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def savedV (f : SeriesW ι) (P B Y J R : ℕ) :=
  ∑ v ∈ (range Y).filter (J ≤ ·), massV f P B v ((modesV f B v).filter (keepV B R))

theorem slice_cut {P B D e r v : ℕ} (hp : 0 < P) (hb : B=2^e) (hB : 24 ≤ B)
    (hr : D^2=2^r) (hd : D^2 ∣ B) (hn : (B^(72+1+6))^16 ≤ P*B) (hv : v ≤ B)
    {f : SeriesW ι} (hf : SmallW f B) (hu : ∀ n, ‖f.eval (P*B) B n‖ ≤ 1)
    (hl : ∀ q ∈ modesV f B v, 6*((D^2:ℕ):ℝ)^3*|(q.l:ℝ)| < (B:ℝ)^2) :
    D*massV f P B v ((modesV f B v).filter (fun p => ¬ keepV B (D^2) p)) ≤
      3*(B:ℝ)*↑(P*B:ℕ) := by
  apply loss_total (filter_subset _ _) (energy_sum hp hB hn hv hf hu)
  intro q hq
  obtain ⟨hq,he⟩ := mem_filter.mp hq
  rw [← Nat.cast_pow]
  exact vertical_mean hb hr hd P he (hl q hq)

theorem split_massV (f : SeriesW ι) {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (Y J R : ℕ) :
    idealMass P B Y J f ≤ savedV f P B Y J R +
      ∑ v ∈ (range Y).filter (J ≤ ·), massV f P B v ((modesV f B v).filter (fun p => ¬ keepV B R p)) := by
  unfold savedV idealMass massV
  rw [← sum_add_distrib]
  apply sum_le_sum;intro v _
  rw [← sum_add_distrib]
  apply sum_le_sum;intro u _
  have hx (n) := (grouped_ideal f hp hb u v n).trans
    (sum_filter_add_sum_filter_not (modesV f B v) (keepV B R) (partV f P B u v n)).symm
  simp only [hx,sum_add_distrib]
  exact norm_add_le _ _

theorem eliminationV {P B D e r Y : ℕ} (hp : 0 < P) (hb : B=2^e) (hB : 24 ≤ B)
    (hr : D^2=2^r) (hd : D^2 ∣ B) (hn : (B^(72+1+6))^16 ≤ P*B) (hy : Y ≤ B)
    {f : SeriesW ι} (hf : SmallW f B) (hu : ∀ n, ‖f.eval (P*B) B n‖ ≤ 1)
    (hl : ∀ v q, q ∈ modesV f B v → 6*((D^2:ℕ):ℝ)^3*|(q.l:ℝ)| < (B:ℝ)^2) (J : ℕ) :
    idealMass P B Y J f ≤ savedV f P B Y J (D^2) + 3*(P:ℝ)*B^2*Y/D := by
  have hh : 0 < D := Nat.pos_of_ne_zero (by intro he;rw [he,zero_pow (by decide)] at hr;exact (by positivity : 0 < 2^r).ne hr)
  apply (split_massV f hp (by omega) Y J (D^2)).trans
  apply add_le_add le_rfl
  rw [le_div_iff₀ (by positivity),mul_comm, mul_sum]
  apply (sum_le_sum fun v hv => slice_cut hp hb hB hr hd hn
    ((mem_range.mp (mem_filter.mp hv).1).le.trans hy) hf hu (hl v)).trans
  rw [sum_const,nsmul_eq_mul]
  apply (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr ((card_filter_le _ _).trans (card_range Y).le))
    (by positivity)).trans
  rw [Nat.cast_mul]
  exact le_of_eq (by ring)
end Cost
end
end AuxNiceness.C3

/- HeightV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def depthV (b : ℕ) := 2^(200*b)

theorem depth_bounds {b : ℕ} (hb : 300 ≤ b) :
    24*exp (80*(b:ℝ)) ≤ depthV b ∧ (depthV b:ℝ) ≤ exp (200*(b:ℝ)) := by
  have ht : (300:ℝ) ≤ b := by exact_mod_cast hb
  unfold depthV
  push_cast
  constructor
  · apply le_trans (b:=exp (100*(b:ℝ)))
    · apply (mul_le_mul_of_nonneg_right
        (show (24:ℝ) ≤ exp (20*(b:ℝ)) by linarith [add_one_le_exp (20*(b:ℝ))]) (exp_pos _).le).trans
      rw [← exp_add];exact exp_le_exp.mpr (by linarith)
    rw [show 100*(b:ℝ)=↑(100*b:ℕ)*(1:ℝ) by push_cast;ring,exp_nat_mul,
      show 200*b=2*(100*b) by ring,pow_mul (2:ℝ) 2 (100*b)]
    exact pow_le_pow_left₀ (exp_pos _).le (by linarith [exp_three]) _
  rw [show 200*(b:ℝ)=↑(200*b:ℕ)*(1:ℝ) by push_cast;ring,exp_nat_mul]
  exact pow_le_pow_left₀ (by norm_num) (by linarith [add_one_le_exp 1]) _

theorem depth_room {b B : ℕ} (hb : 300 ≤ b) (hB : exp (60000*(b:ℝ)) ≤ B) :
    12*↑((depthV b)^2:ℕ)^3*(orderW b:ℝ)^2 < B := by
  have ht : (300:ℝ) ≤ b := by exact_mod_cast hb
  have hd := (depth_bounds hb).2
  have ho : (orderW b:ℝ) ≤ exp (100*(b:ℝ)) := Nat.floor_le (exp_pos _).le
  rw [Nat.cast_pow]
  apply lt_of_lt_of_le _ hB
  apply lt_of_le_of_lt (b:=exp (b:ℝ)*(exp (200*(b:ℝ))^2)^3*exp (100*(b:ℝ))^2)
  · have ha : (12:ℝ) ≤ exp b := by linarith [add_one_le_exp (b:ℝ)]
    gcongr
  · rw [← exp_nat_mul,← exp_nat_mul,← exp_nat_mul,← exp_add,← exp_add]
    apply exp_lt_exp.mpr;push_cast;linarith

theorem tallV {P b g t L : ℕ} (F : ℕ → ℕ → ℕ → ℝ)
    (hl : 0 < L) (hp : L^16 ≤ P) (hb : 0 < b) (v : ℕ) :
    let B := b^(g+t)
    let f := seriesW P b g t (B^2*L^2) (B*L^2) F
    32 ≤ L → ∀ q ∈ modesV f B v, |(q.l:ℝ)| ≤ 2*(B:ℝ)*L^2 := by
  intro B f hL
  let D := meshC P B
  have hB : 0 < B := by unfold B;positivity
  have ht : 2*L^2 < D := by
    have hu : L^3 ≤ P*B := (Nat.pow_le_pow_right hl (by decide : 3 ≤ 16)).trans
      (hp.trans (Nat.le_mul_of_pos_right _ hB))
    have hv : 2*L^2 < L^3 := by rw [pow_succ' L 2];exact Nat.mul_lt_mul_of_pos_right (by omega) (by positivity)
    exact hv.trans_le (hu.trans (Nat.le_self_pow (by decide : 2 ≠ 0) _))
  have hw (K : ℕ) (hk : 0 < K) : 2*(K*L^2) < D*K := by
    rw [show 2*(K*L^2)=2*L^2*K by ring]
    exact Nat.mul_lt_mul_of_pos_right ht hk
  have ha := hw (B^2) (by positivity)
  have hc := hw B hB
  have he (i) (hi : i ∈ f.terms) : |((f.tone i).l:ℝ)| ≤ ↑(B*L^2:ℕ) := by
    obtain ⟨h,h'⟩ := mem_filter.mp hi
    simp only [mem_product,mem_range] at h
    exact signed_cap hc (coeff_support (by omega : B^2*L^2 < D*B^2)
      (by omega : B*L^2 < D*B) _ _ h.2.2 h.2.1 h.1 h').1
  intro q hq
  obtain ⟨i,hi,rfl⟩ := mem_image.mp hq
  obtain ⟨hj,hk⟩ := mem_product.mp hi
  rw [pairV,addV,hV]
  dsimp only
  rw [Int.cast_add]
  apply (abs_add_le _ _).trans
  apply (add_le_add (he _ hj) (he _ hk)).trans
  push_cast;exact le_of_eq (by ring)
end Cost
end
end AuxNiceness.C3

/- ScaleV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def actualV (b g t : ℕ) (F : ℕ → ℕ → ℕ → ℝ) :=
  let B := b^(g+t)
  let L := orderW b
  seriesW (b^(rootLen b-(g+t))) b g t (B^2*L^2) (B*L^2) F

theorem paramV {b s g : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hb : 300 ≤ b) :
    let d := g+collar b s
    let B := b^d
    let D := depthV b
    B=2^(s*d) ∧ D^2=2^(200*b*2) ∧ D^2 ∣ B ∧
    12*((D^2:ℕ):ℝ)^3*(orderW b:ℝ)^2 < B := by
  intro d B D
  have hb' : (1:ℝ) ≤ b := by exact_mod_cast (by omega : 1 ≤ b)
  have hB : exp (60000*(b:ℝ)) ≤ B := by
    unfold B;rw [Nat.cast_pow]
    exact (collar_power he hs).trans (pow_le_pow_right₀ hb' (Nat.le_add_left _ _))
  have hm : B=2^(s*d) := by rw [pow_mul,← he]
  have hr : D^2=2^(200*b*2) := by unfold D depthV;rw [← pow_mul]
  refine ⟨hm,hr,?_,depth_room hb hB⟩
  rw [hm,hr]
  apply pow_dvd_pow
  have h := width_lower he hs
  unfold d collar gapFor
  rw [mul_add s,mul_left_comm s 100000]
  omega

theorem cut_actual {s b G : ℕ} (he : b=2^s) (hs : 6320*(G+100000) ≤ s)
    {F : ℕ → ℕ → ℕ → ℝ} (hf : ∀ i j k, |F i j k| ≤ 1) :
    let g := gapFor b s G
    let t := collar b s
    let d := g+t
    let B := b^d
    let P := b^(rootLen b-d)
    let Y := cubeWindow b d
    let J := firstLong b d
    let f := actualV b g t F
    idealMass P B Y J f ≤ savedV f P B Y J ((depthV b)^2) + (P:ℝ)*B^2*Y*exp (-80*(b:ℝ))/8 := by
  intro g t d B P Y J f
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 300 ≤ b := by omega
  have hb' : 0 < b := by omega
  have hp : 0 < P := pow_pos hb' _
  have hd : 2*d ≤ rootLen b := wide_room (G:=G) he ((Nat.mul_le_mul_right _ (by decide : 10 ≤ 6320)).trans hs)
  obtain ⟨hB,hn⟩ := scale_actual (m:=72) (r:=4) (G:=G) he hs
  obtain ⟨h₁,h₂,h₃,h₄⟩ := paramV (g:=g) he (by omega) hb
  have h := size_actual (g:=g) he (by omega) hb hd
  have hS := small_actual (g:=g) he (by omega) hb hd F hf
  have hy : Y ≤ B := by
    apply Nat.cast_le (α:=ℝ) |>.mp
    apply (Nat.floor_le (by positivity : 0 ≤ (b:ℝ)^d*exp (-10000*(b:ℝ)))).trans
    unfold B;rw [Nat.cast_pow]
    exact mul_le_of_le_one_right (by positivity) (exp_le_one_iff.mpr (by linarith))
  have hu (n) : ‖f.eval (P*B) B n‖ ≤ 1 := by
    have a := h.width (pow_pos h.block 2)
    have c := h.width h.block
    unfold f actualV
    rw [series_exact hp hb']
    exact (poly_root hb' (by omega : d ≤ rootLen b) hf _ _ 0 a.1 c.1 a.2 c.2 n).1
  have hl (v q) (hq : q ∈ modesV f B v) :
      6*↑((depthV b)^2:ℕ)^3*|(q.l:ℝ)| < (B:ℝ)^2 := by
    have ht := tallV (g:=g) (t:=t) F h.aux.2.1 h.room hb' v h.large q hq
    apply (mul_le_mul_of_nonneg_left ht (by positivity)).trans_lt
    change 12*↑((depthV b)^2:ℕ)^3*(orderW b:ℝ)^2 < (B:ℝ) at h₄
    change 6*↑((depthV b)^2:ℕ)^3*(2*(B:ℝ)*orderW b^2) < (B:ℝ)^2
    have hx : 0 < B := pow_pos hb' _
    linarith only [mul_lt_mul_of_pos_right h₄ (by positivity : (0:ℝ) < B)]
  apply (eliminationV hp h₁ hB h₂ h₃ hn hy hS hu hl J).trans
  apply add_le_add le_rfl
  have ht := (depth_bounds hb).1
  have hx : 0 < depthV b := by unfold depthV;positivity
  rw [neg_mul,exp_neg,div_le_iff₀ (by positivity)]
  have ht' := mul_le_mul_of_nonneg_right ht (by positivity : 0 ≤ (P:ℝ)*B^2*Y*(exp (80*(b:ℝ)))⁻¹)
  rw [show 24*exp (80*(b:ℝ))*((P:ℝ)*B^2*Y*(exp (80*(b:ℝ)))⁻¹)=24*P*B^2*Y by field_simp] at ht'
  linarith only [ht']
end Cost
end
end AuxNiceness.C3

/- FinalV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def retainedV (b g t : ℕ) (hi : Bool) :=
  let d := g+t
  let P := b^(rootLen b-d)
  let B := b^d
  let Y := cubeWindow b d
  ∀ k ∈ keys b, savedV (actualV b g t (modeC hi b g t k)) P B Y (firstLong b d)
    (depthV b^2) ≤ (P:ℝ)*B^2*Y*exp (-80*(b:ℝ))/8

theorem ideal_of_retained {s b G : ℕ} (he : b=2^s) (hs : 6320*(G+100000) ≤ s)
    (lo : retainedV b (gapFor b s G) (collar b s) false)
    (hi : retainedV b (gapFor b s G) (collar b s) true) :
    idealTarget b (gapFor b s G) (collar b s) := by
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 0 < b := by omega
  intro k hk i
  apply (cut_actual he hs (mode_bound hb i _ _ k)).trans
  cases i
  · apply (add_le_add (lo k hk) le_rfl).trans;exact le_of_eq (by ring)
  · apply (add_le_add (hi k hk) le_rfl).trans;exact le_of_eq (by ring)

theorem cube_of_retained {s b G : ℕ} (he : b=2^s) (hs : 6320*(G+100000) ≤ s) (ha : ¬ 4 ∣ s)
    (lo : retainedV b (gapFor b s G) (collar b s) false)
    (hi : retainedV b (gapFor b s G) (collar b s) true) :
    cubeComparison b (gapFor b s G) :=
  cube_of_ideal he hs ha (ideal_of_retained he hs lo hi)

theorem comparisons_of_retained {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      retainedV b g (collar b s) false → retainedV b g (collar b s) true →
      Comparisons b g v (lam b g v (cutoff b 10)) (remTerm b g v (cutoff b 10)) := by
  obtain ⟨i,h⟩ := comparisons_of_ideal hg
  refine ⟨i+6320*(G+100000),?_⟩
  intro s hs ha b he g v hl hu
  exact h s (by omega) ha b he (ideal_of_retained (G:=G) he ((Nat.le_add_left _ i).trans hs) hl hu)
end Cost
end
end AuxNiceness.C3

/- LowV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
local notation "cc" => starRingEnd ℂ

theorem low_cancel {b D g t j : ℕ} (hb : 0 < b) (hd : 0 < D) (hj : b^g ∣ j)
    (k : Key) (a h : ℕ) :
    dft (D*b^(g+t)) (liftStep D (b^(g+t)) (fun c => (modeC false b g t k a c h : ℂ))) j = 0 := by
  rw [alias_factor hd (by positivity)]
  suffices h₀ : dft (b^(g+t)) (fun c => (modeC false b g t k a c h : ℂ)) (j%b^(g+t)) = 0 by
    rw [h₀,zero_mul]
  let B := b^(g+t)
  have hm : b^g ∣ j%B := (Nat.dvd_mod_iff (by unfold B;rw [pow_add];exact dvd_mul_right _ _)).mpr hj
  have ht (i r : ℕ) : χ B (j%B) (b^t*i+r) = χ B (j%B) r := by
    rw [χ,χ,mul_add,pow_add,(root_order (by unfold B;positivity : 0 < B) _).mpr
      (show B ∣ j%B*(b^t*i) by
        rw [← mul_assoc]
        exact dvd_mul_of_dvd_left (by rw [show B=b^g*b^t by unfold B;rw [pow_add]] at *;exact mul_dvd_mul hm (dvd_refl _)) _),one_mul]
  have he (r) (hr : r ∈ range (b^t)) :
      ∑ i ∈ range (b^g), (modeC false b g t k a (b^t*i+r) h:ℂ)*cc (χ B (j%B) (b^t*i+r)) = 0 := by
    simp only [ht]
    simp only [← sum_mul,add_comm _ r,← Complex.ofReal_sum,center_low hb g t k a r h (mem_range.mp hr),
      Complex.ofReal_zero,zero_mul]
  rw [dft]
  conv => lhs;arg 1;arg 1;arg 1;rw [pow_add,mul_comm]
  rw [complex_blocks,sum_comm,sum_eq_zero he,zero_div]

theorem low_coeff_zero {b D g t j : ℕ} (hb : 0 < b) (hd : 0 < D) (hj : b^g ∣ j)
    (S U V : ℕ) (A : ℕ → ℕ) (k : Key) (a l : ℕ) :
    coeffC S D b g t U V A (modeC false b g t k) a j l = 0 := by
  let M := D*b^(g+t)
  have h (s : ℕ) : spectrum M V (fun c =>
      spectrum M V (gridC D b g t (modeC false b g t k) (A s) c) l) j = 0 := by
    rw [spectrum_swap]
    have he (y : ℕ) : spectrum M V (fun x =>
        gridC D b g t (modeC false b g t k) (A s) x y) j = 0 := by
      change spectrum M V (liftStep D (b^(g+t)) (fun c =>
        (modeC false b g t k (A s) c (y/D%b^(g+t)):ℂ))) j = 0
      rw [spectrum,low_cancel hb hd hj,zero_mul]
    simp only [he]
    simp [spectrum,dft]
  unfold coeffC twoTaper
  unfold M at h
  simp only [h]
  simp [spectrum,dft]

theorem low_frequency {b g t : ℕ} (hb : 0 < b) (k : Key) {i : IndexW}
    (hi : i ∈ (actualV b g t (modeC false b g t k)).terms) :
    ¬ (↑(b^(g+t):ℕ):ℤ) ∣ ((actualV b g t (modeC false b g t k)).tone i).k * ↑(b^t:ℕ) := by
  let B := b^(g+t)
  let D := meshC (b^(rootLen b-(g+t))) B
  let V := B*orderW b^2
  change ¬ (↑(b^(g+t):ℕ):ℤ) ∣ signedW (D*B) V i.2.1 * ↑(b^t:ℕ)
  intro h
  rw [pow_add,Nat.cast_mul,mul_comm (↑(b^g:ℕ):ℤ),mul_comm (signedW _ _ _)] at h
  have he := Int.dvd_of_mul_dvd_mul_left (by positivity) h
  have hm : (↑(b^g:ℕ):ℤ) ∣ ↑(D*B:ℕ) := by
    apply Int.natCast_dvd_natCast.mpr
    exact dvd_mul_of_dvd_right (by unfold B;rw [pow_add];exact dvd_mul_right _ _) _
  have hv : b^g ∣ i.2.1 := by
    apply Int.natCast_dvd_natCast.mp
    unfold signedW at he
    split at he
    · exact he
    exact (dvd_sub_left hm).mp he
  have hd : 0 < D := by unfold D meshC B;positivity
  exact (mem_filter.mp hi).2 (low_coeff_zero hb hd hv _ _ _ _ k _ _)
end Cost
end
end AuxNiceness.C3

/- SpacingV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem pair_spacing {B T e t R v w : ℕ} (hb : B=2^e) (ht : T=2^t)
    {p q : ToneW} (hk : ¬ (B:ℤ) ∣ q.k*T) (hw : w ≤ v)
    (h₁ : keepV B R (addV p (hV B v q))) (h₂ : keepV B R (addV p (hV B w q))) :
    T ∣ 12*R^3*(v-w) := by
  have hp : 0 < B := by rw [hb];positivity
  have hh := dvd_sub h₁.2.2 h₂.2.2
  change (B:ℤ)^3 ∣ 4*(p.a+(q.a+3*q.k*B^2*v))*R^3-4*(p.a+(q.a+3*q.k*B^2*w))*R^3 at hh
  have he : (B:ℤ) ∣ q.k*↑(12*R^3*(v-w):ℕ) := by
    apply Int.dvd_of_mul_dvd_mul_left (by positivity : (B:ℤ)^2 ≠ 0)
    rw [Nat.cast_mul,Nat.cast_sub hw]
    push_cast
    convert hh using 1 <;> ring
  by_contra hu
  exact hk (drop_shift hb ht hu he)

theorem spaced_shifts {T C Y : ℕ} (ht : 0 < T) (hc : 0 < C) (s : Finset ℕ)
    (hs : s ⊆ range Y) (h : ∀ v ∈ s, ∀ w ∈ s, w ≤ v → T ∣ C*(v-w)) :
    s.card ≤ C*Y/T+1 := by
  rw [← card_range (C*Y/T+1)]
  have hx (v w) (hv : v ∈ s) (hw : w ∈ s) (hle : w ≤ v) (he : C*v/T=C*w/T) : v=w := by
    by_contra hn
    have hh := Nat.le_of_dvd (Nat.mul_pos hc (by omega : 0 < v-w)) (h v hv w hw hle)
    have hz := (Nat.div_lt_iff_lt_mul ht).mp (by omega : C*v/T < C*w/T+1)
    rw [Nat.mul_sub] at hh
    rw [Nat.add_mul,one_mul] at hz
    have hd := Nat.div_mul_le_self (C*w) T
    omega
  apply card_le_card_of_injOn (fun i => C*i/T)
  · intro i hi
    exact mem_range.mpr (Nat.lt_succ_of_le (Nat.div_le_div_right (Nat.mul_le_mul_left C (mem_range.mp (hs hi)).le)))
  intro v hv w hw he
  rcases le_total w v with hle|hle
  · exact hx v w hv hw hle he
  exact (hx w v hw hv hle he.symm).symm

theorem low_shift_count {b s g t R : ℕ} (he : b=2^s) (hr : 0 < R) (k : Key) (Y : ℕ)
    (i : IndexW × IndexW) (hi : i ∈ pairsV (actualV b g t (modeC false b g t k))) :
    let f := actualV b g t (modeC false b g t k)
    let B := b^(g+t)
    ((range Y).filter (fun v => keepV B R (pairV f B v i))).card ≤
      12*R^3*Y/(b^t)+1 := by
  intro f B
  have hb : 0 < b := by rw [he];positivity
  have hk := low_frequency hb k (mem_product.mp hi).2
  apply spaced_shifts (by positivity) (by positivity) _ (filter_subset _ _)
  intro v hv w hw hle
  exact pair_spacing (e:=s*(g+t)) (t:=s*t) (by rw [pow_mul,← he]) (by rw [pow_mul,← he])
    hk hle (mem_filter.mp hv).2 (mem_filter.mp hw).2
end Cost
end
end AuxNiceness.C3

/- RareV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem window_floorV {b B Y : ℕ} (hb : 300 ≤ b) (hB : exp (60000*(b:ℝ)) ≤ B)
    (hy : Y = ⌊(B:ℝ)*exp (-10000*(b:ℝ))⌋₊) :
    exp (49000*(b:ℝ)) ≤ Y := by
  have ht : (300:ℝ) ≤ b := by exact_mod_cast hb
  have hh := mul_le_mul_of_nonneg_right hB (exp_pos (-10000*(b:ℝ))).le
  rw [← exp_add,show 60000*(b:ℝ)+ -10000*b=50000*b by ring] at hh
  have hl := floor_half ((one_le_exp (by positivity : 0 ≤ 50000*(b:ℝ))).trans hh)
  have hu := mul_le_mul_of_nonneg_right
    (show (2:ℝ) ≤ exp b by linarith [add_one_le_exp (b:ℝ)]) (exp_pos (49000*(b:ℝ))).le
  rw [← exp_add] at hu
  have he : (b:ℝ)+49000*b ≤ 50000*b := by linarith
  rw [hy]
  linarith only [hh,hl,hu,exp_le_exp.mpr he]

theorem rare_rate {b T Y : ℕ} (hb : 300 ≤ b) (ht : exp (60000*(b:ℝ)) ≤ T)
    (hy : exp (49000*(b:ℝ)) ≤ Y) :
    (↑(12*(depthV b^2)^3*Y/T+1:ℕ):ℝ) ≤ Y*exp (-48000*(b:ℝ)) := by
  let C := 12*(depthV b^2)^3
  have h : (300:ℝ) ≤ b := by exact_mod_cast hb
  have hc : 2*(C:ℝ) ≤ T*exp (-48000*(b:ℝ)) := by
    apply le_trans _ (mul_le_mul_of_nonneg_right ht (exp_pos _).le)
    unfold C;push_cast
    apply le_trans (b:=24*(exp (200*(b:ℝ))^2)^3)
    · rw [← mul_assoc,show (2:ℝ)*12=24 by norm_num]
      have hd := (depth_bounds hb).2
      gcongr
    apply le_trans (mul_le_mul_of_nonneg_right
      (show (24:ℝ) ≤ exp b by linarith [add_one_le_exp (b:ℝ)]) (by positivity))
    rw [← exp_nat_mul,← exp_nat_mul,← exp_add,← exp_add]
    apply exp_le_exp.mpr;push_cast;linarith
  have h₁ : 2 ≤ Y*exp (-48000*(b:ℝ)) := by
    apply le_trans _ (mul_le_mul_of_nonneg_right hy (exp_pos _).le)
    rw [← exp_add]
    linarith [add_one_le_exp (49000*(b:ℝ)+ -48000*b)]
  have ht' := (exp_pos _).trans_le ht
  have h₂ : ↑(C*Y/T:ℕ)*(T:ℝ) ≤ (C:ℝ)*Y := by exact_mod_cast Nat.div_mul_le_self (C*Y) T
  have h₃ : 2*↑(C*Y/T:ℕ) ≤ Y*exp (-48000*(b:ℝ)) := by
    apply le_of_mul_le_mul_right _ ht'
    linarith only [h₂,mul_le_mul_of_nonneg_right hc (Nat.cast_nonneg Y)]
  rw [Nat.cast_add,Nat.cast_one]
  linarith only [h₁,h₃]

theorem pair_rate {b s g : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hb : 300 ≤ b) (k : Key) :
    let t := collar b s
    let f := actualV b g t (modeC false b g t k)
    let B := b^(g+t)
    let Y := cubeWindow b (g+t)
    ∀ i ∈ pairsV f, (((range Y).filter (fun v => keepV B (depthV b^2) (pairV f B v i))).card:ℝ)
      ≤ Y*exp (-48000*(b:ℝ)) := by
  intro t f B Y i hi
  have hr : 0 < depthV b^2 := by unfold depthV;positivity
  apply (Nat.cast_le.mpr (low_shift_count he hr k Y i hi)).trans
  have ht : exp (60000*(b:ℝ)) ≤ ↑(b^t:ℕ) := by rw [Nat.cast_pow];exact collar_power he hs
  have hB := ht.trans (Nat.cast_le.mpr (Nat.pow_le_pow_right (by omega : 0 < b) (Nat.le_add_left t g)))
  exact rare_rate hb ht (window_floorV hb hB (by unfold Y cubeWindow;rw [Nat.cast_pow]))
end Cost
end
end AuxNiceness.C3

/- RetainV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem dual_keep {B R u : ℕ} {q : ToneW} (h : keepV B R q) :
    keepV B R (dualV u q) := by
  obtain ⟨hk,hl,ha⟩ := h
  unfold tightV at hk
  simpa [keepV,tightV,dualV,hl] using And.intro hk ha

def keepSetV (f : SeriesW ι) (B v R : ℕ) := (modesV f B v).filter (keepV B R)

theorem keep_sum (f : SeriesW ι) (P B v R u : ℕ) :
    ∑ q ∈ keepSetV f B v R, EGroup f P B v (dualV u q) ≤
    ∑ q ∈ keepSetV f B v R, EGroup f P B v q := by
  let S := keepSetV f B v R
  rw [← sum_image (f:=EGroup f P B v) (dual_inj u).injOn]
  apply le_trans (b:=∑ q ∈ S.image (dualV u) ∪ S, EGroup f P B v q)
  · exact sum_le_sum_of_subset_of_nonneg subset_union_left
      (fun _ _ _ => sum_nonneg fun _ _ => sq_nonneg _)
  apply le_of_eq; symm
  apply sum_subset subset_union_right
  intro q h hn
  obtain ⟨p,hp,rfl⟩ := mem_image.mp ((mem_union.mp h).resolve_right hn)
  have he : dualV u p ∉ modesV f B v := fun hz =>
    hn (mem_filter.mpr ⟨hz,dual_keep (mem_filter.mp hp).2⟩)
  simp [EGroup,group_out f P B v _ he]

theorem part_norm (f : SeriesW ι) {B : ℕ} (hb : 0 < B) (P u v n : ℕ) (q : ToneW) :
    2*‖partV f P B u v n q‖ ≤
      ‖groupV f P B v n (dualV u q)‖^2+‖groupV f P B v (n+P*u) q‖^2 := by
  rw [partV,mulV,norm_mul,norm_mul,norm_mul,phase_norm,one_mul]
  have h : ‖vertV P B u q‖ ≤ 1 := le_of_sq_le_sq (by simpa using vert_cap hb P u q) (by norm_num)
  apply le_trans (b:=2* (‖groupV f P B v n (dualV u q)‖*‖groupV f P B v (n+P*u) q‖))
  · exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
      (mul_le_of_le_one_right (norm_nonneg _) h) (norm_nonneg _)) (by norm_num)
  linarith only [sq_nonneg (‖groupV f P B v n (dualV u q)‖-‖groupV f P B v (n+P*u) q‖)]

theorem retained_column (f : SeriesW ι) {B u : ℕ} (hu : u < B) (P v R : ℕ) :
    ‖∑ n ∈ range (P*(B-u)), ∑ q ∈ keepSetV f B v R, partV f P B u v n q‖ ≤
      ∑ q ∈ keepSetV f B v R, EGroup f P B v q := by
  rw [sum_comm]
  apply (norm_sum_le _ _).trans
  apply le_of_mul_le_mul_left _ (by norm_num : (0:ℝ)<2)
  rw [mul_sum,two_mul]
  apply le_trans _ (add_le_add (keep_sum f P B v R u) le_rfl)
  rw [← sum_add_distrib]
  apply sum_le_sum;intro q _
  apply (mul_le_mul_of_nonneg_left (norm_sum_le _ _) (by norm_num : (0:ℝ) ≤ 2)).trans
  rw [mul_sum]
  apply (sum_le_sum fun n _ => part_norm f (by omega : 0 < B) P u v n q).trans
  rw [sum_add_distrib]
  exact add_le_add (sum_le_sum_of_subset_of_nonneg (range_mono (Nat.mul_le_mul_left P (Nat.sub_le _ _)))
    (fun _ _ _ => sq_nonneg _)) (group_shift f P B v u hu q)

def retainedEnergy (f : SeriesW ι) (P B Y J R : ℕ) :=
  ∑ v ∈ (range Y).filter (J ≤ ·), ∑ q ∈ keepSetV f B v R, EGroup f P B v q

theorem saved_energy (f : SeriesW ι) (P B Y J R : ℕ) :
    savedV f P B Y J R ≤ B*retainedEnergy f P B Y J R := by
  rw [retainedEnergy,mul_sum]
  apply sum_le_sum;intro v _
  apply (sum_le_sum fun u hu => retained_column f (mem_range.mp hu) P v R).trans
  rw [sum_const,card_range,nsmul_eq_mul]
end Cost
end
end AuxNiceness.C3

/- DiagonalV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def pairWeightV (f : SeriesW ι) (i : ι × ι) := ‖f.coeff i.1‖^2*‖f.coeff i.2‖^2

theorem coeff_oneV {b s g : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hb : 300 ≤ b)
    (hd : 2*(g+collar b s) ≤ rootLen b) (k : Key) (hi : Bool) :
    let t := collar b s
    let f := actualV b g t (modeC hi b g t k)
    ∑ i ∈ f.terms, ‖f.coeff i‖^2 ≤ 1 := by
  intro t f
  let B := b^(g+t)
  let P := b^(rootLen b-(g+t))
  let D := meshC P B
  have hp : 0 < b := by omega
  have hh := size_actual (g:=g) he hs hb hd
  have a := hh.width (pow_pos hh.block 2)
  have c := hh.width hh.block
  have ht := coeff_energy (g:=g) (t:=t) hp (by unfold D meshC P B;positivity : 0 < D)
    a.1 c.1 a.2 c.2 (fun j => j/D%B^2) k hi
  unfold f actualV seriesW
  dsimp only
  apply le_trans (sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
    (fun _ _ _ => sq_nonneg _)) _
  simp only [sum_product]
  apply le_trans _ ht
  apply sum_le_sum;intro l _
  exact (sum_comm).le

theorem pairWeight_sum {f : SeriesW ι} (h : ∑ i ∈ f.terms, ‖f.coeff i‖^2 ≤ 1) :
    ∑ i ∈ pairsV f, pairWeightV f i ≤ 1 := by
  rw [pairsV,sum_product]
  simp only [pairWeightV,← mul_sum,← sum_mul,← sq]
  exact pow_le_one₀ (sum_nonneg fun _ _ => sq_nonneg _) h

def diagV (f : SeriesW ι) (B Y R : ℕ) :=
  ∑ v ∈ range Y, ∑ i ∈ (pairsV f).filter (fun i => keepV B R (pairV f B v i)), pairWeightV f i

theorem diag_rate {b s g : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hb : 300 ≤ b)
    (hd : 2*(g+collar b s) ≤ rootLen b) (k : Key) :
    let t := collar b s
    let f := actualV b g t (modeC false b g t k)
    let B := b^(g+t)
    let Y := cubeWindow b (g+t)
    diagV f B Y (depthV b^2) ≤ Y*exp (-48000*(b:ℝ)) := by
  intro t f B Y
  have hh := pairWeight_sum (coeff_oneV he hs hb hd k false)
  simp only [diagV,sum_filter]
  rw [sum_comm]
  apply le_trans (b:=∑ i ∈ pairsV f, Y*exp (-48000*(b:ℝ))*pairWeightV f i)
  · apply sum_le_sum;intro i hi
    rw [← sum_filter,sum_const,nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (pair_rate (g:=g) he hs hb k i hi)
      (by unfold pairWeightV;positivity)
  rw [← mul_sum]
  exact mul_le_of_le_one_right (by positivity) hh
end Cost
end
end AuxNiceness.C3

/- GridV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
local notation "cc" => starRingEnd ℂ
def lineV (M : ℕ) (s : Finset ι) (a : ι → ℤ) (c : ι → ℂ) (x : ℕ) :=
  ∑ i ∈ s, c i*turnZ ((a i:ℝ)*x/M)

theorem line_parse {M : ℕ} (hm : 0 < M) (s : Finset ι) (a : ι → ℤ) (c : ι → ℂ)
    (hi : Set.InjOn (fun i => modW M (a i)) s) :
    ∑ x ∈ range M, ‖lineV M s a c x‖^2 = M*∑ i ∈ s, ‖c i‖^2 := by
  have h (i) : modW M (a i) < M := by
    unfold modW
    have hh := Int.emod_lt_of_pos (a i) (by omega : (0:ℤ) < M)
    omega
  apply Complex.ofReal_injective
  simp only [Complex.ofReal_sum,Complex.ofReal_mul,Complex.ofReal_natCast,
    ← Complex.normSq_eq_norm_sq,← Complex.mul_conj,lineV,mod_turn hm,map_sum,sum_mul_sum]
  rw [sum_comm,mul_sum]
  apply sum_congr rfl;intro i hi'
  rw [sum_comm,sum_eq_single_of_mem i hi']
  · simp only [map_mul,show ∀ x y : ℂ, c i*x*(cc (c i)*y) = c i*cc (c i)*(x*y) by intros;ring,
      ← mul_sum,root_orthogonal hm (h i) (h i),ite_true]
    ring
  intro j hj hj'
  have hn : modW M (a i) ≠ modW M (a j) := fun he => hj' (hi hi' hj he).symm
  simp only [map_mul,show ∀ x y : ℂ, c i*x*(cc (c j)*y) = c i*cc (c j)*(x*y) by intros;ring,
    ← mul_sum,root_orthogonal hm (h i) (h j),ite_eq_right hn]
  simp

theorem line_local {M d : ℕ} (hm : 0 < M) (s : Finset ι) (a : ι → ℤ) (c : ι → ℂ)
    (ha : ∀ i ∈ s, 16*|(a i:ℝ)| *d*s.card ≤ (M:ℝ)) (x : ℕ) {y : ℕ} (hy : y < d) :
    ‖lineV M s a c x‖^2 ≤ 2*‖lineV M s a c (x+y)‖^2 + 2*∑ i ∈ s, ‖c i‖^2 := by
  have he (i) (hi : i ∈ s) :
      (s.card:ℝ)*‖turnZ ((a i:ℝ)*x/M)-turnZ ((a i:ℝ)*↑(x+y:ℕ)/M)‖ ≤ 1 := by
    apply (mul_le_mul_of_nonneg_left (turn_lip _ _) (Nat.cast_nonneg _)).trans
    rw [Nat.cast_add,show (a i:ℝ)*x/M-a i*(x+y)/M = -(a i*y/M) by ring,
      abs_neg,abs_div,abs_of_pos (by positivity : (0:ℝ)<M),abs_mul,
      abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) y)]
    have hu : (y:ℝ) ≤ d := Nat.cast_le.mpr hy.le
    field_simp
    linarith only [ha i hi,mul_le_mul_of_nonneg_left hu (by positivity : 0 ≤ |(a i:ℝ)| *s.card)]
  let t := fun i => turnZ ((a i:ℝ)*x/M)-turnZ ((a i:ℝ)*↑(x+y:ℕ)/M)
  have hh : ∑ i ∈ s, ‖t i‖^2 ≤ 1 := by
    by_cases hz : s=∅
    · simp [hz]
    have hp : (1:ℝ) ≤ s.card := by exact_mod_cast card_pos.mpr (nonempty_iff_ne_empty.mpr hz)
    apply le_of_mul_le_mul_left _ (by linarith : (0:ℝ)<s.card)
    rw [mul_sum]
    apply le_trans (b:=∑ _i ∈ s, (1:ℝ)) _ (by simp)
    apply sum_le_sum;intro i hi
    have hu : (s.card:ℝ)*‖t i‖ ≤ 1 := he i hi
    have ht := (le_mul_of_one_le_left (norm_nonneg _) hp).trans hu
    rw [sq,← mul_assoc]
    exact (mul_le_of_le_one_right (by positivity) ht).trans hu
  have hl : ‖lineV M s a c x-lineV M s a c (x+y)‖^2 ≤ ∑ i ∈ s, ‖c i‖^2 := by
    simp only [lineV,← sum_sub_distrib,← mul_sub]
    apply (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le _ _) 2).trans
    simp only [norm_mul]
    exact (sum_mul_sq_le_sq_mul_sq s (fun i => ‖c i‖) (fun i => ‖t i‖)).trans
      (mul_le_of_le_one_right (sum_nonneg fun _ _ => sq_nonneg _) hh)
  have h := pow_le_pow_left₀ (norm_nonneg _) (norm_le_norm_sub_add (lineV M s a c x)
    (lineV M s a c (x+y))) 2
  linarith only [hl,h,sq_nonneg (‖lineV M s a c x-lineV M s a c (x+y)‖-‖lineV M s a c (x+y)‖)]
end Cost
end
end AuxNiceness.C3

/- SampleV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem sampled_line {N M d : ℕ} (hm : 0 < M) (hd : d*N ≤ M) (s : Finset ι) (a : ι → ℤ) (c : ι → ℂ)
    (ha : ∀ i ∈ s, 16*|(a i:ℝ)| *d*s.card ≤ (M:ℝ))
    (hi : Set.InjOn (fun i => modW M (a i)) s) :
    (d:ℝ)*(∑ n ∈ range N, ‖lineV M s a c (d*n)‖^2) ≤
      4*M*∑ i ∈ s, ‖c i‖^2 := by
  let E := ∑ i ∈ s, ‖c i‖^2
  let F := fun x => ‖lineV M s a c x‖^2
  have ht : ∑ x ∈ range (d*N), F x ≤ (M:ℝ)*E := by
    apply le_trans (sum_le_sum_of_subset_of_nonneg (range_mono hd)
      (fun _ _ _ => sq_nonneg _)) _
    exact (line_parse hm s a c hi).le
  have hx (n) : (d:ℝ)*F (d*n) ≤ 2*(∑ y ∈ range d, F (d*n+y)) + d*(2*E) := by
    have h := sum_le_sum (s:=range d) fun y hy => line_local hm s a c ha (d*n) (mem_range.mp hy)
    rw [sum_const,card_range,nsmul_eq_mul,sum_add_distrib,← mul_sum,sum_const,card_range,nsmul_eq_mul] at h
    exact h
  have h := sum_le_sum (s:=range N) fun n _ => hx n
  rw [← mul_sum,sum_add_distrib,← mul_sum,← real_blocks,sum_const,card_range,nsmul_eq_mul] at h
  have hd' : (d:ℝ)*N ≤ M := by exact_mod_cast hd
  change (d:ℝ)*(∑ n ∈ range N, F (d*n)) ≤ 4*M*E
  linarith only [h,ht,mul_le_mul_of_nonneg_right hd' (show 0 ≤ E from sum_nonneg fun _ _ => sq_nonneg _)]
end Cost
end
end AuxNiceness.C3

/- BlockV -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem block_energy (f : SeriesW ι) {P B v : ℕ} (hp : 0 < P) (hb : 0 < B) (hv : 2*v ≤ B)
    (s : Finset (ι × ι)) (a : ι × ι → ℤ) (k l : ℤ)
    (ht : ∀ i ∈ s, f.tone i.2 = ⟨a i*B,k,l⟩)
    (ha : ∀ i ∈ s, 16*|(a i:ℝ)| *↑(2*v:ℕ)*s.card ≤ ↑(P*B*B:ℕ))
    (hi : Set.InjOn (fun i => modW (P*B*B) (a i)) s) :
    ↑(2*v:ℕ)*(∑ n ∈ range (P*B), ‖∑ i ∈ s, ampV f P B v n i‖^2) ≤
      4*↑(P*B*B:ℕ)*∑ i ∈ s, pairWeightV f i := by
  let c := ampV f P B v 0
  have he (n : ℕ) : ‖∑ i ∈ s, ampV f P B v n i‖ = ‖lineV (P*B*B) s a c (2*v*n)‖ := by
    let x := (n:ℝ)/(P*B)
    let r := 3*(l:ℝ)*v/B*x^2 + (3*(k:ℝ)*v^2+3*(l:ℝ)*v^2/(P*(B:ℝ)*B))*x
    conv => rhs; rw [← one_mul ‖_‖,← turn_norm r,← norm_mul,lineV,mul_sum]
    congr 1
    apply sum_congr rfl;intro i hi'
    unfold c ampV
    rw [ht i hi',show ∀ w z t : ℂ, turnZ r*(w*z*t) = w*(turnZ r*z*t) by intros;ring]
    congr 1
    simp only [phV,AtomW.slow,shiftedW,← turn_add]
    congr 1
    unfold r x
    push_cast
    field_simp
    ring
  have hd : 2*v*(P*B) ≤ P*B*B := by rw [mul_comm (2*v)];exact Nat.mul_le_mul_left _ hv
  simp_rw [he]
  apply (sampled_line (by positivity) hd s a c ha hi).trans
  simp only [c,ampV,norm_mul,phase_norm,mul_one,mul_pow,pairWeightV,le_refl]
end Cost
end
end AuxNiceness.C3









































































