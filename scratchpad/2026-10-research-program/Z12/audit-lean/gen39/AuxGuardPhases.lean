import AuxParameters

/- Words4 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
theorem all_digits {b : ℕ} (hb : 1 < b) (x : ℕ) :
    Nat.digits b x = lowDigits b x (len b x) := by
  induction x using Nat.strong_induction_on with
  | ind x ih =>
    by_cases h : x = 0
    · simp [h,len,lowDigits]
    have ht := ih (x/b) (Nat.div_lt_self (by omega) hb)
    have he : len b x = 1 + len b (x/b) := by
      rw [len,Nat.digits_eq_cons_digits_div hb h,List.length_cons,len,Nat.add_comm]
    rw [he,low_cat,Nat.digits_eq_cons_digits_div hb h,pow_one,← ht]
    simp [lowDigits,dig]

theorem low_take {n k : ℕ} (b x : ℕ) (h : k ≤ n) :
    (lowDigits b x n).take k = lowDigits b x k := by
  simp only [lowDigits,← List.map_take,List.take_range,min_eq_left h]

theorem low_drop {n k : ℕ} (b x : ℕ) (h : k ≤ n) :
    (lowDigits b x n).drop k = lowDigits b (x/b^k) (n-k) := by
  conv => lhs; rw [← Nat.add_sub_of_le h,low_cat]
  simp [lowDigits]

theorem high_drop {b n g : ℕ} (h : 2*rootLen b+g ≤ len b (n^3)) :
    (high b n).drop g =
      lowDigits b (n^3/b^(2*rootLen b+g)) (len b (n^3)-(2*rootLen b+g)) := by
  have e : high b n = lowDigits b (n^3/b^(2*rootLen b)) (len b (n^3)-2*rootLen b) := by
    unfold high lowDigits
    rw [List.map_map]
    apply List.map_congr_left
    intro i _
    simp [dig,pow_add,Nat.div_div_eq_div_mul]
  rw [e,low_drop _ _ (by omega),Nat.div_div_eq_div_mul,← pow_add,Nat.sub_sub]

theorem guard_words {b n g v : ℕ} (hb : 18 ≤ b) (hn : n ∈ A b)
    (hg : g+3 ≤ rootLen b) (hv : v ≤ g) :
    ((partialPair b (len b (n^2)-(rootLen b+g-v)) (len b (n^3)-(2*rootLen b+g))
      (n^2/b^(rootLen b+g-v),n^3/b^(2*rootLen b+g))) ++
      partialPair b (rootLen b-g+v) (rootLen b-g) (n^2,n^3)).Perm (guards b n g v) := by
  obtain ⟨_,hs,hc⟩ := lengths (by omega) hn
  unfold guards rest
  rw [all_digits (by omega),low_take _ _ (by omega),low_drop _ _ (by omega),
    high_drop (by omega),show low b n = lowDigits b (n^3) (rootLen b) from rfl,
    low_take _ _ (by omega),show rootLen b-(g-v)=rootLen b-g+v by omega,
    show rootLen b+(g-v)=rootLen b+g-v by omega]
  apply List.perm_append_comm.trans
  simp only [partialPair,List.append_assoc]
  apply List.Perm.append_left
  exact List.perm_append_comm_assoc _ _ _
end
end AuxNiceness.C3

/- Fibers4 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
structure Cover (b : ℕ) (B : ℕ → LegalBand) : Prop where
  bands : ∀ a ∈ allowedClasses b, (B a).b=b ∧ (B a).L=rootLen b ∧ (B a).s₂=sqLength b ∧
    (B a).s₃=cuLength b ∧ (B a).step=b-1 ∧ (B a).off=a ∧ (B a).CompleteBand
  roots : ∀ n, n ∈ A b ↔ ∃ a ∈ allowedClasses b, ∃ i ∈ (B a).indices, (B a).root i=n

namespace Cover
variable {b : ℕ} {B : ℕ → LegalBand} (c : Cover b B)
include c

theorem residue {a : ℕ} (ha : a ∈ allowedClasses b) (i : ℕ) :
    (B a).root i % (b-1) = a := by
  obtain ⟨_,_,_,_,h,o,_⟩ := c.bands a ha
  rw [LegalBand.root,h,o,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (mem_range.mp (mem_filter.mp ha).1)]

theorem total (f : ℕ → ℝ) :
    (∑ a ∈ allowedClasses b, ∑ i ∈ (B a).indices, f ((B a).root i)) = ∑ n ∈ A b, f n := by
  have hm : ∀ n ∈ A b, n%(b-1) ∈ allowedClasses b := by
    intro n hn
    obtain ⟨a,ha,i,_,rfl⟩ := (c.roots n).mp hn
    rwa [c.residue ha]
  rw [← sum_fiberwise_of_maps_to (g:=fun n => n%(b-1)) hm f]
  apply sum_congr rfl
  intro a ha
  apply sum_bij (fun i _ => (B a).root i)
  · intro i hi
    exact mem_filter.mpr ⟨(c.roots _).mpr ⟨a,ha,i,hi,rfl⟩,c.residue ha i⟩
  · intro i _ j _ h
    exact le_antisymm ((B a).root_order.mp h.le) ((B a).root_order.mp h.ge)
  · intro n hn
    obtain ⟨hn,e⟩ := mem_filter.mp hn
    obtain ⟨r,hr,i,hi,rfl⟩ := (c.roots n).mp hn
    change (B r).root i % (b-1) = a at e
    rw [c.residue hr] at e
    subst r
    exact ⟨i,hi,rfl⟩
  · intros;rfl

theorem size :
    (∑ a ∈ allowedClasses b, ((B a).indices.card:ℝ)) = (A b).card := by
  simpa using c.total (fun _ => 1)

theorem digits_at {a i : ℕ} (hb : 18 ≤ b) (ha : a ∈ allowedClasses b)
    (hi : i ∈ (B a).indices) :
    len b ((B a).root i ^ 2) = (B a).s₂ ∧ len b ((B a).root i ^ 3) = (B a).s₃ := by
  obtain ⟨e,l,_,_,_,_,p⟩ := c.bands a ha
  have hn := (c.roots _).mpr ⟨a,ha,i,hi,rfl⟩
  have z := (p i).mp hi
  rw [e] at z
  have h := (lengths (by omega) hn).1
  have h₂ := digits_short (by omega : 1 < b) z.2.1
  have h₃ := digits_short (by omega : 1 < b) z.2.2.2
  have ht : (B a).s₂+(B a).s₃=b := by
    obtain ⟨_,_,a₁,a₂,_⟩ := c.bands a ha
    rw [a₁,a₂];unfold cuLength sqLength rootLen;omega
  omega
end Cover
end
end AuxNiceness.C3

/- Mean4 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
def tested (b g v : ℕ) := b-(rootLen b+2*g+2*(g-v))

