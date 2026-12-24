import AuxGuardPhases

/- GridE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
def χ (b i d : ℕ) := rootZ b^(i*d)

theorem parse {b : ℕ} (hb : 0 < b) (c : ℕ → ℂ) :
    ∑ d ∈ range b, ‖∑ i ∈ range b, c i*χ b i d‖^2 = b*∑ i ∈ range b, ‖c i‖^2 := by
  apply Complex.ofReal_injective
  simp only [← Complex.normSq_eq_norm_sq,Complex.ofReal_sum,Complex.ofReal_mul,
    Complex.ofReal_natCast,← Complex.mul_conj,map_sum,map_mul,sum_mul,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i hi
  rw [sum_comm]
  have eq (j : ℕ) (hj : j ∈ range b) :
      (∑ d ∈ range b, c j*χ b j d * ((starRingEnd ℂ) (c i)*(starRingEnd ℂ) (χ b i d))) =
      if i=j then (b:ℂ)*(c i*(starRingEnd ℂ) (c i)) else 0 := by
    calc
      _ = c j*(starRingEnd ℂ) (c i) *
          ∑ d ∈ range b, χ b j d * (starRingEnd ℂ) (χ b i d) := by
        rw [mul_sum];apply sum_congr rfl;intros;ring
      _ = _ := by
        unfold χ
        rw [root_orthogonal hb (mem_range.mp hj) (mem_range.mp hi)]
        by_cases e : i=j
        · subst j;simp [mul_comm]
        · simp [e,Ne.symm e]
  rw [sum_congr rfl eq]
  simp [hi]

theorem cs {ι : Type} (S : Finset ι) (f : ι → ℂ) :
    ‖∑ i ∈ S, f i‖^2 ≤ S.card*∑ i ∈ S, ‖f i‖^2 := by
  apply (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le _ _) 2).trans
  simpa using sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) (fun i => ‖f i‖)

def mult (I : Finset ℕ) (a : ℕ → ℕ) (i : ℕ) := (I.filter fun j => a j=a i).card
theorem add_sq (x y : ℂ) : ‖x+y‖^2 ≤ 2*(‖x‖^2+‖y‖^2) := by
  apply (pow_le_pow_left₀ (norm_nonneg _) (norm_add_le _ _) 2).trans
  nlinarith [sq_nonneg (‖x‖-‖y‖)]

theorem parse2 {b : ℕ} (hb : 0 < b) (c : ℕ → ℂ) :
    ∑ d ∈ range b, ‖∑ i ∈ range (2*b), c i*χ b i d‖^2 ≤
      2*b*∑ i ∈ range (2*b), ‖c i‖^2 := by
  have eq (i d : ℕ) : χ b (b+i) d = χ b i d := by
    rw [χ,χ,add_mul,pow_add,(root_order hb _).mpr (dvd_mul_right b d),one_mul]
  simp only [two_mul b,sum_range_add,eq]
  apply (sum_le_sum fun d _ => add_sq _ _).trans
  rw [← mul_sum,sum_add_distrib,parse hb c,parse hb (fun i => c (b+i))]
  exact le_of_eq (by ring)


theorem grouped {b : ℕ} (hb : 0 < b) (I : Finset ℕ) (a : ℕ → ℕ) (z : ℕ → ℂ)
    (ha : ∀ i ∈ I, a i < 2*b) :
    ∑ d ∈ range b, ‖∑ i ∈ I, z i*χ b (a i) d‖^2 ≤
      2*b*∑ i ∈ I, (mult I a i:ℝ)*‖z i‖^2 := by
  let c := fun j => ∑ i ∈ I with a i=j, z i
  have hm : ∀ i ∈ I, a i ∈ range (2*b) := fun i hi => mem_range.mpr (ha i hi)
  have e (d : ℕ) : (∑ i ∈ I, z i*χ b (a i) d) = ∑ j ∈ range (2*b), c j * χ b j d := by
    rw [← sum_fiberwise_of_maps_to hm]
    apply sum_congr rfl;intro j _
    unfold c;rw [sum_mul]
    exact sum_congr rfl fun i hi => by rw [(mem_filter.mp hi).2]
  simp_rw [e]
  apply (parse2 hb c).trans
  rw [← sum_fiberwise_of_maps_to hm (fun i => (mult I a i:ℝ)*‖z i‖^2)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply sum_le_sum;intro j _
  apply (cs (I.filter fun i => a i=j) z).trans
  rw [mul_sum]
  exact sum_le_sum fun i hi => by unfold mult;rw [(mem_filter.mp hi).2]
end Cost
end
end AuxNiceness.C3

/- DriftE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
def code (b p q j : ℕ) := (symbol b p q j + b).toNat
theorem code_range {b q : ℕ} (hb : 2 ≤ b) (hq : 0 < q) (p j : ℕ) :
    code b p q j < 2*b ∧ (code b p q j:ℤ) = symbol b p q j + b := by
  have h := PhaseCode.symbol_bound hq b p j
  have := le_abs_self (symbol b p q j)
  have := neg_le_abs (symbol b p q j)
  unfold code;omega

def errTurn (b p q i : ℕ) := turnZ ((PhaseCode.centered b p q (i+1):ℝ)/q/b)

theorem split_freq {b q : ℕ} (hb : 2 ≤ b) (hq : 0 < q) (p i d : ℕ) :
    PhaseCode.freq b p q i ^ d = errTurn b p q i ^ d * χ b (code b p q i) d := by
  have h : (b:ℝ)*PhaseCode.centered b p q i =
      q*(symbol b p q i:ℝ)+PhaseCode.centered b p q (i+1) := by exact_mod_cast recurrence b p q i
  have hc : (code b p q i:ℝ) = symbol b p q i + (b:ℝ) := by
    exact_mod_cast (code_range hb hq p i).2
  have hw : rootZ b^code b p q i = turnZ ((code b p q i:ℝ)/b) := by
    rw [rootZ,← Complex.exp_nat_mul,turnZ]
    congr 1;push_cast;ring
  rw [χ,pow_mul,hw,← mul_pow,errTurn,← turn_add,freq_turn hq,hc]
  have he : (PhaseCode.centered b p q (i+1):ℝ)/q/b + ((symbol b p q i:ℝ)+b)/b =
      PhaseCode.centered b p q i/(q:ℝ)+((1:ℤ):ℝ) := by
    push_cast;field_simp;linarith
  rw [he,turn_add,turn_int,mul_one]

def increment (w : ℂ) (l : ℕ) := w^(l+1)-w^l

theorem inc_bound {b q : ℕ} (hb : 2 ≤ b) (hq : 0 < q) (p i l : ℕ) :
    ‖increment (errTurn b p q i) l‖ ≤ 8/(b:ℝ) := by
  have h := centered_bounds hq b p (i+1)
  have ht : 2*|(PhaseCode.centered b p q (i+1):ℝ)| ≤ q := by
    exact_mod_cast (by rcases le_total 0 (PhaseCode.centered b p q (i+1)) with e|e
                       · rw [abs_of_nonneg e];omega
                       · rw [abs_of_nonpos e];omega : 2*|PhaseCode.centered b p q (i+1)| ≤ (q:ℤ))
  rw [increment,pow_succ,← mul_sub_one,norm_mul,norm_pow,errTurn,turn_norm,one_pow,one_mul]
  have he := turn_lip ((PhaseCode.centered b p q (i+1):ℝ)/q/b) 0
  rw [show turnZ 0=1 by simp [turnZ],sub_zero,abs_div,abs_div,
      abs_of_pos (by positivity : (0:ℝ)<q),abs_of_pos (by positivity : (0:ℝ)<b)] at he
  apply he.trans
  field_simp
  linarith
end Cost
end
end AuxNiceness.C3

/- EnergyE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
theorem partial_energy {b : ℕ} (hb : 0 < b) (I : Finset ℕ) (a : ℕ → ℕ) (z : ℕ → ℂ)
    (ha : ∀ i ∈ I, a i < 2*b) (hz : ∀ i ∈ I, (mult I a i:ℝ)*‖z i‖^2 = I.card/(b:ℝ)^2)
    (w : ℕ → ℂ) {D : ℝ} (hw : ∀ i ∈ I, ‖w i‖ ≤ D) :
    ∑ d ∈ range b, ‖∑ i ∈ I, z i*w i*χ b (a i) d‖^2 ≤
      2*(I.card:ℝ)^2/b*D^2 := by
  apply (grouped hb I a (fun i => z i*w i) ha).trans
  apply le_trans (b:=2*(b:ℝ)*∑ _i ∈ I, I.card/(b:ℝ)^2*D^2)
  · apply mul_le_mul_of_nonneg_left _ (by positivity)
    apply sum_le_sum;intro i hi
    rw [norm_mul,mul_pow,← mul_assoc,hz i hi]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) (hw i hi) _) (by positivity)
  rw [sum_const,nsmul_eq_mul]
  exact le_of_eq (by field_simp)

