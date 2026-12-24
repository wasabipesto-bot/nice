import N4.ReadyRate
import LowComplete

/-!
# N4, part 2: the high law at an accuracy that tends to 0

The outside package proves `Niceness.Audit.Low.high_law : HighLaw g 1152 t`, the high-list estimate at
the fixed relative accuracy `1/20` (modules `LowHeadInit`, `LowComplete`). Here the same chain is run
with the parameter `etaR s` of `N4.ReadyRate`: the result is `high_law_rate`, the same estimate at
the relative accuracy `200000000000 * etaR s` (Lemmas C and HL of `Z12/N4-EXTERIOR.md`).

The proofs follow the package's `head_initial`, `head_band`, `single_class`, `class_estimate` and
`high_law` line by line. Its declarations `short_mass`, `len_range`, `same_lengths`, `band_lengths`
and `band_roots` are `private` there and are restated here with their proofs. Nothing of the package
is changed.
-/

noncomputable section
namespace N4
open Finset Niceness Niceness.Audit Niceness.Audit.Low Niceness.Audit.Completion Niceness.C3
  Niceness.Audit.Exterior
open scoped Classical

/-- Restated from the package's private `Low.short_mass` (module `LowHeadInit`). -/
theorem short_mass {b s n : ℕ} (hb : 0 < b)
    (hs : s ≤ b) (hs' : b ≤ s+2304) (hn : n ≤ s) :
    mass s b n ≤ 1 ∧ (b:ℝ) * (1 - mass s b n) ≤ (n:ℝ)*(2304+n) := by
  induction n with
  | zero => simp [mass]
  | succ n ih =>
    obtain ⟨hu,hl⟩ := ih (by omega)
    have hp := mass_pos (s := s) hb (show n ≤ s by omega)
    have hstep : (b:ℝ) * mass s b (n+1) =
        ((s:ℝ)-n) * mass s b n := by
      rw [mass_add]
      simp only [mass, Nat.descFactorial_one, pow_one,Nat.cast_sub (show n ≤ s by omega)]
      field_simp
    have hbs := Nat.cast_le (α := ℝ) |>.mpr hs
    have hbs' : (b:ℝ) ≤ s+2304 := by exact_mod_cast hs'
    constructor
    · apply (mul_le_mul_iff_right₀ (by positivity : 0 < (b:ℝ))).mp
      rw [hstep]
      exact mul_le_mul (by linarith [Nat.cast_nonneg (α := ℝ) n]) hu hp.le (by positivity)
    · push_cast
      have h : ((b:ℝ) - s+n) * mass s b n ≤ 2304+n :=
        (mul_le_of_le_one_right (by linarith [Nat.cast_nonneg (α := ℝ) n]) hu).trans
          (by linarith)
      linarith only [hl,h,hstep,Nat.cast_nonneg (α := ℝ) n]

/-- The start of the high list at a fixed depth `d ≤ 3840`, with relative error
`170000000000 * etaR s` (the package's private `head_initial` has `1/50`). -/
theorem head_initial_rate (B : LegalBand) {s d : ℕ} {μ : Fin B.b → ℕ}
    (hμ : D μ ≤ 4) (hsize : size μ ≤ B.b) (hsize' : B.b ≤ size μ + 2304)
    {F : Finset ℕ} (hF : F.card ≤ 2308) (hμ' : ∀ i : Fin B.b, i.val ∉ F → μ i = 1)
    (he : B.b=2^s) (hs : 120000 ≤ s) (hc : B.step=B.b-1) (hf : B.CompleteBand)
    (hl : d+13 ≤ B.L) (hd : d ≤ 3840) :
    |4 * B.law ⟨B.b,μ,hμ,hsize⟩ d - B.indices.card| ≤
      170000000000 * etaR s * B.indices.card := by
  let W := fun i => B.heads d 0 0 i
  let M := ∑ i ∈ B.indices, weight μ (W i)
  let m := mass (size μ) B.b (2*d)
  let N : ℝ := B.indices.card
  let P := fun i => headOK B.b (range (2*d)) F (B.slots d) (B.root i)
  have hN : 0 < N := B.card_pos
  have hb := large_base he hs
  have hη := etaR_pos s
  have hgood (i : ℕ) (hi : P i) : good F (W i) := by
    unfold W
    rw [B.slot_layout]
    constructor
    · refine List.Nodup.map_on ?_ List.nodup_range
      intro a ha c hc' h
      exact hi.2 (mem_range.mpr (List.mem_range.mp ha)) (mem_range.mpr (List.mem_range.mp hc')) h
    · intro x hx
      obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
      exact hi.1 a (mem_range.mpr (List.mem_range.mp ha))
  have hM : |M - N| ≤ 82844467200 * etaR s * N := by
    have hsum : M-N = ∑ i ∈ B.indices, (weight μ (W i)-1) := by
      rw [sum_sub_distrib,sum_const,nsmul_eq_mul,mul_one]
    rw [hsum]
    have hbound (i : ℕ) (_ : i ∈ B.indices) :
        |weight μ (W i)-1| ≤ 3*(if ¬P i then (1:ℝ) else 0) := by
      by_cases hp : P i
      · simp [hp,weight_good hμ' (hgood _ hp)]
      · rw [ite_eq_left hp,mul_one,abs_le]
        have hw := weight_bounds hμ (W i)
        constructor <;> linarith
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum hbound).trans ?_)
    rw [← mul_sum,sum_boole]
    have hh : ((B.indices.filter (fun i => ¬P i)).card:ℝ) ≤ 27614822400 * etaR s * N :=
      bad_heads_rate B he hs hc hf hl hd hF
    linarith only [hh]
  have hm : m ≤ 1 ∧ 1 - m ≤ 38338560 * etaR s := by
    have h := short_mass (by omega : 0 < B.b) hsize hsize' (show 2*d ≤ size μ by omega)
    have h₁ : (((2*d:ℕ):ℝ)*(2304 + (↑(2*d:ℕ):ℝ))) ≤ 76677120 := by
      exact_mod_cast (show (2*d)*(2304+2*d) ≤ 76677120 from
        (Nat.mul_le_mul (show 2*d ≤ 7680 by omega) (show 2304+2*d ≤ 9984 by omega)).trans
          (by norm_num))
    refine ⟨h.1,?_⟩
    have h₂ := two_le_base_etaR he (by omega : 9 ≤ s)
    have h₃ : 0 ≤ 1 - m := sub_nonneg.mpr h.1
    have h₄ : (1 - m) * 2 ≤ (1 - m) * ((B.b:ℝ) * etaR s) := mul_le_mul_of_nonneg_left h₂ h₃
    have h₅ : (B.b:ℝ) * (1 - m) * etaR s ≤ 76677120 * etaR s :=
      mul_le_mul_of_nonneg_right (h.2.trans h₁) hη.le
    linarith only [h₄,h₅]
  have heq : 4 * B.law ⟨B.b,μ,hμ,hsize⟩ d = M/m := by
    change 4 * ((∑ i ∈ B.indices, weight μ (W i) / 4)/m) = M/m
    rw [← sum_div,← mul_div_assoc,mul_div_cancel₀ _ (by norm_num)]
  rw [heq]
  change |M/m-N| ≤ 170000000000 * etaR s * N
  have hsmall := etaR_small hs
  have hmhalf : 1/2 ≤ m := by
    have e : (38338560:ℝ) * (1/(2:ℝ)^40) ≤ 1/2 := by norm_num
    have e' : 38338560 * etaR s ≤ 38338560 * (1/(2:ℝ)^40) :=
      mul_le_mul_of_nonneg_left hsmall (by norm_num)
    linarith only [hm.2,e,e']
  have hp : 0 < m := by linarith only [hmhalf]
  rw [div_sub' hp.ne',abs_div,abs_of_pos hp,div_le_iff₀ hp,abs_le]
  rw [abs_le] at hM
  have p1 : N * (1 - m) ≤ N * (38338560 * etaR s) := mul_le_mul_of_nonneg_left hm.2 hN.le
  have p2 : etaR s * N * (1/2) ≤ etaR s * N * m :=
    mul_le_mul_of_nonneg_left hmhalf (mul_nonneg hη.le hN.le)
  have p3 : 0 ≤ N * (1 - m) := mul_nonneg hN.le (sub_nonneg.mpr hm.1)
  have p4 : 0 ≤ etaR s * N := mul_nonneg hη.le hN.le
  constructor <;> linarith only [hM.1,hM.2,p1,p2,p3,p4]

/-- A complete class at accuracy `200000000000 * etaR s` (the package's `head_band` has `1/20`). -/
theorem head_band_rate (B : LegalBand) {s g : ℕ} {μ : Fin B.b → ℕ}
    (hμ : D μ ≤ 4) (hsize : size μ ≤ B.b) (hsize' : B.b ≤ size μ + 2304)
    {F : Finset ℕ} (hF : F.card ≤ 2308) (hμ' : ∀ i : Fin B.b, i.val ∉ F → μ i = 1)
    (he : B.b=2^s) (hs : 120000 ≤ s) (hc : B.step=B.b-1) (hf : B.CompleteBand)
    (hg : 3840 ≤ g) (hL : 2*g ≤ B.L) (hroom : 8*g ≤ B.b) :
    |(∑ i ∈ B.indices, weight μ (B.heads g 0 0 i)) / mass (size μ) B.b (2*g) -
      B.indices.card| ≤ 200000000000 * etaR s * B.indices.card := by
  let D : Bag := ⟨B.b,μ,hμ,hsize⟩
  have hb := large_base he hs
  have hη := etaR_pos s
  have hgap : 24*g ≤ s*(B.L-g-2) := by
    have h := Nat.mul_le_mul_right (B.L-g-2) hs
    omega
  obtain ⟨i,_,hi,hdiff⟩ := B.leading_transfer (A := 2) (T := 3840) he (by omega)
    le_rfl hg (by omega) hgap (D := D) rfl (by change B.b ≤ 2*(size μ-2*g); omega)
  have hstart : |4 * B.law D i - B.indices.card| ≤ 170000000000 * etaR s * B.indices.card :=
    head_initial_rate B hμ hsize hsize' hF hμ' he hs hc hf (by omega) hi
  have hv : 4 * (B.volume / (B.b:ℝ)^2) ≤ 32 * etaR s * B.indices.card := by
    have hu : (0:ℝ) < B.step := by exact_mod_cast B.hs
    have hbr : (0:ℝ) < B.b := by positivity
    have heq : (B.b:ℝ)^B.L / (B.b:ℝ)^2 = (B.b:ℝ)^(B.L-2) := by
      rw [div_eq_iff (by positivity), ← pow_add, Nat.sub_add_cancel (by omega : 2 ≤ B.L)]
    have h := (B.span_bounds he hs hc hf (by omega)).2.2.2
    have hstep : (B.step:ℝ) = (B.b:ℝ) - 1 := by
      rw [hc, Nat.cast_sub (show 1 ≤ B.b by omega), Nat.cast_one]
    have h2 := two_le_base_etaR he (by omega : 9 ≤ s)
    have h1 := etaR_le_one s
    have hexp : etaR s * ((B.b:ℝ) - 1) = (B.b:ℝ) * etaR s - etaR s := by ring
    have hst : (1:ℝ) ≤ etaR s * B.step := by
      rw [hstep,hexp]; linarith only [h2,h1]
    have hNst : (B.indices.card:ℝ) * 1 ≤ B.indices.card * (etaR s * B.step) :=
      mul_le_mul_of_nonneg_left hst B.card_pos.le
    rw [LegalBand.volume,div_right_comm,heq,← mul_div_assoc,div_le_iff₀ hu]
    unfold LegalBand.spanUnits at h
    linarith only [h,hNst]
  have heq : (∑ i ∈ B.indices, weight μ (B.heads g 0 0 i)) / mass (size μ) B.b (2*g) =
      4 * B.law D g := by
    change _ = 4 * ((∑ i ∈ B.indices, weight μ (B.heads g 0 0 i) / 4) / _)
    rw [← sum_div,← mul_div_assoc,mul_div_cancel₀ _ (by norm_num)]
    rfl
  rw [heq]
  refine (abs_sub_le _ (4 * B.law D i) _).trans ?_
  rw [← mul_sub,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 4)]
  have hηN : 0 ≤ etaR s * B.indices.card := mul_nonneg hη.le B.card_pos.le
  linarith only [hdiff,hv,hstart,hηN]

/-- Restated from the package's private `Low.len_range` (module `LowComplete`). -/
theorem len_range {b : ℕ} (hb : 2 ≤ b) {n t : ℕ} (ht : 0 < t) :
    len b n = t ↔ b^(t-1) ≤ n ∧ n < b^t := by
  constructor
  · intro h
    have hn : n ≠ 0 := by
      intro he
      simp [he,len] at h
      omega
    have h' := lt_pow_len hb n
    rw [h] at h'
    rw [len_eq_log hb hn] at h
    exact ⟨by rw [← h,Nat.add_sub_cancel]; exact Nat.pow_log_le_self b hn,h'⟩
  · rintro ⟨hl,hr⟩
    have hn : 0 < n := lt_of_lt_of_le (by positivity) hl
    have h : n < b^(t-1+1) := by rwa [Nat.sub_add_cancel ht]
    rw [len_eq_log hb hn.ne',Nat.log_eq_of_pow_le_of_lt_pow hl h,Nat.sub_add_cancel ht]

/-- Restated from the package's private `Low.same_lengths` (module `LowComplete`). -/
theorem same_lengths {b : ℕ} (hf : b ∈ powTwoFamily) {x y : ℕ} (hx : x ∈ A b) (hy : y ∈ A b) :
    len b (x^2) = len b (y^2) ∧ len b (x^3) = len b (y^3) := by
  have h₁ := Joint.legal_bands hf hx
  have h₂ := Joint.legal_bands hf hy
  dsimp only at h₁ h₂
  omega

/-- Restated from the package's private `Low.band_lengths` (module `LowComplete`). -/
theorem band_lengths (B : LegalBand) (hc : B.CompleteBand) (hl : 2 ≤ B.L)
    (j : ℕ) :
    j ∈ B.indices ↔ len B.b ((B.root j)^2) = B.s₂ ∧ len B.b ((B.root j)^3) = B.s₃ := by
  have h₂ := B.h₂'
  have h₃ := B.h₃'
  rw [hc, len_range B.hb (by omega : 0 < B.s₂), len_range B.hb (by omega : 0 < B.s₃)]
  simp only [fitsPowers,and_assoc]

/-- Restated from the package's private `Low.band_roots` (module `LowComplete`). -/
theorem band_roots (B : LegalBand) (hf : B.b ∈ powTwoFamily)
    (hc : B.CompleteBand) (hl : 2 ≤ B.L) (hstep : B.step = B.b-1)
    {x : ℕ} (hx : x ∈ roots B.b B.off) (h₂ : B.s₂ = len B.b (x^2))
    (h₃ : B.s₃ = len B.b (x^3)) :
    B.indices.image B.root = roots B.b B.off := by
  obtain ⟨hx,hmod⟩ := mem_filter.mp hx
  have ⟨hlen,hres⟩ := (mem_sieveRoots B.hb (by decide : 0 < 2+3)).mp hx
  ext n
  constructor
  · intro hn
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hn
    have h : B.root j % (B.b-1) = B.off := by
      rw [LegalBand.root,← hstep,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt B.ho]
    refine mem_filter.mpr ⟨(mem_sieveRoots B.hb (by decide)).mpr ⟨?_,?_⟩,h⟩
    · obtain ⟨hs,ht⟩ := (band_lengths B hc hl j).mp hj
      rw [hs,ht,h₂,h₃]
      exact hlen
    · have he : Nat.ModEq (B.b-1) (B.root j) x := h.trans hmod.symm
      exact ((he.pow 2).add (he.pow 3)).trans hres
  · intro hn
    obtain ⟨hn,h⟩ := mem_filter.mp hn
    let j := n/(B.b-1)
    have he : B.root j = n := by
      unfold LegalBand.root j
      rw [hstep,← h,Nat.mod_add_div]
    refine mem_image.mpr ⟨j,(band_lengths B hc hl j).mpr ?_,he⟩
    rw [he,h₂,h₃]
    exact same_lengths hf hn hx

/-- One residue class of the sieve, identified with a complete band (the package's private
`single_class` has `1/20`). -/
theorem single_class_rate (B : LegalBand) {s g : ℕ} (hf : B.b ∈ powTwoFamily)
    (hc : B.CompleteBand) (hl : 2 ≤ B.L) (hstep : B.step = B.b-1)
    {x : ℕ} (hx : x ∈ roots B.b B.off) (h₂ : B.s₂ = len B.b (x^2))
    (h₃ : B.s₃ = len B.b (x^3))
    {μ : Fin B.b → ℕ} (hμ : D μ ≤ 4) (hsize : size μ ≤ B.b) (hsize' : B.b ≤ size μ + 2304)
    {F : Finset ℕ} (hF : F.card ≤ 2308) (hμ' : ∀ i : Fin B.b, i.val ∉ F → μ i = 1)
    (he : B.b=2^s) (hs : 120000 ≤ s) (hg : 3840 ≤ g) (hL : 2*g ≤ B.L) (hroom : 8*g ≤ B.b) :
    |(∑ n ∈ roots B.b B.off, weight μ (heads B.b g n)) / mass (size μ) B.b (2*g) -
      (roots B.b B.off).card| ≤ 200000000000 * etaR s * (roots B.b B.off).card := by
  have hinj : Function.Injective B.root := by
    intro i j h
    exact Nat.eq_of_mul_eq_mul_left B.hs (Nat.add_left_cancel h)
  have hhead (i : ℕ) (hi : i ∈ B.indices) : heads B.b g (B.root i) = B.heads g 0 0 i := by
    obtain ⟨ha,hb⟩ := (band_lengths B hc hl i).mp hi
    rw [heads,headPair,ha,hb]
    rfl
  rw [← band_roots B hf hc hl hstep hx h₂ h₃,card_image_of_injective _ hinj,sum_image hinj.injOn,
    sum_congr rfl (fun i hi => congrArg (weight μ) (hhead i hi))]
  exact head_band_rate B hμ hsize hsize' hF hμ' he hs hstep hc hg hL hroom

/-- Every residue class of the sieve (the package's `class_estimate` has `1/20`). -/
theorem class_estimate_rate {b s g a : ℕ} (hf : b ∈ powTwoFamily)
    {μ : Fin b → ℕ} (hμ : D μ ≤ 4) (hsize : size μ ≤ b) (hsize' : b ≤ size μ + 2304)
    {F : Finset ℕ} (hF : F.card ≤ 2308) (hμ' : ∀ i : Fin b, i.val ∉ F → μ i = 1)
    (he : b=2^s) (hs : 120000 ≤ s) (hg : 3840 ≤ g) (hL : 2*g ≤ rootLen b)
    (hroom : 8*g ≤ b) (ha : a < b-1) :
    |(∑ n ∈ roots b a, weight μ (heads b g n)) / mass (size μ) b (2*g) -
      (roots b a).card| ≤ 200000000000 * etaR s * (roots b a).card := by
  by_cases h : (roots b a).Nonempty
  · obtain ⟨x,hx⟩ := h
    have hx' := (mem_filter.mp hx).1
    have hl := Joint.legal_bands hf hx'
    dsimp only at hl
    obtain ⟨B,hb,hl',h₂,h₃,hstep,hoff,hc⟩ :=
      build_band (L := rootLen b) (t := len b (x^2)) (u := len b (x^3))
        he (by omega) (by omega) ha (by omega) (by omega) (by omega)
        (by omega) (by omega) (by omega)
    subst hb hoff
    exact single_class_rate B hf hc (by omega) hstep hx h₂ h₃ hμ hsize hsize' hF hμ'
      he hs hg (by omega) hroom
  · simp [not_nonempty_iff_eq_empty.mp h]

/-- `Niceness.Audit.Low.HighLaw` with a relative accuracy `ε` in place of `1/20`. -/
def HighLawR {b : ℕ} (g T : ℕ) (t : Joint.Target b) (ε : ℝ) : Prop :=
  ∀ μ : Fin b → ℕ, μ ≤ Joint.inventory b t → b ≤ size μ + 2*T →
    |high μ g - (A b).card| ≤ ε * (A b).card

/-- Lemma HL: the high law at the relative accuracy `200000000000 * etaR s`
(the package's `high_law` has `1/20`). -/
theorem high_law_rate {b s g : ℕ} (hf : b ∈ powTwoFamily) (he : b=2^s) (hs : 120000 ≤ s)
    (hg : 3840 ≤ g) (hL : 2*g ≤ rootLen b) (hroom : 8*g ≤ b) (t : Joint.Target b) :
    HighLawR g 1152 t (200000000000 * etaR s) := by
  intro μ hμ hμsize
  have hb := large_base he hs
  have heven : Even b := by rw [he]; exact even_two.pow_of_ne_zero (by omega)
  have hsize := Joint.inventory_sum heven t
  have hμsize' : size μ ≤ b := (sum_le_sum (fun i _ => hμ i)).trans_eq hsize
  have hμD : D μ ≤ 4 := (D_mono hμ).trans (inventory_bound t)
  let E := univ.filter (fun i : Fin b => μ i ≠ Joint.inventory b t i)
  have he₁ : size μ + E.card ≤ b := by
    rw [size, show E.card = ∑ i : Fin b, if μ i ≠ Joint.inventory b t i then 1 else 0 by
      rw [sum_boole]; rfl, ← sum_add_distrib]
    refine le_trans ?_ hsize.le
    refine sum_le_sum fun i _ => ?_
    split_ifs with h
    · exact Nat.succ_le_of_lt (lt_of_le_of_ne (hμ i) h)
    · exact hμ i
  let F := changed t ∪ E.image Fin.val
  have hF : F.card ≤ 2308 := by
    apply (card_union_le _ _).trans
    have ho := card_image_le (s := E) (f := Fin.val)
    have := changed_card t
    omega
  have hμ' : ∀ i : Fin b, i.val ∉ F → μ i = 1 := by
    intro i hi
    have h₁ : i.val ∉ changed t := fun h => hi (mem_union_left _ h)
    have h₂ : μ i = Joint.inventory b t i := by
      by_contra! h
      exact hi (mem_union_right _ (mem_image.mpr ⟨i,mem_filter.mpr ⟨mem_univ _,h⟩,rfl⟩))
    exact h₂.trans (unchanged t _ h₁)
  have hmap : ∀ n ∈ A b, n%(b-1) ∈ range (b-1) :=
    fun _ _ => mem_range.mpr (Nat.mod_lt _ (by omega))
  have hsum : ((A b).card:ℝ) = ∑ a ∈ range (b-1), ((roots b a).card:ℝ) := by
    have hh := sum_fiberwise_of_maps_to hmap (fun _ => (1:ℝ))
    simpa only [roots,sum_const,nsmul_eq_mul,mul_one] using hh.symm
  unfold high
  rw [← sum_fiberwise_of_maps_to hmap,hsum,sum_div,mul_sum,← sum_sub_distrib]
  exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum (fun a ha =>
    class_estimate_rate hf hμD hμsize' hμsize hF hμ' he hs hg hL hroom (mem_range.mp ha)))

end N4
#print axioms N4.head_band_rate
#print axioms N4.high_law_rate
