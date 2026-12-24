import AuxSpectrum

/- LowerZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
theorem row_reverseZ {b g v n : ℕ} (H : GuardBounds b g v) {Z : Finset ℕ}
    (hn : n ∈ kept b g v Z)
    (hw : (lowDigits b (middle b g v n) (2*(g-v))).Nodup ∧
      (lowDigits b (middle b g v n) (2*(g-v))).toFinset ⊆ freeDigits b g v n \ Z) :
    n ∈ sqKept b g Z := by
  obtain ⟨hj,hz⟩ := mem_filter.mp hn
  have hr := row_exact H hj
  unfold row test at hr
  rw [ite_eq_left (And.intro hw.1 (hw.2.trans sdiff_subset))] at hr
  have hx : n ∈ X₁set b g := by by_contra h;rw [ite_eq_right h] at hr;simp at hr
  refine mem_filter.mpr ⟨hx,?_⟩
  intro d hd
  obtain ⟨ha,hb⟩ := mem_sdiff.mp (hz hd)
  refine mem_sdiff.mpr ⟨ha,fun hh => ?_⟩
  have hm := (square_perm v H.gap).mem_iff.mp (List.mem_toFinset.mp hh)
  rcases List.mem_append.mp hm with h|h
  · exact hb (List.mem_toFinset.mpr h)
  rw [square_word H hj] at h
  exact (mem_sdiff.mp (hw.2 (List.mem_toFinset.mpr h))).2 hd

theorem row_lowerZ {b t : ℕ} (hb : 0 < b) {D : Finset ℕ} (hs : D ⊆ range b)
    (ht : t ≤ D.card) (Q M : ℕ) :
    (clippedR b t Q D M - project b Q (b^t) (clippedR b t Q D) M).re +
        fill b D.card t * (1-chargeR b t Q D) ≤ (row b t D M).re := by
  have hp := fill_nonneg b D.card t
  unfold clippedR
  split
  next h =>
    rw [Complex.sub_re,projectR hb hs ht,Complex.mul_re,Complex.ofReal_re,
      Complex.ofReal_im,zero_mul,sub_zero,Complex.add_re,Complex.one_re]
    have hu := (abs_le.mp ((Complex.abs_re_le_norm _).trans (tailR_le b t Q D M))).1
    linarith only [mul_le_mul_of_nonneg_left hu hp]
  next h =>
    have he : 1 < fill b D.card t * chargeR b t Q D := lt_of_not_ge (fun a => h ⟨ht,a⟩)
    have hw : 0 ≤ (row b t D M).re := by unfold row test;split <;> simp
    have hl := fill_le_one t hb ((card_le_card hs).trans (card_range b).le)
    simp [project,component]
    linarith
theorem individualZ {b g v n : ℕ} (H : GuardBounds b g v) {Z : Finset ℕ}
    (hz : Z.card ≤ rootLen b) (ha : n ∈ A b) (Q : ℕ) :
    (sampleGridR Z b g v Q n).re +
      (if n ∈ kept b g v Z then reserveP b g v Z * (1-reserveMass b g v Q Z n) else 0) ≤
      (if n ∈ sqKept b g Z then (1:ℝ) else 0) := by
  unfold sampleGridR residual tableR
  rw [frame_eq H ha]
  by_cases h : n ∈ kept b g v Z
  · obtain ⟨hn,hu⟩ := mem_filter.mp h
    have hd : Z ⊆ freeDigits b g v n := hu
    let D := freeDigits b g v n \ Z
    have hc : D.card = freeSize b g v - Z.card := by
      unfold D;rw [card_sdiff_of_subset hd,H.free_count hn]
    have ht : 2*(g-v) ≤ D.card := by rw [hc];unfold freeSize;omega
    have hb := H.base
    have hs : D ⊆ range b := sdiff_subset.trans sdiff_subset
    have hh := row_lowerZ (by omega : 0 < b) hs ht Q (middle b g v n)
    rw [hc] at hh
    rw [guardR,ite_eq_left (And.intro (mem_filter.mp hn).2 hu),ite_eq_left h]
    apply hh.trans
    split
    next he => unfold D;rw [row_successR H he];simp
    next he =>
      unfold row test
      split
      next hw => exact False.elim (he (row_reverseZ H h hw))
      next => simp
  have hn : n ∉ sqKept b g Z := fun he => h (nestedR H he)
  have hx : ¬ ((guards b n g v).Nodup ∧ Z ⊆ unused b (guards b n g v)) :=
    fun he => h (mem_filter.mpr ⟨mem_filter.mpr ⟨ha,he.1⟩,he.2⟩)
  rw [guardR,ite_eq_right hx,ite_eq_right hn,ite_eq_right h]
  simp [project,component]

theorem countZ {b g v Q : ℕ} (H : GuardBounds b g v) {Z : Finset ℕ}
    (hz : Z.card ≤ rootLen b) (ha : ‖∑ n ∈ A b, sampleGridR Z b g v Q n‖ ≤ err b) :
    reserveP b g v Z *
      (((kept b g v Z).card:ℝ) - ∑ n ∈ kept b g v Z, reserveMass b g v Q Z n) - err b ≤
      ((sqKept b g Z).card:ℝ) := by
  have h := sum_le_sum (s:=A b) fun n hn => individualZ H hz hn Q
  have hs : (A b).filter (fun n => n ∈ sqKept b g Z) = sqKept b g Z :=
    filter_mem_eq_inter.trans (inter_eq_right.mpr (fun _ hn => (mem_filter.mp (mem_filter.mp hn).1).1))
  have hk : (A b).filter (fun n => n ∈ kept b g v Z) = kept b g v Z :=
    filter_mem_eq_inter.trans (inter_eq_right.mpr (fun _ hn => (mem_filter.mp (mem_filter.mp hn).1).1))
  rw [← sum_filter,hs,sum_const,nsmul_eq_mul,mul_one,sum_add_distrib,← Complex.re_sum,
    ← sum_filter,hk,← mul_sum,sum_sub_distrib,sum_const,nsmul_eq_mul,mul_one] at h
  have he := (abs_le.mp ((Complex.abs_re_le_norm _).trans ha)).1
  linarith only [he,h]
end Cost
end
end AuxNiceness.C3

/- PassZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
def guardRatioZ (b g v : ℕ) (Z : Finset ℕ) :=
  (kept b g v Z).card / fill b (b-Z.card) (tested b g v) / (A b).card

def mainZ (b u : ℕ) := fill b (b-u) (b-rootLen b)*(A b).card
def sizeZ (b : ℕ) (Z : Finset ℕ) : ℝ :=
  (avoiding b (Xset b) (cubeExterior b) Z).card
def lossZ (b : ℕ) := (guardConstant+2)/(b:ℝ)^2

theorem tinyZ {b u : ℕ} (hb : 18 ≤ b) (hu : u < rootLen b) :
    (b:ℝ)^2 * err b ≤ mainZ b u := by
  have hp : (b:ℝ) ≤ exp b := by linarith only [Real.add_one_le_exp b]
  have hh : (b:ℝ)^3 ≤ exp (5*b) := by
    apply (pow_le_pow_left₀ (by positivity) hp 3).trans
    rw [← Real.exp_nat_mul,exp_le_exp]
    push_cast
    linarith only [Nat.cast_nonneg (α:=ℝ) b]
  unfold err mainZ
  rw [← mul_assoc,← mul_assoc,← pow_succ]
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  apply (mul_le_mul_of_nonneg_right hh (exp_pos _).le).trans
  rw [← exp_add,show 5*(b:ℝ)+ -7*b = -2*b by ring]
  exact fill_large (by omega) (by unfold rootLen at *;omega) (Nat.sub_le b u) (by unfold rootLen at *;omega)

theorem stagesZ {b g v u : ℕ} (hg : g+3 ≤ rootLen b) (hu : u ≤ rootLen b) :
    fill b (b-u) (tested b g v) * fill b (freeSize b g v-u) (2*(g-v)) *
      fill b (rootLen b+2*g-u) (2*g) = fill b (b-u) (b-rootLen b) := by
  have ht : tested b g v+u ≤ b := by unfold tested rootLen at *;omega
  have hf : b-tested b g v = freeSize b g v := by
    unfold tested freeSize rootLen;unfold rootLen at hg;omega
  rw [avoided_fill ht,hf]
  exact avoided_stages (v:=v) hg hu

theorem algebraZ {a j x y s c r m N e d w : ℝ}
    (hs : 0 ≤ s) (hc : 0 ≤ c) (hc' : c ≤ 1) (he : 0 ≤ e)
    (h₁ : |x-s*j| ≤ s*r+e) (h₂ : |y-c*x| ≤ e)
    (hj : 0 < a) (hn : 0 < N) (hd : 0 < d) (hm : a*s*c*N = m)
    (hr : r ≤ 1/d*(w*a*N)) (ht : d*e ≤ m) :
    |y-a⁻¹*j/N*m| ≤ (w+2)/d*m := by
  have h₃ : |y-c*(s*j)| ≤ c*(s*r+e)+e := by
    rw [show y-c*(s*j) = c*(x-s*j)+(y-c*x) by ring]
    apply (abs_add_le _ _).trans
    rw [abs_mul,abs_of_nonneg hc]
    exact add_le_add (mul_le_mul_of_nonneg_left h₁ hc) h₂
  rw [show a⁻¹*j/N*m=c*(s*j) by rw [← hm];field_simp]
  apply h₃.trans
  have h₄ := mul_le_of_le_one_left he hc'
  have h₅ := mul_le_mul_of_nonneg_left hr (mul_nonneg hc hs)
  have h₆ : e ≤ m/d := (le_div_iff₀ hd).mpr (by rw [mul_comm];exact ht)
  rw [← hm] at h₆ ⊢
  simp only [div_eq_mul_inv] at h₅ h₆ ⊢
  linarith only [h₄,h₅,h₆]
end Cost
end
end AuxNiceness.C3

/- FullZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
section
attribute [local irreducible] budgetR
theorem sharpZ {b g v Q : ℕ} (H : GuardBounds b g v)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hu : 20*Z.card ≤ b)
    (h : ∑ x ∈ phases b Q, phaseMeanR Z b g v x.1 x.2 (2*(g-v)) ≤ 1/(b:ℝ)^2) :
    ∑ n ∈ kept b g v Z, reserveMass b g v Q Z n ≤ 1/(b:ℝ)^2 * budgetR b g v Z := by
  rcases eq_or_lt_of_le (budget_nonnegR b g v Z) with he|hp
  · have h₁ := (kept_budgetR H hz hu).trans_eq he.symm
    have h₂ : (kept b g v Z).card ≤ 0 := by exact_mod_cast h₁
    rw [card_eq_zero.mp (Nat.eq_zero_of_le_zero h₂),sum_empty,← he,mul_zero]
  simp only [phaseMeanR,div_eq_mul_inv,← sum_mul] at h
  rw [← div_eq_mul_inv,div_le_iff₀ hp,sum_comm] at h
  exact h