theorem drifting {b : ℕ} (hb : 0 < b) (I : Finset ℕ) (a : ℕ → ℕ) (z w : ℕ → ℂ)
    (ha : ∀ i ∈ I, a i < 2*b) (hz : ∀ i ∈ I, (mult I a i:ℝ)*‖z i‖^2 = I.card/(b:ℝ)^2)
    (hw : ∀ i l, ‖increment (w i) l‖ ≤ 8/(b:ℝ)) :
    ∑ d ∈ range b, ‖∑ i ∈ I, z i*(w i^d*χ b (a i) d)‖^2 ≤
      260*(I.card:ℝ)^2/b := by
  let f := fun l d => ∑ i ∈ I, z i*increment (w i) l*χ b (a i) d
  let g := fun d => ∑ i ∈ I, z i*χ b (a i) d
  have he (d : ℕ) : (∑ i ∈ I, z i*(w i^d*χ b (a i) d)) = g d + ∑ l ∈ range d, f l d := by
    unfold f g;rw [sum_comm,← sum_add_distrib]
    apply sum_congr rfl;intro i _
    rw [← sum_mul,← mul_sum]
    unfold increment;rw [sum_range_sub,pow_zero];ring
  have hg : ∑ d ∈ range b, ‖g d‖^2 ≤ 2*(I.card:ℝ)^2/b := by
    simpa [g] using partial_energy hb I a z ha hz (fun _ => 1) (D:=1) (by simp)
  have hf (l : ℕ) : ∑ d ∈ range b, ‖f l d‖^2 ≤ 2*(I.card:ℝ)^2/b*(8/(b:ℝ))^2 :=
    partial_energy hb I a z ha hz (fun i => increment (w i) l) (fun i _ => hw i l)
  simp_rw [he]
  apply le_trans (b:=∑ d ∈ range b, 2*(‖g d‖^2+b*∑ l ∈ range b, ‖f l d‖^2))
  · apply sum_le_sum;intro d hd
    apply (add_sq _ _).trans
    apply mul_le_mul_of_nonneg_left (add_le_add le_rfl _) (by norm_num)
    have h := cs (range d) (fun l => f l d)
    rw [card_range] at h
    apply h.trans
    have hdb := (mem_range.mp hd).le
    exact mul_le_mul (Nat.cast_le.mpr hdb)
      (sum_le_sum_of_subset_of_nonneg (range_mono hdb) (fun _ _ _ => sq_nonneg _))
      (by positivity) (by positivity)
  rw [← mul_sum,sum_add_distrib,← mul_sum,sum_comm (s:=range b) (t:=range b)]
  have ht := sum_le_sum (s:=range b) (fun l _ => hf l)
  rw [sum_const,card_range,nsmul_eq_mul] at ht
  apply (mul_le_mul_of_nonneg_left (add_le_add hg
    (mul_le_mul_of_nonneg_left ht (Nat.cast_nonneg b))) (by norm_num : (0:ℝ) ≤ 2)).trans
  field_simp
  nlinarith [sq_nonneg (I.card:ℝ)]
end Cost
end
end AuxNiceness.C3

/- EntropyE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real InjectiveSample
def radius (b : ℕ) (I : Finset ℕ) (a : ℕ → ℕ) (i : ℕ) :=
  √((I.card:ℝ)/mult I a i)/b

theorem mult_pos {I : Finset ℕ} (a : ℕ → ℕ) {i : ℕ} (h : i ∈ I) : 0 < mult I a i :=
  card_pos.mpr ⟨i,mem_filter.mpr ⟨h,rfl⟩⟩

theorem radius_pos {b : ℕ} (hb : 0 < b) {I : Finset ℕ} (a : ℕ → ℕ) {i : ℕ} (h : i ∈ I) :
    0 < radius b I a i := by
  have := mult_pos a h
  have := card_pos.mpr (show I.Nonempty from ⟨i,h⟩)
  unfold radius;positivity

theorem radius_sq (b : ℕ) {I : Finset ℕ} (a : ℕ → ℕ) {i : ℕ} (hi : i ∈ I) :
    (mult I a i:ℝ)*radius b I a i^2 = I.card/(b:ℝ)^2 := by
  have := mult_pos a hi
  rw [radius,div_pow,sq_sqrt (by positivity),← mul_div_assoc,mul_div_cancel₀ _ (by positivity)]

theorem product_cap {b : ℕ} (hb : 0 < b) (R : Finset ℕ) (hr : R ⊆ range b)
    (f : ℕ → ℂ) {k : ℕ} (hk : k ≤ b)
    (h : ∑ d ∈ range b, ‖f d‖^2 ≤ 260*(k:ℝ)^2/b) :
    ‖∏ d ∈ R, (f d+1)‖ ≤ exp (150*k) := by
  have hu := (sum_le_sum_of_subset_of_nonneg hr (fun _ _ _ => sq_nonneg _)).trans h
  have hq : ∑ d ∈ R, ‖f d‖^2 ≤ 260*k := by
    apply hu.trans
    rw [div_le_iff₀ (by positivity)]
    have h₁ : (k:ℝ) ≤ b := by exact_mod_cast hk
    nlinarith
  have hl : ‖∑ d ∈ R, f d‖ ≤ 20*k := by
    apply le_of_sq_le_sq _ (by positivity)
    apply (cs R f).trans
    have h₁ : (R.card:ℝ) ≤ b := by exact_mod_cast (card_le_card hr).trans (card_range b).le
    apply (mul_le_mul h₁ hu (by positivity) (by positivity)).trans
    rw [mul_div_cancel₀ _ (by positivity : (b:ℝ) ≠ 0)]
    nlinarith
  exact (product_bound R f).trans (exp_le_exp.mpr (by linarith))

theorem weighted {b p q : ℕ} (hb : 2 ≤ b) (hq : 0 < q) (R I : Finset ℕ)
    (hr : R ⊆ range b) (hk : I.card ≤ b) :
    (∏ i ∈ I, radius b I (code b p q) i) *
      ‖coefficient (fun j d => PhaseCode.freq b p q j ^ d) (fun _ => 1) I.toList R‖ ≤
      exp (150*I.card) := by
  have hz : ∀ i ∈ I.toList, 0 < radius b I (code b p q) i :=
    fun i hi => radius_pos (by omega) _ (mem_toList.mp hi)
  have he := circle R (fun j d => PhaseCode.freq b p q j ^ d) _ I.toList I.nodup_toList hz
    (fun _ => 1) (M:=exp (150*I.card))
  rw [toList_toFinset] at he
  apply he
  intro z h
  apply product_cap (by omega) R hr _ hk
  simp_rw [split_freq hb hq]
  apply drifting (by omega) _ _ _ _ (fun i _ => (code_range hb hq p i).1)
  · intro i hi;rw [h i (mem_toList.mpr hi)];exact radius_sq _ _ hi
  · exact fun i l => inc_bound hb hq _ _ _
end Cost
end
end AuxNiceness.C3

/- AverageE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real InjectiveSample
def gain (b : ℕ) (I : Finset ℕ) (a : ℕ → ℕ) :=
  (∏ i ∈ I, radius b I a i)*((b:ℝ)/10)^I.card

