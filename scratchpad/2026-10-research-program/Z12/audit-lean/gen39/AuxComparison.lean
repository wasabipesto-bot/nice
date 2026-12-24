import AuxVertical

/- WeightL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def tagL (f : SeriesW ι) (i : ι) := ((f.tone i).k,(f.tone i).l)
def tagsL (f : SeriesW ι) := f.terms.image (tagL f)
def massL (f : SeriesW ι) (t : ℤ × ℤ) :=
  ∑ i ∈ f.terms.filter (fun i => tagL f i=t), ‖f.coeff i‖^2
def normL (f : SeriesW ι) (i : ι) := ‖f.coeff i‖^2 / massL f (tagL f i)
def costL (f : SeriesW ι) (i : ι × ι) := ‖f.coeff i.1‖^2 * normL f i.2

theorem mass_nnL (f : SeriesW ι) (t) : 0 ≤ massL f t := sum_nonneg fun _ _ => sq_nonneg _
theorem norm_nnL (f : SeriesW ι) (i) : 0 ≤ normL f i :=
  div_nonneg (sq_nonneg _) (mass_nnL _ _)
theorem cost_nnL (f : SeriesW ι) (i) : 0 ≤ costL f i :=
  mul_nonneg (sq_nonneg _) (norm_nnL _ _)

theorem mass_sumL (f : SeriesW ι) :
    ∑ t ∈ tagsL f, massL f t = ∑ i ∈ f.terms, ‖f.coeff i‖^2 :=
  sum_fiberwise_of_maps_to (fun _ hi => mem_image_of_mem (tagL f) hi) _

theorem norm_sumL (f : SeriesW ι) (s : Finset ι) (hs : s ⊆ f.terms) (t)
    (ht : ∀ i ∈ s, tagL f i=t) : ∑ i ∈ s, normL f i ≤ 1 := by
  unfold normL
  rw [sum_congr rfl (g:=fun i => ‖f.coeff i‖^2 / massL f t)
    (fun i hi => by rw [ht i hi])]
  simp only [div_eq_mul_inv]
  rw [← sum_mul,← div_eq_mul_inv]
  by_cases h : massL f t = 0
  · simp [h]
  apply (div_le_one ((mass_nnL _ _).lt_of_ne (Ne.symm h))).mpr
  exact sum_le_sum_of_subset_of_nonneg (fun i hi => mem_filter.mpr ⟨hs hi,ht i hi⟩)
    (fun _ _ _ => sq_nonneg _)

theorem weightedL {α : Type} (s : Finset α) (w : α → ℝ) (hw : ∀ i ∈ s, 0 < w i)
    (hs : ∑ i ∈ s, w i ≤ 1) (z : α → ℂ) :
    ‖∑ i ∈ s, z i‖^2 ≤ ∑ i ∈ s, ‖z i‖^2 / w i := by
  apply (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le _ _) 2).trans
  have h := sum_mul_sq_le_sq_mul_sq s (fun i => √(w i)) (fun i => ‖z i‖ / √(w i))
  have he (i) (hi : i ∈ s) : √(w i) * (‖z i‖ / √(w i)) = ‖z i‖ :=
    mul_div_cancel₀ _ (Real.sqrt_pos.mpr (hw i hi)).ne'
  rw [sum_congr rfl he, sum_congr rfl (fun i hi => Real.sq_sqrt (hw i hi).le)] at h
  apply h.trans
  apply (mul_le_of_le_one_left (sum_nonneg fun _ _ => sq_nonneg _) hs).trans
  exact le_of_eq (sum_congr rfl fun i hi => by rw [div_pow,Real.sq_sqrt (hw i hi).le])
end Cost
end
end AuxNiceness.C3

/- SliceL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def fiberL (f : SeriesW ι) (B v : ℕ) (q : ToneW) :=
  (pairsV f).filter (fun i => pairV f B v i=q)
def blockL (f : SeriesW ι) (B v : ℕ) (q : ToneW) (t : ℤ × ℤ) :=
  (fiberL f B v q).filter (fun i => tagL f i.2=t)
def boundL (f : SeriesW ι) (P B v : ℕ) (C : ℝ) :=
  ∀ q t, ∑ n ∈ range (P*B), ‖∑ i ∈ blockL f B v q t, ampV f P B v n i‖^2 ≤
    C * ∑ i ∈ blockL f B v q t, pairWeightV f i

theorem sliceL {f : SeriesW ι} {P B v : ℕ} {C : ℝ}
    (hw : ∀ t ∈ tagsL f, 0 < massL f t) (hs : ∑ i ∈ f.terms, ‖f.coeff i‖^2 ≤ 1)
    (h : boundL f P B v C) (q) :
    EGroup f P B v q ≤ C * ∑ i ∈ fiberL f B v q, costL f i := by
  have hm : ∀ i ∈ fiberL f B v q, tagL f i.2 ∈ tagsL f := fun i hi =>
    mem_image_of_mem _ (mem_product.mp (mem_filter.mp hi).1).2
  let z := fun n t => ∑ i ∈ blockL f B v q t, ampV f P B v n i
  have hz (n) : groupV f P B v n q = ∑ t ∈ tagsL f, z n t :=
    (sum_fiberwise_of_maps_to hm _).symm
  unfold EGroup
  simp_rw [hz]
  apply (sum_le_sum (s:=range (P*B)) fun n _ =>
    weightedL _ _ hw ((mass_sumL f).le.trans hs) (z n)).trans
  rw [sum_comm,← sum_fiberwise_of_maps_to hm (costL f),mul_sum]
  apply sum_le_sum;intro t ht
  simp only [div_eq_mul_inv,← sum_mul]
  apply (mul_le_mul_of_nonneg_right (h q t) (inv_nonneg.mpr (hw t ht).le)).trans
  rw [mul_assoc,mul_comm (∑ i ∈ blockL f B v q t, pairWeightV f i),mul_sum]
  apply le_of_eq
  congr 1
  apply sum_congr rfl;intro i hi
  unfold costL normL pairWeightV
  rw [(mem_filter.mp hi).2]
  ring
end Cost
end
end AuxNiceness.C3

/- CountL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def allowedL (f : SeriesW ι) (B R : ℕ) (i : ι × ι) :=
  tightV B R (pairV f B 0 i) ∧ (pairV f B 0 i).l=0
def capL (L R : ℕ) := 12*L^2*R^2
theorem rowL {f : SeriesW ι} {B L R : ℕ} (hb : 0 < B) (hr : 0 < R)
    (hk : ∀ i ∈ f.terms, |(f.tone i).k| ≤ (B:ℤ)*L^2)
    (i : ι) (hi : i ∈ f.terms) :
    ∑ j ∈ f.terms.filter (fun j => allowedL f B R (i,j)), normL f j ≤
      ↑(2*capL L R+1:ℕ) := by
  let s := f.terms.filter (fun j => allowedL f B R (i,j))
  let u := fun j => 6*((f.tone i).k+(f.tone j).k)*(R:ℤ)^2
  let a := fun j => u j / B
  let K := capL L R
  have he (j) (hj : j ∈ s) : (B:ℤ)*a j = u j :=
    Int.mul_ediv_cancel_of_dvd (mem_filter.mp hj).2.1
  have hm : ∀ j ∈ s, a j ∈ Icc (-(K:ℤ)) K := by
    intro j hj
    rw [mem_Icc,← abs_le]
    apply le_of_mul_le_mul_left _ (by omega : (0:ℤ) < B)
    rw [← abs_of_pos (by omega : (0:ℤ) < B),← abs_mul,he j hj,abs_of_pos (by omega : (0:ℤ) < B)]
    unfold u K capL
    rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg (R:ℤ))]
    push_cast
    have hh := (abs_add_le _ _).trans (add_le_add (hk i hi) (hk j (mem_filter.mp hj).1))
    norm_num
    linarith only [mul_le_mul_of_nonneg_right hh (sq_nonneg (R:ℤ))]
  rw [← sum_fiberwise_of_maps_to hm]
  apply le_trans (b:=∑ _j ∈ Icc (-(K:ℤ)) K, (1:ℝ))
  · apply sum_le_sum;intro t _
    let S := s.filter (fun j => a j=t)
    by_cases hz : S.Nonempty
    · obtain ⟨j,hj⟩ := hz
      apply norm_sumL f S (fun _ h => (mem_filter.mp (mem_filter.mp h).1).1) (tagL f j)
      intro k hk'
      obtain ⟨h₁,h₂⟩ := mem_filter.mp hj
      obtain ⟨h₃,h₄⟩ := mem_filter.mp hk'
      have hu : u k = u j := by rw [← he k h₃,← he j h₁,h₂,h₄]
      have hl (m) (h : m ∈ s) : (f.tone i).l + (f.tone m).l = 0 := (mem_filter.mp h).2.2
      unfold u at hu
      have hh := mul_right_cancel₀ (by positivity : (R:ℤ)^2 ≠ 0) hu
      exact Prod.ext (by simp only [tagL];omega) (by simp only [tagL];have := hl k h₃;have := hl j h₁;omega)
    · change ∑ j ∈ S, normL f j ≤ 1
      simp [not_nonempty_iff_eq_empty.mp hz]
  have hc : (Icc (-(K:ℤ)) K).card = 2*K+1 := by rw [Int.card_Icc];omega
  simp [hc,K]
end Cost
end
end AuxNiceness.C3

/- ChargeL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem chargeL {f : SeriesW ι} {B L R : ℕ} (hb : 0 < B) (hr : 0 < R)
    (hk : ∀ i ∈ f.terms, |(f.tone i).k| ≤ (B:ℤ)*L^2)
    (hs : ∑ i ∈ f.terms, ‖f.coeff i‖^2 ≤ 1) :
    ∑ i ∈ (pairsV f).filter (allowedL f B R), costL f i ≤ ↑(2*capL L R+1:ℕ) := by
  rw [sum_filter,pairsV,sum_product]
  apply le_trans (b:=∑ i ∈ f.terms, ‖f.coeff i‖^2 * ↑(2*capL L R+1:ℕ))
  · apply sum_le_sum;intro i hi
    rw [← sum_filter]
    simp only [costL,← mul_sum]
    exact mul_le_mul_of_nonneg_left (rowL hb hr hk i hi) (sq_nonneg _)
  rw [← sum_mul]
  exact mul_le_of_le_one_left (by positivity) hs