end

theorem transferZ {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      ∀ Z ⊆ range b, Z.card ≤ allowanceR b s →
      |sizeZ b Z - guardRatioZ b (gapFor b s G) (extraFor b s) Z * mainZ b Z.card| ≤
        lossZ b * mainZ b Z.card := by
  obtain ⟨i,h⟩ := all_decayR hg
  have hg' : 48000 ≤ G := by omega
  obtain ⟨j,hj⟩ := uniformR (A:=2) (C:=24*10+1) hg' (by decide) (by unfold blocks;omega)
  refine ⟨i+j+6320*(G+100000),?_⟩
  intro s hs ha b he Z hz hu
  have H := guard_bounds (G:=G) he (by omega) hg' ha
  have hb := H.base
  have hh := (Nat.mul_le_mul_left 40 hu).trans allowance_sizeR
  have hd := h s (by omega) ha b he Z hz hu
  let g := gapFor b s G
  let v := extraFor b s
  have hc : ∑ n ∈ kept b g v Z, reserveMass b g v (cutoff b 10) Z n ≤
      1/(b:ℝ)^2 * budgetR b g v Z := by
    apply sharpZ H hz (by omega)
    apply hj s (by omega) ha b he _ (cutoff_bound (by omega) 10) _ (by omega) (by omega) Z hz (by omega) _ hd
    unfold freeSize rootLen;omega
  have ht : Z.card < rootLen b := by unfold rootLen;omega
  have ha' := square_arithmeticR Z he (by omega : 1000*G ≤ s) hg' ha
  have hl := countZ H ht.le ha'
  have hu' := countR H ht.le ha'
  have hm : |((sqKept b g Z).card:ℝ) - reserveP b g v Z * (kept b g v Z).card| ≤
      reserveP b g v Z * (∑ n ∈ kept b g v Z, reserveMass b g v (cutoff b 10) Z n) + err b := by
    apply abs_le.mpr
    unfold g v
    constructor <;> linarith only [hl,hu']
  have hy := cube_avoidance (G:=G) he ((Nat.le_add_left _ (i+j)).trans hs) ha Z hz
  have hw : g+3 ≤ rootLen b := H.gap
  have hn : 0 < fill b (b-Z.card) (tested b g v) := fill_positive (by omega) (by unfold tested;omega)
  have hq : rootLen b+2*g-Z.card ≤ b := by unfold rootLen at *;omega
  unfold guardRatioZ lossZ
  rw [show ((kept b g v Z).card:ℝ) / fill b (b-Z.card) (tested b g v) =
    (fill b (b-Z.card) (tested b g v))⁻¹ * (kept b g v Z).card by ring]
  exact algebraZ (fill_nonneg _ _ _) (fill_nonneg _ _ _) (fill_le_one _ (by omega) hq)
    (by unfold err;positivity) hm hy hn H.population (by positivity)
    (congrArg (fun a : ℝ => a*(A b).card) (stagesZ (v:=v) hw ht.le)) hc (tinyZ hb ht)

end Cost
end
end AuxNiceness.C3

/- ScaleZ -/
namespace AuxNiceness.C3.LegalBand
open Finset
noncomputable section
variable (B : LegalBand)
def depthZ (s : ℕ) := s/9-2
def qZ (s : ℕ) := (2:ℝ)^depthZ s
theorem qposZ (s : ℕ) : 0 < qZ s := by unfold qZ;positivity
theorem span_boundsZ {s : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : 2 ≤ B.L) :
    2*(qZ s)^3*(B.b:ℝ)^(B.s₂-1) ≤ B.spanRoots^2 ∧
    2*(qZ s)^3*(B.b:ℝ)^(B.s₃-1) ≤ B.spanRoots^3 ∧
    B.spanRoots ≤ (B.b:ℝ)^(B.L+2) ∧ (B.b:ℝ)^(B.L-2) ≤ B.spanUnits := by
  have hb : 8 ≤ B.b := by rw [he];exact Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 3 ≤ s)
  let h := min (3*B.s₂) (2*B.s₃)
  have hm : 6*(B.L-1)+2 ≤ h := by
    have := B.h₂'; have := B.h₃'; unfold h;omega
  have hx := (hf B.l).mp (mem_Ico.mpr ⟨le_rfl,Nat.lt_succ_of_le B.hl⟩)
  obtain ⟨h₁,h₂,h₃,h₄⟩ := hx
  have hz := Nat.pow_le_pow_left h₁ 3
  have hy := Nat.pow_le_pow_left h₃ 2
  have hu := Nat.pow_lt_pow_left h₂ (by decide : 3 ≠ 0)
  have hv := Nat.pow_lt_pow_left h₄ (by decide : 2 ≠ 0)
  simp only [← pow_mul,show 2*3=6 by decide] at hz hy hu hv
  have top : (B.root B.l)^6 < B.b^h := by
    unfold h
    rcases min_choice (3*B.s₂) (2*B.s₃) with e|e
    · rw [e,mul_comm]; exact hu
    · rw [e,mul_comm]; exact hv
  have lo : 3*(B.s₂-1) < h := by
    by_contra! e
    exact top.not_ge ((Nat.pow_le_pow_right (by omega) (by omega)).trans hz)
  have lo' : 2*(B.s₃-1) < h := by
    by_contra! e
    exact top.not_ge ((Nat.pow_le_pow_right (by omega) (by omega)).trans hy)
  have hx := Nat.mul_le_mul_left s hm
  rw [Nat.mul_add,Nat.mul_left_comm s 6] at hx
  have ht := Nat.mul_le_mul_left s (show 1 ≤ B.L-1 by omega)
  rw [Nat.mul_one] at ht
  have eq : 2*B.b*bandBlock s h = 2^(s*h/6) := by
    rw [he,bandBlock,← pow_succ',← pow_add]
    congr 1;omega
  have span : (2:ℝ)^(s*h/6) ≤ B.spanRoots := by
    unfold spanRoots spanUnits
    have hq : 2^(s*h/6) ≤ B.step*(8*B.indices.card) := by
      rw [← eq,← Nat.mul_assoc B.step]
      exact Nat.mul_le_mul (by omega) (B.block_card he (by omega) hl hc hf)
    exact_mod_cast hq
  have hk : 2*(qZ s)^3 ≤ (2:ℝ)^(1+depthZ s*3) := by
    rw [qZ,← pow_mul,pow_add,pow_one]
  have hqz : depthZ s = s/9-2 := rfl
  refine ⟨?_,?_,?_,?_⟩
  · have hy := Nat.mul_le_mul_left s lo
    rw [Nat.mul_succ,Nat.mul_left_comm s 3] at hy
    apply (mul_le_mul_of_nonneg_right hk (by positivity : 0 ≤ (B.b:ℝ)^(B.s₂-1))).trans
    apply le_trans _ (pow_le_pow_left₀ (by positivity) span 2)
    rw [he,Nat.cast_pow,Nat.cast_ofNat,← pow_mul,← pow_add,← pow_mul]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  · have hy := Nat.mul_le_mul_left s lo'
    rw [Nat.mul_succ,Nat.mul_left_comm s 2] at hy
    apply (mul_le_mul_of_nonneg_right hk (by positivity : 0 ≤ (B.b:ℝ)^(B.s₃-1))).trans
    apply le_trans _ (pow_le_pow_left₀ (by positivity) span 3)
    rw [he,Nat.cast_pow,Nat.cast_ofNat,← pow_mul,← pow_add,← pow_mul]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  · have hn : B.n < B.b^B.L := by
      have h₁ := B.hs
      have h₂ := Nat.mul_le_mul_right B.n h₁
      rw [show Nat.succ 0 = 1 by rfl,one_mul] at h₂
      by_contra! e
      have z := Nat.pow_le_pow_left (e.trans (h₂.trans (Nat.le_add_left _ B.off))) 2
      rw [← pow_mul] at z
      have := B.h₂
      exact B.last.not_ge ((Nat.pow_le_pow_right (by omega) (by omega)).trans z)
    have hcard : B.indices.card ≤ B.b^B.L := by unfold indices;rw [Nat.card_Ico];omega
    have hq : B.step*(8*B.indices.card) ≤ B.b^(B.L+2) := by
      rw [show B.L+2=1+(1+B.L) by omega,pow_add,pow_one,pow_add,pow_one]
      exact Nat.mul_le_mul B.hs' (Nat.mul_le_mul hb hcard)
    unfold spanRoots spanUnits
    exact_mod_cast hq
  · have hq : B.b^(B.L-2) ≤ bandBlock s h := by
      rw [he,← pow_mul,bandBlock]
      have ht : s*(B.L-2)+s=s*(B.L-1) := by rw [← Nat.mul_succ];congr 1;omega
      exact Nat.pow_le_pow_right (by decide) (by omega)
    have hc' := hq.trans (B.block_card he (by omega) hl hc hf)
    unfold spanUnits
    exact_mod_cast (show B.b^(B.L-2) ≤ 8*B.indices.card by omega)
end
end AuxNiceness.C3.LegalBand

/- Coeff3 -/
namespace AuxNiceness.C3.LegalBand
open Finset
noncomputable section

theorem coeff_boundsZ {K : ℝ} (hk : 0 ≤ K) {b N : ℝ} {p t k L d : ℕ}
    (hb : 2 ≤ b) (hn : 0 ≤ N) (hi : 2*K*b^(t-1) ≤ N^k)
    (hu : N ≤ b^(L+2)) (hp : p ≤ t) (ht : (L+2)*k ≤ d+10+p) :
    2*K/b ≤ N^k/b^p ∧ N^k/b^p ≤ b^(d+10) := by
  have h : 0 < b := by linarith
  rw [div_le_div_iff₀ h (by positivity),div_le_iff₀ (by positivity),← pow_add]
  constructor
  · apply le_trans _ (mul_le_mul_of_nonneg_right hi h.le)
    rw [mul_assoc (2*K),← pow_succ]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by linarith : 1 ≤ b) (by omega)) (by positivity)
  · apply (pow_le_pow_left₀ hn hu k).trans
    rw [← pow_mul]
    exact pow_le_pow_right₀ (by linarith) ht

