import AuxIteration

/- PeakAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

abbrev FreqAF := ℕ × ℕ
def boxAF (J : ℕ) := range (2*J) ×ˢ range (2*J)
def baseAF (J : ℕ) := range J ×ˢ range J
def wtAF (J : ℕ) (p : FreqAF) : ℝ :=
  ∑ u ∈ baseAF J, ∑ v ∈ baseAF J, if u+v = p then 1 else 0

theorem wt_posAF (J : ℕ) (p : FreqAF) : 0 ≤ wtAF J p := by
  unfold wtAF;apply sum_nonneg;intro _ _;apply sum_nonneg;intros;split <;> norm_num

theorem pushAF (J : ℕ) (f : FreqAF → ℂ) :
    (∑ p ∈ boxAF J, (wtAF J p:ℂ)*f p) =
      ∑ u ∈ baseAF J, ∑ v ∈ baseAF J, f (u+v) := by
  simp only [wtAF,Complex.ofReal_sum,sum_mul,apply_ite Complex.ofReal,Complex.ofReal_one,
    Complex.ofReal_zero,ite_mul,one_mul,zero_mul]
  rw [sum_comm]
  apply sum_congr rfl;intro u hu
  rw [sum_comm]
  apply sum_congr rfl;intro v hv
  have h : u+v ∈ boxAF J := by
    simp [boxAF,baseAF] at hu hv ⊢;constructor <;> omega
  simp [h]

theorem massAF (J : ℕ) : ∑ p ∈ boxAF J, wtAF J p = (J:ℝ)^4 := by
  have a := congrArg Complex.re (pushAF J (fun _ => 1))
  simp [baseAF,Complex.re_sum] at a
  rw [a];ring

theorem diagonalAF (J : ℕ) :
    (J:ℝ)^6 ≤ 4*∑ p ∈ boxAF J, wtAF J p^2 := by
  have h := sum_nonneg (s:=boxAF J) (fun p _ => sq_nonneg (4*wtAF J p-(J:ℝ)^2))
  simp only [sub_sq,mul_pow,sum_add_distrib,sum_sub_distrib,← mul_sum,← sum_mul,
    massAF,sum_const,nsmul_eq_mul] at h
  have e : (boxAF J).card = 2*J*(2*J) := by simp [boxAF]
  rw [e] at h;push_cast at h
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ)<4)
  linarith

def dotAF (p : FreqAF) (x y : ℝ) := p.1*x+p.2*y
def peakAF (J : ℕ) (x y : ℝ) := ∑ p ∈ boxAF J, (wtAF J p:ℂ)*turnZ (dotAF p x y)

theorem peak_normAF (J : ℕ) (x y : ℝ) :
    ‖peakAF J x y‖^2 = (dirAC J x * dirAC J y)^4 := by
  unfold peakAF
  rw [pushAF]
  have a : ∑ p ∈ baseAF J, turnZ (dotAF p x y) =
      (∑ i ∈ range J, turnZ (i*x))*(∑ i ∈ range J, turnZ (i*y)) := by
    simp only [baseAF,sum_product,dotAF,turn_add,sum_mul,mul_sum];rw [sum_comm]
  have e (u v : FreqAF) : dotAF (u+v) x y = dotAF u x y + dotAF v x y := by
    simp [dotAF];ring
  simp only [e,turn_add,← mul_sum,← sum_mul,a,norm_mul,dirAC];ring

end Mid
end Cost
end
end AuxNiceness.C3

/- SpecAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem squareAF {ι : Type} (I : Finset ι) (w t : ι → ℝ) :
    ‖∑ i ∈ I, (w i:ℂ)*turnZ (t i)‖^2 =
      ∑ i ∈ I, ∑ j ∈ I, w i*w j*(turnZ (t i-t j)).re := by
  rw [← Complex.normSq_eq_norm_sq,← Complex.ofReal_re (Complex.normSq _),
    ← Complex.mul_conj,map_sum,sum_mul]
  simp only [mul_sum,Complex.re_sum]
  apply sum_congr rfl;intro i _;apply sum_congr rfl;intro j _
  rw [sub_eq_add_neg,turn_add,turn_neg,map_mul,Complex.conj_ofReal,
    show (w i:ℂ)*turnZ (t i)*(w j*cj (turnZ (t j))) =
      ((w i*w j:ℝ):ℂ)*(turnZ (t i)*cj (turnZ (t j))) by push_cast;ring,Complex.re_ofReal_mul]

theorem timeAF (H : ℕ) (x y : ℝ) :
    (∑ i ∈ range H, ∑ j ∈ range H, (turnZ (((i:ℝ)-j)*x-y)).re) =
      (turnZ (-y)).re * dirAC H x^2 := by
  have a : (∑ i ∈ range H, ∑ j ∈ range H, turnZ (((i:ℝ)-j)*x-y)) =
      turnZ (-y) * ((dirAC H x^2 : ℝ):ℂ) := by
    unfold dirAC
    rw [← Complex.normSq_eq_norm_sq,← Complex.mul_conj,map_sum,sum_mul,mul_sum]
    apply sum_congr rfl;intro i _
    rw [mul_sum,mul_sum]
    apply sum_congr rfl;intro j _
    rw [show ((i:ℝ)-j)*x-y = -y+(i*x+ -(j*x)) by ring,turn_add,turn_add,turn_neg,turn_neg]
  simpa only [Complex.re_sum,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,mul_zero,sub_zero]
    using congrArg Complex.re a

def modeAF (α β : ℝ) (p q : FreqAF) := dotAF p α β-dotAF q α β
def lineAF (H : ℕ) (α β a b : ℝ) (p q : FreqAF) :=
  (turnZ (-modeAF a b p q)).re * dirAC H (modeAF α β p q)^2

theorem spectrumAF (H J : ℕ) (α β a b : ℝ) :
    (∑ i ∈ range H, ∑ j ∈ range H,
      ‖peakAF J (((i:ℝ)-j)*α-a) (((i:ℝ)-j)*β-b)‖^2) =
    ∑ p ∈ boxAF J, ∑ q ∈ boxAF J, wtAF J p*wtAF J q*lineAF H α β a b p q := by
  simp only [peakAF,squareAF (boxAF J) (wtAF J)]
  have u (p q : FreqAF) (t : ℝ) :
      dotAF p (t*α-a) (t*β-b)-dotAF q (t*α-a) (t*β-b) =
      t*modeAF α β p q-modeAF a b p q := by unfold modeAF dotAF;ring
  simp only [u]
  simp_rw [sum_comm (s:=range H) (t:=boxAF J)]
  simp only [← mul_sum,timeAF,lineAF]

end Mid
end Cost
end
end AuxNiceness.C3

/- LowerAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def safeAF (H J : ℕ) (α β a b E : ℝ) :=
  ∀ p ∈ boxAF J, ∀ q ∈ boxAF J,
    (∃ n : ℤ, modeAF a b p q = n) ∨ dirAC H (modeAF α β p q)^2 ≤ E