def survivorsL (f : SeriesW ι) (B v R : ℕ) :=
  (pairsV f).filter (fun i => keepV B R (pairV f B v i))

theorem collectL {f : SeriesW ι} {P B v R : ℕ} {C : ℝ}
    (hw : ∀ t ∈ tagsL f, 0 < massL f t) (hs : ∑ i ∈ f.terms, ‖f.coeff i‖^2 ≤ 1)
    (h : boundL f P B v C) :
    ∑ q ∈ keepSetV f B v R, EGroup f P B v q ≤ C * ∑ i ∈ survivorsL f B v R, costL f i := by
  have hm : ∀ i ∈ survivorsL f B v R, pairV f B v i ∈ keepSetV f B v R := by
    intro i hi
    obtain ⟨a,b⟩ := mem_filter.mp hi
    exact mem_filter.mpr ⟨mem_image_of_mem _ a,b⟩
  rw [← sum_fiberwise_of_maps_to hm (costL f),mul_sum]
  apply sum_le_sum;intro q hq
  apply (sliceL hw hs h q).trans
  have he : fiberL f B v q = (survivorsL f B v R).filter (fun i => pairV f B v i=q) := by
    ext i
    simp only [fiberL,survivorsL,mem_filter]
    exact ⟨fun h => ⟨⟨h.1,h.2.symm ▸ (mem_filter.mp hq).2⟩,h.2⟩,fun h => ⟨h.1.1,h.2⟩⟩
  rw [he]

theorem shiftsL {f : SeriesW ι} {B Y R : ℕ} {H : ℝ}
    (h : ∀ i ∈ pairsV f, (((range Y).filter (fun v => keepV B R (pairV f B v i))).card:ℝ) ≤ H) :
    ∑ v ∈ range Y, ∑ i ∈ survivorsL f B v R, costL f i ≤
      H * ∑ i ∈ (pairsV f).filter (allowedL f B R), costL f i := by
  have he (v) : survivorsL f B v R = ((pairsV f).filter (allowedL f B R)).filter
      (fun i => keepV B R (pairV f B v i)) := by
    ext i
    simp only [survivorsL,mem_filter]
    exact ⟨fun h => ⟨⟨h.1,h.2.1,h.2.2.1⟩,h.2⟩,fun h => ⟨h.1.1,h.2⟩⟩
  simp_rw [he]
  conv => lhs; arg 2; ext; rw [sum_filter]
  rw [sum_comm,mul_sum]
  apply sum_le_sum;intro i hi
  rw [← sum_filter,sum_const,nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right (h i (mem_filter.mp hi).1) (cost_nnL _ _)
end Cost
end
end AuxNiceness.C3

/- TotalL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem totalL {f : SeriesW ι} {P B L R Y J : ℕ} {C H : ℝ}
    (hb : 0 < B) (hr : 0 < R) (hc : 0 ≤ C) (hh : 0 ≤ H)
    (hk : ∀ i ∈ f.terms, |(f.tone i).k| ≤ (B:ℤ)*L^2)
    (hw : ∀ t ∈ tagsL f, 0 < massL f t) (hs : ∑ i ∈ f.terms, ‖f.coeff i‖^2 ≤ 1)
    (h : ∀ v, J ≤ v → v < Y → boundL f P B v C)
    (ha : ∀ i ∈ pairsV f, (((range Y).filter (fun v => keepV B R (pairV f B v i))).card:ℝ) ≤ H) :
    savedV f P B Y J R ≤ B * (C * (H * ↑(2*capL L R+1:ℕ))) := by
  apply (saved_energy _ _ _ _ _ _).trans
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  unfold retainedEnergy
  apply (sum_le_sum (fun v hv => collectL (R:=R) hw hs
    (h v (mem_filter.mp hv).2 (mem_range.mp (mem_filter.mp hv).1)))).trans
  rw [← mul_sum]
  apply mul_le_mul_of_nonneg_left _ hc
  apply le_trans _ ((shiftsL ha).trans (mul_le_mul_of_nonneg_left (chargeL hb hr hk hs) hh))
  exact sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
    (fun _ _ _ => sum_nonneg fun _ _ => cost_nnL _ _)

theorem mass_posL {f : SeriesW ι} (hf : ∀ i ∈ f.terms, f.coeff i ≠ 0) :
    ∀ t ∈ tagsL f, 0 < massL f t := by
  intro t ht
  obtain ⟨i,hi,rfl⟩ := mem_image.mp ht
  exact lt_of_lt_of_le (pow_pos (norm_pos_iff.mpr (hf i hi)) 2)
    (single_le_sum (f:=fun i => ‖f.coeff i‖^2) (fun _ _ => sq_nonneg _) (mem_filter.mpr ⟨hi,rfl⟩))

theorem signed_injL {M H i j : ℕ} (hi : i < M) (hj : j < M)
    (h : signedW M H i = signedW M H j) : i=j := by
  unfold signedW at h
  split_ifs at h <;> omega

theorem tone_injL {P b g t U V : ℕ} (hb : 0 < b) (F : ℕ → ℕ → ℕ → ℝ) :
    let f := seriesW P b g t U V F
    Set.InjOn f.tone f.terms := by
  intro f i hi j hj he
  have h := (mem_filter.mp hi).1
  have h' := (mem_filter.mp hj).1
  simp only [mem_product,mem_range] at h h'
  simp only [f,seriesW,indexTone,ToneW.mk.injEq] at he
  exact Prod.ext (signed_injL h.1 h'.1 he.2.2) (Prod.ext (signed_injL h.2.1 h'.2.1 he.2.1)
    (signed_injL h.2.2 h'.2.2 (mul_right_cancel₀ (by positivity) he.1)))
end Cost
end
end AuxNiceness.C3

/- ModL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem mod_injL {M : ℕ} {a b : ℤ} (h : |(a:ℝ)| + |(b:ℝ)| < M)
    (he : modW M a = modW M b) : a=b := by
  have hm : 0 < M := by exact_mod_cast (show (0:ℝ) < M by linarith [abs_nonneg (a:ℝ),abs_nonneg (b:ℝ)])
  have hh : |a| + |b| < (M:ℤ) := by exact_mod_cast h
  have ha := Int.emod_nonneg a (by omega : (M:ℤ) ≠ 0)
  have hb := Int.emod_nonneg b (by omega : (M:ℤ) ≠ 0)
  unfold modW at he
  have hd : (M:ℤ) ∣ b-a := Int.modEq_iff_dvd.mp (show Int.ModEq (M:ℤ) a b by unfold Int.ModEq;omega)
  have hz := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd (by
    have := (abs_sub _ _).trans_lt (show |b|+|a| < (M:ℤ) by omega)
    simp only [abs_eq_max_neg] at this;omega)
  omega

theorem pair_injL {f : SeriesW ι} {P B v : ℕ} {q : ToneW} {t : ℤ × ℤ}
    (hf : Set.InjOn f.tone f.terms) (a : ι → ℤ)
    (he : ∀ i, (f.tone i).a = a i*B) (ha : ∀ i ∈ f.terms, 2*|(a i:ℝ)| < ↑(P*B*B:ℕ)) :
    Set.InjOn (fun i : ι × ι => modW (P*B*B) (a i.2)) (blockL f B v q t) := by
  intro i hi j hj hij
  obtain ⟨hi,hti⟩ := mem_filter.mp hi
  obtain ⟨hj,htj⟩ := mem_filter.mp hj
  obtain ⟨hi,hei⟩ := mem_filter.mp hi
  obtain ⟨hj,hej⟩ := mem_filter.mp hj
  obtain ⟨hi₁,hi₂⟩ := mem_product.mp hi
  obtain ⟨hj₁,hj₂⟩ := mem_product.mp hj
  have h := mod_injL (a:=a i.2) (b:=a j.2) (M:=P*B*B) (by linarith [ha _ hi₂,ha _ hj₂]) hij
  have ht := hti.trans htj.symm
  have hs : f.tone i.2 = f.tone j.2 := by
    have e := congrArg Prod.fst ht
    have e' := congrArg Prod.snd ht
    simp only [tagL] at e e'
    have u := (he i.2).trans ((congrArg (fun z : ℤ => z*B) h).trans (he j.2).symm)
    exact (show ∀ x y : ToneW, x.a=y.a → x.k=y.k → x.l=y.l → x=y by
      rintro ⟨_,_,_⟩ ⟨_,_,_⟩; simp;tauto) _ _ u e e'
  apply Prod.ext _ (hf hi₂ hj₂ hs)
  apply hf hi₁ hj₁
  have hy := hei.trans hej.symm
  simp only [pairV,hs,addV,ToneW.mk.injEq,add_left_inj] at hy
  exact (show ∀ x y : ToneW, x.a=y.a ∧ x.k=y.k ∧ x.l=y.l → x=y by
    rintro ⟨_,_,_⟩ ⟨_,_,_⟩;simp) _ _ hy
end Cost
end
end AuxNiceness.C3

/- GridL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem grid_sizeL {P B v : ℕ} (hb : 24 ≤ B) (hn : B^37 ≤ P*B) (hv : 2*v ≤ B)
    {f : SeriesW ι} (hf : SmallW f B) (a : ι → ℤ) (he : ∀ i, (f.tone i).a=a i*B) :
    (∀ i ∈ f.terms, 2*|(a i:ℝ)| < ↑(P*B*B:ℕ)) ∧
    ∀ q t, ∀ i ∈ blockL f B v q t,
      16*|(a i.2:ℝ)| *↑(2*v:ℕ)*(blockL f B v q t).card ≤ ↑(P*B*B:ℕ) := by
  have hb' : (24:ℝ) ≤ B := by exact_mod_cast hb
  have hw (i) (hi : i ∈ f.terms) : |(a i:ℝ)| ≤ (B:ℝ)^5 := by
    have h := (hf.tone i hi).1
    rw [he,Int.cast_mul,Int.cast_natCast,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) B)] at h
    exact (le_mul_of_one_le_right (abs_nonneg _) (by linarith : (1:ℝ) ≤ B)).trans h
  have hn' : (B:ℝ)^37 ≤ ↑(P*B*B:ℕ) := by
    exact_mod_cast hn.trans (Nat.le_mul_of_pos_right _ (by omega : 0 < B))
  constructor
  · intro i hi
    apply lt_of_lt_of_le _ hn'
    calc
      _ ≤ 2*(B:ℝ)^5 := by gcongr;exact hw i hi
      _ < (B:ℝ)*(B:ℝ)^5 := by gcongr; linarith
      _ = (B:ℝ)^6 := by ring
      _ ≤ _ := pow_le_pow_right₀ (by linarith) (by decide)
  intro q t i hi
  have h := (mem_product.mp (mem_filter.mp (mem_filter.mp hi).1).1).2
  have hc : (blockL f B v q t).card ≤ B^30 := by
    apply (card_filter_le _ _).trans
    apply (card_filter_le _ _).trans
    rw [pairsV,card_product,show B^30=B^15*B^15 by ring]
    exact Nat.mul_le_mul hf.count hf.count
  apply le_trans _ hn'
  calc
    _ ≤ (B:ℝ)*(B:ℝ)^5*B*(B:ℝ)^30 := by
      have h₁ := hw _ h
      have h₂ : (16:ℝ) ≤ B := by linarith
      have h₃ : (↑(2*v:ℕ):ℝ) ≤ B := by exact_mod_cast hv
      have h₄ : ((blockL f B v q t).card:ℝ) ≤ (B:ℝ)^30 := by exact_mod_cast hc
      exact mul_le_mul (mul_le_mul (mul_le_mul h₂ h₁ (abs_nonneg _) (by positivity))
        h₃ (by positivity) (by positivity)) h₄ (by positivity) (by positivity)
    _ = _ := by ring