theorem coeff_gapZ {K : ℝ} {b x : ℝ} {p q : ℕ} (hb : 2 ≤ b) (hx : 0 ≤ x)
    (hp : 2*K/b ≤ x/b^p) (hq : 2*K/b ≤ x/b^q) (hne : p ≠ q) :
    K/b ≤ |x/b^p-x/b^q| := by
  have h : 0 < b := by linarith
  have aux (i j : ℕ) (hij : i < j) : 2*(x/b^j) ≤ x/b^i := by
    rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity),mul_comm 2 x,mul_assoc]
    apply mul_le_mul_of_nonneg_left _ hx
    apply (mul_le_mul_of_nonneg_right hb (by positivity : 0 ≤ b^i)).trans
    rw [← pow_succ']
    exact pow_le_pow_right₀ (by linarith) hij
  rw [mul_div_assoc] at hp hq
  rcases lt_or_gt_of_ne hne with e|e
  · exact le_trans (by linarith only [hp,aux p q e]) (le_abs_self _)
  · exact le_trans (by linarith only [hq,aux q p e]) (neg_le_abs _)

theorem scale_boxZ {b d : ℕ} {M u v Q : ℝ} (hq : 0 < Q) (hb : 2*Q ≤ (b:ℝ)) (h : 2 ≤ (b:ℝ))
    (hm : (b:ℝ)^(d+11) ≤ M) (hl : Q^3/b ≤ max |u| |v|)
    (hu : |u| ≤ (b:ℝ)^(d+10)) (hv : |v| ≤ (b:ℝ)^(d+10)) :
    headScale b M (1/Q) u v := by
  have hp : 0 < (b:ℝ) := by linarith
  have hn : 0 < M := lt_of_lt_of_le (by positivity) hm
  refine ⟨lt_of_lt_of_le (by positivity) hl,?_,?_⟩
  · apply le_trans _ (mul_le_mul_of_nonneg_right hl (by positivity : (0:ℝ) ≤ (1/Q)^3))
    exact le_of_eq (by field_simp)
  · rw [div_mul_eq_mul_div,one_mul,div_le_div_iff₀ hn hq,one_mul]
    apply le_trans _ hm
    rw [show d+11=d+10+1 by omega,pow_succ]
    apply le_trans _ (mul_le_mul_of_nonneg_left hb (by positivity : 0 ≤ (b:ℝ)^(d+10)))
    linarith only [mul_le_mul_of_nonneg_right (max_le hu hv) hq.le,
      mul_le_mul_of_nonneg_right (one_le_pow₀ (by linarith : 1 ≤ (b:ℝ)) (n:=d+10)) hq.le]
end
end AuxNiceness.C3.LegalBand

/- Ready3 -/
namespace AuxNiceness.C3.LegalBand
open Finset
noncomputable section
variable (B : LegalBand)

theorem readyZ {s d : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : d+13 ≤ B.L) :
    B.phaseReady d (1/qZ s) := by
  obtain ⟨hx,hy,hu,hm⟩ := B.span_boundsZ he hs hc hf (by omega)
  have hq := qposZ s
  have hb : 2*qZ s ≤ (B.b:ℝ) := by
    rw [he,Nat.cast_pow,Nat.cast_ofNat,qZ,← pow_succ']
    exact pow_le_pow_right₀ (by norm_num) (by unfold depthZ;omega)
  have h : 2 ≤ (B.b:ℝ) := by exact_mod_cast B.hb
  let K := (qZ s)^3
  have kn : 0 ≤ K := by unfold K;positivity
  have hh : (B.b:ℝ)^(d+11) ≤ B.spanUnits :=
    (pow_le_pow_right₀ (by linarith : (1:ℝ) ≤ B.b) (by omega : d+11 ≤ B.L-2)).trans hm
  have hn : 0 ≤ B.spanRoots := by unfold spanRoots spanUnits; positivity
  have ht := B.h₂'
  have ht' := B.h₃'
  let x := fun i => B.spanRoots^2/(B.b:ℝ)^(B.s₂-d+i+1)
  let y := fun i => B.spanRoots^3/(B.b:ℝ)^(B.s₃-d+(i-d)+1)
  let C := (B.b:ℝ)^(d+10)
  have cx (i : ℕ) (hi : i < d) : 2*K/B.b ≤ x i ∧ x i ≤ C :=
    coeff_boundsZ kn h hn hx hu (by omega) (by omega)
  have cy (i : ℕ) (hi : d ≤ i) (hj : i < 2*d) : 2*K/B.b ≤ y i ∧ y i ≤ C :=
    coeff_boundsZ kn h hn hy hu (by omega) (by omega)
  have hk : K/B.b ≤ 2*K/B.b := div_le_div_of_nonneg_right
    (by linarith only [kn]) (by positivity)
  have px (i : ℕ) : 0 ≤ x i := by unfold x;positivity
  have py (i : ℕ) : 0 ≤ y i := by unfold y;positivity
  have pc : |(0:ℝ)| ≤ C := by rw [abs_zero];unfold C;positivity
  have diff {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (ha' : a ≤ C) (hb' : b ≤ C) :
      |a-b| ≤ C := abs_le.mpr ⟨by linarith,by linarith⟩
  constructor
  · intro i hi
    rw [mem_range] at hi
    by_cases e : i < d
    · simp only [slots,e,↓reduceIte,Position.U,Position.V,Bool.false_eq_true]
      exact scale_boxZ hq hb h hh ((hk.trans (cx i e).1).trans ((le_abs_self _).trans (le_max_left _ _)))
        (by rw [abs_of_nonneg (px i)];exact (cx i e).2) pc
    · simp only [slots,e,↓reduceIte,Position.U,Position.V]
      have w := cy i (by omega) hi
      exact scale_boxZ hq hb h hh ((hk.trans w.1).trans ((le_abs_self _).trans (le_max_right _ _)))
        pc (by rw [abs_of_nonneg (py i)];exact w.2)
  · intro i hi j hj hij
    rw [mem_range] at hi hj
    by_cases e : i < d <;> by_cases f : j < d
    · have a := cx i e
      have b := cx j f
      have gap : K/B.b ≤ |x i-x j| := coeff_gapZ h (by positivity) a.1 b.1 (by omega)
      simp only [slots,e,f,↓reduceIte,Position.U,Position.V,Bool.false_eq_true,sub_zero]
      exact scale_boxZ hq hb h hh (gap.trans (le_max_left _ _)) (diff (px i) (px j) a.2 b.2) pc
    · have a := cx i e
      have b := cy j (by omega) hj
      simp only [slots,e,f,↓reduceIte,Position.U,Position.V,Bool.false_eq_true,sub_zero,zero_sub]
      apply scale_boxZ hq hb h hh ((hk.trans a.1).trans ((le_abs_self _).trans (le_max_left _ _)))
      · rw [abs_of_nonneg (px i)];exact a.2
      · rw [abs_neg,abs_of_nonneg (py j)];exact b.2
    · have a := cy i (by omega) hi
      have b := cx j f
      simp only [slots,e,f,↓reduceIte,Position.U,Position.V,Bool.false_eq_true,sub_zero,zero_sub]
      apply scale_boxZ hq hb h hh ((hk.trans a.1).trans ((le_abs_self _).trans (le_max_right _ _)))
      · rw [abs_neg,abs_of_nonneg (px j)];exact b.2
      · rw [abs_of_nonneg (py i)];exact a.2
    · have a := cy i (by omega) hi
      have b := cy j (by omega) hj
      have gap : K/B.b ≤ |y i-y j| := coeff_gapZ h (by positivity) a.1 b.1 (by omega)
      simp only [slots,e,f,↓reduceIte,Position.U,Position.V,sub_zero]
      exact scale_boxZ hq hb h hh (gap.trans (le_max_right _ _)) pc (diff (py i) (py j) a.2 b.2)
end
end AuxNiceness.C3.LegalBand


/- UnitZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
def safeZ (Z : Finset ℕ) (b q k x : ℕ) :=
  clearBottom b q k x ∧ ∀ d ∈ bottom b x k, d ∉ Z

theorem unitsZ {q a P x : ℕ} (hq : q=2^a) (h4 : 4 ≤ q) (hd : q^3 ∣ P)
    (hp : 0 < P) (hx : regular q x) (Z : Finset ℕ) :
    q * failures (q^3) (fun z => safeZ Z (P*q^3) q 1 (x+P*z)) ≤ q^3*(2*Z.card+1) := by
  have hd' := dvd_trans (dvd_pow_self q (show 3 ≠ 0 by decide)) hd
  apply block_bound (dvd_pow_self q (by decide : 3 ≠ 0))
  intro t
  let D := Z.image fun d => d/P
  have h := step_cost hq h4 (dvd_refl (q^3)) hx (x^2/P) (x^3/P) t D
  apply le_trans _ (h.trans (by have : D.card ≤ Z.card := card_image_le;omega))
  apply card_le_card
  intro i hi
  obtain ⟨hi,he⟩ := mem_filter.mp hi
  refine mem_filter.mpr ⟨hi,?_⟩
  by_contra! h'
  have hr := regular_lift hx hd' (t+i)
  apply he
  refine ⟨⟨hr,?_⟩,?_⟩
  · simpa [bottom,dig] using units_separate hq (dvd_mul_left (q^3) P) hr
  · intro d hmem hz
    have hm : d/P ∈ D := mem_image_of_mem _ hz
    simp [bottom,dig] at hmem
    rcases hmem with rfl|rfl
    · rw [Nat.mod_mul_right_div_self,square_lift hp hd] at hm
      exact h'.1 hm
    · rw [Nat.mod_mul_right_div_self,cube_lift hp hd] at hm
      exact h'.2.1 hm

theorem baseZ {b q a : ℕ} (hq : q=2^a) (h4 : 4 ≤ q) (hd : q^6 ∣ b) (hb : 0 < b)
    (Z : Finset ℕ) : q * failures b (safeZ Z b q 1) ≤ b*(2*Z.card+4) := by
  obtain ⟨m,hm⟩ := hd
  let P := q^3*m
  have he : b = P*q^3 := by unfold P;rw [hm];ring
  have hp : 0 < P := Nat.pos_of_mul_pos_right (he ▸ hb : 0 < P*q^3)
  have hd' : q^3 ∣ P := dvd_mul_right _ _
  have hu := block_bound (dvd_trans (dvd_pow_self q (by decide : 3 ≠ 0)) hd') _ (regular_cost hq)
  rw [he,failures_columns,mul_sum]
  have hl (x : ℕ) : q * failures (q^3) (fun z => safeZ Z (P*q^3) q 1 (x+P*z)) ≤
      q^3*(2*Z.card+1) + q*(if ¬ regular q x then 1 else 0)*q^3 := by
    by_cases hx : regular q x
    · exact (unitsZ hq h4 hd' hp hx Z).trans (Nat.le_add_right _ _)
    rw [ite_eq_left hx,mul_one]
    exact (Nat.mul_le_mul_left q ((card_filter_le _ _).trans (card_range _).le)).trans (Nat.le_add_left _ _)
  apply (sum_le_sum (s:=range P) (fun x _ => hl x)).trans
  rw [sum_add_distrib,sum_const,smul_eq_mul,card_range,← sum_mul,← mul_sum,← failures_sum]
  linarith only [Nat.mul_le_mul_right (q^3) hu]
end Cost
end
end AuxNiceness.C3

/- BottomZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
theorem prefixZ (Z : Finset ℕ) {b q a k x : ℕ} (hq : q = 2^a) (h4 : 4 ≤ q)
    (hd : q^3 ∣ b) (hb : 0 < b) (hk : 0 < k) (hx : safeZ Z b q k x) :
    q * failures b (fun z => safeZ Z b q (k+1) (x+b^k*z)) ≤ b*(4*k+2*Z.card+1) := by
  have hqb := dvd_trans (dvd_pow_self q (by decide : 3 ≠ 0)) hd
  have hp := dvd_pow_self b hk.ne'
  apply block_bound hqb
  intro t
  let D := (bottom b x k).toFinset ∪ Z
  have hc : D.card ≤ 2*k+Z.card := by
    apply (card_union_le _ _).trans
    rw [List.toFinset_card_of_nodup hx.1.2,bottom_length]
  have h := step_cost hq h4 hd hx.1.1 (x^2/b^k) (x^3/b^k) t D
  apply le_trans _ (h.trans (by omega))
  apply card_le_card
  intro i hi
  obtain ⟨hi,hh⟩ := mem_filter.mp hi
  refine mem_filter.mpr ⟨hi,?_⟩
  by_contra! he
  apply hh
  refine ⟨⟨regular_lift hx.1.1 (dvd_trans hqb hp) _,?_⟩,?_⟩
  all_goals
    rw [bottom, bottom_shift hb]
    unfold dig
    rw [square_lift (by positivity) hp, cube_lift (by positivity) hp]
    simp only [D,mem_union,List.mem_toFinset] at he
  · simp only [List.nodup_cons,List.mem_cons,hx.1.2]
    tauto
  · simp only [List.forall_mem_cons]
    exact ⟨fun h => he.1 (.inr h),fun h => he.2.1 (.inr h),hx.2⟩
end Cost
end
end AuxNiceness.C3

/- LowBound -/
namespace AuxNiceness.C3
noncomputable section
namespace Cost
open Finset
open scoped Classical

theorem stepZ (Z : Finset ℕ) {b q a k : ℕ} (hq : q = 2^a) (h4 : 4 ≤ q)
    (hd : q^3 ∣ b) (hb : 0 < b) (hk : 0 < k) :
    q * failures (b^(k+1)) (safeZ Z b q (k+1)) ≤
      b * (q * failures (b^k) (safeZ Z b q k)) + b^(k+1)*(4*k+2*Z.card+1) := by
  rw [pow_succ, failures_columns, mul_sum, failures_sum (b^k),
    mul_sum, mul_sum, mul_assoc (b^k)]
  have hu : b^k*(b*(4*k+2*Z.card+1)) = ∑ _x ∈ range (b^k), b*(4*k+2*Z.card+1) := by simp
  rw [hu, ← sum_add_distrib]
  apply sum_le_sum
  intro x _
  by_cases h : safeZ Z b q k x
  · rw [ite_eq_right (not_not.mpr h),mul_zero,mul_zero,zero_add]
    exact prefixZ Z hq h4 hd hb hk h
  · rw [ite_eq_left h,mul_one,mul_comm b q]
    apply Nat.le_add_right_of_le
    apply Nat.mul_le_mul_left
    exact (card_filter_le _ _).trans (le_of_eq (card_range b))

theorem lowZ (Z : Finset ℕ) {b q a : ℕ} (hq : q = 2^a) (h4 : 4 ≤ q)
    (hd : q^6 ∣ b) (hb : 0 < b) (k : ℕ) (hk : 0 < k) :
    q * failures (b^k) (safeZ Z b q k) ≤ b^k*(2*k^2+(2*Z.card+2)*k) := by
  induction k, hk using Nat.le_induction with
  | base => simpa [show 2+(2*Z.card+2)=2*Z.card+4 by omega] using baseZ hq h4 hd hb Z
  | succ k hk ih =>
    apply (stepZ Z hq h4 (dvd_trans (pow_dvd_pow _ (by decide : 3 ≤ 6)) hd) hb hk).trans
    apply (Nat.add_le_add_right (Nat.mul_le_mul_left b ih) _).trans
    rw [pow_succ b k]
    rw [← mul_assoc b, mul_comm b (b^k), ← mul_add]
    apply Nat.mul_le_mul_left
    nlinarith


end Cost
end
end AuxNiceness.C3

/- StartZ -/
namespace AuxNiceness.C3.LegalBand
open Finset Cost
open scoped Classical
noncomputable section
variable (B : LegalBand)
theorem passZ {Z : Finset ℕ} {d j k x q : ℕ} (hl : safeZ Z B.b q k x)
    (hh : headOK B.b (range (2*d)) ((bottom B.b x k).toFinset ∪ Z) (B.slots d) (B.root j)) :
    B.stages (range B.b \ Z) d 0 0 k j x = 1 := by
  have hv := B.slot_pass (d:=d) (j:=j) hl.1.2
    ⟨fun i hi hm => hh.1 i hi (mem_union_left _ hm),hh.2⟩
  unfold stages pass test at hv ⊢
  split at hv
  next hw =>
    rw [ite_eq_left]
    · simp
    refine ⟨hw.1,fun a ha => mem_sdiff.mpr ⟨hw.2 ha,?_⟩⟩
    rw [B.slot_layout] at ha
    rcases List.mem_append.mp (List.mem_toFinset.mp ha) with hh'|hh'
    · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hh'
      exact fun h => hh.1 i (mem_range.mpr (List.mem_range.mp hi)) (mem_union_right _ h)
    exact hl.2 a hh'
  next => simp at hv

def highZ (d k u : ℕ) (η M : ℝ) := (2*d:ℝ)*(2*k+u+2*d)*(45*η*M)
def lowCostZ (k u : ℕ) := 2*k^2+(2*u+2)*k

theorem lossZ {d k q : ℕ} {N M η : ℝ} (sc : B.Scales d N M η) (Z : Finset ℕ) (x : ℕ) :
    (B.indices.card:ℝ) - ∑ j ∈ B.indices, B.stages (range B.b \ Z) d 0 0 k j x ≤
      highZ d k Z.card η M + (if ¬safeZ Z B.b q k x then (1:ℝ) else 0)*B.indices.card := by
  obtain ⟨hn,hm,hmn,hη,he',hr,hj,h₁,h₂⟩ := sc
  have hb : 0 < B.b := lt_of_lt_of_le (by decide) B.hb
  unfold highZ
  by_cases hx : safeZ Z B.b q k x
  · rw [ite_eq_right (not_not.mpr hx),zero_mul,add_zero]
    let D := (bottom B.b x k).toFinset ∪ Z
    have hh := Progression.head_start B B.indices (range (2*d)) D (B.slots d)
      hb hn hm hmn hη he' hr hj h₁ h₂
    have hd : (D.card:ℝ) ≤ 2*k+Z.card := by
      have h := card_union_le (bottom B.b x k).toFinset Z
      rw [List.toFinset_card_of_nodup hx.1.2,bottom_length] at h
      exact_mod_cast h
    apply le_trans _ (hh.trans ?_)
    · rw [← sum_boole,show (B.indices.card:ℝ) = ∑ _j ∈ B.indices, (1:ℝ) by simp,← sum_sub_distrib]
      apply sum_le_sum
      intro j _
      split
      · exact sub_le_self _ (pass_bounds _ _).1
      next h => rw [B.passZ hx (not_not.mp h),sub_self]
    rw [card_range,Nat.cast_mul,Nat.cast_ofNat]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (add_le_add_left hd _) (by positivity)) (by positivity)
  rw [ite_eq_left hx,one_mul]
  exact (sub_le_self _ (sum_nonneg fun _ _ => (pass_bounds _ _).1)).trans (le_add_of_nonneg_left (by positivity))

theorem budgetZ {s d k : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    {N M η : ℝ} (sc : B.Scales d N M η) (Z : Finset ℕ) (hk : 0 < k) :
    B.indices.card - B.productMass (range B.b \ Z) d 0 0 k ≤
      highZ d k Z.card η M + lowCostZ k Z.card / qZ s * B.indices.card := by
  let q := (2:ℕ)^depthZ s
  have hq : 4 ≤ q := Nat.pow_le_pow_right (by decide : 0 < 2) (by unfold depthZ;omega : 2 ≤ depthZ s)
  have hd : q^6 ∣ B.b := by rw [he];unfold q;rw [← pow_mul];exact Nat.pow_dvd_pow _ (by unfold depthZ;omega)
  have hb : 0 < B.b := lt_of_lt_of_le (by decide) B.hb
  have hl := lowZ Z rfl hq hd hb k hk
  have hf : (failures (B.b^k) (safeZ Z B.b q k):ℝ) ≤ (B.b:ℝ)^k*lowCostZ k Z.card/qZ s := by
    rw [le_div_iff₀ (qposZ s),mul_comm]
    unfold qZ lowCostZ
    exact_mod_cast hl
  have hh := sum_le_sum (s:=range (B.b^k)) fun x _ => B.lossZ (q:=q) (k:=k) sc Z x
  rw [sum_sub_distrib,sum_const,nsmul_eq_mul,card_range,Nat.cast_pow,sum_comm,
    sum_add_distrib,sum_const,nsmul_eq_mul,card_range,Nat.cast_pow,← sum_mul] at hh
  rw [failures_sum,Nat.cast_sum] at hf
  push_cast at hf
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ) < (B.b:ℝ)^k)
  rw [productMass,mul_sub,mul_sum]
  simp only [residueMean,Nat.cast_pow,mul_div_cancel₀ _ (by positivity : (B.b:ℝ)^k ≠ 0)]
  apply hh.trans
  rw [mul_add,← mul_assoc,← mul_div_assoc]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_right hf (by positivity))
end
end AuxNiceness.C3.LegalBand

/- RatesZ -/
namespace AuxNiceness.C3.LegalBand
open Finset Cost
open scoped Classical
noncomputable section
variable (B : LegalBand)
theorem fillZ {b m u : ℕ} (hb : 0 < b) (hm : m+u ≤ b) :
    (1-fill b (b-u) m)*b ≤ (m:ℝ)*(u+m) := by
  induction m with
  | zero => simp [fill]
  | succ m ih =>
    have ht := ih (by omega)
    have hp := fill_le_one m hb (Nat.sub_le b u)
    have ha : fill b (b-u) (m+1)*b = fill b (b-u) m * ((b:ℝ)-u-m) := by
      unfold fill
      rw [Nat.descFactorial_succ,Nat.cast_mul,Nat.cast_sub (by omega),Nat.cast_sub (by omega),pow_succ]
      field_simp
    rw [sub_mul,one_mul,ha,Nat.cast_succ]
    linarith only [ht,mul_le_mul_of_nonneg_right hp (show 0 ≤ (u:ℝ)+m by positivity),
      Nat.cast_nonneg (α:=ℝ) m]

def startErrZ (s u : ℕ) : ℝ := 1000000000000*((u:ℝ)+1)/qZ s

theorem scalesZ {s d : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : d+13 ≤ B.L) :
    B.Scales d B.spanRoots B.spanUnits (1/qZ s) := by
  have ht := B.card_pos
  have hu : (0:ℝ) < B.step := by exact_mod_cast B.hs
  have hm : 0 < B.spanUnits := by unfold spanUnits; positivity
  have hn : 0 < B.spanRoots := by unfold spanRoots; positivity
  have hq := qposZ s
  have h₁ : 1 ≤ qZ s := one_le_pow₀ (by norm_num)
  obtain ⟨ha,hb⟩ := B.readyZ he hs hc hf hl
  refine ⟨hn,hm,rfl,by positivity,one_div_le_one_div_of_le (by norm_num) h₁ |>.trans (by norm_num),?_,?_,ha,hb⟩
  · rw [div_pow,one_pow,he,Nat.cast_pow,Nat.cast_ofNat,qZ,← pow_mul]
    exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by unfold depthZ;omega))
  · intro j hj
    unfold spanRoots spanUnits
    exact_mod_cast B.root_cap he (by omega) (by omega) hc hf j hj