theorem LegalBand.weighted (T : LegalBand) {g v : ℕ} (D : Finset ℕ)
    (hc : T.step=T.b-1) (hl : T.s₂+T.s₃=T.b) (hg : g+3 ≤ T.L) (hv : v ≤ g) :
    (T.indices.card:ℝ) * T.conditioned g v D =
    (∑ i ∈ T.indices, pass (range T.b \ D) ((T.sieve g v D).upper (T.root i) ++
      partialPair T.b (T.L-g+v) (T.L-g) ((T.root i)^2,(T.root i)^3))) /
      fill T.b (range T.b \ D).card (T.b-(T.L+2*g+2*(g-v))) := by
  let S := T.sieve g v D
  have ha : S.a+(T.L-g+v)+(T.L-g) = T.b-(T.L+2*g+2*(g-v)) := by
    change T.s₂-(T.L+g-v)+(T.s₃-(2*T.L+g))+(T.L-g+v)+(T.L-g) = _
    have := T.h₂';have := T.h₃';omega
  have hsum := T.class_sum hc (fun n => pass (range T.b \ D) (S.upper n ++
      partialPair T.b (T.L-g+v) (T.L-g) (n^2,n^3)))
  have hm : S.massAt (T.L-g+v) (T.L-g) =
      (∑ i ∈ T.indices, pass (range T.b \ D) (S.upper (T.root i) ++
      partialPair T.b (T.L-g+v) (T.L-g) ((T.root i)^2,(T.root i)^3))) / (T.b:ℝ)^T.L := by
    rw [← hsum];rfl
  have hb := T.hb
  rw [conditioned,mul_div_cancel₀ _ T.card_pos.ne']
  change S.ratio _ _ * _ = _
  rw [Sieve.ratio,ha,hm,div_right_comm,div_mul_cancel₀ _ (by positivity : (T.b:ℝ)^T.L ≠ 0)]
  rfl

theorem Cover.mean {b g v : ℕ} {B : ℕ → LegalBand} (c : Cover b B)
    (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) (hv : v ≤ g) (D : Finset ℕ) :
    classMean (allowedClasses b) B g v D =
    (∑ n ∈ A b, pass (range b \ D) (guards b n g v)) /
      fill b (range b \ D).card (tested b g v) / (A b).card := by
  rw [classMean,c.size,← c.total (fun n => pass (range b \ D) (guards b n g v))]
  have sd (s : Finset ℕ) (f : ℕ → ℝ) (x : ℝ) : (∑ a ∈ s, f a) / x = ∑ a ∈ s, f a / x := by simp only [div_eq_mul_inv,sum_mul]
  rw [sd _ _ (fill b _ _)]
  congr 1
  apply sum_congr rfl
  intro a ha
  obtain ⟨e,l,t,u,hc,_,_⟩ := c.bands a ha
  have hl : (B a).s₂+(B a).s₃=(B a).b := by
    rw [e,t,u];unfold cuLength sqLength rootLen;omega
  rw [(B a).weighted D (by rw [hc,e]) hl (by omega) hv,e,l]
  unfold tested
  congr 1
  apply sum_congr rfl
  intro i hi
  apply pass_perm
  have hn := (c.roots _).mpr ⟨a,ha,i,hi,rfl⟩
  have hw := guard_words hb hn hg hv
  obtain ⟨h₂,h₃⟩ := c.digits_at hb ha hi
  rw [h₂,h₃] at hw
  simp only [LegalBand.sieve,Sieve.upper,exteriorSieve,e,l]
  exact hw
end
end AuxNiceness.C3

/- Counts4 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
def kept (b g v : ℕ) (U : Finset ℕ) :=
  avoiding b (Jset b g v) (fun n => guards b n g v) U

theorem guard_valid {b g v n : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b)
    (hn : n ∈ A b) : (guards b n g v).toFinset ⊆ range b := by
  intro d hd
  apply exterior_valid (by omega : 1 < b) (n:=n)
  rw [List.mem_toFinset,(cube_perm g hb hn).mem_iff]
  apply List.mem_append.mpr
  left
  rw [(square_perm v hg).mem_iff]
  exact List.mem_append.mpr (Or.inl (List.mem_toFinset.mp hd))

theorem swap_avoid {b : ℕ} {U W : Finset ℕ} (hu : U ⊆ range b) (hw : W ⊆ range b) :
    W ⊆ range b \ U ↔ U ⊆ range b \ W := by
  constructor
  · intro h x hx
    exact mem_sdiff.mpr ⟨hu hx,fun e => (mem_sdiff.mp (h e)).2 hx⟩
  · intro h x hx
    exact mem_sdiff.mpr ⟨hw hx,fun e => (mem_sdiff.mp (h e)).2 hx⟩

theorem guard_sum {b g v : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b)
    {U : Finset ℕ} (hu : U ⊆ range b) :
    (∑ n ∈ A b, pass (range b \ U) (guards b n g v)) = ((kept b g v U).card:ℝ) := by
  unfold kept avoiding Jset
  rw [filter_filter,← sum_boole]
  apply sum_congr rfl
  intro n hn
  simp only [pass,test,unused,swap_avoid hu (guard_valid hb hg hn),Nat.cast_ite,
    Nat.cast_one,Nat.cast_zero]
  congr 1

theorem Cover.count {b g v : ℕ} {B : ℕ → LegalBand} (c : Cover b B)
    (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) (hv : v ≤ g)
    {U : Finset ℕ} (hu : U ⊆ range b) :
    classMean (allowedClasses b) B g v U =
    (kept b g v U).card / fill b (b-U.card) (tested b g v) / (A b).card := by
  rw [c.mean hb hg hv,guard_sum hb hg hu,card_sdiff_of_subset hu,card_range]

theorem Cover.positive {b : ℕ} {B : ℕ → LegalBand} (c : Cover b B)
    (h : (allowedClasses b).Nonempty) : (0:ℝ) < (A b).card := by
  rw [← c.size]
  exact sum_pos (fun a _ => (B a).card_pos) h

theorem kept_empty (b g v : ℕ) : kept b g v ∅ = Jset b g v := by
  simp [kept,avoiding]
end
end AuxNiceness.C3

/- Opening4 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
def guardConstant : ℝ := 20^9984+classCost

theorem constant_nonneg : 0 ≤ guardConstant := by
  unfold guardConstant classCost
  positivity

structure GuardBounds (b g v : ℕ) : Prop where
  base : 18 ≤ b
  gap : g+3 ≤ rootLen b
  shift : v ≤ g
  population : (0:ℝ) < (A b).card
  opening : 15/16 * initial b g v * (A b).card ≤ ((Jset b g v).card:ℝ)
  avoid : ∀ U ⊆ range b, 20*U.card ≤ b →
    ((kept b g v U).card:ℝ) ≤ guardConstant * fill b (b-U.card) (tested b g v) * (A b).card

theorem guard_bounds {b s G : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (he' : ¬ 4 ∣ s) :
    GuardBounds b (gapFor b s G) (extraFor b s) := by
  obtain ⟨B,h₁,h₂,lo,hi⟩ := canonical_estimates he hs hg he'
  have c : Cover b B := ⟨h₁,h₂⟩
  have hp := c.positive (allowed_nonempty he (by omega))
  have h : s < b := by rw [he];exact Nat.lt_two_pow_self
  have hb : 18 ≤ b := by omega
  obtain ⟨hw,hw'⟩ := parameter_room he hs hg
  let g := gapFor b s G
  let v := extraFor b s
  have hwidth : g+3 ≤ rootLen b := by
    change 2*g ≤ rootLen b at hw'
    unfold rootLen at *;omega
  have hv : v ≤ g := Nat.mul_le_mul_right _ (by omega : 2000 ≤ G)
  refine ⟨hb,hwidth,hv,hp,?_,?_⟩
  · rw [c.count hb hwidth hv (empty_subset _),kept_empty,card_empty,Nat.sub_zero,
      le_div_iff₀ hp,le_div_iff₀ (fill_positive (by omega : 0 < b) (show tested b g v ≤ b from Nat.sub_le b _))] at lo
    rw [mul_right_comm] at lo
    exact lo
  · intro U hu hu'
    have hd : tested b g v ≤ b-U.card := by unfold tested rootLen;omega
    have hz := hi U hu'
    rw [c.count hb hwidth hv hu,div_le_iff₀ hp,div_le_iff₀ (fill_positive (by omega : 0 < b) hd),
      mul_right_comm] at hz
    exact hz

namespace GuardBounds
variable {b g v : ℕ} (H : GuardBounds b g v)
include H
theorem positive : (0:ℝ) < (Jset b g v).card := by
  have hp := H.population
  have hb := H.base
  have hi : 0 < initial b g v := fill_positive (by omega) (Nat.sub_le b _)
  exact lt_of_lt_of_le (by positivity) H.opening

theorem subset_bound (U : Finset ℕ) (hu : U ⊆ range b) (hs : 20*U.card ≤ b) :
    ((kept b g v U).card:ℝ) ≤
      2*guardConstant*inclusion b (rootLen b+2*g+2*(g-v)) U.card*(Jset b g v).card := by
  apply guard_inclusion U H.gap (by unfold rootLen;omega) constant_nonneg _ (H.avoid U hu hs)
  have h : 0 ≤ initial b g v * (A b).card :=
    mul_nonneg (fill_nonneg _ _ _) H.population.le
  linarith only [H.opening,h]
end GuardBounds
end
end AuxNiceness.C3

/- Alphabet4 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real
def freeSize (b g v : ℕ) := rootLen b+2*g+2*(g-v)
def freeDigits (b g v n : ℕ) := unused b (guards b n g v)

namespace GuardBounds
variable {b g v : ℕ} (H : GuardBounds b g v)
include H
theorem free_count {n : ℕ} (hn : n ∈ Jset b g v) :
    (freeDigits b g v n).card = freeSize b g v := by
  obtain ⟨ha,hd⟩ := mem_filter.mp hn
  have hh := (exterior_lengths (v:=v) H.base ha H.gap).2.2
  unfold freeDigits unused freeSize
  rw [card_sdiff_of_subset (guard_valid H.base H.gap ha),card_range,List.toFinset_card_of_nodup hd]
  omega

theorem inclusion_probability {U : Finset ℕ} (hu : U ⊆ range b) (hs : 20*U.card ≤ b) :
    ((kept b g v U).card:ℝ) / (Jset b g v).card ≤
      2*guardConstant*inclusion b (freeSize b g v) U.card :=
  (div_le_iff₀ H.positive).mpr (H.subset_bound U hu hs)

theorem digit_tail {r : ℝ} (x : ℕ → ℝ) (hx : ∀ d ∈ range b, 0 ≤ x d ∧ x d ≤ r)
    (hr : r ≤ 1) (t : ℝ) :
    (((Jset b g v).filter (fun n => ((freeSize b g v:ℝ)/b)*(∑ d ∈ range b, x d) + t ≤
      ∑ d ∈ freeDigits b g v n, x d)).card:ℝ) / (Jset b g v).card ≤
      2*guardConstant*exp (freeSize b g v*r^2-t) + exp (4*r*b-t)/2^(b/20) := by
  have hb := H.base
  have hg := H.gap
  rw [div_le_iff₀ H.positive,mul_comm (_ + _)]
  apply single_tail (w:=fun n => guards b n g v) (mul_nonneg (by norm_num) constant_nonneg)
    (by omega) (by unfold freeSize rootLen;unfold rootLen at hg;omega) _ x hx hr
  intro U hu hs
  exact H.subset_bound U hu (by omega)
end GuardBounds
end
end AuxNiceness.C3

/- Center5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace PhaseCode
def residue (b p q j : ℕ) := (b^j*p)%q
def carry (b p q j : ℕ) : ℤ := if 2*residue b p q j < q then 0 else 1
def centered (b p q j : ℕ) : ℤ := residue b p q j - (q:ℤ)*carry b p q j
def symbol (b p q j : ℕ) : ℤ :=
  ((b*residue b p q j/q:ℕ):ℤ) - (b:ℤ)*carry b p q j + carry b p q (j+1)

theorem centered_bounds {q : ℕ} (hq : 0 < q) (b p j : ℕ) :
    -(q:ℤ) ≤ 2*centered b p q j ∧ 2*centered b p q j < q := by
  have h : residue b p q j < q := Nat.mod_lt _ hq
  unfold centered carry
  split <;> simp only [mul_zero,mul_one] <;> omega

theorem recurrence (b p q j : ℕ) :
    (b:ℤ)*centered b p q j = q*symbol b p q j + centered b p q (j+1) := by
  have he : residue b p q (j+1) = b*residue b p q j%q := by
    unfold residue
    rw [pow_succ',mul_assoc,Nat.mul_mod_mod]
  have h : (residue b p q (j+1):ℤ)+q*((b*residue b p q j/q:ℕ):ℤ) = b*(residue b p q j:ℤ) := by
    exact_mod_cast he.symm ▸ Nat.mod_add_div (b*residue b p q j) q
  unfold centered symbol
  linarith only [h]

theorem symbol_bound {q : ℕ} (hq : 0 < q) (b p j : ℕ) :
    2*|symbol b p q j| ≤ (b:ℤ)+1 := by
  have h := centered_bounds hq b p j
  have k := centered_bounds hq b p (j+1)
  have r := recurrence b p q j
  have hu := mul_le_mul_of_nonneg_left h.2.le (by positivity : (0:ℤ) ≤ b)
  have hl := mul_le_mul_of_nonneg_left h.1 (by positivity : (0:ℤ) ≤ b)
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℤ) < q)
  rcases le_total 0 (symbol b p q j) with e|e
  · rw [abs_of_nonneg e];linarith only [hu,r,k.1]
  · rw [abs_of_nonpos e];linarith only [hl,r,k.2]

def delta (b p q r t j : ℕ) : ℤ :=
  (t:ℤ)*centered b p q j - (q:ℤ)*centered b r t j

theorem delta_bound {q t : ℕ} (hq : 0 < q) (ht : 0 < t) (b p r j : ℕ) :
    |delta b p q r t j| < (q:ℤ)*t := by
  have h := centered_bounds hq b p j
  have k := centered_bounds ht b r j
  have a := mul_le_mul_of_nonneg_left h.1 (by positivity : (0:ℤ) ≤ t)
  have c := mul_lt_mul_of_pos_left h.2 (by positivity : (0:ℤ) < t)
  have d := mul_le_mul_of_nonneg_left k.1 (by positivity : (0:ℤ) ≤ q)
  have e := mul_lt_mul_of_pos_left k.2 (by positivity : (0:ℤ) < q)
  unfold delta
  rw [abs_lt];constructor <;> linarith only [a,c,d,e]
end PhaseCode
end
end AuxNiceness.C3

/- Identify5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace PhaseCode
theorem unroll {b p q r t j k : ℕ}
    (h : ∀ i < k, symbol b p q (j+i) = symbol b r t (j+i)) :
    delta b p q r t (j+k) = (b:ℤ)^k * delta b p q r t j := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hh := ih (fun i hi => h i (by omega))
    rw [pow_succ',mul_assoc,← hh,Nat.add_succ]
    have u := congrArg (fun x : ℤ => (t:ℤ)*x) (recurrence b p q (j+k))
    have v := congrArg (fun x : ℤ => (q:ℤ)*x) (recurrence b r t (j+k))
    rw [h k (by omega)] at u
    unfold delta
    linarith only [u,v]

theorem block_delta {b p q r t j k : ℕ} (hq : 0 < q) (ht : 0 < t) (hk : q*t ≤ b^k)
    (h : ∀ i < k, symbol b p q (j+i) = symbol b r t (j+i)) :
    delta b p q r t j = 0 := by
  have hu := delta_bound hq ht b p r (j+k)
  rw [unroll h,abs_mul,abs_of_nonneg (by positivity : (0:ℤ) ≤ (b:ℤ)^k)] at hu
  by_contra he
  have hx : (q:ℤ)*t ≤ (b:ℤ)^k := by exact_mod_cast hk
  exact hu.not_ge (hx.trans (le_mul_of_one_le_right (by positivity) (Int.one_le_abs he)))

theorem recover {b p q r t j : ℕ} (hp : p < q) (hr : r < t)
    (hc : q.Coprime b) (hd : t.Coprime b) (hz : delta b p q r t j = 0) :
    p*t = r*q := by
  have hx : residue b p q j*t ≡ residue b r t j*q [MOD q*t] := by
    rw [Nat.modEq_iff_dvd]
    refine ⟨carry b r t j - carry b p q j,?_⟩
    push_cast
    unfold delta centered at hz
    linarith only [hz]
  have h₁ : residue b p q j ≡ b^j*p [MOD q] := Nat.mod_mod _ _
  have h₂ : residue b r t j ≡ b^j*r [MOD t] := Nat.mod_mod _ _
  have hy := h₂.mul_right' q
  rw [mul_comm t q] at hy
  have hu := ((h₁.mul_right' t).symm.trans hx).trans hy
  rw [mul_assoc,mul_assoc] at hu
  have hv := Nat.ModEq.cancel_left_of_coprime ((hc.mul_left hd).pow_right j) hu
  exact hv.eq_of_lt_of_lt (Nat.mul_lt_mul_of_pos_right hp (by omega))
    ((Nat.mul_lt_mul_of_pos_right hr (by omega)).trans_eq (mul_comm t q))

theorem identify {b p q r t j k : ℕ} (hp : p < q) (hr : r < t)
    (hc : q.Coprime b) (hd : t.Coprime b) (h₁ : q.Coprime p) (h₂ : t.Coprime r)
    (hk : q*t ≤ b^k) (h : ∀ i < k, symbol b p q (j+i) = symbol b r t (j+i)) :
    p=r ∧ q=t := by
  have he := recover hp hr hc hd (block_delta (by omega) (by omega) hk h)
  have hq : q ∣ t := h₁.dvd_of_dvd_mul_left (he.symm ▸ dvd_mul_left q r)
  have ht : t ∣ q := h₂.dvd_of_dvd_mul_left (he ▸ dvd_mul_left t p)
  have eq := Nat.dvd_antisymm hq ht
  subst t
  exact ⟨Nat.eq_of_mul_eq_mul_right (by omega) he,rfl⟩
end PhaseCode
end
end AuxNiceness.C3

/- Blocks5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace PhaseCode
theorem nonzero_block {b p q k : ℕ} (hp : 0 < p) (hpq : p < q)
    (hc : q.Coprime b) (hk : q ≤ b^k) (j : ℕ) :
    ∃ i < k, symbol b p q (j+i) ≠ 0 := by
  by_contra! h
  have hz : ∀ i < k, symbol b p q (j+i) = symbol b 0 1 (j+i) := by
    intro i hi
    rw [h i hi];simp [symbol,carry,residue]
  have he := recover hpq (by decide : 0 < 1) hc (by simp)
    (block_delta (by omega) (by decide) (by simpa using hk : q*1 ≤ b^k) hz)
  omega

def support (b p q t : ℕ) := (range t).filter fun j => symbol b p q j ≠ 0

theorem support_lower {b p q k t m : ℕ} (hp : 0 < p) (hpq : p < q)
    (hc : q.Coprime b) (hk : q ≤ b^k) (hm : m*k ≤ t) :
    m ≤ (support b p q t).card := by
  choose f hf hg using nonzero_block hp hpq hc hk
  let F := fun a => a*k+f (a*k)
  have lo (a : ℕ) : a*k ≤ F a := Nat.le_add_right _ _
  have hi (a : ℕ) : F a < (a+1)*k := by
    rw [Nat.succ_mul];exact Nat.add_lt_add_left (hf _) _
  have mono : StrictMono F := fun i j h =>
    (hi i).trans_le ((Nat.mul_le_mul_right k h).trans (lo j))
  have hsub : (range m).image F ⊆ support b p q t := by
    intro x hx
    obtain ⟨a,ha,rfl⟩ := mem_image.mp hx
    exact mem_filter.mpr ⟨mem_range.mpr ((hi a).trans_le ((Nat.mul_le_mul_right k (mem_range.mp ha)).trans hm)),hg _⟩
  have h := card_le_card hsub
  rwa [card_image_of_injective _ mono.injective,card_range] at h

def active (b p q t : ℕ) (R : ℤ) := (support b p q t).filter fun j =>
  R ≤ |symbol b p q j| ∨ R*|centered b p q (j+1)| ≤ q

theorem next_large {b p q j : ℕ} {R : ℤ} (hq : 0 < q) (hr : 1 ≤ R)
    (hb : 2*R^2 ≤ (b:ℤ)) (h : (q:ℤ) < R*|centered b p q j|) :
    R ≤ |symbol b p q j| := by
  have r := recurrence b p q j
  have hc : |centered b p q (j+1)| ≤ (q:ℤ) := by
    have ht := centered_bounds hq b p (j+1)
    rw [abs_le];omega
  have hx := abs_add_le ((q:ℤ)*symbol b p q j) (centered b p q (j+1))
  rw [← r,abs_mul,abs_mul,abs_of_nonneg (by positivity : (0:ℤ) ≤ b),
    abs_of_nonneg (by positivity : (0:ℤ) ≤ q)] at hx
  by_contra! he
  have h₁ := mul_lt_mul_of_pos_left h (by omega : 0 < 2*R)
  have h₂ := mul_le_mul_of_nonneg_right hb (abs_nonneg (centered b p q j))
  have h₃ := mul_le_mul_of_nonneg_left (show |symbol b p q j|+1 ≤ R by omega)
    (by positivity : (0:ℤ) ≤ q)
  have h₄ := mul_nonneg (by omega : 0 ≤ R) (by positivity : (0:ℤ) ≤ q)
  linarith only [hc,hx,h₁,h₂,h₃,h₄]

theorem active_count {b p q t : ℕ} {R : ℤ} (hq : 0 < q) (hr : 1 ≤ R)
    (hb : 2*R^2 ≤ (b:ℤ)) :
    (support b p q t).card ≤ 2*(active b p q t R).card + 1 := by
  let S := support b p q t
  let T := active b p q t R
  have hsub : (S \ T).image Nat.succ ⊆ insert t T := by
    intro i hi
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hi
    obtain ⟨hs,hn⟩ := mem_sdiff.mp hj
    have hj := mem_range.mp (mem_filter.mp hs).1
    by_cases e : j+1=t
    · exact mem_insert.mpr (Or.inl e)
    have hl := next_large (b:=b) (p:=p) (j:=j+1) hq hr hb
      (lt_of_not_ge fun z => hn (mem_filter.mpr ⟨hs,Or.inr z⟩))
    exact mem_insert.mpr (Or.inr (mem_filter.mpr ⟨mem_filter.mpr
      ⟨mem_range.mpr (by omega),by intro h;rw [h,abs_zero] at hl;omega⟩,Or.inl hl⟩))
  have h := (card_le_card hsub).trans (card_insert_le t T)
  rw [card_image_of_injective _ Nat.succ_injective] at h
  have hh : S.card ≤ (S \ T).card + T.card := card_le_card_sdiff_add_card
  change S.card ≤ 2*T.card+1
  omega
end PhaseCode
end
end AuxNiceness.C3

/- Sample5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Draw
def encode (p : ℕ × ℕ) := Nat.pair p.1 p.2
def history (b g v k z : ℕ) :=
  guards b z.unpair.1 g v ++ lowDigits b z.unpair.2 k
def rows (b g v k : ℕ) :=
  (((Jset b g v) ×ˢ range (b^k)).image encode).filter fun z =>
    let w := lowDigits b z.unpair.2 k
    w.Nodup ∧ w.toFinset ⊆ freeDigits b g v z.unpair.1

theorem inject : Function.Injective encode := by
  intro a b e
  simpa [encode] using congrArg Nat.unpair e

theorem extend_test (b : ℕ) (u w : List ℕ) (U : Finset ℕ) :
    (w.Nodup ∧ w.toFinset ⊆ unused b u) ∧ U ⊆ unused b (u++w) ↔
    U ⊆ unused b u ∧ w.Nodup ∧ w.toFinset ⊆ (unused b u \ U) := by
  unfold unused
  rw [List.toFinset_append]
  simp only [subset_iff,mem_sdiff,mem_union]
  grind

theorem count {b g v k : ℕ} (H : GuardBounds b g v) (U : Finset ℕ) :
    (avoiding b (rows b g v k) (history b g v k) U).card =
      (kept b g v U).card * (freeSize b g v-U.card).descFactorial k := by
  have hb := H.base
  unfold avoiding rows
  rw [filter_filter,card_filter,sum_image (inject.injOn),sum_product]
  unfold kept avoiding
  rw [← Nat.nsmul_eq_mul,← sum_const,sum_filter]
  apply sum_congr rfl
  intro n hn
  simp only [encode,history,Nat.unpair_pair,freeDigits,extend_test]
  by_cases h : U ⊆ unused b (guards b n g v)
  · simp only [h, true_and, ↓reduceIte]
    let D := unused b (guards b n g v) \ U
    have hd : D ⊆ range b := sdiff_subset.trans sdiff_subset
    have hc : D.card = freeSize b g v-U.card := by
      unfold D;rw [card_sdiff_of_subset h];exact congrArg (fun z => z-U.card) (H.free_count hn)
    have hw := (digit_enumerate (by omega : 0 < b) k (test D)).trans (count_words b k D hd)
    rw [hc] at hw
    exact hw
  · simp [h]

theorem row_count {b g v k : ℕ} (H : GuardBounds b g v) :
    (rows b g v k).card = (Jset b g v).card * (freeSize b g v).descFactorial k := by
  simpa [avoiding,kept] using count (k:=k) H ∅
end Draw
end
end AuxNiceness.C3

/- Reveal5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real
namespace Draw
theorem exact_size {b g v k z : ℕ} (H : GuardBounds b g v) (hz : z ∈ rows b g v k) :
    (unused b (history b g v k z)).card = freeSize b g v - k := by
  obtain ⟨hp,hw⟩ := mem_filter.mp hz
  obtain ⟨⟨n,x⟩,hx,rfl⟩ := mem_image.mp hp
  simp only [encode,Nat.unpair_pair] at hw
  have hn := (mem_product.mp hx).1
  have he : unused b (history b g v k (encode (n,x))) =
      freeDigits b g v n \ (lowDigits b x k).toFinset := by
    ext d
    simp [history,encode,unused,freeDigits]
    tauto
  rw [he,card_sdiff_of_subset hw.2,H.free_count hn,List.toFinset_card_of_nodup hw.1]
  simp [lowDigits]

theorem inclusion_draw (b d u k : ℕ) :
    inclusion b d u * (d-u).descFactorial k =
      inclusion b (d-k) u * d.descFactorial k := by
  by_cases h : u+k ≤ d
  · have hh := join_desc h
    rw [add_comm u k,← join_desc (by omega : k+u ≤ d)] at hh
    unfold inclusion
    rw [div_mul_eq_mul_div,div_mul_eq_mul_div,← Nat.cast_mul,← Nat.cast_mul,hh,mul_comm]
  · unfold inclusion
    have hz : d.descFactorial u * (d-u).descFactorial k = 0 := by
      by_cases t : d < u
      · rw [Nat.descFactorial_eq_zero_iff_lt.mpr t,zero_mul]
      rw [Nat.descFactorial_eq_zero_iff_lt.mpr (by omega : d-u < k),mul_zero]
    have hx : (d-k).descFactorial u * d.descFactorial k = 0 := by
      by_cases t : d < k
      · rw [Nat.descFactorial_eq_zero_iff_lt.mpr t,mul_zero]
      rw [Nat.descFactorial_eq_zero_iff_lt.mpr (by omega : d-k < u),zero_mul]
    rw [div_mul_eq_mul_div,div_mul_eq_mul_div,← Nat.cast_mul,← Nat.cast_mul,hz,hx]

theorem transfer {b g v k : ℕ} (H : GuardBounds b g v) (U : Finset ℕ)
    (hu : U ⊆ range b) (hs : U.card ≤ b/20) :
    ((avoiding b (rows b g v k) (history b g v k) U).card:ℝ) ≤
      2*guardConstant*inclusion b (freeSize b g v-k) U.card*(rows b g v k).card := by
  rw [count H,row_count H,Nat.cast_mul,Nat.cast_mul]
  apply (mul_le_mul_of_nonneg_right (H.subset_bound U hu (by omega)) (by positivity)).trans
  unfold freeSize
  rw [mul_right_comm _ ((Jset b g v).card:ℝ),mul_assoc (2*guardConstant),inclusion_draw]
  exact le_of_eq (by ring)

theorem tail {b g v k : ℕ} (H : GuardBounds b g v)
    {r : ℝ} (x : ℕ → ℝ) (hx : ∀ d ∈ range b, 0 ≤ x d ∧ x d ≤ r)
    (hr : r ≤ 1) (t : ℝ) :
    (((rows b g v k).filter (fun n => (((freeSize b g v-k:ℕ):ℝ)/b)*(∑ d ∈ range b, x d) + t ≤
      ∑ d ∈ unused b (history b g v k n), x d)).card:ℝ) ≤
      (rows b g v k).card * (2*guardConstant*exp (((freeSize b g v-k:ℕ):ℝ)*r^2-t) +
        exp (4*r*b-t)/2^(b/20)) := by
  have hb := H.base
  have hg := H.gap
  exact single_tail (mul_nonneg (by norm_num) constant_nonneg)
    (by omega) (by unfold freeSize rootLen;unfold rootLen at hg;omega) (transfer H) x hx hr t
end Draw
end
end AuxNiceness.C3

/- Signed5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real
namespace Draw

def deviation (b g v k : ℕ) (f : ℕ → ℝ) (z : ℕ) :=
  (∑ d ∈ unused b (history b g v k z), f d) -
    (((freeSize b g v-k:ℕ):ℝ)/b)*(∑ d ∈ range b, f d)

theorem exp_remainder {b : ℕ} (hb : 40 ≤ b) {u : ℝ} (hu : u ≤ 2) :
    exp (4*(2*(u/2048))*b) ≤ (2:ℝ)^(b/20) := by
  have he : exp (1/2) ≤ 2 := by
    apply (Real.exp_bound_div_one_sub_of_interval (by norm_num : (0:ℝ) ≤ 1/2)
      (by norm_num)).trans
    norm_num
  apply le_trans _ (pow_le_pow_left₀ (exp_pos _).le he (b/20))
  rw [← exp_nat_mul,exp_le_exp]
  have hh : (b:ℝ) ≤ 40*((b/20:ℕ):ℝ) := by exact_mod_cast (by omega : b ≤ 40*(b/20))
  linarith only [hh,mul_le_mul_of_nonneg_right hu (Nat.cast_nonneg (α:=ℝ) b)]

theorem signed_upper {b g v k : ℕ} (H : GuardBounds b g v) (hb : 40 ≤ b)
    (f : ℕ → ℝ) (hf : ∀ x ∈ range b, |f x| ≤ 1) {u : ℝ} (hp : 0 ≤ u) (hu : u ≤ 2) :
    let N : ℝ := (freeSize b g v-k:ℕ)
    (((rows b g v k).filter fun z => N*u ≤ deviation b g v k f z).card:ℝ) ≤
      (rows b g v k).card * ((2*guardConstant+1)*exp (-(N*u^2)/4096)) := by
  intro N
  let L := u/2048
  let x := fun i => L*(f i+1)
  have hl : 0 ≤ L := by unfold L;positivity
  have hx : ∀ i ∈ range b, 0 ≤ x i ∧ x i ≤ 2*L := by
    intro i hi
    have h := abs_le.mp (hf i hi)
    unfold x
    constructor <;> nlinarith
  have hn : 0 ≤ N := by unfold N;positivity
  have ht := tail (k:=k) H x hx (by unfold L;linarith : 2*L ≤ 1) (L*(N*u))
  apply le_trans _ (le_trans ht _)
  · apply Nat.cast_le.mpr
    apply card_le_card
    intro z hz
    obtain ⟨hz,h⟩ := mem_filter.mp hz
    refine mem_filter.mpr ⟨hz,?_⟩
    change N/b * (∑ d ∈ range b, x d) + _ ≤ _
    simp only [x,← mul_sum,sum_add_distrib,sum_const,nsmul_eq_mul,mul_one,card_range,exact_size H hz]
    change N/b * (L * (_ + (b:ℝ))) + _ ≤ L * (_ + N)
    change N*u ≤ _ - N/b * _ at h
    have eq : N/b*b = N := div_mul_cancel₀ _ (by positivity)
    linarith only [mul_le_mul_of_nonneg_left h hl,congrArg (fun z => L*z) eq]
  · apply mul_le_mul_of_nonneg_left _ (by positivity)
    rw [add_mul,one_mul]
    apply add_le_add
    · apply mul_le_mul_of_nonneg_left _ (mul_nonneg (by norm_num) constant_nonneg)
      rw [exp_le_exp]
      change N*(2*L)^2-L*(N*u) ≤ _
      unfold L
      linarith only [mul_nonneg hn (sq_nonneg u)]
    · rw [exp_sub,div_right_comm]
      apply le_trans (div_le_div_of_nonneg_right
        ((div_le_one (by positivity)).mpr (exp_remainder hb hu)) (exp_pos _).le)
      rw [one_div,← exp_neg,exp_le_exp]
      unfold L
      linarith only [mul_nonneg hn (sq_nonneg u)]
end Draw
end
end AuxNiceness.C3

/- Chord5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace PhaseCode
theorem active_ratio {b p q j : ℕ} {R : ℤ} (hq : 0 < q) (hr : 1 ≤ R)
    (hn : symbol b p q j ≠ 0)
    (h : R ≤ |symbol b p q j| ∨ R*|centered b p q (j+1)| ≤ q) :
    0 < |centered b p q j| ∧ R*|centered b p q (j+1)| ≤ 2*(b:ℤ)*|centered b p q j| := by
  have h₁ := centered_bounds hq b p (j+1)
  have ht : 2*|centered b p q (j+1)| ≤ (q:ℤ) := by
    rcases le_total 0 (centered b p q (j+1)) with e|e
    · rw [abs_of_nonneg e];omega
    · rw [abs_of_nonpos e];omega
  have hh := abs_sub (b*(centered b p q j:ℤ)) (centered b p q (j+1))
  rw [show (b:ℤ)*centered b p q j-centered b p q (j+1) = q*symbol b p q j by
    rw [recurrence];ring,abs_mul,abs_mul,abs_of_nonneg (by positivity : (0:ℤ) ≤ q),
    abs_of_nonneg (by positivity : (0:ℤ) ≤ b)] at hh
  have hc := mul_le_mul_of_nonneg_left (Int.one_le_abs hn) (by positivity : (0:ℤ) ≤ q)
  have hu : (q:ℤ) ≤ 2*(b:ℤ)*|centered b p q j| := by linarith
  constructor
  · by_contra! e
    have he := le_antisymm e (abs_nonneg _)
    rw [he,mul_zero] at hu;omega
  rcases h with h|h
  · have hy := mul_le_mul_of_nonneg_left h (by positivity : (0:ℤ) ≤ q)
    have hz := mul_le_mul_of_nonneg_left ht (by omega : 0 ≤ R)
    linarith
  · exact h.trans hu

def freq (b p q j : ℕ) := rootZ q^(b^j*p)

theorem freq_turn {q : ℕ} (hq : 0 < q) (b p j : ℕ) :
    freq b p q j = turnZ ((centered b p q j:ℝ)/q) := by
  have hz : (residue b p q j:ℝ)/q = (centered b p q j:ℝ)/q + carry b p q j := by
    unfold centered;push_cast;field_simp;ring
  have hx : freq b p q j = turnZ ((residue b p q j:ℝ)/q) := by
    unfold freq
    rw [← root_period hq]
    change rootZ q ^ residue b p q j = _
    rw [rootZ,← Complex.exp_nat_mul,turnZ]
    congr 1
    push_cast
    ring
  rw [hx,hz,turn_add,turn_int,mul_one]

theorem lower_chord {q : ℕ} (hq : 0 < q) (b p j : ℕ) :
    |(centered b p q j:ℝ)| ≤ q*‖freq b p q j-1‖ := by
  have h : residue b p q j < q := Nat.mod_lt _ hq
  have he : |centered b p q j| = ((min (residue b p q j) (q-residue b p q j):ℕ):ℤ) := by
    unfold centered carry
    split
    · rw [mul_zero,sub_zero,abs_of_nonneg (by positivity),min_eq_left (by omega)]
    · rw [mul_one,abs_of_nonpos (by omega),min_eq_right (by omega)];omega
  have hc := chord hq h
  rw [Complex.normSq_eq_norm_sq,← mul_pow] at hc
  unfold freq
  rw [← root_period hq,← Int.cast_abs,he,Int.cast_natCast]
  apply le_of_sq_le_sq _ (by positivity)
  exact hc

theorem upper_chord {q : ℕ} (hq : 0 < q) (b p j : ℕ) :
    (q:ℝ)*‖freq b p q j-1‖ ≤ 16*|(centered b p q j:ℝ)| := by
  have h := turn_lip ((centered b p q j:ℝ)/q) 0
  rw [← freq_turn hq,show turnZ 0 = 1 by simp [turnZ],sub_zero,abs_div,
    abs_of_pos (by positivity : (0:ℝ) < q),← mul_div_assoc] at h
  rw [mul_comm];exact (le_div_iff₀ (by positivity)).mp h
end PhaseCode
end
end AuxNiceness.C3

/- Active5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace PhaseCode
theorem phase_norm (b p q j d : ℕ) : ‖freq b p q j ^ d‖ = 1 := by
  unfold freq
  rw [← pow_mul]
  have h := root_norm q (b^j*p*d)
  rw [Complex.normSq_eq_norm_sq] at h
  nlinarith [norm_nonneg (rootZ q^(b^j*p*d))]

theorem alphabet_sum {b p q j t : ℕ} {R : ℤ} (hq : 0 < q) (hr : 1 ≤ R)
    (hj : j ∈ active b p q t R) :
    (R:ℝ)*‖∑ d ∈ range b, freq b p q j ^ d‖ ≤ 32*b := by
  obtain ⟨hs,h⟩ := mem_filter.mp hj
  obtain ⟨hp,he⟩ := active_ratio hq hr (mem_filter.mp hs).2 h
  have hx : (R:ℝ)*|(centered b p q (j+1):ℝ)| ≤ 2*b*|(centered b p q j:ℝ)| := by
    exact_mod_cast he
  have hy : (0:ℝ) < |(centered b p q j:ℝ)| := by exact_mod_cast hp
  have hz := lower_chord hq b p j
  have ht := upper_chord hq b p (j+1)
  have hw : freq b p q (j+1) = freq b p q j ^ b := by
    unfold freq;rw [← pow_mul,pow_succ,mul_right_comm (b^j)]
  rw [hw,← geom_sum_mul,norm_mul] at ht
  have hu : (0:ℝ) ≤ R := by exact_mod_cast (show (0:ℤ) ≤ R by omega)
  apply le_of_mul_le_mul_right _ hy
  apply (mul_le_mul_of_nonneg_left hz (by positivity :
    0 ≤ (R:ℝ)*‖∑ d ∈ range b, freq b p q j ^ d‖)).trans
  linarith only [mul_le_mul_of_nonneg_left ht hu,hx]
end PhaseCode
end
end AuxNiceness.C3

/- Complex5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real
open scoped Classical
namespace Draw
def errorRate (N u : ℝ) := (2*guardConstant+1)*exp (-(N*u^2)/4096)

theorem signed_both {b g v k : ℕ} (H : GuardBounds b g v) (hb : 40 ≤ b)
    (f : ℕ → ℝ) (hf : ∀ x ∈ range b, |f x| ≤ 1) {u : ℝ} (hp : 0 ≤ u) (hu : u ≤ 2) :
    let N : ℝ := (freeSize b g v-k:ℕ)
    (((rows b g v k).filter fun z => N*u ≤ |deviation b g v k f z|).card:ℝ) ≤
      2*((rows b g v k).card * errorRate N u) := by
  intro N
  let P := fun f z => N*u ≤ deviation b g v k f z
  have he : ((rows b g v k).filter fun z => N*u ≤ |deviation b g v k f z|) =
      ((rows b g v k).filter fun z => P f z ∨ P (fun x => -f x) z) := by
    ext z
    have h : deviation b g v k (fun x => -f x) z = -deviation b g v k f z := by
      unfold deviation;rw [sum_neg_distrib,sum_neg_distrib];ring
    simp only [mem_filter,P,h,le_abs]
  rw [he,two_mul]
  have h := Nat.cast_le (α:=ℝ) |>.mpr (count_or (rows b g v k) (P f) (P (fun x => -f x)))
  rw [Nat.cast_add] at h
  exact h.trans (add_le_add (signed_upper H hb f hf hp hu)
    (signed_upper H hb _ (fun i hi => by rw [abs_neg];exact hf i hi) hp hu))

def residual (b g v k : ℕ) (F : ℕ → ℂ) (z : ℕ) :=
  (∑ d ∈ unused b (history b g v k z), F d) -
    ((((freeSize b g v-k:ℕ):ℝ)/b:ℝ):ℂ)*(∑ d ∈ range b, F d)

theorem complex_tail {b g v k : ℕ} (H : GuardBounds b g v) (hb : 40 ≤ b)
    (F : ℕ → ℂ) (hf : ∀ x ∈ range b, ‖F x‖ ≤ 1) {u : ℝ} (hp : 0 ≤ u) (hu : u ≤ 2) :
    let N : ℝ := (freeSize b g v-k:ℕ)
    (((rows b g v k).filter fun z => 2*(N*u) ≤ ‖residual b g v k F z‖).card:ℝ) ≤
      4*((rows b g v k).card * errorRate N u) := by
  intro N
  let P := fun f z => N*u ≤ |deviation b g v k f z|
  let f := fun i => (F i).re
  let w := fun i => (F i).im
  have hh := Nat.cast_le (α:=ℝ) |>.mpr (count_or (rows b g v k) (P f) (P w))
  rw [Nat.cast_add] at hh
  rw [show ∀ x : ℝ, 4*x=2*x+2*x by intro x;ring]
  apply le_trans _ (hh.trans (add_le_add
    (signed_both H hb f (fun i hi => (Complex.abs_re_le_norm _).trans (hf i hi)) hp hu)
    (signed_both H hb w (fun i hi => (Complex.abs_im_le_norm _).trans (hf i hi)) hp hu)))
  apply Nat.cast_le.mpr
  apply card_le_card
  intro z hz
  obtain ⟨hz,h⟩ := mem_filter.mp hz
  refine mem_filter.mpr ⟨hz,?_⟩
  have a : (residual b g v k F z).re = deviation b g v k f z := by
    simp [residual,deviation,f,Complex.re_sum,Complex.mul_re]
  have c : (residual b g v k F z).im = deviation b g v k w z := by
    simp [residual,deviation,w,Complex.im_sum,Complex.mul_im]
  have he := h.trans (Complex.norm_le_abs_re_add_abs_im _)
  rw [a,c] at he
  unfold P
  by_contra! hn
  linarith
end Draw
end
end AuxNiceness.C3

/- Max5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open PhaseCode Real
open scoped Classical
namespace Draw

def large (b g v k p q : ℕ) (R : ℤ) (u : ℝ) (j z : ℕ) :=
  let N : ℝ := (freeSize b g v-k:ℕ)
  N*(32/(R:ℝ)+2*u) ≤ ‖∑ d ∈ unused b (history b g v k z), PhaseCode.freq b p q j ^ d‖

theorem large_residual {b g v k p q j t z : ℕ} {R : ℤ} {u : ℝ} (hb : 0 < b)
    (hq : 0 < q) (hr : 1 ≤ R) (hj : j ∈ active b p q t R)
    (hz : large b g v k p q R u j z) :
    2*(((freeSize b g v-k:ℕ):ℝ)*u) ≤ ‖residual b g v k (fun d => PhaseCode.freq b p q j^d) z‖ := by
  let N : ℝ := (freeSize b g v-k:ℕ)
  have hn : 0 ≤ N := by unfold N;positivity
  have hr' : (0:ℝ) < R := by exact_mod_cast (by omega : (0:ℤ) < R)
  have hh : ‖((N/b:ℝ):ℂ)*(∑ d ∈ range b, PhaseCode.freq b p q j ^ d)‖ ≤ N*(32/R) := by
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (by positivity),div_mul_eq_mul_div,
      mul_div_assoc]
    apply mul_le_mul_of_nonneg_left _ hn
    rw [div_le_div_iff₀ (by positivity) hr',mul_comm _ (R:ℝ)]
    exact alphabet_sum hq hr hj
  have ht := norm_sub_norm_le (∑ d ∈ unused b (history b g v k z), PhaseCode.freq b p q j ^ d)
    (((N/b:ℝ):ℂ)*(∑ d ∈ range b, PhaseCode.freq b p q j ^ d))
  apply le_trans _ ht
  change N*(32/(R:ℝ)+2*u) ≤ _ at hz
  change 2*(N*u) ≤ _
  linarith only [hh,hz]

theorem active_tail {b g v k p q t : ℕ} {R : ℤ} {u : ℝ} (H : GuardBounds b g v)
    (hb : 40 ≤ b) (hq : 0 < q) (hr : 1 ≤ R) (hp : 0 ≤ u) (hu : u ≤ 2) :
    (((rows b g v k).filter fun z => ∃ j ∈ active b p q t R,
      large b g v k p q R u j z).card:ℝ) ≤
      (active b p q t R).card * (4*((rows b g v k).card * errorRate (freeSize b g v-k:ℕ) u)) := by
  apply finite_union
  intro j hj
  apply le_trans _ (complex_tail (k:=k) H hb (fun d => PhaseCode.freq b p q j ^ d)
    (fun d _ => (phase_norm _ _ _ _ _).le) hp hu)
  apply Nat.cast_le.mpr
  apply card_le_card
  intro z hz
  exact mem_filter.mpr ⟨(mem_filter.mp hz).1,large_residual (by omega) hq hr hj (mem_filter.mp hz).2⟩
end Draw
end
end AuxNiceness.C3

/- Laplace5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real
namespace Draw

def prefactor : ℝ := 2*guardConstant+1

theorem signed_exp {b g v k : ℕ} (H : GuardBounds b g v) (hb : 40 ≤ b)
    {L a : ℝ} (hl : 0 ≤ L) (hu : L ≤ 1/1024)
    (f : ℕ → ℝ) (hf : ∀ x ∈ range b, |f x| ≤ 1) (ha : (∑ d ∈ range b, f d) ≤ b*a) :
    let N : ℝ := (freeSize b g v-k:ℕ)
    (∑ z ∈ rows b g v k, exp (L*(∑ d ∈ unused b (history b g v k z), f d))) ≤
      (rows b g v k).card * (prefactor*exp (N*L*(a+4*L))) := by
  intro N
  let x := fun i => L*(f i+1)
  have hx : ∀ i ∈ range b, 0 ≤ x i ∧ x i ≤ 2*L := by
    intro i hi
    have h := abs_le.mp (hf i hi)
    unfold x; constructor <;> nlinarith
  have hn : 0 ≤ N := by unfold N;positivity
  have hw := H.gap
  have hd : freeSize b g v-k ≤ b := by unfold freeSize rootLen;unfold rootLen at hw;omega
  have ht := exponential_moment (mul_nonneg (by norm_num) constant_nonneg)
    (by omega : 0 < b) hd (transfer H) x hx (by linarith)
  apply (mul_le_mul_iff_left₀ (exp_pos (L*N))).mp
  rw [sum_mul,mul_assoc, mul_assoc prefactor,← exp_add]
  apply le_trans _ (le_trans ht _)
  · apply sum_le_sum
    intro z hz
    rw [← exp_add,exp_le_exp]
    simp only [x,← mul_sum,sum_add_distrib,sum_const,nsmul_eq_mul,mul_one,exact_size H hz]
    unfold N;exact le_of_eq (by ring)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have hc : 0 ≤ N/b * (∑ i ∈ range b, x i) + N*(2*L)^2 :=
    add_nonneg (mul_nonneg (by positivity) (sum_nonneg fun i hi => (hx i hi).1)) (by positivity)
  have bound : N/b * (∑ i ∈ range b, x i) + N*(2*L)^2 ≤ N*L*(a+4*L)+L*N := by
    simp only [x,← mul_sum,sum_add_distrib,sum_const,nsmul_eq_mul,mul_one,card_range]
    apply le_trans (add_le_add (mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left (add_le_add ha (le_refl (b:ℝ))) hl)
      (by positivity : 0 ≤ N/b)) le_rfl)
    exact le_of_eq (by field_simp;ring)
  unfold prefactor
  rw [add_mul,one_mul]
  apply add_le_add (mul_le_mul_of_nonneg_left (exp_le_exp.mpr bound)
    (mul_nonneg (by norm_num) constant_nonneg))
  have he := exp_remainder hb (show 2048*L ≤ 2 by linarith)
  rw [show 2048*L/2048=L by ring] at he
  exact ((div_le_one (by positivity)).mpr he).trans (one_le_exp (hc.trans bound))
end Draw
end
end AuxNiceness.C3

/- Magnitude5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real
namespace Draw
theorem abs_exp {b g v k : ℕ} (H : GuardBounds b g v) (hb : 40 ≤ b)
    {L a : ℝ} (hl : 0 ≤ L) (hu : L ≤ 1/1024)
    (f : ℕ → ℝ) (hf : ∀ x ∈ range b, |f x| ≤ 1) (ha : |∑ d ∈ range b, f d| ≤ b*a) :
    let N : ℝ := (freeSize b g v-k:ℕ)
    (∑ z ∈ rows b g v k, exp (L*|∑ d ∈ unused b (history b g v k z), f d|)) ≤
      2*((rows b g v k).card * (prefactor*exp (N*L*(a+4*L)))) := by
  intro N
  rw [two_mul]
  have h : (∑ d ∈ range b, -f d) ≤ b*a := by rw [sum_neg_distrib];exact (neg_le_abs _).trans ha
  apply le_trans _ (add_le_add (signed_exp (k:=k) H hb hl hu f hf ((le_abs_self _).trans ha))
    (signed_exp (k:=k) H hb hl hu (fun d => -f d) (fun d hd => by rw [abs_neg];exact hf d hd) h))
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro z _
  rw [sum_neg_distrib]
  rcases le_total 0 (∑ d ∈ unused b (history b g v k z), f d) with e|e
  · rw [abs_of_nonneg e];exact le_add_of_nonneg_right (exp_pos _).le
  · rw [abs_of_nonpos e];exact le_add_of_nonneg_left (exp_pos _).le

theorem norm_exp {b g v k : ℕ} (H : GuardBounds b g v) (hb : 40 ≤ b)
    {L a : ℝ} (hl : 0 ≤ L) (hu : L ≤ 1/1024)
    (F : ℕ → ℂ) (hf : ∀ x ∈ range b, ‖F x‖ ≤ 1) (ha : ‖∑ d ∈ range b, F d‖ ≤ b*a) :
    let N : ℝ := (freeSize b g v-k:ℕ)
    (∑ z ∈ rows b g v k, exp (L*(‖∑ d ∈ unused b (history b g v k z), F d‖/2))) ≤
      4*((rows b g v k).card * (prefactor*exp (N*L*(a+4*L)))) := by
  intro N
  have h₁ := (Complex.abs_re_le_norm _).trans ha
  have h₂ := (Complex.abs_im_le_norm _).trans ha
  rw [Complex.re_sum] at h₁
  rw [Complex.im_sum] at h₂
  have c := abs_exp (k:=k) H hb hl hu (fun d => (F d).re)
    (fun d hd => (Complex.abs_re_le_norm _).trans (hf d hd)) h₁
  have e := abs_exp (k:=k) H hb hl hu (fun d => (F d).im)
    (fun d hd => (Complex.abs_im_le_norm _).trans (hf d hd)) h₂
  rw [show ∀ x : ℝ, 4*x=2*x+2*x by intro x;ring]
  apply le_trans _ (add_le_add c e)
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro z _
  rw [← Complex.re_sum,← Complex.im_sum]
  let w := ∑ d ∈ unused b (history b g v k z), F d
  have h := Complex.norm_le_abs_re_add_abs_im w
  rcases le_total |w.re| |w.im| with t|t
  · exact le_add_of_nonneg_of_le (exp_pos _).le
      (exp_le_exp.mpr (mul_le_mul_of_nonneg_left (by linarith : ‖w‖/2 ≤ |w.im|) hl))
  · exact le_add_of_le_of_nonneg
      (exp_le_exp.mpr (mul_le_mul_of_nonneg_left (by linarith : ‖w‖/2 ≤ |w.re|) hl)) (exp_pos _).le
end Draw
end
end AuxNiceness.C3

/- Power5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real
namespace Draw
theorem power_exp {s : ℕ} {N X L y : ℝ} (hn : 0 < N)
    (hx : 0 < X) (hy : 0 ≤ y) (he : L*(N*X)=s) :
    (y/N)^s ≤ (2*X)^s * exp (L*(y/2)) := by
  let z := y/N/(2*X)
  have hz : 0 ≤ z := by unfold z;positivity
  have hu : z ≤ exp z := by linarith only [add_one_le_exp z]
  have hh := pow_le_pow_left₀ hz hu s
  rw [← exp_nat_mul,← he,show L*(N*X)*z = L*(y/2) by unfold z;field_simp] at hh
  apply le_trans _ (mul_le_mul_of_nonneg_left hh (by positivity : 0 ≤ (2*X)^s))
  rw [← mul_pow,show 2*X*z=y/N by unfold z;field_simp]

theorem tilt {s : ℕ} {N a : ℝ} (hs : 0 < s) (hn : (s:ℝ) ≤ N) (ha : 0 ≤ a) :
    let X := a+1024*√((s:ℝ)/N)
    let L := (s:ℝ)/(N*X)
    0 < X ∧ 0 ≤ L ∧ L ≤ 1/1024 ∧ L*(N*X)=s ∧ N*L*(a+4*L) ≤ s := by
  intro X L
  have hp : 0 < N := lt_of_lt_of_le (by positivity) hn
  let z := √((s:ℝ)/N)
  have hz : 0 < z := by unfold z;positivity
  have hz' : z ≤ 1 := Real.sqrt_le_one.mpr ((div_le_one hp).mpr hn)
  have he : z^2 = s/N := Real.sq_sqrt (by positivity)
  have hx : 0 < X := by change 0 < a+1024*z;positivity
  have hl : 0 ≤ L := by unfold L;positivity
  have hu : L ≤ z/1024 := by
    unfold L
    rw [show (s:ℝ)/(N*X)=s/N/X by field_simp,← he,div_le_iff₀ hx]
    change z^2 ≤ z/1024*(a+1024*z)
    nlinarith [mul_nonneg hz.le ha]
  have he' : L*(N*X)=s := div_mul_cancel₀ _ (by positivity)
  refine ⟨hx,hl,by linarith,he',?_⟩
  apply le_trans _ he'.le
  rw [mul_left_comm L,← mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  change a+4*L ≤ a+1024*z
  linarith
end Draw
end
end AuxNiceness.C3

/- MeanPower5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real
namespace Draw
def scalePower (a N : ℝ) (s : ℕ) := 2*exp 1*(a+1024*√((s:ℝ)/N))

theorem mean_power {b g v k s : ℕ} (H : GuardBounds b g v) (hb : 40 ≤ b)
    (hs : 0 < s) (hn : s ≤ freeSize b g v-k) {a : ℝ} (ha : 0 ≤ a)
    (F : ℕ → ℂ) (hf : ∀ x ∈ range b, ‖F x‖ ≤ 1) (hm : ‖∑ d ∈ range b, F d‖ ≤ b*a) :
    let N : ℝ := (freeSize b g v-k:ℕ)
    (∑ z ∈ rows b g v k, (‖∑ d ∈ unused b (history b g v k z), F d‖/N)^s) ≤
      (rows b g v k).card * (4*prefactor*scalePower a N s ^ s) := by
  intro N
  have hn' : (s:ℝ) ≤ N := by unfold N;exact_mod_cast hn
  have hp : 0 < N := lt_of_lt_of_le (by positivity) hn'
  let X := a+1024*√((s:ℝ)/N)
  let L := (s:ℝ)/(N*X)
  obtain ⟨hx,hl,hu,he,hc⟩ := tilt hs hn' ha
  have ht := norm_exp (k:=k) H hb hl hu F hf hm
  apply le_trans _ (le_trans (mul_le_mul_of_nonneg_left ht (by positivity : 0 ≤ (2*X)^s)) _)
  · rw [mul_sum]
    exact sum_le_sum fun i _ => power_exp hp hx (norm_nonneg _) he
  have hf' : 0 ≤ prefactor := by
    have := constant_nonneg
    unfold prefactor;positivity
  have h' : exp (N*L*(a+4*L)) ≤ exp 1 ^ s := by
    rw [← exp_nat_mul,mul_one]
    exact exp_le_exp.mpr hc
  change (2*X)^s * (4*((rows b g v k).card * (prefactor * exp (N*L*(a+4*L))))) ≤
    (rows b g v k).card * (4*prefactor*(2*exp 1*X)^s)
  rw [show 2*exp 1*X=2*X*exp 1 by ring,mul_pow (2*X)]
  apply le_trans (b:=(2*X)^s * (4*((rows b g v k).card * (prefactor * exp 1 ^ s))))
  · gcongr
  · exact le_of_eq (by ring)
end Draw
end
end AuxNiceness.C3

/- Maximum5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open PhaseCode
namespace Draw
def magnitude (b g v k p q z j : ℕ) :=
  ‖∑ d ∈ unused b (history b g v k z), PhaseCode.freq b p q j ^ d‖ /
    ((freeSize b g v-k:ℕ):ℝ)

theorem maximum_power {b g v k p q t : ℕ} {R : ℤ} (H : GuardBounds b g v)
    (hb : 40 ≤ b) (hq : 0 < q) (hr : 1 ≤ R)
    (hI : (active b p q t R).Nonempty)
    (hn : (active b p q t R).card ≤ freeSize b g v-k) :
    let N : ℝ := (freeSize b g v-k:ℕ)
    let I := active b p q t R
    (∑ z ∈ rows b g v k, (I.sup' hI (magnitude b g v k p q z))^I.card) ≤
      (rows b g v k).card * (I.card * (4*prefactor*scalePower (32/R) N I.card ^ I.card)) := by
  intro N I
  have hr' : (0:ℝ) < R := by exact_mod_cast (by omega : (0:ℤ) < R)
  have bound : ∀ j ∈ I,
      (∑ z ∈ rows b g v k, (magnitude b g v k p q z j)^I.card) ≤
        (rows b g v k).card * (4*prefactor*scalePower (32/R) N I.card ^ I.card) := by
    intro j hj
    have hu := alphabet_sum hq hr hj
    have he : ‖∑ d ∈ range b, PhaseCode.freq b p q j ^ d‖ ≤ b*(32/(R:ℝ)) := by
      rw [← mul_div_assoc,le_div_iff₀ hr',mul_comm _ (R:ℝ),mul_comm (b:ℝ)]
      exact hu
    exact mean_power H hb (card_pos.mpr hI) hn (by positivity) _
      (fun d _ => (phase_norm _ _ _ _ _).le) he
  have h := sum_le_sum bound
  rw [sum_const,nsmul_eq_mul,sum_comm] at h
  rw [mul_left_comm ((rows b g v k).card:ℝ)]
  apply le_trans _ h
  apply sum_le_sum
  intro z _
  obtain ⟨j,hj,hz⟩ := exists_mem_eq_sup' hI (magnitude b g v k p q z)
  rw [hz]
  exact single_le_sum (f:=fun i => magnitude b g v k p q z i ^ I.card) (fun i _ => by unfold magnitude;positivity) hj

theorem active_nonempty {b p q t m : ℕ} {R : ℤ} (hp : 0 < p) (hpq : p < q)
    (hc : q.Coprime b) (hr : 1 ≤ R) (hb : 2*R^2 ≤ (b:ℤ))
    (hm : q ≤ b^m) (ht : 3*m ≤ t) :
    (active b p q t R).Nonempty ∧ (support b p q t).card ≤ 3*(active b p q t R).card := by
  have h := support_lower hp hpq hc hm ht
  have e := PhaseCode.active_count (p:=p) (t:=t) (by omega : 0 < q) hr hb
  rw [← card_pos]
  omega
end Draw
end
end AuxNiceness.C3

/- Extract5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace InjectiveSample
open Complex
def point (B x : ℕ) := rootZ B^x
def mask (B x : ℕ) := (starRingEnd ℂ) (point B x)

theorem point_unit (B x : ℕ) : ‖point B x‖ = 1 := by
  have h := root_norm B x
  rw [normSq_eq_norm_sq] at h
  unfold point
  nlinarith [norm_nonneg (rootZ B ^ x)]

theorem select_one {B k : ℕ} (hb : 1 < B) (hk : k < B) :
    (∑ x ∈ range B, point B x ^ k * mask B x) = if k=1 then (B:ℂ) else 0 := by
  have h := root_orthogonal (i:=k) (j:=1) (by omega : 0 < B) hk hb
  simp only [one_mul] at h
  simp only [point,mask,← pow_mul,mul_comm _ k]
  simpa only [Nat.cast_ite,Nat.cast_zero] using h

theorem first_order {B : ℕ} (R : Finset ℕ) (hb : 1 < B) (hr : R.card < B)
    (A f : ℕ → ℂ) (r : ℂ) :
    (∑ x ∈ range B, (∏ d ∈ R, (point B x * (r*f d) + A d)) * mask B x) =
      (B:ℂ)*r * ∑ d ∈ R, f d * ∏ i ∈ R.erase d, A i := by
  simp only [prod_add,prod_mul_distrib,prod_const,sum_mul]
  rw [sum_comm]
  have he : ∀ T ∈ R.powerset,
      (∑ x ∈ range B, point B x ^ T.card * (∏ i ∈ T, r*f i) *
        (∏ i ∈ R \ T, A i) * mask B x) =
      if T.card=1 then (B:ℂ)*(∏ i ∈ T, r*f i)*(∏ i ∈ R \ T, A i) else 0 := by
    intro T hT
    have hu := select_one hb ((card_le_card (mem_powerset.mp hT)).trans_lt hr)
    calc
      _ = (∑ x ∈ range B, point B x ^ T.card * mask B x) *
          (∏ i ∈ T, r*f i)*(∏ i ∈ R \ T, A i) := by
            rw [sum_mul,sum_mul];apply sum_congr rfl;intros;ring
      _ = _ := by rw [hu];split <;> simp
  simp only [prod_mul_distrib,prod_const] at he
  rw [sum_congr rfl he,← sum_filter]
  have ht : R.powerset.filter (fun t => t.card=1) = powersetCard 1 R := by
    ext t;simp
  rw [ht,powersetCard_one,sum_map,mul_sum]
  apply sum_congr rfl
  intro i _
  simp only [Function.Embedding.coeFn_mk,prod_singleton,card_singleton,pow_one,sdiff_singleton_eq_erase]
  ring
end InjectiveSample
end
end AuxNiceness.C3

/- Coeff5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace InjectiveSample
def coefficient (F : ℕ → ℕ → ℂ) (A : ℕ → ℂ) : List ℕ → Finset ℕ → ℂ
  | [], R => ∏ d ∈ R, A d
  | i::l, R => ∑ d ∈ R, F i d * coefficient F A l (R.erase d)

theorem extract {B : ℕ} (hb : 1 < B) (F : ℕ → ℕ → ℂ) (A : ℕ → ℂ)
    (j : ℕ) (r : ℂ) (l : List ℕ) (R : Finset ℕ) (hr : R.card < B) :
    (∑ x ∈ range B, coefficient F (fun d => point B x * (r * F j d) + A d) l R * mask B x) =
      (B:ℂ)*r*coefficient F A (l++[j]) R := by
  induction l generalizing R with
  | nil =>
    simp only [List.nil_append,coefficient]
    exact first_order R hb hr A (F j) r
  | cons i l ih =>
    simp only [List.cons_append,coefficient,sum_mul]
    rw [sum_comm,mul_sum]
    apply sum_congr rfl
    intro d _
    rw [mul_left_comm ((B:ℂ)*r),← ih (R.erase d) ((card_le_card (erase_subset _ _)).trans_lt hr),
      mul_sum]
    apply sum_congr rfl
    intros;ring

theorem extract_bound (F : ℕ → ℕ → ℂ) (A : ℕ → ℂ) (j : ℕ) {r M : ℝ}
    (hr : 0 < r) (l : List ℕ) (R : Finset ℕ)
    (h : ∀ z : ℂ, ‖z‖ = r → ‖coefficient F (fun d => z*F j d + A d) l R‖ ≤ M) :
    r * ‖coefficient F A (l++[j]) R‖ ≤ M := by
  let B := R.card+2
  have e := extract (B:=B) (by unfold B;omega) F A j r l R (by unfold B;omega)
  have hp : 0 < (B:ℝ) := by unfold B;positivity
  apply le_of_mul_le_mul_left _ hp
  rw [← mul_assoc,← Complex.norm_natCast,← Real.norm_of_nonneg hr.le,← Complex.norm_real,
    ← norm_mul,← norm_mul,← e,Complex.norm_natCast]
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=∑ _x ∈ range B, M)
  · apply sum_le_sum
    intro x _
    have ht := h (point B x * r) (by rw [norm_mul,point_unit,one_mul,Complex.norm_real,Real.norm_of_nonneg hr.le])
    simp only [norm_mul,mask,Complex.norm_conj,point_unit,mul_one]
    simpa only [mul_assoc] using ht
  · simp
end InjectiveSample
end
end AuxNiceness.C3

/- Circle5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace InjectiveSample
theorem circle (R : Finset ℕ) (F : ℕ → ℕ → ℂ) (r : ℕ → ℝ)
    (l : List ℕ) (hl : l.Nodup) (hr : ∀ i ∈ l, 0 < r i)
    (A : ℕ → ℂ) {M : ℝ}
    (h : ∀ z : ℕ → ℂ, (∀ i ∈ l, ‖z i‖ = r i) →
      ‖∏ d ∈ R, ((∑ i ∈ l.toFinset, z i * F i d) + A d)‖ ≤ M) :
    (∏ i ∈ l.toFinset, r i) * ‖coefficient F A l R‖ ≤ M := by
  induction l using List.reverseRecOn generalizing A with
  | nil => simpa [coefficient] using (h (fun _ => 0) (by simp))
  | append_singleton l j ih =>
    have hj : j ∉ l := fun hj => (List.nodup_append.mp hl).2.2 j hj j (by simp) rfl
    have hn := (List.nodup_append.mp hl).1
    have h₁ : ∀ i ∈ l, 0 < r i := fun i hi => hr i (by simp [hi])
    have hp : 0 < ∏ i ∈ l.toFinset, r i := prod_pos fun i hi => h₁ i (List.mem_toFinset.mp hi)
    rw [List.toFinset_append,List.toFinset_cons,List.toFinset_nil,insert_empty_eq,union_singleton,
      prod_insert (by simpa using hj : j ∉ l.toFinset),mul_comm (r j),mul_assoc,
      ← le_div_iff₀' hp]
    apply extract_bound F A j (hr j (by simp))
    intro w hw
    rw [le_div_iff₀' hp]
    apply ih hn h₁
    intro z hz
    let y := fun i => if i=j then w else z i
    have hy : ∀ i ∈ l++[j], ‖y i‖ = r i := by
      intro i hi
      by_cases e : i=j
      · simp [y,e,hw]
      · simp only [y,e,↓reduceIte]
        exact hz i (by simpa [e] using hi)
    apply le_trans _ (h y hy)
    apply le_of_eq
    congr 1
    apply prod_congr rfl
    intro d _
    rw [List.toFinset_append,List.toFinset_cons,List.toFinset_nil,insert_empty_eq,union_singleton,
      sum_insert (by simpa using hj : j ∉ l.toFinset)]
    have he : (∑ i ∈ l.toFinset, y i * F i d) = ∑ i ∈ l.toFinset, z i * F i d := by
      apply sum_congr rfl
      intro i hi
      have hne : i ≠ j := by rintro rfl;exact hj (List.mem_toFinset.mp hi)
      simp [y,hne]
    rw [he,show y j=w by simp [y]]
    ring
end InjectiveSample
end
end AuxNiceness.C3

/- Product5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace InjectiveSample
open Real
theorem factor (w : ℂ) : ‖w+1‖ ≤ exp (w.re+‖w‖^2/2) := by
  apply le_of_sq_le_sq _ (exp_pos _).le
  rw [← Complex.normSq_eq_norm_sq,Complex.normSq_add,Complex.normSq_one,
    map_one,mul_one,Complex.normSq_eq_norm_sq,pow_two (exp _),← exp_add]
  linarith only [add_one_le_exp (w.re+‖w‖^2/2+(w.re+‖w‖^2/2))]

theorem product_bound (R : Finset ℕ) (u : ℕ → ℂ) :
    ‖∏ d ∈ R, (u d+1)‖ ≤ exp (‖∑ d ∈ R, u d‖ + (∑ d ∈ R, ‖u d‖^2)/2) := by
  rw [norm_prod]
  apply (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun d _ => factor (u d))).trans
  rw [← exp_sum,exp_le_exp,sum_add_distrib,← Complex.re_sum]
  simp only [div_eq_mul_inv,← sum_mul]
  exact add_le_add (Complex.re_le_norm _) le_rfl

theorem flat_bound (R I : Finset ℕ) (F : ℕ → ℕ → ℂ) (z : ℕ → ℂ) {r η : ℝ}
    (hz : ∀ i ∈ I, ‖z i‖=r) (hr : 0 ≤ r)
    (hf : ∀ i ∈ I, ∀ d ∈ R, ‖F i d‖ ≤ 1)
    (hm : ∀ i ∈ I, ‖∑ d ∈ R, F i d‖ ≤ R.card*η)
    (h₁ : r*(R.card*η)=1) (h₂ : I.card ≤ (R.card:ℝ)*η^2) :
    ‖∏ d ∈ R, ((∑ i ∈ I, z i*F i d)+1)‖ ≤ exp (2*I.card) := by
  have hlin : ‖∑ d ∈ R, ∑ i ∈ I, z i*F i d‖ ≤ (I.card:ℝ) := by
    rw [sum_comm]
    apply (norm_sum_le _ _).trans
    apply le_trans (b:=∑ _i ∈ I, (1:ℝ))
    · apply sum_le_sum
      intro i hi
      rw [← mul_sum,norm_mul,hz i hi]
      exact (mul_le_mul_of_nonneg_left (hm i hi) hr).trans h₁.le
    simp
  have hquad : ∑ d ∈ R, ‖∑ i ∈ I, z i*F i d‖^2 ≤ (I.card:ℝ) := by
    apply le_trans (b:=∑ _d ∈ R, (I.card*r)^2)
    · apply sum_le_sum
      intro d hd
      apply pow_le_pow_left₀ (norm_nonneg _)
      apply (norm_sum_le _ _).trans
      rw [← nsmul_eq_mul,← sum_const]
      apply sum_le_sum
      intro i hi
      rw [norm_mul,hz i hi]
      exact mul_le_of_le_one_right hr (hf i hi d hd)
    rw [sum_const,nsmul_eq_mul]
    have h := mul_le_mul_of_nonneg_left h₂ (by positivity : 0 ≤ (R.card:ℝ)*I.card*r^2)
    calc
      _ ≤ (I.card:ℝ)*(r*(R.card*η))^2 := by linarith only [h]
      _ = _ := by rw [h₁,one_pow,mul_one]
  apply (product_bound R (fun d => ∑ i ∈ I, z i * F i d)).trans
  rw [exp_le_exp]
  linarith only [hlin,hquad,Nat.cast_nonneg (α:=ℝ) I.card]
end InjectiveSample
end
end AuxNiceness.C3

/- Inject5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace InjectiveSample
open Real
def meanNorm (R : Finset ℕ) (F : ℕ → ℕ → ℂ) (l : List ℕ) :=
  ‖coefficient F (fun _ => 1) l R‖ / R.card.descFactorial l.length

theorem constant_one (l : List ℕ) (R : Finset ℕ) :
    coefficient (fun _ _ => 1) (fun _ => 1) l R = R.card.descFactorial l.length := by
  induction l generalizing R with
  | nil => simp [coefficient]
  | cons i l ih =>
    rw [coefficient]
    simp only [one_mul,ih,List.length_cons,Nat.descFactorial_succ,Nat.cast_mul]
    have hh : (∑ d ∈ R, (((R.erase d).card.descFactorial l.length:ℕ):ℂ)) =
        ∑ _d ∈ R, (((R.card-1).descFactorial l.length:ℕ):ℂ) := by
      apply sum_congr rfl
      intro d hd
      rw [card_erase_of_mem hd]
    rw [hh,sum_const,nsmul_eq_mul]
    exact_mod_cast (show R.card * (R.card-1).descFactorial l.length =
      (R.card-l.length) * R.card.descFactorial l.length by
      rw [← Nat.descFactorial_succ]
      cases R.card with
      | zero => simp
      | succ n => rw [Nat.succ_descFactorial_succ,Nat.succ_sub_one])

theorem injective_bound (R : Finset ℕ) (F : ℕ → ℕ → ℂ) (l : List ℕ) (hl : l.Nodup)
    (hn : 0 < R.card) (hs : 2*l.length ≤ R.card)
    {η : ℝ} (hη : 0 < η)
    (hf : ∀ i ∈ l, ∀ d ∈ R, ‖F i d‖ ≤ 1)
    (hm : ∀ i ∈ l, ‖∑ d ∈ R, F i d‖ ≤ R.card*η)
    (h₂ : l.length ≤ (R.card:ℝ)*η^2) :
    meanNorm R F l ≤ (2*exp 2*η)^l.length := by
  let r : ℝ := 1/(R.card*η)
  have hr : 0 < r := by unfold r;positivity
  have h₁ : r*(R.card*η)=1 := one_div_mul_cancel (by positivity)
  have h := circle R F (fun _ => r) l hl (fun _ _ => hr) (fun _ => 1)
    (M:=exp (2*l.length)) (by
      intro z hz
      rw [← List.toFinset_card_of_nodup hl]
      exact flat_bound R l.toFinset F z (fun i hi => hz i (List.mem_toFinset.mp hi)) hr.le
        (fun i hi => hf i (List.mem_toFinset.mp hi)) (fun i hi => hm i (List.mem_toFinset.mp hi))
        h₁ (by rwa [List.toFinset_card_of_nodup hl]))
  rw [prod_const,List.toFinset_card_of_nodup hl,mul_comm (2:ℝ),exp_nat_mul] at h
  have hd : (0:ℝ) < R.card.descFactorial l.length := by
    exact_mod_cast Nat.descFactorial_pos.mpr (by omega : l.length ≤ R.card)
  have hx : ((R.card:ℝ)/2)^l.length ≤ R.card.descFactorial l.length := by
    have he : (R.card:ℝ)/2 ≤ ((R.card+1-l.length:ℕ):ℝ) := by
      rw [div_le_iff₀ (by norm_num)]
      exact_mod_cast (by omega : R.card ≤ (R.card+1-l.length)*2)
    exact (pow_le_pow_left₀ (by positivity) he _).trans (by exact_mod_cast Nat.pow_sub_le_descFactorial _ _)
  unfold meanNorm
  rw [div_le_iff₀ hd]
  apply le_of_mul_le_mul_left _ (pow_pos hr l.length)
  apply h.trans
  apply le_trans _ (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left hx (by positivity : 0 ≤ (2*exp 2*η)^l.length)) (pow_pos hr _).le)
  rw [← mul_pow,← mul_pow,show r*(2*exp 2*η*(R.card/2)) = exp 2 by
    calc
      _ = r*(R.card*η)*exp 2 := by ring
      _ = _ := by rw [h₁,one_mul]]
end InjectiveSample
end
end AuxNiceness.C3

/- Average5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real InjectiveSample PhaseCode
namespace Draw
def testNorm (b g v k p q : ℕ) (I : Finset ℕ) (z : ℕ) :=
  meanNorm (unused b (history b g v k z)) (fun j d => PhaseCode.freq b p q j ^ d) I.toList

theorem row_bound {b g v k p q z : ℕ} {I : Finset ℕ} (H : GuardBounds b g v)
    (hi : I.Nonempty) (hn : 2*I.card ≤ freeSize b g v-k) (hz : z ∈ rows b g v k) :
    let N : ℝ := (freeSize b g v-k:ℕ)
    let μ := I.sup' hi (magnitude b g v k p q z)
    testNorm b g v k p q I z ≤
      (2*exp 2)^I.card * (μ^I.card + (√(I.card/N))^I.card) := by
  intro N μ
  have he := exact_size H hz
  have hp := card_pos.mpr hi
  have hN : 0 < N := by unfold N;exact_mod_cast (by omega : 0 < freeSize b g v-k)
  let y := √(I.card/N)
  have hy : 0 < y := by unfold y;positivity
  have hm : 0 ≤ μ := by
    obtain ⟨j,_,hj⟩ := exists_mem_eq_sup' hi (magnitude b g v k p q z)
    unfold μ;rw [hj];unfold magnitude;positivity
  let η := max μ y
  have hη : 0 < η := hy.trans_le (le_max_right _ _)
  unfold testNorm
  apply le_trans (injective_bound _ _ _ I.nodup_toList (by omega)
    (by rw [length_toList];omega) hη (fun j _ d _ => (phase_norm _ _ _ _ _).le) _ _)
  · rw [length_toList,mul_pow]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    change η^I.card ≤ μ^I.card + y^I.card
    unfold η;rcases max_choice μ y with e|e <;> rw [e] <;> simp [pow_nonneg hm,pow_nonneg hy.le]
  · intro i h
    have hi' := mem_toList.mp h
    have hh : magnitude b g v k p q z i ≤ η :=
      (le_sup' (magnitude b g v k p q z) hi').trans (le_max_left _ _)
    rw [he,mul_comm]
    exact (div_le_iff₀ hN).mp hh
  · rw [he,length_toList]
    have h := pow_le_pow_left₀ hy.le (le_max_right μ y) 2
    rw [show y^2 = I.card/N from Real.sq_sqrt (by positivity)] at h
    rw [mul_comm]
    exact (div_le_iff₀ hN).mp h

theorem active_average {b g v k p q t : ℕ} {R : ℤ} (H : GuardBounds b g v)
    (hb : 40 ≤ b) (hq : 0 < q) (hr : 1 ≤ R)
    (hi : (active b p q t R).Nonempty)
    (hn : 2*(active b p q t R).card ≤ freeSize b g v-k) :
    let N : ℝ := (freeSize b g v-k:ℕ)
    let I := active b p q t R
    (∑ z ∈ rows b g v k, testNorm b g v k p q I z) ≤
      (rows b g v k).card * ((2*exp 2)^I.card *
        (I.card * (4*prefactor*scalePower (32/R) N I.card ^ I.card) + (√(I.card/N))^I.card)) := by
  intro N I
  have h := maximum_power H hb hq hr hi (by omega : (active b p q t R).card ≤ freeSize b g v-k)
  apply le_trans (sum_le_sum fun z hz => row_bound (p:=p) (q:=q) H hi hn hz)
  simp only [← mul_sum,sum_add_distrib,sum_const,nsmul_eq_mul]
  rw [mul_left_comm ((rows b g v k).card:ℝ),mul_add ((rows b g v k).card:ℝ)]
  exact mul_le_mul_of_nonneg_left (add_le_add h le_rfl) (by positivity)
end Draw
end
end AuxNiceness.C3

/- Expose5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace InjectiveSample
theorem blocks_real (n q : ℕ) (f : ℕ → ℝ) :
    ∑ i ∈ range (q*n), f i = ∑ j ∈ range n, ∑ i ∈ range q, f (q*j+i) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.mul_succ,sum_range_add,ih,sum_range_succ _ n]

theorem expose {b : ℕ} (hb : 0 < b) (F : ℕ → ℕ → ℂ) (hf : ∀ j d, ‖F j d‖=1)
    (l u : List ℕ) (D : Finset ℕ) (hd : D ⊆ range b) :
    ‖coefficient F (fun _ => 1) (l++u) D‖ ≤
      ∑ x ∈ range (b^l.length), pass D (lowDigits b x l.length) *
        ‖coefficient F (fun _ => 1) u (D \ (lowDigits b x l.length).toFinset)‖ := by
  induction l generalizing D with
  | nil => simp [lowDigits,pass,test]
  | cons i l ih =>
    rw [List.cons_append,coefficient,List.length_cons,pow_succ',blocks_real,sum_comm]
    apply (norm_sum_le _ _).trans
    refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg hd ?_)
    case refine_2 => exact fun _ _ _ => sum_nonneg fun _ _ => mul_nonneg (pass_bounds _ _).1 (norm_nonneg _)
    apply sum_le_sum
    intro a ha
    rw [norm_mul,hf,one_mul]
    apply (ih _ ((erase_subset a D).trans hd)).trans
    apply sum_le_sum
    intro x _
    have e : lowDigits b (b*x+a) (l.length+1) = a::lowDigits b x l.length := by
      rw [add_comm (b*x),show l.length+1=1+l.length by omega,low_cat,pow_one,
        Nat.add_mul_div_left _ _ hb,Nat.div_eq_of_lt (mem_range.mp (hd ha)),zero_add]
      simp [lowDigits,dig,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (mem_range.mp (hd ha))]
    have hu (w : List ℕ) : D \ (a::w).toFinset = D.erase a \ w.toFinset := by
      ext d;simp;tauto
    rw [e,hu,pass,pass,test_cons,ite_eq_left ha]

theorem exchange (F : ℕ → ℕ → ℂ) (A : ℕ → ℂ) (R : Finset ℕ)
    {l u : List ℕ} (h : l.Perm u) :
    coefficient F A l R = coefficient F A u R := by
  induction h generalizing R with
  | nil => rfl
  | cons i _ ih =>
    rw [coefficient,coefficient];exact sum_congr rfl fun d _ => by rw [ih]
  | swap i j l =>
    have expand (a c : ℕ) :
        coefficient F A (a::c::l) R =
        ∑ d ∈ R, ∑ e ∈ R, if e ≠ d then
          F a d * (F c e * coefficient F A l ((R.erase d).erase e)) else 0 := by
      rw [coefficient]
      apply sum_congr rfl
      intro d _
      rw [coefficient,mul_sum,← sum_filter,filter_ne']
    rw [expand,expand,sum_comm]
    apply sum_congr rfl
    intro d _
    apply sum_congr rfl
    intro e _
    rw [erase_right_comm,mul_left_comm];simp only [ne_comm]
  | trans _ _ ih jh => exact (ih _).trans (jh _)
end InjectiveSample
end
end AuxNiceness.C3

/- Link5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Draw
open InjectiveSample
theorem rows_sum (b g v k : ℕ) (f : Finset ℕ → ℝ) :
    (∑ z ∈ rows b g v k, f (unused b (history b g v k z))) =
    ∑ n ∈ Jset b g v, ∑ x ∈ range (b^k), pass (freeDigits b g v n) (lowDigits b x k) *
      f (freeDigits b g v n \ (lowDigits b x k).toFinset) := by
  unfold rows
  rw [sum_filter,sum_image inject.injOn,sum_product]
  apply sum_congr rfl
  intro n _
  apply sum_congr rfl
  intro x _
  have he : unused b (history b g v k (encode (n,x))) =
      freeDigits b g v n \ (lowDigits b x k).toFinset := by
    ext d;simp [history,encode,unused,freeDigits];tauto
  rw [he]
  simp only [encode,Nat.unpair_pair,pass,test,Nat.cast_ite,Nat.cast_one,Nat.cast_zero]
  split <;> simp

theorem order_split {t : ℕ} {I : Finset ℕ} (hi : I ⊆ range t) :
    (List.range t).Perm (((range t) \ I).toList ++ I.toList) := by
  apply (List.perm_ext_iff_of_nodup List.nodup_range _).mpr
  · intro a
    simp only [List.mem_range,List.mem_append,mem_toList,mem_sdiff,mem_range]
    have hh : a ∈ I → a < t := fun h => mem_range.mp (hi h)
    tauto
  rw [List.nodup_append]
  refine ⟨nodup_toList _,nodup_toList _,?_⟩
  intro a ha c hc e
  subst c
  exact (mem_sdiff.mp (mem_toList.mp ha)).2 (mem_toList.mp hc)

theorem reduce_rows {b g v t : ℕ} (H : GuardBounds b g v) {I : Finset ℕ}
    (hi : I ⊆ range t) (F : ℕ → ℕ → ℂ) (hf : ∀ i d, ‖F i d‖ = 1) :
    (∑ n ∈ Jset b g v, ‖coefficient F (fun _ => 1) (List.range t) (freeDigits b g v n)‖) ≤
    ∑ z ∈ rows b g v (t-I.card),
      ‖coefficient F (fun _ => 1) I.toList (unused b (history b g v (t-I.card) z))‖ := by
  rw [rows_sum _ _ _ _ (fun D => ‖coefficient F (fun _ => 1) I.toList D‖)]
  apply sum_le_sum
  intro n _
  have hb := H.base
  rw [exchange _ _ _ (order_split hi)]
  have h := expose (by omega : 0 < b) F hf ((range t \ I).toList) I.toList
    (freeDigits b g v n) sdiff_subset
  rwa [length_toList,card_sdiff_of_subset hi,card_range] at h
end Draw
end
end AuxNiceness.C3

/- Normalize5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Draw
open InjectiveSample

theorem normalize {b g v t p q : ℕ} (H : GuardBounds b g v)
    {I : Finset ℕ} (hi : I ⊆ range t) (ht : t ≤ freeSize b g v) (M : ℝ)
    (h : (∑ z ∈ rows b g v (t-I.card), testNorm b g v (t-I.card) p q I z) ≤
      (rows b g v (t-I.card)).card*M) :
    (∑ n ∈ Jset b g v, meanNorm (freeDigits b g v n) (fun j d => PhaseCode.freq b p q j ^ d)
        (List.range t)) ≤ (Jset b g v).card*M := by
  let F := fun j d : ℕ => PhaseCode.freq b p q j ^ d
  let k := t-I.card
  let D := freeSize b g v
  let J := Jset b g v
  let S := rows b g v k
  let U := fun z => unused b (history b g v k z)
  have hc : I.card ≤ t := by simpa using card_le_card hi
  have hk : k+I.card = t := Nat.sub_add_cancel hc
  have hn : I.card ≤ D-k := by unfold D;omega
  have hd : (0:ℝ) < D.descFactorial t := by exact_mod_cast Nat.descFactorial_pos.mpr ht
  have hr : (0:ℝ) < (D-k).descFactorial I.card := by exact_mod_cast Nat.descFactorial_pos.mpr hn
  have eq₁ : (∑ n ∈ J, meanNorm (freeDigits b g v n) F (List.range t)) =
      (∑ n ∈ J, ‖coefficient F (fun _ => 1) (List.range t) (freeDigits b g v n)‖) /
      D.descFactorial t := by
    rw [div_eq_mul_inv,sum_mul]
    apply sum_congr rfl
    intro n hn'
    rw [meanNorm,H.free_count hn',List.length_range,div_eq_mul_inv]
  have eq₂ : (∑ z ∈ S, testNorm b g v k p q I z) =
      (∑ z ∈ S, ‖coefficient F (fun _ => 1) I.toList (U z)‖) / (D-k).descFactorial I.card := by
    rw [div_eq_mul_inv,sum_mul]
    apply sum_congr rfl
    intro z hz
    rw [testNorm,meanNorm,exact_size H hz,length_toList,div_eq_mul_inv]
  change (∑ z ∈ S, testNorm b g v k p q I z) ≤ (S.card:ℝ)*M at h
  rw [eq₂,div_le_iff₀ hr] at h
  change (∑ n ∈ J, meanNorm (freeDigits b g v n) F (List.range t)) ≤ (J.card:ℝ)*M
  rw [eq₁,div_le_iff₀ hd]
  apply (reduce_rows H hi F (fun j d => PhaseCode.phase_norm _ _ _ _ _)).trans
  apply h.trans
  have hs : S.card=J.card * D.descFactorial k := row_count H
  have he : (D.descFactorial k:ℝ)*(D-k).descFactorial I.card=D.descFactorial t := by
    rw [← Nat.cast_mul,join_desc (by omega : k+I.card ≤ D),hk]
  rw [hs,Nat.cast_mul,← he]
  exact le_of_eq (by ring)
end Draw
end
end AuxNiceness.C3

/- Rational5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace InjectiveSample
theorem blocks_complex (n q : ℕ) (f : ℕ → ℂ) :
    ∑ i ∈ range (q*n), f i = ∑ j ∈ range n, ∑ i ∈ range q, f (q*j+i) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.mul_succ,sum_range_add,ih,sum_range_succ _ n]

theorem encode_sum {b : ℕ} (hb : 0 < b) (p q t j : ℕ) (D : Finset ℕ) (hd : D ⊆ range b) :
    coefficient (fun i d => PhaseCode.freq b p q i ^ d) (fun _ => 1)
      ((List.range t).map (fun i => j+i)) D =
    ∑ x ∈ range (b^t), (test D (lowDigits b x t):ℂ) * PhaseCode.freq b p q j ^ x := by
  induction t generalizing j D with
  | zero => simp [coefficient,test,lowDigits]
  | succ t ih =>
    have he : (List.range (t+1)).map (fun i => j+i) =
        j::(List.range t).map (fun i => j+1+i) := by
      rw [List.range_succ_eq_map,List.map_cons,List.map_map]
      congr 1
      apply List.map_congr_left
      intros;simp [Function.comp];omega
    rw [he,coefficient,pow_succ',blocks_complex,sum_comm]
    have eq : D=(range b).filter (· ∈ D) := by
      ext d;rw [mem_filter];exact (and_iff_right_of_imp fun h => hd h).symm
    conv => lhs;arg 1;rw [eq]
    rw [sum_filter]
    apply sum_congr rfl
    intro a ha
    have word (x : ℕ) : lowDigits b (b*x+a) (t+1) = a::lowDigits b x t := by
      rw [add_comm (b*x),show t+1=1+t by omega,low_cat,pow_one,
        Nat.add_mul_div_left _ _ hb,Nat.div_eq_of_lt (mem_range.mp ha),zero_add]
      simp [lowDigits,dig,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (mem_range.mp ha)]
    by_cases hh : a ∈ D
    · rw [ite_eq_left hh,ih (j+1) _ ((erase_subset a D).trans hd),mul_sum]
      apply sum_congr rfl
      intro x _
      have hq : PhaseCode.freq b p q (j+1)=PhaseCode.freq b p q j ^ b := by
        unfold PhaseCode.freq;rw [← pow_mul,pow_succ,mul_right_comm (b^j)]
      rw [word,test_cons,ite_eq_left hh,hq,pow_add,pow_mul]
      ring
    · simp [word,test_cons,hh]

def rationalMean (b p q t : ℕ) (D : Finset ℕ) :=
  ‖∑ x ∈ range (b^t), (test D (lowDigits b x t):ℂ) * rootZ q ^ (p*x)‖ /
    D.card.descFactorial t

theorem literal_mean {b : ℕ} (hb : 0 < b) (p q t : ℕ) (D : Finset ℕ) (hd : D ⊆ range b) :
    meanNorm D (fun i d => PhaseCode.freq b p q i ^ d) (List.range t) =
    rationalMean b p q t D := by
  have h := encode_sum hb p q t 0 D hd
  simp only [Nat.zero_add,List.map_id_fun',id_eq,PhaseCode.freq,pow_zero,one_mul,← pow_mul] at h
  rw [meanNorm,List.length_range]
  simp only [PhaseCode.freq,← pow_mul]
  rw [h];rfl
end InjectiveSample
end
end AuxNiceness.C3

/- Result5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real PhaseCode InjectiveSample

def repeatedBound (N : ℝ) (R : ℤ) (s : ℕ) :=
  (2*exp 2)^s * (s * (4*Draw.prefactor * Draw.scalePower (32/R) N s ^ s) +
    (√(s/N))^s)

def phaseMean (b g v p q t : ℕ) :=
  (∑ n ∈ Jset b g v, rationalMean b p q t (freeDigits b g v n)) / (Jset b g v).card

theorem GuardBounds.phase_bound {b g v p q t m : ℕ} {R : ℤ} (H : GuardBounds b g v)
    (hb : 40 ≤ b) (hp : 0 < p) (hpq : p < q) (hc : q.Coprime b)
    (hr : 1 ≤ R) (hR : 2*R^2 ≤ (b:ℤ)) (hm : q ≤ b^m) (ht : 3*m ≤ t)
    (hsize : 2*t ≤ freeSize b g v) :
    let s := (active b p q t R).card
    let N := freeSize b g v-(t-s)
    0 < s ∧ (support b p q t).card ≤ 3*s ∧
    phaseMean b g v p q t ≤ repeatedBound N R s := by
  let I := active b p q t R
  intro s N
  have hi : I ⊆ range t := fun i h => (mem_filter.mp (mem_filter.mp h).1).1
  have hn : s ≤ t := by simpa [s,I] using card_le_card hi
  obtain ⟨ha,hs⟩ := Draw.active_nonempty hp hpq hc hr hR hm ht
  have hw : 2*I.card ≤ freeSize b g v-(t-I.card) := by
    change 2*s ≤ freeSize b g v-(t-s);omega
  refine ⟨card_pos.mpr ha,hs,?_⟩
  have h := Draw.active_average H hb (by omega : 0 < q) hr ha hw
  have he := Draw.normalize (p:=p) (q:=q) H hi (by omega) (repeatedBound N R s) h
  unfold phaseMean
  rw [div_le_iff₀ H.positive,mul_comm]
  apply le_trans _ he
  apply sum_le_sum
  intro n _
  exact (literal_mean (by omega : 0 < b) p q t _ sdiff_subset).symm.le

theorem power_phase {b s G p q t m : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (he' : ¬ 4 ∣ s)
    (hp : 0 < p) (hpq : p < q) (hc : q.Coprime b)
    (hm : q ≤ b^m) (ht : 3*m ≤ t) (hsize : 2*t ≤ rootLen b) :
    let g := gapFor b s G
    let v := extraFor b s
    let R := (2:ℤ)^(s/4)
    let a := (active b p q t R).card
    let N := freeSize b g v-(t-a)
    0 < a ∧ (support b p q t).card ≤ 3*a ∧
    phaseMean b g v p q t ≤ repeatedBound N R a := by
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hR : 2*((2:ℤ)^(s/4))^2 ≤ b := by
    rw [he,Nat.cast_pow,Nat.cast_ofNat,← pow_mul,← pow_succ']
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  exact (guard_bounds he hs hg he').phase_bound (by omega) hp hpq hc
    (one_le_pow₀ (by norm_num)) hR hm ht (by unfold freeSize;omega)
end
end AuxNiceness.C3

/- Decay5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real Draw
def phaseConstant : ℝ := (1+8*prefactor)*(2*exp 2)*(2*exp 1)*5000

theorem phase_constant_large : 1 ≤ phaseConstant := by
  have h : 1 ≤ prefactor := by
    unfold prefactor
    linarith only [constant_nonneg]
  unfold phaseConstant
  have e := one_le_exp (show (0:ℝ) ≤ 2 by norm_num)
  have f := one_le_exp (show (0:ℝ) ≤ 1 by norm_num)
  exact one_le_mul_of_one_le_of_one_le
    (one_le_mul_of_one_le_of_one_le
      (one_le_mul_of_one_le_of_one_le (by linarith) (by linarith)) (by linarith)) (by norm_num)

theorem absorb_factor {s : ℕ} (hs : 1 ≤ s) :
    (s:ℝ)*(4*prefactor)+1 ≤ (1+8*prefactor)^s := by
  have hp : 1 ≤ prefactor := by unfold prefactor;linarith only [constant_nonneg]
  have h : (s:ℝ)+1 ≤ 2^s := by
    exact_mod_cast (show s+1 ≤ 2^s from Nat.lt_two_pow_self)
  calc
    _ ≤ 2^s * (4*prefactor) := by
      have hz := mul_le_mul_of_nonneg_right h (by linarith : (0:ℝ) ≤ 4*prefactor)
      linarith only [hz,hp]
    _ ≤ (2:ℝ)^s * (4*prefactor)^s := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      simpa only [pow_one] using pow_le_pow_right₀ (by linarith : (1:ℝ) ≤ 4*prefactor) hs
    _ ≤ _ := by
      rw [← mul_pow]
      exact pow_le_pow_left₀ (by linarith) (by linarith) _

theorem bound_simple {s : ℕ} {R : ℤ} {N x : ℝ} (hs : 1 ≤ s) (hr : 1 ≤ R)
    (hx : 0 ≤ x) (ha : 32/(R:ℝ) ≤ 64*x) (hy : √(s/N) ≤ 4*x) :
    repeatedBound N R s ≤ (phaseConstant*x)^s := by
  let y := √(s/N)
  let z := scalePower (32/R) N s
  have hr' : (0:ℝ) < R := by exact_mod_cast (by omega : (0:ℤ) < R)
  have hp : 0 ≤ prefactor := by unfold prefactor;linarith only [constant_nonneg]
  have h₁ : y ≤ z := by
    unfold z scalePower
    change y ≤ 2*exp 1*(32/(R:ℝ)+1024*y)
    have h : 0 ≤ y := by unfold y; positivity
    have he : 1 ≤ 2*exp 1 := by linarith [one_le_exp (show (0:ℝ) ≤ 1 by norm_num)]
    apply le_trans _ (le_mul_of_one_le_left (by positivity) he)
    linarith [show (0:ℝ) ≤ 32/R by positivity]
  have h₂ : z ≤ 2*exp 1*(5000*x) := by
    unfold z scalePower
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    linarith only [hx,ha,hy]
  have hz : 0 ≤ z := (Real.sqrt_nonneg _).trans h₁
  unfold repeatedBound
  calc
    _ ≤ (2*exp 2)^s * (((s:ℝ)*(4*prefactor)+1)*z^s) := by
      rw [add_mul,one_mul,mul_assoc (s:ℝ)]
      exact mul_le_mul_of_nonneg_left (add_le_add le_rfl (pow_le_pow_left₀ (sqrt_nonneg _) h₁ s)) (by positivity)
    _ ≤ (2*exp 2)^s * ((1+8*prefactor)^s*(2*exp 1*(5000*x))^s) := by
      exact mul_le_mul_of_nonneg_left (mul_le_mul (absorb_factor hs)
        (pow_le_pow_left₀ hz h₂ s) (pow_nonneg hz s) (by positivity)) (by positivity)
    _ = _ := by rw [← mul_pow,← mul_pow];unfold phaseConstant;ring
end
end AuxNiceness.C3

/- Sparse5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open Real
theorem bound_decay {s k : ℕ} {R : ℤ} {N b : ℝ}
    (hs : 1 ≤ s) (hk : s ≤ k) (hk' : k ≤ 3*s)
    (hr : 1 ≤ R) (hb : 0 < b) (hR : b ≤ 16*(R:ℝ)^4) (hN : b ≤ 16*N)
    (hc : phaseConstant^8*k ≤ b) :
    repeatedBound N R s ^ 24 ≤ ((k:ℝ)/b)^k := by
  have hr' : (0:ℝ) < R := by exact_mod_cast (by omega : (0:ℤ) < R)
  have hn : 0 < N := by linarith
  have ha : (s:ℝ) ≤ k := by exact_mod_cast hk
  have hd : (1:ℝ) ≤ k := by exact_mod_cast (by omega : 1 ≤ k)
  have hu : (k:ℝ)/b ≤ 1 := (div_le_one hb).mpr
    ((le_mul_of_one_le_left (by positivity) (one_le_pow₀ phase_constant_large)).trans hc)
  let x := √(√((k:ℝ)/b))
  have hx : 0 ≤ x := by unfold x;positivity
  have h₄ : x^4 = (k:ℝ)/b := by
    rw [show 4=2*2 by decide,pow_mul]
    unfold x;rw [sq_sqrt (by positivity),sq_sqrt (by positivity)]
  have h₁ : 32/(R:ℝ) ≤ 64*x := by
    apply le_of_pow_le_pow_left₀ (by decide : 4 ≠ 0) (by positivity)
    rw [div_pow,mul_pow,h₄,← mul_div_assoc,div_le_div_iff₀ (by positivity) hb]
    linarith only [hR,mul_le_mul_of_nonneg_right hd (pow_nonneg hr'.le 4)]
  have h₂ : √(s/N) ≤ 4*x := by
    apply sqrt_le_iff.mpr
    refine ⟨by positivity,?_⟩
    rw [mul_pow]
    have hz : x ≤ 1 := sqrt_le_one.mpr (sqrt_le_one.mpr hu)
    apply le_trans _ (mul_le_mul_of_nonneg_left
      (pow_le_pow_of_le_one hx hz (by decide : 2 ≤ 4)) (by norm_num : (0:ℝ) ≤ 4^2))
    rw [h₄,← mul_div_assoc,div_le_div_iff₀ hn hb]
    linarith only [mul_le_mul_of_nonneg_right ha hb.le,
      mul_le_mul_of_nonneg_left hN (by positivity : (0:ℝ) ≤ k)]
  have h₃ : (phaseConstant*x)^8 ≤ k/b := by
    rw [mul_pow,show x^8=(x^4)^2 by rw [← pow_mul],h₄,pow_two]
    rw [← mul_assoc,← mul_div_assoc (phaseConstant^8) (k:ℝ) b]
    have hz : phaseConstant^8*(k:ℝ)/b ≤ 1 := (div_le_one hb).mpr hc
    exact mul_le_of_le_one_left (by positivity : 0 ≤ (k:ℝ)/b) hz
  have h0 : 0 ≤ repeatedBound N R s := by
    have hp := constant_nonneg
    unfold repeatedBound Draw.scalePower Draw.prefactor
    positivity
  apply (pow_le_pow_left₀ h0 (bound_simple hs hr hx h₁ h₂) 24).trans
  rw [← pow_mul,show s*24=8*(3*s) by omega,pow_mul]
  exact (pow_le_pow_left₀ (by positivity) h₃ _).trans (pow_le_pow_of_le_one (by positivity) hu hk')
end
end AuxNiceness.C3

/- PowerDecay5 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
open PhaseCode

theorem phase_decay {b s G p q t m : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (he' : ¬ 4 ∣ s)
    (hp : 0 < p) (hpq : p < q) (hc : q.Coprime b)
    (hm : q ≤ b^m) (ht : 3*m ≤ t) (hsize : 2*t ≤ rootLen b)
    (budget : phaseConstant^8*(support b p q t).card ≤ (b:ℝ)) :
    let k := (support b p q t).card
    phaseMean b (gapFor b s G) (extraFor b s) p q t ^ 24 ≤ ((k:ℝ)/b)^k := by
  intro k
  let g := gapFor b s G
  let v := extraFor b s
  let R := (2:ℤ)^(s/4)
  let a := (active b p q t R).card
  let N := freeSize b g v-(t-a)
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 0 < (b:ℝ) := by exact_mod_cast (by omega : 0 < b)
  obtain ⟨ha,hk,hw⟩ := power_phase he hs hg he' hp hpq hc hm ht hsize
  have h₀ : 0 ≤ phaseMean b g v p q t := by
    unfold phaseMean
    exact div_nonneg (sum_nonneg fun n _ => by unfold InjectiveSample.rationalMean;positivity)
      (by positivity)
  apply (pow_le_pow_left₀ h₀ hw 24).trans
  have h₁ : a ≤ k := card_le_card (filter_subset _ _)
  have hr : 1 ≤ R := one_le_pow₀ (by norm_num)
  have hR : (b:ℝ) ≤ 16*(R:ℝ)^4 := by
    unfold R
    rw [he,Nat.cast_pow,Nat.cast_ofNat,Int.cast_pow,Int.cast_ofNat,← pow_mul,
      show (16:ℝ)=2^4 by norm_num,← pow_add]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  have hN : (b:ℝ) ≤ 16*(N:ℝ) := by
    have hh : b ≤ 16*N := by unfold N freeSize rootLen;unfold rootLen at hsize;omega
    exact_mod_cast hh
  exact bound_decay ha h₁ hk hr hb hR hN budget
end
end AuxNiceness.C3































































































