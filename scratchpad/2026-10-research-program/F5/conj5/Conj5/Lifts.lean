import Conj5.Compare

/-!
# The choice of lifts (BLUEPRINT-F5 §4.13, module `Lifts`; PROOF Lemma 7.4, via F5-D5)

The lifts are parametrised by their differences `Δ_i ∈ [0, 4p)` (independent coordinates), the second moment is an
exact identity of finite sums, and "some `Δ` has `Σ_τ (X_τ − X̄_τ)² < (ηm)²`" replaces Chebyshev + union bound.
No measure theory.
-/

namespace Conj5

open Finset

variable {b : ℕ}

/-- **the averaging lemma** (finite pigeonhole on a sum of squares) -/
theorem exists_small_of_sum_sq {Ω T : Type*} [Fintype Ω] [Nonempty Ω] (X : T → Ω → ℚ) (s : Finset T)
    (B ε : ℚ) (hε : 0 < ε) (hsum : ∑ ω, ∑ τ ∈ s, X τ ω ^ 2 ≤ Fintype.card Ω * B) (hB : B < ε ^ 2) :
    ∃ ω, ∀ τ ∈ s, |X τ ω| < ε := by
  by_contra hcon
  push_neg at hcon
  have h1 : ∀ ω, ε ^ 2 ≤ ∑ τ ∈ s, X τ ω ^ 2 := by
    intro ω
    obtain ⟨τ, hτ, hle⟩ := hcon ω
    have h2 : ε ^ 2 ≤ |X τ ω| ^ 2 := pow_le_pow_left₀ hε.le hle 2
    rw [sq_abs] at h2
    exact h2.trans (Finset.single_le_sum (f := fun τ => X τ ω ^ 2) (fun i _ => sq_nonneg _) hτ)
  have h3 : ∑ _ω : Ω, ε ^ 2 ≤ ∑ ω, ∑ τ ∈ s, X τ ω ^ 2 := Finset.sum_le_sum (fun ω _ => h1 ω)
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at h3
  have hc : (0 : ℚ) < Fintype.card Ω := by exact_mod_cast Fintype.card_pos
  have : (Fintype.card Ω : ℚ) * ε ^ 2 ≤ Fintype.card Ω * B := h3.trans hsum
  have : ε ^ 2 ≤ B := le_of_mul_le_mul_left this hc
  linarith

/-! ### Auxiliary lemmas (leg STRINGS), namespace `Conj5.Lifts` -/

namespace Lifts

