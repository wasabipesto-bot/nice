import LowBand

/-!
# N4, part 1: the head scales of a complete band with a parameter that tends to 0

`Niceness.C3.LegalBand.ready` (module `LowBand` of the outside package) proves the two families of
scale conditions needed by `Niceness.C3.Progression.head_start` with the fixed parameter `10^(-13)`.
Here the same conditions are proved with the parameter `etaR s = 1/2^(s/9-1)`, which tends to 0 with
the base `b = 2^s` (Lemma R of `Z12/N4-EXTERIOR.md`), and `head_start` is applied with it (Lemma B).

Nothing of the package is changed; its declarations are used as they are. The proofs of `span_rate`,
`coeff_bounds_r`, `coeff_gap_r` and `ready_rate` follow the package's `span_bounds`, `coeff_bounds`,
`coeff_gap` and `ready` line by line, with the scale `K` and the parameter as variables.
-/

noncomputable section
namespace N4
open Finset Niceness Niceness.C3
open scoped Classical

/-- The scale `K = 2^(s/3-3)` (natural division and subtraction). -/
def Kr (s : ℕ) : ℝ := (2:ℝ)^(s/3-3)

/-- The parameter `η = 1/2^(s/9-1)`; it is at most `2^(17/9) * b^(-1/9)` for `b = 2^s`. -/
def etaR (s : ℕ) : ℝ := 1/(2:ℝ)^(s/9-1)

theorem Kr_pos (s : ℕ) : 0 < Kr s := by unfold Kr; positivity

theorem etaR_pos (s : ℕ) : 0 < etaR s := by unfold etaR; positivity

theorem etaR_le_one (s : ℕ) : etaR s ≤ 1 := by
  unfold etaR
  exact (div_le_one (by positivity)).mpr (one_le_pow₀ (by norm_num))

theorem etaR_cube (s : ℕ) : etaR s ^ 3 = 1/(2:ℝ)^((s/9-1)*3) := by
  unfold etaR
  rw [div_pow, one_pow, ← pow_mul]

theorem Kr_etaR (s : ℕ) : 1 ≤ Kr s * etaR s ^ 3 := by
  rw [etaR_cube, Kr, ← div_eq_mul_one_div, le_div_iff₀ (by positivity), one_mul]
  exact pow_le_pow_right₀ (by norm_num) (by omega)

theorem two_le_base_etaR {b s : ℕ} (he : b = 2^s) (hs : 9 ≤ s) : 2 ≤ (b:ℝ) * etaR s := by
  rw [etaR, he, Nat.cast_pow, Nat.cast_ofNat, ← div_eq_mul_one_div, le_div_iff₀ (by positivity),
    ← pow_succ']
  exact pow_le_pow_right₀ (by norm_num) (by omega)

theorem two_div_base_le_etaR {b s : ℕ} (he : b = 2^s) (hs : 9 ≤ s) : 2/(b:ℝ) ≤ etaR s := by
  have hb : 0 < (b:ℝ) := by rw [he]; positivity
  rw [div_le_iff₀ hb, mul_comm]
  exact two_le_base_etaR he hs

theorem inv_base_le_etaR_cube {b s : ℕ} (he : b = 2^s) : 1/(b:ℝ) ≤ etaR s ^ 3 := by
  rw [etaR_cube, he, Nat.cast_pow, Nat.cast_ofNat]
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))

theorem inv_cube_root_le_etaR (s : ℕ) : 1/(2:ℝ)^(s/3) ≤ etaR s := by
  unfold etaR
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))

theorem etaR_small {s : ℕ} (hs : 120000 ≤ s) : etaR s ≤ 1/(2:ℝ)^40 := by
  unfold etaR
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))