end Cost
end
end AuxNiceness.C3

/- BoundL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem build_boundL {P B v : ℕ} {E : ℝ} (hp : 0 < P) (hb : 24 ≤ B) (hn : B^37 ≤ P*B)
    (hv : 2*v ≤ B) (he : (B:ℝ) ≤ ↑(2*v:ℕ)*E)
    {f : SeriesW ι} (hf : SmallW f B) (hi : Set.InjOn f.tone f.terms)
    (a : ι → ℤ) (ha : ∀ i, (f.tone i).a=a i*B) :
    boundL f P B v (4*↑(P*B:ℕ)*E) := by
  obtain ⟨h₁,h₂⟩ := grid_sizeL hb hn hv hf a ha
  have hv' : 0 < (↑(2*v:ℕ):ℝ) := by
    have h : 2*v ≠ 0 := by
      intro hh
      rw [hh,Nat.cast_zero,zero_mul] at he
      exact (not_le_of_gt (by positivity : (0:ℝ) < B)) he
    exact_mod_cast Nat.pos_of_ne_zero h
  intro q t
  have ht (i) (h : i ∈ blockL f B v q t) : f.tone i.2 = ⟨a i.2*B,t.1,t.2⟩ := by
    rw [← (mem_filter.mp h).2,← ha]
    rfl
  apply le_of_mul_le_mul_left _ hv'
  apply (block_energy f hp (by omega : 0 < B) hv _ (fun i => a i.2) t.1 t.2 ht
    (h₂ q t) (pair_injL hi a ha h₁)).trans
  rw [← mul_assoc,Nat.cast_mul (P*B)]
  apply mul_le_mul_of_nonneg_right _ (sum_nonneg fun _ _ => by unfold pairWeightV;positivity)
  linarith only [mul_le_mul_of_nonneg_left he (Nat.cast_nonneg (α:=ℝ) (P*B))]

theorem longL {B b v : ℕ} (hb : 300 ≤ b) (hB : exp (60000*(b:ℝ)) ≤ B)
    (hj : ⌊(B:ℝ)*exp (-10080*(b:ℝ))⌋₊ ≤ v) (hy : v < ⌊(B:ℝ)*exp (-10000*(b:ℝ))⌋₊) :
    2*v ≤ B ∧ (B:ℝ) ≤ ↑(2*v:ℕ)*exp (10080*(b:ℝ)) := by
  have h : (300:ℝ) ≤ b := by exact_mod_cast hb
  constructor
  · have ht := (Nat.cast_le (α:=ℝ) |>.mpr hy.le).trans (Nat.floor_le (by positivity))
    have hu : 2*exp (-10000*(b:ℝ)) ≤ 1 := by
      rw [neg_mul,exp_neg,← div_eq_mul_inv,div_le_one (exp_pos _)]
      linarith [add_one_le_exp (10000*(b:ℝ))]
    have hh := mul_le_mul_of_nonneg_left hu (Nat.cast_nonneg B)
    exact_mod_cast (show 2*(v:ℝ) ≤ B by linarith only [ht,hh])
  have he : 1 ≤ (B:ℝ)*exp (-10080*(b:ℝ)) := by
    apply le_trans _ (mul_le_mul_of_nonneg_right hB (exp_pos _).le)
    rw [← exp_add,one_le_exp_iff];linarith
  have hh := (floor_half he).trans (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hj) (by norm_num))
  rw [neg_mul,exp_neg,← div_eq_mul_inv,div_le_iff₀ (exp_pos _)] at hh
  push_cast;exact hh
end Cost
end
end AuxNiceness.C3