theorem line_floorAF {α β a b E : ℝ} (he : 0 ≤ E) (h : safeAF H J α β a b E)
    (p : FreqAF) (hp : p ∈ boxAF J) (q : FreqAF) (hq : q ∈ boxAF J) :
    (if p=q then (H:ℝ)^2 else 0) ≤ lineAF H α β a b p q + E := by
  by_cases z : p=q
  · subst q
    have e : turnZ 0 = 1 := by simpa using turn_int 0
    simpa [lineAF,modeAF,dirAC,e] using le_add_of_nonneg_right (a:=(H:ℝ)^2) he
  rw [ite_eq_right z,lineAF]
  rcases h p hp q hq with ⟨n,hn⟩|u
  · rw [hn,← Int.cast_neg,turn_int,Complex.one_re];positivity
  · have r := (Complex.abs_re_le_norm (turnZ (-modeAF a b p q)))
    rw [turn_norm] at r
    nlinarith [mul_nonneg (show 0≤(turnZ (-modeAF a b p q)).re+1 by linarith [(abs_le.mp r).1])
      (sq_nonneg (dirAC H (modeAF α β p q)))]

theorem lowerAF {α β a b E : ℝ} (he : 0 ≤ E) (h : safeAF H J α β a b E) :
    (J:ℝ)^6*H^2 ≤ 4*((∑ i ∈ range H, ∑ j ∈ range H,
      ‖peakAF J (((i:ℝ)-j)*α-a) (((i:ℝ)-j)*β-b)‖^2)+(J:ℝ)^8*E) := by
  rw [spectrumAF]
  have z := sum_le_sum (s:=boxAF J) (fun p hp =>
    sum_le_sum (s:=boxAF J) (fun q hq =>
      mul_le_mul_of_nonneg_left (line_floorAF he h p hp q hq)
        (mul_nonneg (wt_posAF J p) (wt_posAF J q))))
  simp only [mul_ite,mul_zero,sum_ite_eq,mul_add,sum_add_distrib] at z
  have d : (∑ p ∈ boxAF J, if p ∈ boxAF J then wtAF J p*wtAF J p*(H:ℝ)^2 else 0) =
      (∑ p ∈ boxAF J, wtAF J p^2)*H^2 := by
    rw [sum_mul];apply sum_congr rfl;intro p hp;rw [ite_eq_left hp];ring
  have u : (∑ p ∈ boxAF J, ∑ q ∈ boxAF J, wtAF J p*wtAF J q*E) = (J:ℝ)^8*E := by
    simp only [← sum_mul,← mul_sum,massAF];ring
  rw [d,u] at z
  linarith [mul_le_mul_of_nonneg_right (diagonalAF J) (sq_nonneg (H:ℝ))]

end Mid
end Cost
end
end AuxNiceness.C3

/- HitAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

structure RoomAF (H J : ℕ) (ρ E : ℝ) : Prop where
  time : 0 < H
  size : 0 < J
  radius : 0 < ρ
  pos : 0 ≤ E
  tail : 8*(5/ρ)^4 < (J:ℝ)^2
  err : 8*(J:ℝ)^2*E ≤ (H:ℝ)^2

theorem outsideAF {ρ x : ℝ} (hr : 0 < ρ) (h : ¬ edgeAD ρ x) (J : ℕ) :
    dirAC J x ≤ 5/ρ := by
  obtain ⟨p,hp⟩ := dir_nearAC J x
  apply (le_div_iff₀ hr).mpr
  have t : ρ ≤ |x-p| := le_of_not_ge fun u => h ⟨p,u⟩
  exact (mul_le_mul_of_nonneg_left t (norm_nonneg _)).trans hp

theorem peak_smallAF {ρ x y : ℝ} (hr : 0 < ρ) (h : ¬ (edgeAD ρ x ∧ edgeAD ρ y)) (J : ℕ) :
    ‖peakAF J x y‖^2 ≤ (5/ρ*J)^4 := by
  rw [peak_normAF]
  apply pow_le_pow_left₀ (mul_nonneg (norm_nonneg _) (norm_nonneg _))
  by_cases a : edgeAD ρ x
  · rw [mul_comm ‖_‖]
    exact mul_le_mul (outsideAF hr (fun b => h ⟨a,b⟩) J) (dir_capAC J x) (norm_nonneg _) (by positivity)
  exact mul_le_mul (outsideAF hr a J) (dir_capAC J y) (norm_nonneg _) (by positivity)

theorem hitAF {α β a b ρ E : ℝ} (r : RoomAF H J ρ E) (h : safeAF H J α β a b E) :
    ∃ t : ℤ, t.natAbs ≤ H ∧ edgeAD ρ (t*α-a) ∧ edgeAD ρ (t*β-b) := by
  by_contra hn
  have u (i : ℕ) (hi : i ∈ range H) (j : ℕ) (hj : j ∈ range H) :
      ‖peakAF J (((i:ℝ)-j)*α-a) (((i:ℝ)-j)*β-b)‖^2 ≤ (5/ρ*J)^4 := by
    apply peak_smallAF r.radius
    intro q
    have := mem_range.mp hi
    have := mem_range.mp hj
    exact hn ⟨(i:ℤ)-j,by omega,by push_cast;exact q⟩
  have a1 := sum_le_sum fun i hi => sum_le_sum (u i hi)
  simp only [sum_const,card_range,nsmul_eq_mul] at a1
  have t := r.time
  have p := r.size
  have a2 := mul_lt_mul_of_pos_right r.tail (by positivity : (0:ℝ)<(J:ℝ)^4*H^2)
  have a3 := mul_le_mul_of_nonneg_right r.err (by positivity : (0:ℝ)≤(J:ℝ)^6)
  linarith [lowerAF r.pos h]

end Mid
end Cost
end
end AuxNiceness.C3

/- ModeAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def testAF (H J : ℕ) (α β E : ℝ) (ex : ℤ → ℤ → Prop) :=
  ∀ r s : ℤ, r ≠ 0 → r.natAbs ≤ 4*J → s.natAbs ≤ 4*J → ¬ ex r s →
    dirAC H (r*α+s*β)^2 ≤ E

theorem safe_ofAF {α β a b E : ℝ}
    (h : ∀ r s : ℤ, r.natAbs < 2*J → s.natAbs < 2*J →
      (∃ n : ℤ, r*a+s*b = (n:ℝ)) ∨ dirAC H (r*α+s*β)^2 ≤ E) :
    safeAF H J α β a b E := by
  intro p hp q hq
  simp only [boxAF,mem_product,mem_range] at hp hq
  have u (x y : ℝ) : modeAF x y p q =
      (((p.1:ℤ)-q.1:ℤ):ℝ)*x+(((p.2:ℤ)-q.2:ℤ):ℝ)*y := by
    unfold modeAF dotAF;push_cast;ring
  rw [u,u α β]
  exact h _ _ (by omega) (by omega)

theorem straightAF {α β a E : ℝ} {ex : ℤ → ℤ → Prop}
    (ht : testAF H J α β E ex)
    (hx : ∀ r s : ℤ, r ≠ 0 → r.natAbs < 2*J → s.natAbs < 2*J → ex r s →
      ∃ n : ℤ, (r:ℝ)*a=n) :
    safeAF H J α β a 0 E := by
  apply safe_ofAF
  intro r s hr hs
  simp only [mul_zero,add_zero]
  by_cases h : r = 0
  · left;exact ⟨0,by simp [h]⟩
  by_cases e : ex r s
  · exact Or.inl (hx r s h hr hs e)
  exact Or.inr (ht r s h (by omega) (by omega) e)

