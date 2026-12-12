import Conj5.Expansion

/-!
# The count map against the ideal map (BLUEPRINT-F5 §4.12, module `Compare`; PROOF §7 "Columns" (i), (ii),
Lemma 7.3)
-/

namespace Conj5

open Finset

variable {b m : ℕ}

/-- the cube's residue `δ_i` in state `l` -/
noncomputable def delta (M : Macro b) (i l : ℕ) : ℕ := (((cst M (i - 1) l - cst M i l) % ((b : ℤ) - 1))).toNat

/-- the column `a` part of `F^{(j)}` (formula (7.1) restricted to one column) -/
noncomputable def Gam (ns : ℕ) (M : Macro b) (j a : ℕ) (t : ℕ → ℚ) (c : ℕ) : ℚ :=
  ∑ μ ∈ ((macroSet b ns m j).erase (topM b m j)).filter (fun μ => μ .Y = a),
    gapQ b m j t μ * (piSl b m M j μ c : ℚ) / PP b


/-! ### Auxiliary (leg COMPARE, runner CM): the formal order inside a column -/

section CmpAux

variable {ns : ℕ}

lemma cmp_mono_Y {q j : ℕ} (a : ℕ) (f : Fin j → Option (Fin q)) :
    macroMono (ns := ns) a f .Y = a := by
  unfold macroMono
  rw [Finsupp.add_apply, Finsupp.finsetSum_apply, Finsupp.single_eq_same, Finset.sum_eq_zero, add_zero]
  intro i _
  cases f i <;> simp

lemma cmp_mono_Z {q j : ℕ} (a : ℕ) (f : Fin j → Option (Fin q)) (l : Fin q) :
    macroMono (ns := ns) a f (.Z l) = (univ.filter (fun i => f i = some l)).card := by
  unfold macroMono
  rw [Finsupp.add_apply, Finsupp.finsetSum_apply, Finsupp.single_apply, if_neg (by simp), zero_add,
    card_filter]
  refine sum_congr rfl fun i _ => ?_
  cases f i with
  | none => simp
  | some k => by_cases h : k = l <;> simp [h, Finsupp.single_apply]

lemma cmp_mono_label {q j : ℕ} (a : ℕ) (f : Fin j → Option (Fin q)) {v : Var q ns}
    (hv : isMacroVar v = false) : macroMono (ns := ns) a f v = 0 := by
  unfold macroMono
  rw [Finsupp.add_apply, Finsupp.finsetSum_apply, Finsupp.single_apply, if_neg, zero_add]
  · refine Finset.sum_eq_zero fun i _ => ?_
    cases f i with
    | none => simp
    | some k =>
      rw [Finsupp.single_apply, if_neg]
      rintro rfl; simp [isMacroVar] at hv
  · rintro rfl; simp [isMacroVar] at hv

lemma cmp_mono_shift {q j : ℕ} (a c : ℕ) (f : Fin j → Option (Fin q)) :
    macroMono (ns := ns) a f + Finsupp.single .Y c = macroMono (a + c) f := by
  unfold macroMono
  rw [Finsupp.single_add]; abel

lemma cmp_mono_none {q j : ℕ} (a : ℕ) :
    macroMono (ns := ns) (q := q) (j := j) a (fun _ => none) = Finsupp.single .Y a := by
  unfold macroMono; simp

lemma cmp_mem {q m j : ℕ} {μ : Var q ns →₀ ℕ} :
    μ ∈ macroSet q ns m j ↔ (∃ a < j * (m + 1), ∃ f : Fin j → Option (Fin q), macroMono a f = μ) ∨
      μ = Finsupp.single .Y (j * (m + 1)) := by
  unfold macroSet
  simp only [mem_union, mem_image, mem_product, mem_range, mem_univ, and_true, mem_singleton, Prod.exists]
  constructor
  · rintro (⟨a, f, ha, h⟩ | h)
    · exact Or.inl ⟨a, ha, f, h⟩
    · exact Or.inr h
  · rintro (⟨a, ha, f, h⟩ | h)
    · exact Or.inl ⟨a, f, ha, h⟩
    · exact Or.inr h

lemma cmp_mono_mem {q m j a : ℕ} (ha : a < j * (m + 1)) (f : Fin j → Option (Fin q)) :
    macroMono (ns := ns) a f ∈ macroSet q ns m j := cmp_mem.2 (Or.inl ⟨a, ha, f, rfl⟩)

lemma cmp_single_mem {q m j a : ℕ} (ha : a ≤ j * (m + 1)) :
    Finsupp.single (Var.Y : Var q ns) a ∈ macroSet q ns m j := by
  rcases Nat.lt_or_ge a (j * (m + 1)) with h | h
  · rw [← cmp_mono_none (j := j)]; exact cmp_mono_mem h _
  · exact cmp_mem.2 (Or.inr (by rw [le_antisymm ha h]))

lemma cmp_label {q m j : ℕ} {μ : Var q ns →₀ ℕ} (h : μ ∈ macroSet q ns m j) {v : Var q ns}
    (hv : isMacroVar v = false) : μ v = 0 := by
  rcases cmp_mem.1 h with ⟨a, -, f, rfl⟩ | rfl
  · exact cmp_mono_label a f hv
  · rw [Finsupp.single_apply, if_neg]; rintro rfl; simp [isMacroVar] at hv

lemma cmp_Y_le {q m j : ℕ} {μ : Var q ns →₀ ℕ} (h : μ ∈ macroSet q ns m j) : μ .Y ≤ j * (m + 1) := by
  rcases cmp_mem.1 h with ⟨a, ha, f, rfl⟩ | rfl
  · rw [cmp_mono_Y]; omega
  · simp

lemma cmp_top_iff {q m j : ℕ} {μ : Var q ns →₀ ℕ} (h : μ ∈ macroSet q ns m j) :
    μ = Finsupp.single .Y (j * (m + 1)) ↔ μ .Y = j * (m + 1) := by
  constructor
  · rintro rfl; simp
  · intro hY
    rcases cmp_mem.1 h with ⟨a, ha, f, rfl⟩ | h'
    · rw [cmp_mono_Y] at hY; omega
    · exact h'

/-- an element of a column `a < j(m+1)` is `Y^a` times a pure offset monomial -/
lemma cmp_col_form {q m j : ℕ} {μ : Var q ns →₀ ℕ} (h : μ ∈ macroSet q ns m j) (hY : μ .Y < j * (m + 1)) :
    ∃ f : Fin j → Option (Fin q), μ = macroMono 0 f + Finsupp.single .Y (μ .Y) := by
  rcases cmp_mem.1 h with ⟨a, -, f, rfl⟩ | rfl
  · refine ⟨f, ?_⟩; rw [cmp_mono_shift, cmp_mono_Y, zero_add]
  · simp at hY

lemma cmp_zdeg {q m j : ℕ} {μ : Var q ns →₀ ℕ} (h : μ ∈ macroSet q ns m j) : zdeg μ ≤ j := by
  rcases cmp_mem.1 h with ⟨a, -, f, rfl⟩ | rfl
  · unfold zdeg
    simp only [cmp_mono_Z, card_filter]
    rw [sum_comm]
    calc ∑ i : Fin j, ∑ l : Fin q, (if f i = some l then 1 else 0) ≤ ∑ _i : Fin j, 1 := by
          refine sum_le_sum fun i _ => ?_
          cases f i with
          | none => simp
          | some k => simp
      _ = j := by simp
  · unfold zdeg; simp

lemma cmp_add_Y {q : ℕ} (s : Var q ns →₀ ℕ) (a : ℕ) : (s + Finsupp.single Var.Y a : Var q ns →₀ ℕ) .Y = s .Y + a := by simp

lemma cmp_add_Z {q : ℕ} (s : Var q ns →₀ ℕ) (a : ℕ) (l : Fin q) :
    (s + Finsupp.single Var.Y a : Var q ns →₀ ℕ) (.Z l) = s (.Z l) := by simp

lemma cmp_tsum_add {b : ℕ} (s : Var b ns →₀ ℕ) (a : ℕ) : tsum b (s + Finsupp.single Var.Y a) = tsum b s := by
  unfold tsum; simp only [cmp_add_Z]

lemma cmp_tsumAt_add {b : ℕ} (t : ℕ → ℚ) (s : Var b ns →₀ ℕ) (a : ℕ) :
    tsumAt b t (s + Finsupp.single Var.Y a) = tsumAt b t s := by
  unfold tsumAt; simp only [cmp_add_Z]

lemma cmp_tsum_single {b : ℕ} (a : ℕ) : tsum b (Finsupp.single (Var.Y : Var b ns) a) = 0 := by
  unfold tsum; simp [Finsupp.single_apply]

lemma cmp_tsumAt_single {b : ℕ} (t : ℕ → ℚ) (a : ℕ) :
    tsumAt b t (Finsupp.single (Var.Y : Var b ns) a) = 0 := by
  unfold tsumAt; simp [Finsupp.single_apply]

lemma cmp_tsum_nonneg {b : ℕ} (s : Var b ns →₀ ℕ) : 0 ≤ tsum b s := by
  unfold tsum
  refine sum_nonneg fun j _ => mul_nonneg (Nat.cast_nonneg _) ?_
  have := des_t0_ge (b := b) j; linarith

lemma cmp_tsum_le {b : ℕ} (s : Var b ns →₀ ℕ) : tsum b s ≤ zdeg s * zz b := by
  unfold tsum zdeg
  push_cast
  rw [sum_mul]
  refine sum_le_sum fun j _ => mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _)
  exact des_t0_le_zz (by omega)

lemma cmp_tsum_ge {b : ℕ} (s : Var b ns →₀ ℕ) : (zdeg s : ℚ) * (3 / 20) ≤ tsum b s := by
  unfold tsum zdeg
  push_cast
  rw [sum_mul]
  exact sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (des_t0_ge _) (Nat.cast_nonneg _)

lemma cmp_tsum_lt_one {b m j : ℕ} (hb : 20 ≤ b) (hj : j ≤ 3) {s : Var b ns →₀ ℕ}
    (hs : s ∈ macroSet b ns m j) : tsum b s ≤ 1 - eps0 b := by
  have h1 := cmp_tsum_le s
  have h2 : (zdeg s : ℚ) ≤ 3 := by exact_mod_cast (cmp_zdeg hs).trans hj
  obtain ⟨-, h3, -, -, -⟩ := t0_shape hb
  have hz : 0 ≤ zz b := by have := des_t0_ge (b := b) (b - 1); unfold zz; linarith
  nlinarith

/-- the formal key of a macro monomial -/
noncomputable def cmpKey {b : ℕ} (μ : Var b ns →₀ ℕ) : ℕ ×ₗ ℚ := toLex (μ .Y, tsum b μ)