theorem gain_pos {b : ℕ} (hb : 0 < b) (I : Finset ℕ) (a : ℕ → ℕ) :
    0 < gain b I a := mul_pos (prod_pos fun _ h => radius_pos hb a h) (by positivity)

theorem entropy {b g v p q t : ℕ} (H : GuardBounds b g v) (hq : 0 < q)
    (ht : t ≤ b) (hd : b ≤ 10*(freeSize b g v-t)) (I : Finset ℕ) (hi : I ⊆ range t) :
    gain b I (code b p q)*phaseMean b g v p q t ≤ exp (150*I.card) := by
  have hb := H.base
  have hk := (card_le_card hi).trans (card_range t).le
  have hp := gain_pos (by omega : 0 < b) I (code b p q)
  rw [mul_comm,← le_div_iff₀ hp,phaseMean,div_le_iff₀ H.positive,mul_comm _ ((Jset b g v).card:ℝ)]
  let k := t-I.card
  have h : ∑ z ∈ Draw.rows b g v k, Draw.testNorm b g v k p q I z ≤
      (Draw.rows b g v k).card * (exp (150*I.card)/gain b I (code b p q)) := by
    rw [← nsmul_eq_mul,← sum_const]
    apply sum_le_sum
    intro z hz
    let R := unused b (Draw.history b g v k z)
    have hh : R.card = freeSize b g v-k := Draw.exact_size H hz
    have hw : b ≤ 10*(R.card-I.card) := by unfold k at hh;omega
    have hn : (0:ℝ) < R.card.descFactorial I.card := by
      exact_mod_cast Nat.descFactorial_pos.mpr (by omega : I.card ≤ R.card)
    have hf : ((b:ℝ)/10)^I.card ≤ R.card.descFactorial I.card := by
      have h₁ := fill_floor (by omega : 0 < b) hw
      rw [fill,le_div_iff₀ (by positivity),← mul_pow,div_mul_eq_mul_div,one_mul] at h₁
      exact h₁
    unfold Draw.testNorm meanNorm
    rw [length_toList,div_le_div_iff₀ hn hp]
    have hw' := weighted (p:=p) (by omega : 2 ≤ b) hq R I sdiff_subset (hk.trans ht)
    rw [gain,← mul_assoc,mul_comm _ (∏ i ∈ I, radius b I (code b p q) i)]
    exact mul_le_mul hw' hf (by positivity) (exp_pos _).le
  apply le_trans _ (Draw.normalize H hi (by omega) _ h)
  apply sum_le_sum;intro n _
  exact (literal_mean (by omega : 0 < b) p q t _ sdiff_subset).symm.le
end Cost
end
end AuxNiceness.C3

/- MergeE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real
def weight (b : ℕ) (I : Finset ℕ) (a : ℕ → ℕ) :=
  ∏ i ∈ I, (mult I a i:ℝ)/b

theorem gain_eq {b : ℕ} (hb : 0 < b) (I : Finset ℕ) (a : ℕ → ℕ) :
    (gain b I a)^2 * weight b I a * 100^I.card = ((I.card:ℝ)/b)^I.card := by
  unfold gain weight
  rw [← prod_const (s:=I) ((b:ℝ)/10),← prod_const (s:=I) (100:ℝ),
    ← prod_const (s:=I) ((I.card:ℝ)/b),← prod_mul_distrib,← prod_pow,← prod_mul_distrib,← prod_mul_distrib]
  apply prod_congr rfl;intro i hi
  rw [mul_pow]
  have ht := radius_sq b a hi
  calc
    _ = ((mult I a i:ℝ)*radius b I a i^2)*b := by field_simp;ring
    _ = _ := by rw [ht];field_simp

def loss : ℝ := exp 300 * 100

theorem combined {b s G p q t m : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (he' : ¬ 4 ∣ s)
    (hp : 0 < p) (hpq : p < q) (hc : q.Coprime b)
    (hm : q ≤ b^m) (ht : 3*m ≤ t) (hsize : 2*t ≤ rootLen b)
    (budget : phaseConstant^8*(t:ℝ) ≤ b) :
    let I := support b p q t
    phaseMean b (gapFor b s G) (extraFor b s) p q t ^ 26 ≤
      loss^I.card * weight b I (code b p q) := by
  intro I
  have hh := guard_bounds he hs hg he'
  have hb : 0 < b := by have := hh.base;omega
  have hx : I ⊆ range t := filter_subset _ _
  have hk := (card_le_card hx).trans (card_range t).le
  have hu := phase_decay he hs hg he' hp hpq hc hm ht hsize
    ((mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hk) (by positivity : (0:ℝ) ≤ phaseConstant^8)).trans budget)
  have hr : b%5 ≠ 1 := he ▸ mod_five he'
  have hd := entropy (p:=p) hh (by omega : 0 < q) (by unfold rootLen at hsize;omega : t ≤ b)
    (by unfold freeSize rootLen;unfold rootLen at hsize;omega) I hx
  let x := phaseMean b (gapFor b s G) (extraFor b s) p q t
  have hz : 0 ≤ x := by
    unfold x phaseMean
    exact div_nonneg (sum_nonneg fun _ _ => by unfold InjectiveSample.rationalMean;positivity)
      (by positivity)
  have h₁ := gain_pos hb I (code b p q)
  have h₂ := pow_le_pow_left₀ (mul_nonneg h₁.le hz) hd 2
  apply le_of_mul_le_mul_left _ (pow_pos h₁ 2)
  change _ * x^26 ≤ _
  rw [show 26=2+24 by decide,pow_add,← mul_assoc,← mul_pow]
  apply (mul_le_mul h₂ hu (by positivity) (by positivity)).trans
  unfold loss
  rw [← gain_eq hb I (code b p q),mul_pow (exp 300),← exp_nat_mul 300 I.card,pow_two (exp _),
    ← exp_add,show 150*(I.card:ℝ)+150*I.card=I.card*300 by ring]
  exact le_of_eq (by ring)
end Cost
end
end AuxNiceness.C3

/- TicketE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real
def ticket (b n : ℕ) := ((n:ℝ)/b)^n

theorem ticket_small {b n : ℕ} (hn : 0 < n) (hb : 2*n ≤ b) :
    ticket b n ≤ 1/(b:ℝ) := by
  have hp : 0 < b := by omega
  have h : (n:ℝ)/b ≤ 1/2 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num),one_mul]
    exact_mod_cast (by omega : n*2 ≤ b)
  have hh : n ≤ 2^(n-1) := by
    have he : n-1 < 2^(n-1) := Nat.lt_two_pow_self
    omega
  unfold ticket
  conv => lhs;rhs;rw [show n=n-1+1 by omega]
  rw [pow_succ]
  apply (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) h (n-1))
    (by positivity : 0 ≤ (n:ℝ)/b)).trans
  rw [div_pow,one_pow,div_mul_div_comm,one_mul,div_le_div_iff₀ (by positivity) (by positivity),one_mul]
  exact mul_le_mul_of_nonneg_right (by exact_mod_cast hh) (by positivity)

theorem choose_cap {b l n : ℕ} (hb : 0 < b) (hl : 4*l ≤ b) (hn : 0 < n) :
    (l.choose n:ℝ)*ticket b n ≤ 1 := by
  have he : exp 1 ≤ 4 := by
    have h : exp (1/2) ≤ 2 :=
      (exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)).trans (by norm_num)
    rw [show (1:ℝ)=1/2+1/2 by norm_num,exp_add]
    nlinarith [exp_pos (1/2)]
  have hf : (n:ℝ)^n ≤ exp n*n.factorial := by
    have h := scaled_mono (by decide : 0 < 1) hn
    have hz : 1 ≤ scaled 1 := by simp [scaled]
    exact (one_le_div (by positivity)).mp (hz.trans h)
  unfold ticket
  rw [div_pow,← mul_div_assoc,div_le_one (by positivity)]
  apply (mul_le_mul_of_nonneg_left hf (Nat.cast_nonneg (l.choose n))).trans
  have hc : (l.choose n:ℝ)*n.factorial ≤ (l:ℝ)^n := by
    rw [mul_comm]
    exact_mod_cast (show n.factorial*l.choose n ≤ l^n by
      rw [← Nat.descFactorial_eq_factorial_mul_choose];exact Nat.descFactorial_le_pow _ _)
  rw [mul_left_comm,show exp n = exp 1^n by rw [← exp_nat_mul,mul_one]]
  apply (mul_le_mul_of_nonneg_left hc (by positivity : 0 ≤ exp 1^n)).trans
  rw [← mul_pow]
  exact pow_le_pow_left₀ (by positivity)
    ((mul_le_mul_of_nonneg_right he (Nat.cast_nonneg l)).trans (by exact_mod_cast hl)) _