theorem qbaseZ {s b : ℕ} (he : b=2^s) : qZ s ≤ b := by
  rw [he,Nat.cast_pow,Nat.cast_ofNat]
  exact pow_le_pow_right₀ (by norm_num) (by unfold depthZ;omega)

theorem start_lossZ {s d : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : d+13 ≤ B.L) (hd : d ≤ 3840)
    (Z : Finset ℕ) :
    B.indices.card - B.productMass (range B.b \ Z) d 0 0 1152 ≤
      startErrZ s Z.card * B.indices.card := by
  apply (B.budgetZ he hs (B.scalesZ he hs hc hf hl) Z (by decide : 0 < 1152)).trans
  have hq := qposZ s
  have hh : (d:ℝ) ≤ 3840 := by exact_mod_cast hd
  have hz := Nat.cast_nonneg (α:=ℝ) Z.card
  unfold startErrZ highZ lowCostZ spanUnits
  push_cast
  rw [show (2*(d:ℝ)*(2*1152+Z.card+2*d)*(45*(1/qZ s)*(8*B.indices.card))) =
    (2*d*(2*1152+Z.card+2*d)*360/qZ s)*(B.indices.card:ℝ) by ring,← add_mul]
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  rw [← add_div]
  apply div_le_div_of_nonneg_right _ hq.le
  nlinarith only [hh,hz,mul_le_mul_of_nonneg_right hh hz,
    mul_self_le_mul_self (Nat.cast_nonneg d) hh]