/-- the sum over `Fin m → Fin N` of a product of two coordinates is a product of coordinate sums -/
theorem sum_pi_two {N m : ℕ} (g h : Fin N → ℚ) (i i' : Fin m) :
    ∑ Δ : Fin m → Fin N, g (Δ i) * h (Δ i')
      = ∏ k : Fin m, ∑ a : Fin N, (if k = i then g a else 1) * (if k = i' then h a else 1) := by
  classical
  rw [Fintype.prod_sum]
  refine Finset.sum_congr rfl (fun Δ _ => ?_)
  rw [Finset.prod_mul_distrib, Finset.prod_ite_eq', Finset.prod_ite_eq']
  simp

end Lifts

/-- **the second moment of a sum of independent coordinates** (exact) -/
theorem sum_sq_indep {N m : ℕ} (hN : 1 ≤ N) (f : ℕ → Fin N → ℚ) (hf : ∀ i < m, ∑ a, f i a = 0) :
    ∑ Δ : Fin m → Fin N, (∑ i : Fin m, f i (Δ i)) ^ 2
      = (N : ℚ) ^ (m - 1) * ∑ i ∈ range m, ∑ a, f i a ^ 2 := by
  classical
  have hcross : ∀ i i' : Fin m, ∑ Δ : Fin m → Fin N, f i (Δ i) * f i' (Δ i')
      = if i = i' then (N : ℚ) ^ (m - 1) * ∑ a, f i a ^ 2 else 0 := by
    intro i i'
    rw [Lifts.sum_pi_two]
    split_ifs with hii
    · subst hii
      rw [Fintype.prod_eq_mul_prod_compl i]
      have h1 : ∀ k ∈ ({i}ᶜ : Finset (Fin m)),
          ∑ a : Fin N, (if k = i then f i a else 1) * (if k = i then f i a else 1) = (N : ℚ) := by
        intro k hk
        have : k ≠ i := by simpa using hk
        simp [this]
      rw [Finset.prod_congr rfl h1, Finset.prod_const, Finset.card_compl, Finset.card_singleton,
        Fintype.card_fin]
      simp only [↓reduceIte, sq]
      ring
    · apply Finset.prod_eq_zero (Finset.mem_univ i)
      simp only [↓reduceIte, hii, mul_one]
      exact hf i i.isLt
  calc ∑ Δ : Fin m → Fin N, (∑ i : Fin m, f i (Δ i)) ^ 2
      = ∑ Δ : Fin m → Fin N, ∑ i : Fin m, ∑ i' : Fin m, f i (Δ i) * f i' (Δ i') := by
        simp_rw [sq, Finset.sum_mul_sum]
    _ = ∑ i : Fin m, ∑ i' : Fin m, ∑ Δ : Fin m → Fin N, f i (Δ i) * f i' (Δ i') := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl (fun i _ => ?_)
        rw [Finset.sum_comm]
    _ = ∑ i : Fin m, (N : ℚ) ^ (m - 1) * ∑ a, f i a ^ 2 := by
        refine Finset.sum_congr rfl (fun i _ => ?_)
        simp_rw [hcross]
        simp
    _ = (N : ℚ) ^ (m - 1) * ∑ i ∈ range m, ∑ a, f i a ^ 2 := by
        rw [← Finset.mul_sum, Fin.sum_univ_eq_sum_range (fun i => ∑ a, f i a ^ 2)]

/-- lifts from differences: `L_0 = 0`, `L_i ≡ L_{i−1} − Δ_i (mod 4p)` -/
def liftOf (b : ℕ) (Δ : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | i + 1 => (liftOf b Δ i + 4 * (b - 1) - Δ (i + 1) % (4 * (b - 1))) % (4 * (b - 1))

theorem liftOf_lt {b : ℕ} (hb : 3 ≤ b) (Δ : ℕ → ℕ) (i : ℕ) : liftOf b Δ i < 4 * (b - 1) := by
  cases i with
  | zero => simp [liftOf]; omega
  | succ i => exact Nat.mod_lt _ (by omega)

theorem liftOf_diff {b : ℕ} (hb : 3 ≤ b) (Δ : ℕ → ℕ) {i : ℕ} (hi : 1 ≤ i) :
    (liftOf b Δ (i - 1) + 4 * (b - 1) - liftOf b Δ i) % (4 * (b - 1)) = Δ i % (4 * (b - 1)) := by
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
  rw [Nat.add_sub_cancel]
  have hx := liftOf_lt hb Δ j
  have hN : 0 < 4 * (b - 1) := by omega
  have hd := Nat.mod_lt (Δ (j + 1)) hN
  show (liftOf b Δ j + 4 * (b - 1)
      - (liftOf b Δ j + 4 * (b - 1) - Δ (j + 1) % (4 * (b - 1))) % (4 * (b - 1))) % (4 * (b - 1))
    = Δ (j + 1) % (4 * (b - 1))
  generalize liftOf b Δ j = x at hx ⊢
  generalize Δ (j + 1) % (4 * (b - 1)) = d at hd ⊢
  generalize 4 * (b - 1) = N at hN hx hd ⊢
  by_cases hxd : d ≤ x
  · have h1 : (x + N - d) % N = x - d := by
      rw [show x + N - d = (x - d) + N by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
    rw [h1, show x + N - (x - d) = d + N by omega, Nat.add_mod_right, Nat.mod_eq_of_lt hd]
  · have h1 : (x + N - d) % N = x + N - d := Nat.mod_eq_of_lt (by omega)
    rw [h1, show x + N - (x + N - d) = d by omega, Nat.mod_eq_of_lt hd]


/-! ### Auxiliary lemmas for `lifts_exist` (leg STRINGS), namespace `Conj5.Lifts` -/

namespace Lifts

theorem kpr_cases (β : ℕ) : kpr β = 1 ∨ kpr β = 2 := by
  unfold kpr; split_ifs <;> simp

/-- `cst` with lifts `L` is `cst` without lifts plus `p L_i` -/
theorem cst_macroOf_L {b : ℕ} (a : Strs) (L : ℕ → ℕ) (Hc i l : ℕ) :
    cst (macroOf b a L Hc) i l = cst (macroOf b a 0 Hc) i l + ((b : ℤ) - 1) * L i := by
  simp only [cst, macroOf, Pi.zero_apply, Nat.cast_zero, mul_zero, add_zero]
  ring

/-- the cube residues `δ_i` do not depend on the lifts -/
theorem delta_macroOf_L {b : ℕ} (a : Strs) (L : ℕ → ℕ) (Hc i l : ℕ) :
    delta (macroOf b a L Hc) i l = delta (macroOf b a 0 Hc) i l := by
  unfold delta
  rw [cst_macroOf_L, cst_macroOf_L (L := L)]
  congr 1
  rw [show cst (macroOf b a 0 Hc) (i - 1) l + ((b : ℤ) - 1) * (L (i - 1) : ℤ)
      - (cst (macroOf b a 0 Hc) i l + ((b : ℤ) - 1) * (L i : ℤ))
      = cst (macroOf b a 0 Hc) (i - 1) l - cst (macroOf b a 0 Hc) i l
        + ((b : ℤ) - 1) * ((L (i - 1) : ℤ) - L i) by ring, Int.add_mul_emod_self_left]

/-- on a coset off `p ∣ δ` the period vector does not depend on the sign -/
theorem perVec_Kset_sign {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hδ : ¬ (b - 1) ∣ δ)
    (hξ : ξ ∈ Kset b k' δ) (P : ℕ) (neg : Bool) (c : ℕ) :
    perVec b (dd b ^ 2) P ξ neg c = perVec b (dd b ^ 2) P ξ false c := by
  unfold perVec
  congr 1
  apply Finset.filter_congr
  intro r _
  have h := ne_zero_of_mem_Kset hb hk hδ (pow_mul_mem_Kset hb hk hξ r)
  simp only [gdig, h, ↓reduceIte]

theorem upF_lt {ns : ℕ} (b m : ℕ) (hb : 3 ≤ b) (M : Macro b) (j : ℕ) (μ : Var b ns →₀ ℕ) :
    upF b m M j μ < dd b ^ j := by
  have hd : (0 : ℤ) < (dd b : ℤ) ^ j := by
    have := dd_pos hb; positivity
  unfold upF
  have h1 := Int.emod_lt_of_pos (∑ μ' ∈ (macroSet b ns m j).filter (fun μ' => flt μ μ'),
      ⌊(dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ'⌋) hd
  have h2 := Int.emod_nonneg (∑ μ' ∈ (macroSet b ns m j).filter (fun μ' => flt μ μ'),
      ⌊(dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ'⌋) hd.ne'
  rw [← Nat.cast_lt (α := ℤ), Int.toNat_of_nonneg h2]
  push_cast
  exact h1

/-- with `d ∣ upF` (Lemma 3.5 (b)) the cube's period vector is one of denominator `d²` -/
theorem piSl_cube {ns : ℕ} {b m : ℕ} (hb : 3 ≤ b) (M : Macro b) (μ : Var b ns →₀ ℕ)
    (hdvd : dd b ∣ upF b m M 3 μ) (c : ℕ) :
    piSl b m M 3 μ c = perVec b (dd b ^ 2) (PP b) (upF b m M 3 μ / dd b) (sgnTop b m M 3 μ) c := by
  unfold piSl
  have h1 : dd b ^ 3 = dd b * dd b ^ 2 := by ring
  conv_lhs => rw [h1, ← Nat.mul_div_cancel' hdvd]
  exact perVec_scale (dd_pos hb) _ _

theorem macroMono_Y {q ns j : ℕ} (a : ℕ) (f : Fin j → Option (Fin q)) :
    (macroMono (ns := ns) a f) .Y = a := by
  unfold macroMono
  rw [Finsupp.add_apply, Finsupp.single_eq_same, Finset.sum_apply',
    Finset.sum_eq_zero]
  · simp
  intro i _
  rcases h : f i with _ | l <;> simp [h]

theorem tsum_add_Y {b ns : ℕ} (μ : Var b ns →₀ ℕ) (n : ℕ) :
    tsum b (μ + Finsupp.single .Y n) = tsum b μ := by
  unfold tsum
  simp [Finsupp.single_apply]

theorem stateOf_add_Y {b ns : ℕ} (μ : Var b ns →₀ ℕ) (n : ℕ) :
    stateOf (μ + Finsupp.single .Y n) = stateOf μ := by
  unfold stateOf; rw [tsum_add_Y]

/-- a column-`0` macro monomial moved to a bulk cube column stays a macro monomial -/
theorem mem_macroSet_shift {b ns m : ℕ} {μ₀ : Var b ns →₀ ℕ} (hμ₀ : μ₀ ∈ macroSet b ns m 3)
    (hY : μ₀ .Y = 0) {n : ℕ} (hn : n < 3 * (m + 1)) :
    μ₀ + Finsupp.single .Y n ∈ macroSet b ns m 3 := by
  unfold macroSet at hμ₀ ⊢
  rw [Finset.mem_union, Finset.mem_singleton, Finset.mem_image] at hμ₀
  rcases hμ₀ with ⟨⟨a, f⟩, _, rfl⟩ | rfl
  · rw [macroMono_Y] at hY
    subst hY
    apply Finset.mem_union_left
    rw [Finset.mem_image]
    refine ⟨⟨n, f⟩, by simp [hn], ?_⟩
    simp only [macroMono, Finsupp.single_zero, zero_add]
    rw [add_comm]
  · simp at hY

theorem bulk_facts {m β i : ℕ} (hm : 8 ≤ m) (hβ : β ≤ 2) (hi : i ∈ Icc 3 (m - 1)) :
    (β * m + i) / m = β ∧ (β * m + i) % m = i ∧ BulkCu m (β * m + i) ∧ β * m + i < 3 * (m + 1) := by
  rw [Finset.mem_Icc] at hi
  have hlt : i < m := by omega
  have h1 : (β * m + i) / m = β := by
    rw [add_comm, Nat.add_mul_div_right _ _ (by omega), Nat.div_eq_of_lt hlt, zero_add]
  have h2 : (β * m + i) % m = i := by
    rw [add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hlt]
  refine ⟨h1, h2, ?_, ?_⟩
  · unfold BulkCu; rw [h1, h2]; omega
  · have : β * m ≤ 2 * m := Nat.mul_le_mul_right m hβ
    nlinarith

/-- the starting point `ξ⁰` (no lifts) lies in the coset -/
theorem xi0_mem {ns m : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m)
    {β : ℕ} (hβ : β ≤ 2) {μ₀ : Var b ns →₀ ℕ} (hμ₀ : μ₀ ∈ macroSet b ns m 3) (hY : μ₀ .Y = 0)
    {i : ℕ} (hi : i ∈ Icc 3 (m - 1)) (M : Macro b) :
    dd b ∣ upF b m M 3 (μ₀ + Finsupp.single .Y (β * m + i)) ∧
      upF b m M 3 (μ₀ + Finsupp.single .Y (β * m + i)) / dd b ∈ Kset b (kpr β) (delta M i (stateOf μ₀)) := by
  obtain ⟨h1, h2, h3, h4⟩ := bulk_facts hm hβ hi
  have hμ := mem_macroSet_shift hμ₀ hY h4
  have hYμ : (μ₀ + Finsupp.single (Var.Y : Var b ns) (β * m + i)) Var.Y = β * m + i := by
    rw [Finsupp.add_apply, hY, Finsupp.single_eq_same, zero_add]
  have := upF_cu (by omega) hm M hμ (by rw [hYμ]; exact h3)
  rw [hYμ, h1, h2, stateOf_add_Y] at this
  exact this

/-- **the term of `(Lift_η)`**: with lifts `L` whose difference at `i` is `e`, the bulk cube period vector is
the one of `ξ⁰ + 3k′p e` -/
theorem lift_term {ns m : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (a : Strs) (L : ℕ → ℕ) (Hc : ℕ)
    {β : ℕ} (hβ : β ≤ 2) {μ₀ : Var b ns →₀ ℕ} (hμ₀ : μ₀ ∈ macroSet b ns m 3) (hY : μ₀ .Y = 0)
    {i : ℕ} (hi : i ∈ Icc 3 (m - 1)) (hδ : ¬ (b - 1) ∣ delta (macroOf b a 0 Hc) i (stateOf μ₀))
    (hL : L i ≤ L (i - 1) + 4 * (b - 1))
    {e : ℕ} (he : (L (i - 1) + 4 * (b - 1) - L i) % (4 * (b - 1)) = e) (c : ℕ) :
    piSl b m (macroOf b a L Hc) 3 (μ₀ + Finsupp.single .Y (β * m + i)) c
      = perVec b (dd b ^ 2) (PP b)
          ((upF b m (macroOf b a 0 Hc) 3 (μ₀ + Finsupp.single .Y (β * m + i)) / dd b
            + 3 * kpr β * (b - 1) * e) % dd b ^ 2) false c := by
  obtain ⟨h1, h2, h3, h4⟩ := bulk_facts hm hβ hi
  have hμ := mem_macroSet_shift hμ₀ hY h4
  have hYμ : (μ₀ + Finsupp.single (Var.Y : Var b ns) (β * m + i)) Var.Y = β * m + i := by
    rw [Finsupp.add_apply, hY, Finsupp.single_eq_same, zero_add]
  obtain ⟨hdvd, hK⟩ := xi0_mem hb hm hβ hμ₀ hY hi (macroOf b a L Hc)
  rw [delta_macroOf_L] at hK
  rw [piSl_cube (by omega) _ _ hdvd, perVec_Kset_sign (by omega) (kpr_cases β) hδ hK]
  have hlt : upF b m (macroOf b a L Hc) 3 (μ₀ + Finsupp.single .Y (β * m + i)) / dd b < dd b ^ 2 := by
    have := upF_lt (ns := ns) b m (by omega) (macroOf b a L Hc) 3 (μ₀ + Finsupp.single .Y (β * m + i))
    have hd := dd_pos (b := b) (by omega)
    rw [Nat.div_lt_iff_lt_mul (by omega)]
    calc _ < dd b ^ 3 := this
      _ = dd b ^ 2 * dd b := by ring
  have hlift := upF_lift (by omega) hm a L Hc hμ (by rw [hYμ]; exact h3) (by rw [hYμ, h2]; exact hL)
  rw [hYμ, h1, h2, he, Nat.mod_eq_of_lt hlt] at hlift
  rw [hlift]

/-- the family of centred terms, indexed by the triple `τ = (β, μ₀, c)` and the column `i`, as a function of the
lift difference `e` -/
noncomputable def phi (b ns m : ℕ) (a : Strs) (Hc : ℕ) (τ : ℕ × (Var b ns →₀ ℕ) × ℕ) (i e : ℕ) : ℚ :=
  if i ∈ (Icc 3 (m - 1)).filter (fun i => ¬ (b - 1) ∣ delta (macroOf b a 0 Hc) i (stateOf τ.2.1)) then
    (perVec b (dd b ^ 2) (PP b) ((upF b m (macroOf b a 0 Hc) 3 (τ.2.1 + Finsupp.single .Y (τ.1 * m + i)) / dd b
        + 3 * kpr τ.1 * (b - 1) * e) % dd b ^ 2) false τ.2.2 : ℚ) / PP b
      - omg b (kpr τ.1) (delta (macroOf b a 0 Hc) i (stateOf τ.2.1)) τ.2.2
  else 0

theorem perVec_le (b D P f : ℕ) (neg : Bool) (c : ℕ) : perVec b D P f neg c ≤ P := by
  unfold perVec
  exact (Finset.card_filter_le _ _).trans (by simp)

/-- the centred terms have mean zero and second moment at most `N/4` over a full period of lift differences -/
theorem phi_moments {ns m : ℕ} (hb : 20 ≤ b) (hm : 8 ≤ m) (a : Strs) (Hc : ℕ)
    {τ : ℕ × (Var b ns →₀ ℕ) × ℕ} (hβ : τ.1 ≤ 2) (hμ₀ : τ.2.1 ∈ macroSet b ns m 3) (hY : τ.2.1 .Y = 0) (i : ℕ) :
    ∑ e ∈ range (4 * (b - 1)), phi b ns m a Hc τ i e = 0 ∧
      ∑ e ∈ range (4 * (b - 1)), phi b ns m a Hc τ i e ^ 2 ≤ (4 * ((b : ℚ) - 1)) / 4 := by
  unfold phi
  split_ifs with hi
  · rw [Finset.mem_filter] at hi
    have hK := (xi0_mem hb hm hβ hμ₀ hY hi.1 (macroOf b a 0 Hc)).2
    have havg := lift_average (by omega) (kpr_cases τ.1) hi.2 hK false τ.2.2
    set ξ := upF b m (macroOf b a 0 Hc) 3 (τ.2.1 + Finsupp.single .Y (τ.1 * m + i)) / dd b
    set μ := omg b (kpr τ.1) (delta (macroOf b a 0 Hc) i (stateOf τ.2.1)) τ.2.2
    set y : ℕ → ℚ := fun e => (perVec b (dd b ^ 2) (PP b) ((ξ + 3 * kpr τ.1 * (b - 1) * e) % dd b ^ 2) false τ.2.2
      : ℚ) / PP b with hy
    have hP : (0 : ℚ) < PP b := by
      have := dd_pos (b := b) (by omega); unfold PP; positivity
    have hy01 : ∀ e, 0 ≤ y e ∧ y e ≤ 1 := by
      intro e
      refine ⟨by positivity, ?_⟩
      rw [hy, div_le_one hP]
      exact_mod_cast perVec_le _ _ _ _ _ _
    have hN : ((range (4 * (b - 1))).card : ℚ) = 4 * ((b : ℚ) - 1) := by
      rw [card_range]; push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
    have hsum : ∑ e ∈ range (4 * (b - 1)), y e = 4 * ((b : ℚ) - 1) * μ := by
      rw [hy, ← Finset.sum_div, havg]; field_simp
    have hμ01 : 0 ≤ μ ∧ μ ≤ 1 := by
      have hpos : (0 : ℚ) < 4 * ((b : ℚ) - 1) := by
        have : (20 : ℚ) ≤ b := by exact_mod_cast hb
        linarith
      constructor
      · have : 0 ≤ ∑ e ∈ range (4 * (b - 1)), y e := Finset.sum_nonneg (fun e _ => (hy01 e).1)
        nlinarith
      · have : ∑ e ∈ range (4 * (b - 1)), y e ≤ ∑ e ∈ range (4 * (b - 1)), (1 : ℚ) :=
          Finset.sum_le_sum (fun e _ => (hy01 e).2)
        rw [Finset.sum_const, nsmul_eq_mul, mul_one, hN] at this
        nlinarith
    constructor
    · rw [Finset.sum_sub_distrib, hsum, Finset.sum_const, nsmul_eq_mul, hN]; ring
    · calc ∑ e ∈ range (4 * (b - 1)), (y e - μ) ^ 2
          ≤ ∑ e ∈ range (4 * (b - 1)), (y e - 2 * μ * y e + μ ^ 2) := by
            apply Finset.sum_le_sum
            intro e _
            have := hy01 e
            nlinarith
        _ = 4 * ((b : ℚ) - 1) * (μ - μ ^ 2) := by
            rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, hsum, Finset.sum_const,
              nsmul_eq_mul, hN]
            ring
        _ ≤ (4 * ((b : ℚ) - 1)) / 4 := by
            have hpos : (0 : ℚ) ≤ 4 * ((b : ℚ) - 1) := by
              have : (20 : ℚ) ≤ b := by exact_mod_cast hb
              linarith
            nlinarith [sq_nonneg (μ - 1 / 2)]
  · have : (20 : ℚ) ≤ b := by exact_mod_cast hb
    refine ⟨by simp, ?_⟩
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, Finset.sum_const_zero]
    linarith

/-- the macro monomials of column `0` of `n³` number at most `C(b+3, 3)` (multisets of three offsets or none) -/
theorem card_macroSet_Y0 {b ns m : ℕ} :
    ((macroSet b ns m 3).filter (fun μ : Var b ns →₀ ℕ => μ .Y = 0)).card ≤ (b + 3).choose 3 := by
  classical
  let hZ : Option (Fin b) → (Var b ns →₀ ℕ) := fun o => match o with
    | none => 0
    | some l => Finsupp.single (Var.Z l) 1
  let g : Sym (Option (Fin b)) 3 → (Var b ns →₀ ℕ) := fun s =>
    ((s : Multiset (Option (Fin b))).map hZ).sum
  have hsub : (macroSet b ns m 3).filter (fun μ : Var b ns →₀ ℕ => μ .Y = 0) ⊆ (univ : Finset (Sym (Option (Fin b)) 3)).image g := by
    intro μ hμ
    rw [Finset.mem_filter] at hμ
    obtain ⟨hμ, hY⟩ := hμ
    unfold macroSet at hμ
    rw [Finset.mem_union, Finset.mem_singleton, Finset.mem_image] at hμ
    rcases hμ with ⟨⟨a, f⟩, _, rfl⟩ | rfl
    · rw [macroMono_Y] at hY
      subst hY
      rw [Finset.mem_image]
      refine ⟨⟨Multiset.map f univ.val, by simp⟩, Finset.mem_univ _, ?_⟩
      simp only [g, Sym.coe_mk, Multiset.map_map]
      simp only [macroMono, Finsupp.single_zero, zero_add]
      rw [Finset.sum_eq_multiset_sum]
      rfl
    · simp at hY
  calc _ ≤ ((univ : Finset (Sym (Option (Fin b)) 3)).image g).card := card_le_card hsub
    _ ≤ (univ : Finset (Sym (Option (Fin b)) 3)).card := card_image_le
    _ = (b + 3).choose 3 := by rw [card_univ, Sym.card_sym_eq_choose]; simp

end Lifts

/-- **Lemma 7.4**: if `m > 3b·C(b+3, 3)/η²` there are lifts satisfying `(Lift_η)` -/
theorem lifts_exist {ns M₀ m : ℕ} (hb : 20 ≤ b) (hm : m = 2 * (b - 2) * M₀) (hm8 : 8 ≤ m) (Hc : ℕ)
    (η : ℚ) (hη : 0 < η) (hmη : 3 * b * ((b + 3).choose 3 : ℚ) < η ^ 2 * m) :
    ∃ L : ℕ → ℕ, (∀ i, L i < 4 * (b - 1)) ∧ LiftOk ns b m (macroOf b (designStrs b M₀) L Hc) η := by
  classical
  obtain ⟨N, hNdef⟩ : ∃ N, N = 4 * (b - 1) := ⟨_, rfl⟩
  have hN : 0 < N := by omega
  have hNq : (N : ℚ) = 4 * ((b : ℚ) - 1) := by
    rw [hNdef]; push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
  have hm0 : 0 < m := by omega
  have hm' : (0 : ℚ) < m := by exact_mod_cast hm0
  set a := designStrs b M₀ with ha
  let s : Finset (ℕ × (Var b ns →₀ ℕ) × ℕ) :=
    range 3 ×ˢ (((macroSet b ns m 3).filter (fun μ : Var b ns →₀ ℕ => μ .Y = 0)) ×ˢ range b)
  let X : (ℕ × (Var b ns →₀ ℕ) × ℕ) → (Fin m → Fin N) → ℚ :=
    fun τ Δ => ∑ i : Fin m, Lifts.phi b ns m a Hc τ i (Δ i)
  have : Nonempty (Fin m → Fin N) := ⟨fun _ => ⟨0, hN⟩⟩
  have hX : ∀ τ ∈ s, ∑ Δ : Fin m → Fin N, X τ Δ ^ 2 ≤ (N : ℚ) ^ m * (m / 4) := by
    intro τ hτ
    simp only [s, Finset.mem_product, Finset.mem_range, Finset.mem_filter] at hτ
    obtain ⟨hβ, ⟨hμ₀, hY⟩, _⟩ := hτ
    have hmom : ∀ i, ∑ e ∈ range N, Lifts.phi b ns m a Hc τ i e = 0 ∧
        ∑ e ∈ range N, Lifts.phi b ns m a Hc τ i e ^ 2 ≤ (N : ℚ) / 4 := by
      intro i
      have h := Lifts.phi_moments (ns := ns) hb hm8 a Hc (τ := τ) (by omega) hμ₀ hY i
      rw [← hNdef] at h
      rw [hNq]
      exact h
    have hind := sum_sq_indep (N := N) (m := m) (by omega) (fun i a' => Lifts.phi b ns m a Hc τ i a') (by
      intro i _
      rw [Fin.sum_univ_eq_sum_range (fun e => Lifts.phi b ns m a Hc τ i e)]
      exact (hmom i).1)
    simp only [X]
    rw [hind]
    have h2 : ∀ i ∈ range m, ∑ a' : Fin N, Lifts.phi b ns m a Hc τ i a' ^ 2 ≤ (N : ℚ) / 4 := by
      intro i _
      rw [Fin.sum_univ_eq_sum_range (fun e => Lifts.phi b ns m a Hc τ i e ^ 2)]
      exact (hmom i).2
    have hN0 : (0 : ℚ) ≤ (N : ℚ) ^ (m - 1) := by positivity
    calc (N : ℚ) ^ (m - 1) * ∑ i ∈ range m, ∑ a' : Fin N, Lifts.phi b ns m a Hc τ i a' ^ 2
        ≤ (N : ℚ) ^ (m - 1) * ∑ i ∈ range m, (N : ℚ) / 4 :=
          mul_le_mul_of_nonneg_left (Finset.sum_le_sum h2) hN0
      _ = (N : ℚ) ^ m * (m / 4) := by
          rw [Finset.sum_const, card_range, nsmul_eq_mul]
          have : (N : ℚ) ^ m = (N : ℚ) ^ (m - 1) * N := by
            rw [← pow_succ]; congr 1; omega
          rw [this]; ring
  have hcardΩ : (Fintype.card (Fin m → Fin N) : ℚ) = (N : ℚ) ^ m := by
    rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_fin]; push_cast; ring
  have hs : (s.card : ℚ) ≤ 3 * ((b + 3).choose 3 : ℚ) * b := by
    have h1 := Lifts.card_macroSet_Y0 (b := b) (ns := ns) (m := m)
    have : s.card ≤ 3 * ((b + 3).choose 3) * b := by
      simp only [s, Finset.card_product, card_range]
      rw [mul_assoc]
      exact Nat.mul_le_mul_left 3 (Nat.mul_le_mul_right b h1)
    exact_mod_cast this
  have hsum : ∑ Δ : Fin m → Fin N, ∑ τ ∈ s, X τ Δ ^ 2
      ≤ Fintype.card (Fin m → Fin N) * ((s.card : ℚ) * (m / 4)) := by
    rw [Finset.sum_comm, hcardΩ]
    calc ∑ τ ∈ s, ∑ Δ : Fin m → Fin N, X τ Δ ^ 2 ≤ ∑ τ ∈ s, (N : ℚ) ^ m * (m / 4) := Finset.sum_le_sum hX
      _ = (N : ℚ) ^ m * ((s.card : ℚ) * (m / 4)) := by rw [Finset.sum_const, nsmul_eq_mul]; ring
  have hB : (s.card : ℚ) * (m / 4) < (η * m) ^ 2 := by
    have hC : (0 : ℚ) ≤ (m : ℚ) / 4 := by positivity
    calc (s.card : ℚ) * (m / 4) ≤ 3 * ((b + 3).choose 3 : ℚ) * b * (m / 4) := mul_le_mul_of_nonneg_right hs hC
      _ < η ^ 2 * m * (m / 4) := by
          apply mul_lt_mul_of_pos_right _ (by positivity)
          linarith
      _ ≤ (η * m) ^ 2 := by nlinarith [mul_nonneg (sq_nonneg η) (sq_nonneg (m : ℚ))]
  obtain ⟨Δ, hΔ⟩ := exists_small_of_sum_sq X s _ (η * m) (by positivity) hsum hB
  let Δ' : ℕ → ℕ := fun i => if h : i < m then (Δ ⟨i, h⟩ : ℕ) else 0
  refine ⟨liftOf b Δ', fun i => liftOf_lt (by omega) Δ' i, ?_⟩
  intro β hβ μ₀ hμ₀ hY c hc
  have hτ : (β, μ₀, c) ∈ s := by
    simp only [s, Finset.mem_product, Finset.mem_range, Finset.mem_filter]
    exact ⟨by omega, ⟨hμ₀, hY⟩, hc⟩
  refine le_of_lt (lt_of_eq_of_lt ?_ (hΔ _ hτ))
  congr 1
  simp only [X]
  rw [show (∑ i : Fin m, Lifts.phi b ns m a Hc (β, μ₀, c) (i : ℕ) (Δ i : ℕ))
      = ∑ i : Fin m, Lifts.phi b ns m a Hc (β, μ₀, c) (i : ℕ) (Δ' i) from
        Finset.sum_congr rfl (fun i _ => by simp [Δ', i.isLt]),
    Fin.sum_univ_eq_sum_range (fun i => Lifts.phi b ns m a Hc (β, μ₀, c) i (Δ' i))]
  unfold Lifts.phi
  rw [Finset.sum_ite_mem, Finset.inter_eq_right.mpr (by
    intro i hi
    simp only [Finset.mem_filter, Finset.mem_Icc] at hi
    rw [Finset.mem_range]; omega)]
  simp only [Lifts.delta_macroOf_L (L := liftOf b Δ')]
  refine Finset.sum_congr rfl (fun i hi => ?_)
  have hi' := hi
  rw [Finset.mem_filter] at hi'
  have him : i < m := by have := Finset.mem_Icc.mp hi'.1; omega
  have hΔlt : Δ' i < 4 * (b - 1) := by
    simp only [Δ', him, ↓reduceDIte]; rw [← hNdef]; exact (Δ ⟨i, him⟩).isLt
  have he : (liftOf b Δ' (i - 1) + 4 * (b - 1) - liftOf b Δ' i) % (4 * (b - 1)) = Δ' i := by
    rw [liftOf_diff (by omega) Δ' (by have := Finset.mem_Icc.mp hi'.1; omega), Nat.mod_eq_of_lt hΔlt]
  rw [Lifts.lift_term hb hm8 a (liftOf b Δ') Hc hβ hμ₀ hY hi'.1 hi'.2
    (by have := liftOf_lt (b := b) (by omega) Δ' i; omega) he c]

/-- Lemma 7.4 for `b − 1` prime: no lifts are needed (orbit identity); not used by `conj5` (b − 1 composite
occurs), kept as the first deliverable's statement -/
theorem lifts_prime {ns M₀ m : ℕ} (hb : 20 ≤ b) (hp : (b - 1).Prime) (hm : m = 2 * (b - 2) * M₀) (hm8 : 8 ≤ m)
    (Hc : ℕ) : LiftOk ns b m (macroOf b (designStrs b M₀) (fun _ => 0) Hc) 0 := by
  intro β hβ μ₀ hμ₀ hY c _
  have hP : (PP b : ℚ) ≠ 0 := by
    have := dd_pos (b := b) (by omega); unfold PP; positivity
  have hzero : ∀ i ∈ (Icc 3 (m - 1)).filter
      (fun i => ¬ (b - 1) ∣ delta (macroOf b (designStrs b M₀) (fun _ => 0) Hc) i (stateOf μ₀)),
      ((piSl b m (macroOf b (designStrs b M₀) (fun _ => 0) Hc) 3 (μ₀ + Finsupp.single .Y (β * m + i)) c : ℚ)
          / PP b
        - omg b (kpr β) (delta (macroOf b (designStrs b M₀) (fun _ => 0) Hc) i (stateOf μ₀)) c) = 0 := by
    intro i hi
    rw [Finset.mem_filter] at hi
    obtain ⟨hdvd, hK⟩ := Lifts.xi0_mem hb hm8 hβ hμ₀ hY hi.1 (macroOf b (designStrs b M₀) (fun _ => 0) Hc)
    rw [Lifts.piSl_cube (by omega) _ _ hdvd, orbit_identity (by omega) hp (Lifts.kpr_cases β) hi.2 hK _ c]
    field_simp
    ring
  rw [Finset.sum_eq_zero hzero]
  simp

end Conj5