theorem lower_safeAF {α β E : ℝ} {d : ℕ} (hk : 0<K) (hd : K ∣ d) (k : ℤ)
    (ht : testAF H J α β E (fun r s => r+(d:ℤ)*s = 0)) :
    safeAF H J α β (k/K) 0 E := by
  apply straightAF ht
  intro r s _ _ _ he
  obtain ⟨v,hv⟩ := hd
  refine ⟨-((v:ℤ)*s*k),?_⟩
  rw [show r = -((d:ℤ)*s) by linarith,hv]
  push_cast;field_simp

theorem dir_periodAF {x y : ℝ} {n : ℤ} (h : x = y+n) (H : ℕ) :
    dirAC H x = dirAC H y := by
  unfold dirAC;congr 1;apply sum_congr rfl;intro i _
  rw [h,mul_add,turn_add,show (i:ℝ)*n = ((i*n:ℤ):ℝ) by push_cast;rfl,turn_int,mul_one]

end Mid
end Cost
end
end AuxNiceness.C3

/- UpperAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem upper_safeAF {α β a E : ℝ} {d : ℕ} (hd : 0<d)
    (rel : ∃ n : ℤ, α = d*β + n)
    (ht : testAF H J α β E (fun r s => (d:ℤ)*r+s = 0)) :
    safeAF H J α β a (if 2*J ≤ d then 0 else a/d) E := by
  split
  next h =>
    apply straightAF ht
    intro r s hr _ hs he
    have z : (d:ℤ)*r = -s := by linarith
    have u := congrArg Int.natAbs z
    rw [Int.natAbs_mul,Int.natAbs_neg,Int.natAbs_natCast] at u
    have := Nat.mul_le_mul_left d (show 1 ≤ r.natAbs by omega)
    omega
  next h =>
    apply safe_ofAF
    intro r s hr hs
    by_cases e : (d:ℤ)*r+s = 0
    · left;refine ⟨0,?_⟩
      rw [show s = -((d:ℤ)*r) by linarith]
      push_cast;field_simp;ring
    right
    by_cases z : r = 0
    · subst r
      obtain ⟨n,hn⟩ := rel
      have v := ht 1 (s-d) (by decide) (by omega) (by omega) (by simp at e;omega)
      rw [dir_periodAF (n:=n) (y:=(0:ℤ)*α+s*β) (x:=(1:ℤ)*α+((s-d:ℤ):ℝ)*β)
        (by push_cast;linarith) H] at v
      exact v
    exact ht r s z (by omega) (by omega) e

theorem upper_hitAF {α β a ρ m E : ℝ} {d : ℕ} (hd : 0<d)
    (rel : ∃ n : ℤ, α = d*β + n)
    (ht : testAF H J α β E (fun r s => (d:ℤ)*r+s = 0))
    (room : RoomAF H J ρ E) (hm : 2*ρ ≤ m) (ha : 2*|a| ≤ d*m) :
    ∃ t : ℤ, t.natAbs ≤ H ∧ edgeAD ρ (t*α-a) ∧ edgeAD m (t*β) := by
  obtain ⟨t,th,ta,p,hp⟩ := hitAF room (upper_safeAF (a:=a) hd rel ht)
  refine ⟨t,th,ta,p,?_⟩
  have h0 := room.radius
  split at hp
  · rw [sub_zero] at hp;linarith
  have z : |a/d| ≤ m/2 := by
    rw [abs_div,abs_of_pos (by positivity : (0:ℝ)<d)]
    apply (div_le_iff₀ (by positivity : (0:ℝ)<d)).mpr;linarith
  exact (abs_le.mpr (by constructor <;> linarith [abs_le.mp hp,abs_le.mp z]))

end Mid
end Cost
end
end AuxNiceness.C3

/- LabelAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def alignedAF (K : ℕ) (ρ α : ℝ) (t k : ℤ) := edgeAD ρ (t*α-k/K)

theorem uniqueAF {ρ α : ℝ} {t k j : ℤ} (hk : 0<K) (hr : 2*ρ*K < 1)
    (a : alignedAF K ρ α t k) (b : alignedAF K ρ α t j) :
    (k : ZMod K) = j := by
  obtain ⟨p,hp⟩ := a
  obtain ⟨q,hq⟩ := b
  have x := mul_le_mul_of_nonneg_right (abs_le.mp hp).1 (Nat.cast_nonneg (α:=ℝ) K)
  have y := mul_le_mul_of_nonneg_right (abs_le.mp hp).2 (Nat.cast_nonneg (α:=ℝ) K)
  have u := mul_le_mul_of_nonneg_right (abs_le.mp hq).1 (Nat.cast_nonneg (α:=ℝ) K)
  have v := mul_le_mul_of_nonneg_right (abs_le.mp hq).2 (Nat.cast_nonneg (α:=ℝ) K)
  simp only [sub_mul,div_mul_cancel₀ _ (by positivity : (K:ℝ) ≠ 0)] at x y u v
  have z : |((k-j+(p-q)*K:ℤ):ℝ)| < 1 := by
    push_cast;apply abs_lt.mpr;constructor <;> linarith
  have zz : |k-j+(p-q)*K| < (1:ℤ) := by exact_mod_cast z
  have ze : k-j+(p-q)*K = 0 := by rw [abs_lt] at zz;omega
  have e := congrArg (fun i : ℤ => (i:ZMod K)) ze
  simpa [sub_eq_zero] using e

def tagAF (K : ℕ) (ρ α : ℝ) (t : ℤ) : ZMod K :=
  if h : ∃ k, alignedAF K ρ α t k then (h.choose : ZMod K) else 0

theorem tag_eqAF {ρ α : ℝ} {t k : ℤ} (hk : 0<K) (hr : 2*ρ*K < 1)
    (a : alignedAF K ρ α t k) : tagAF K ρ α t = k := by
  have h : ∃ i, alignedAF K ρ α t i := ⟨k,a⟩
  unfold tagAF;rw [dite_eq_left h]
  exact uniqueAF hk hr h.choose_spec a

def picksAF {G : Type} (S : Finset G) (f : G → ℤ) (g : ℤ → G)
    (hs : S.Nonempty) (h : ∀ i ∈ S, g (f i) = i) : LawAE where
  support := S.image f
  μ := fun _ => 1/S.card
  pos := by intros;positivity
  mass := by
    have hin : Set.InjOn f S := fun i hi j hj u => by rw [← h i hi,← h j hj,u]
    rw [sum_const,card_image_of_injOn hin,nsmul_eq_mul]
    have hp := card_pos.mpr hs
    field_simp