end Cost
end
end AuxNiceness.C3

/- KraftE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real
theorem ticket_sum {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (hl : 4*S.card ≤ b) :
    ∑ U ∈ S.powerset, ticket b U.card^3 ≤ exp (1/(b:ℝ)) := by
  have hm : ∀ U ∈ S.powerset, U.card ∈ range (S.card+1) :=
    fun U h => mem_range.mpr (Nat.lt_succ_of_le (card_le_card (mem_powerset.mp h)))
  rw [← sum_fiberwise_of_maps_to (g:=Finset.card) hm]
  have e (n : ℕ) : (∑ U ∈ S.powerset with U.card=n, ticket b U.card^3) =
      S.card.choose n * ticket b n^3 := by
    have he : S.powerset.filter (fun U => U.card=n) = powersetCard n S := by ext;simp
    rw [he]
    apply Eq.trans (b:=∑ _U ∈ powersetCard n S, ticket b n^3)
    · exact sum_congr rfl fun U h => by rw [(mem_powersetCard.mp h).2]
    rw [sum_const,nsmul_eq_mul,card_powersetCard]
  simp_rw [e]
  rw [sum_range_succ']
  apply le_trans _ (add_one_le_exp _)
  rw [show (S.card.choose 0:ℝ)*ticket b 0^3=1 by simp [ticket]]
  apply add_le_add _ le_rfl
  apply le_trans (b:=∑ _ ∈ range S.card, (1/(b:ℝ))^2)
  · apply sum_le_sum;intro n hn
    have h := mem_range.mp hn
    change (S.card.choose (n+1):ℝ)*ticket b (n+1)^3 ≤ _
    rw [pow_succ',← mul_assoc]
    apply (mul_le_of_le_one_left (sq_nonneg _) (choose_cap hb hl (by omega : 0 < n+1))).trans
    exact pow_le_pow_left₀ (by unfold ticket;positivity) (ticket_small (by omega) (by omega)) _
  rw [sum_const,nsmul_eq_mul,card_range]
  have ht : (S.card:ℝ) ≤ b := by exact_mod_cast (by omega : S.card ≤ b)
  field_simp
  exact ht

theorem pack {ι : Type} {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (hl : 4*S.card ≤ b)
    (P : Finset ι) (f : ι → ℕ → Finset ℕ)
    (hs : ∀ x ∈ P, ∀ a ∈ range (2*b), f x a ⊆ S)
    (hi : ∀ x ∈ P, ∀ y ∈ P, (∀ a ∈ range (2*b), f x a=f y a) → x=y) :
    (∑ x ∈ P, ∏ a ∈ range (2*b), ticket b (f x a).card^3) ≤ exp 2 := by
  classical
  let D := range (2*b)
  let A := fun _ : ℕ => S.powerset
  let F : ι → (a : ℕ) → a ∈ D → Finset ℕ := fun x a _ => f x a
  let w := fun (z : (a : ℕ) → a ∈ D → Finset ℕ) =>
    ∏ a ∈ D.attach, ticket b (z a.1 a.2).card^3
  have inj : Set.InjOn F ↑P := by
    intro x hx y hy he
    exact hi x hx y hy fun a ha => congrArg (fun z => z a ha) he
  have sub : P.image F ⊆ D.pi A := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hz
    exact mem_pi.mpr fun a ha => mem_powerset.mpr (hs x hx a ha)
  apply le_trans (b:=∑ z ∈ D.pi A, w z)
  · apply le_trans _ (sum_le_sum_of_subset_of_nonneg sub (f:=w)
      (fun _ _ _ => prod_nonneg fun _ _ => by unfold ticket;positivity))
    rw [sum_image inj]
    apply sum_le_sum;intro x _
    exact (prod_attach D (fun a => ticket b (f x a).card^3)).ge
  have eq := prod_sum D A (fun _ U => ticket b U.card^3)
  apply le_trans eq.ge
  apply le_trans (b:=∏ _a ∈ D, exp (1/(b:ℝ)))
  · exact prod_le_prod₀ (fun _ _ => sum_nonneg fun _ _ => by unfold ticket;positivity)
      (fun _ _ => ticket_sum hb S hl)
  rw [prod_const,← exp_nat_mul,exp_le_exp]
  unfold D;rw [card_range];push_cast;field_simp;exact le_rfl
end Cost
end
end AuxNiceness.C3

/- LocalE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real
def fiber (J : Finset ℕ) (a : ℕ → ℕ) (d : ℕ) := J.filter fun i => a i=d

theorem split_weight (b : ℕ) (J : Finset ℕ) (a : ℕ → ℕ) (ha : ∀ i ∈ J, a i < 2*b) :
    weight b J a = ∏ d ∈ range (2*b), ticket b (fiber J a d).card := by
  unfold weight
  rw [← prod_fiberwise_of_maps_to (g:=a) (t:=range (2*b))
    (fun i h => mem_range.mpr (ha i h))]
  apply prod_congr rfl;intro d _
  unfold ticket
  rw [← prod_const (s:=fiber J a d)]
  apply prod_congr rfl;intro i hi
  unfold mult;rw [(mem_filter.mp hi).2];rfl

theorem penalty (b n m : ℕ) (hb : 0 < b) :
    ((n:ℝ)/b)^m ≤ exp n * ticket b m := by
  by_cases hm : m=0
  · simp [hm,ticket]
  have hp : 0 < (m:ℝ) := by positivity
  have h : (n:ℝ)/m ≤ exp (n/m) := by linarith only [add_one_le_exp ((n:ℝ)/m)]
  have hh := pow_le_pow_left₀ (by positivity) h m
  rw [← exp_nat_mul,mul_div_cancel₀ _ hp.ne'] at hh
  apply le_trans _ (mul_le_mul_of_nonneg_right hh (by unfold ticket;positivity : 0 ≤ ticket b m))
  rw [ticket,← mul_pow];apply le_of_eq;congr 1;field_simp

theorem local_weight {b : ℕ} (hb : 0 < b) {J I : Finset ℕ} (hj : J ⊆ I)
    (a : ℕ → ℕ) (ha : ∀ i ∈ I, a i < 2*b) :
    (∏ i ∈ J, (mult I a i:ℝ)/b) ≤ exp I.card * weight b J a := by
  have h : ∀ i ∈ I, a i ∈ range (2*b) := fun i hi => mem_range.mpr (ha i hi)
  have e : (I.card:ℝ) = ∑ d ∈ range (2*b), ((fiber I a d).card:ℝ) := by
    simpa [fiber] using (sum_fiberwise_of_maps_to h (fun _ => (1:ℝ))).symm
  rw [← prod_fiberwise_of_maps_to (s:=J) (g:=a) (fun i hi => h i (hj hi)),
    split_weight b J a (fun i hi => ha i (hj hi)),e,exp_sum,← prod_mul_distrib]
  apply prod_le_prod₀ (fun _ _ => prod_nonneg fun _ _ => by positivity)
  intro d _
  apply le_trans _ (penalty b (fiber I a d).card (fiber J a d).card hb)
  rw [← prod_const (s:=fiber J a d)]
  apply le_of_eq; apply prod_congr rfl
  intro i hi;unfold mult;rw [(mem_filter.mp hi).2];rfl

theorem block_small {b : ℕ} {J : Finset ℕ} (hj : J.Nonempty) (hb : 2*J.card ≤ b)
    (a : ℕ → ℕ) : weight b J a ≤ 1/(b:ℝ) := by
  have h := card_pos.mpr hj
  apply le_trans _ (ticket_small h hb)
  rw [ticket,← prod_const (s:=J)]
  apply prod_le_prod₀ (fun _ _ => by positivity)
  intro i _
  exact div_le_div_of_nonneg_right (Nat.cast_le.mpr (card_filter_le _ _)) (by positivity)
end Cost
end
end AuxNiceness.C3

/- BlocksE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real
def block (I : Finset ℕ) (m j : ℕ) := I.filter fun i => i/m=j

theorem wn (b : ℕ) (I : Finset ℕ) (a : ℕ → ℕ) : 0 ≤ weight b I a := by
  unfold weight;exact prod_nonneg fun _ _ => by positivity

theorem block_prod {b : ℕ} (hb : 0 < b) (I : Finset ℕ) (a : ℕ → ℕ)
    (ha : ∀ i ∈ I, a i < 2*b) (hk : I.card ≤ b) (m T : ℕ) :
    weight b I a ≤ (exp T)^I.card * ∏ j ∈ range T, weight b (block I m j) a := by
  let S := I.filter fun i => i/m ∈ range T
  have he : (exp (I.card:ℝ))^T = (exp T)^I.card := by rw [← exp_nat_mul,← exp_nat_mul,mul_comm]
  have h₁ : weight b I a ≤ ∏ i ∈ S, (mult I a i:ℝ)/b := by
    apply prod_le_prod_of_subset_of_le_one₀ (filter_subset _ _) (fun _ _ => by positivity)
    intro i _ _
    rw [div_le_one (by positivity)]
    exact_mod_cast ((card_filter_le I (fun j => a j=a i)).trans hk)
  have h₂ : ∀ i ∈ S, i/m ∈ range T := fun i hi => (mem_filter.mp hi).2
  rw [← prod_fiberwise_of_maps_to (g:=fun i => i/m) h₂] at h₁
  apply h₁.trans
  rw [← he,show (exp (I.card:ℝ))^T = ∏ _j ∈ range T, exp (I.card:ℝ) by rw [prod_const,card_range],
      ← prod_mul_distrib]
  apply prod_le_prod₀ (fun _ _ => prod_nonneg fun _ _ => by positivity)
  intro j hj
  have eq : S.filter (fun i => i/m=j)=block I m j := by
    ext i; simp only [S,block,mem_filter];grind
  rw [eq]
  exact local_weight hb (filter_subset _ _) a ha

theorem phase_prod {b T m : ℕ} (hb : 0 < b) (I : Finset ℕ) (a : ℕ → ℕ)
    (ha : ∀ i ∈ I, a i < 2*b) (hk : I.card ≤ b)
    (budget : exp T * loss^2 * I.card ≤ b) {x : ℝ}
    (hx : x^26 ≤ loss^I.card * weight b I a) :
    x^52 ≤ ∏ j ∈ range T, weight b (block I m j) a := by
  have hl : 0 < loss := by unfold loss;positivity
  have h₀ := wn b I a
  have ht : (exp T * loss^2)^I.card * weight b I a ≤ 1 := by
    rw [← prod_const (s:=I),weight,← prod_mul_distrib]
    apply prod_le_one₀ (fun _ _ => by positivity)
    intro i _
    rw [← mul_div_assoc,div_le_one (by positivity)]
    exact (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (card_filter_le I (fun j => a j=a i)))
      (by positivity : 0 ≤ exp T * loss^2)).trans budget
  have h := mul_le_mul_of_nonneg_right ht
    (prod_nonneg (fun j _ => wn b (block I m j) a) (s:=range T))
  rw [one_mul] at h
  apply le_trans _ h
  rw [show 52=26*2 by decide,pow_mul]
  apply (pow_le_pow_left₀ (by positivity) hx 2).trans
  have u := mul_le_mul_of_nonneg_left (block_prod hb I a ha hk m T)
    (by positivity : 0 ≤ (loss^I.card)^2 * weight b I a)
  rw [mul_pow (exp T),← pow_mul loss,mul_comm 2 I.card,pow_mul loss]
  linarith only [u]

theorem best_block {b m T r : ℕ} (I : Finset ℕ) (a : ℕ → ℕ) (hb : 0 < b) (hT : 0 < T)
    (ht : T=52*r) {x : ℝ} (hx : x^52 ≤ ∏ j ∈ range T, weight b (block I m j) a) :
    ∃ j ∈ range T, x ≤ weight b (block I m j) a ^ r := by
  by_contra! h
  have h₂ := prod_lt_prod_of_nonempty₀
    (s:=range T) (fun i _ => pow_pos (show 0 < weight b (block I m i) a by
      unfold weight; apply prod_pos; intro d hd; have := mult_pos a hd;positivity) r)
    h (nonempty_range_iff.mpr hT.ne')
  rw [prod_pow,prod_const,card_range,ht,pow_mul] at h₂
  rw [ht] at hx
  exact h₂.not_ge (pow_le_pow_left₀ (by positivity) hx r)
end Cost
end
end AuxNiceness.C3

/- PatternsE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real
abbrev Pair := ℕ × ℕ
def valid (b Q : ℕ) (x : Pair) :=
  0 < x.1 ∧ x.1 < x.2 ∧ x.2 ≤ Q ∧ x.2.Coprime b ∧ x.2.Coprime x.1
def places (b t m j : ℕ) (x : Pair) := block (support b x.1 x.2 t) m j
def label (b : ℕ) (x : Pair) := code b x.1 x.2
def pattern (b t m j : ℕ) (x : Pair) := fiber (places b t m j x) (label b x)
def window (m j : ℕ) := Ico (j*m) ((j+1)*m)
def score (b t m j : ℕ) (x : Pair) := weight b (places b t m j x) (label b x)

theorem in_window {b t m j : ℕ} (hm : 0 < m) (x : Pair) :
    places b t m j x ⊆ window m j := by
  intro i hi
  have e : i/m=j := (mem_filter.mp hi).2
  subst j
  exact mem_Ico.mpr ⟨Nat.div_mul_le_self _ _,(Nat.div_lt_iff_lt_mul hm).mp (Nat.lt_succ_self _)⟩

theorem local_mem {b t m j i : ℕ} (hi : i < m) (ht : (j+1)*m ≤ t) (x : Pair) :
    j*m+i ∈ places b t m j x ↔ symbol b x.1 x.2 (j*m+i) ≠ 0 := by
  have h : j*m+i < (j+1)*m := by rw [Nat.succ_mul];omega
  have e := Nat.div_eq_of_lt_le (Nat.le_add_right _ _) h
  simp [places,block,support,e,h.trans_le ht]

theorem pattern_inj {b Q t m j : ℕ} (hb : 2 ≤ b) (hq : Q*Q ≤ b^m)
    (ht : (j+1)*m ≤ t) {x y : Pair} (hx : valid b Q x) (hy : valid b Q y)
    (he : ∀ d ∈ range (2*b), pattern b t m j x d=pattern b t m j y d) : x=y := by
  have step (x y : Pair) (hx : valid b Q x) (hy : valid b Q y)
      (e : ∀ d ∈ range (2*b), pattern b t m j x d=pattern b t m j y d)
      (i : ℕ) (hi : i < m) (hn : symbol b x.1 x.2 (j*m+i) ≠ 0) :
      symbol b x.1 x.2 (j*m+i) = symbol b y.1 y.2 (j*m+i) := by
    have h₁ := code_range hb (hx.1.trans hx.2.1) x.1 (j*m+i)
    have h₂ := code_range hb (hy.1.trans hy.2.1) y.1 (j*m+i)
    have hz : j*m+i ∈ pattern b t m j x (label b x (j*m+i)) :=
      mem_filter.mpr ⟨(local_mem hi ht x).mpr hn,rfl⟩
    unfold label at hz
    rw [e _ (mem_range.mpr h₁.1)] at hz
    have HH := (mem_filter.mp hz).2
    unfold label at HH
    omega
  apply Prod.ext
  all_goals
    have r : ∀ i < m, symbol b x.1 x.2 (j*m+i) = symbol b y.1 y.2 (j*m+i) := by
      intro i hi
      by_cases ex : symbol b x.1 x.2 (j*m+i) = 0
      · by_cases ey : symbol b y.1 y.2 (j*m+i) = 0
        · exact ex.trans ey.symm
        exact (step y x hy hx (fun d hd => (he d hd).symm) i hi ey).symm
      exact step x y hx hy he i hi ex
    have h := identify hx.2.1 hy.2.1 hx.2.2.2.1 hy.2.2.2.1 hx.2.2.2.2 hy.2.2.2.2
      ((Nat.mul_le_mul hx.2.2.1 hy.2.2.1).trans hq) r
    first | exact h.1 | exact h.2

theorem window_card (m j : ℕ) : (window m j).card=m := by
  rw [window,Nat.card_Ico,Nat.succ_mul];omega

theorem score_sum {b Q t m j : ℕ} (hb : 2 ≤ b) (hq : Q*Q ≤ b^m)
    (hm : 0 < m) (hl : 4*m ≤ b) (ht : (j+1)*m ≤ t)
    (P : Finset Pair) (hp : ∀ x ∈ P, valid b Q x) :
    ∑ x ∈ P, score b t m j x ^ 3 ≤ exp 2 := by
  apply le_trans _ (pack (by omega : 0 < b) (window m j) (by rwa [window_card])
    P (pattern b t m j) (fun x _ _ _ => (filter_subset _ _).trans (in_window hm x))
    (fun x hx y hy => pattern_inj hb hq ht (hp x hx) (hp y hy)))
  apply sum_le_sum;intro x hx
  unfold score
  have h := hp x hx
  rw [split_weight b (places b t m j x) (label b x) (fun i _ => (code_range hb (h.1.trans h.2.1) x.1 i).1),prod_pow]
  exact le_rfl
end Cost
end
end AuxNiceness.C3

/- SumE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real
def blocks (A : ℕ) := 52*(A+4)
def budget (T : ℕ) := exp T * loss^2

theorem score_cap {b Q t m j : ℕ} (hq : Q*Q ≤ b^m) (hm : 0 < m)
    (hl : 4*m ≤ b) (ht : (j+1)*m ≤ t) {x : Pair} (hx : valid b Q x) :
    score b t m j x ≤ 1/(b:ℝ) := by
  have h : Q ≤ Q*Q := Nat.le_mul_of_pos_left _ (hx.1.trans_le (hx.2.1.le.trans hx.2.2.1))
  obtain ⟨i,hi,he⟩ := nonzero_block hx.1 hx.2.1 hx.2.2.2.1
    (hx.2.2.1.trans (h.trans hq)) (j*m)
  have hn : (places b t m j x).Nonempty := ⟨_,(local_mem hi ht x).mpr he⟩
  have hc := (card_le_card (in_window (b:=b) (t:=t) (j:=j) hm x)).trans (window_card m j).le
  exact block_small hn (by omega) _

theorem sum_bound {b s G t m Q A : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (he' : ¬ 4 ∣ s)
    (hq : Q*Q ≤ b^m) (hm : 0 < m) (ht : blocks A*m ≤ t) (hl : 2*t ≤ rootLen b)
    (h₁ : phaseConstant^8*(t:ℝ) ≤ b) (h₂ : budget (blocks A)*t ≤ (b:ℝ))
    (h₃ : blocks A * exp 2 ≤ (b:ℝ))
    (P : Finset Pair) (hp : ∀ x ∈ P, valid b Q x) :
    ∑ x ∈ P, phaseMean b (gapFor b s G) (extraFor b s) x.1 x.2 t ≤ 1/(b:ℝ)^A := by
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 2 ≤ b := by omega
  have hT : 3 ≤ blocks A := by unfold blocks;omega
  have hmt := (Nat.mul_le_mul_right m hT).trans ht
  have hmb : 4*m ≤ b := by unfold rootLen at hl;omega
  have hj (j : ℕ) (h : j ∈ range (blocks A)) : (j+1)*m ≤ t :=
    (Nat.mul_le_mul_right m (mem_range.mp h)).trans ht
  let F := fun x : Pair => phaseMean b (gapFor b s G) (extraFor b s) x.1 x.2 t
  have main (x : Pair) (hx : x ∈ P) :
      F x ≤ ∑ j ∈ range (blocks A), score b t m j x^3*(1/(b:ℝ))^(A+1) := by
    have h := hp x hx
    have hu : Q ≤ Q*Q := Nat.le_mul_of_pos_left _ (h.1.trans_le (h.2.1.le.trans h.2.2.1))
    have hc := combined he hs hg he' h.1 h.2.1 h.2.2.2.1 (h.2.2.1.trans (hu.trans hq)) hmt hl h₁
    let I := support b x.1 x.2 t
    have hk : I.card ≤ t := (card_le_card (filter_subset _ _)).trans (card_range t).le
    have bk : budget (blocks A)*I.card ≤ (b:ℝ) :=
      (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hk) (by unfold budget loss;positivity)).trans h₂
    have hh := phase_prod (m:=m) (T:=blocks A) (by omega : 0 < b) I (label b x)
      (fun i _ => (code_range hb (h.1.trans h.2.1) x.1 i).1)
      (by unfold rootLen at hl;omega) bk hc
    obtain ⟨j,hj',hw⟩ := best_block I (label b x) (by omega : 0 < b)
      (by omega : 0 < blocks A) (r:=A+4) rfl hh
    have hn (i : ℕ) : 0 ≤ score b t m i x := wn _ _ _
    apply le_trans _ (single_le_sum (f:=fun i => score b t m i x^3*(1/(b:ℝ))^(A+1))
      (fun i _ => mul_nonneg (pow_nonneg (hn i) _) (by positivity)) hj')
    apply hw.trans
    change score b t m j x^(A+4) ≤ _
    rw [show A+4=3+(A+1) by omega,pow_add]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hn j)
      (score_cap hq hm hmb (hj j hj') h) _) (pow_nonneg (hn j) _)
  apply (sum_le_sum main).trans
  rw [sum_comm]
  apply le_trans (b:=∑ _j ∈ range (blocks A), exp 2*(1/(b:ℝ))^(A+1))
  · apply sum_le_sum;intro j h
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (score_sum hb hq hm hmb (hj j h) P hp) (by positivity)
  rw [sum_const,nsmul_eq_mul,card_range,← mul_assoc]
  apply (mul_le_mul_of_nonneg_right h₃ (by positivity : 0 ≤ (1/(b:ℝ))^(A+1))).trans
  rw [div_pow,one_pow,pow_succ]
  field_simp
  exact le_rfl
end Cost
end
end AuxNiceness.C3

/- ScaleE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real

def phases (b Q : ℕ) : Finset Pair :=
  ((range (Q+1)) ×ˢ range (Q+1)).filter fun x =>
    0 < x.1 ∧ x.1 < x.2 ∧ x.2.Coprime b ∧ x.2.Coprime x.1

theorem mem_phases {b Q : ℕ} {x : Pair} : x ∈ phases b Q ↔ valid b Q x := by
  simp only [phases, mem_filter, mem_product, mem_range, valid]
  grind

theorem identifies {s b Q C : ℕ} (he : b = 2^s) (hs : 0 < s)
    (hq : (Q:ℝ) ≤ exp (C*b)) : Q*Q ≤ b^(8*C*(b/s)) := by
  have h : exp (1/2) ≤ 2 := (exp_bound_div_one_sub_of_interval
    (by norm_num) (by norm_num)).trans (by norm_num)
  have hu : exp 1 ≤ 4 := by
    rw [show (1:ℝ)=1/2+1/2 by norm_num,exp_add]
    nlinarith [exp_pos (1/2)]
  have hq' : Q ≤ 4^(C*b) := by
    have hl : (Q:ℝ) ≤ (4:ℝ)^(C*b) := by
      apply hq.trans
      rw [← Nat.cast_mul, ← mul_one (((C*b:ℕ):ℝ)), exp_nat_mul]
      exact pow_le_pow_left₀ (exp_pos _).le hu _
    exact_mod_cast hl
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hd : 1 ≤ b/s := (Nat.le_div_iff_mul_le hs).mpr (by omega)
  have hh : b ≤ 2*(s*(b/s)) := by
    have := Nat.mul_le_mul_left s hd
    have := Nat.div_add_mod b s
    have := Nat.mod_lt b hs
    omega
  apply (Nat.mul_le_mul hq' hq').trans
  rw [← sq, show (4:ℕ)=2^2 by decide,← pow_mul,← pow_mul,
    show b^(8*C*(b/s)) = 2^(s*(8*C*(b/s))) by rw [pow_mul 2 s,← he]]
  apply Nat.pow_le_pow_right (by decide)
  calc
    _ = 4*(C*b) := by ring
    _ ≤ 4*(C*(2*(s*(b/s)))) := by gcongr
    _ = _ := by ring

theorem scaled {s b G t : ℕ} {D : ℝ} (hd : 0 ≤ D)
    (hs : 2*G*D ≤ (s:ℝ)) (ht : t ≤ 2*gapFor b s G) : D*t ≤ (b:ℝ) := by
  have ht' : (t:ℝ) ≤ 2*G*((b/s:ℕ):ℝ) := by
    unfold gapFor at ht
    rw [mul_assoc]
    exact_mod_cast ht
  calc
    _ ≤ D*(2*G*((b/s:ℕ):ℝ)) := by gcongr
    _ = 2*G*D*((b/s:ℕ):ℝ) := by ring
    _ ≤ s*((b/s:ℕ):ℝ) := by gcongr
    _ ≤ b := by exact_mod_cast Nat.mul_div_le b s

end Cost
end
end AuxNiceness.C3

/- UniformE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real

def total (b g v Q t : ℕ) :=
  ∑ x ∈ phases b Q, phaseMean b g v x.1 x.2 t

set_option linter.constructorNameAsVariable false in
theorem uniform {G A C : ℕ} (hg : 48000 ≤ G) (hc : 0 < C)
    (hx : 8*C*blocks A + 2000 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
    ∀ Q : ℕ, (Q:ℝ) ≤ exp (C*b) → ∀ t : ℕ,
    gapFor b s G - extraFor b s ≤ t → t ≤ 2*gapFor b s G →
    total b (gapFor b s G) (extraFor b s) Q t ≤ 1/(b:ℝ)^A := by
  obtain ⟨i,hi⟩ := exists_nat_gt (2*(G:ℝ)*phaseConstant^8)
  obtain ⟨j,hj⟩ := exists_nat_gt (2*(G:ℝ)*budget (blocks A))
  obtain ⟨k,hk⟩ := exists_nat_gt ((blocks A:ℝ)*exp 2)
  refine ⟨20*G+i+j+k,?_⟩
  intro s hs he' b he Q hQ t ht hu
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hp : 0 < s := by omega
  have hd : 1 ≤ b/s := (Nat.le_div_iff_mul_le hp).mpr (by omega)
  apply sum_bound he (by omega) hg he' (identifies he hp hQ) (by positivity)
    _ _ _ _ _ _ (fun _ h => mem_phases.mp h)
  · apply le_trans _ ht
    unfold gapFor extraFor
    have h := Nat.mul_le_mul_right (b/s) hx
    rw [add_mul,mul_comm (8*C) (blocks A),mul_assoc] at h
    omega
  · unfold rootLen
    unfold gapFor at hu
    have h := (Nat.mul_le_mul_right (b/s) (show 20*G ≤ s by omega)).trans (Nat.mul_div_le b s)
    rw [mul_assoc] at h
    omega
  · exact scaled (pow_nonneg (by linarith only [phase_constant_large]) _)
      (hi.le.trans (Nat.cast_le.mpr (by omega))) hu
  · exact scaled (by unfold budget loss;positivity)
      (hj.le.trans (Nat.cast_le.mpr (by omega))) hu
  · exact hk.le.trans (Nat.cast_le.mpr (by omega))

end Cost
end
end AuxNiceness.C3

/- CorrectionE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open InjectiveSample

def mass (b g v Q t n : ℕ) :=
  ∑ x ∈ phases b Q, rationalMean b x.1 x.2 t (freeDigits b g v n)

theorem average_eq (b g v Q t : ℕ) :
    total b g v Q t = (∑ n ∈ Jset b g v, mass b g v Q t n) / (Jset b g v).card := by
  unfold total phaseMean mass
  simp only [div_eq_mul_inv,← sum_mul]
  rw [sum_comm]

theorem average_bound {b g v Q t : ℕ} {r : ℝ} (h : total b g v Q t ≤ r) :
    (∑ n ∈ Jset b g v, mass b g v Q t n) ≤ r*(Jset b g v).card := by
  rw [average_eq] at h
  by_cases he : Jset b g v = ∅
  · simp [he]
  exact (div_le_iff₀ (by exact_mod_cast card_pos.mpr (nonempty_iff_ne_empty.mpr he) :
    (0:ℝ) < (Jset b g v).card)).mp h

def coeff (b t : ℕ) (D : Finset ℕ) (x : Pair) :=
  (∑ y ∈ range (b^t), (test D (lowDigits b y t):ℂ) * rootZ x.2 ^ (x.1*y)) /
    (D.card.descFactorial t : ℂ)

def correction (b g v Q t n M : ℕ) :=
  (∑ x ∈ phases b Q, point x.2 (x.1*M) *
    (starRingEnd ℂ) (coeff b t (freeDigits b g v n) x)).re

theorem correction_bound (b g v Q t n M : ℕ) :
    |correction b g v Q t n M| ≤ mass b g v Q t n := by
  unfold correction mass
  apply (Complex.abs_re_le_norm _).trans
  apply (norm_sum_le _ _).trans
  apply sum_le_sum
  intro x _
  rw [norm_mul, point_unit, one_mul]
  rw [Complex.norm_conj]
  simp [coeff,rationalMean]

def middle (b g v n : ℕ) :=
  n^2 / b^(rootLen b-(g-v)) % b^(2*(g-v))

def lam (b g v Q : ℕ) := mass b g v Q (2*(g-v))
def remTerm (b g v Q n : ℕ) :=
  correction b g v Q (2*(g-v)) n (middle b g v n)

end Cost
end
end AuxNiceness.C3

/- BridgeE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open Real

def cutoff (b D : ℕ) := 2*⌊exp (24*(D:ℝ)*b)⌋₊

theorem cutoff_bound {b : ℕ} (hb : 1 ≤ b) (D : ℕ) :
    (cutoff b D:ℝ) ≤ exp (((24*D+1:ℕ):ℝ)*b) := by
  unfold cutoff
  push_cast
  rw [add_mul,one_mul,exp_add,mul_comm]
  have h : (1:ℝ) ≤ b := by exact_mod_cast hb
  exact mul_le_mul (Nat.floor_le (exp_pos _).le)
    (by linarith only [h,add_one_le_exp (b:ℝ)]) (by norm_num) (exp_pos _).le

def Arithmetic (b g v Q : ℕ) : Prop :=
  ((∑ n ∈ Jset b g v, projected (squareP b g v) (lam b g v Q n)
      (remTerm b g v Q n)) - err b ≤ ((X₁set b g).card:ℝ)) ∧
  cubeP b g * (X₁set b g).card - err b ≤ ((Xset b).card:ℝ)

theorem assemble {b g v Q : ℕ} (H : GuardBounds b g v)
    (h : (∑ n ∈ Jset b g v, lam b g v Q n) ≤ 1/(b:ℝ)^2*(Jset b g v).card)
    (a : Arithmetic b g v Q) :
    Comparisons b g v (lam b g v Q) (remTerm b g v Q) := by
  refine ⟨H.gap,H.opening,fun n _ => correction_bound _ _ _ _ _ _ _,h.trans ?_,a.1,a.2⟩
  have hb : (18:ℝ) ≤ b := by exact_mod_cast H.base
  have hl : 1/(b:ℝ)^2 ≤ 1/16 := by
    apply one_div_le_one_div_of_le (by norm_num)
    nlinarith
  exact (mul_le_mul_of_nonneg_right hl (Nat.cast_nonneg _)).trans_eq (by ring)

def ready (b g v Q : ℕ) : Prop :=
  (∑ n ∈ Jset b g v, lam b g v Q n) ≤ 1/(b:ℝ)^2*(Jset b g v).card ∧
  total b g v Q (2*g) ≤ 1/(b:ℝ)^2 ∧
  (Arithmetic b g v Q → Comparisons b g v (lam b g v Q) (remTerm b g v Q))

theorem section_five {G D : ℕ} (hg : 48000 ≤ G)
    (hx : 8*(24*D+1)*blocks 2 + 2000 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      ready b (gapFor b s G) (extraFor b s) (cutoff b D) := by
  obtain ⟨i,hi⟩ := uniform hg (by omega) hx
  refine ⟨i+10*G,?_⟩
  intro s hs ha b he
  have H := guard_bounds he (by omega) hg ha
  have h := hi s (by omega) ha b he _ (cutoff_bound (by have := H.base;omega) D)
  have hm := average_bound (h (2*(gapFor b s G-extraFor b s)) (by omega) (by omega))
  exact ⟨hm,h _ (by omega) le_rfl,assemble H hm⟩

end Cost
end
end AuxNiceness.C3

/- ProjectE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open InjectiveSample
local notation "cj" => starRingEnd ℂ

def component (U : ℕ) (w F : ℕ → ℂ) (m : ℕ) :=
  w m * (∑ y ∈ range U, F y * cj (w y)) / U

theorem adjoint (U : ℕ) (w F H : ℕ → ℂ) :
    ∑ m ∈ range U, component U w F m * cj (H m) =
    ∑ m ∈ range U, F m * cj (component U w H m) := by
  simp only [component,map_inv₀,map_mul,map_sum,starRingEnd_self_apply,map_natCast,
    div_eq_mul_inv]
  simp only [mul_sum,sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  ring

def character (x : Pair) (y : ℕ) := point x.2 (x.1*y)
def project (b Q U : ℕ) (F : ℕ → ℂ) (M : ℕ) :=
  component U (fun _ => 1) F M +
    ∑ x ∈ phases b Q, component U (character x) F M

theorem project_adjoint (b Q U : ℕ) (F H : ℕ → ℂ) :
    ∑ m ∈ range U, project b Q U F m * cj (H m) =
    ∑ m ∈ range U, F m * cj (project b Q U H m) := by
  simp only [project,add_mul,map_add,map_sum,mul_add,sum_add_distrib,sum_mul,mul_sum]
  rw [adjoint,sum_comm (s:=range U) (t:=phases b Q),sum_comm (s:=range U) (t:=phases b Q)]
  congr 1
  exact sum_congr rfl fun x _ => adjoint U (character x) F H

def row (b t : ℕ) (D : Finset ℕ) (y : ℕ) : ℂ := test D (lowDigits b y t)

theorem main_component {b : ℕ} (hb : 0 < b) (t M : ℕ) {D : Finset ℕ}
    (hd : D ⊆ range b) :
    component (b^t) (fun _ => 1) (row b t D) M = (fill b D.card t : ℂ) := by
  have h := (digit_enumerate hb t (test D)).trans (count_words b t D hd)
  simp only [component,map_one,mul_one,one_mul,row,fill]
  push_cast
  rw [← h]
  push_cast
  rfl

theorem other_component {b t : ℕ} (M : ℕ) {D : Finset ℕ}
    (ht : t ≤ D.card) (x : Pair) :
    component (b^t) (character x) (row b t D) M =
    (fill b D.card t : ℂ) * (character x M * cj (coeff b t D x)) := by
  have hn : (D.card.descFactorial t : ℂ) ≠ 0 :=
    by exact_mod_cast (Nat.descFactorial_pos.mpr ht).ne'
  simp only [component,character,point,row,fill,coeff,map_div₀,map_sum,map_mul,map_natCast]
  push_cast
  rw [div_mul_eq_mul_div,← mul_div_assoc,← mul_div_assoc]
  field_simp

end Cost
end
end AuxNiceness.C3

/- TailE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode
open InjectiveSample
def tailSum (b g v Q t n M : ℕ) :=
  (∑ x ∈ phases b Q, point x.2 (x.1*M) *
    (starRingEnd ℂ) (coeff b t (freeDigits b g v n) x))

theorem tail_bound (b g v Q t n M : ℕ) :
    ‖tailSum b g v Q t n M‖ ≤ mass b g v Q t n := by
  unfold tailSum mass
  apply (norm_sum_le _ _).trans
  apply sum_le_sum
  intro x _
  rw [norm_mul, point_unit, one_mul]
  rw [Complex.norm_conj]
  simp [coeff,rationalMean]

end Cost
end
end AuxNiceness.C3

/- TruncateE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open PhaseCode

def clipped (b g v Q n : ℕ) : ℕ → ℂ :=
  if squareP b g v * lam b g v Q n ≤ 1 then
    row b (2*(g-v)) (freeDigits b g v n) else fun _ => 0

theorem project_row {b g v n : ℕ} (H : GuardBounds b g v) (hn : n ∈ Jset b g v)
    (Q M : ℕ) :
    project b Q (b^(2*(g-v))) (row b (2*(g-v)) (freeDigits b g v n)) M =
    (squareP b g v:ℂ) * (1 + tailSum b g v Q (2*(g-v)) n M) := by
  have hs : freeDigits b g v n ⊆ range b := sdiff_subset
  have ht : 2*(g-v) ≤ (freeDigits b g v n).card := by
    rw [H.free_count hn];unfold freeSize;omega
  have he : fill b (freeDigits b g v n).card (2*(g-v)) = squareP b g v := by
    rw [H.free_count hn];rfl
  unfold project
  rw [main_component (by have := H.base;omega) _ _ hs]
  simp only [other_component M ht,he,← mul_sum,mul_add,mul_one]
  rfl

theorem clipped_bound {b g v n : ℕ} (H : GuardBounds b g v) (hn : n ∈ Jset b g v)
    (Q M : ℕ) :
    ‖project b Q (b^(2*(g-v))) (clipped b g v Q n) M‖ ≤ 2 := by
  unfold clipped
  split
  next h =>
    have hp : 0 ≤ squareP b g v := fill_nonneg _ _ _
    rw [project_row H hn,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg hp]
    apply (mul_le_mul_of_nonneg_left (norm_add_le _ _) hp).trans
    rw [norm_one,mul_add,mul_one]
    have he := mul_le_mul_of_nonneg_left (tail_bound b g v Q (2*(g-v)) n M) hp
    have hl := he.trans h
    linarith only [hl,(stage_limits (v:=v) H.base H.gap).1]
  next => simp [project,component]

theorem projected_eq {b g v n : ℕ} (H : GuardBounds b g v) (hn : n ∈ Jset b g v)
    (Q : ℕ) :
    (project b Q (b^(2*(g-v))) (clipped b g v Q n) (middle b g v n)).re =
    projected (squareP b g v) (lam b g v Q n) (remTerm b g v Q n) := by
  unfold clipped projected
  split
  · rw [project_row H hn]
    simp only [Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,Complex.add_re,
      Complex.one_re,zero_mul,sub_zero]
    rfl
  · simp [project,component]

end Cost
end
end AuxNiceness.C3

/- FinishE -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost

theorem clipped_unit (b g v Q n y : ℕ) :
    ‖clipped b g v Q n y‖ ≤ 1 := by
  unfold clipped
  split
  · unfold row test
    split <;> simp
  · simp

theorem arithmetic_iff {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ) :
    Arithmetic b g v Q ↔
    ((∑ n ∈ Jset b g v, (project b Q (b^(2*(g-v))) (clipped b g v Q n)
      (middle b g v n)).re) - err b ≤ ((X₁set b g).card:ℝ)) ∧
    cubeP b g * (X₁set b g).card - err b ≤ ((Xset b).card:ℝ) := by
  rw [sum_congr (s₁:=Jset b g v) rfl (fun n hn => projected_eq H hn Q)]
  rfl

end Cost
end
end AuxNiceness.C3



























