end
end AuxNiceness.C3.LegalBand

/- ClassZ -/
namespace AuxNiceness.C3.LegalBand
open Finset Cost
open scoped Classical
noncomputable section
variable (B : LegalBand)
theorem ratioZ {x n f e : ℝ} (hn : 0 < n) (hf : 0 < f) (hf' : f ≤ 1)
    (he : e ≤ 1/2) (ha : 1-f ≤ e) (hx : n-x ≤ e*n) (hu : x ≤ n) :
    |x/f/n - 1| ≤ 2*e := by
  have hl : 0 ≤ e := by linarith
  have hm : 1/2 ≤ f := by linarith
  have hs : 1 ≤ (2*e+1)*f := by linarith only [ha,mul_le_mul_of_nonneg_left hm hl]
  apply abs_le.mpr
  constructor
  · rw [le_sub_iff_add_le,le_div_iff₀ hn,le_div_iff₀ hf]
    apply (mul_le_of_le_one_right (by nlinarith : 0 ≤ (- (2*e)+1)*n) hf').trans
    linarith only [hx,mul_nonneg hl hn.le]
  · rw [sub_le_iff_le_add,div_le_iff₀ hn,div_le_iff₀ hf]
    exact hu.trans (by linarith only [mul_le_mul_of_nonneg_right hs hn.le])

theorem openZ {s d : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : d+13 ≤ B.L) (hd : d ≤ 3840)
    {Z : Finset ℕ} (hz : Z ⊆ range B.b) (hu : 20*Z.card ≤ B.b)
    (hm : startErrZ s Z.card ≤ 1/2) :
    |B.opening d Z - 1| ≤ 2*startErrZ s Z.card := by
  have hp : s < B.b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 0 < B.b := by omega
  unfold opening productRatio
  rw [Nat.sub_zero,Nat.sub_zero,card_sdiff_of_subset hz,card_range]
  apply ratioZ B.card_pos (fill_positive hb (by omega)) (fill_le_one _ hb (Nat.sub_le _ _)) hm _
    (B.start_lossZ he hs hc hf hl hd Z) (B.independent_cap _ _ _)
  have hq := qposZ s
  let m := 2*d+2*1152
  have hw : (m:ℝ) ≤ 9984 := by exact_mod_cast (show m ≤ 9984 by unfold m;omega)
  unfold startErrZ
  apply le_trans _ (div_le_div_of_nonneg_left (by positivity) hq (qbaseZ he))
  rw [le_div_iff₀ (by positivity)]
  apply (fillZ (u:=Z.card) (m:=m) hb (by unfold m;omega)).trans
  nlinarith only [hw,Nat.cast_nonneg (α:=ℝ) Z.card,mul_le_mul_of_nonneg_right hw
    (Nat.cast_nonneg (α:=ℝ) Z.card),mul_self_le_mul_self (Nat.cast_nonneg m) hw]

def deltaZ (s u : ℕ) := classCost/(2:ℝ)^(s/3) + 2*startErrZ s u

theorem classZ {s g v : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hL : B.s₂+B.s₃=B.b)
    (hg : 192*blockChoice B.b s v ≤ g) (hg' : 2*g ≤ B.L)
    {Z : Finset ℕ} (hz : Z ⊆ range B.b) (hu : 20*Z.card ≤ B.b)
    (hm : startErrZ s Z.card ≤ 1/2) :
    |B.conditioned g v Z - 1| ≤ deltaZ s Z.card := by
  obtain ⟨d,_,hd,h⟩ := B.normalized_groups he (by omega) hc hf hL hg hg'
  have hl : d+13 ≤ B.L := by unfold blockChoice at hg;omega
  exact (abs_sub_le _ (B.opening d Z) _).trans
    (add_le_add (h Z hu) (B.openZ he hs hc hf hl hd hz hu hm))
end
end AuxNiceness.C3.LegalBand

/- GuardZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
open LegalBand
theorem guardZ {s b G : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s) {Z : Finset ℕ} (hz : Z ⊆ range b)
    (hu : 20*Z.card ≤ b) (hm : startErrZ s Z.card ≤ 1/2) :
    |guardRatioZ b (gapFor b s G) (extraFor b s) Z - 1| ≤ deltaZ s Z.card := by
  obtain ⟨B,h₁,h₂,_⟩ := canonical_estimates he hs hg ha
  have c : Cover b B := ⟨h₁,h₂⟩
  obtain ⟨hw,hw'⟩ := parameter_room he hs hg
  have H := guard_bounds he hs hg ha
  have hL : sqLength b + cuLength b = b := by
    have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
    have hh : b%5 ≠ 1 := he ▸ mod_five ha
    unfold cuLength sqLength rootLen;omega
  unfold guardRatioZ
  rw [← c.count H.base H.gap H.shift hz]
  have pos : 0 < ∑ i ∈ allowedClasses b, ((B i).indices.card:ℝ) :=
    sum_pos (fun i _ => (B i).card_pos) (allowed_nonempty he (by omega))
  have hh := weighted_classes (allowedClasses b) (fun i => ((B i).indices.card:ℝ))
    (fun i => (B i).conditioned (gapFor b s G) (extraFor b s) Z)
    (1-deltaZ s Z.card) (1+deltaZ s Z.card) (fun i _ => (B i).card_pos.le) pos (by
      intro i hi
      obtain ⟨e,l,r,z,d,_,p⟩ := h₁ i hi
      have h := (B i).classZ (e.trans he) (by omega) (by rw [d,e]) p (by rw [r,z,e,hL])
        (g:=gapFor b s G) (v:=extraFor b s) (by rw [e];exact hw) (by rw [l];exact hw')
        (Z:=Z) (by rw [e];exact hz) (by rw [e];exact hu) hm
      exact ⟨by linarith only [(abs_le.mp h).1],by linarith only [(abs_le.mp h).2]⟩)
  unfold classMean
  exact abs_le.mpr ⟨by linarith only [hh.1],by linarith only [hh.2]⟩

def totalZ (b s u : ℕ) := lossZ b + deltaZ s u

theorem total_monoZ {u v : ℕ} (b s : ℕ) (h : u ≤ v) : totalZ b s u ≤ totalZ b s v := by
  unfold totalZ deltaZ startErrZ
  gcongr
  exact qposZ s |>.le

theorem total_nnZ (b s u : ℕ) : 0 ≤ totalZ b s u := by
  have hh := constant_nonneg
  unfold totalZ lossZ deltaZ startErrZ classCost qZ
  positivity

theorem main_nnZ (b u : ℕ) : 0 ≤ mainZ b u :=
  mul_nonneg (fill_nonneg _ _ _) (Nat.cast_nonneg _)

theorem count_errorZ :
    ∃ i : ℕ, ∀ s ≥ i, ¬ 4 ∣ s → ∀ b : ℕ, b=2^s →
      ∀ Z ⊆ range b, Z.card ≤ allowanceR b s → startErrZ s Z.card ≤ 1/2 →
      |sizeZ b Z - mainZ b Z.card| ≤ totalZ b s Z.card * mainZ b Z.card := by
  obtain ⟨j,h⟩ := transferZ (G:=603536) (by decide)
  refine ⟨j+6035360,?_⟩
  intro s hs ha b he Z hz hu hm
  have hw := (Nat.mul_le_mul_left 40 hu).trans allowance_sizeR
  have hg := guardZ (G:=603536) he (by omega) (by decide) ha hz (by omega) hm
  have hh := h s (by omega) ha b he Z hz hu
  apply (abs_sub_le _ _ _).trans
  unfold totalZ
  rw [add_mul]
  apply add_le_add hh
  rw [← sub_one_mul,abs_mul,abs_of_nonneg (main_nnZ _ _)]
  exact mul_le_mul_of_nonneg_right hg (main_nnZ _ _)
end Cost
end
end AuxNiceness.C3

/- RatioZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
open LegalBand

theorem relativeZ {x y m p e : ℝ} (hp : 0 ≤ p) (he : 0 ≤ e) (hl : m/2 ≤ x)
    (hx : |x-m| ≤ e*m) (hy : |y-m*p| ≤ e*(m*p)) :
    |y-x*p| ≤ 4*e*(x*p) := by
  rw [show y-x*p = (y-m*p) - (x-m)*p by ring]
  apply (abs_sub _ _).trans
  rw [abs_mul,abs_of_nonneg hp]
  linarith only [hy,mul_le_mul_of_nonneg_right hx hp,
    mul_le_mul_of_nonneg_right hl (mul_nonneg he hp)]

theorem emptyZ (b : ℕ) : sizeZ b ∅ = (Xset b).card := by simp [sizeZ,avoiding]
theorem refZ (b : ℕ) : mainZ b 0 = exteriorMass b * (A b).card := by
  rw [mainZ,Nat.sub_zero,exterior_eq]

theorem inclusionZ :
    ∃ i : ℕ, ∀ s ≥ i, ¬ 4 ∣ s → ∀ b : ℕ, b=2^s →
      ∀ Z ⊆ range b, Z.card ≤ allowanceR b s → startErrZ s Z.card ≤ 1/2 →
      |sizeZ b Z - (Xset b).card*inclusion b (rootLen b) Z.card| ≤
        4*totalZ b s Z.card*((Xset b).card*inclusion b (rootLen b) Z.card) := by
  obtain ⟨i,h⟩ := count_errorZ
  obtain ⟨j,hj⟩ := exterior_power_two
  refine ⟨i+j+18,?_⟩
  intro s hs ha b he Z hz hu hm
  have hp : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hl : rootLen b ≤ b := by unfold rootLen;omega
  have hw := (Nat.mul_le_mul_left 40 hu).trans allowance_sizeR
  have ht : b-rootLen b+Z.card ≤ b := by unfold rootLen;omega
  have hf := h s (by omega) ha b he Z hz hu hm
  have he' : mainZ b Z.card = mainZ b 0*inclusion b (rootLen b) Z.card := by
    unfold mainZ
    rw [avoided_fill ht,Nat.sub_sub_self hl,Nat.sub_zero]
    ring
  rw [he'] at hf
  have h₀ := h s (by omega) ha b he ∅ (empty_subset _) (by simp)
    (le_trans (b:=startErrZ s Z.card) (by
      unfold startErrZ
      exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left
        (add_le_add_left (Nat.cast_le.mpr (by simp : (∅ : Finset ℕ).card ≤ Z.card)) _) (by norm_num)) (qposZ s).le) hm)
  rw [card_empty,emptyZ] at h₀
  apply relativeZ (inclusion_nonneg _ _ _) (total_nnZ _ _ _) _ _ hf
  · rw [refZ];exact (hj s (by omega) ha b he).1
  · exact h₀.trans (mul_le_mul_of_nonneg_right (total_monoZ _ _ (Nat.zero_le _)) (main_nnZ _ _))

theorem bernoulliZ {b u : ℕ} (hb : 18 ≤ b) (hu : u ≤ rootLen b) :
    ((rootLen b:ℝ)/b)^u - inclusion b (rootLen b) u ≤ 6*(u:ℝ)^2/b := by
  let l := rootLen b
  have hl : l ≤ b := by unfold l rootLen;omega
  have hh : b ≤ 6*l := by unfold l rootLen;omega
  have hp : 0 < l := by omega
  have hp' : 0 < (l:ℝ) := by positivity
  have hw : 0 < (b.descFactorial u:ℝ) := by exact_mod_cast Nat.descFactorial_pos.mpr (hu.trans hl)
  have h₁ : fill l l u * ((l:ℝ)/b)^u ≤ inclusion b l u := by
    unfold fill inclusion
    rw [div_pow,div_mul_div_cancel₀ (by positivity : (l:ℝ)^u ≠ 0)]
    exact div_le_div_of_nonneg_left (by positivity) hw (by exact_mod_cast Nat.descFactorial_le_pow b u)
  have h₂ := fillZ (m:=u) (u:=0) hp (by omega)
  simp only [Nat.sub_zero,Nat.cast_zero,zero_add] at h₂
  have hn := sub_nonneg.mpr (fill_le_one u hp le_rfl)
  have h₃ : ((l:ℝ)/b)^u ≤ 1 := pow_le_one₀ (by positivity)
    ((div_le_one (by positivity)).mpr (by exact_mod_cast hl))
  change ((l:ℝ)/b)^u - inclusion b l u ≤ _
  apply le_trans (b:=1-fill l l u)
  · linarith only [h₁,mul_le_mul_of_nonneg_left h₃ hn]
  rw [le_div_iff₀ (by positivity)]
  linarith only [h₂,mul_le_mul_of_nonneg_left (show (b:ℝ) ≤ 6*l by exact_mod_cast hh) hn]
end Cost
end
end AuxNiceness.C3

/- FixedZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
open LegalBand

def constantZ (m : ℕ) := 4*(guardConstant+2+classCost+2*(1000000000000*((m:ℝ)+1)))
def independentZ (m : ℕ) := constantZ m+6*(m:ℝ)^2

theorem const_nnZ (m : ℕ) : 0 ≤ constantZ m := by
  have h := constant_nonneg
  unfold constantZ classCost;positivity

theorem independent_nnZ (m : ℕ) : 0 ≤ independentZ m :=
  add_nonneg (const_nnZ _) (by positivity)

theorem uniform_lossZ {s b m u : ℕ} (he : b=2^s) (hu : u ≤ m) :
    4*totalZ b s u ≤ constantZ m/qZ s := by
  have hp := qposZ s
  have hb := qbaseZ he
  have hz : 1 ≤ (b:ℝ) := by rw [he,Nat.cast_pow,Nat.cast_ofNat];exact one_le_pow₀ (by norm_num)
  have h₁ : qZ s ≤ (b:ℝ)^2 := hb.trans (by nlinarith)
  have h₂ : qZ s ≤ (2:ℝ)^(s/3) := pow_le_pow_right₀ (by norm_num) (by unfold depthZ;omega)
  apply (mul_le_mul_of_nonneg_left (total_monoZ b s hu) (by norm_num : (0:ℝ) ≤ 4)).trans
  have hh := constant_nonneg
  have h₃ := div_le_div_of_nonneg_left (by positivity : 0 ≤ guardConstant+2) hp h₁
  have h₄ := div_le_div_of_nonneg_left (by unfold classCost;positivity : 0 ≤ classCost) hp h₂
  unfold totalZ deltaZ lossZ startErrZ constantZ
  have alg (a b c d e f : ℝ) (h : a/d ≤ a/f) (k : b/e ≤ b/f) :
      4*(a/d+(b/e+2*(c/f))) ≤ 4*(a+b+2*c)/f := by
    simp only [div_eq_mul_inv] at *
    linarith only [h,k]
  exact alg _ _ _ _ _ _ h₃ h₄

theorem roomZ {s b m u : ℕ} (he : b=2^s)
    {n : ℕ} (hn : 2000000000000*((m:ℝ)+1) ≤ n) (hm : 40*m ≤ n) (hs : 9*(n+3) ≤ s) (hu : u ≤ m) :
    u ≤ allowanceR b s ∧ startErrZ s u ≤ 1/2 := by
  have hd : n ≤ depthZ s := by unfold depthZ;omega
  have hq : n ≤ 2^depthZ s := hd.trans Nat.lt_two_pow_self.le
  constructor
  · apply (Nat.le_div_iff_mul_le (by positivity : 0 < 40*2^(s/4))).mpr
    rw [← mul_assoc,he]
    apply (Nat.mul_le_mul_right _ ((show u*40 ≤ n by omega).trans hq)).trans
    rw [← pow_add]
    exact Nat.pow_le_pow_right (by decide) (by unfold depthZ;omega)
  · unfold startErrZ
    rw [div_le_div_iff₀ (qposZ s) (by norm_num),one_mul]
    have h₁ : 2000000000000*((m:ℝ)+1) ≤ qZ s := by apply hn.trans;unfold qZ;exact_mod_cast hq
    linarith only [h₁,show (u:ℝ) ≤ m by exact_mod_cast hu]

theorem fixed_labelsZ (m : ℕ) :
    ∃ i : ℕ, ∀ s ≥ i, ¬ 4 ∣ s → ∀ b : ℕ, b=2^s →
      ∀ Z ⊆ range b, Z.card ≤ m →
      |sizeZ b Z - (Xset b).card*inclusion b (rootLen b) Z.card| ≤
        constantZ m/qZ s*((Xset b).card*inclusion b (rootLen b) Z.card) ∧
      |sizeZ b Z - (Xset b).card*((rootLen b:ℝ)/b)^Z.card| ≤
        independentZ m/qZ s*(Xset b).card := by
  obtain ⟨i,h⟩ := inclusionZ
  obtain ⟨n,hn⟩ := exists_nat_gt (2000000000000*((m:ℝ)+1))
  have hm : 40*m ≤ n := by
    have hh : 40*(m:ℝ) ≤ n := by linarith only [hn,Nat.cast_nonneg (α:=ℝ) m]
    exact_mod_cast hh
  refine ⟨i+9*(n+3),?_⟩
  intro s hs ha b he Z hz hu
  obtain ⟨h₁,h₂⟩ := roomZ he hn.le hm (by omega) hu
  have hp := inclusion_nonneg b (rootLen b) Z.card
  have hx := (h s (by omega) ha b he Z hz h₁ h₂).trans
    (mul_le_mul_of_nonneg_right (uniform_lossZ he hu) (mul_nonneg (Nat.cast_nonneg _) hp))
  refine ⟨hx,?_⟩
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hw := (Nat.mul_le_mul_left 40 h₁).trans allowance_sizeR
  have hb : 18 ≤ b := by omega
  have hl : rootLen b ≤ b := by unfold rootLen;omega
  have hg := inclusion_power hl Z.card
  have hh := hg.trans (pow_le_one₀ (by positivity)
    ((div_le_one (by positivity)).mpr (by exact_mod_cast hl)))
  have hd := (bernoulliZ hb (show Z.card ≤ rootLen b by unfold rootLen;omega)).trans
    ((div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (Nat.cast_nonneg (α:=ℝ) Z.card) (Nat.cast_le.mpr hu) 2)
      (by norm_num : (0:ℝ) ≤ 6)) (Nat.cast_nonneg _)).trans
        (div_le_div_of_nonneg_left (by positivity) (qposZ s) (qbaseZ he)))
  apply (abs_sub_le _ ((Xset b).card*inclusion b (rootLen b) Z.card) _).trans
  rw [independentZ,add_div,add_mul]
  apply add_le_add (hx.trans (mul_le_mul_of_nonneg_left
    (mul_le_of_le_one_right (Nat.cast_nonneg _) hh)
    (div_nonneg (const_nnZ _) (qposZ s).le)))
  rw [abs_sub_comm,← mul_sub,abs_of_nonneg (mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.mpr hg)),mul_comm]
  exact mul_le_mul_of_nonneg_right hd (Nat.cast_nonneg _)
end Cost
end
end AuxNiceness.C3

/- EnergyZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
open LegalBand

def energyLimitZ (s : ℕ) := 1/(2:ℝ)^(s/18)

theorem budget_limitZ (C : ℝ) :
    ∃ j : ℕ, ∀ s ≥ j, C / qZ s ≤ energyLimitZ s := by
  obtain ⟨n,hn⟩ := exists_nat_gt C
  refine ⟨18*(n+3),?_⟩
  intro s hs
  have hm : C ≤ (2:ℝ)^n := hn.le.trans (by exact_mod_cast (Nat.lt_two_pow_self (n:=n)).le)
  unfold energyLimitZ
  rw [div_le_div_iff₀ (qposZ _) (by positivity),one_mul]
  apply (mul_le_mul_of_nonneg_right hm (by positivity : 0 ≤ (2:ℝ)^(s/18))).trans
  rw [← pow_add]
  exact pow_le_pow_right₀ (by norm_num) (by unfold depthZ;omega)

theorem energy_rateZ {s b : ℕ} (he : b=2^s) (hs : 180 ≤ s) :
    energyLimitZ s ^ 20 * b ≤ 1 := by
  rw [energyLimitZ,div_pow,one_pow,← pow_mul,div_mul_eq_mul_div,one_mul,he,Nat.cast_pow,Nat.cast_ofNat]
  exact (div_le_one (by positivity)).mpr (pow_le_pow_right₀ (by norm_num) (by omega))

theorem energy_budgetZ (k : ℕ) :
    ∃ i : ℕ, ∀ s ≥ i, ∀ b : ℕ, b=2^s →
      16*(k+1:ℝ)*(4^(2^k)*(independentZ (2^k)/qZ s) + ((2:ℝ)^k)^2/b) ≤ energyLimitZ s := by
  obtain ⟨i,h⟩ := budget_limitZ (16*(k+1:ℝ)*(4^(2^k)*independentZ (2^k) + ((2:ℝ)^k)^2))
  refine ⟨i,?_⟩
  intro s hs b he
  apply le_trans _ (h s hs)
  rw [mul_div_assoc,add_div,mul_div_assoc]
  exact mul_le_mul_of_nonneg_left (add_le_add le_rfl
    (div_le_div_of_nonneg_left (by positivity) (qposZ s) (qbaseZ he))) (by positivity)

def typicalZ (b s k : ℕ) [NeZero b] (n : ℕ) :=
  quietF b n ∧ ∀ j ∈ Icc 2 k, energyF (Fin j) (ZMod.val (n:=b))
    ((rootLen b:ℝ)/b) (unused b (cubeExterior b n)) < energyLimitZ s

theorem abundantZ (k : ℕ) :
    ∃ i : ℕ, ∀ s ≥ i, ¬ 4 ∣ s → ∀ (b : ℕ) [NeZero b], b=2^s →
      exteriorMass b * (A b).card / 2 ≤ ((good b (typicalZ b s k)).card:ℝ) := by
  obtain ⟨i,h⟩ := fourier_gowersF
  obtain ⟨j,hj⟩ := fixed_labelsZ (2^k)
  obtain ⟨l,hl⟩ := energy_budgetZ k
  refine ⟨i+j+l,?_⟩
  intro s hs ha b _ he
  apply h s (by omega) ha b he (ZMod b) ZMod.val (ZMod.val_injective b) (ZMod.card b)
    ZMod.val_lt k _ _ (div_nonneg (independent_nnZ _) (qposZ s).le)
    (by unfold energyLimitZ;positivity) _ (hl s (by omega) b he)
  intro U hu hs'
  exact (hj s (by omega) ha b he U hu hs').2
end Cost
end
end AuxNiceness.C3

/- BiasZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
theorem complete_sumZ {b j : ℕ} (hj : 0 < j) (hu : j < b) :
    ∑ d ∈ range b, turnZ (d*((j:ℝ)/b)) = 0 := by
  have hb : 0 < b := by omega
  have he (d : ℕ) : turnZ (d*((j:ℝ)/b)) = rootZ b ^ (j*d) := by
    rw [rootZ,← Complex.exp_nat_mul,turnZ]
    push_cast
    congr 1
    ring
  have h := root_orthogonal hb hu hb
  simpa [he,hj.ne'] using h

theorem log_powerZ {s b : ℕ} (he : b=2^s) (hs : 180 ≤ s) :
    (768*sqrt (log b / b))^4 * b ≤ 1 := by
  have hp : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : (1:ℝ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
  have hb' : (0:ℝ) < b := by positivity
  have hl := log_nonneg hb
  have hl' : log b ≤ (s:ℝ) := by
    rw [he,Nat.cast_pow,Nat.cast_ofNat,log_pow]
    exact mul_le_of_le_one_right (by positivity) ((log_le_iff_le_exp (by norm_num)).mpr
      (by linarith only [add_one_le_exp (1:ℝ)]))
  have hh : (s:ℝ) ≤ 4*2^(s/4) := by
    have hx : s/4 < 2^(s/4) := Nat.lt_two_pow_self
    exact_mod_cast (show s ≤ 4*2^(s/4) by omega)
  have hu : (768:ℝ)^4 * (4*2^(s/4))^2 ≤ b := by
    rw [he,Nat.cast_pow,Nat.cast_ofNat,mul_pow,← pow_mul,← mul_assoc]
    apply (mul_le_mul_of_nonneg_right (show (768:ℝ)^4*4^2 ≤ 2^44 by norm_num) (by positivity)).trans
    rw [← pow_add]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  have hv := (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hl (hl'.trans hh) 2)
    (by positivity : (0:ℝ) ≤ 768^4)).trans hu
  rw [mul_pow,show 4=2*2 by decide, pow_mul (sqrt _),sq_sqrt (by positivity)]
  field_simp
  exact hv

def biasZ (b : ℕ) (D : Finset ℕ) (j : ℕ) :=
  ‖∑ d ∈ D, turnZ (d*((j:ℝ)/b))‖ / (D.card:ℝ)

theorem quiet_biasZ {b s : ℕ} (he : b=2^s) (hs : 180 ≤ s)
    {D : Finset ℕ} (hd : D.card = rootLen b)
    (h : ∀ x, ‖spectrumF b D x‖ ≤ 128*sqrt (log b/b)) {j : ℕ} (hj : 0 < j) (hu : j < b) :
    biasZ b D j ^ 4 * b ≤ 1 := by
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 0 < (rootLen b:ℝ) := by exact_mod_cast (show 0 < rootLen b by unfold rootLen;omega)
  have hc : (rootLen b:ℝ) < b := by exact_mod_cast (show rootLen b < b by unfold rootLen;omega)
  have hl : (b:ℝ) ≤ 6*rootLen b := by exact_mod_cast (show b ≤ 6*rootLen b by unfold rootLen;omega)
  apply le_trans _ (log_powerZ he hs)
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  unfold biasZ
  rw [hd]
  apply pow_le_pow_left₀ (by positivity)
  have hh := h ((j:ℝ)/b)
  rw [spectrumF,rawF,complete_sumZ hj hu,mul_zero,sub_zero,norm_div,Complex.norm_real,
    Real.norm_eq_abs,abs_of_pos (sub_pos.mpr hc),div_le_iff₀ (sub_pos.mpr hc)] at hh
  rw [div_le_iff₀ hb]
  apply hh.trans
  linarith only [mul_le_mul_of_nonneg_right hl (sqrt_nonneg (log b/b)),
    mul_nonneg hb.le (sqrt_nonneg (log b/b))]
end Cost
end
end AuxNiceness.C3

/- FamilyZ -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
def familyZ (b s k : ℕ) [NeZero b] (D : Finset ℕ) : Prop :=
  D ⊆ range b ∧ D.card = rootLen b ∧
  (∀ x : ℝ, ‖spectrumF b D x‖ ≤ 128*sqrt (log b/b)) ∧
  (∀ j : ℕ, 0 < j → j < b → biasZ b D j ^ 4 * b ≤ 1) ∧
  ∀ j ∈ Icc 2 k, energyF (Fin j) (ZMod.val (n:=b)) ((rootLen b:ℝ)/b) D < energyLimitZ s

def leftoverZ (b n : ℕ) := unused b (cubeExterior b n)

def rootsZ (b s k : ℕ) [NeZero b] :=
  good b (fun n => familyZ b s k (leftoverZ b n))

theorem populationZ (k : ℕ) :
    ∃ i : ℕ, ∀ s ≥ i, ¬ 4 ∣ s → ∀ (b : ℕ) [NeZero b], b=2^s →
      exteriorMass b * (A b).card / 2 ≤ ((rootsZ b s k).card:ℝ) := by
  obtain ⟨i,h⟩ := abundantZ k
  refine ⟨i+180,?_⟩
  intro s hs ha b _ he
  have hp : s < b := he.symm ▸ Nat.lt_two_pow_self
  apply (h s (by omega) ha b he).trans
  apply Nat.cast_le.mpr
  apply card_le_card
  intro n hn
  obtain ⟨hn,hx,hq,ht⟩ := mem_filter.mp hn
  have hd := leftover_size (by omega : 18 ≤ b) hn hx
  exact mem_filter.mpr ⟨hn,hx,sdiff_subset,hd,hq,
    fun j hj hu => quiet_biasZ he (by omega) hd hq hj hu,ht⟩

theorem centeredZ {b : ℕ} (hb : 18 ≤ b) (n i : ℕ) :
    AuxNiceness.C3.centered ((rootLen b:ℝ)/b) b i n =
      digitF (leftoverZ b n) ((rootLen b:ℝ)/b) (dig b (n^3) (rootLen b+i)) := by
  have hd : dig b (n^3) (rootLen b+i) < b := Nat.mod_lt _ (by omega)
  simp only [AuxNiceness.C3.centered,mask,digitF,leftoverZ,unused,mem_sdiff,mem_range,hd,
    true_and,List.mem_toFinset,ite_not]

theorem mean_zeroZ {b : ℕ} (hb : 18 ≤ b) {D : Finset ℕ} (hd : D ⊆ range b)
    (hl : D.card = rootLen b) :
    ∑ d ∈ range b, digitF D ((rootLen b:ℝ)/b) d = 0 := by
  have ht : (range b).filter (fun d => d ∈ D) = D := by
    ext d; exact mem_filter.trans ⟨And.right,fun h => ⟨hd h,h⟩⟩
  have hp : (0:ℝ) < b := by positivity
  simp only [digitF,div_eq_mul_inv,← sum_mul,sum_sub_distrib,← sum_filter,ht,
    sum_const,nsmul_eq_mul,hl,card_range]
  field_simp
  ring

theorem conj3_of_middleZ (k S : ℕ)
    (mid : ∀ s ≥ S, ¬ 4 ∣ s → ∀ (b : ℕ) [NeZero b], b=2^s →
      middleMass b * (rootsZ b s k).card / 2 ≤
        ∑ n ∈ rootsZ b s k, ∏ i ∈ range (rootLen b), mask b n i) : conj3 := by
  obtain ⟨j,h⟩ := populationZ k
  refine ⟨max 100 (2^(S+j)),?_⟩
  intro b hf hb
  obtain ⟨s,_,ha,he⟩ := hf
  let : NeZero b := ⟨by omega⟩
  have hs : S+j ≤ s := by
    by_contra! hc
    have hp : (2:ℕ)^s < 2^j * 2^S := by
      rw [← pow_add];exact Nat.pow_lt_pow_right (by decide) (by omega)
    rw [mul_comm,← pow_add] at hp
    omega
  have hx := h s (by omega) ha b he
  have hm := mid s (by omega) ha b he
  unfold rootsZ at hm
  rw [count_eq] at hm
  have hn : 0 ≤ middleMass b := by unfold middleMass; positivity
  calc
    _ ≤ benchmark b / 4 * (A b).card :=
      mul_le_mul_of_nonneg_right (rate b (by omega)) (by positivity)
    _ = middleMass b * (exteriorMass b * (A b).card / 2) / 2 := by
      rw [← factorization]; ring
    _ ≤ middleMass b * (rootsZ b s k).card / 2 :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hx hn) (by norm_num)
    _ ≤ _ := hm
    _ ≤ _ := by
      apply Nat.cast_le.mpr
      apply card_le_card
      intro n hn'
      obtain ⟨hg,hm'⟩ := mem_filter.mp hn'
      exact mem_filter.mpr ⟨(mem_filter.mp hg).1,hm'⟩
end Cost
end
end AuxNiceness.C3

























