/- SupportL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem k_capL {P b g t L : ℕ} (F : ℕ → ℕ → ℕ → ℝ)
    (hl : 0 < L) (hp : L^16 ≤ P) (hb : 0 < b) :
    let B := b^(g+t)
    let f := seriesW P b g t (B^2*L^2) (B*L^2) F
    32 ≤ L → ∀ i ∈ f.terms, |(f.tone i).k| ≤ (B:ℤ)*L^2 := by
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
  have he (i) (hi : i ∈ f.terms) : |((f.tone i).k:ℝ)| ≤ ↑(B*L^2:ℕ) := by
    obtain ⟨h,h'⟩ := mem_filter.mp hi
    simp only [mem_product,mem_range] at h
    exact signed_cap hc (coeff_support (by omega : B^2*L^2 < D*B^2)
      (by omega : B*L^2 < D*B) _ _ h.2.2 h.2.1 h.1 h').2.1
  intro i hi
  have hh := he i hi
  rw [Nat.cast_mul,Nat.cast_pow] at hh
  exact_mod_cast hh
end Cost
end
end AuxNiceness.C3

/- RateL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem cap_rateL {b : ℕ} (hb : 300 ≤ b) :
    ↑(2*capL (orderW b) (depthV b^2)+1:ℕ) ≤ exp (1001*(b:ℝ)) := by
  have h : (300:ℝ) ≤ b := by exact_mod_cast hb
  have hd := (depth_bounds hb).2
  have ho : (orderW b:ℝ) ≤ exp (100*(b:ℝ)) := Nat.floor_le (exp_pos _).le
  have hu : (orderW b:ℝ)^2*((depthV b:ℝ)^2)^2 ≤ exp (1000*(b:ℝ)) := by
    apply le_trans (b:=exp (100*(b:ℝ))^2*(exp (200*(b:ℝ))^2)^2)
    · gcongr
    rw [← exp_nat_mul,← exp_nat_mul,← exp_nat_mul,← exp_add]
    exact exp_le_exp.mpr (by push_cast;linarith)
  have he : 25*exp (1000*(b:ℝ)) ≤ exp (1001*(b:ℝ)) := by
    rw [show 1001*(b:ℝ)=b+1000*b by ring,exp_add]
    exact mul_le_mul_of_nonneg_right (by linarith [add_one_le_exp (b:ℝ)]) (exp_pos _).le
  unfold capL
  push_cast
  linarith only [hu,he,one_le_exp (by positivity : 0 ≤ 1000*(b:ℝ))]

theorem budgetL {b : ℕ} (hb : 300 ≤ b) (P B Y : ℕ) :
    (B:ℝ)*(4*↑(P*B:ℕ)*exp (10080*(b:ℝ))*
      (Y*exp (-48000*(b:ℝ))*↑(2*capL (orderW b) (depthV b^2)+1:ℕ))) ≤
      (P:ℝ)*B^2*Y*exp (-36000*(b:ℝ))/8 := by
  have h : (300:ℝ) ≤ b := by exact_mod_cast hb
  have hh : 32*(exp (10080*(b:ℝ))*exp (-48000*(b:ℝ))*exp (1001*(b:ℝ))) ≤
      exp (-36000*(b:ℝ)) := by
    apply le_trans (mul_le_mul_of_nonneg_right
      (show 32 ≤ exp (b:ℝ) by linarith [add_one_le_exp (b:ℝ)]) (by positivity)) _
    rw [← exp_add,← exp_add,← exp_add]
    exact exp_le_exp.mpr (by linarith)
  apply le_trans (b:=(B:ℝ)*(4*↑(P*B:ℕ)*exp (10080*(b:ℝ))*
      (Y*exp (-48000*(b:ℝ))*exp (1001*(b:ℝ)))))
  · gcongr;exact cap_rateL hb
  rw [Nat.cast_mul]
  linarith only [mul_le_mul_of_nonneg_left hh (by positivity : 0 ≤ (P:ℝ)*B^2*Y)]
end Cost
end
end AuxNiceness.C3

/- ActualL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
set_option exponentiation.threshold 1500 in
set_option maxHeartbeats 1600000 in
theorem low_savedL {s b G : ℕ} (he : b=2^s) (hs : 6320*(G+100000) ≤ s) (k : Key) :
    let g := gapFor b s G
    let t := collar b s
    let d := g+t
    let B := b^d
    let P := b^(rootLen b-d)
    let Y := cubeWindow b d
    let J := firstLong b d
    let F := modeC false b g t k
    let f := actualV b g t F
    savedV f P B Y J (depthV b^2) ≤ (P:ℝ)*B^2*Y*exp (-36000*(b:ℝ))/8 := by
  intro g t d B P Y J F f
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 300 ≤ b := by omega
  have hb' : 0 < b := by omega
  have hp : 0 < P := pow_pos hb' _
  have hd : 2*d ≤ rootLen b := wide_room (G:=G) he ((Nat.mul_le_mul_right _ (by decide : 10 ≤ 6320)).trans hs)
  obtain ⟨hB,hn⟩ := scale_actual (m:=72) (r:=4) (G:=G) he hs
  have h := size_actual (g:=g) he (by omega) hb hd
  have hS : SmallW f B := small_actual (g:=g) he (by omega) hb hd F (mode_bound hb' false g t k)
  have ht : exp (60000*(b:ℝ)) ≤ B := by
    unfold B d t
    rw [Nat.cast_pow]
    exact (collar_power he (by omega)).trans (pow_le_pow_right₀ (by exact_mod_cast hb') (Nat.le_add_left _ _))
  have hn' : B^37 ≤ P*B := by
    rw [← pow_mul] at hn
    exact (Nat.pow_le_pow_right h.block (by decide : 37 ≤ (72+4+3)*16)).trans hn
  have hh (v) (hj : J ≤ v) (hy : v < Y) :
      boundL f P B v (4*↑(P*B:ℕ)*exp (10080*(b:ℝ))) := by
    obtain ⟨hv,hu⟩ := longL hb ht (v:=v) (by unfold B;rw [Nat.cast_pow];exact hj)
      (by unfold B;rw [Nat.cast_pow];exact hy)
    exact build_boundL hp hB hn' hv hu hS (tone_injL (P:=P) (g:=g) (t:=t)
      (U:=B^2*orderW b^2) (V:=B*orderW b^2) hb' F)
      (fun i => signedW (meshC P B*B^2) (B^2*orderW b^2) i.2.2) (fun _ => rfl)
  have hw : ∀ t ∈ tagsL f, 0 < massL f t :=
    mass_posL (fun _ hi => (mem_filter.mp hi).2)
  have hk := k_capL (g:=g) (t:=t) F h.aux.2.1 h.room hb' h.large
  apply le_trans _ (budgetL hb P B Y)
  exact totalL h.block (by unfold depthV;positivity) (by positivity) (by positivity)
    hk hw (coeff_oneV (g:=g) he (by omega) hb hd k false) hh
    (pair_rate (g:=g) he (by omega) hb k)
end Cost
end
end AuxNiceness.C3

/- FinalL -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem retained_low {s b G : ℕ} (he : b=2^s) (hs : 6320*(G+100000) ≤ s) :
    retainedV b (gapFor b s G) (collar b s) false := by
  intro k _
  apply (low_savedL he hs k).trans
  gcongr
  linarith [Nat.cast_nonneg (α:=ℝ) b]

theorem cube_of_high {s b G : ℕ} (he : b=2^s) (hs : 6320*(G+100000) ≤ s) (ha : ¬ 4 ∣ s)
    (hi : retainedV b (gapFor b s G) (collar b s) true) :
    cubeComparison b (gapFor b s G) :=
  cube_of_retained he hs ha (retained_low he hs) hi

theorem comparisons_of_high {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      retainedV b g (collar b s) true →
      Comparisons b g v (lam b g v (cutoff b 10)) (remTerm b g v (cutoff b 10)) := by
  obtain ⟨i,h⟩ := comparisons_of_retained hg
  refine ⟨i+6320*(G+100000),?_⟩
  intro s hs ha b he g v hu
  exact h s (by omega) ha b he (retained_low (G:=G) he ((Nat.le_add_left _ i).trans hs)) hu
end Cost
end
end AuxNiceness.C3

/- CodeH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def boxH (K : ℕ) := Icc (-(K:ℤ)) K
theorem box_cardH (K : ℕ) : (boxH K).card = 2*K+1 := by unfold boxH;rw [Int.card_Icc];omega

theorem code_memH {M X Z : ℕ} (hm : 0 < M) {x : ℤ} (hx : |x| ≤ (M:ℤ)*X)
    (hd : (M:ℤ) ∣ x*Z) : x*Z/(M:ℤ) ∈ boxH (X*Z) := by
  rw [boxH,mem_Icc,← abs_le]
  apply le_of_mul_le_mul_left _ (by omega : (0:ℤ) < M)
  rw [← abs_of_pos (by omega : (0:ℤ) < M),← abs_mul,abs_of_pos (by omega : (0:ℤ)<M),Int.mul_ediv_cancel_of_dvd hd,
    abs_mul,abs_of_nonneg (Int.natCast_nonneg Z),Nat.cast_mul,← mul_assoc]
  exact mul_le_mul_of_nonneg_right hx (by positivity)

theorem code_injH {M Z : ℕ} {x y : ℤ} (hz : 0 < Z) (hx : (M:ℤ) ∣ x*Z)
    (hy : (M:ℤ) ∣ y*Z) (he : x*Z/(M:ℤ)=y*Z/(M:ℤ)) : x=y := by
  apply mul_right_cancel₀ (by positivity : (Z:ℤ) ≠ 0)
  exact (Int.mul_ediv_cancel_of_dvd hx).symm.trans
    ((congrArg (fun z => (M:ℤ)*z) he).trans (Int.mul_ediv_cancel_of_dvd hy))

theorem sparseH {M L Z : ℕ} (hm : 0 < M) (hz : 0 < Z)
    (s : Finset ι) (a : ι → ℤ) (ha : ∀ i ∈ s, |a i| ≤ (M:ℤ)*L^2)
    (hd : ∀ i ∈ s, ∀ j ∈ s, (M:ℤ) ∣ (a i-a j)*Z) :
    (s.image a).card ≤ 2*(2*L^2*Z)+1 := by
  by_cases h : s.Nonempty
  · obtain ⟨j,hj⟩ := h
    let u := fun x : ℤ => (x-a j)*Z/(M:ℤ)
    rw [← box_cardH]
    apply card_le_card_of_injOn u
    · intro x hx
      obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
      apply code_memH hm _ (hd i hi j hj)
      rw [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
      apply (abs_sub _ _).trans
      linarith [ha i hi,ha j hj]
    intro x hx y hy e
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
    obtain ⟨k,hk,rfl⟩ := mem_image.mp hy
    exact sub_left_inj.mp (code_injH hz (hd i hi j hj) (hd k hk j hj) e)
  simp [not_nonempty_iff_eq_empty.mp h]
end Cost
end
end AuxNiceness.C3

/- DegreeH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def degreeH (L R : ℕ) := (2*(2*L^2*(6*R^2))+1)*(2*(2*L^2*(4*R^3))+1)
structure SupportH (f : SeriesW ι) (B L : ℕ) : Prop where
  inj : Set.InjOn f.tone f.terms
  k : ∀ i ∈ f.terms, |(f.tone i).k| ≤ (B:ℤ)*L^2
  a : ∀ i ∈ f.terms, |(f.tone i).a| ≤ (B:ℤ)^3*L^2

theorem degree_boundH {f : SeriesW ι} {B L R : ℕ} (hb : 0 < B) (hr : 0 < R)
    (hf : SupportH f B L) (s : Finset ι) (hs : s ⊆ f.terms) (p : ToneW) (v : ℕ)
    (h : ∀ i ∈ s, keepV B R (addV p (hV B v (f.tone i)))) :
    s.card ≤ degreeH L R := by
  let k := fun i => (f.tone i).k
  let a := fun i => (f.tone i).a
  have hk : (s.image k).card ≤ 2*(2*L^2*(6*R^2))+1 := by
    apply sparseH hb (by positivity) s k (fun i hi => hf.k i (hs hi))
    intro i hi j hj
    have hh := dvd_sub (h i hi).1 (h j hj).1
    simp only [addV,hV] at hh
    push_cast
    convert hh using 1
    unfold k;ring
  have hm : ∀ i ∈ s, k i ∈ s.image k := fun _ hi => mem_image_of_mem _ hi
  have hc : s.card = ∑ t ∈ s.image k, (s.filter (fun i => k i=t)).card := by
    simpa using (sum_fiberwise_of_maps_to hm (fun _ => (1:ℕ))).symm
  rw [hc]
  apply le_trans (b:=∑ _t ∈ s.image k, (2*(2*L^2*(4*R^3))+1))
  swap
  · rw [sum_const,smul_eq_mul];exact Nat.mul_le_mul_right _ hk
  apply sum_le_sum;intro t _
  let S := s.filter (fun i => k i=t)
  have hl (i) (hi : i ∈ S) : p.l + (f.tone i).l = 0 := (h i (mem_filter.mp hi).1).2.1
  have he (i) (hi : i ∈ S) : (f.tone i).k=t := (mem_filter.mp hi).2
  have hu : Set.InjOn a S := by
    intro i hi j hj hij
    apply hf.inj (hs (mem_filter.mp hi).1) (hs (mem_filter.mp hj).1)
    exact (show ∀ x y : ToneW, x.a=y.a → x.k=y.k → x.l=y.l → x=y by
      rintro ⟨_,_,_⟩ ⟨_,_,_⟩;simp;tauto) _ _ hij ((he i hi).trans (he j hj).symm)
        (add_left_cancel ((hl i hi).trans (hl j hj).symm))
  rw [← card_image_of_injOn hu]
  apply sparseH (M:=B^3) (by positivity) (by positivity) S a
  · intro i hi
    rw [Nat.cast_pow];exact hf.a i (hs (mem_filter.mp hi).1)
  intro i hi j hj
  have hh := dvd_sub (h i (mem_filter.mp hi).1).2.2 (h j (mem_filter.mp hj).1).2.2
  simp only [addV,hV,he i hi,he j hj] at hh
  push_cast
  convert hh using 1
  unfold a;ring
end Cost
end
end AuxNiceness.C3

/- EdgeH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem edgeH {f : SeriesW ι} {B L R : ℕ} (hb : 0 < B) (hr : 0 < R)
    (hf : SupportH f B L) (v : ℕ) (w : ι → ℝ) :
    ∑ i ∈ survivorsL f B v R, w i.1*w i.2 ≤
      (degreeH L R:ℝ) * ∑ i ∈ f.terms, w i^2 := by
  let s := survivorsL f B v R
  have ha : ∑ i ∈ s, w i.1^2 ≤ (degreeH L R:ℝ) * ∑ i ∈ f.terms, w i^2 := by
    rw [mul_sum]
    unfold s survivorsL
    rw [sum_filter,pairsV,sum_product]
    apply sum_le_sum;intro i _
    rw [← sum_filter];dsimp only;rw [sum_const,nsmul_eq_mul]
    apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
    apply Nat.cast_le.mpr
    exact degree_boundH hb hr hf _ (filter_subset _ _) (f.tone i) v (fun _ h => (mem_filter.mp h).2)
  have hc : ∑ i ∈ s, w i.2^2 ≤ (degreeH L R:ℝ) * ∑ i ∈ f.terms, w i^2 := by
    rw [mul_sum]
    unfold s survivorsL
    rw [sum_filter,pairsV,sum_product,sum_comm]
    apply sum_le_sum;intro j _
    rw [← sum_filter];dsimp only;rw [sum_const,nsmul_eq_mul]
    apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
    apply Nat.cast_le.mpr
    apply degree_boundH hb hr hf _ (filter_subset _ _) (hV B v (f.tone j)) 0
    intro i hi
    have he : addV (hV B v (f.tone j)) (hV B 0 (f.tone i)) = pairV f B v (i,j) := by
      simp [pairV,hV,addV,add_comm]
    rw [he];exact (mem_filter.mp hi).2
  have hh : ∑ i ∈ s, 2*(w i.1*w i.2) ≤ ∑ i ∈ s, (w i.1^2+w i.2^2) :=
    sum_le_sum fun i _ => by linarith [sq_nonneg (w i.1-w i.2)]
  rw [← mul_sum,sum_add_distrib] at hh
  change ∑ i ∈ s, w i.1*w i.2 ≤ _
  linarith only [hh,ha,hc]
end Cost
end
end AuxNiceness.C3

/- SupportH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem support_seriesH {P b g t L : ℕ} (F : ℕ → ℕ → ℕ → ℝ)
    (hl : 0 < L) (hp : L^16 ≤ P) (hb : 0 < b) :
    let B := b^(g+t)
    let f := seriesW P b g t (B^2*L^2) (B*L^2) F
    32 ≤ L → SupportH f B L := by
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
  refine ⟨tone_injL hb F,k_capL F hl hp hb hL,?_⟩
  intro i hi
  obtain ⟨h,h'⟩ := mem_filter.mp hi
  simp only [mem_product,mem_range] at h
  have he := signed_cap ha (coeff_support (by omega : B^2*L^2 < D*B^2)
    (by omega : B*L^2 < D*B) _ _ h.2.2 h.2.1 h.1 h').2.2
  let z := signedW (D*B^2) (B^2*L^2) i.2.2
  have hh : |z| ≤ (B:ℤ)^2*L^2 := by
    push_cast at he
    exact_mod_cast he
  change |z*B| ≤ (B:ℤ)^3*L^2
  rw [abs_mul,abs_of_nonneg (Int.natCast_nonneg B)]
  exact (mul_le_mul_of_nonneg_right hh (by positivity : (0:ℤ) ≤ B)).trans_eq (by ring)
end Cost
end
end AuxNiceness.C3

/- ShortH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def shortH (b : ℕ) (p : ToneW) := |(p.l:ℝ)| ≤ exp (30000*(b:ℝ))
theorem short_memH {b M V i : ℕ} (hi : i < M)
    (h : |(signedW M V i:ℝ)| ≤ exp (30000*(b:ℝ))) : i ∈ lowHeights b M := by
  have hh : (signedW M V i).natAbs ≤ ⌊exp (30000*(b:ℝ))⌋₊ :=
    Nat.le_floor (by simpa using h)
  unfold lowHeights signedBand
  by_cases hz : i=0
  · exact mem_insert.mpr (.inl hz)
  apply mem_insert_of_mem
  unfold signedW at hh
  split at hh
  · exact mem_union_left _ (mem_image.mpr ⟨i-1,mem_range.mpr (by omega),by omega⟩)
  exact mem_union_right _ (mem_image.mpr ⟨M-i-1,mem_range.mpr (by omega),by omega⟩)

theorem short_massH {b s g : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hb : 300 ≤ b)
    (hd : 2*(g+collar b s) ≤ rootLen b) (k : Key) :
    let t := collar b s
    let f := actualV b g t (modeC true b g t k)
    ∑ i ∈ f.terms.filter (fun i => shortH b (f.tone i)), ‖f.coeff i‖^2 ≤
      exp (-10000*(b:ℝ)) := by
  intro t f
  let B := b^(g+t)
  let P := b^(rootLen b-(g+t))
  let D := meshC P B
  let M := D*B
  let S := D*B^2
  have hp : 0 < b := by omega
  have hh := size_actual (g:=g) he hs hb hd
  have a := hh.width (pow_pos hh.block 2)
  have c := hh.width hh.block
  have ht := height_truncation (g:=g) he hs (by unfold D meshC P B;positivity : 0 < D)
    a.1 c.1 a.2 c.2 (fun j => j/D%B^2) k
  have hu : f.terms.filter (fun i => shortH b (f.tone i)) ⊆
      lowHeights b M ×ˢ (range M ×ˢ range S) := by
    intro i hi
    obtain ⟨hi,h⟩ := mem_filter.mp hi
    obtain ⟨hl,hk⟩ := mem_product.mp (mem_filter.mp hi).1
    exact mem_product.mpr ⟨short_memH (V:=B*orderW b^2) (mem_range.mp hl) h,hk⟩
  apply le_trans (sum_le_sum_of_subset_of_nonneg hu (fun _ _ _ => sq_nonneg _)) _
  simp only [sum_product]
  apply le_trans _ ht
  apply sum_le_sum;intro l _
  exact (sum_comm).le
end Cost
end
end AuxNiceness.C3

/- CostH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem degree_rateH {b : ℕ} (hb : 300 ≤ b) :
    (degreeH (orderW b) (depthV b^2):ℝ) ≤ exp (2402*(b:ℝ)) := by
  have h : (300:ℝ) ≤ b := by exact_mod_cast hb
  have hd := (depth_bounds hb).2
  have ho : (orderW b:ℝ) ≤ exp (100*(b:ℝ)) := Nat.floor_le (exp_pos _).le
  have hu : (orderW b:ℝ)^2*((depthV b:ℝ)^2)^3 ≤ exp (1400*(b:ℝ)) := by
    apply le_trans (b:=exp (100*(b:ℝ))^2*(exp (200*(b:ℝ))^2)^3)
    · gcongr
    rw [← exp_nat_mul,← exp_nat_mul,← exp_nat_mul,← exp_add]
    exact exp_le_exp.mpr (by push_cast;linarith)
  have he : 17*exp (1400*(b:ℝ)) ≤ exp (1401*(b:ℝ)) := by
    rw [show 1401*(b:ℝ)=b+1400*b by ring,exp_add]
    exact mul_le_mul_of_nonneg_right (by linarith [add_one_le_exp (b:ℝ)]) (exp_pos _).le
  rw [degreeH,Nat.cast_mul,show 2402*(b:ℝ)=1001*b+1401*b by ring,exp_add]
  apply mul_le_mul _ _ (by positivity) (exp_pos _).le
  · have hc := cap_rateL hb
    unfold capL at hc
    push_cast at hc ⊢
    linarith only [hc]
  push_cast
  linarith only [hu,he,one_le_exp (by positivity : 0 ≤ 1400*(b:ℝ))]

def weightH (f : SeriesW ι) (i : ι × ι) := ‖f.coeff i.1‖ * ‖f.coeff i.2‖

theorem short_edgeH {f : SeriesW ι} {B L R b : ℕ} (hb : 0 < B) (hr : 0 < R)
    (hf : SupportH f B L) (v : ℕ) :
    ∑ i ∈ (survivorsL f B v R).filter (fun i => shortH b (f.tone i.2)), weightH f i ≤
      (degreeH L R:ℝ) * ∑ i ∈ f.terms.filter (fun i => shortH b (f.tone i)), ‖f.coeff i‖^2 := by
  let w := fun i => if shortH b (f.tone i) then ‖f.coeff i‖ else 0
  rw [sum_filter,sum_filter]
  apply le_trans _ ((edgeH hb hr hf v w).trans _)
  · apply sum_le_sum;intro i hi
    have h : (f.tone i.1).l + (f.tone i.2).l = 0 := (mem_filter.mp hi).2.2.1
    have he : (f.tone i.1).l = -(f.tone i.2).l := by omega
    simp only [w,weightH,shortH,he,Int.cast_neg,abs_neg]
    by_cases hz : |((f.tone i.2).l:ℝ)| ≤ exp (30000*(b:ℝ)) <;> simp [hz]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply sum_le_sum;intro i _
  unfold w;split_ifs <;> simp
end Cost
end
end AuxNiceness.C3

/- CorrH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
open Complex
theorem short_corrH (P Y : ℕ) (F : ℕ → ℕ → ℂ)
    (hu : ∀ w y, normSq (F w y) ≤ 1)
    (D : ℕ → ℝ) (hd : ∀ v, 0 ≤ D v)
    (bound : ∀ y v, 0 < v → v ≤ Y → (∑ w ∈ range P, F w (y+v)*(starRingEnd ℂ) (F w y)).re ≤ D v) :
    (∑ w ∈ range P, normSq (∑ y ∈ range Y, F w y)) ≤
      Y*((P:ℝ)+2*∑ i ∈ range Y, D (i+1)) := by
  have aux : ∀ n ≤ Y, (∑ w ∈ range P, normSq (∑ y ∈ range n, F w y)) ≤
      n*((P:ℝ)+2*∑ i ∈ range Y, D (i+1)) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro hn
      have ht : (∑ w ∈ range P, (F w n * (starRingEnd ℂ) (∑ y ∈ range n, F w y)).re) ≤
          ∑ i ∈ range Y, D (i+1) := by
        simp only [map_sum,mul_sum,Complex.re_sum]
        rw [sum_comm]
        apply le_trans _ (sum_le_sum_of_subset_of_nonneg (range_mono (show n ≤ Y by omega))
          (fun i _ _ => hd (i+1)))
        rw [← sum_range_reflect (fun i => D (i+1)) n]
        apply sum_le_sum
        intro y hy
        have := mem_range.mp hy
        rw [← Complex.re_sum]
        simpa only [show y+(n-1-y+1)=n by omega] using bound y (n-1-y+1) (by omega) (by omega)
      simp only [sum_range_succ _ n,add_comm _ (F _ n),normSq_add,
        sum_add_distrib, ← mul_sum,Nat.cast_succ]
      have hh : ∑ w ∈ range P, normSq (F w n) ≤ P := by simpa using sum_le_sum (s:=range P) (fun w _ => hu w n)
      linarith only [hh,ht,ih (by omega)]
  exact aux Y le_rfl

theorem alignH (z : ℂ) : ∃ c : ℂ, ‖c‖ ≤ 1 ∧ c*z=↑‖z‖ := by
  by_cases h : z=0
  · exact ⟨0,by simp,by simp [h]⟩
  refine ⟨↑‖z‖/z,?_,div_mul_cancel₀ _ h⟩
  rw [norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (norm_nonneg _),div_self (norm_ne_zero_iff.mpr h)]

end Cost
end
end AuxNiceness.C3

/- AverageH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
open Complex
def deltaH (N B L v : ℕ) : ℝ := if v ≤ B/L^2 then N else 5*(N:ℝ)/L^2

theorem delta_sumH {N B L : ℕ} (hl : 0 < L) :
    ∑ i ∈ range B, deltaH N B L (i+1) ≤ 6*(N:ℝ)*B/L^2 := by
  let D := B/L^2
  apply le_trans (b:=∑ i ∈ range B, ((if i < D then (N:ℝ) else 0)+5*N/(L:ℝ)^2))
  · apply sum_le_sum;intro i _
    unfold deltaH D
    split_ifs <;> first | omega | linarith [show 0 ≤ 5*(N:ℝ)/L^2 by positivity]
  rw [sum_add_distrib,← sum_filter,sum_const,sum_const,card_range,nsmul_eq_mul,nsmul_eq_mul]
  have hc : ((range B).filter (fun i => i<D)).card ≤ D := by
    apply le_trans _ (card_range D).le
    exact card_le_card fun i hi => mem_range.mpr (mem_filter.mp hi).2
  have he : (((range B).filter (fun i => i<D)).card:ℝ)*L^2 ≤ B := by
    exact_mod_cast (Nat.mul_le_mul_right (L^2) hc).trans (Nat.div_mul_le_self B (L^2))
  field_simp
  linarith only [mul_le_mul_of_nonneg_right he (Nat.cast_nonneg (α:=ℝ) N)]

theorem averageH {N B L : ℕ} (hl : 0 < L) (hb : L^2 ≤ B)
    (F : ℕ → ℕ → ℂ) (hf : ∀ n u, ‖F n u‖ ≤ 1)
    (hc : ∀ y v, 0 < v → v ≤ B →
      ‖∑ n ∈ range N, F n (y+v)*(starRingEnd ℂ) (F n y)‖ ≤ deltaH N B L v) :
    ∑ u ∈ range B, ‖∑ n ∈ range N, F n u‖ ≤ 4*(N:ℝ)*B/L := by
  choose c hw he using fun u => alignH (∑ n ∈ range N, F n u)
  let G := fun n u => c u*F n u
  have hu (n u) : normSq (G n u) ≤ 1 := by
    unfold G;rw [normSq_eq_norm_sq,norm_mul]
    exact pow_le_one₀ (by positivity) ((mul_le_of_le_one_left (norm_nonneg _) (hw u)).trans (hf n u))
  have hd (v) : 0 ≤ deltaH N B L v := by unfold deltaH;split <;> positivity
  have ht (y v) (hv : 0 < v) (hv' : v ≤ B) :
      (∑ n ∈ range N, G n (y+v)*(starRingEnd ℂ) (G n y)).re ≤ deltaH N B L v := by
    apply (Complex.re_le_norm _).trans
    simp only [G,map_mul,(show ∀ a b x y : ℂ, a*x*(b*y)=a*b*(x*y) by intros;ring) (c (y+v)) ((starRingEnd ℂ) (c y)),← mul_sum]
    rw [norm_mul,norm_mul,Complex.norm_conj]
    exact (mul_le_of_le_one_left (norm_nonneg _) ((mul_le_of_le_one_left (norm_nonneg _) (hw _)).trans (hw _))).trans (hc y v hv hv')
  have hh := short_corrH N B G hu _ hd ht
  let S := ∑ u ∈ range B, ‖∑ n ∈ range N, F n u‖
  have hs : ∑ n ∈ range N, ∑ u ∈ range B, G n u = ↑S := by
    rw [sum_comm]
    simp only [G,← mul_sum,he,S,Complex.ofReal_sum]
  have ha := complex_cauchy (range N) (fun n => ∑ u ∈ range B, G n u)
  rw [hs,Complex.normSq_ofReal,card_range] at ha
  apply le_of_sq_le_sq _ (by positivity)
  change S^2 ≤ _
  rw [sq S]
  apply ha.trans
  apply (mul_le_mul_of_nonneg_left hh (Nat.cast_nonneg _)).trans
  apply le_trans (b:=(N:ℝ)*(B*(N+2*(6*(N:ℝ)*B/L^2))))
  · gcongr;exact delta_sumH hl
  have hb' : (L:ℝ)^2 ≤ B := by exact_mod_cast hb
  field_simp
  linarith only [mul_le_mul_of_nonneg_left hb' (by positivity : 0 ≤ (N:ℝ)^2*B),show 0 ≤ (N:ℝ)^2*B^2 by positivity]
end Cost
end
end AuxNiceness.C3

/- SlopeH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem slopeH {N B L : ℕ} (hn : 0 < N) (hl : 0 < L) (hb : L^2 ≤ B)
    (J : ℕ → ℕ) (hj : ∀ u, J u ≤ N) (hm : ∀ y v, J (y+v) ≤ J y)
    (g : ℕ → ℕ → ℝ) (r : ℝ)
    (hg : ∀ y v n, (g (n+1) (y+v)-g (n+1) y)-(g n (y+v)-g n y) = r*v)
    (ha : (L:ℝ)^4 ≤ |r| *B*N) (hu : 2*|r| *B ≤ 1) :
    ∑ u ∈ range B, ‖∑ n ∈ range (J u), turnZ (g n u)‖ ≤ 4*(N:ℝ)*B/L := by
  let F := fun n u => if n < J u then turnZ (g n u) else 0
  have hf (n u) : ‖F n u‖ ≤ 1 := by unfold F;split <;> simp [turn_norm]
  have he (u) : ∑ n ∈ range N, F n u = ∑ n ∈ range (J u), turnZ (g n u) := by
    unfold F
    rw [← sum_filter,show (range N).filter (fun n => n < J u) = range (J u) by
      ext n;simp;have := hj u;omega]
  simp_rw [← he]
  apply averageH hl hb F hf
  intro y v hv hv'
  let f := fun n => g n (y+v)-g n y
  have hx (n) : F n (y+v)*(starRingEnd ℂ) (F n y) =
      if n < J (y+v) then turnZ (f n) else 0 := by
    by_cases h : n < J (y+v)
    · simp only [F,ite_eq_left h,ite_eq_left (h.trans_le (hm y v)),← turn_neg,← turn_add,f,sub_eq_add_neg]
    simp [F,h]
  simp_rw [hx]
  rw [← sum_filter,show (range N).filter (fun n => n < J (y+v)) = range (J (y+v)) by
    ext n;simp;have := hj (y+v);omega]
  unfold deltaH
  split
  · apply (sum_cap _ _ (C:=1) (fun i _ => (turn_norm _).le)).trans
    rw [card_range,mul_one];exact Nat.cast_le.mpr (hj _)
  next h =>
    have hB : (B:ℝ) ≤ v*L^2 := by exact_mod_cast (Nat.div_lt_iff_lt_mul (by positivity : 0 < L^2)).mp (lt_of_not_ge h) |>.le
    have ht : (L:ℝ)^2 ≤ |r| *v*N := by
      apply le_of_mul_le_mul_right _ (by positivity : (0:ℝ)<(L:ℝ)^2)
      linarith only [ha,mul_le_mul_of_nonneg_left hB (by positivity : 0 ≤ |r| *N)]
    have h₁ : 2*(|r| *v) ≤ 1 := by
      rw [← mul_assoc];exact (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hv') (by positivity)).trans hu
    rcases le_total 0 r with hr|hr
    · exact line_interval hn hl _ f (fun i => by rw [abs_of_nonneg hr];exact hg y v i) ht h₁
    rw [flip_sum _ f]
    exact line_interval hn hl _ _ (fun i => by rw [abs_of_nonpos hr];unfold f;linarith only [hg y v i]) ht h₁
end Cost
end
end AuxNiceness.C3

/- PhaseH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def slowH (P B n u v : ℕ) (p : ToneW) :=
  let h := shiftedW p P B u v
  h.x*((n:ℝ)/↑(P*B:ℕ))^2+h.y*(n/↑(P*B:ℕ))+h.z
def phaseH (P B v : ℕ) (p t q : ToneW) (n u : ℕ) :=
  slowH P B n 0 v p + slowH P B (n+P*u) 0 v t + slowH P B n u 0 q
def rateH (P B v : ℕ) (t : ToneW) := 6*(t.l:ℝ)*v/((B:ℝ)^2*↑(P*B:ℕ))

set_option maxHeartbeats 1600000 in
theorem phase_diffH {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (v : ℕ) (p t q : ToneW)
    (y w n : ℕ) :
    let g := phaseH P B v p t q
    (g (n+1) (y+w)-g (n+1) y)-(g n (y+w)-g n y) = rateH P B v t*w := by
  intro g
  simp only [g,phaseH,slowH,shiftedW,rateH]
  push_cast
  field_simp
  ring

def gainH (b : ℕ) := ⌊exp (4950*(b:ℝ))⌋₊

theorem rate_boundsH {P B b v : ℕ} (hp : 0 < P) (hb : 0 < B) (hB : 24 ≤ B)
    (hn : B^37 ≤ P*B) (hv : 2*v ≤ B) (he : (B:ℝ) ≤ ↑(2*v:ℕ)*exp (10080*(b:ℝ)))
    (t : ToneW) (ht : ¬ shortH b t) (hu : |(t.l:ℝ)| ≤ (B:ℝ)^5) :
    (gainH b:ℝ)^4 ≤ |rateH P B v t| *B*↑(P*B:ℕ) ∧ 2*|rateH P B v t| *B ≤ 1 := by
  have hh : |rateH P B v t| *B*↑(P*B:ℕ) = 6*|(t.l:ℝ)| *v/B := by
    rw [rateH,abs_div,abs_mul,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ) ≤ 6),
      abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) v),abs_of_nonneg (by positivity : 0 ≤ (B:ℝ)^2*↑(P*B:ℕ))]
    field_simp
  constructor
  · rw [hh,le_div_iff₀ (by positivity)]
    have hg : (gainH b:ℝ)^4 * exp (10080*(b:ℝ)) ≤ |(t.l:ℝ)| := by
      apply le_trans _ (le_of_not_ge ht)
      apply le_trans (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (Nat.cast_nonneg (α:=ℝ) (gainH b))
        (Nat.floor_le (exp_pos _).le) 4) (exp_pos _).le) _
      rw [← exp_nat_mul,← exp_add]
      exact exp_le_exp.mpr (by push_cast;linarith [Nat.cast_nonneg (α:=ℝ) b])
    push_cast at he
    linarith only [mul_le_mul_of_nonneg_right hg (Nat.cast_nonneg (α:=ℝ) v),
      mul_le_mul_of_nonneg_left he (by positivity : 0 ≤ (gainH b:ℝ)^4),
      show 0 ≤ |(t.l:ℝ)| *v by positivity]
  have h₁ : (24:ℝ) ≤ B := by exact_mod_cast hB
  have h₂ : (v:ℝ) ≤ B := by exact_mod_cast (show v ≤ B by omega)
  have h₃ : (B:ℝ)^6 ≤ ↑(P*B:ℕ) := by
    exact_mod_cast (Nat.pow_le_pow_right hb (by decide : 6 ≤ 37)).trans hn
  apply le_of_mul_le_mul_right _ (by positivity : (0:ℝ)<↑(P*B:ℕ))
  rw [one_mul,show 2*|rateH P B v t| *B*↑(P*B:ℕ) = 2*(|rateH P B v t| *B*↑(P*B:ℕ)) by ring,hh]
  apply le_trans _ h₃
  rw [← mul_div_assoc,div_le_iff₀ (by positivity)]
  calc
    _ ≤ (B:ℝ)*(B:ℝ)^5*B := by
      rw [show 2*(6*|(t.l:ℝ)| *v)=12*|(t.l:ℝ)| *v by ring]
      gcongr;linarith
    _ = _ := by ring
end Cost
end
end AuxNiceness.C3

/- GainH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def feeH (b : ℕ) (t : ToneW) : ℝ :=
  if shortH b t then 1 else exp (-4940*(b:ℝ))

theorem fee_nnH (b) (t) : 0 ≤ feeH b t := by unfold feeH;split <;> positivity

theorem gain_boundH {b B : ℕ} (hb : 300 ≤ b) (hB : exp (60000*(b:ℝ)) ≤ B) :
    0 < gainH b ∧ gainH b^2 ≤ B ∧ 4/(gainH b:ℝ) ≤ exp (-4940*(b:ℝ)) := by
  have h : (300:ℝ) ≤ b := by exact_mod_cast hb
  have h₁ : 1 ≤ exp (4950*(b:ℝ)) := one_le_exp (by positivity)
  have hg : 0 < gainH b := Nat.floor_pos.mpr h₁
  refine ⟨hg,?_,?_⟩
  · apply Nat.cast_le (α:=ℝ) |>.mp
    rw [Nat.cast_pow]
    apply le_trans _ hB
    apply (pow_le_pow_left₀ (Nat.cast_nonneg _) (Nat.floor_le (exp_pos (4950*(b:ℝ))).le) _).trans
    rw [← exp_nat_mul]
    exact exp_le_exp.mpr (by push_cast;linarith)
  rw [div_le_iff₀ (by positivity)]
  have hh := mul_le_mul_of_nonneg_left (floor_half h₁) (exp_pos (-4940*(b:ℝ))).le
  rw [← exp_add] at hh
  unfold gainH
  linarith [add_one_le_exp (-4940*(b:ℝ)+4950*b)]

structure WindowH (b P B v : ℕ) : Prop where
  large : 300 ≤ b
  pos : 0 < P
  block : 24 ≤ B
  size : exp (60000*(b:ℝ)) ≤ B
  room : B^37 ≤ P*B
  upper : 2*v ≤ B
  lower : (B:ℝ) ≤ ↑(2*v:ℕ)*exp (10080*(b:ℝ))

theorem phase_costH {b P B v : ℕ} (h : WindowH b P B v) (p t q : ToneW)
    (hu : |(t.l:ℝ)| ≤ (B:ℝ)^5) :
    ∑ u ∈ range B, ‖∑ n ∈ range (P*(B-u)), turnZ (phaseH P B v p t q n u)‖ ≤
      ↑(P*B:ℕ)*(B:ℝ)*feeH b t := by
  have hb : 0 < B := lt_of_lt_of_le (by decide) h.block
  have hj (u) : P*(B-u) ≤ P*B := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
  unfold feeH
  split
  · rw [mul_one,mul_comm]
    apply le_trans (b:=∑ _u ∈ range B, (↑(P*B:ℕ):ℝ))
    · apply sum_le_sum;intro u _
      apply (sum_cap _ _ (C:=1) (fun _ _ => (turn_norm _).le)).trans
      rw [card_range,mul_one];exact Nat.cast_le.mpr (hj u)
    simp
  next ht =>
    obtain ⟨hl,hb',hr⟩ := gain_boundH h.large h.size
    obtain ⟨ha,hc⟩ := rate_boundsH h.pos hb h.block h.room h.upper h.lower t ht hu
    apply (slopeH (Nat.mul_pos h.pos hb) hl hb' _ hj
      (fun y w => Nat.mul_le_mul_left _ (by omega)) _ _ (phase_diffH h.pos hb v p t q) ha hc).trans
    exact le_trans (le_of_eq (by ring)) (mul_le_mul_of_nonneg_left hr (by positivity : 0 ≤ (↑(P*B:ℕ):ℝ)*B))
end Cost
end
end AuxNiceness.C3

/- PairH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def atomH (f : SeriesW ι) (P B v : ℕ) (q : ToneW) (i j : ι × ι) (n u : ℕ) :=
  ampV f P B v n i * (ampV f P B v (n+P*u) j * mulV P B n u q)

def paidH (f : SeriesW ι) (b : ℕ) (j : ι × ι) := weightH f j * feeH b (f.tone j.2)

theorem weight_nnH (f : SeriesW ι) (i) : 0 ≤ weightH f i := by unfold weightH;positivity
theorem paid_nnH (f : SeriesW ι) (b i) : 0 ≤ paidH f b i :=
  mul_nonneg (weight_nnH _ _) (fee_nnH _ _)

theorem atom_costH {b P B v : ℕ} (h : WindowH b P B v) (f : SeriesW ι) (q : ToneW)
    (i j : ι × ι) (hu : |((f.tone j.2).l:ℝ)| ≤ (B:ℝ)^5) :
    ∑ u ∈ range B, ‖∑ n ∈ range (P*(B-u)), atomH f P B v q i j n u‖ ≤
      ↑(P*B:ℕ)*(B:ℝ)*(weightH f i * paidH f b j) := by
  let c := fun i : ι × ι => f.coeff i.1*f.coeff i.2
  let g := phaseH P B v (f.tone i.2) (f.tone j.2) q
  have he (n u) : atomH f P B v q i j n u =
      (c i*c j*vertV P B u q)*turnZ (g n u) := by
    simp only [atomH,ampV,mulV,c,g,phaseH,turn_add,phV,AtomW.slow,slowH]
    ring
  simp_rw [he,← mul_sum,norm_mul]
  apply le_trans _ ((mul_le_mul_of_nonneg_left (phase_costH h (f.tone i.2) (f.tone j.2) q hu)
    (by positivity : 0 ≤ ‖c i‖*‖c j‖)).trans (le_of_eq (by unfold paidH weightH c;rw [norm_mul,norm_mul];ring)))
  rw [mul_sum]
  apply sum_le_sum;intro u _
  have hv := vert_cap (lt_of_lt_of_le (by decide : 0 < 24) h.block) P u q
  exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (by positivity)
    (by nlinarith : ‖vertV P B u q‖ ≤ 1)) (norm_nonneg _)
end Cost
end
end AuxNiceness.C3

/- BillH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def billH (P B : ℕ) (F : ℕ → ℕ → ℂ) :=
  ∑ u ∈ range B, ‖∑ n ∈ range (P*(B-u)), F n u‖

theorem bill_sumH (P B : ℕ) (s : Finset ι) (F : ι → ℕ → ℕ → ℂ) :
    billH P B (fun n u => ∑ i ∈ s, F i n u) ≤
      ∑ i ∈ s, billH P B (F i) := by
  unfold billH
  rw [sum_comm (s:=s)]
  apply sum_le_sum;intro u _
  rw [sum_comm]
  exact norm_sum_le _ _

def allH (f : SeriesW ι) (B v R : ℕ) := ∑ i ∈ survivorsL f B v R, weightH f i

theorem fiber_costH {b P B v R : ℕ} (h : WindowH b P B v) {f : SeriesW ι}
    (hf : SmallW f B) (q : ToneW) (hq : keepV B R q) :
    billH P B (fun n u => partV f P B u v n q) ≤
      (↑(P*B:ℕ)*(B:ℝ)*allH f B v R) * ∑ j ∈ fiberL f B v q, paidH f b j := by
  let S := fiberL f B v (dualV 0 q)
  let T := fiberL f B v q
  have he (n u) : partV f P B u v n q =
      ∑ j ∈ T, ∑ i ∈ S, atomH f P B v q i j n u := by
    have hd : dualV u q = dualV 0 q := by simp [dualV,hq.2.1]
    simp only [partV,hd,groupV,T,S,fiberL,atomH,sum_mul,mul_sum]
  simp_rw [he]
  apply (bill_sumH P B T (fun j n u => ∑ i ∈ S, atomH f P B v q i j n u)).trans
  rw [mul_sum]
  apply sum_le_sum;intro j hj
  have hu := (hf.tone j.2 (mem_product.mp (mem_filter.mp hj).1).2).2.2
  apply (bill_sumH P B S (fun i => atomH f P B v q i j)).trans
  apply (sum_le_sum (s:=S) fun i _ => atom_costH h f q i j hu).trans
  rw [← mul_sum,← sum_mul,mul_assoc _ (allH f B v R)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply mul_le_mul_of_nonneg_right _ (paid_nnH _ _ _)
  apply sum_le_sum_of_subset_of_nonneg _ (fun _ _ _ => weight_nnH _ _)
  intro i hi
  obtain ⟨hi,hh⟩ := mem_filter.mp hi
  exact mem_filter.mpr ⟨hi,by rw [hh];exact dual_keep hq⟩
end Cost
end
end AuxNiceness.C3

/- MassH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem mass_costH {b P B v R : ℕ} (h : WindowH b P B v) {f : SeriesW ι}
    (hf : SmallW f B) :
    massV f P B v (keepSetV f B v R) ≤
      (↑(P*B:ℕ)*(B:ℝ)*allH f B v R) * ∑ j ∈ survivorsL f B v R, paidH f b j := by
  have hm : ∀ i ∈ survivorsL f B v R, pairV f B v i ∈ keepSetV f B v R := by
    intro i hi
    obtain ⟨a,c⟩ := mem_filter.mp hi
    exact mem_filter.mpr ⟨mem_image_of_mem _ a,c⟩
  rw [← sum_fiberwise_of_maps_to hm (paidH f b),mul_sum]
  apply (bill_sumH P B (keepSetV f B v R) (fun q n u => partV f P B u v n q)).trans
  apply sum_le_sum;intro q hq
  apply (fiber_costH h hf q (mem_filter.mp hq).2).trans
  have he : fiberL f B v q = (survivorsL f B v R).filter (fun i => pairV f B v i=q) := by
    ext i
    simp only [fiberL,survivorsL,mem_filter]
    exact ⟨fun h => ⟨⟨h.1,h.2.symm ▸ (mem_filter.mp hq).2⟩,h.2⟩,fun h => ⟨h.1.1,h.2⟩⟩
  rw [he]

theorem paid_sumH {b B L R : ℕ} (hb : 0 < B) (hr : 0 < R)
    {f : SeriesW ι} (hf : SupportH f B L) (v : ℕ)
    (hs : ∑ i ∈ f.terms.filter (fun i => shortH b (f.tone i)), ‖f.coeff i‖^2 ≤
      exp (-10000*(b:ℝ))) :
    ∑ j ∈ survivorsL f B v R, paidH f b j ≤
      degreeH L R*exp (-10000*(b:ℝ)) + allH f B v R*exp (-4940*(b:ℝ)) := by
  apply le_trans _ (add_le_add (le_trans (short_edgeH hb hr hf v)
    (mul_le_mul_of_nonneg_left hs (by positivity))) le_rfl)
  unfold allH
  rw [sum_filter,sum_mul,← sum_add_distrib]
  apply sum_le_sum;intro j _
  unfold paidH feeH
  split
  · rw [mul_one];exact le_add_of_nonneg_right (mul_nonneg (weight_nnH _ _) (exp_pos _).le)
  rw [zero_add]

theorem combined_rateH {b : ℕ} (hb : 300 ≤ b) {A D : ℝ} (ha : 0 ≤ A) (had : A ≤ D)
    (hd : D ≤ exp (2402*(b:ℝ))) :
    A*(D*exp (-10000*(b:ℝ)) + A*exp (-4940*(b:ℝ))) ≤ exp (-80*(b:ℝ))/8 := by
  have h : (300:ℝ) ≤ b := by exact_mod_cast hb
  have h₁ : exp (-10000*(b:ℝ)) ≤ exp (-4940*(b:ℝ)) := exp_le_exp.mpr (by linarith)
  let E := exp (2402*(b:ℝ))
  apply le_trans (b:=E*(E*exp (-4940*(b:ℝ)) + E*exp (-4940*(b:ℝ))))
  · have he : A ≤ E := had.trans hd
    have hh : 0 ≤ D := ha.trans had
    unfold E
    gcongr
  rw [← mul_two,← mul_assoc,← mul_assoc]
  unfold E
  rw [← exp_add,← exp_add]
  have hu : 16*exp (2402*(b:ℝ)+2402*b+ -4940*b) ≤ exp (-80*(b:ℝ)) := by
    apply le_trans (mul_le_mul_of_nonneg_right
      (show 16 ≤ exp (b:ℝ) by linarith [add_one_le_exp (b:ℝ)]) (exp_pos _).le) _
    rw [← exp_add];exact exp_le_exp.mpr (by linarith)
  linarith only [hu]
end Cost
end
end AuxNiceness.C3

/- CloseH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem one_high {b P B v : ℕ} (h : WindowH b P B v) {f : SeriesW ι}
    (hf : SmallW f B) (hu : SupportH f B (orderW b))
    (hc : ∑ i ∈ f.terms, ‖f.coeff i‖^2 ≤ 1)
    (hs : ∑ i ∈ f.terms.filter (fun i => shortH b (f.tone i)), ‖f.coeff i‖^2 ≤
      exp (-10000*(b:ℝ))) :
    massV f P B v (keepSetV f B v (depthV b^2)) ≤
      ↑(P*B:ℕ)*(B:ℝ)*(exp (-80*(b:ℝ))/8) := by
  let R := depthV b^2
  have hr : 0 < R := by unfold R depthV;positivity
  have hb : 0 < B := lt_of_lt_of_le (by decide) h.block
  have ha : 0 ≤ allH f B v R := sum_nonneg fun _ _ => weight_nnH _ _
  have had : allH f B v R ≤ degreeH (orderW b) R :=
    (edgeH hb hr hu v (fun i => ‖f.coeff i‖)).trans (mul_le_of_le_one_right (by positivity) hc)
  apply (mass_costH h hf).trans
  rw [mul_assoc _ (allH f B v R)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact (mul_le_mul_of_nonneg_left (paid_sumH hb hr hu v hs) ha).trans
    (combined_rateH h.large ha had (degree_rateH h.large))

set_option exponentiation.threshold 1500 in
set_option maxHeartbeats 1600000 in
theorem retained_high {s b G : ℕ} (he : b=2^s) (hs : 6320*(G+100000) ≤ s) :
    retainedV b (gapFor b s G) (collar b s) true := by
  intro k _
  let g := gapFor b s G
  let t := collar b s
  let d := g+t
  let B := b^d
  let P := b^(rootLen b-d)
  let Y := cubeWindow b d
  let J := firstLong b d
  let F := modeC true b g t k
  let f := actualV b g t F
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 300 ≤ b := by omega
  have hb' : 0 < b := by omega
  have hp : 0 < P := pow_pos hb' _
  have hd : 2*d ≤ rootLen b := wide_room (G:=G) he ((Nat.mul_le_mul_right _ (by decide : 10 ≤ 6320)).trans hs)
  obtain ⟨hB,hn⟩ := scale_actual (m:=72) (r:=4) (G:=G) he hs
  have h := size_actual (g:=g) he (by omega) hb hd
  have hS : SmallW f B := small_actual (g:=g) he (by omega) hb hd F (mode_bound hb' true g t k)
  have ht : exp (60000*(b:ℝ)) ≤ B := by
    unfold B d t
    rw [Nat.cast_pow]
    exact (collar_power he (by omega)).trans (pow_le_pow_right₀ (by exact_mod_cast hb') (Nat.le_add_left _ _))
  have hn' : B^37 ≤ P*B := by
    rw [← pow_mul] at hn
    exact (Nat.pow_le_pow_right h.block (by decide : 37 ≤ (72+4+3)*16)).trans hn
  have hu : SupportH f B (orderW b) := support_seriesH F h.aux.2.1 h.room hb' h.large
  have hc := coeff_oneV (g:=g) he (by omega) hb hd k true
  have h₁ := short_massH (g:=g) he (by omega) hb hd k
  let C := ↑(P*B:ℕ)*(B:ℝ)*(exp (-80*(b:ℝ))/8)
  apply le_trans (b:=∑ _v ∈ (range Y).filter (J ≤ ·), C)
  · apply sum_le_sum;intro v hv
    obtain ⟨hy,hj⟩ := mem_filter.mp hv
    obtain ⟨hv,he'⟩ := longL hb ht (v:=v) (by unfold B;rw [Nat.cast_pow];exact hj)
      (by unfold B;rw [Nat.cast_pow];exact mem_range.mp hy)
    exact one_high (b:=b) (P:=P) (B:=B) (v:=v) ⟨hb,hp,hB,ht,hn',hv,he'⟩ hS hu hc h₁
  apply le_trans (sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun _ _ _ => by unfold C;positivity)) _
  rw [sum_const,card_range,nsmul_eq_mul]
  change (Y:ℝ)*C ≤ (P:ℝ)*B^2*Y*exp (-80*(b:ℝ))/8
  unfold C;rw [Nat.cast_mul];exact le_of_eq (by ring)
end Cost
end
end AuxNiceness.C3

/- ExteriorH -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem cube_comparison {s b G : ℕ} (he : b=2^s) (hs : 6320*(G+100000) ≤ s) (ha : ¬ 4 ∣ s) :
    cubeComparison b (gapFor b s G) :=
  cube_of_high he hs ha (retained_high he hs)

theorem full_comparisons {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      Comparisons b g v (lam b g v (cutoff b 10)) (remTerm b g v (cutoff b 10)) := by
  obtain ⟨i,h⟩ := comparisons_of_high hg
  refine ⟨i+6320*(G+100000),?_⟩
  intro s hs ha b he g v
  exact h s (by omega) ha b he (retained_high (G:=G) he ((Nat.le_add_left _ i).trans hs))

theorem exterior_power_two :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      exteriorMass b * (A b).card / 2 ≤ ((Xset b).card:ℝ) ∧
      (Xset b).Nonempty := by
  obtain ⟨i,h⟩ := full_comparisons (G:=603536) (by decide)
  refine ⟨i+480000,?_⟩
  intro s hs ha b he
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 18 ≤ b := by omega
  have hp : 0 < b := by omega
  have hc := exterior_count hb (h s (by omega) ha b he)
  have hm := root_population (G:=48000) he (by omega) le_rfl ha
  have hu : 0 < ((A b).card:ℝ) := by
    by_contra! hh
    have ht := mul_nonpos_of_nonneg_of_nonpos (by positivity : 0 ≤ 2*(b:ℝ)^2) hh
    exact (not_lt_of_ge (hm.trans ht)) (by positivity)
  have he' : 0 < exteriorMass b := by
    unfold exteriorMass
    have h₁ := Nat.factorial_pos b
    have h₂ := Nat.factorial_pos (rootLen b)
    positivity
  refine ⟨hc,card_pos.mp ?_⟩
  have hn : 0 < ((Xset b).card:ℝ) := lt_of_lt_of_le (by positivity) hc
  exact_mod_cast hn
end Cost
end
end AuxNiceness.C3






























