/-- The lower bounds of `LegalBand.span_bounds` with the scale `Kr s` in place of `10^39`. -/
theorem span_rate (B : LegalBand) {s : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : 2 ≤ B.L) :
    2*Kr s*(B.b:ℝ)^(B.s₂-1) ≤ B.spanRoots^2 ∧
    2*Kr s*(B.b:ℝ)^(B.s₃-1) ≤ B.spanRoots^3 := by
  have hb : 8 ≤ B.b := by
    rw [he]; exact Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 3 ≤ s)
  let h := min (3*B.s₂) (2*B.s₃)
  have hm : 6*(B.L-1)+2 ≤ h := by
    have := B.h₂'; have := B.h₃'; unfold h; omega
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
    congr 1; omega
  have span : (2:ℝ)^(s*h/6) ≤ B.spanRoots := by
    unfold LegalBand.spanRoots LegalBand.spanUnits
    have hq : 2^(s*h/6) ≤ B.step*(8*B.indices.card) := by
      rw [← eq,← Nat.mul_assoc B.step]
      exact Nat.mul_le_mul (by omega) (B.block_card he (by omega) hl hc hf)
    exact_mod_cast hq
  have hk : 2*Kr s = (2:ℝ)^(s/3-2) := by
    rw [Kr, ← pow_succ']
    congr 1; omega
  refine ⟨?_,?_⟩
  · have hy := Nat.mul_le_mul_left s lo
    rw [Nat.mul_succ,Nat.mul_left_comm s 3] at hy
    rw [hk]
    apply le_trans _ (pow_le_pow_left₀ (by positivity) span 2)
    rw [he,Nat.cast_pow,Nat.cast_ofNat,← pow_mul,← pow_add,← pow_mul]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  · have hy := Nat.mul_le_mul_left s lo'
    rw [Nat.mul_succ,Nat.mul_left_comm s 2] at hy
    rw [hk]
    apply le_trans _ (pow_le_pow_left₀ (by positivity) span 3)
    rw [he,Nat.cast_pow,Nat.cast_ofNat,← pow_mul,← pow_add,← pow_mul]
    exact pow_le_pow_right₀ (by norm_num) (by omega)

theorem coeff_bounds_r {b N K : ℝ} {p t k L d : ℕ} (hK : 0 ≤ K)
    (hb : 2 ≤ b) (hn : 0 ≤ N) (hi : 2*K*b^(t-1) ≤ N^k)
    (hu : N ≤ b^(L+2)) (hp : p ≤ t) (ht : (L+2)*k ≤ d+10+p) :
    2*K/b ≤ N^k/b^p ∧ N^k/b^p ≤ b^(d+10) := by
  have h : 0 < b := by linarith
  have h2K : 0 ≤ 2*K := by linarith
  rw [div_le_div_iff₀ h (by positivity),div_le_iff₀ (by positivity),← pow_add]
  constructor
  · apply le_trans _ (mul_le_mul_of_nonneg_right hi h.le)
    rw [mul_assoc (2*K),← pow_succ]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by linarith : 1 ≤ b) (by omega)) h2K
  · apply (pow_le_pow_left₀ hn hu k).trans
    rw [← pow_mul]
    exact pow_le_pow_right₀ (by linarith) ht

theorem coeff_gap_r {b x K : ℝ} {p q : ℕ} (hb : 2 ≤ b) (hx : 0 ≤ x)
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

/-- `LegalBand.scale_box` with a scale `K` and a parameter `η` subject to `1 ≤ K η³`, `2 ≤ b η`. -/
theorem scale_box_r {b d : ℕ} {M K η u v : ℝ} (hb : 1 ≤ (b:ℝ)) (hK : 0 < K) (hη : 0 < η)
    (hKη : 1 ≤ K*η^3) (hbη : 2 ≤ (b:ℝ)*η)
    (hm : (b:ℝ)^(d+11) ≤ M) (hl : K/b ≤ max |u| |v|)
    (hu : |u| ≤ (b:ℝ)^(d+10)) (hv : |v| ≤ (b:ℝ)^(d+10)) :
    headScale b M η u v := by
  have hp : 0 < (b:ℝ) := by linarith
  have hn : 0 < M := lt_of_lt_of_le (by positivity) hm
  have h3 : 0 ≤ η^3 := by positivity
  refine ⟨lt_of_lt_of_le (div_pos hK hp) hl,?_,?_⟩
  · have e₁ : 1/(b:ℝ) ≤ (K*η^3)/b := div_le_div_of_nonneg_right hKη hp.le
    have e₂ : (K*η^3)/b = K/b*η^3 := by ring
    exact (e₁.trans_eq e₂).trans (mul_le_mul_of_nonneg_right hl h3)
  · rw [div_mul_eq_mul_div,one_mul,div_le_iff₀ hn]
    have hmax : max |u| |v| ≤ (b:ℝ)^(d+10) := max_le hu hv
    have h1 : (1:ℝ) ≤ (b:ℝ)^(d+10) := one_le_pow₀ hb
    have h2 : (b:ℝ)^(d+11) = (b:ℝ)^(d+10)*b := by
      rw [show d+11=d+10+1 by omega,pow_succ]
    have h4 : η*(b:ℝ)^(d+11) ≤ η*M := mul_le_mul_of_nonneg_left hm hη.le
    have h5 : 2*(b:ℝ)^(d+10) ≤ (b:ℝ)*η*(b:ℝ)^(d+10) :=
      mul_le_mul_of_nonneg_right hbη (by positivity)
    have h6 : (b:ℝ)*η*(b:ℝ)^(d+10) = η*(b:ℝ)^(d+11) := by rw [h2]; ring
    linarith