lemma cmp_flt_iff {b : ℕ} (μ μ' : Var b ns →₀ ℕ) : flt μ μ' ↔ cmpKey μ < cmpKey μ' := by
  unfold flt cmpKey; rw [Prod.Lex.toLex_lt_toLex]

lemma cmp_key_le {b : ℕ} (μ μ' : Var b ns →₀ ℕ) :
    cmpKey μ ≤ cmpKey μ' ↔ μ .Y < μ' .Y ∨ (μ .Y = μ' .Y ∧ tsum b μ ≤ tsum b μ') := by
  unfold cmpKey; rw [Prod.Lex.toLex_le_toLex]

lemma cmp_counts_eq {b m j : ℕ} (hb : 20 ≤ b) (hj : j ≤ 3) {μ μ' : Var b ns →₀ ℕ}
    (h : μ ∈ macroSet b ns m j) (h' : μ' ∈ macroSet b ns m j) (ht : tsum b μ = tsum b μ') :
    ∀ l : Fin b, μ (.Z l) = μ' (.Z l) := by
  have hz : (fun l : Fin b => μ (.Z l)) = (fun l => μ' (.Z l)) := by
    by_contra hne
    have := des_sep_counts hb (fun l : Fin b => μ (.Z l)) (fun l => μ' (.Z l))
      ((cmp_zdeg h).trans hj) ((cmp_zdeg h').trans hj) hne
    change eps0 b ≤ |tsum b μ - tsum b μ'| at this
    rw [ht, sub_self, abs_zero] at this
    linarith [des_eps0_pos b]
  exact fun l => congrFun hz l

lemma cmp_key_inj {b m j : ℕ} (hb : 20 ≤ b) (hj : j ≤ 3) {μ μ' : Var b ns →₀ ℕ}
    (h : μ ∈ macroSet b ns m j) (h' : μ' ∈ macroSet b ns m j) (hY : μ .Y = μ' .Y)
    (ht : tsum b μ = tsum b μ') : μ = μ' := by
  have hz := cmp_counts_eq hb hj h h' ht
  ext v
  rcases v with _ | l | ν | ν | ν | ν | ν | _
  · exact hY
  · exact hz l
  all_goals rw [cmp_label h rfl, cmp_label h' rfl]

lemma cmp_key_inj' {b m j : ℕ} (hb : 20 ≤ b) (hj : j ≤ 3) {μ μ' : Var b ns →₀ ℕ}
    (h : μ ∈ macroSet b ns m j) (h' : μ' ∈ macroSet b ns m j) (hk : cmpKey μ = cmpKey μ') : μ = μ' := by
  unfold cmpKey at hk
  have := toLex.injective hk
  rw [Prod.mk.injEq] at this
  exact cmp_key_inj hb hj h h' this.1 this.2

lemma cmp_ne_of {b m j : ℕ} {μ : Var b ns →₀ ℕ} (hY : μ .Y < j * (m + 1)) :
    ((macroSet b ns m j).filter (fun μ' => flt μ μ')).Nonempty :=
  ⟨_, mem_filter.2 ⟨cmp_single_mem le_rfl, Or.inl (by simpa using hY)⟩⟩

lemma cmp_succ_spec {b m j : ℕ} {μ : Var b ns →₀ ℕ} (hY : μ .Y < j * (m + 1)) :
    succM b m j μ ∈ macroSet b ns m j ∧ flt μ (succM b m j μ) ∧
      ∀ μ' ∈ macroSet b ns m j, flt μ μ' → cmpKey (succM b m j μ) ≤ cmpKey μ' := by
  have hne := cmp_ne_of (ns := ns) hY
  unfold succM; rw [dif_pos hne]
  obtain ⟨h1, h2⟩ := Classical.choose_spec (((macroSet b ns m j).filter (fun μ' => flt μ μ')).exists_min_image
      (fun μ' => (toLex (μ' .Y, tsum b μ'))) hne)
  rw [mem_filter] at h1
  exact ⟨h1.1, h1.2, fun μ' hμ' hf => h2 μ' (mem_filter.2 ⟨hμ', hf⟩)⟩

lemma cmp_succ_eq {b m j : ℕ} (hb : 20 ≤ b) (hj : j ≤ 3) {μ ν : Var b ns →₀ ℕ} (hY : μ .Y < j * (m + 1))
    (hν : ν ∈ macroSet b ns m j) (hf : flt μ ν)
    (hmin : ∀ μ' ∈ macroSet b ns m j, flt μ μ' → cmpKey ν ≤ cmpKey μ') : succM b m j μ = ν := by
  obtain ⟨h1, h2, h3⟩ := cmp_succ_spec (ns := ns) hY
  exact cmp_key_inj' hb hj h1 hν (le_antisymm (h3 ν hν hf) (hmin _ h1 h2))

lemma cmp_tsumAt_close {b : ℕ} {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j)) (s : Var b ns →₀ ℕ)
    (hs : zdeg s ≤ 3) : |tsumAt b t s - tsum b s| ≤ 3 * rho b := by
  have he : tsumAt b t s - tsum b s = ∑ j : Fin b, (s (.Z j) : ℚ) * (t j - t0 b j) := by
    unfold tsumAt tsum; rw [← sum_sub_distrib]; exact sum_congr rfl fun j _ => by ring
  rw [he]
  have hρ : 0 ≤ rho b := by rw [des_rho]; have := des_eps0_pos b; positivity
  calc |∑ j : Fin b, (s (.Z j) : ℚ) * (t j - t0 b j)|
      ≤ ∑ j : Fin b, |(s (.Z j) : ℚ) * (t j - t0 b j)| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ j : Fin b, (s (.Z j) : ℚ) * rho b := sum_le_sum fun j _ => by
        rw [abs_mul, Nat.abs_cast]; exact mul_le_mul_of_nonneg_left (ht j) (Nat.cast_nonneg _)
    _ = (zdeg s : ℚ) * rho b := by unfold zdeg; push_cast; rw [sum_mul]
    _ ≤ 3 * rho b := mul_le_mul_of_nonneg_right (by exact_mod_cast hs) hρ

/-- the formal gaps are non-negative on the box -/
lemma cmp_gapQ_nonneg {b m j : ℕ} (hb : 20 ≤ b) (hj : j ≤ 3) {t : ℕ → ℚ}
    (ht : InBox b (rho b) (fun j => t j)) {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m j)
    (hY : μ .Y < j * (m + 1)) : 0 ≤ gapQ b m j t μ := by
  obtain ⟨h1, h2, -⟩ := cmp_succ_spec (ns := ns) hY
  have hρ : rho b = eps0 b / 12 := des_rho b
  have he := des_eps0_pos b
  have c1 := cmp_tsumAt_close ht μ ((cmp_zdeg hμ).trans hj)
  have c2 := cmp_tsumAt_close ht _ ((cmp_zdeg h1).trans hj)
  rw [abs_le] at c1 c2
  unfold gapQ
  rcases h2 with hlt | ⟨heq, htlt⟩
  · have : (μ .Y : ℚ) + 1 ≤ (succM b m j μ) .Y := by exact_mod_cast hlt
    have := cmp_tsum_lt_one hb hj hμ
    have := cmp_tsum_nonneg (succM b m j μ)
    linarith
  · have hne : (fun l : Fin b => μ (.Z l)) ≠ (fun l => (succM b m j μ) (.Z l)) := by
      intro h
      have : tsum b μ = tsum b (succM b m j μ) := by
        unfold tsum; exact sum_congr rfl fun l _ => by rw [congrFun h l]
      linarith
    have := des_sep_counts hb _ _ ((cmp_zdeg hμ).trans hj) ((cmp_zdeg h1).trans hj) hne
    change eps0 b ≤ |tsum b μ - tsum b (succM b m j μ)| at this
    rw [abs_sub_comm, abs_of_pos (by linarith)] at this
    rw [heq]
    linarith

end CmpAux


/-! ### Telescoping the formal gaps of a column -/

section CmpTele

variable {ns : ℕ}

/-- the column `a` of the macro monomials of `n^j` (top removed) -/
noncomputable def cmpCol (b m j a : ℕ) : Finset (Var b ns →₀ ℕ) :=
  ((macroSet b ns m j).erase (topM b m j)).filter (fun μ => μ .Y = a)

lemma cmp_mem_col {b m j a : ℕ} {μ : Var b ns →₀ ℕ} (ha : a < j * (m + 1)) :
    μ ∈ cmpCol (ns := ns) b m j a ↔ μ ∈ macroSet b ns m j ∧ μ .Y = a := by
  unfold cmpCol topM
  rw [mem_filter, mem_erase]
  constructor
  · rintro ⟨⟨-, h⟩, hY⟩; exact ⟨h, hY⟩
  · rintro ⟨h, hY⟩
    refine ⟨⟨?_, h⟩, hY⟩
    rintro rfl; simp at hY; omega

/-- **telescoping up to a threshold** `θ`: the formal gaps of the column `a` below `θ` add up to the
position of the first monomial `ν` at or above `(a, θ)` -/
lemma cmp_tele {b m j : ℕ} (hb : 20 ≤ b) (hj : j ≤ 3) {a : ℕ} (ha : a < j * (m + 1)) {θ : ℚ} (hθ : 0 < θ)
    {ν : Var b ns →₀ ℕ} (hν : ν ∈ macroSet b ns m j) (hν1 : toLex (a, θ) ≤ cmpKey ν)
    (hν2 : ∀ μ' ∈ macroSet b ns m j, toLex (a, θ) ≤ cmpKey μ' → cmpKey ν ≤ cmpKey μ') (t : ℕ → ℚ) :
    ∑ μ ∈ (cmpCol (ns := ns) b m j a).filter (fun μ => tsum b μ < θ), gapQ b m j t μ
      = (ν .Y : ℚ) + tsumAt b t ν - a := by
  set D := (cmpCol (ns := ns) b m j a).filter (fun μ => tsum b μ < θ) with hD
  have memD : ∀ μ, μ ∈ D ↔ μ ∈ macroSet b ns m j ∧ μ .Y = a ∧ tsum b μ < θ := by
    intro μ; rw [hD, mem_filter, cmp_mem_col ha, and_assoc]
  have keyD : ∀ μ ∈ D, cmpKey μ < toLex (a, θ) := by
    intro μ hμ; obtain ⟨-, h1, h2⟩ := (memD μ).1 hμ
    unfold cmpKey; rw [Prod.Lex.toLex_lt_toLex]; exact Or.inr ⟨h1, h2⟩
  set g : (Var b ns →₀ ℕ) → ℚ := fun μ => (μ .Y : ℚ) + tsumAt b t μ with hg
  have hgap : ∀ μ, gapQ b m j t μ = g (succM b m j μ) - g μ := by intro μ; simp only [hg, gapQ]; ring
  set Ya : Var b ns →₀ ℕ := Finsupp.single .Y a with hYa
  have hYaD : Ya ∈ D := (memD Ya).2 ⟨cmp_single_mem ha.le, by simp [hYa], by rw [hYa, cmp_tsum_single]; exact hθ⟩
  have hνD : ν ∉ D := fun h => absurd hν1 (not_le.2 (keyD ν h))
  -- the successor maps `D` into `(D \ {Y^a}) ∪ {ν}`
  have hmaps : ∀ μ ∈ D, succM b m j μ ∈ insert ν (D.erase Ya) := by
    intro μ hμ
    obtain ⟨hμm, hμY, hμt⟩ := (memD μ).1 hμ
    obtain ⟨s1, s2, s3⟩ := cmp_succ_spec (ns := ns) (μ := μ) (m := m) (j := j) (by omega)
    by_cases hk : cmpKey (succM b m j μ) < toLex (a, θ)
    · refine mem_insert_of_mem (mem_erase.2 ⟨?_, (memD _).2 ⟨s1, ?_, ?_⟩⟩)
      · intro he
        rcases s2 with h | ⟨-, h⟩
        · rw [he, hYa] at h; simp at h; omega
        · rw [he, hYa, cmp_tsum_single] at h; linarith [cmp_tsum_nonneg μ]
      · unfold cmpKey at hk; rw [Prod.Lex.toLex_lt_toLex] at hk
        rcases s2 with h | ⟨h, -⟩ <;> rcases hk with h' | ⟨h', -⟩ <;> simp only at h h' <;> omega
      · have hsY : (succM b m j μ) .Y = a := by
          unfold cmpKey at hk; rw [Prod.Lex.toLex_lt_toLex] at hk
          rcases s2 with h | ⟨h, -⟩ <;> rcases hk with h' | ⟨h', -⟩ <;> simp only at h h' <;> omega
        unfold cmpKey at hk; rw [Prod.Lex.toLex_lt_toLex] at hk
        rcases hk with h' | ⟨-, h''⟩
        · simp only at h'; omega
        · exact h''
    · rw [not_lt] at hk
      have hf : flt μ ν := (cmp_flt_iff _ _).2 (lt_of_lt_of_le (keyD μ hμ) hν1)
      have := cmp_key_inj' hb hj s1 hν (le_antisymm (s3 ν hν hf) (hν2 _ s1 hk))
      rw [this]; exact mem_insert_self _ _
  have hinj : Set.InjOn (succM b m j) (D : Set (Var b ns →₀ ℕ)) := by
    intro μ₁ h₁ μ₂ h₂ he
    rw [mem_coe] at h₁ h₂
    have hY1 : μ₁ .Y < j * (m + 1) := by have := ((memD _).1 h₁).2.1; omega
    have hY2 : μ₂ .Y < j * (m + 1) := by have := ((memD _).1 h₂).2.1; omega
    obtain ⟨a1, a2, a3⟩ := cmp_succ_spec (ns := ns) hY1
    obtain ⟨b1, b2, b3⟩ := cmp_succ_spec (ns := ns) hY2
    rcases lt_trichotomy (cmpKey μ₁) (cmpKey μ₂) with h | h | h
    · have := a3 μ₂ ((memD _).1 h₂).1 ((cmp_flt_iff _ _).2 h)
      have := (cmp_flt_iff _ _).1 b2
      rw [he] at *; exact absurd this (not_lt.2 ‹_›)
    · exact cmp_key_inj' hb hj ((memD _).1 h₁).1 ((memD _).1 h₂).1 h
    · have := b3 μ₁ ((memD _).1 h₁).1 ((cmp_flt_iff _ _).2 h)
      have := (cmp_flt_iff _ _).1 a2
      rw [he] at *; exact absurd this (not_lt.2 ‹_›)
  have hcard : (insert ν (D.erase Ya)).card ≤ (D.image (succM b m j)).card := by
    rw [card_image_of_injOn hinj, card_insert_of_notMem (fun h => hνD (mem_of_mem_erase h)),
      card_erase_of_mem hYaD]
    have := card_pos.2 ⟨_, hYaD⟩; omega
  have himage : D.image (succM b m j) = insert ν (D.erase Ya) :=
    eq_of_subset_of_card_le (image_subset_iff.2 hmaps) hcard
  have hsum : ∑ μ ∈ D, g (succM b m j μ) = g ν + ∑ μ ∈ D.erase Ya, g μ := by
    rw [← sum_image (g := succM b m j) (f := g) (fun x hx y hy h => hinj hx hy h), himage,
      sum_insert (fun h => hνD (mem_of_mem_erase h))]
  rw [sum_congr rfl (fun μ _ => hgap μ), sum_sub_distrib, hsum, ← add_sum_erase D g hYaD]
  simp only [hg, hYa, Finsupp.single_eq_same, cmp_tsumAt_single]
  ring

/-- the threshold version when the first monomial above has key exactly `(a, θ)` -/
lemma cmp_tele_at {b m j : ℕ} (hb : 20 ≤ b) (hj : j ≤ 3) {a : ℕ} (ha : a < j * (m + 1)) {θ : ℚ}
    (hθ : 0 < θ) {ν : Var b ns →₀ ℕ} (hν : ν ∈ macroSet b ns m j) (hνY : ν .Y = a) (hνt : tsum b ν = θ)
    (t : ℕ → ℚ) :
    ∑ μ ∈ (cmpCol (ns := ns) b m j a).filter (fun μ => tsum b μ < θ), gapQ b m j t μ = tsumAt b t ν := by
  have hk : cmpKey ν = toLex (a, θ) := by unfold cmpKey; rw [hνY, hνt]
  rw [cmp_tele hb hj ha hθ hν hk.ge (fun μ' _ h => hk ▸ h) t, hνY]; ring

/-- **the formal gaps of a column add up to `1`** -/
lemma cmp_col_sum {b m j : ℕ} (hb : 20 ≤ b) (hj : j ≤ 3) {a : ℕ} (ha : a < j * (m + 1)) (t : ℕ → ℚ) :
    ∑ μ ∈ cmpCol (ns := ns) b m j a, gapQ b m j t μ = 1 := by
  have hf : (cmpCol (ns := ns) b m j a).filter (fun μ => tsum b μ < 1) = cmpCol b m j a := by
    refine filter_true_of_mem fun μ hμ => ?_
    have := cmp_tsum_lt_one hb hj ((cmp_mem_col ha).1 hμ).1
    linarith [des_eps0_pos b]
  have hν : Finsupp.single (Var.Y : Var b ns) (a + 1) ∈ macroSet b ns m j := cmp_single_mem (by omega)
  rw [← hf, cmp_tele hb hj ha one_pos hν]
  · rw [Finsupp.single_eq_same, cmp_tsumAt_single]; push_cast; ring
  · unfold cmpKey; rw [Prod.Lex.toLex_le_toLex]; left; simp
  · intro μ' hμ' hk
    unfold cmpKey at hk ⊢; rw [Prod.Lex.toLex_le_toLex] at hk ⊢
    simp only [Finsupp.single_eq_same, cmp_tsum_single]
    rcases hk with h | ⟨h, h'⟩
    · rcases Nat.lt_or_ge (a + 1) (μ' .Y) with h2 | h2
      · exact Or.inl h2
      · exact Or.inr ⟨by simp only at h ⊢; omega, cmp_tsum_nonneg _⟩
    · have := cmp_tsum_lt_one hb hj hμ'; simp only at h'; linarith [des_eps0_pos b]

/-- **translation invariance** of the formal gaps along the columns -/
lemma cmp_gapQ_shift {b m j : ℕ} (hb : 20 ≤ b) (hj : j ≤ 3) (hj1 : 1 ≤ j) {μ₀ : Var b ns →₀ ℕ}
    (h0 : μ₀ ∈ macroSet b ns m j) (hY0 : μ₀ .Y = 0) {a : ℕ} (ha : a < j * (m + 1)) (t : ℕ → ℚ) :
    gapQ b m j t (μ₀ + Finsupp.single .Y a) = gapQ b m j t μ₀ := by
  have hpos : 0 < j * (m + 1) := Nat.mul_pos (by omega) (by omega)
  have hY0' : μ₀ .Y < j * (m + 1) := by omega
  obtain ⟨s1, s2, s3⟩ := cmp_succ_spec (ns := ns) hY0'
  set ν := succM b m j μ₀ with hνdef
  have hY1 : Finsupp.single (Var.Y : Var b ns) 1 ∈ macroSet b ns m j := cmp_single_mem (by omega)
  have hle1 := s3 _ hY1 (Or.inl (by simp [hY0]))
  rw [cmp_key_le] at hle1
  simp only [Finsupp.single_eq_same, cmp_tsum_single] at hle1
  have hshY : (μ₀ + Finsupp.single Var.Y a : Var b ns →₀ ℕ) .Y < j * (m + 1) := by simp [hY0, ha]
  -- every monomial of column `a` above `μ₀ Y^a` comes from column `0`
  have hback : ∀ μ' ∈ macroSet b ns m j, μ' .Y = a →
      ∃ μ'' ∈ macroSet b ns m j, μ'' .Y = 0 ∧ tsum b μ'' = tsum b μ' := by
    intro μ' hμ' hY'
    obtain ⟨f, hf⟩ := cmp_col_form hμ' (by omega)
    refine ⟨macroMono 0 f, cmp_mono_mem hpos f, cmp_mono_Y 0 f, ?_⟩
    rw [hf, cmp_tsum_add]
  unfold gapQ
  rcases hle1 with hlt | ⟨heq, htle⟩
  · -- the successor stays in column `0`
    have hνY : ν .Y = 0 := by omega
    obtain ⟨f, hf⟩ := cmp_col_form s1 (by omega)
    have hν' : ν + Finsupp.single Var.Y a ∈ macroSet b ns m j := by
      rw [hf, hνY, add_assoc, ← Finsupp.single_add, zero_add, cmp_mono_shift, zero_add]
      exact cmp_mono_mem ha f
    have hflt0 : tsum b μ₀ < tsum b ν := by
      rcases s2 with h | ⟨-, h⟩
      · omega
      · exact h
    have hsucc : succM b m j (μ₀ + Finsupp.single Var.Y a) = ν + Finsupp.single Var.Y a := by
      refine cmp_succ_eq hb hj hshY hν' (Or.inr ⟨by simp [hY0, hνY], by rw [cmp_tsum_add, cmp_tsum_add]; exact hflt0⟩) ?_
      intro μ' hμ' hf'
      rw [cmp_key_le]
      simp only [cmp_add_Y, hνY, cmp_tsum_add, zero_add]
      rcases hf' with h | ⟨h, h'⟩
      · simp [hY0] at h; exact Or.inl h
      · simp [hY0] at h
        refine Or.inr ⟨h, ?_⟩
        obtain ⟨μ'', h1, h2, h3⟩ := hback μ' hμ' h.symm
        have := s3 μ'' h1 (Or.inr ⟨by rw [hY0, h2], by rw [h3, ← cmp_tsum_add μ₀ a]; exact h'⟩)
        rw [cmp_key_le, hνY, h2] at this
        rcases this with h4 | ⟨-, h4⟩
        · omega
        · rw [← h3]; exact h4
    rw [hsucc, cmp_add_Y, cmp_add_Y, cmp_tsumAt_add, cmp_tsumAt_add, hνY, hY0, ← hνdef]
    push_cast; ring
  · -- the successor is `Y`
    have hνt : tsum b ν = 0 := le_antisymm htle (cmp_tsum_nonneg _)
    have hνeq : ν = Finsupp.single Var.Y 1 := cmp_key_inj hb hj s1 hY1 (by simp [heq]) (by rw [hνt, cmp_tsum_single])
    have hsucc : succM b m j (μ₀ + Finsupp.single Var.Y a) = Finsupp.single Var.Y (a + 1) := by
      refine cmp_succ_eq hb hj hshY (cmp_single_mem (by omega)) (Or.inl (by simp [hY0])) ?_
      intro μ' hμ' hf'
      rw [cmp_key_le]
      simp only [Finsupp.single_eq_same, cmp_tsum_single]
      rcases hf' with h | ⟨h, h'⟩
      · simp [hY0] at h
        rcases Nat.lt_or_ge (a + 1) (μ' .Y) with h2 | h2
        · exact Or.inl h2
        · exact Or.inr ⟨by omega, cmp_tsum_nonneg _⟩
      · simp [hY0] at h
        obtain ⟨μ'', h1, h2, h3⟩ := hback μ' hμ' h.symm
        have := s3 μ'' h1 (Or.inr ⟨by rw [hY0, h2], by rw [h3, ← cmp_tsum_add μ₀ a]; exact h'⟩)
        rw [cmp_key_le, h2, heq] at this
        omega
    rw [hsucc, ← hνdef, hνeq, cmp_add_Y, cmp_tsumAt_add, cmp_tsumAt_single, cmp_tsumAt_single, hY0]
    simp

end CmpTele


lemma cmp_PP_pos {b : ℕ} (hb : 3 ≤ b) : (0 : ℚ) < PP b := by
  have := dd_pos hb; unfold PP; have : (0 : ℚ) < dd b := by exact_mod_cast this
  positivity

lemma cmp_upF_lt {ns b m : ℕ} (hb : 3 ≤ b) (M : Macro b) (j : ℕ) (μ : Var b ns →₀ ℕ) :
    upF b m M j μ < dd b ^ j := by
  have hd := dd_pos hb
  have hD : (0 : ℤ) < (dd b : ℤ) ^ j := by positivity
  unfold upF
  have h1 := Int.emod_nonneg (∑ μ' ∈ (macroSet b ns m j).filter (fun μ' => flt μ μ'),
      ⌊(dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ'⌋) hD.ne'
  have h2 := Int.emod_lt_of_pos (∑ μ' ∈ (macroSet b ns m j).filter (fun μ' => flt μ μ'),
      ⌊(dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ'⌋) hD
  rw [← Nat.cast_lt (α := ℤ), Int.toNat_of_nonneg h1]; push_cast; exact h2

lemma cmp_sum_piSl {ns b m : ℕ} (hb : 3 ≤ b) (M : Macro b) (j : ℕ) (μ : Var b ns →₀ ℕ) :
    ∑ c ∈ range b, (piSl b m M j μ c : ℚ) = PP b := by
  unfold piSl
  have := sum_perVec (b := b) (P := PP b) (by omega) (Nat.one_le_pow _ _ (dd_pos hb)) (cmp_upF_lt (m := m) hb M j μ)
    (sgnTop b m M j μ)
  exact_mod_cast this


theorem Fcnt_cols (ns : ℕ) (M : Macro b) (t : ℕ → ℚ) (c : ℕ) :
    Fcnt ns b m M t c = ∑ j ∈ ({2, 3} : Finset ℕ), ∑ a ∈ range (j * (m + 1)), Gam (m := m) ns M j a t c := by
  unfold Fcnt Gam
  refine sum_congr rfl fun j _ => (sum_fiberwise_of_maps_to (fun μ hμ => ?_) _).symm
  rw [mem_erase] at hμ
  rw [mem_range]
  have h1 := cmp_Y_le hμ.2
  have h2 : μ .Y ≠ j * (m + 1) := fun h => hμ.1 ((cmp_top_iff hμ.2).2 h)
  omega

/-- every column is a probability vector on the box -/
theorem Gam_prob {ns : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m) {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j))
    {j a : ℕ} (hj : j = 2 ∨ j = 3) (ha : a < j * (m + 1)) :
    (∀ c, 0 ≤ Gam (m := m) ns M j a t c) ∧ ∑ c ∈ range b, Gam (m := m) ns M j a t c = 1 := by
  have hj3 : j ≤ 3 := by omega
  have hP : (0 : ℚ) < PP b := cmp_PP_pos (by omega)
  have hcol : ((macroSet b ns m j).erase (topM b m j)).filter (fun μ => μ .Y = a) = cmpCol (ns := ns) b m j a :=
    rfl
  constructor
  · intro c
    unfold Gam
    refine sum_nonneg fun μ hμ => ?_
    rw [hcol, cmp_mem_col ha] at hμ
    exact div_nonneg (mul_nonneg (cmp_gapQ_nonneg hb hj3 ht hμ.1 (by omega)) (Nat.cast_nonneg _)) hP.le
  · unfold Gam
    rw [sum_comm, hcol]
    calc ∑ μ ∈ cmpCol b m j a, ∑ c ∈ range b, gapQ b m j t μ * (piSl b m M j μ c : ℚ) / PP b
        = ∑ μ ∈ cmpCol (ns := ns) b m j a, gapQ b m j t μ := sum_congr rfl fun μ _ => by
          rw [← sum_div, ← mul_sum, cmp_sum_piSl (by omega), mul_div_cancel_right₀ _ hP.ne']
      _ = 1 := cmp_col_sum hb hj3 ha t

/-- the square's ideal column law `ψ_l(a)` (formula (i)) -/
noncomputable def psiCol (b : ℕ) (t : ℕ → ℚ) (l r c : ℕ) : ℚ :=
  if r ≠ 0 then (if c = r then 1 else 0)
  else if l = 0 then (if c = 0 then 1 else 0)
  else if l < b then (if c = b - 1 then 1 else 0)
  else ((2 * t 0 - t (b - 1)) * (if c = b - 1 then 1 else 0) + (1 - 2 * t 0) * (if c = 0 then 1 else 0))
    / (1 - t (b - 1))

/-! ### States and bands of a column (for formula (i)) -/

section CmpSq

variable {ns : ℕ}

lemma cmp_tsumAt_mono {b j : ℕ} (t : ℕ → ℚ) (a : ℕ) (f : Fin j → Option (Fin b)) :
    tsumAt b t (macroMono (ns := ns) a f) = ∑ i, (f i).elim 0 (fun k => t k) := by
  unfold tsumAt
  simp only [cmp_mono_Z, card_filter]
  push_cast
  simp only [sum_mul]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  cases f i with
  | none => simp
  | some k => simp

lemma cmp_tsum_eq {b : ℕ} (s : Var b ns →₀ ℕ) : tsum b s = tsumAt b (fun j => t0 b j) s := rfl

lemma cmp_lt_state {b : ℕ} {l : ℕ} (hl : l < b) (s : Var b ns →₀ ℕ) :
    l < stateOf s ↔ t0 b l ≤ tsum b s := by
  unfold stateOf
  constructor
  · intro h
    by_contra hlt
    rw [not_le] at hlt
    have : (range b).filter (fun j => t0 b j ≤ tsum b s) ⊆ range l := by
      intro j hj
      rw [mem_filter, mem_range] at hj
      rw [mem_range]
      by_contra hjl
      have := (des_t0_mono (b := b)).monotone (not_lt.1 hjl)
      linarith [hj.2]
    have := card_le_card this
    rw [card_range] at this
    omega
  · intro h
    have : range (l + 1) ⊆ (range b).filter (fun j => t0 b j ≤ tsum b s) := by
      intro j hj
      rw [mem_range] at hj
      rw [mem_filter, mem_range]
      refine ⟨by omega, le_trans ?_ h⟩
      exact (des_t0_mono (b := b)).monotone (by omega : j ≤ l)
    have := card_le_card this
    rw [card_range] at this
    omega

lemma cmp_state_le {b : ℕ} (s : Var b ns →₀ ℕ) : stateOf s ≤ b := by
  unfold stateOf
  exact (card_filter_le _ _).trans (card_range b).le

lemma cmp_state_iff {b : ℕ} (hb : 1 ≤ b) {l : ℕ} (hl : l ≤ b) (s : Var b ns →₀ ℕ) :
    stateOf s = l ↔ (l = 0 ∨ t0 b (l - 1) ≤ tsum b s) ∧ (l = b ∨ tsum b s < t0 b l) := by
  have hle := cmp_state_le s
  constructor
  · rintro rfl
    refine ⟨?_, ?_⟩
    · rcases Nat.eq_zero_or_pos (stateOf s) with h | h
      · exact Or.inl h
      · exact Or.inr ((cmp_lt_state (by omega) s).1 (by omega))
    · rcases Nat.lt_or_ge (stateOf s) b with h | h
      · right
        by_contra h'
        rw [not_lt] at h'
        have := (cmp_lt_state h s).2 h'
        omega
      · exact Or.inl (by omega)
  · rintro ⟨h1, h2⟩
    have a1 : stateOf s ≤ l := by
      rcases h2 with h | h
      · omega
      · by_cases hlb : l = b
        · omega
        by_contra h'
        have := (cmp_lt_state (l := l) (by omega) s).1 (by omega)
        linarith
    have a2 : l ≤ stateOf s := by
      rcases h1 with h | h
      · omega
      · have := (cmp_lt_state (l := l - 1) (by omega) s).2 h
        omega
    omega

lemma cmp_sum_band {b : ℕ} (C : Finset (Var b ns →₀ ℕ)) (f : (Var b ns →₀ ℕ) → ℚ) {θ₁ θ₂ : ℚ}
    (h : θ₁ ≤ θ₂) :
    ∑ μ ∈ C.filter (fun μ => θ₁ ≤ tsum b μ ∧ tsum b μ < θ₂), f μ
      = ∑ μ ∈ C.filter (fun μ => tsum b μ < θ₂), f μ - ∑ μ ∈ C.filter (fun μ => tsum b μ < θ₁), f μ := by
  have hu : C.filter (fun μ => tsum b μ < θ₂) =
      C.filter (fun μ => θ₁ ≤ tsum b μ ∧ tsum b μ < θ₂) ∪ C.filter (fun μ => tsum b μ < θ₁) := by
    ext μ
    simp only [mem_filter, mem_union]
    constructor
    · rintro ⟨hμ, h2⟩
      by_cases h1 : θ₁ ≤ tsum b μ
      · exact Or.inl ⟨hμ, h1, h2⟩
      · exact Or.inr ⟨hμ, not_le.1 h1⟩
    · rintro (⟨hμ, -, h2⟩ | ⟨hμ, h1⟩)
      · exact ⟨hμ, h2⟩
      · exact ⟨hμ, by linarith⟩
  rw [hu, sum_union]
  · ring
  · rw [disjoint_filter]; intro μ _ h1 h2; linarith [h1.1]

/-- the monomial `Y^a Z_k` -/
noncomputable def cmpZ1 (b a k : ℕ) (hk : k < b) : Var b ns →₀ ℕ :=
  macroMono (j := 2) a ![some ⟨k, hk⟩, none]

/-- the monomial `Y^a Z_0²` -/
noncomputable def cmpZ00 (b a : ℕ) (hb : 0 < b) : Var b ns →₀ ℕ :=
  macroMono (j := 2) a ![some ⟨0, hb⟩, some ⟨0, hb⟩]

lemma cmp_Z1_at {b a k : ℕ} (hk : k < b) (t : ℕ → ℚ) : tsumAt b t (cmpZ1 (ns := ns) b a k hk) = t k := by
  unfold cmpZ1; rw [cmp_tsumAt_mono, Fin.sum_univ_two]; simp

lemma cmp_Z00_at {b a : ℕ} (hb : 0 < b) (t : ℕ → ℚ) : tsumAt b t (cmpZ00 (ns := ns) b a hb) = 2 * t 0 := by
  unfold cmpZ00; rw [cmp_tsumAt_mono, Fin.sum_univ_two]; simp; ring

/-- the partial sums `S(θ)` of a bulk square column at the thresholds -/
lemma cmp_S_t0 {b m : ℕ} (hb : 20 ≤ b) {col : ℕ} (hcol : col < 2 * (m + 1)) {l : ℕ} (hl : l < b)
    (t : ℕ → ℚ) :
    ∑ μ ∈ (cmpCol (ns := ns) b m 2 col).filter (fun μ => tsum b μ < t0 b l), gapQ b m 2 t μ = t l := by
  rw [cmp_tele_at hb (by norm_num) hcol (by linarith [des_t0_ge (b := b) l]) (cmp_mono_mem hcol _)
    (cmp_mono_Y _ _) (by rw [cmp_tsum_eq]; exact cmp_Z1_at (ns := ns) hl _) t]
  exact cmp_Z1_at (ns := ns) hl t

lemma cmp_S_310 {b m : ℕ} (hb : 20 ≤ b) {col : ℕ} (hcol : col < 2 * (m + 1)) (t : ℕ → ℚ) :
    ∑ μ ∈ (cmpCol (ns := ns) b m 2 col).filter (fun μ => tsum b μ < 3 / 10), gapQ b m 2 t μ = 2 * t 0 := by
  rw [cmp_tele_at hb (by norm_num) hcol (by norm_num) (cmp_mono_mem hcol _) (cmp_mono_Y _ _)
    (by rw [cmp_tsum_eq]; have := cmp_Z00_at (ns := ns) (a := col) (by omega : 0 < b) (fun j => t0 b j)
        simp only [des_t0_zero] at this; unfold cmpZ00 at this; rw [this]; norm_num) t]
  exact cmp_Z00_at (ns := ns) (by omega) t

lemma cmp_S_one {b m j : ℕ} (hb : 20 ≤ b) (hj : j ≤ 3) {col : ℕ} (hcol : col < j * (m + 1)) (t : ℕ → ℚ) :
    ∑ μ ∈ (cmpCol (ns := ns) b m j col).filter (fun μ => tsum b μ < 1), gapQ b m j t μ = 1 := by
  rw [filter_true_of_mem (fun μ hμ => by
    have := cmp_tsum_lt_one hb hj ((cmp_mem_col hcol).1 hμ).1; linarith [des_eps0_pos b])]
  exact cmp_col_sum hb hj hcol t

end CmpSq


/-- **column formula (i)** (bulk square column `a`, `i = a mod m`): `Γ(t) = Σ_l (t_{l+1} − t_l) ψ_l(a^{(l)}_i)` -/
theorem Gam_sq {ns : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m) (hM : MacroBounds b m M) (a : Strs)
    (ha : ∀ l i, a l i < b - 1) (hMa : ∀ i l, ((twoP b : ℤ) * cst M i l) % ((b : ℤ) - 1) = a l i)
    {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j)) {col : ℕ} (hbulk : BulkSq m col) (c : ℕ) :
    Gam (m := m) ns M 2 col t c
      = ∑ l ∈ range (b + 1), ((if l = b then 1 else t l) - (if l = 0 then 0 else t (l - 1)))
          * psiCol b t l (a l (col % m)) c := by
  have hb3 : 3 ≤ b := by omega
  have hcol : col < 2 * (m + 1) := by unfold BulkSq at hbulk; omega
  have hP : (0 : ℚ) < PP b := cmp_PP_pos hb3
  obtain ⟨hsh1, -, -, -, -⟩ := t0_shape hb
  have hzz := des_zz_upper hb
  have hsig := des_sig_pos b
  have h00 := des_t0_zero b
  have hzzdef : zz b = t0 b (b - 1) := rfl
  have hzz0 : 3 / 20 ≤ zz b := des_t0_ge _
  set i := col % m with hi
  set C := cmpCol (ns := ns) b m 2 col with hC
  have hGam : Gam (m := m) ns M 2 col t c = ∑ μ ∈ C, gapQ b m 2 t μ * ((piSl b m M 2 μ c : ℚ) / PP b) := by
    unfold Gam; rw [hC]; unfold cmpCol; exact sum_congr rfl fun μ _ => by ring
  -- facts on the monomials of the column
  have hCm : ∀ μ ∈ C, μ ∈ macroSet b ns m 2 ∧ μ .Y = col := fun μ hμ => (cmp_mem_col hcol).1 hμ
  have hT : ∀ μ ∈ C, 0 ≤ tsum b μ ∧ tsum b μ < 1 ∧ (zdeg μ = 0 ∨ zdeg μ = 1 ∨ zdeg μ = 2) ∧
      ((zdeg μ : ℚ) * (3 / 20) ≤ tsum b μ) ∧ tsum b μ ≤ zdeg μ * zz b := by
    intro μ hμ
    have hm2 := (hCm μ hμ).1
    have := cmp_tsum_lt_one hb (by norm_num) hm2
    have := cmp_zdeg hm2
    exact ⟨cmp_tsum_nonneg μ, by linarith [des_eps0_pos b], by omega, cmp_tsum_ge μ, cmp_tsum_le μ⟩
  -- the value of each slope
  have hPhi : ∀ μ ∈ C, (piSl b m M 2 μ c : ℚ) / PP b =
      if a (stateOf μ) i ≠ 0 then (if c = a (stateOf μ) i then 1 else 0)
      else if zdeg μ = 1 then (if c = b - 1 then 1 else 0) else (if c = 0 then 1 else 0) := by
    intro μ hμ
    obtain ⟨hμm, hY⟩ := hCm μ hμ
    have hbk : BulkSq m (μ .Y) := hY ▸ hbulk
    unfold piSl
    rw [upF_sq hb hm M hμm hbk, sgnTop_sq hb hm hM hμm hbk, hMa, hY, ← hi]
    simp only [Int.toNat_natCast]
    by_cases hr : a (stateOf μ) i = 0
    · rw [hr, mul_zero, perVec_zero hb3]
      by_cases hz : zdeg μ = 1
      · simp only [hz, decide_true, ne_eq, not_true_eq_false, if_false, if_true]
        push_cast [Nat.cast_ite]
        split_ifs <;> simp [hP.ne']
      · simp only [hz, decide_false, ne_eq, not_true_eq_false, if_false, Bool.false_eq_true]
        push_cast [Nat.cast_ite]
        split_ifs <;> simp [hP.ne']
    · rw [if_pos hr, mul_comm (dd b ^ 2 / (b - 1)),
        perVec_const hb3 (by omega) (by have := ha (stateOf μ) i; omega)]
      push_cast [Nat.cast_ite]
      split_ifs <;> simp [hP.ne']
  -- partial sums at the thresholds
  have hS0 : ∑ μ ∈ C.filter (fun μ => tsum b μ < 0), gapQ b m 2 t μ = 0 := by
    rw [filter_false_of_mem (fun μ hμ => not_lt.2 (hT μ hμ).1), sum_empty]
  have hSt : ∀ k < b, ∑ μ ∈ C.filter (fun μ => tsum b μ < t0 b k), gapQ b m 2 t μ = t k :=
    fun k hk => cmp_S_t0 hb hcol hk t
  have hS1 := cmp_S_one (ns := ns) hb (by norm_num) hcol t
  have hS3 := cmp_S_310 (ns := ns) hb hcol t
  -- the weights of the states
  have hW : ∀ l ≤ b, ∑ μ ∈ C.filter (fun μ => stateOf μ = l), gapQ b m 2 t μ
      = (if l = b then 1 else t l) - (if l = 0 then 0 else t (l - 1)) := by
    intro l hl
    by_cases g1 : l = 0
    · subst g1
      rw [filter_congr (q := fun μ => (0 : ℚ) ≤ tsum b μ ∧ tsum b μ < t0 b 0)
          (fun μ hμ => by
            rw [cmp_state_iff (by omega) hl]
            obtain ⟨h1, h2, -⟩ := hT μ hμ
            simp [h1, show (0 : ℕ) ≠ b by omega]),
        cmp_sum_band _ _ (by linarith [des_t0_ge (b := b) 0]), hS0, hSt 0 (by omega)]
      simp [show (0 : ℕ) ≠ b by omega]
    by_cases g2 : l = b
    · subst l
      rw [filter_congr (q := fun μ => t0 b (b - 1) ≤ tsum b μ ∧ tsum b μ < 1)
          (fun μ hμ => by
            rw [cmp_state_iff (by omega) hl]
            obtain ⟨h1, h2, -⟩ := hT μ hμ
            simp [g1, h2]),
        cmp_sum_band _ _ (by have := des_t0_le_zz (b := b) (j := b - 1) le_rfl; linarith), hS1,
        hSt (b - 1) (by omega)]
      simp [g1]
    · rw [filter_congr (q := fun μ => t0 b (l - 1) ≤ tsum b μ ∧ tsum b μ < t0 b l)
          (fun μ hμ => by
            rw [cmp_state_iff (by omega) hl]
            simp [g1, g2]),
        cmp_sum_band _ _ ((des_t0_mono (b := b)).monotone (by omega)), hSt l (by omega),
        hSt (l - 1) (by omega)]
      simp [g1, g2]
  -- assembly, state by state
  rw [hGam, ← sum_fiberwise_of_maps_to (s := C) (t := range (b + 1)) (g := stateOf)
    (fun μ _ => mem_range.2 (Nat.lt_succ_of_le (cmp_state_le μ)))]
  refine sum_congr rfl fun l hl => ?_
  rw [mem_range] at hl
  have hfib : ∀ μ ∈ C.filter (fun μ => stateOf μ = l),
      gapQ b m 2 t μ * ((piSl b m M 2 μ c : ℚ) / PP b) = gapQ b m 2 t μ * (if a l i ≠ 0 then
        (if c = a l i then 1 else 0) else if zdeg μ = 1 then (if c = b - 1 then 1 else 0)
        else (if c = 0 then 1 else 0)) := by
    intro μ hμ; rw [mem_filter] at hμ; rw [hPhi μ hμ.1, hμ.2]
  rw [sum_congr rfl hfib]
  have hwl := hW l (by omega)
  unfold psiCol
  by_cases hr : a l i = 0
  swap
  · simp only [ne_eq, hr, not_false_eq_true, if_true]
    rw [← sum_mul, hwl]
  simp only [hr, ne_eq, not_true_eq_false, if_false]
  have hst : ∀ μ ∈ C.filter (fun μ => stateOf μ = l), μ ∈ C ∧ stateOf μ = l := fun μ hμ => mem_filter.1 hμ
  by_cases hl0 : l = 0
  · -- state 0: the monomial `Y^col` alone
    have : ∀ μ ∈ C.filter (fun μ => stateOf μ = l), zdeg μ ≠ 1 := by
      intro μ hμ hz
      obtain ⟨hμC, hμs⟩ := hst μ hμ
      have := (cmp_state_iff (by omega) (by omega) μ).1 (hl0 ▸ hμs)
      obtain ⟨-, -, -, h4, -⟩ := hT μ hμC
      rw [hz] at h4
      rcases this.2 with h | h
      · omega
      · rw [h00] at h; push_cast at h4; linarith
    rw [sum_congr rfl (fun μ hμ => by rw [if_neg (this μ hμ)]), ← sum_mul, hwl]
    simp [hl0]
  by_cases hlb : l < b
  · -- states `1 … p`: the monomials `Y^col Z_{l-1}`
    have : ∀ μ ∈ C.filter (fun μ => stateOf μ = l), zdeg μ = 1 := by
      intro μ hμ
      obtain ⟨hμC, hμs⟩ := hst μ hμ
      have h := (cmp_state_iff (by omega) (by omega) μ).1 hμs
      obtain ⟨-, -, hz, h4, h5⟩ := hT μ hμC
      have hlo : t0 b (l - 1) ≤ tsum b μ := h.1.resolve_left hl0
      have hhi : tsum b μ < t0 b l := h.2.resolve_left (by omega)
      have := des_t0_ge (b := b) (l - 1)
      have := des_t0_le_zz (b := b) (j := l) (by omega)
      rcases hz with hz | hz | hz
      · rw [hz] at h5; push_cast at h5; linarith
      · exact hz
      · rw [hz] at h4; push_cast at h4; linarith
    rw [sum_congr rfl (fun μ hμ => by rw [if_pos (this μ hμ)]), ← sum_mul, hwl]
    simp [hl0, hlb]
  -- state `q`: offset `p` (sign −) and the pairs (sign +)
  have hlb' : l = b := by omega
  subst l
  simp only [hl0, lt_irrefl, if_false, if_true]
  rw [sum_congr rfl (fun μ _ => mul_ite (zdeg μ = 1) (gapQ b m 2 t μ) _ _), sum_ite, ← sum_mul, ← sum_mul]
  have hA : ∑ μ ∈ (C.filter (fun μ => stateOf μ = b)).filter (fun μ => zdeg μ = 1), gapQ b m 2 t μ
      = 2 * t 0 - t (b - 1) := by
    rw [filter_filter, filter_congr (q := fun μ => t0 b (b - 1) ≤ tsum b μ ∧ tsum b μ < 3 / 10)
      (fun μ hμ => by
        rw [cmp_state_iff (by omega) le_rfl]
        obtain ⟨h1, h2, hz, h4, h5⟩ := hT μ hμ
        constructor
        · rintro ⟨⟨h, -⟩, hz1⟩
          rw [hz1] at h5; push_cast at h5
          exact ⟨h.resolve_left hl0, by linarith⟩
        · rintro ⟨h6, h7⟩
          refine ⟨⟨Or.inr h6, Or.inl rfl⟩, ?_⟩
          have := des_t0_ge (b := b) (b - 1)
          rcases hz with hz | hz | hz
          · rw [hz] at h5; push_cast at h5; linarith
          · exact hz
          · rw [hz] at h4; push_cast at h4; linarith),
      cmp_sum_band _ _ (by rw [← hzzdef]; linarith), hS3, hSt (b - 1) (by omega)]
  have hB : ∑ μ ∈ (C.filter (fun μ => stateOf μ = b)).filter (fun μ => ¬ zdeg μ = 1), gapQ b m 2 t μ
      = 1 - 2 * t 0 := by
    rw [filter_filter, filter_congr (q := fun μ => 3 / 10 ≤ tsum b μ ∧ tsum b μ < 1)
      (fun μ hμ => by
        rw [cmp_state_iff (by omega) le_rfl]
        obtain ⟨h1, h2, hz, h4, h5⟩ := hT μ hμ
        constructor
        · rintro ⟨⟨h, -⟩, hz1⟩
          have hlo := h.resolve_left hl0
          have := des_t0_ge (b := b) (b - 1)
          refine ⟨?_, h2⟩
          rcases hz with hz | hz | hz
          · rw [hz] at h5; push_cast at h5; linarith
          · exact absurd hz hz1
          · rw [hz] at h4; push_cast at h4; linarith
        · rintro ⟨h6, h7⟩
          refine ⟨⟨Or.inr (by rw [← hzzdef]; linarith), Or.inl rfl⟩, ?_⟩
          intro hz1; rw [hz1] at h5; push_cast at h5; linarith),
      cmp_sum_band _ _ (by norm_num), hS1, hS3]
  rw [hA, hB]
  have ht1 : t (b - 1) < 1 := by
    have := ht ⟨b - 1, by omega⟩
    rw [abs_le] at this
    simp only at this
    have := des_t0_le_zz (b := b) (j := b - 1) le_rfl
    have : rho b ≤ 1 / 10 := by
      rw [des_rho]; have := des_eps0_le (b := b) (by omega); linarith
    linarith
  have hne : (1 : ℚ) - t (b - 1) ≠ 0 := by linarith
  field_simp


/-- **column formula (ii)** (bulk cube column): each formal gap `μ` of the column carries
`π(ξ/d²)/P` with `ξ ∈ 𝒦_{k′_β}(δ_i^{(l)})` -/
theorem Gam_cu {ns : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m)
    {t : ℕ → ℚ} {col : ℕ} (hbulk : BulkCu m col) (c : ℕ) :
    Gam (m := m) ns M 3 col t c
      = ∑ μ ∈ ((macroSet b ns m 3).erase (topM b m 3)).filter (fun μ => μ .Y = col),
          gapQ b m 3 t μ * (perVec b (dd b ^ 2) (PP b) (upF b m M 3 μ / dd b) (sgnTop b m M 3 μ) c : ℚ) / PP b := by
  unfold Gam
  refine sum_congr rfl fun μ hμ => ?_
  rw [mem_filter, mem_erase] at hμ
  obtain ⟨⟨-, hμm⟩, hY⟩ := hμ
  obtain ⟨hdvd, -⟩ := upF_cu hb hm M hμm (hY ▸ hbulk)
  have hd : 1 ≤ dd b := dd_pos (by omega)
  have : piSl b m M 3 μ c = perVec b (dd b ^ 2) (PP b) (upF b m M 3 μ / dd b) (sgnTop b m M 3 μ) c := by
    unfold piSl
    obtain ⟨k, hk⟩ := hdvd
    rw [hk, Nat.mul_div_cancel_left k (by omega), show dd b ^ 3 = dd b * dd b ^ 2 by ring]
    exact perVec_scale hd _ _
  rw [this]

/-- the lift condition `(Lift_η)` of Lemma 7.3: for every band `β`, formal gap (macro monomial `μ₀` of column
`0`) and digit `c`, the bulk cube period counts are within `η m` of the coset laws -/
def LiftOk (ns : ℕ) (b m : ℕ) (M : Macro b) (η : ℚ) : Prop :=
  ∀ β ≤ 2, ∀ μ₀ ∈ macroSet b ns m 3, μ₀ .Y = 0 → ∀ c < b,
    |∑ i ∈ (Icc 3 (m - 1)).filter (fun i => ¬ (b - 1) ∣ delta M i (stateOf μ₀)),
        ((piSl b m M 3 (μ₀ + Finsupp.single .Y (β * m + i)) c : ℚ) / PP b
          - omg b (kpr β) (delta M i (stateOf μ₀)) c)| ≤ η * m

/-! ### Lemma 7.3: the ideal square law as a mixture of the column laws; ℓ¹ bookkeeping -/

section CmpClose

/-- the box facts used below -/
lemma cmp_box_facts {b : ℕ} (hb : 20 ≤ b) {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j)) :
    0 < t 0 ∧ t (b - 1) < 1 ∧ 0 ≤ 2 * t 0 - t (b - 1) ∧ 0 ≤ 1 - 2 * t 0 ∧
      ∀ l, 1 ≤ l → l ≤ b - 1 → t (l - 1) ≤ t l := by
  have hρ : rho b = eps0 b / 12 := des_rho b
  have he := des_eps0_le (b := b) (by omega)
  have he0 := des_eps0_pos b
  have hzz := des_zz_upper hb
  have hsig := des_sig_pos b
  have h00 := des_t0_zero b
  have hb1 : ∀ j < b, |t j - t0 b j| ≤ rho b := fun j hj => ht ⟨j, hj⟩
  have g0 := abs_le.1 (hb1 0 (by omega))
  have g1 := abs_le.1 (hb1 (b - 1) (by omega))
  have hz : t0 b (b - 1) = zz b := rfl
  have hzz0 : 3 / 20 ≤ zz b := des_t0_ge _
  refine ⟨by linarith, by linarith, by linarith, by linarith, fun l hl1 hl2 => ?_⟩
  have g2 := abs_le.1 (hb1 l (by omega))
  have g3 := abs_le.1 (hb1 (l - 1) (by omega))
  have := des_t0_lt (b := b) (show l - 1 < l by omega)
  linarith

/-- the weight of state `l` -/
noncomputable def cmpW (b : ℕ) (t : ℕ → ℚ) (l : ℕ) : ℚ :=
  (if l = b then 1 else t l) - (if l = 0 then 0 else t (l - 1))

lemma cmp_W_nonneg {b : ℕ} (hb : 20 ≤ b) {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j)) {l : ℕ}
    (hl : l ≤ b) : 0 ≤ cmpW b t l := by
  obtain ⟨h1, h2, -, -, h5⟩ := cmp_box_facts hb ht
  unfold cmpW
  by_cases g1 : l = 0
  · subst g1; simp [show (0 : ℕ) ≠ b by omega]; linarith
  by_cases g2 : l = b
  · subst g2; simp [g1]; linarith
  · simp [g1, g2]; exact h5 l (by omega) (by omega)

lemma cmp_W_sum {b : ℕ} (hb : 2 ≤ b) (t : ℕ → ℚ) : ∑ l ∈ range (b + 1), cmpW b t l = 1 := by
  obtain ⟨n, rfl⟩ : ∃ n, b = n + 1 := ⟨b - 1, by omega⟩
  rw [sum_range_succ, sum_range_succ']
  have : ∀ l ∈ range n, cmpW (n + 1) t (l + 1) = t (l + 1) - t l := by
    intro l hl; rw [mem_range] at hl; unfold cmpW; rw [if_neg (by omega), if_neg (by omega)]; simp
  rw [sum_congr rfl this, sum_range_sub (fun l => t l)]
  unfold cmpW; simp

lemma cmp_psi_props {b : ℕ} (hb : 20 ≤ b) {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j)) {l r : ℕ}
    (hl : l ≤ b) (hr : r < b - 1) :
    (∀ c, 0 ≤ psiCol b t l r c) ∧ ∑ c ∈ range b, psiCol b t l r c = 1 := by
  obtain ⟨h1, h2, h3, h4, -⟩ := cmp_box_facts hb ht
  have hne : (0 : ℚ) < 1 - t (b - 1) := by linarith
  unfold psiCol
  by_cases g : r = 0
  · simp only [g, ne_eq, not_true_eq_false, if_false]
    by_cases g1 : l = 0
    · simp only [g1, if_true]
      refine ⟨fun c => by split_ifs <;> norm_num, ?_⟩
      rw [sum_ite_eq' (range b) 0 (fun _ => (1 : ℚ))]; simp; omega
    by_cases g2 : l < b
    · simp only [g1, g2, if_true, if_false]
      refine ⟨fun c => by split_ifs <;> norm_num, ?_⟩
      rw [sum_ite_eq' (range b) (b - 1) (fun _ => (1 : ℚ))]; simp; omega
    · simp only [g1, g2, if_false]
      refine ⟨fun c => div_nonneg (by split_ifs <;> nlinarith) hne.le, ?_⟩
      rw [← sum_div, sum_add_distrib, ← mul_sum, ← mul_sum, sum_ite_eq' (range b) (b - 1) (fun _ => (1 : ℚ)),
        sum_ite_eq' (range b) 0 (fun _ => (1 : ℚ))]
      simp only [mem_range, show b - 1 < b by omega, show 0 < b by omega, if_true]
      field_simp; ring
  · simp only [g, ne_eq, not_false_eq_true, if_true]
    refine ⟨fun c => by split_ifs <;> norm_num, ?_⟩
    rw [sum_ite_eq' (range b) r (fun _ => (1 : ℚ))]; simp; omega

/-- the inner mixture `Σ_r A_r ψ_l(r)` -/
lemma cmp_mix_inner {b : ℕ} (hb : 3 ≤ b) (t : ℕ → ℚ) (A : ℕ → ℚ) (l c : ℕ) :
    ∑ r ∈ range (b - 1), A r * psiCol b t l r c
      = A 0 * psiCol b t l 0 c + (if 1 ≤ c ∧ c < b - 1 then A c else 0) := by
  rw [show b - 1 = (b - 2) + 1 by omega, sum_range_succ']
  rw [add_comm]
  congr 1
  have : ∀ r ∈ range (b - 2), A (r + 1) * psiCol b t l (r + 1) c = if c = r + 1 then A c else 0 := by
    intro r _; unfold psiCol; simp only [ne_eq, Nat.add_one_ne_zero, not_false_eq_true, if_true]
    split_ifs with h <;> simp [h]
  rw [sum_congr rfl this]
  by_cases hc : 1 ≤ c ∧ c < b - 2 + 1
  · rw [if_pos hc]
    rw [sum_eq_single (c - 1)]
    · rw [if_pos (by omega)]
    · intro r _ hr; rw [if_neg (by omega)]
    · intro h; rw [mem_range] at h; omega
  · rw [if_neg hc]
    exact sum_eq_zero fun r hr => by rw [mem_range] at hr; rw [if_neg (by omega)]

/-- **the ideal square law is the mixture of the column laws** (compare PROOF Lemma 7.3, first line) -/
lemma cmp_Sid_mix {b : ℕ} (hb : 20 ≤ b) (t : ℕ → ℚ) (ht1 : t (b - 1) ≠ 1) {c : ℕ} (hc : c < b) :
    Sid b t c = ∑ l ∈ range (b + 1), cmpW b t l * ∑ r ∈ range (b - 1), Amarg b l r * psiCol b t l r c := by
  simp only [cmp_mix_inner (by omega : 3 ≤ b)]
  obtain ⟨n, rfl⟩ : ∃ n, b = n + 1 := ⟨b - 1, by omega⟩
  simp only [Nat.add_sub_cancel] at ht1 ⊢
  have hne : (1 : ℚ) - t n ≠ 0 := sub_ne_zero.2 (Ne.symm ht1)
  rw [sum_range_succ, sum_range_succ']
  have hmid : ∀ l ∈ range n, cmpW (n + 1) t (l + 1) * (Amarg (n + 1) (l + 1) 0 * psiCol (n + 1) t (l + 1) 0 c
      + (if 1 ≤ c ∧ c < n then Amarg (n + 1) (l + 1) c else 0))
      = (if c = n then (t (l + 1) - t l) * Al (n + 1) (l + 1) 0 else 0)
        + (if 1 ≤ c ∧ c < n then (t (l + 1) - t l) * Al (n + 1) (l + 1) c else 0) := by
    intro l hl
    rw [mem_range] at hl
    unfold cmpW Amarg psiCol
    simp only [show l + 1 ≠ n + 1 by omega, if_false, Nat.add_one_ne_zero, show ¬ n + 1 ≤ l + 1 by omega,
      or_self, show l + 1 < n + 1 by omega, if_true, ne_eq, not_true_eq_false, Nat.add_sub_cancel]
    split_ifs <;> ring
  rw [sum_congr rfl hmid, sum_add_distrib]
  unfold Sid
  simp only [des_sum_Icc_one, Nat.add_sub_cancel]
  unfold cmpW Amarg psiCol
  simp only [lt_irrefl, if_true, show (0 : ℕ) ≠ n + 1 by omega, if_false, true_or, le_refl, or_true,
    ne_eq, not_true_eq_false, Nat.add_sub_cancel]
  by_cases g0 : c = 0
  · subst g0
    simp [show (0 : ℕ) ≠ n by omega]
    field_simp; ring
  by_cases g1 : c < n
  · simp [g0, g1, show c ≠ n by omega, show 1 ≤ c by omega]
    field_simp; ring
  · have gc : c = n := by omega
    subst gc
    simp [g0]
    field_simp

end CmpClose

section CmpBands

lemma cmp_fiber (I : Finset ℕ) (g : ℕ → ℕ) {p : ℕ} (hg : ∀ i ∈ I, g i < p) (f : ℕ → ℚ) :
    ∑ i ∈ I, f (g i) = ∑ r ∈ range p, ((I.filter (fun i => g i = r)).card : ℚ) * f r := by
  rw [← sum_fiberwise_of_maps_to (s := I) (t := range p) (g := g) (fun i hi => mem_range.2 (hg i hi))]
  refine sum_congr rfl fun r _ => ?_
  rw [sum_congr rfl (fun i hi => by rw [(mem_filter.1 hi).2]), sum_const, nsmul_eq_mul]

lemma cmp_fiber_card (I : Finset ℕ) (g : ℕ → ℕ) {p : ℕ} (hg : ∀ i ∈ I, g i < p) :
    ∑ r ∈ range p, ((I.filter (fun i => g i = r)).card : ℚ) = I.card := by
  have := cmp_fiber I g hg (fun _ => 1)
  simp only [mul_one, sum_const, nsmul_eq_mul] at this
  rw [← this]

lemma cmp_abs_sum_le {ι : Type*} (s : Finset ι) (b : ℕ) (v : ι → ℕ → ℚ) :
    ∑ c ∈ range b, |∑ k ∈ s, v k c| ≤ ∑ k ∈ s, ∑ c ∈ range b, |v k c| := by
  rw [sum_comm]; exact sum_le_sum fun c _ => abs_sum_le_sum_abs _ _

/-- **one band of bulk square columns** against `m·S(t)` -/
lemma cmp_sq_band {b m ns : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m) (hM : MacroBounds b m M) (a : Strs)
    (ha : ∀ l i, a l i < b - 1) (hMa : ∀ i l, ((twoP b : ℤ) * cst M i l) % ((b : ℤ) - 1) = a l i)
    {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j))
    (hstr : ∀ l, ∀ r < b - 1, |(symCount (a l) m r : ℚ) - m * Amarg b l r| ≤ (b : ℚ) - 3)
    (off : ℕ) (I : Finset ℕ) (hI : I ⊆ range m) (hIc : m ≤ I.card + 3)
    (hcolI : ∀ i ∈ I, BulkSq m (off + i) ∧ (off + i) % m = i) :
    ∑ c ∈ range b, |∑ i ∈ I, Gam (m := m) ns M 2 (off + i) t c - m * Sid b t c|
      ≤ ((b : ℚ) - 1) * ((b : ℚ) - 3) + 3 := by
  obtain ⟨-, ht1, -, -, -⟩ := cmp_box_facts hb ht
  set N : ℕ → ℕ → ℚ := fun l r => ((I.filter (fun i => a l i = r)).card : ℚ) with hN
  have hdiff : ∀ c ∈ range b, ∑ i ∈ I, Gam (m := m) ns M 2 (off + i) t c - m * Sid b t c
      = ∑ l ∈ range (b + 1), cmpW b t l * ∑ r ∈ range (b - 1), (N l r - m * Amarg b l r) * psiCol b t l r c := by
    intro c hc
    rw [mem_range] at hc
    rw [cmp_Sid_mix hb t ht1.ne hc, mul_sum]
    rw [sum_congr rfl (fun i hi => by
      rw [Gam_sq hb hm hM a ha hMa ht (hcolI i hi).1 c, (hcolI i hi).2])]
    rw [sum_comm, ← sum_sub_distrib]
    refine sum_congr rfl fun l _ => ?_
    unfold cmpW
    rw [← mul_sum, cmp_fiber I (fun i => a l i) (p := b - 1) (fun i _ => ha l i) (fun r => psiCol b t l r c)]
    simp only [mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun r _ => ?_
    simp only [hN]; ring
  rw [sum_congr rfl (fun c hc => by rw [hdiff c hc])]
  have hK : ∀ l, ∑ r ∈ range (b - 1), |N l r - m * Amarg b l r| ≤ ((b : ℚ) - 1) * ((b : ℚ) - 3) + 3 := by
    intro l
    have hS : ∀ r, (I.filter (fun i => a l i = r)).card ≤ symCount (a l) m r := by
      intro r; unfold symCount; exact card_le_card (filter_subset_filter _ hI)
    calc ∑ r ∈ range (b - 1), |N l r - m * Amarg b l r|
        ≤ ∑ r ∈ range (b - 1), (|(symCount (a l) m r : ℚ) - m * Amarg b l r|
            + ((symCount (a l) m r : ℚ) - N l r)) := sum_le_sum fun r _ => by
          have := hS r
          have : (N l r : ℚ) ≤ symCount (a l) m r := by simp only [hN]; exact_mod_cast this
          calc |N l r - m * Amarg b l r| = |((symCount (a l) m r : ℚ) - m * Amarg b l r)
                - ((symCount (a l) m r : ℚ) - N l r)| := by ring_nf
            _ ≤ |(symCount (a l) m r : ℚ) - m * Amarg b l r| + |(symCount (a l) m r : ℚ) - N l r| :=
                abs_sub _ _
            _ = _ := by rw [abs_of_nonneg (show (0 : ℚ) ≤ (symCount (a l) m r : ℚ) - N l r by linarith)]
      _ = ∑ r ∈ range (b - 1), |(symCount (a l) m r : ℚ) - m * Amarg b l r|
            + (∑ r ∈ range (b - 1), (symCount (a l) m r : ℚ) - ∑ r ∈ range (b - 1), N l r) := by
          rw [sum_add_distrib, sum_sub_distrib]
      _ ≤ ∑ _r ∈ range (b - 1), ((b : ℚ) - 3) + 3 := by
          gcongr with r hr
          · exact hstr l r (mem_range.1 hr)
          · have e1 : ∑ r ∈ range (b - 1), (symCount (a l) m r : ℚ) = m := by
              unfold symCount
              rw [cmp_fiber_card (range m) (fun i => a l i) (fun i _ => ha l i), card_range]
            have e2 : ∑ r ∈ range (b - 1), N l r = I.card := by
              simp only [hN]; exact cmp_fiber_card I (fun i => a l i) (fun i _ => ha l i)
            rw [e1, e2]
            have : (m : ℚ) ≤ I.card + 3 := by exact_mod_cast hIc
            linarith
      _ = ((b : ℚ) - 1) * ((b : ℚ) - 3) + 3 := by
          rw [sum_const, card_range, nsmul_eq_mul]; push_cast [show 1 ≤ b by omega]; ring
  calc ∑ c ∈ range b, |∑ l ∈ range (b + 1), cmpW b t l * ∑ r ∈ range (b - 1),
          (N l r - m * Amarg b l r) * psiCol b t l r c|
      ≤ ∑ l ∈ range (b + 1), ∑ c ∈ range b, |cmpW b t l * ∑ r ∈ range (b - 1),
          (N l r - m * Amarg b l r) * psiCol b t l r c| := cmp_abs_sum_le _ _ _
    _ ≤ ∑ l ∈ range (b + 1), cmpW b t l * (((b : ℚ) - 1) * ((b : ℚ) - 3) + 3) := by
        refine sum_le_sum fun l hl => ?_
        have hl' : l ≤ b := by rw [mem_range] at hl; omega
        have hw := cmp_W_nonneg hb ht hl'
        simp only [abs_mul, abs_of_nonneg hw, ← mul_sum]
        refine mul_le_mul_of_nonneg_left ?_ hw
        calc ∑ c ∈ range b, |∑ r ∈ range (b - 1), (N l r - m * Amarg b l r) * psiCol b t l r c|
            ≤ ∑ r ∈ range (b - 1), ∑ c ∈ range b, |(N l r - m * Amarg b l r) * psiCol b t l r c| :=
              cmp_abs_sum_le _ _ _
          _ = ∑ r ∈ range (b - 1), |N l r - m * Amarg b l r| := by
              refine sum_congr rfl fun r hr => ?_
              obtain ⟨hp1, hp2⟩ := cmp_psi_props hb ht hl' (mem_range.1 hr)
              simp only [abs_mul, abs_of_nonneg (hp1 _), ← mul_sum, hp2, mul_one]
          _ ≤ _ := hK l
    _ = ((b : ℚ) - 1) * ((b : ℚ) - 3) + 3 := by rw [← sum_mul, cmp_W_sum (by omega), one_mul]

end CmpBands

section CmpCube

lemma cmp_col_shift {b m j ns : ℕ} (hj1 : 1 ≤ j) {a : ℕ} (ha : a < j * (m + 1)) :
    cmpCol (ns := ns) b m j a = (cmpCol (ns := ns) b m j 0).image (fun μ => μ + Finsupp.single .Y a) := by
  have hpos : 0 < j * (m + 1) := Nat.mul_pos (by omega) (by omega)
  ext μ
  rw [mem_image, cmp_mem_col ha]
  constructor
  · rintro ⟨hμ, hY⟩
    obtain ⟨f, hf⟩ := cmp_col_form hμ (by omega)
    refine ⟨macroMono 0 f, (cmp_mem_col hpos).2 ⟨cmp_mono_mem hpos f, cmp_mono_Y 0 f⟩, ?_⟩
    rw [hf, hY]
  · rintro ⟨μ₀, h0, rfl⟩
    obtain ⟨h0m, h0Y⟩ := (cmp_mem_col hpos).1 h0
    obtain ⟨f, hf⟩ := cmp_col_form h0m (by omega)
    rw [hf, h0Y, Finsupp.single_zero, add_zero, cmp_mono_shift, zero_add]
    exact ⟨cmp_mono_mem ha f, cmp_mono_Y a f⟩

lemma cmp_Gam_shift {b m ns : ℕ} (hb : 20 ≤ b) (M : Macro b) {a : ℕ} (ha : a < 3 * (m + 1)) (t : ℕ → ℚ)
    (c : ℕ) :
    Gam (m := m) ns M 3 a t c = ∑ μ₀ ∈ cmpCol (ns := ns) b m 3 0,
      gapQ b m 3 t μ₀ * ((piSl b m M 3 (μ₀ + Finsupp.single .Y a) c : ℚ) / PP b) := by
  have hpos : 0 < 3 * (m + 1) := by omega
  change ∑ μ ∈ cmpCol (ns := ns) b m 3 a, gapQ b m 3 t μ * (piSl b m M 3 μ c : ℚ) / PP b = _
  rw [cmp_col_shift (by norm_num) ha, sum_image (fun x _ y _ h => add_right_cancel h)]
  refine sum_congr rfl fun μ₀ h0 => ?_
  obtain ⟨h0m, h0Y⟩ := (cmp_mem_col hpos).1 h0
  rw [cmp_gapQ_shift hb (by norm_num) (by norm_num) h0m h0Y ha t]; ring

lemma cmp_delta_lt {b : ℕ} (hb : 3 ≤ b) (M : Macro b) (i l : ℕ) : delta M i l < b - 1 := by
  unfold delta
  have hp : (0 : ℤ) < (b : ℤ) - 1 := by omega
  have h1 := Int.emod_nonneg (cst M (i - 1) l - cst M i l) hp.ne'
  have h2 := Int.emod_lt_of_pos (cst M (i - 1) l - cst M i l) hp
  omega

lemma cmp_fiber' (I T : Finset ℕ) (g : ℕ → ℕ) (hg : ∀ i ∈ I, g i ∈ T) (f : ℕ → ℚ) :
    ∑ i ∈ I, f (g i) = ∑ r ∈ T, ((I.filter (fun i => g i = r)).card : ℚ) * f r := by
  rw [← sum_fiberwise_of_maps_to (s := I) (t := T) (g := g) hg]
  refine sum_congr rfl fun r _ => ?_
  rw [sum_congr rfl (fun i hi => by rw [(mem_filter.1 hi).2]), sum_const, nsmul_eq_mul]

lemma cmp_Icc_Ico {m : ℕ} (hm : 1 ≤ m) : Icc 3 (m - 1) = Ico 3 m := by
  ext i; simp only [mem_Icc, mem_Ico]; omega

lemma cmp_card_split (g : ℕ → ℕ) {m : ℕ} (hm : 3 ≤ m) (δ : ℕ) :
    ((Ico 1 m).filter (fun i => g i = δ)).card
      = ((Ico 1 3).filter (fun i => g i = δ)).card + ((Ico 3 m).filter (fun i => g i = δ)).card := by
  rw [← card_union_of_disjoint (disjoint_filter_filter (Ico_disjoint_Ico_consecutive 1 3 m)),
    ← filter_union, Ico_union_Ico_eq_Ico (by norm_num) hm]

/-- **one band of bulk cube columns** against `m·u^{(k′_β)}` -/
lemma cmp_cu_band {b m ns M₀ : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm8 : 8 ≤ m) (hmM : m = 2 * (b - 2) * M₀)
    {η : ℚ} (hlift : LiftOk ns b m M η) {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j))
    (hcount : ∀ l ≤ b, ∑ δ ∈ Icc 1 (b - 2), |(((Ico 1 m).filter (fun i => delta M i l = δ)).card : ℚ) - 2 * M₀|
        + ((Ico 1 m).filter (fun i => delta M i l = 0)).card ≤ 2 * ((b : ℚ) - 1) - 1)
    {β : ℕ} (hβ : β ≤ 2) :
    ∑ c ∈ range b, |∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (β * m + i) t c - m * uk b (kpr β) c|
      ≤ b * η * m + 2 * ((b : ℚ) - 1) + 1 := by
  have hb7 : 7 ≤ b := by omega
  have hk : kpr β = 1 ∨ kpr β = 2 := by unfold kpr; split_ifs <;> simp
  have hpos : 0 < 3 * (m + 1) := by omega
  set C0 := cmpCol (ns := ns) b m 3 0 with hC0
  have hsum1 : ∑ μ₀ ∈ C0, gapQ b m 3 t μ₀ = 1 := cmp_col_sum hb (by norm_num) hpos t
  have hgap : ∀ μ₀ ∈ C0, 0 ≤ gapQ b m 3 t μ₀ := fun μ₀ h0 =>
    cmp_gapQ_nonneg hb (by norm_num) ht ((cmp_mem_col hpos).1 h0).1 (by rw [((cmp_mem_col hpos).1 h0).2]; omega)
  have hcol : ∀ i ∈ Ico 3 m, β * m + i < 3 * (m + 1) := by
    intro i hi; rw [mem_Ico] at hi; nlinarith
  set π : (Var b ns →₀ ℕ) → ℕ → ℕ → ℚ :=
    fun μ₀ i c => (piSl b m M 3 (μ₀ + Finsupp.single .Y (β * m + i)) c : ℚ) / PP b with hπ
  have hP : (0 : ℚ) < PP b := cmp_PP_pos (by omega)
  have hπs : ∀ μ₀ i, ∑ c ∈ range b, π μ₀ i c = 1 := by
    intro μ₀ i; simp only [hπ]; rw [← sum_div, cmp_sum_piSl (by omega), div_self hP.ne']
  have hπn : ∀ μ₀ i c, 0 ≤ π μ₀ i c := fun μ₀ i c => div_nonneg (Nat.cast_nonneg _) hP.le
  have hrw : ∀ c, ∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (β * m + i) t c - m * uk b (kpr β) c
      = ∑ μ₀ ∈ C0, gapQ b m 3 t μ₀ * (∑ i ∈ Ico 3 m, π μ₀ i c - m * uk b (kpr β) c) := by
    intro c
    rw [sum_congr rfl (fun i hi => cmp_Gam_shift hb M (hcol i hi) t c), sum_comm]
    simp only [mul_sub, sum_sub_distrib, mul_sum]
    rw [← sum_mul, hsum1, one_mul]
  -- the bound for one formal gap
  have hone : ∀ μ₀ ∈ C0, ∑ c ∈ range b, |∑ i ∈ Ico 3 m, π μ₀ i c - m * uk b (kpr β) c|
      ≤ b * η * m + 2 * ((b : ℚ) - 1) + 1 := by
    intro μ₀ h0
    obtain ⟨h0m, h0Y⟩ := (cmp_mem_col hpos).1 h0
    set l := stateOf μ₀ with hl
    have hlb : l ≤ b := cmp_state_le μ₀
    set δ : ℕ → ℕ := fun i => delta M i l with hδ
    have hδlt : ∀ i, δ i < b - 1 := fun i => cmp_delta_lt (by omega) M i l
    have hdvd : ∀ i, (b - 1) ∣ δ i ↔ δ i = 0 := by
      intro i; constructor
      · intro h; exact Nat.eq_zero_of_dvd_of_lt h (hδlt i)
      · intro h; rw [h]; exact dvd_zero _
    set J := (Ico 3 m).filter (fun i => ¬ (b - 1) ∣ δ i) with hJ
    set J0 := (Ico 3 m).filter (fun i => (b - 1) ∣ δ i) with hJ0
    have hJmap : ∀ i ∈ J, δ i ∈ Icc 1 (b - 2) := by
      intro i hi; rw [mem_filter, hdvd] at hi; rw [mem_Icc]; have := hδlt i; omega
    have hmuk : ∀ c, (m : ℚ) * uk b (kpr β) c = ∑ δ' ∈ Icc 1 (b - 2), 2 * M₀ * omg b (kpr β) δ' c := by
      intro c; unfold uk
      have : (m : ℚ) = 2 * ((b : ℚ) - 2) * M₀ := by rw [hmM]; push_cast [show 2 ≤ b by omega]; ring
      have hb2 : (b : ℚ) - 2 ≠ 0 := by
        have : (20 : ℚ) ≤ b := by exact_mod_cast hb
        linarith
      rw [this, ← mul_sum]; field_simp
    have hX : ∀ c, ∑ i ∈ Ico 3 m, π μ₀ i c - m * uk b (kpr β) c
        = ∑ i ∈ J, (π μ₀ i c - omg b (kpr β) (δ i) c) + ∑ i ∈ J0, π μ₀ i c
          + ∑ δ' ∈ Icc 1 (b - 2), (((J.filter (fun i => δ i = δ')).card : ℚ) - 2 * M₀) * omg b (kpr β) δ' c := by
      intro c
      rw [hmuk c, ← sum_filter_add_sum_filter_not (Ico 3 m) (fun i => (b - 1) ∣ δ i), sum_sub_distrib,
        cmp_fiber' J _ δ hJmap (fun δ' => omg b (kpr β) δ' c)]
      simp only [sub_mul, sum_sub_distrib]
      ring
    have hLift : ∀ c < b, |∑ i ∈ J, (π μ₀ i c - omg b (kpr β) (δ i) c)| ≤ η * m := by
      intro c hc
      have := hlift β hβ μ₀ h0m h0Y c hc
      rw [cmp_Icc_Ico (by omega)] at this
      exact this
    have hJδ : ∀ δ' ∈ Icc 1 (b - 2), J.filter (fun i => δ i = δ') = (Ico 3 m).filter (fun i => δ i = δ') := by
      intro δ' hδ'
      rw [hJ, filter_filter]
      refine filter_congr fun i _ => ?_
      rw [hdvd]; rw [mem_Icc] at hδ'; constructor
      · exact fun h => h.2
      · intro h; exact ⟨by omega, h⟩
    have hJ0c : J0.card = ((Ico 3 m).filter (fun i => δ i = 0)).card := by
      rw [hJ0]; congr 1; exact filter_congr fun i _ => hdvd i
    have hcnt : (J0.card : ℚ) + ∑ δ' ∈ Icc 1 (b - 2), |((J.filter (fun i => δ i = δ')).card : ℚ) - 2 * M₀|
        ≤ 2 * ((b : ℚ) - 1) + 1 := by
      rw [hJ0c, sum_congr rfl (fun δ' hδ' => by rw [hJδ δ' hδ'])]
      have h1 := hcount l hlb
      have h2 : ∀ δ', (((Ico 3 m).filter (fun i => δ i = δ')).card : ℚ)
          = ((Ico 1 m).filter (fun i => δ i = δ')).card - ((Ico 1 3).filter (fun i => δ i = δ')).card := by
        intro δ'; rw [cmp_card_split δ (by omega) δ']; push_cast; ring
      have h3 : ∑ δ' ∈ Icc 1 (b - 2), (((Ico 1 3).filter (fun i => δ i = δ')).card : ℚ) ≤ 2 := by
        calc ∑ δ' ∈ Icc 1 (b - 2), (((Ico 1 3).filter (fun i => δ i = δ')).card : ℚ)
            ≤ ∑ δ' ∈ range (b - 1), (((Ico 1 3).filter (fun i => δ i = δ')).card : ℚ) :=
              sum_le_sum_of_subset_of_nonneg (fun x hx => by rw [mem_Icc] at hx; rw [mem_range]; omega)
                (fun _ _ _ => Nat.cast_nonneg _)
          _ = 2 := by rw [cmp_fiber_card (Ico 1 3) δ (fun i _ => hδlt i)]; simp
      have h4 : (((Ico 3 m).filter (fun i => δ i = 0)).card : ℚ) ≤ ((Ico 1 m).filter (fun i => δ i = 0)).card := by
        rw [h2]; linarith [(Nat.cast_nonneg _ : (0 : ℚ) ≤ ((Ico 1 3).filter (fun i => δ i = 0)).card)]
      have h5 : ∑ δ' ∈ Icc 1 (b - 2), |(((Ico 3 m).filter (fun i => δ i = δ')).card : ℚ) - 2 * M₀|
          ≤ ∑ δ' ∈ Icc 1 (b - 2), |(((Ico 1 m).filter (fun i => δ i = δ')).card : ℚ) - 2 * M₀|
            + ∑ δ' ∈ Icc 1 (b - 2), (((Ico 1 3).filter (fun i => δ i = δ')).card : ℚ) := by
        rw [← sum_add_distrib]
        refine sum_le_sum fun δ' _ => ?_
        rw [h2]
        calc |(((Ico 1 m).filter (fun i => δ i = δ')).card : ℚ) - ((Ico 1 3).filter (fun i => δ i = δ')).card
              - 2 * M₀| = |((((Ico 1 m).filter (fun i => δ i = δ')).card : ℚ) - 2 * M₀)
              - ((Ico 1 3).filter (fun i => δ i = δ')).card| := by ring_nf
          _ ≤ _ := by
            have := abs_sub ((((Ico 1 m).filter (fun i => δ i = δ')).card : ℚ) - 2 * M₀)
              (((Ico 1 3).filter (fun i => δ i = δ')).card : ℚ)
            rwa [Nat.abs_cast] at this
      simp only [hδ] at h1 h3 h4 h5 ⊢
      linarith
    calc ∑ c ∈ range b, |∑ i ∈ Ico 3 m, π μ₀ i c - m * uk b (kpr β) c|
        ≤ ∑ c ∈ range b, (|∑ i ∈ J, (π μ₀ i c - omg b (kpr β) (δ i) c)| + ∑ i ∈ J0, π μ₀ i c
            + ∑ δ' ∈ Icc 1 (b - 2), |((J.filter (fun i => δ i = δ')).card : ℚ) - 2 * M₀|
              * omg b (kpr β) δ' c) := by
          refine sum_le_sum fun c _ => ?_
          rw [hX c]
          refine (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add le_rfl ?_)) ?_)
          · rw [abs_of_nonneg (sum_nonneg fun i _ => hπn _ _ _)]
          · refine (abs_sum_le_sum_abs _ _).trans (le_of_eq (sum_congr rfl fun δ' _ => ?_))
            rw [abs_mul, abs_of_nonneg (omg_nonneg _ _ _ _)]
      _ = ∑ c ∈ range b, |∑ i ∈ J, (π μ₀ i c - omg b (kpr β) (δ i) c)| + J0.card
            + ∑ δ' ∈ Icc 1 (b - 2), |((J.filter (fun i => δ i = δ')).card : ℚ) - 2 * M₀| := by
          rw [sum_add_distrib, sum_add_distrib, sum_comm (s := range b) (t := J0), sum_comm (s := range b)]
          simp only [hπs, sum_const, nsmul_eq_mul, mul_one, ← mul_sum, sum_omg hb7 hk]
      _ ≤ ∑ _c ∈ range b, η * m + 2 * ((b : ℚ) - 1) + 1 := by
          have := sum_le_sum (fun c hc => hLift c (mem_range.1 hc))
          linarith
      _ = b * η * m + 2 * ((b : ℚ) - 1) + 1 := by rw [sum_const, card_range, nsmul_eq_mul]; ring
  calc ∑ c ∈ range b, |∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (β * m + i) t c - m * uk b (kpr β) c|
      = ∑ c ∈ range b, |∑ μ₀ ∈ C0, gapQ b m 3 t μ₀ * (∑ i ∈ Ico 3 m, π μ₀ i c - m * uk b (kpr β) c)| :=
        sum_congr rfl fun c _ => by rw [hrw c]
    _ ≤ ∑ μ₀ ∈ C0, ∑ c ∈ range b, |gapQ b m 3 t μ₀ * (∑ i ∈ Ico 3 m, π μ₀ i c - m * uk b (kpr β) c)| :=
        cmp_abs_sum_le _ _ _
    _ ≤ ∑ μ₀ ∈ C0, gapQ b m 3 t μ₀ * (b * η * m + 2 * ((b : ℚ) - 1) + 1) := by
        refine sum_le_sum fun μ₀ h0 => ?_
        simp only [abs_mul, abs_of_nonneg (hgap μ₀ h0), ← mul_sum]
        exact mul_le_mul_of_nonneg_left (hone μ₀ h0) (hgap μ₀ h0)
    _ = _ := by rw [← sum_mul, hsum1, one_mul]

end CmpCube

section CmpAssemble

lemma cmp_unit {p u v : ℕ} (huv : v * u % p = 1 % p) {d e : ℕ} (hd : d < p) (he : e < p) :
    u * d % p = e ↔ d = v * e % p := by
  constructor
  · intro h
    have h1 : u * d ≡ e [MOD p] := by unfold Nat.ModEq; rw [h, Nat.mod_eq_of_lt he]
    have h2 : v * (u * d) ≡ v * e [MOD p] := h1.mul_left v
    have h3 : v * u * d ≡ 1 * d [MOD p] := Nat.ModEq.mul_right d huv
    rw [one_mul, mul_assoc] at h3
    have := h3.symm.trans h2
    unfold Nat.ModEq at this; rwa [Nat.mod_eq_of_lt hd] at this
  · intro h
    have h1 : d ≡ v * e [MOD p] := by unfold Nat.ModEq; rw [h, Nat.mod_mod]
    have h2 : u * d ≡ u * (v * e) [MOD p] := h1.mul_left u
    have h3 : v * u * e ≡ 1 * e [MOD p] := Nat.ModEq.mul_right e huv
    rw [one_mul, mul_comm v u, mul_assoc] at h3
    have := h2.trans h3
    unfold Nat.ModEq at this; rwa [Nat.mod_eq_of_lt he] at this

/-- the cube residues `δ_i` through the difference string (Lemma 4.3 and the unit `υ`) -/
lemma cmp_delta_eq {b : ℕ} (hb : 20 ≤ b) (a : Strs) (ha : ∀ l i, a l i < b - 1) (L : ℕ → ℕ) (Hc : ℕ)
    {i l : ℕ} (hi : 1 ≤ i) (hl : l ≤ b) :
    delta (macroOf b a L Hc) i l = ups b * ((a l (i - 1) + (b - 1) - a l i) % (b - 1)) % (b - 1) := by
  have h := (cst_macroOf hb a ha L Hc i l hl).2 hi
  unfold delta
  rw [h]
  have hx := ha l (i - 1)
  have hy := ha l i
  have hp : ((b - 1 : ℕ) : ℤ) = (b : ℤ) - 1 := by push_cast [show 1 ≤ b by omega]; ring
  have hle : a l i ≤ a l (i - 1) + (b - 1) := by omega
  have key : ((ups b : ℤ) * ((a l (i - 1) : ℤ) - a l i)) % ((b : ℤ) - 1)
      = ((ups b * ((a l (i - 1) + (b - 1) - a l i) % (b - 1)) % (b - 1) : ℕ) : ℤ) := by
    simp only [Int.natCast_mod, Nat.cast_mul, Nat.cast_sub hle, Nat.cast_add, hp]
    have h1 := Int.mod_modEq ((a l (i - 1) : ℤ) + ((b : ℤ) - 1) - a l i) ((b : ℤ) - 1)
    have h2 : (a l (i - 1) : ℤ) + ((b : ℤ) - 1) - a l i ≡ a l (i - 1) - a l i [ZMOD ((b : ℤ) - 1)] :=
      Int.modEq_iff_dvd.2 ⟨-1, by ring⟩
    exact ((h1.trans h2).mul_left (ups b : ℤ)).symm
  rw [key, Int.toNat_natCast]

/-- the cube residue counts of one state from the difference-count bound of Lemma 4.1 (ii) -/
lemma cmp_count {b m M₀ : ℕ} (hb : 20 ≤ b) (hm : m = 2 * (b - 2) * M₀) (a : Strs) (ha : ∀ l i, a l i < b - 1)
    (L : ℕ → ℕ) (Hc : ℕ) {l : ℕ} (hl : l ≤ b)
    (hdc : (∑ δ ∈ Ico 1 (b - 1), |(diffCount (b - 1) (a l) m δ : ℤ) - 2 * M₀|)
        + diffCount (b - 1) (a l) m 0 ≤ 2 * ((b - 1 : ℕ) : ℤ) - 1) :
    ∑ δ ∈ Icc 1 (b - 2), |(((Ico 1 m).filter (fun i => delta (macroOf b a L Hc) i l = δ)).card : ℚ) - 2 * M₀|
      + ((Ico 1 m).filter (fun i => delta (macroOf b a L Hc) i l = 0)).card ≤ 2 * ((b : ℚ) - 1) - 1 := by
  set p := b - 1 with hp
  have huv := twoP_mul_ups (b := b) (by omega)
  set u := ups b
  set v := twoP b
  set d : ℕ → ℕ := fun i => (a l (i - 1) + p - a l i) % p with hd
  have hdlt : ∀ i, d i < p := fun i => Nat.mod_lt _ (by omega)
  have hcnt : ∀ e < p, ((Ico 1 m).filter (fun i => delta (macroOf b a L Hc) i l = e)).card
      = diffCount p (a l) m (v * e % p) := by
    intro e he
    unfold diffCount
    congr 1
    refine filter_congr fun i hi => ?_
    rw [mem_Ico] at hi
    rw [cmp_delta_eq hb a ha L Hc (by omega) hl]
    exact cmp_unit huv (hdlt i) he
  have hinv1 : ∀ e < p, u * (v * e % p) % p = e := fun e he =>
    (cmp_unit huv (Nat.mod_lt _ (by omega)) he).2 rfl
  have hinv2 : ∀ δ < p, v * (u * δ % p) % p = δ := fun δ hδ =>
    ((cmp_unit huv hδ (Nat.mod_lt _ (by omega))).1 rfl).symm
  have hsum : ∑ δ ∈ Icc 1 (b - 2), |(((Ico 1 m).filter (fun i => delta (macroOf b a L Hc) i l = δ)).card : ℚ)
        - 2 * M₀| = ∑ δ ∈ Ico 1 p, |(diffCount p (a l) m δ : ℚ) - 2 * M₀| := by
    refine sum_nbij' (fun e => v * e % p) (fun δ => u * δ % p) ?_ ?_ ?_ ?_ ?_
    · intro e he
      rw [mem_Icc] at he
      rw [mem_Ico]
      refine ⟨Nat.pos_of_ne_zero fun h0 => ?_, Nat.mod_lt _ (by omega)⟩
      have := hinv1 e (by omega)
      rw [h0, mul_zero, Nat.zero_mod] at this; omega
    · intro δ hδ
      rw [mem_Ico] at hδ
      rw [mem_Icc]
      refine ⟨Nat.pos_of_ne_zero fun h0 => ?_, by have := Nat.mod_lt (u * δ) (show 0 < p by omega); omega⟩
      have := hinv2 δ hδ.2
      rw [h0, mul_zero, Nat.zero_mod] at this; omega
    · intro e he; rw [mem_Icc] at he; exact hinv1 e (by omega)
    · intro δ hδ; rw [mem_Ico] at hδ; exact hinv2 δ hδ.2
    · intro e he; rw [mem_Icc] at he; rw [hcnt e (by omega)]
  have h0 : ((Ico 1 m).filter (fun i => delta (macroOf b a L Hc) i l = 0)).card = diffCount p (a l) m 0 := by
    rw [hcnt 0 (by omega), mul_zero, Nat.zero_mod]
  rw [hsum, h0]
  have hq : (((∑ δ ∈ Ico 1 p, |(diffCount p (a l) m δ : ℤ) - 2 * M₀|) + diffCount p (a l) m 0 : ℤ) : ℚ)
      ≤ ((2 * ((b - 1 : ℕ) : ℤ) - 1 : ℤ) : ℚ) := by exact_mod_cast hdc
  push_cast [show 1 ≤ b by omega] at hq
  linarith

lemma cmp_card_le7 {α : Type*} [DecidableEq α] (x₁ x₂ x₃ x₄ x₅ x₆ x₇ : α) :
    ({x₁, x₂, x₃, x₄, x₅, x₆, x₇} : Finset α).card ≤ 7 := by
  refine (card_insert_le _ _).trans ?_
  refine Nat.succ_le_succ ((card_insert_le _ _).trans ?_)
  refine Nat.succ_le_succ ((card_insert_le _ _).trans ?_)
  refine Nat.succ_le_succ ((card_insert_le _ _).trans ?_)
  refine Nat.succ_le_succ ((card_insert_le _ _).trans ?_)
  refine Nat.succ_le_succ ((card_insert_le _ _).trans ?_)
  simp

lemma cmp_card_le3 {α : Type*} [DecidableEq α] (x₁ x₂ x₃ : α) : ({x₁, x₂, x₃} : Finset α).card ≤ 3 := by
  refine (card_insert_le _ _).trans ?_
  refine Nat.succ_le_succ ((card_insert_le _ _).trans ?_)
  simp

/-- the columns of `n²`: two bulk bands and seven boundary columns -/
lemma cmp_split_sq {m : ℕ} (hm : 8 ≤ m) :
    range (2 * (m + 1)) = Ico 2 m ∪ (Ico (2 + m) (m - 1 + m) ∪ {0, 1, m, m + 1, 2 * m - 1, 2 * m, 2 * m + 1}) := by
  ext x; simp only [mem_range, mem_union, mem_Ico, mem_insert, mem_singleton]; omega

/-- the columns of `n³`: three bulk bands and twelve boundary columns -/
lemma cmp_split_cu {m : ℕ} (hm : 8 ≤ m) :
    range (3 * (m + 1)) = Ico 3 m ∪ (Ico (3 + m) (m + m) ∪ (Ico (3 + 2 * m) (m + 2 * m) ∪
      ({0, 1, 2} ∪ ({m, m + 1, m + 2} ∪ ({2 * m, 2 * m + 1, 2 * m + 2} ∪ {3 * m, 3 * m + 1, 3 * m + 2}))))) := by
  ext x; simp only [mem_range, mem_union, mem_Ico, mem_insert, mem_singleton]; omega

/-- a set of columns contributes at most its size to the ℓ¹ distance -/
lemma cmp_cols_le {b m ns : ℕ} {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m) {t : ℕ → ℚ}
    (ht : InBox b (rho b) (fun j => t j)) {j : ℕ} (hj : j = 2 ∨ j = 3) (S : Finset ℕ)
    (hS : ∀ a ∈ S, a < j * (m + 1)) :
    ∑ c ∈ range b, |∑ a ∈ S, Gam (m := m) ns M j a t c| ≤ S.card := by
  refine (cmp_abs_sum_le _ _ _).trans (le_of_eq ?_)
  rw [card_eq_sum_ones, Nat.cast_sum]
  refine sum_congr rfl fun a ha => ?_
  obtain ⟨h1, h2⟩ := Gam_prob (ns := ns) (M := M) hb hm ht hj (hS a ha)
  rw [sum_congr rfl (fun c _ => abs_of_nonneg (h1 c)), h2]; simp

end CmpAssemble

lemma cmp_abs7 (a b c d e f g : ℚ) : |a + b + c + d + e + f + g| ≤ |a| + |b| + |c| + |d| + |e| + |f| + |g| := by
  have h1 := abs_add_le (a + b + c + d + e + f) g
  have h2 := abs_add_le (a + b + c + d + e) f
  have h3 := abs_add_le (a + b + c + d) e
  have h4 := abs_add_le (a + b + c) d
  have h5 := abs_add_le (a + b) c
  have h6 := abs_add_le a b
  linarith

lemma cmp_disj {s t : Finset ℕ} (h : ∀ x, x ∈ s → x ∈ t → False) : Disjoint s t :=
  disjoint_left.2 fun x h1 h2 => h x h1 h2


/-- **Lemma 7.3**: on the box, `‖F − F^id‖₁ ≤ 3p² + 3bηm` -/
theorem F_close {ns M₀ : ℕ} (hb : 20 ≤ b) (hic : IC b) (hM₀ : 1 ≤ M₀) (hm : m = 2 * (b - 2) * M₀) (hm8 : 8 ≤ m)
    (L : ℕ → ℕ) (hL : ∀ i, L i < 4 * (b - 1)) (Hc : ℕ) (hHc : Hc < b - 1) (η : ℚ) (hη : 0 ≤ η)
    (hlift : LiftOk ns b m (macroOf b (designStrs b M₀) L Hc) η)
    {t : ℕ → ℚ} (ht : InBox b (rho b) (fun j => t j)) :
    ∑ c ∈ range b, |Fcnt ns b m (macroOf b (designStrs b M₀) L Hc) t c - Fid b m t c|
      ≤ 3 * ((b : ℚ) - 1) ^ 2 + 3 * b * η * m := by
  have hb3 : 3 ≤ b := by omega
  have hAm := fun l => Amarg_prob hb hic l
  have hspec := fun l => strOf_spec (p := b - 1) (M₀ := M₀) (by omega) hM₀ (Amarg b l) (hAm l).1 (hAm l).2
  have hmb : 2 * (b - 1 - 1) * M₀ = m := by rw [show b - 1 - 1 = b - 2 by omega]; exact hm.symm
  have ha : ∀ l i, designStrs b M₀ l i < b - 1 := fun l i => (hspec l).1 i
  have hAmarg : ∀ l, b ≤ l → Amarg b l = Amarg b b := by
    intro l hl; funext c; unfold Amarg; simp [hl]
  set M := macroOf b (designStrs b M₀) L Hc with hMdef
  have hcstb : ∀ i l, b ≤ l → cst M i l = cst M i b := by
    intro i l hl; unfold cst; congr 1; refine sum_congr rfl fun j _ => ?_
    rw [if_pos (by omega : (j : ℕ) < l), if_pos j.isLt]
  have hMa : ∀ i l, ((twoP b : ℤ) * cst M i l) % ((b : ℤ) - 1) = designStrs b M₀ l i := by
    intro i l
    by_cases hl : l ≤ b
    · exact (cst_macroOf hb _ ha L Hc i l hl).1
    · rw [hcstb i l (by omega), (cst_macroOf hb _ ha L Hc i b le_rfl).1]
      unfold designStrs; rw [hAmarg l (by omega)]
  have hMB : MacroBounds b m M := macroOf_bounds hb _ L hL Hc hHc
  have hstr : ∀ l, ∀ r < b - 1, |(symCount (designStrs b M₀ l) m r : ℚ) - m * Amarg b l r| ≤ (b : ℚ) - 3 := by
    intro l r hr
    have h := (hspec l).2.1 r hr
    rw [hmb] at h
    have hc : ((b - 1 : ℕ) : ℚ) = (b : ℚ) - 1 := by push_cast [show 1 ≤ b by omega]; ring
    rw [hc] at h
    change |(symCount (strOf (b - 1) M₀ (Amarg b l)) m r : ℚ) - m * Amarg b l r| ≤ (b : ℚ) - 3
    linarith
  have hcount : ∀ l ≤ b, ∑ δ ∈ Icc 1 (b - 2), |(((Ico 1 m).filter (fun i => delta M i l = δ)).card : ℚ) - 2 * M₀|
      + ((Ico 1 m).filter (fun i => delta M i l = 0)).card ≤ 2 * ((b : ℚ) - 1) - 1 := by
    intro l hl
    refine cmp_count hb hm (designStrs b M₀) ha L Hc hl ?_
    have := (hspec l).2.2
    rw [hmb] at this
    exact this
  -- the decomposition of `F − F^id` into bands and boundary columns
  set B2 : Finset ℕ := {0, 1, m, m + 1, 2 * m - 1, 2 * m, 2 * m + 1} with hB2
  set B3 : Finset ℕ := {0, 1, 2} ∪ ({m, m + 1, m + 2} ∪ ({2 * m, 2 * m + 1, 2 * m + 2} ∪ {3 * m, 3 * m + 1, 3 * m + 2}))
    with hB3
  have hF : ∀ c, Fcnt ns b m M t c - Fid b m t c =
      (∑ i ∈ Ico 2 m, Gam (m := m) ns M 2 (0 + i) t c - m * Sid b t c)
      + (∑ i ∈ Ico 2 (m - 1), Gam (m := m) ns M 2 (m + i) t c - m * Sid b t c)
      + ∑ a ∈ B2, Gam (m := m) ns M 2 a t c
      + (∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (0 * m + i) t c - m * uk b (kpr 0) c)
      + (∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (1 * m + i) t c - m * uk b (kpr 1) c)
      + (∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (2 * m + i) t c - m * uk b (kpr 2) c)
      + ∑ a ∈ B3, Gam (m := m) ns M 3 a t c := by
    intro c
    rw [Fcnt_cols, sum_pair (by norm_num : (2 : ℕ) ≠ 3), cmp_split_sq hm8, cmp_split_cu hm8]
    rw [sum_union (cmp_disj fun x h1 h2 => by
          simp only [mem_Ico, mem_union, mem_insert, mem_singleton] at h1 h2; omega),
      sum_union (cmp_disj fun x h1 h2 => by
          simp only [mem_Ico, mem_union, mem_insert, mem_singleton] at h1 h2; omega),
      sum_union (cmp_disj fun x h1 h2 => by
          simp only [mem_Ico, mem_union, mem_insert, mem_singleton] at h1 h2; omega),
      sum_union (cmp_disj fun x h1 h2 => by
          simp only [mem_Ico, mem_union, mem_insert, mem_singleton] at h1 h2; omega),
      sum_union (cmp_disj fun x h1 h2 => by
          simp only [mem_Ico, mem_union, mem_insert, mem_singleton] at h1 h2; omega)]
    rw [← sum_Ico_add' (fun a => Gam (m := m) ns M 2 a t c) 2 (m - 1) m,
      ← sum_Ico_add' (fun a => Gam (m := m) ns M 3 a t c) 3 m m,
      ← sum_Ico_add' (fun a => Gam (m := m) ns M 3 a t c) 3 m (2 * m)]
    rw [show ∑ x ∈ Ico 2 (m - 1), Gam (m := m) ns M 2 (x + m) t c
          = ∑ i ∈ Ico 2 (m - 1), Gam (m := m) ns M 2 (m + i) t c from sum_congr rfl fun i _ => by rw [add_comm],
      show ∑ x ∈ Ico 3 m, Gam (m := m) ns M 3 (x + m) t c
          = ∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (1 * m + i) t c from sum_congr rfl fun i _ => by rw [add_comm, one_mul],
      show ∑ x ∈ Ico 3 m, Gam (m := m) ns M 3 (x + 2 * m) t c
          = ∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (2 * m + i) t c from sum_congr rfl fun i _ => by rw [add_comm],
      show ∑ x ∈ Ico 3 m, Gam (m := m) ns M 3 x t c
          = ∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (0 * m + i) t c from sum_congr rfl fun i _ => by simp,
      show ∑ x ∈ Ico 2 m, Gam (m := m) ns M 2 x t c
          = ∑ i ∈ Ico 2 m, Gam (m := m) ns M 2 (0 + i) t c from sum_congr rfl fun i _ => by simp,
      ← hB2, ← hB3]
    unfold Fid uu kpr
    simp only [show (0 : ℕ) ≠ 1 by norm_num, show (2 : ℕ) ≠ 1 by norm_num, if_true, if_false]
    ring
  -- the bounds
  have hsq0 := cmp_sq_band (ns := ns) hb hm8 hMB (designStrs b M₀) ha hMa ht hstr 0 (Ico 2 m)
    (fun i hi => by rw [mem_Ico] at hi; rw [mem_range]; omega) (by rw [Nat.card_Ico]; omega)
    (fun i hi => by
      rw [mem_Ico] at hi
      exact ⟨Or.inl ⟨by omega, by omega⟩, by rw [zero_add]; exact Nat.mod_eq_of_lt hi.2⟩)
  have hsq1 := cmp_sq_band (ns := ns) hb hm8 hMB (designStrs b M₀) ha hMa ht hstr m (Ico 2 (m - 1))
    (fun i hi => by rw [mem_Ico] at hi; rw [mem_range]; omega) (by rw [Nat.card_Ico]; omega)
    (fun i hi => by
      rw [mem_Ico] at hi
      exact ⟨Or.inr ⟨by omega, by omega⟩, by rw [Nat.add_mod_left]; exact Nat.mod_eq_of_lt (by omega)⟩)
  have hcu0 := cmp_cu_band (ns := ns) hb hm8 hm hlift ht hcount (β := 0) (by norm_num)
  have hcu1 := cmp_cu_band (ns := ns) hb hm8 hm hlift ht hcount (β := 1) (by norm_num)
  have hcu2 := cmp_cu_band (ns := ns) hb hm8 hm hlift ht hcount (β := 2) (by norm_num)
  have hbd2 := cmp_cols_le (ns := ns) (M := M) hb hm8 ht (j := 2) (Or.inl rfl) B2 (fun a ha => by
    simp only [hB2, mem_insert, mem_singleton] at ha; omega)
  have hbd3 := cmp_cols_le (ns := ns) (M := M) hb hm8 ht (j := 3) (Or.inr rfl) B3 (fun a ha => by
    simp only [hB3, mem_union, mem_insert, mem_singleton] at ha; omega)
  have hc2 : (B2.card : ℚ) ≤ 7 := by exact_mod_cast cmp_card_le7 _ _ _ _ _ _ _
  have hc3 : (B3.card : ℚ) ≤ 12 := by
    have : B3.card ≤ 12 := by
      rw [hB3]
      refine (card_union_le _ _).trans ?_
      have := cmp_card_le3 0 1 2
      have h2 := (card_union_le {m, m + 1, m + 2} ({2 * m, 2 * m + 1, 2 * m + 2} ∪ {3 * m, 3 * m + 1, 3 * m + 2}))
      have h3 := card_union_le ({2 * m, 2 * m + 1, 2 * m + 2} : Finset ℕ) {3 * m, 3 * m + 1, 3 * m + 2}
      have := cmp_card_le3 m (m + 1) (m + 2)
      have := cmp_card_le3 (2 * m) (2 * m + 1) (2 * m + 2)
      have := cmp_card_le3 (3 * m) (3 * m + 1) (3 * m + 2)
      omega
    exact_mod_cast this
  calc ∑ c ∈ range b, |Fcnt ns b m M t c - Fid b m t c|
      ≤ ∑ c ∈ range b, (|∑ i ∈ Ico 2 m, Gam (m := m) ns M 2 (0 + i) t c - m * Sid b t c|
          + |∑ i ∈ Ico 2 (m - 1), Gam (m := m) ns M 2 (m + i) t c - m * Sid b t c|
          + |∑ a ∈ B2, Gam (m := m) ns M 2 a t c|
          + |∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (0 * m + i) t c - m * uk b (kpr 0) c|
          + |∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (1 * m + i) t c - m * uk b (kpr 1) c|
          + |∑ i ∈ Ico 3 m, Gam (m := m) ns M 3 (2 * m + i) t c - m * uk b (kpr 2) c|
          + |∑ a ∈ B3, Gam (m := m) ns M 3 a t c|) :=
        sum_le_sum fun c _ => by rw [hF c]; exact cmp_abs7 _ _ _ _ _ _ _
    _ ≤ 3 * ((b : ℚ) - 1) ^ 2 + 3 * b * η * m := by
        simp only [sum_add_distrib]
        have hb' : (20 : ℚ) ≤ b := by exact_mod_cast hb
        nlinarith


end Conj5