def linkAF {G : Type} [AddCommGroup G] [Fintype G] (S : Finset G) (f : G → ℤ)
    (g : ℤ → G) (hs : S.Nonempty) (h : ∀ i ∈ S, g (f i) = i) : LinkAE G where
  p := picksAF S f g hs h
  label := g
  D := Fintype.card G/(S.card:ℝ)
  pos := by positivity
  mass := by
    intro a
    have hin : Set.InjOn f S := fun i hi j hj u => by rw [← h i hi,← h j hj,u]
    simp only [picksAF,sum_image hin]
    rw [sum_congr (s₂:=S) (g:=fun i => if i = a then (1:ℝ)/S.card else 0)
      rfl (fun i hi => by rw [h i hi]),sum_ite_eq']
    have hp := card_pos.mpr hs
    split
    · exact le_of_eq (by field_simp)
    · positivity

end Mid
end Cost
end
end AuxNiceness.C3

/- SetAF -/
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

def repAF (k : ZMod K) : ℤ := if 2*k.val ≤ K then k.val else (k.val:ℤ)-K

theorem rep_castAF (k : ZMod K) : (repAF k : ZMod K) = k := by
  unfold repAF;split <;> simp

theorem rep_sizeAF (k : ZMod K) : 2*|(repAF k:ℝ)/(K:ℝ)| ≤ 1 := by
  have hk := NeZero.pos K
  have ht := k.val_lt
  rw [abs_div,abs_of_pos (by positivity : (0:ℝ)<K),← mul_div_assoc]
  apply (div_le_iff₀ (by positivity : (0:ℝ)<K)).mpr
  rw [one_mul]
  have h : 2*|repAF k| ≤ (K:ℤ) := by unfold repAF;split <;> rw [abs_eq_max_neg] <;> omega
  exact_mod_cast h

def shortAF (K : ℕ) [NeZero K] (τ : ℝ) : Finset (ZMod K) :=
  univ.filter fun k => |(repAF k:ℝ)/(K:ℝ)| ≤ τ/16

theorem short_massAF {τ : ℝ} (ht : 0<τ) (hu : τ ≤ 1) :
    τ*K/16 ≤ ((shortAF K τ).card:ℝ) := by
  have hk := NeZero.pos K
  let n := ⌊τ*K/16⌋₊
  have hn : (n:ℝ) ≤ τ*K/16 := Nat.floor_le (by positivity)
  have hn' : τ*K/16 < (n:ℝ)+1 := Nat.lt_floor_add_one _
  have h2 : 2*n<K := by
    have h : 2*(n:ℝ)<K := by linarith [show (0:ℝ)<K by positivity,mul_le_mul_of_nonneg_right hu (Nat.cast_nonneg (α:=ℝ) K)]
    exact_mod_cast h
  let f (i : ℕ) := (i:ZMod K)
  have v (i) (hi : i ∈ range (n+1)) : (f i).val = i := by
    rw [mem_range] at hi
    exact (ZMod.val_natCast _ _).trans (Nat.mod_eq_of_lt (by omega))
  have u : Set.InjOn f (range (n+1)) := fun i hi j hj e => by rw [← v i hi,← v j hj,e]
  have a : (range (n+1)).image f ⊆ shortAF K τ := by
    intro k h
    obtain ⟨i,hi,rfl⟩ := mem_image.mp h
    have z := v i hi
    rw [mem_range] at hi
    have he : repAF (f i) = i := by simp [repAF,z,show 2*i≤K by omega]
    apply mem_filter.mpr;refine ⟨mem_univ _,?_⟩
    rw [he,abs_of_nonneg (by positivity)]
    apply (div_le_iff₀ (by positivity : (0:ℝ)<K)).mpr
    push_cast;linarith [show (i:ℝ) ≤ n by exact_mod_cast (show i≤n by omega)]
  have z := card_le_card a
  rw [card_image_of_injOn u,card_range] at z
  exact hn'.le.trans (by exact_mod_cast z)

end Mid
end Cost
end
end AuxNiceness.C3

/- LawAF -/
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

def readyAF (H : ℕ) (α β ρ m : ℝ) (q : LinkAE (ZMod K)) :=
  ∀ t ∈ q.p.support, t.natAbs ≤ H ∧ alignedAF K ρ α t (repAF (q.label t)) ∧ edgeAD m (t*β)

theorem realizeAF {α β ρ m : ℝ} (S : Finset (ZMod K)) (hs : S.Nonempty)
    (hr : 2*ρ*K<1)
    (h : ∀ k ∈ S, ∃ t : ℤ, t.natAbs ≤ H ∧ alignedAF K ρ α t (repAF k) ∧ edgeAD m (t*β)) :
    ∃ q : LinkAE (ZMod K), readyAF H α β ρ m q ∧ q.D = K/(S.card:ℝ) ∧
      ∀ k : ZMod K, (∑ t ∈ q.p.support, if q.label t = k then q.p.μ t else 0) =
        if k ∈ S then 1/(S.card:ℝ) else 0 := by
  choose! f hf using h
  let g := tagAF K ρ α
  have u (i) (hi : i ∈ S) : g (f i) = i :=
    (tag_eqAF (NeZero.pos K) hr (hf i hi).2.1).trans (rep_castAF i)
  refine ⟨linkAF S f g hs u,?_,by simp [linkAF,ZMod.card],?_⟩
  · intro t ht
    obtain ⟨i,hi,rfl⟩ := mem_image.mp ht
    simp only [linkAF,u i hi]
    exact hf i hi
  intro k
  have hin : Set.InjOn f S := fun i hi j hj z => by rw [← u i hi,← u j hj,z]
  simp only [linkAF,picksAF,sum_image hin]
  rw [sum_congr (s₂:=S) (g:=fun i => if i = k then (1:ℝ)/S.card else 0)
    rfl (fun i hi => by simp only [u i hi]),sum_ite_eq']

def basicAF (H J K : ℕ) (α β E : ℝ) :=
  testAF H J α β E (fun _ _ => False) ∨
  ∃ d : ℕ, K ∣ d ∧ testAF H J α β E (fun r s => r+(d:ℤ)*s = 0)

theorem uniformAF {α β ρ m E : ℝ} (r : RoomAF H J ρ E) (hr : 2*ρ*K<1)
    (hm : ρ ≤ m) (h : basicAF H J K α β E) :
    ∃ q : LinkAE (ZMod K), readyAF H α β ρ m q ∧ q.D = 1 ∧
      ∀ k : ZMod K, (∑ t ∈ q.p.support, if q.label t = k then q.p.μ t else 0) = 1/(K:ℝ) := by
  have z (k : ZMod K) (_ : k ∈ (univ : Finset (ZMod K))) :
      ∃ t : ℤ, t.natAbs ≤ H ∧ alignedAF K ρ α t (repAF k) ∧ edgeAD m (t*β) := by
    have s : safeAF H J α β (repAF k/K) 0 E := by
      rcases h with h|⟨d,hd,h⟩
      · exact straightAF h (by simp)
      exact lower_safeAF (NeZero.pos K) hd _ h
    obtain ⟨t,th,ta,p,hp⟩ := hitAF r s
    rw [sub_zero] at hp
    exact ⟨t,th,ta,p,hp.trans hm⟩
  obtain ⟨q,hq,hd,hu⟩ := realizeAF univ univ_nonempty hr z
  have hk := NeZero.pos K
  exact ⟨q,hq,by simpa [ZMod.card,div_self (by positivity : (K:ℝ) ≠ 0)] using hd,
    by simpa [ZMod.card] using hu⟩

end Mid
end Cost
end
end AuxNiceness.C3

/- ChoiceAF -/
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

def allowedAF (K : ℕ) [NeZero K] (τ w : ℝ) : Finset (ZMod K) :=
  if 1 ≤ w then univ else shortAF K τ

theorem upper_lawAF {α β ρ m E τ : ℝ} {d : ℕ} (r : RoomAF H J ρ E)
    (hr : 2*ρ*K<1) (hm : 2*ρ ≤ m) (ht : 0<τ) (hu : τ ≤ 1)
    (hd : 0<d) (hw : τ ≤ d*m)
    (rel : ∃ n : ℤ, α = d*β + n)
    (test : testAF H J α β E (fun r s => (d:ℤ)*r+s = 0)) :
    ∃ q : LinkAE (ZMod K), readyAF H α β ρ m q ∧
      (if 1 ≤ d*m then q.D = 1 else q.D ≤ 16/τ) ∧
      ∀ k : ZMod K, (∑ t ∈ q.p.support, if q.label t = k then q.p.μ t else 0) =
        if k ∈ allowedAF K τ (d*m) then 1/((allowedAF K τ (d*m)).card:ℝ) else 0 := by
  have hk := NeZero.pos K
  let S := allowedAF K τ (d*m)
  have hS : τ*K/16 ≤ (S.card:ℝ) := by
    unfold S allowedAF
    split
    · rw [card_univ,ZMod.card]
      linarith [mul_le_mul_of_nonneg_right hu (Nat.cast_nonneg (α:=ℝ) K),
        show (0:ℝ)<K by positivity]
    exact short_massAF ht hu
  have hp : (0:ℝ)<S.card := lt_of_lt_of_le (by positivity) hS
  have hs : S.Nonempty := card_pos.mp (by exact_mod_cast hp)
  have f (k) (hk : k ∈ S) :
      ∃ t : ℤ, t.natAbs ≤ H ∧ alignedAF K ρ α t (repAF k) ∧ edgeAD m (t*β) := by
    apply upper_hitAF hd rel test r hm
    unfold S allowedAF at hk
    split at hk
    next h => exact (rep_sizeAF k).trans h
    linarith [(mem_filter.mp hk).2]
  obtain ⟨q,a,b,c⟩ := realizeAF S hs hr f
  refine ⟨q,a,?_,c⟩
  rw [b]
  split
  next h => simp [S,allowedAF,h,ZMod.card]
  apply (div_le_div_iff₀ hp ht).mpr;linarith

theorem goodAF {α β ρ m : ℝ} {q : LinkAE (ZMod K)} (r : readyAF H α β ρ m q)
    (w : WindowAD) (hw : w.slope = w.width*β) (t : ℤ) (ht : t ∈ q.p.support) :
    w.good (w.width*m) (t-0) := by
  obtain ⟨p,hp⟩ := (r t ht).2.2
  refine ⟨p,?_⟩
  rw [sub_zero,hw,mul_assoc,mul_comm β,← mul_sub,abs_mul,abs_of_nonneg (Nat.cast_nonneg _)]
  exact mul_le_mul_of_nonneg_left hp (by positivity)

end Mid
end Cost
end
end AuxNiceness.C3

/- BoundaryAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def centerAF (w : WindowAD) : WindowAD := { w with offset := (⌊w.offset⌋:ℝ)+1/2 }

theorem center_valAF (w : WindowAD) {a : ℤ} (ha : w.slope = a) :
    (centerAF w).val = w.val := by
  funext z
  simp only [WindowAD.val,centerAF,ha,floorAD,← Int.cast_mul,Int.floor_intCast_add]
  rw [show ⌊(1:ℝ)/2⌋ = 0 by apply Int.floor_eq_iff.mpr;norm_num,add_zero]

theorem center_cutsAF (w : WindowAD) {a : ℤ} (ha : w.slope = a)
    {τ : ℝ} (ht : τ < 1/2) (R : ℕ) (r : ℤ) :
    cutsAD (centerAF w) τ R r = ∅ := by
  apply eq_empty_of_forall_notMem
  intro i hi
  obtain ⟨p,hp⟩ := (mem_filter.mp hi).2
  simp only [centerAF,ha] at hp
  push_cast at hp
  have l : (0:ℝ) < ((p-a*(i+r)-⌊w.offset⌋:ℤ):ℝ) := by push_cast;linarith [abs_le.mp hp]
  have u : ((p-a*(i+r)-⌊w.offset⌋:ℤ):ℝ) < 1 := by push_cast;linarith [abs_le.mp hp]
  have l' : 0 < p-a*(i+r)-⌊w.offset⌋ := by exact_mod_cast l
  have u' : p-a*(i+r)-⌊w.offset⌋ < 1 := by exact_mod_cast u
  omega

theorem cuts_shiftAF (w : WindowAD) (τ : ℝ) (R : ℕ) (r h : ℤ) :
    ((cutsAD w τ R (r+h)).card:ℝ) ≤ (cutsAD w τ R r).card+2*h.natAbs := by
  let f (z : ℤ) : ℂ := if edgeAD τ (w.slope*((z+r:ℤ):ℝ)+w.offset) then 1 else 0
  have hf (z) : ‖f z‖ ≤ 1 := by unfold f;split <;> simp
  have e (t : ℤ) : (∑ i ∈ range R, f (i+t)) = ((cutsAD w τ R (r+t)).card:ℂ) := by
    simp only [cutsAD,f,add_assoc,add_comm t r,sum_boole]
  have a := shift_signedAD f hf R h
  rw [e,show (∑ i ∈ range R, f i) = ((cutsAD w τ R r).card:ℂ) by simpa using e 0,
    norm_sub_rev] at a
  have b := (norm_sub_norm_le _ _).trans a
  rw [Complex.norm_natCast,Complex.norm_natCast] at b
  linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- LocalAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def StageAE.localAF (p : StageAE R) (n : ℕ) :=
  ∑ i ∈ p.I, (((cutsAD (p.d i) p.τ R p.ref).card:ℝ)+2*n)

def StageAE.feeAF (p : StageAE R) (n : ℕ) := 4*((p.H:ℝ)+p.localAF n)/R

theorem StageAE.lift_localAF (p : StageAE R) (u : ShiftAE)
    (h : u.1.natAbs ≤ H) (k : u.2.natAbs ≤ H) (n : ℕ) :
    (p.lift u).feeAF n ≤ 2*p.feeAF (n+H) := by
  have z (t : ℤ) (ht : t.natAbs ≤ H) :
      ∑ i ∈ p.I, (((cutsAD (p.d i) p.τ R (p.ref+t)).card:ℝ)+2*n) ≤ p.localAF (n+H) := by
    apply sum_le_sum;intro i _
    push_cast
    linarith [cuts_shiftAF (p.d i) p.τ R p.ref t,show (t.natAbs:ℝ)≤H by exact_mod_cast ht]
  have a : (p.lift u).localAF n ≤ p.localAF (n+H)+p.localAF (n+H) := by
    unfold localAF
    simp only [lift,sum_product,Fintype.sum_bool,cuts_moveAE,ite_true,Bool.false_eq_true,ite_false]
    exact add_le_add (z _ k) (z _ h)
  rw [feeAF,feeAF,← mul_div_assoc]
  apply div_le_div_of_nonneg_right _ (by positivity)
  change 4*((p.H:ℝ)+_) ≤ _
  linarith [Nat.cast_nonneg (α:=ℝ) p.H]

def billAF : List (StageAE R) → ℕ → ℝ
  | [],_ => 0
  | p::l,n => (2:ℝ)^l.length*p.feeAF n+2*billAF l (n+p.H)

theorem lift_billAF (l : List (StageAE R)) (u : ShiftAE)
    (h : u.1.natAbs ≤ H) (k : u.2.natAbs ≤ H) (n : ℕ) :
    billAF (liftsAE u l) n ≤ 2*billAF l (n+H) := by
  unfold liftsAE
  induction l generalizing n with
  | nil => simp [billAF]
  | cons p l ih =>
    rw [List.map_cons,billAF,billAF,List.length_map]
    have e : n+(p.lift u).H = n+p.H := rfl
    rw [e,Nat.add_right_comm n H p.H]
    linarith [ih (n+p.H),mul_le_mul_of_nonneg_left (p.lift_localAF u h k n)
      (by positivity : (0:ℝ) ≤ 2^l.length)]

end Mid
end Cost
end
end AuxNiceness.C3

/- IterAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
theorem normalizedAF (hr : 0<R) (p : StageAE R) {f : ℤ → ℂ} (hf : unitAE f) :
    magAE R (fun z => p.val z*f z)^2 ≤ p.law.avg (fun u => rawAE R (pairAE u f))+p.feeAF 0 := by
  have h := one_groupAD p.I p.d R p.law.support p.law.μ p.law.pos p.law.mass p.short p.good f hf
  rw [← pair_energyAD] at h
  have c : priceAD p.I p.d p.τ p.ref R p.H ≤ 2*(p.H+p.localAF 0) := by
    simp [priceAD,StageAE.localAF];linarith
  rw [energyAE,magAE,StageAE.feeAF,StageAE.localAF,div_pow,← add_div]
  simp only [Nat.cast_zero,mul_zero,add_zero]
  simp only [StageAE.localAF,Nat.cast_zero,mul_zero,add_zero] at c
  unfold StageAE.val
  field_simp
  linarith [mul_le_mul_of_nonneg_left c (Nat.cast_nonneg (α:=ℝ) R)]

theorem poweredAF (hr : 0<R) (p : StageAE R) {f : ℤ → ℂ} (hf : unitAE f) (n : ℕ) :
    magAE R (fun z => p.val z*f z)^(2^(n+1)) ≤
      p.law.avg (fun u => rawAE R (pairAE u f)^(2^n))+(2:ℝ)^n*p.feeAF 0 := by
  rw [pow_succ' 2 n,pow_mul]
  have h := pow_costAE (sq_nonneg _) (pow_le_one₀ (by unfold magAE; positivity)
    (mag_capAE hr (p.cap hf))) (by rw [energyAE]; positivity)
    (by unfold StageAE.feeAF StageAE.localAF; positivity) (normalizedAF hr p hf) (2^n)
  push_cast at h
  exact h.trans (add_le_add (p.law.jensen _ n) le_rfl)

theorem consAF (hr : 0<R) (p : StageAE R) (l : List (StageAE R)) {f : ℤ → ℂ}
    (hf : unitAE f)
    (ih : ∀ u, rawAE R (fullAE (pairAE u f) (liftsAE u l))^(2^l.length) ≤
      cubeAE R (l.map StageAE.law) (pairAE u f)+billAF (liftsAE u l) 0) :
    magAE R (fullAE f (p::l))^(2^(p::l).length) ≤
      cubeAE R ((p::l).map StageAE.law) f+billAF (p::l) 0 := by
  rw [List.length_cons,fullAE,List.map_cons,cubeAE,billAF]
  refine (poweredAF hr p (full_capAE l hf) l.length).trans ?_
  have h (i j : ℤ) (hi : i ∈ p.law.support) (hj : j ∈ p.law.support) := (ih (i,j)).trans (add_le_add le_rfl (lift_billAF l (i,j) (H:=p.H) (p.short i hi) (p.short j hj) 0))
  simp only [lift_allAE] at h
  have a := p.law.mono (f:=fun u => rawAE R (pairAE u (fullAE f l))^(2^l.length)) (g:=fun u => cubeAE R (l.map StageAE.law) (pairAE u f)+2*billAF l (0+p.H)) h
  rw [p.law.add,p.law.const] at a
  linarith

theorem signedAF (hr : 0<R) (l : List (StageAE R)) {f : ℤ → ℂ} (hf : unitAE f) :
    rawAE R (fullAE f l)^(2^l.length) ≤ cubeAE R (l.map StageAE.law) f+billAF l 0 := by
  generalize he : l.length = n
  induction n generalizing l f with
  | zero => simp only [List.length_eq_zero_iff] at he;subst l;simp [fullAE,cubeAE,billAF]
  | succ n ih =>
    cases l with
    | nil => simp at he
    | cons p l =>
      simp only [List.length_cons,Nat.succ.injEq] at he
      subst n
      have h := consAF hr p l hf (fun u => by
        have a := ih (liftsAE u l) (hf.pair u) (by simp [liftsAE])
        simpa only [liftsAE,List.length_map,List.map_map,Function.comp_def,StageAE.lift] using a)
      rw [List.length_cons] at h
      refine le_trans ?_ h
      rw [pow_succ' 2 l.length,pow_mul,pow_mul]
      apply pow_le_pow_left₀ (sq_nonneg _)
      apply sq_le_sq.mpr
      simp only [rawAE,magAE,abs_div,abs_norm]
      exact div_le_div_of_nonneg_right (Complex.abs_re_le_norm _) (abs_nonneg _)

theorem iterationAF (hr : 0<R) (l : List (StageAE R)) (hl : l ≠ [])
    {f : ℤ → ℂ} (hf : unitAE f) :
    magAE R (fullAE f l)^(2^l.length) ≤ cubeAE R (l.map StageAE.law) f+
      billAF l 0 := by
  cases l with
  | nil => contradiction
  | cons p l =>
    apply consAF hr p l hf
    intro u
    simpa only [liftsAE,List.length_map,List.map_map,Function.comp_def,StageAE.lift]
      using signedAF hr (liftsAE u l) (hf.pair u)

end Mid
end Cost
end
end AuxNiceness.C3

/- ApplyAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
variable {G : Type} [AddCommGroup G] [Fintype G]

variable {ι : Type}
theorem discreteAF (hr : 0<R) (l : List (StageAE R)) (hl : l ≠ [])
    {f : ℤ → ℂ} (hf : unitAE f) (links : List (LinkAE G))
    (matchLaw : l.map StageAE.law = links.map LinkAE.p)
    (I : Finset ι) (w : ι → ℝ) (hw : ∀ i ∈ I, 0 ≤ w i)
    (F : ι → G → ℂ) (E : ℝ) (ht : testAE R I w E links f F) :
    magAE R (fullAE f l)^(2^l.length) ≤
      √(costAE links)*(∑ i ∈ I, w i*√(powerAE (l.length+1) (F i)))+E+
      billAF l 0 := by
  refine (iterationAF hr l hl hf).trans (add_le_add ?_ le_rfl)
  rw [matchLaw]
  refine (targetAE I w E links f F ht).trans (add_le_add ?_ le_rfl)
  have he : l.length = links.length := by simpa using congrArg List.length matchLaw
  rw [he,mul_sum]
  apply sum_le_sum
  intro i hi
  rw [mul_left_comm]
  exact mul_le_mul_of_nonneg_left (corr_boundAE _ _) (hw _ hi)

variable {V : Type} [AddCommGroup V] [Fintype V]
variable {U : Type} [AddCommGroup U] [Fintype U]
theorem section13AF (hr : 0<R) (l : List (StageAE R)) (hl : l ≠ [])
    (links : List (LinkAE G)) (matchLaw : l.map StageAE.law = links.map LinkAE.p)
    (j : G →+ V) (x : ℤ →+ V) (y : ℤ →+ U) (c : CycleAE V) (d : CycleAE U)
    {E : ℝ} (he : 0 ≤ E) (hd : discAE R x y c d E)
    {A : V → ℂ} {B : U → ℂ} (ha : boundedAE A) (hb : boundedAE B)
    (h : ∀ q ∈ links, ∀ i ∈ q.p.support, nearAE c.d (x i) (j (q.label i)) M)
    (s : V) (t : U) :
    magAE R (fullAE (orbitAE x y A B s t) l)^(2^l.length) ≤
      √(costAE links)*(∑ v : V, (1/(Fintype.card V:ℝ))*√(powerAE (l.length+1) (sliceAE j A v)))+
      (lossAE l.length (varAE c.d A) (varAE d.d B) E+
        2^l.length*(l.length*(2*(M*varAE c.d A)/Fintype.card V)))+
      billAF l 0 := by
  have hf : unitAE (orbitAE x y A B s t) := by
    intro z
    rw [orbitAE,norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) (ha _)).trans (hb _)
  apply discreteAF hr l hl hf links matchLaw univ _ (fun _ _ => by positivity) (sliceAE j A)
  have hs := orbit_sampleAE x y c d he hd links ha hb s t le_rfl
  have hv : 0 ≤ varAE c.d A := by rw [var_expandAE];positivity
  have u : l.length = links.length := by simpa using congrArg List.length matchLaw
  exact sample_testAE j _ _ _ links _ ha ha hb hs (hal:=alignAE j x c.d links A h)
    (by positivity) (by simp [gapAE,u])

end Mid
end Cost
end
end AuxNiceness.C3

/- GridAF -/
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

def stageAF (R : ℕ) {α β ρ m : ℝ} {q : LinkAE (ZMod K)} (r : readyAF H α β ρ m q)
    (w : WindowAD) (hw : w.slope = w.width*β) : StageAE R where
  index := Unit
  I := {()}
  d := fun _ => w
  law := q.p
  H := H
  τ := w.width*m
  ref := 0
  bound := R
  short := fun t ht => (r t ht).1
  good := fun t ht _ _ => goodAF r w hw t ht
  cuts := by
    intro z
    rw [sum_singleton]
    exact_mod_cast (card_filter_le (range R) _).trans (card_range R).le

theorem stage_valAF (R : ℕ) {α β ρ m : ℝ} {q : LinkAE (ZMod K)} (r : readyAF H α β ρ m q)
    (w : WindowAD) (hw : w.slope = w.width*β) : (stageAF R r w hw).val = w.val := by
  funext z;simp [stageAF,StageAE.val,groupAD]

theorem stage_feeAF (R n : ℕ) {α β ρ m : ℝ} {q : LinkAE (ZMod K)} (r : readyAF H α β ρ m q)
    (w : WindowAD) (hw : w.slope = w.width*β) :
    (stageAF R r w hw).feeAF n =
      4*((H:ℝ)+((cutsAD w (w.width*m) R 0).card+2*(n:ℝ)))/R := by
  simp [stageAF,StageAE.feeAF,StageAE.localAF]

theorem int_nearAF {x y : ZMod N} {a : ℤ} (h : x-y = a) (u : a.natAbs ≤ M) :
    nearAE 1 x y M := by
  refine ⟨a.natAbs,u,?_⟩
  rw [nsmul_eq_mul,mul_one,← Int.cast_natCast,Int.natCast_natAbs]
  rcases le_total 0 a with z|z
  · left;rw [abs_of_nonneg z,← h];abel
  right;rw [abs_of_nonpos z,Int.cast_neg,← h];abel

theorem grid_nearAF [NeZero N] {ρ : ℝ} {X t k : ℤ}
    (h : alignedAF K ρ (X/N) t k) (hn : N = K*D) :
    nearAE (1:ZMod N) (t*X) (k*D) ⌊ρ*N⌋₊ := by
  obtain ⟨p,hp⟩ := h
  let a : ℤ := t*X-k*D-p*N
  apply int_nearAF (a:=a) (by simp [a])
  apply Nat.le_floor
  rw [← Int.cast_natCast,Int.natCast_natAbs,Int.cast_abs]
  have hk := NeZero.pos K
  have hh := NeZero.pos N
  have hd : (N:ℝ) = K*D := by exact_mod_cast hn
  have z : (a:ℝ) = (t*(X/(N:ℝ))-k/K-p)*N := by
    unfold a;push_cast
    rw [sub_mul,sub_mul,mul_assoc (t:ℝ),div_mul_cancel₀ _ (by positivity : (N:ℝ)≠0)]
    rw [show (k:ℝ)/K*N = k*D by rw [hd];field_simp]
  rw [z,abs_mul,abs_of_pos (by positivity : (0:ℝ)<N)]
  exact mul_le_mul_of_nonneg_right hp (by positivity)

end Mid
end Cost
end
end AuxNiceness.C3

/- ScaleAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

theorem roomAF (hh : 0<H) (hs : 256 ≤ S) {ρ : ℝ} (hr : 1 ≤ 128*(S:ℝ)^3*ρ) :
    RoomAF H (S^9) ρ ((H:ℝ)^2/(S:ℝ)^40) := by
  have hp : 0<S := by omega
  have hu : (256:ℝ)≤S := by exact_mod_cast hs
  have ht : 0<ρ := pos_of_mul_pos_right (by linarith : 0<128*(S:ℝ)^3*ρ) (by positivity)
  refine ⟨hh,by positivity,ht,by positivity,?_,?_⟩
  · have h : 5/ρ ≤ 640*(S:ℝ)^3 := (div_le_iff₀ ht).mpr (by linarith)
    have z : 8*(640:ℝ)^4 < (S:ℝ)^6 := by
      exact lt_of_lt_of_le (by norm_num : 8*(640:ℝ)^4 < 256^6) (pow_le_pow_left₀ (by norm_num) hu _)
    push_cast
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (by positivity) h 4) (by norm_num : (0:ℝ)≤8)) ?_
    linarith [mul_lt_mul_of_pos_right z (by positivity : (0:ℝ)<(S:ℝ)^12)]
  · push_cast
    have z : (8:ℝ) ≤ (S:ℝ)^22 :=
      le_trans (by norm_num : (8:ℝ) ≤ 256^22) (pow_le_pow_left₀ (by norm_num) hu _)
    rw [← mul_div_assoc]
    apply (div_le_iff₀ (by positivity : (0:ℝ)<(S:ℝ)^40)).mpr
    linarith [mul_le_mul_of_nonneg_right z (by positivity : (0:ℝ)≤(S:ℝ)^18*H^2)]

theorem scale_testAF (hs : 256 ≤ S) {α β : ℝ} {ex : ℤ → ℤ → Prop}
    (h : ∀ r s : ℤ, r ≠ 0 → r.natAbs ≤ S^10 → s.natAbs ≤ S^10 → ¬ ex r s →
      dirAC H (r*α+s*β) ≤ (H:ℝ)/S^20) :
    testAF H (S^9) α β ((H:ℝ)^2/S^40) ex := by
  intro r s hr hu hv he
  have a : 4*S^9 ≤ S^10 := by rw [pow_succ' S 9];exact Nat.mul_le_mul_right _ (by omega)
  have z := pow_le_pow_left₀ (by unfold dirAC;positivity)
    (h r s hr (hu.trans a) (hv.trans a) he) 2
  rw [div_pow,← pow_mul] at z
  exact z

theorem scalesAF {τ : ℝ} (ht : 0<τ) (hu : τ ≤ 1) (hk : 0<K) (hw : 0<W)
    (hs : 256 ≤ S) (hh : 0<H)
    (a : (K:ℝ) ≤ 8*S^3*τ) (b : (W:ℝ) ≤ 8*S^3*τ) :
    let ρ := min (τ/(16*K)) (τ/(2*W))
    RoomAF H (S^9) ρ ((H:ℝ)^2/(S:ℝ)^40) ∧ 2*ρ*K<1 ∧ 2*ρ ≤ τ/W := by
  dsimp only
  have hp : 0<S := by omega
  refine ⟨roomAF hh hs ?_,?_,?_⟩
  · rw [← div_le_iff₀' (by positivity : (0:ℝ)<128*(S:ℝ)^3)]
    apply le_min
    · apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr;linarith
    · apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
      linarith [show (0:ℝ)<W by positivity]
  · have z := mul_le_mul_of_nonneg_right (min_le_left (τ/(16*K)) (τ/(2*W)))
      (Nat.cast_nonneg (α:=ℝ) K)
    rw [show τ/(16*K)*K = τ/16 by field_simp] at z
    linarith
  · have z := min_le_right (τ/(16*K)) (τ/(2*W))
    rw [show τ/(2*W) = τ/W/2 by ring] at z ⊢
    linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- BridgeAF -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ

def slopeAF (N : ℕ) (X : ℤ) : ℤ →+ ZMod N where
  toFun t := t* (X:ZMod N)
  map_zero' := by simp
  map_add' := by intros;simp [add_mul]

def embedAF (hn : N = K*D) : ZMod K →+ ZMod N :=
  ZMod.lift K ⟨slopeAF N D,by
    change ((K:ℤ):ZMod N)*((D:ℤ):ZMod N) = 0
    push_cast;rw [← Nat.cast_mul,← hn,ZMod.natCast_self]⟩

theorem near_linkAF [NeZero N] [NeZero K] {ρ m β : ℝ} {X : ℤ}
    {q : LinkAE (ZMod K)} (h : readyAF H (X/N) β ρ m q)
    (hn : N = K*D) (t : ℤ) (ht : t ∈ q.p.support) :
    nearAE (cyclicAE N).d (slopeAF N X t) (embedAF hn (q.label t)) ⌊ρ*N⌋₊ := by
  have a := grid_nearAF (h t ht).2.1 hn
  have e : embedAF hn (q.label t) = (repAF (q.label t):ZMod N)*D := by
    conv_lhs => rw [← rep_castAF (q.label t)]
    unfold embedAF;rw [ZMod.lift_coe];simp [slopeAF]
  rw [e];exact a

def modesAF (H S : ℕ) (α β : ℝ) (ex : ℤ → ℤ → Prop) :=
  ∀ r s : ℤ, r ≠ 0 → r.natAbs ≤ S^10 → s.natAbs ≤ S^10 → ¬ ex r s →
    dirAC H (r*α+s*β) ≤ (H:ℝ)/S^20

def alternativesAF (H S K W : ℕ) (α β : ℝ) :=
  modesAF H S α β (fun _ _ => False) ∨
  (∃ d : ℕ, K ∣ d ∧ modesAF H S α β (fun r s => r+(d:ℤ)*s = 0)) ∨
  ∃ d : ℕ, W ≤ d ∧ (∃ n : ℤ, α = d*β+n) ∧
    modesAF H S α β (fun r s => (d:ℤ)*r+s = 0)

theorem section14AF [NeZero K] {α β τ : ℝ} (ht : 0<τ) (hu : τ ≤ 1)
    (hw : 0<W) (hs : 256 ≤ S) (hh : 0<H)
    (a : (K:ℝ) ≤ 8*S^3*τ) (b : (W:ℝ) ≤ 8*S^3*τ)
    (test : alternativesAF H S K W α β) :
    ∃ q : LinkAE (ZMod K), readyAF H α β (min (τ/(16*K)) (τ/(2*W))) (τ/W) q ∧
      q.D ≤ 16/τ := by
  have hk := NeZero.pos K
  obtain ⟨r,hr,hm⟩ := scalesAF ht hu hk hw hs hh a b
  have u : (1:ℝ) ≤ 16/τ := by apply (le_div_iff₀ ht).mpr;linarith
  rcases test with h|⟨d,hd,h⟩|⟨d,hd,rel,h⟩
  · obtain ⟨q,hq,e,_⟩ := uniformAF r hr (by linarith [r.radius] : min (τ/(16*K)) (τ/(2*W)) ≤ τ/W)
      (Or.inl (scale_testAF hs h) : basicAF H (S^9) K α β _)
    exact ⟨q,hq,e.le.trans u⟩
  · obtain ⟨q,hq,e,_⟩ := uniformAF r hr (by linarith [r.radius] : min (τ/(16*K)) (τ/(2*W)) ≤ τ/W)
      (Or.inr ⟨d,hd,scale_testAF hs h⟩ : basicAF H (S^9) K α β _)
    exact ⟨q,hq,e.le.trans u⟩
  have z : τ ≤ d*(τ/W) := by
    rw [← mul_div_assoc];apply (le_div_iff₀ (by positivity : (0:ℝ)<W)).mpr
    rw [mul_comm τ];exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hd) ht.le
  obtain ⟨q,hq,e,_⟩ := upper_lawAF r hr hm ht hu (hw.trans_le hd) z rel (scale_testAF hs h)
  refine ⟨q,hq,?_⟩
  split at e
  · exact e.le.trans u
  exact e

end Mid
end Cost
end
end AuxNiceness.C3


















