/-- Lemma R: `LegalBand.ready` with the parameter `etaR s` in place of `10^(-13)`. -/
theorem ready_rate (B : LegalBand) {s d : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : d+13 ≤ B.L) :
    B.phaseReady d (etaR s) := by
  obtain ⟨hx,hy⟩ := span_rate B he hs hc hf (by omega)
  obtain ⟨_,_,hu,hm⟩ := B.span_bounds he hs hc hf (by omega)
  have hK := Kr_pos s
  have h : 2 ≤ (B.b:ℝ) := by exact_mod_cast B.hb
  have h1 : 1 ≤ (B.b:ℝ) := by linarith
  have hh : (B.b:ℝ)^(d+11) ≤ B.spanUnits :=
    (pow_le_pow_right₀ h1 (by omega : d+11 ≤ B.L-2)).trans hm
  have hn : 0 ≤ B.spanRoots := by
    unfold LegalBand.spanRoots LegalBand.spanUnits; positivity
  have ht := B.h₂'
  have ht' := B.h₃'
  let x := fun i => B.spanRoots^2/(B.b:ℝ)^(B.s₂-d+i+1)
  let y := fun i => B.spanRoots^3/(B.b:ℝ)^(B.s₃-d+(i-d)+1)
  let C := (B.b:ℝ)^(d+10)
  have cx (i : ℕ) (hi : i < d) : 2*Kr s/B.b ≤ x i ∧ x i ≤ C :=
    coeff_bounds_r hK.le h hn hx hu (by omega) (by omega)
  have cy (i : ℕ) (hi : d ≤ i) (hj : i < 2*d) : 2*Kr s/B.b ≤ y i ∧ y i ≤ C :=
    coeff_bounds_r hK.le h hn hy hu (by omega) (by omega)
  have hk : Kr s/B.b ≤ 2*Kr s/B.b :=
    div_le_div_of_nonneg_right (by linarith) (by positivity)
  have px (i : ℕ) : 0 ≤ x i := by unfold x;positivity
  have py (i : ℕ) : 0 ≤ y i := by unfold y;positivity
  have pc : |(0:ℝ)| ≤ C := by rw [abs_zero];unfold C;positivity
  have diff {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (ha' : a ≤ C) (hb' : b ≤ C) :
      |a-b| ≤ C := abs_le.mpr ⟨by linarith,by linarith⟩
  have sb {u v : ℝ} (hlo : Kr s/B.b ≤ max |u| |v|) (hu' : |u| ≤ C) (hv' : |v| ≤ C) :
      headScale B.b B.spanUnits (etaR s) u v :=
    scale_box_r h1 hK (etaR_pos s) (Kr_etaR s) (two_le_base_etaR he (by omega)) hh hlo hu' hv'
  constructor
  · intro i hi
    rw [mem_range] at hi
    by_cases e : i < d
    · simp only [LegalBand.slots,e,↓reduceIte,Position.U,Position.V,Bool.false_eq_true]
      exact sb ((hk.trans (cx i e).1).trans ((le_abs_self _).trans (le_max_left _ _)))
        (by rw [abs_of_nonneg (px i)];exact (cx i e).2) pc
    · simp only [LegalBand.slots,e,↓reduceIte,Position.U,Position.V]
      have w := cy i (by omega) hi
      exact sb ((hk.trans w.1).trans ((le_abs_self _).trans (le_max_right _ _)))
        pc (by rw [abs_of_nonneg (py i)];exact w.2)
  · intro i hi j hj hij
    rw [mem_range] at hi hj
    by_cases e : i < d <;> by_cases f : j < d
    · have a := cx i e
      have b := cx j f
      have gap : Kr s/B.b ≤ |x i-x j| := coeff_gap_r h (by positivity) a.1 b.1 (by omega)
      simp only [LegalBand.slots,e,f,↓reduceIte,Position.U,Position.V,Bool.false_eq_true,sub_zero]
      exact sb (gap.trans (le_max_left _ _)) (diff (px i) (px j) a.2 b.2) pc
    · have a := cx i e
      have b := cy j (by omega) hj
      simp only [LegalBand.slots,e,f,↓reduceIte,Position.U,Position.V,Bool.false_eq_true,sub_zero,
        zero_sub]
      apply sb ((hk.trans a.1).trans ((le_abs_self _).trans (le_max_left _ _)))
      · rw [abs_of_nonneg (px i)];exact a.2
      · rw [abs_neg,abs_of_nonneg (py j)];exact b.2
    · have a := cy i (by omega) hi
      have b := cx j f
      simp only [LegalBand.slots,e,f,↓reduceIte,Position.U,Position.V,Bool.false_eq_true,sub_zero,
        zero_sub]
      apply sb ((hk.trans a.1).trans ((le_abs_self _).trans (le_max_right _ _)))
      · rw [abs_neg,abs_of_nonneg (px j)];exact b.2
      · rw [abs_of_nonneg (py i)];exact a.2
    · have a := cy i (by omega) hi
      have b := cy j (by omega) hj
      have gap : Kr s/B.b ≤ |y i-y j| := coeff_gap_r h (by positivity) a.1 b.1 (by omega)
      simp only [LegalBand.slots,e,f,↓reduceIte,Position.U,Position.V,sub_zero]
      exact sb (gap.trans (le_max_right _ _)) pc (diff (py i) (py j) a.2 b.2)

/-- Lemma B: at a depth `d ≤ 3840`, the indices of a complete band whose `2d` leading digits are not
distinct or meet a set `F` of at most 2308 labels number at most `27614822400 * etaR s` times the
number of indices (`27614822400 = 7680 * 9988 * 45 * 8`). This is the package's private `bad_heads`
(module `LowHeadInit`, bound `1/300`) with the parameter `etaR s` in `Progression.head_start`. -/
theorem bad_heads_rate (B : LegalBand) {s d : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : d+13 ≤ B.L) (hd : d ≤ 3840)
    {F : Finset ℕ} (hF : F.card ≤ 2308) :
    (((B.indices.filter fun i => ¬headOK B.b (range (2*d)) F (B.slots d) (B.root i)).card):ℝ)
      ≤ 27614822400 * etaR s * B.indices.card := by
  have hb := B.hb
  have hpos := B.card_pos
  have hu : (0:ℝ) < B.step := by exact_mod_cast B.hs
  have hmu : 0 < B.spanUnits := by unfold LegalBand.spanUnits; positivity
  have hnu : 0 < B.spanRoots := by unfold LegalBand.spanRoots; positivity
  have cap : ∀ i ∈ B.indices, (B.root i:ℝ) ≤ B.spanRoots := by
    intro i hi
    unfold LegalBand.spanRoots LegalBand.spanUnits
    exact_mod_cast B.root_cap he (by omega) (by omega) hc hf i hi
  have h := ready_rate B he hs hc hf hl
  have hη := etaR_pos s
  refine (Progression.head_start B B.indices (range (2*d)) F (B.slots d)
    (by omega : 0 < B.b) hnu hmu rfl hη (etaR_le_one s) (inv_base_le_etaR_cube he)
    cap h.1 h.2).trans ?_
  rw [card_range,LegalBand.spanUnits]
  have hd' : ((2*d:ℕ):ℝ) ≤ 7680 := by exact_mod_cast (show 2*d ≤ 7680 by omega)
  have hf' : (F.card:ℝ) ≤ 2308 := by exact_mod_cast hF
  have hX : 0 ≤ 45 * etaR s * (8 * (B.indices.card:ℝ)) := by positivity
  have hA : ((2*d:ℕ):ℝ) * ((F.card:ℝ) + ((2*d:ℕ):ℝ)) ≤ 7680 * ((2308:ℝ)+7680) :=
    mul_le_mul hd' (add_le_add hf' hd') (by positivity) (by norm_num)
  calc
    _ ≤ 7680 * ((2308:ℝ)+7680) * (45 * etaR s * (8 * B.indices.card)) :=
      mul_le_mul_of_nonneg_right hA hX
    _ = _ := by ring

end N4
#print axioms N4.ready_rate
#print axioms N4.bad_heads_rate
