import Conj5.Strings

/-!
# The high part (BLUEPRINT-F5 §4.9, module `HighPart`; PROOF Definition 6.1, Lemmas 6.2, 6.3)

All sizes are behind definitions; nothing here is ever evaluated (`w`, `G`, `T` are astronomically large).
F5-D7: `w`, `G` are multiples of `P` defined through `Nat.log`, not the least such multiples.
Switches are 0-indexed (`ν : Fin ns`; PROOF's `ν` is `ν + 1`).
-/

namespace Conj5

open Finset

/-- `𝒜₀` (a natural upper bound for the sum of the absolute values of the coefficients of `n₀`) -/
def A0 {b : ℕ} (m : ℕ) (M : Macro b) : ℕ :=
  4 + ∑ i ∈ range m, ((M.C i).natAbs + ∑ j : Fin b, (M.Dm i j).natAbs) + M.Hc

/-- `A_max = b^{jmax} + L₀ b^h` (`A_top < b^{jmax}`) -/
def Amax (b jmax : ℕ) : ℕ := b ^ jmax + L0 b * b ^ hh b

/-- `𝒜 = 8(1 + 𝒜₀)³ A_max³ b^{h+3P}` -/
def Acal {b : ℕ} (m : ℕ) (M : Macro b) (jmax : ℕ) : ℕ :=
  8 * (1 + A0 m M) ^ 3 * Amax b jmax ^ 3 * b ^ (hh b + 3 * PP b)

/-- `w`: a multiple of `P` with `b^w > 2d³𝒜` -/
def wW {b : ℕ} (m : ℕ) (M : Macro b) (jmax : ℕ) : ℕ :=
  PP b * (Nat.log b (2 * dd b ^ 3 * Acal m M jmax) + 1)

/-- `Z₀ = w + 2h + 3P` -/
def Z0 {b : ℕ} (m : ℕ) (M : Macro b) (jmax : ℕ) : ℕ := wW m M jmax + 2 * hh b + 3 * PP b

/-- `G`: a multiple of `P`, `G ≥ w + 4h + 3Z_max + 3P`, `Z_max = Z₀ 4^{ns}` -/
def GG {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) : ℕ :=
  PP b * ((wW m M jmax + 4 * hh b + 3 * (Z0 m M jmax * 4 ^ ns) + 3 * PP b) / PP b + 1)

/-- `T = G · 16^{3ns+1}` -/
def TT {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) : ℕ := GG m M jmax ns * 16 ^ (3 * ns + 1)

/-- `Θ = 3T + 2w` -/
def Theta {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) : ℕ := 3 * TT m M jmax ns + 2 * wW m M jmax

/-- the radix-16 codes `E_{ν,i}` (`i = 1, 2, 3`) -/
def Ec (ν i : ℕ) : ℕ := 16 ^ (3 * ν + i)

/-- the exponents of the labels (Definition 6.1); `η ν = true`: separated (`η_ν = P`) -/
def hexp {b : ℕ} (m : ℕ) (M : Macro b) (jmax ns : ℕ) (η : Fin ns → Bool) : HighExp ns where
  elo := fun ν => GG m M jmax ns * (Ec ν 1 + Ec ν 2 + Ec ν 3) - Z0 m M jmax * 4 ^ (ν : ℕ)
  ehi := fun ν => GG m M jmax ns * (Ec ν 1 + Ec ν 2 + Ec ν 3) + (if η ν then PP b else 0)
  eU := fun ν => GG m M jmax ns * (3 * Ec ν 1)
  eV := fun ν => GG m M jmax ns * (3 * Ec ν 2)
  eW := fun ν => GG m M jmax ns * (3 * Ec ν 3) - hh b
  eT := TT m M jmax ns

/-- the label variables -/
def isLabel {q ns : ℕ} : Var q ns → Bool
  | .Y => false
  | .Z _ => false
  | _ => true

/-- a pattern: a monomial in the label variables of degree at most `3` -/
def IsPattern {q ns : ℕ} (L : Var q ns →₀ ℕ) : Prop :=
  (∀ v ∈ L.support, isLabel v = true) ∧ ldeg L ≤ 3

/-- the code of a pattern (`lo`/`hi` copies of `s_ν` both have code `σ_ν`) -/
def code {q ns : ℕ} (L : Var q ns →₀ ℕ) : ℕ :=
  ∑ ν : Fin ns, ((L (.lo ν) + L (.hi ν)) * (Ec ν 1 + Ec ν 2 + Ec ν 3) + L (.U ν) * (3 * Ec ν 1)
      + L (.Vv ν) * (3 * Ec ν 2) + L (.Ww ν) * (3 * Ec ν 3)) + L .T * 16 ^ (3 * ns + 1)

/-- the multiset `E` of a pattern (copies of `s_ν` identified) -/
def collapse {q ns : ℕ} (L : Var q ns →₀ ℕ) : (Fin ns → ℕ) × (Fin ns → ℕ) × (Fin ns → ℕ) × (Fin ns → ℕ) × ℕ :=
  (fun ν => L (.lo ν) + L (.hi ν), fun ν => L (.U ν), fun ν => L (.Vv ν), fun ν => L (.Ww ν), L .T)

/-- the designed pair of switch `ν`: `{s_ν, s_ν, s_ν}` (all upper copies) and `{u_ν, v_ν, w_ν}` -/
noncomputable def triS {q ns : ℕ} (ν : Fin ns) : Var q ns →₀ ℕ := Finsupp.single (.hi ν) 3

noncomputable def triU {q ns : ℕ} (ν : Fin ns) : Var q ns →₀ ℕ :=
  Finsupp.single (.U ν) 1 + Finsupp.single (.Vv ν) 1 + Finsupp.single (.Ww ν) 1

/-! ### Auxiliary lemmas (leg HIGH) -/

section HighAux
variable {q ns : ℕ}

theorem digits_inj_aux (β : ℕ) : ∀ (N : ℕ) (d d' : ℕ → ℕ), (∀ k < N, d k < β) → (∀ k < N, d' k < β) →
    ∑ k ∈ range N, d k * β ^ k = ∑ k ∈ range N, d' k * β ^ k → ∀ k < N, d k = d' k := by
  intro N
  induction N with
  | zero => intro d d' _ _ _ k hk; omega
  | succ N ih =>
    intro d d' hd hd' h k hk
    have hβ : 0 < β := lt_of_le_of_lt (Nat.zero_le _) (hd 0 (by omega))
    have e : ∀ f : ℕ → ℕ, ∑ k ∈ range (N + 1), f k * β ^ k
        = f 0 + β * ∑ k ∈ range N, f (k + 1) * β ^ k := by
      intro f
      rw [Finset.sum_range_succ', Finset.mul_sum, add_comm]
      congr 1
      · simp
      · exact Finset.sum_congr rfl (fun i _ => by ring)
    rw [e d, e d'] at h
    have h0 : d 0 = d' 0 := by
      have := congrArg (· % β) h
      simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (hd 0 (by omega)),
        Nat.mod_eq_of_lt (hd' 0 (by omega))] at this
      exact this
    rcases k with _ | k
    · exact h0
    · rw [h0] at h
      have hs := Nat.eq_of_mul_eq_mul_left hβ (Nat.add_left_cancel h)
      exact ih (fun k => d (k + 1)) (fun k => d' (k + 1)) (fun k hk => hd _ (by omega))
        (fun k hk => hd' _ (by omega)) hs k (by omega)

/-- the label part written out -/
noncomputable def labelSum (L : Var q ns →₀ ℕ) : Var q ns →₀ ℕ :=
  ∑ ν : Fin ns, (Finsupp.single (.lo ν) (L (.lo ν)) + Finsupp.single (.hi ν) (L (.hi ν))
      + Finsupp.single (.U ν) (L (.U ν)) + Finsupp.single (.Vv ν) (L (.Vv ν))
      + Finsupp.single (.Ww ν) (L (.Ww ν))) + Finsupp.single .T (L .T)

theorem labelSum_eq {L : Var q ns →₀ ℕ} (hL : IsPattern L) : labelSum L = L := by
  have hz : ∀ v, isLabel v = false → L v = 0 := by
    intro v hv
    by_contra hne
    have := hL.1 v (Finsupp.mem_support_iff.mpr hne)
    rw [hv] at this; exact Bool.false_ne_true this
  ext v
  cases v <;> simp [labelSum, Finsupp.single_apply]
  all_goals exact (hz _ rfl).symm

theorem pattern_ext {L L' : Var q ns →₀ ℕ} (hL : IsPattern L) (hL' : IsPattern L')
    (hlo : ∀ ν, L (.lo ν) = L' (.lo ν)) (hhi : ∀ ν, L (.hi ν) = L' (.hi ν))
    (hU : ∀ ν, L (.U ν) = L' (.U ν)) (hV : ∀ ν, L (.Vv ν) = L' (.Vv ν))
    (hW : ∀ ν, L (.Ww ν) = L' (.Ww ν)) (hT : L .T = L' .T) : L = L' := by
  rw [← labelSum_eq hL, ← labelSum_eq hL']
  simp only [labelSum, hlo, hhi, hU, hV, hW, hT]

/-- `mpos` as an additive map -/
def mposHom (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) : (Var q ns →₀ ℕ) →+ ℕ where
  toFun := mpos V x E
  map_zero' := by simp [mpos]
  map_add' := mpos_add V x E

theorem mpos_single (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (v : Var q ns) (e : ℕ) :
    mpos V x E (Finsupp.single v e) = e * vpos V x E v := by
  unfold mpos; exact Finsupp.sum_single_index (by simp)

theorem mpos_pattern (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) {L : Var q ns →₀ ℕ} (hL : IsPattern L) :
    mpos V x E L = ∑ ν : Fin ns, (L (.lo ν) * E.elo ν + L (.hi ν) * E.ehi ν + L (.U ν) * E.eU ν
      + L (.Vv ν) * E.eV ν + L (.Ww ν) * E.eW ν) + L .T * E.eT := by
  conv_lhs => rw [← labelSum_eq hL]
  have h : ∀ f : Fin ns → (Var q ns →₀ ℕ), mpos V x E (∑ ν, f ν) = ∑ ν, mpos V x E (f ν) :=
    fun f => map_sum (mposHom (q := q) V x E) f univ
  unfold labelSum
  rw [mpos_add, h]
  simp [mpos_add, mpos_single, vpos]


/-- the non-`T` label degree -/
def nonT (L : Var q ns →₀ ℕ) : ℕ :=
  ∑ ν : Fin ns, (L (.lo ν) + L (.hi ν) + L (.U ν) + L (.Vv ν) + L (.Ww ν))

theorem ldeg_eq_nonT (L : Var q ns →₀ ℕ) : ldeg L = nonT L + L .T := rfl

/-- the separated upper copies, the radix-4 guard, the `w`-labels -/
def hiE (η : Fin ns → Bool) (L : Var q ns →₀ ℕ) : ℕ := ∑ ν : Fin ns, (if η ν then L (.hi ν) else 0)

def loA (L : Var q ns →₀ ℕ) : ℕ := ∑ ν : Fin ns, L (.lo ν) * 4 ^ (ν : ℕ)

def wsum (L : Var q ns →₀ ℕ) : ℕ := ∑ ν : Fin ns, L (.Ww ν)

theorem Ec_bounds (ν : Fin ns) :
    1 ≤ Ec ν 1 ∧ Ec ν 1 + Ec ν 2 + Ec ν 3 + 1 ≤ 16 ^ (3 * ns + 1) ∧ 3 * Ec ν 1 + 1 ≤ 16 ^ (3 * ns + 1)
      ∧ 3 * Ec ν 2 + 1 ≤ 16 ^ (3 * ns + 1) ∧ 3 * Ec ν 3 + 1 ≤ 16 ^ (3 * ns + 1) ∧ Ec ν 1 ≤ Ec ν 3 := by
  have hν := ν.isLt
  have ha : 1 ≤ 16 ^ (3 * (ν : ℕ) + 1) := Nat.one_le_pow _ _ (by norm_num)
  have hle : 16 ^ (3 * (ν : ℕ) + 1) * 4096 ≤ 16 ^ (3 * ns + 1) := by
    calc 16 ^ (3 * (ν : ℕ) + 1) * 4096 = 16 ^ (3 * (ν : ℕ) + 4) := by ring
      _ ≤ 16 ^ (3 * ns + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have e2 : Ec ν 2 = 16 ^ (3 * (ν : ℕ) + 1) * 16 := by unfold Ec; ring
  have e3 : Ec ν 3 = 16 ^ (3 * (ν : ℕ) + 1) * 256 := by unfold Ec; ring
  have e1 : Ec ν 1 = 16 ^ (3 * (ν : ℕ) + 1) := rfl
  rw [e1, e2, e3]
  refine ⟨ha, ?_, ?_, ?_, ?_, ?_⟩ <;> omega

theorem pow4_bound (ν : Fin ns) : 4 * 4 ^ (ν : ℕ) ≤ 4 ^ ns := by
  calc 4 * 4 ^ (ν : ℕ) = 4 ^ ((ν : ℕ) + 1) := by ring
    _ ≤ 4 ^ ns := Nat.pow_le_pow_right (by norm_num) ν.isLt

theorem code_strong {L : Var q ns →₀ ℕ} : code L + nonT L ≤ ldeg L * 16 ^ (3 * ns + 1) := by
  rw [ldeg_eq_nonT]
  unfold code nonT
  rw [add_mul, Finset.sum_mul]
  have key : ∀ ν : Fin ns, ((L (.lo ν) + L (.hi ν)) * (Ec ν 1 + Ec ν 2 + Ec ν 3) + L (.U ν) * (3 * Ec ν 1)
      + L (.Vv ν) * (3 * Ec ν 2) + L (.Ww ν) * (3 * Ec ν 3))
      + (L (.lo ν) + L (.hi ν) + L (.U ν) + L (.Vv ν) + L (.Ww ν))
      ≤ (L (.lo ν) + L (.hi ν) + L (.U ν) + L (.Vv ν) + L (.Ww ν)) * 16 ^ (3 * ns + 1) := by
    intro ν
    obtain ⟨-, h1, h2, h3, h4, -⟩ := Ec_bounds ν
    generalize 16 ^ (3 * ns + 1) = K at *
    nlinarith [Nat.mul_le_mul_left (L (.lo ν) + L (.hi ν)) h1, Nat.mul_le_mul_left (L (.U ν)) h2,
      Nat.mul_le_mul_left (L (.Vv ν)) h3, Nat.mul_le_mul_left (L (.Ww ν)) h4]
  have := Finset.sum_le_sum (fun ν (_ : ν ∈ (univ : Finset (Fin ns))) => key ν)
  rw [Finset.sum_add_distrib] at this
  omega

theorem hiE_le (η : Fin ns → Bool) (L : Var q ns →₀ ℕ) : hiE η L ≤ nonT L := by
  unfold hiE nonT
  refine Finset.sum_le_sum (fun ν _ => ?_)
  split_ifs <;> omega

theorem neg_bound {Z h : ℕ} (hZ : 2 * h ≤ Z) (L : Var q ns →₀ ℕ) :
    4 * (Z * loA L + h * wsum L) ≤ Z * 4 ^ ns * nonT L := by
  unfold loA wsum nonT
  rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, Finset.mul_sum]
  refine Finset.sum_le_sum (fun ν _ => ?_)
  have h4 := pow4_bound ν
  have h1 : 1 ≤ 4 ^ (ν : ℕ) := Nat.one_le_pow _ _ (by norm_num)
  have h4' : 4 ≤ 4 ^ ns := by omega
  generalize 4 ^ ns = K at *
  generalize 4 ^ (ν : ℕ) = k at *
  nlinarith [Nat.mul_le_mul_left (Z * L (.lo ν)) h4, Nat.mul_le_mul_left (L (.Ww ν)) hZ,
    Nat.mul_le_mul_left (Z * L (.Ww ν)) h4', Nat.zero_le (Z * K * (L (.hi ν) + L (.U ν) + L (.Vv ν)))]

/-- the sizes -/
theorem GG_gt {b m jmax ns : ℕ} (M : Macro b) (hb : 3 ≤ b) :
    wW m M jmax + 4 * hh b + 3 * (Z0 m M jmax * 4 ^ ns) + 3 * PP b < GG m M jmax ns := by
  unfold GG
  have hP : 0 < PP b := by unfold PP; have := dd_pos hb; positivity
  exact Nat.lt_mul_div_succ _ hP

/-- **the position of a pattern** -/
theorem pos_formula {b m jmax ns : ℕ} {M : Macro b} (hb : 3 ≤ b) (η : Fin ns → Bool) (V : ℕ)
    (x : ℕ → ℕ) {L : Var b ns →₀ ℕ} (hL : IsPattern L) :
    (mpos V x (hexp m M jmax ns η) L : ℤ) = (GG m M jmax ns : ℤ) * code L + (PP b : ℤ) * hiE η L
      - (Z0 m M jmax : ℤ) * loA L - (hh b : ℤ) * wsum L := by
  have hG := GG_gt (m := m) (jmax := jmax) (ns := ns) M hb
  rw [mpos_pattern V x _ hL]
  have s1 : ∀ ν : Fin ns, Z0 m M jmax * 4 ^ (ν : ℕ) ≤ GG m M jmax ns * (Ec ν 1 + Ec ν 2 + Ec ν 3) := by
    intro ν
    have := pow4_bound ν
    have := (Ec_bounds ν).1
    calc Z0 m M jmax * 4 ^ (ν : ℕ) ≤ Z0 m M jmax * 4 ^ ns := Nat.mul_le_mul_left _ (by omega)
      _ ≤ GG m M jmax ns := by omega
      _ ≤ _ := Nat.le_mul_of_pos_right _ (by omega)
  have s2 : ∀ ν : Fin ns, hh b ≤ GG m M jmax ns * (3 * Ec ν 3) := by
    intro ν
    have := (Ec_bounds ν).1
    have := (Ec_bounds ν).2.2.2.2.2
    calc hh b ≤ GG m M jmax ns := by omega
      _ ≤ _ := Nat.le_mul_of_pos_right _ (by omega)
  have key : ∀ ν : Fin ns,
      ((L (.lo ν) * (GG m M jmax ns * (Ec ν 1 + Ec ν 2 + Ec ν 3) - Z0 m M jmax * 4 ^ (ν : ℕ))
        + L (.hi ν) * (GG m M jmax ns * (Ec ν 1 + Ec ν 2 + Ec ν 3) + if η ν = true then PP b else 0)
        + L (.U ν) * (GG m M jmax ns * (3 * Ec ν 1)) + L (.Vv ν) * (GG m M jmax ns * (3 * Ec ν 2))
        + L (.Ww ν) * (GG m M jmax ns * (3 * Ec ν 3) - hh b) : ℕ) : ℤ)
      = (GG m M jmax ns : ℤ) * ((((L (.lo ν) : ℤ) + L (.hi ν)) * (Ec ν 1 + Ec ν 2 + Ec ν 3)
          + L (.U ν) * (3 * Ec ν 1) + L (.Vv ν) * (3 * Ec ν 2) + L (.Ww ν) * (3 * Ec ν 3)))
        + (PP b : ℤ) * (if η ν = true then (L (.hi ν) : ℤ) else 0)
        - (Z0 m M jmax : ℤ) * ((L (.lo ν) : ℤ) * 4 ^ (ν : ℕ)) - (hh b : ℤ) * (L (.Ww ν) : ℤ) := by
    intro ν
    push_cast [Nat.cast_sub (s1 ν), Nat.cast_sub (s2 ν)]
    split_ifs <;> ring
  simp only [hexp]
  unfold code hiE loA wsum TT
  rw [Nat.cast_add, Nat.cast_sum, Finset.sum_congr rfl (fun ν _ => key ν)]
  push_cast
  simp only [Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_sub_distrib, mul_add]
  ring


theorem collapse_triS (ν0 : Fin ns) : collapse (triS (q := q) ν0)
    = (fun ν => if ν = ν0 then 3 else 0, fun _ => 0, fun _ => 0, fun _ => 0, 0) := by
  simp only [collapse, triS, Finsupp.single_apply, Prod.mk.injEq]
  refine ⟨funext fun ν => ?_, funext fun ν => ?_, funext fun ν => ?_, funext fun ν => ?_, ?_⟩ <;>
    simp [eq_comm]

theorem collapse_triU (ν0 : Fin ns) : collapse (triU (q := q) ν0)
    = (fun _ => 0, fun ν => if ν = ν0 then 1 else 0, fun ν => if ν = ν0 then 1 else 0,
        fun ν => if ν = ν0 then 1 else 0, 0) := by
  simp only [collapse, triU, Finsupp.single_apply, Finsupp.add_apply, Prod.mk.injEq]
  refine ⟨funext fun ν => ?_, funext fun ν => ?_, funext fun ν => ?_, funext fun ν => ?_, ?_⟩ <;>
    simp [eq_comm]

theorem isPattern_triS (ν0 : Fin ns) : IsPattern (triS (q := q) ν0) := by
  refine ⟨fun v hv => ?_, ?_⟩
  · have := Finsupp.support_single_subset hv
    rw [Finset.mem_singleton] at this; subst this; rfl
  · have : ldeg (triS (q := q) ν0) = nonT (triS (q := q) ν0) + 0 := by
      rw [ldeg_eq_nonT]; simp [triS]
    rw [this]; unfold nonT
    rw [Finset.sum_eq_single ν0]
    · simp [triS]
    · intro ν _ hν; simp [triS, Ne.symm hν]
    · simp

theorem isPattern_triU (ν0 : Fin ns) : IsPattern (triU (q := q) ν0) := by
  refine ⟨fun v hv => ?_, ?_⟩
  · simp only [triU, Finsupp.mem_support_iff, Finsupp.add_apply, Finsupp.single_apply] at hv
    cases v <;> simp_all [isLabel]
  · have : ldeg (triU (q := q) ν0) = nonT (triU (q := q) ν0) + 0 := by
      rw [ldeg_eq_nonT]; simp [triU]
    rw [this]; unfold nonT
    rw [Finset.sum_eq_single ν0]
    · simp [triU]
    · intro ν _ hν; simp [triU, Ne.symm hν]
    · simp

theorem le_nonT (L : Var q ns →₀ ℕ) (ν : Fin ns) :
    L (.lo ν) + L (.hi ν) + L (.U ν) + L (.Vv ν) + L (.Ww ν) ≤ nonT L :=
  Finset.single_le_sum (f := fun ν => L (.lo ν) + L (.hi ν) + L (.U ν) + L (.Vv ν) + L (.Ww ν))
    (fun _ _ => Nat.zero_le _) (Finset.mem_univ ν)

theorem rest_zero {L : Var q ns →₀ ℕ} (hL : ldeg L ≤ 3) (ν0 : Fin ns)
    (h : 3 ≤ L (.lo ν0) + L (.hi ν0) + L (.U ν0) + L (.Vv ν0) + L (.Ww ν0)) :
    (∀ ν, ν ≠ ν0 → L (.lo ν) + L (.hi ν) + L (.U ν) + L (.Vv ν) + L (.Ww ν) = 0) ∧ L .T = 0 := by
  rw [ldeg_eq_nonT] at hL
  refine ⟨fun ν hν => ?_, ?_⟩
  · have := Finset.sum_le_sum_of_subset (f := fun ν => L (.lo ν) + L (.hi ν) + L (.U ν) + L (.Vv ν)
      + L (.Ww ν)) (Finset.subset_univ {ν0, ν})
    rw [Finset.sum_pair (Ne.symm hν)] at this
    unfold nonT at hL
    omega
  · have := le_nonT L ν0; omega


/-- a function on `Fin ns` extended by `0` -/
def ext0 (f : Fin ns → ℕ) (n : ℕ) : ℕ := if h : n < ns then f ⟨n, h⟩ else 0

theorem ext0_fin (f : Fin ns → ℕ) (ν : Fin ns) : ext0 f ν = f ν := by
  simp [ext0, ν.isLt]

theorem ext0_le (f : Fin ns → ℕ) {c : ℕ} (h : ∀ ν, f ν ≤ c) (n : ℕ) : ext0 f n ≤ c := by
  unfold ext0; split_ifs
  · exact h _
  · exact Nat.zero_le _

/-- the radix-16 digits of a code -/
def dig (L : Var q ns →₀ ℕ) (k : ℕ) : ℕ :=
  if k = 3 * ns + 1 then L .T
  else if k % 3 = 1 then ext0 (fun ν => L (.lo ν) + L (.hi ν)) (k / 3) + 3 * ext0 (fun ν => L (.U ν)) (k / 3)
  else if k % 3 = 2 then ext0 (fun ν => L (.lo ν) + L (.hi ν)) (k / 3) + 3 * ext0 (fun ν => L (.Vv ν)) (k / 3)
  else if k = 0 then 0
  else ext0 (fun ν => L (.lo ν) + L (.hi ν)) (k / 3 - 1) + 3 * ext0 (fun ν => L (.Ww ν)) (k / 3 - 1)

theorem sum_range3 (f : ℕ → ℕ) : ∀ n, ∑ k ∈ range (3 * n + 2), f k
    = f 0 + ∑ j ∈ range n, (f (3 * j + 1) + f (3 * j + 2) + f (3 * j + 3)) + f (3 * n + 1)
  | 0 => by simp [Finset.sum_range_succ]
  | n + 1 => by
    rw [show 3 * (n + 1) + 2 = 3 * n + 2 + 1 + 1 + 1 by ring, Finset.sum_range_succ,
      Finset.sum_range_succ, Finset.sum_range_succ, sum_range3 f n, Finset.sum_range_succ]
    rw [show 3 * n + 2 + 1 + 1 = 3 * (n + 1) + 1 by ring, show 3 * n + 2 + 1 = 3 * n + 3 by ring]
    ring

theorem dig_1 (L : Var q ns →₀ ℕ) (ν : Fin ns) :
    dig L (3 * ν + 1) = L (.lo ν) + L (.hi ν) + 3 * L (.U ν) := by
  have := ν.isLt
  have e : (3 * (ν : ℕ) + 1) / 3 = ν := by omega
  unfold dig
  rw [ite_eq_right (by omega), ite_eq_left (by omega), e, ext0_fin, ext0_fin]

theorem dig_2 (L : Var q ns →₀ ℕ) (ν : Fin ns) :
    dig L (3 * ν + 2) = L (.lo ν) + L (.hi ν) + 3 * L (.Vv ν) := by
  have := ν.isLt
  have e : (3 * (ν : ℕ) + 2) / 3 = ν := by omega
  unfold dig
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_left (by omega), e, ext0_fin, ext0_fin]

theorem dig_3 (L : Var q ns →₀ ℕ) (ν : Fin ns) :
    dig L (3 * ν + 3) = L (.lo ν) + L (.hi ν) + 3 * L (.Ww ν) := by
  have := ν.isLt
  have e : (3 * (ν : ℕ) + 3) / 3 - 1 = ν := by omega
  unfold dig
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), e, ext0_fin, ext0_fin]

theorem code_digits (L : Var q ns →₀ ℕ) :
    code L = ∑ k ∈ range (3 * ns + 2), dig L k * 16 ^ k := by
  rw [sum_range3]
  have h0 : dig L 0 = 0 := by unfold dig; rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_left rfl]
  have hT : dig L (3 * ns + 1) = L .T := by unfold dig; rw [ite_eq_left rfl]
  rw [h0, hT, zero_mul, zero_add]
  unfold code
  congr 1
  rw [← Fin.sum_univ_eq_sum_range (fun j => dig L (3 * j + 1) * 16 ^ (3 * j + 1)
    + dig L (3 * j + 2) * 16 ^ (3 * j + 2) + dig L (3 * j + 3) * 16 ^ (3 * j + 3)) ns]
  refine Finset.sum_congr rfl (fun ν _ => ?_)
  rw [dig_1, dig_2, dig_3]
  unfold Ec
  ring

theorem dig_lt {L : Var q ns →₀ ℕ} (hL : ldeg L ≤ 3) (k : ℕ) : dig L k < 16 := by
  rw [ldeg_eq_nonT] at hL
  have hc : ∀ ν : Fin ns, L (.lo ν) + L (.hi ν) ≤ 3 := fun ν => by have := le_nonT L ν; omega
  have hu : ∀ ν : Fin ns, L (.U ν) ≤ 3 := fun ν => by have := le_nonT L ν; omega
  have hv : ∀ ν : Fin ns, L (.Vv ν) ≤ 3 := fun ν => by have := le_nonT L ν; omega
  have hw : ∀ ν : Fin ns, L (.Ww ν) ≤ 3 := fun ν => by have := le_nonT L ν; omega
  have e1 := ext0_le _ hc; have e2 := ext0_le _ hu; have e3 := ext0_le _ hv; have e4 := ext0_le _ hw
  unfold dig
  split_ifs
  · omega
  · have := e1 (k / 3); have := e2 (k / 3); omega
  · have := e1 (k / 3); have := e3 (k / 3); omega
  · omega
  · have := e1 (k / 3 - 1); have := e4 (k / 3 - 1); omega


theorem quad_cases {c u v w c' u' v' w' : ℕ} (h1 : c + 3 * u = c' + 3 * u') (h2 : c + 3 * v = c' + 3 * v')
    (h3 : c + 3 * w = c' + 3 * w') (hb : c + u + v + w ≤ 3) (hb' : c' + u' + v' + w' ≤ 3) :
    (c = c' ∧ u = u' ∧ v = v' ∧ w = w') ∨ (c = 3 ∧ u' = 1 ∧ v' = 1 ∧ w' = 1)
      ∨ (c' = 3 ∧ u = 1 ∧ v = 1 ∧ w = 1) := by
  have hc : c ≤ 3 := by omega
  have hc' : c' ≤ 3 := by omega
  interval_cases c <;> interval_cases c' <;> omega

theorem eq_single_of_nonT {L : Var q ns →₀ ℕ} (hL : IsPattern L) (h0 : nonT L = 0) :
    L = Finsupp.single (Var.T : Var q ns) (ldeg L) := by
  have hz : ∀ ν : Fin ns, L (.lo ν) = 0 ∧ L (.hi ν) = 0 ∧ L (.U ν) = 0 ∧ L (.Vv ν) = 0 ∧ L (.Ww ν) = 0 :=
    fun ν => by have := le_nonT L ν; omega
  have hd : ldeg L = L .T := by rw [ldeg_eq_nonT, h0, zero_add]
  rw [hd]
  conv_lhs => rw [← labelSum_eq hL]
  unfold labelSum
  simp [hz]

theorem loA_inj {L L' : Var q ns →₀ ℕ} (hL : ldeg L ≤ 3) (hL' : ldeg L' ≤ 3) (h : loA L = loA L') :
    ∀ ν, L (.lo ν) = L' (.lo ν) := by
  have b1 : ∀ ν : Fin ns, L (.lo ν) ≤ 3 := fun ν => by
    have := le_nonT L ν; rw [ldeg_eq_nonT] at hL; omega
  have b2 : ∀ ν : Fin ns, L' (.lo ν) ≤ 3 := fun ν => by
    have := le_nonT L' ν; rw [ldeg_eq_nonT] at hL'; omega
  have e : ∀ A : Var q ns →₀ ℕ, loA A = ∑ k ∈ range ns, ext0 (fun ν => A (.lo ν)) k * 4 ^ k := by
    intro A
    rw [← Fin.sum_univ_eq_sum_range (fun k => ext0 (fun ν => A (.lo ν)) k * 4 ^ k) ns]
    simp only [loA, ext0_fin]
  rw [e, e] at h
  have hd := digits_inj_aux 4 ns _ _ (fun k _ => by have := ext0_le _ b1 k; omega)
    (fun k _ => by have := ext0_le _ b2 k; omega) h
  intro ν
  have := hd ν ν.isLt
  rwa [ext0_fin, ext0_fin] at this

theorem code_eq_of_collapse {L L' : Var q ns →₀ ℕ} (h : collapse L = collapse L') : code L = code L' := by
  simp only [collapse, Prod.mk.injEq, funext_iff] at h
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  unfold code
  simp only [h1, h2, h3, h4, h5]

theorem collapse_eq_triU {L : Var q ns →₀ ℕ} (hL : IsPattern L) {ν0 : Fin ns}
    (h : collapse L = collapse (triU (q := q) ν0)) : L = triU ν0 := by
  rw [collapse_triU] at h
  simp only [collapse, Prod.mk.injEq, funext_iff] at h
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  apply pattern_ext hL (isPattern_triU ν0)
  · intro ν; have := h1 ν; simp only [triU, Finsupp.add_apply, Finsupp.single_apply]; simp; omega
  · intro ν; have := h1 ν; simp only [triU, Finsupp.add_apply, Finsupp.single_apply]; simp; omega
  · intro ν; rw [h2 ν]; simp [triU, Finsupp.single_apply, eq_comm]
  · intro ν; rw [h3 ν]; simp [triU, Finsupp.single_apply, eq_comm]
  · intro ν; rw [h4 ν]; simp [triU, Finsupp.single_apply, eq_comm]
  · rw [h5]; simp [triU]

end HighAux

section HighSep
variable {b m jmax ns : ℕ} {M : Macro b}

theorem sep_code_lt (hb : 3 ≤ b) (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L L' : Var b ns →₀ ℕ}
    (hL : IsPattern L) (hL' : IsPattern L') (hc : code L < code L') :
    mpos V x (hexp m M jmax ns η) L + wW m M jmax + hh b ≤ mpos V x (hexp m M jmax ns η) L' := by
  have f := pos_formula (m := m) (M := M) (jmax := jmax) hb η V x hL
  have f' := pos_formula (m := m) (M := M) (jmax := jmax) hb η V x hL'
  have hG := GG_gt (m := m) (jmax := jmax) (ns := ns) M hb
  have hZ : Z0 m M jmax = wW m M jmax + 2 * hh b + 3 * PP b := rfl
  have h3 : nonT L ≤ 3 := by have := hL.2; rw [ldeg_eq_nonT] at this; omega
  have h3' : nonT L' ≤ 3 := by have := hL'.2; rw [ldeg_eq_nonT] at this; omega
  have nb := neg_bound (Z := Z0 m M jmax) (h := hh b) (by omega) L'
  have nb3 := Nat.mul_le_mul_left (Z0 m M jmax * 4 ^ ns) h3'
  have hi := Nat.mul_le_mul_left (PP b) (le_trans (hiE_le η L) h3)
  have gc := Nat.mul_le_mul_left (GG m M jmax ns) (show code L + 1 ≤ code L' from hc)
  have p1 := Nat.zero_le (PP b * hiE η L')
  have p2 := Nat.zero_le (Z0 m M jmax * loA L + hh b * wsum L)
  zify at nb nb3 hi gc p1 p2 hG hZ ⊢
  rw [f, f']
  nlinarith

theorem sep_same_collapse (hb : 3 ≤ b) (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L L' : Var b ns →₀ ℕ}
    (hL : IsPattern L) (hL' : IsPattern L') (hcol : collapse L = collapse L') (hne : L ≠ L') :
    mpos V x (hexp m M jmax ns η) L + wW m M jmax + hh b ≤ mpos V x (hexp m M jmax ns η) L' ∨
      mpos V x (hexp m M jmax ns η) L' + wW m M jmax + hh b ≤ mpos V x (hexp m M jmax ns η) L := by
  have f := pos_formula (m := m) (M := M) (jmax := jmax) hb η V x hL
  have f' := pos_formula (m := m) (M := M) (jmax := jmax) hb η V x hL'
  have hZ : Z0 m M jmax = wW m M jmax + 2 * hh b + 3 * PP b := rfl
  have hc := code_eq_of_collapse hcol
  have hcol' := hcol
  simp only [collapse, Prod.mk.injEq, funext_iff] at hcol'
  obtain ⟨c1, c2, c3, c4, c5⟩ := hcol'
  have hw : wsum L = wsum L' := by unfold wsum; simp only [c4]
  have h3 : nonT L ≤ 3 := by have := hL.2; rw [ldeg_eq_nonT] at this; omega
  have h3' : nonT L' ≤ 3 := by have := hL'.2; rw [ldeg_eq_nonT] at this; omega
  have hi := Nat.mul_le_mul_left (PP b) (le_trans (hiE_le η L) h3)
  have hi' := Nat.mul_le_mul_left (PP b) (le_trans (hiE_le η L') h3')
  have hA : loA L ≠ loA L' := by
    intro e
    have hlo := loA_inj hL.2 hL'.2 e
    exact hne (pattern_ext hL hL' hlo (fun ν => by have := c1 ν; have := hlo ν; omega) c2 c3 c4 c5)
  rcases lt_or_gt_of_ne hA with hlt | hlt
  · right
    have gc := Nat.mul_le_mul_left (Z0 m M jmax) (show loA L + 1 ≤ loA L' from hlt)
    zify at hi hi' gc hZ ⊢
    rw [f, f', hc, hw]
    nlinarith
  · left
    have gc := Nat.mul_le_mul_left (Z0 m M jmax) (show loA L' + 1 ≤ loA L from hlt)
    zify at hi hi' gc hZ ⊢
    rw [f, f', hc, hw]
    nlinarith

theorem sep_designed (hb : 3 ≤ b) (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L L' : Var b ns →₀ ℕ}
    (hL : IsPattern L) (hL' : IsPattern L') {ν0 : Fin ns} (hcol : collapse L = collapse (triS (q := b) ν0))
    (hU : L' = triU ν0) (hS : L ≠ triS ν0) (hc : code L = code L') :
    mpos V x (hexp m M jmax ns η) L + wW m M jmax + hh b ≤ mpos V x (hexp m M jmax ns η) L' := by
  have f := pos_formula (m := m) (M := M) (jmax := jmax) hb η V x hL
  have f' := pos_formula (m := m) (M := M) (jmax := jmax) hb η V x hL'
  have hZ : Z0 m M jmax = wW m M jmax + 2 * hh b + 3 * PP b := rfl
  rw [collapse_triS] at hcol
  simp only [collapse, Prod.mk.injEq, funext_iff] at hcol
  obtain ⟨c1, c2, c3, c4, c5⟩ := hcol
  have z : ∀ ν, ν ≠ ν0 → L (.lo ν) = 0 ∧ L (.hi ν) = 0 := fun ν hν => by
    have := c1 ν; simp only [hν, ite_false] at this; omega
  have s0 : L (.lo ν0) + L (.hi ν0) = 3 := by have := c1 ν0; simpa using this
  have hA : loA L = L (.lo ν0) * 4 ^ (ν0 : ℕ) := by
    unfold loA; rw [Finset.sum_eq_single ν0 (fun ν _ hν => by rw [(z ν hν).1, zero_mul]) (by simp)]
  have hH : hiE η L ≤ L (.hi ν0) := by
    unfold hiE
    rw [Finset.sum_eq_single ν0 (fun ν _ hν => by rw [(z ν hν).2, ite_self]) (by simp)]
    split_ifs <;> omega
  have hW : wsum L = 0 := by unfold wsum; simp [c4]
  have hA' : loA L' = 0 := by rw [hU]; simp [loA, triU]
  have hH' : hiE η L' = 0 := by rw [hU]; simp [hiE, triU]
  have hW' : wsum L' = 1 := by rw [hU]; simp [wsum, triU, Finsupp.single_apply]
  have ha : 1 ≤ L (.lo ν0) := by
    by_contra h0
    apply hS
    apply pattern_ext hL (isPattern_triS ν0)
    · intro ν; by_cases e : ν = ν0
      · subst e; simp [triS]; omega
      · simp [triS, (z ν e).1]
    · intro ν; by_cases e : ν = ν0
      · subst e; simp [triS]; omega
      · simp [triS, (z ν e).2, Ne.symm e]
    · intro ν; simp [triS, c2]
    · intro ν; simp [triS, c3]
    · intro ν; simp [triS, c4]
    · simp [triS, c5]
  have h4 : 1 ≤ 4 ^ (ν0 : ℕ) := Nat.one_le_pow _ _ (by norm_num)
  have g1 := Nat.mul_le_mul_left (Z0 m M jmax) (show 1 ≤ L (.lo ν0) * 4 ^ (ν0 : ℕ) from Nat.mul_le_mul ha h4)
  have g2 := Nat.mul_le_mul_left (PP b) (show hiE η L ≤ 2 by omega)
  zify at g1 g2 hZ ⊢
  rw [f, f', hc, hA, hW, hA', hH', hW']
  push_cast at *
  nlinarith


end HighSep

/-- **Lemma 6.2 (decoding)** -/
theorem code_decode {q ns : ℕ} {L L' : Var q ns →₀ ℕ} (hL : IsPattern L) (hL' : IsPattern L')
    (h : code L = code L') :
    collapse L = collapse L' ∨ ∃ ν, (collapse L = collapse (triS (q := q) ν) ∧ collapse L' = collapse (triU (q := q) ν)) ∨
      (collapse L = collapse (triU (q := q) ν) ∧ collapse L' = collapse (triS (q := q) ν)) := by
  rw [code_digits, code_digits] at h
  have hd := digits_inj_aux 16 _ _ _ (fun k _ => dig_lt hL.2 k) (fun k _ => dig_lt hL'.2 k) h
  have hT : L .T = L' .T := by
    have := hd (3 * ns + 1) (by omega); unfold dig at this; rwa [ite_eq_left rfl, ite_eq_left rfl] at this
  have hb1 := fun ν : Fin ns => le_nonT L ν
  have hb2 := fun ν : Fin ns => le_nonT L' ν
  have h3L : nonT L ≤ 3 := by have := hL.2; rw [ldeg_eq_nonT] at this; omega
  have h3L' : nonT L' ≤ 3 := by have := hL'.2; rw [ldeg_eq_nonT] at this; omega
  have hν : ∀ ν : Fin ns,
      (L (.lo ν) + L (.hi ν) = L' (.lo ν) + L' (.hi ν) ∧ L (.U ν) = L' (.U ν) ∧ L (.Vv ν) = L' (.Vv ν)
        ∧ L (.Ww ν) = L' (.Ww ν))
      ∨ (L (.lo ν) + L (.hi ν) = 3 ∧ L' (.U ν) = 1 ∧ L' (.Vv ν) = 1 ∧ L' (.Ww ν) = 1)
      ∨ (L' (.lo ν) + L' (.hi ν) = 3 ∧ L (.U ν) = 1 ∧ L (.Vv ν) = 1 ∧ L (.Ww ν) = 1) := by
    intro ν
    have := ν.isLt
    have d1 := hd (3 * ν + 1) (by omega)
    have d2 := hd (3 * ν + 2) (by omega)
    have d3 := hd (3 * ν + 3) (by omega)
    rw [dig_1, dig_1] at d1; rw [dig_2, dig_2] at d2; rw [dig_3, dig_3] at d3
    have e1 := hb1 ν; have e2 := hb2 ν
    have := quad_cases d1 d2 d3 (by omega) (by omega)
    omega
  by_cases hdes : ∃ ν : Fin ns, (L (.lo ν) + L (.hi ν) = 3 ∧ L' (.U ν) = 1 ∧ L' (.Vv ν) = 1 ∧ L' (.Ww ν) = 1)
      ∨ (L' (.lo ν) + L' (.hi ν) = 3 ∧ L (.U ν) = 1 ∧ L (.Vv ν) = 1 ∧ L (.Ww ν) = 1)
  · obtain ⟨ν0, h0⟩ := hdes
    right; refine ⟨ν0, ?_⟩
    -- the pair at `ν0` uses the whole degree of both patterns
    have key : ∀ {A B : Var q ns →₀ ℕ}, ldeg A ≤ 3 → ldeg B ≤ 3 →
        A (.lo ν0) + A (.hi ν0) = 3 → B (.U ν0) = 1 → B (.Vv ν0) = 1 → B (.Ww ν0) = 1 →
        collapse A = collapse (triS (q := q) ν0) ∧ collapse B = collapse (triU (q := q) ν0) := by
      intro A B hA hB a3 b1 b2 b3
      obtain ⟨rA, tA⟩ := rest_zero hA ν0 (by omega)
      obtain ⟨rB, tB⟩ := rest_zero hB ν0 (by omega)
      have hAn := le_nonT A ν0; have hBn := le_nonT B ν0
      have hA3 : nonT A ≤ 3 := by rw [ldeg_eq_nonT] at hA; omega
      have hB3 : nonT B ≤ 3 := by rw [ldeg_eq_nonT] at hB; omega
      rw [collapse_triS, collapse_triU]
      simp only [collapse, Prod.mk.injEq]
      refine ⟨⟨funext fun ν => ?_, funext fun ν => ?_, funext fun ν => ?_, funext fun ν => ?_, tA⟩,
        ⟨funext fun ν => ?_, funext fun ν => ?_, funext fun ν => ?_, funext fun ν => ?_, tB⟩⟩ <;>
      · by_cases e : ν = ν0
        · subst e; (try simp only [↓reduceIte]); omega
        · (try simp only [e, ↓reduceIte]); have := rA ν e; have := rB ν e; omega
    rcases h0 with h0 | h0
    · exact Or.inl (key hL.2 hL'.2 h0.1 h0.2.1 h0.2.2.1 h0.2.2.2)
    · have := key hL'.2 hL.2 h0.1 h0.2.1 h0.2.2.1 h0.2.2.2
      exact Or.inr ⟨this.2, this.1⟩
  · push Not at hdes
    left
    have hall : ∀ ν : Fin ns, L (.lo ν) + L (.hi ν) = L' (.lo ν) + L' (.hi ν) ∧ L (.U ν) = L' (.U ν)
        ∧ L (.Vv ν) = L' (.Vv ν) ∧ L (.Ww ν) = L' (.Ww ν) := by
      intro ν
      rcases hν ν with h1 | h1 | h1
      · exact h1
      · exact absurd h1.2.2.2 ((hdes ν).1 h1.1 h1.2.1 h1.2.2.1)
      · exact absurd h1.2.2.2 ((hdes ν).2 h1.1 h1.2.1 h1.2.2.1)
    simp only [collapse, Prod.mk.injEq]
    exact ⟨funext fun ν => (hall ν).1, funext fun ν => (hall ν).2.1, funext fun ν => (hall ν).2.2.1,
      funext fun ν => (hall ν).2.2.2, hT⟩

theorem code_le {q ns : ℕ} {L : Var q ns →₀ ℕ} (hL : IsPattern L) :
    code L ≤ ldeg L * 16 ^ (3 * ns + 1) ∧ (code L = ldeg L * 16 ^ (3 * ns + 1) → L = Finsupp.single (Var.T : Var q ns) (ldeg L)) := by
  have hs := code_strong (L := L)
  exact ⟨by omega, fun _ => eq_single_of_nonT hL (by omega)⟩

/-- the standing hypotheses on the high part (Definition 6.1) -/
structure HighOk (b m : ℕ) (M : Macro b) (jmax ns : ℕ) (H : High ns) : Prop where
  hb : 20 ≤ b
  hjmax : 3 ≤ jmax
  hAtop : H.Atop < b ^ jmax
  hAtop1 : 1 ≤ H.Atop
  hAtopd : dd b ^ 2 ∣ H.Atop
  hctype : ∀ ν, 1 ≤ H.ctype ν ∧ H.ctype ν ≤ b - 1

/-- **Lemma 6.3 (a)**: distinct patterns are `w + h` apart, except the designed pairs -/
theorem pattern_sep {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L L' : Var b ns →₀ ℕ} (hL : IsPattern L) (hL' : IsPattern L')
    (hne : L ≠ L') (hnd : ∀ ν, ¬ ((L = triS ν ∧ L' = triU ν) ∨ (L = triU ν ∧ L' = triS ν))) :
    mpos V x (hexp m M jmax ns η) L + wW m M jmax + hh b ≤ mpos V x (hexp m M jmax ns η) L' ∨
      mpos V x (hexp m M jmax ns η) L' + wW m M jmax + hh b ≤ mpos V x (hexp m M jmax ns η) L := by
  have hb : 3 ≤ b := by have := hH.hb; omega
  by_cases hc : code L = code L'
  · rcases code_decode hL hL' hc with hcol | ⟨ν, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
    · exact sep_same_collapse hb η V x hL hL' hcol hne
    · have e' : L' = triU ν := collapse_eq_triU hL' h2
      exact Or.inl (sep_designed hb η V x hL hL' h1 e' (fun e => hnd ν (Or.inl ⟨e, e'⟩)) hc)
    · have e : L = triU ν := collapse_eq_triU hL h1
      exact Or.inr (sep_designed hb η V x hL' hL h2 e (fun e' => hnd ν (Or.inr ⟨e, e'⟩)) hc.symm)
  · rcases lt_or_gt_of_ne hc with h | h
    · exact Or.inl (sep_code_lt hb η V x hL hL' h)
    · exact Or.inr (sep_code_lt hb η V x hL' hL h)

/-- the designed pair: `pos(triS) − pos(triU) = h + 3η` -/
theorem designed_gap {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) (ν : Fin ns) :
    mpos (q := b) V x (hexp m M jmax ns η) (triS ν)
      = mpos (q := b) V x (hexp m M jmax ns η) (triU ν) + hh b + 3 * (if η ν then PP b else 0) := by
  have hb : 3 ≤ b := by have := hH.hb; omega
  have hG := GG_gt (m := m) (jmax := jmax) (ns := ns) M hb
  have s2 : hh b ≤ GG m M jmax ns * (3 * Ec ν 3) := by
    have := (Ec_bounds ν).1
    have := (Ec_bounds ν).2.2.2.2.2
    calc hh b ≤ GG m M jmax ns := by omega
      _ ≤ _ := Nat.le_mul_of_pos_right _ (by omega)
  simp only [triS, triU, mpos_add, mpos_single, vpos, hexp]
  zify [s2]
  ring

/-- **Lemma 6.3 (b)** (F5-D2 form): the position of a pattern is within `G/2` of `G · code` -/
theorem pattern_near_code {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L : Var b ns →₀ ℕ} (hL : IsPattern L) :
    2 * mpos V x (hexp m M jmax ns η) L + GG m M jmax ns ≥ 2 * GG m M jmax ns * code L ∧
      2 * mpos V x (hexp m M jmax ns η) L ≤ 2 * GG m M jmax ns * code L + GG m M jmax ns := by
  have hb : 3 ≤ b := by have := hH.hb; omega
  have f := pos_formula (m := m) (M := M) (jmax := jmax) hb η V x hL
  have hG := GG_gt (m := m) (jmax := jmax) (ns := ns) M hb
  have hZ : Z0 m M jmax = wW m M jmax + 2 * hh b + 3 * PP b := rfl
  have h3 : nonT L ≤ 3 := by have := hL.2; rw [ldeg_eq_nonT] at this; omega
  have nb := neg_bound (Z := Z0 m M jmax) (h := hh b) (by omega) L
  have nb3 := Nat.mul_le_mul_left (Z0 m M jmax * 4 ^ ns) h3
  have hi := Nat.mul_le_mul_left (PP b) (le_trans (hiE_le η L) h3)
  have p1 := Nat.zero_le (PP b * hiE η L)
  have p2 := Nat.zero_le (Z0 m M jmax * loA L + hh b * wsum L)
  have q1 := Nat.le_mul_of_pos_right (Z0 m M jmax) (Nat.one_le_pow ns 4 (by norm_num))
  have q2 := Nat.zero_le (wW m M jmax)
  have q3 := Nat.zero_le (hh b)
  zify at nb nb3 hi p1 p2 hG hZ q1 q2 q3 ⊢
  rw [f]
  constructor <;> nlinarith

/-- Lemma 6.3: within one multiset `E`, more lower copies means a lower position (by at least `w + 2h`) -/
theorem pattern_lower {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L L' : Var b ns →₀ ℕ} (hL : IsPattern L) (hL' : IsPattern L')
    (hE : collapse L = collapse L') (hlo : ∀ ν, L (.lo ν) ≤ L' (.lo ν)) (hne : L ≠ L') :
    mpos V x (hexp m M jmax ns η) L' + wW m M jmax + 2 * hh b ≤ mpos V x (hexp m M jmax ns η) L := by
  have hb : 3 ≤ b := by have := hH.hb; omega
  have f := pos_formula (m := m) (M := M) (jmax := jmax) hb η V x hL
  have f' := pos_formula (m := m) (M := M) (jmax := jmax) hb η V x hL'
  have hZ : Z0 m M jmax = wW m M jmax + 2 * hh b + 3 * PP b := rfl
  have hc := code_eq_of_collapse hE
  have hcol' := hE
  simp only [collapse, Prod.mk.injEq, funext_iff] at hcol'
  obtain ⟨c1, c2, c3, c4, c5⟩ := hcol'
  have hw : wsum L = wsum L' := by unfold wsum; simp only [c4]
  have hlt : loA L < loA L' := by
    by_contra hge
    have heq : ∀ ν, L (.lo ν) = L' (.lo ν) := by
      by_contra hn
      push Not at hn
      obtain ⟨ν0, hν0⟩ := hn
      apply hge
      exact Finset.sum_lt_sum (fun ν _ => Nat.mul_le_mul_right _ (hlo ν))
        ⟨ν0, Finset.mem_univ _, Nat.mul_lt_mul_of_pos_right (lt_of_le_of_ne (hlo ν0) hν0)
          (Nat.one_le_pow _ _ (by norm_num))⟩
    exact hne (pattern_ext hL hL' heq (fun ν => by have := c1 ν; have := heq ν; omega) c2 c3 c4 c5)
  have hhi : hiE η L' ≤ hiE η L := by
    unfold hiE
    refine Finset.sum_le_sum (fun ν _ => ?_)
    have := c1 ν; have := hlo ν
    split_ifs <;> omega
  have g1 := Nat.mul_le_mul_left (Z0 m M jmax) (show loA L + 1 ≤ loA L' from hlt)
  have g2 := Nat.mul_le_mul_left (PP b) hhi
  zify at g1 g2 hZ ⊢
  rw [f, f', hc, hw]
  nlinarith

/-- **Lemma 6.3 (c)**: `0 ≤ pos ≤ |E| T`, the maximum only at `T^{|E|}` -/
theorem pattern_le_top {b m jmax ns : ℕ} {M : Macro b} {H : High ns} (hH : HighOk b m M jmax ns H)
    (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {L : Var b ns →₀ ℕ} (hL : IsPattern L) :
    mpos V x (hexp m M jmax ns η) L ≤ ldeg L * TT m M jmax ns ∧
      (L ≠ Finsupp.single .T (ldeg L) →
        mpos V x (hexp m M jmax ns η) L + wW m M jmax ≤ ldeg L * TT m M jmax ns) := by
  have hb : 3 ≤ b := by have := hH.hb; omega
  have f := pos_formula (m := m) (M := M) (jmax := jmax) hb η V x hL
  have hG := GG_gt (m := m) (jmax := jmax) (ns := ns) M hb
  have hT : TT m M jmax ns = GG m M jmax ns * 16 ^ (3 * ns + 1) := rfl
  have cs := Nat.mul_le_mul_left (GG m M jmax ns) (code_strong (L := L))
  have hi := Nat.mul_le_mul_left (PP b) (hiE_le η L)
  have g1 := Nat.mul_le_mul_right (nonT L) (show wW m M jmax + PP b ≤ GG m M jmax ns by omega)
  have p2 := Nat.zero_le (Z0 m M jmax * loA L + hh b * wsum L)
  constructor
  · zify at cs hi g1 p2 ⊢
    rw [f, hT]
    push_cast at *
    nlinarith
  · intro hne
    have h1 : 1 ≤ nonT L := by
      by_contra h0
      exact hne (eq_single_of_nonT hL (by omega))
    have g2 := Nat.mul_le_mul_left (wW m M jmax) h1
    zify at cs hi g1 g2 p2 ⊢
    rw [f, hT]
    push_cast at *
    nlinarith

end Conj5
