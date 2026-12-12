import WeylTop
import DigitSumCore.Dist

/-!
# `Conj6.ExpSum`: exponential sums with rational coefficients (BLUEPRINT-6 §4 D2, §5.6; replaces PROOF §3)

Milestone S1. Proved at S0 (copied from `scratch-6/Scratch6/{Defs2,Try1,Try2}.lean`): `int_of_dist_lt`,
`weyl3_eq`, `weyl2_eq`, `inv3`, `inv2`, `es_stage1`. Proved at S1: `sum_classes`, `exists_class`,
`es_stage2`, `es_stage3`, `es_chain`, with the helpers `mem_class`, `phase_quad`, `stage2_arith`,
`phase_lin` (the integer-valued differences of the phase on a residue class, and the stage-2 arithmetic
with the constants as atoms). The constants `2 ^ 80`, `2 ^ 68`, … are kept literal,
with `set_option linter.constructorNameAsVariable false in` and `set_option maxRecDepth 20000 in` before
each theorem that mentions them in ℝ (blueprint §5, conventions; Appendix A).
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

/-- membership in the class `r` of `range X` modulo `Q` (helper) -/
theorem mem_class (X Q r y : ℕ) (hQ : 0 < Q) (hr : r < Q) :
    y < (X + Q - 1 - r) / Q ↔ Q * y + r < X := by
  rw [← Nat.add_one_le_iff, Nat.le_div_iff_mul_le hQ]
  have : (y + 1) * Q = Q * y + Q := by ring
  rw [this]; omega

theorem sum_classes (F : ℕ → ℂ) (X Q : ℕ) (hQ : 0 < Q) :
    ∑ x ∈ range X, F x = ∑ r ∈ range Q, ∑ y ∈ range ((X + Q - 1 - r) / Q), F (Q * y + r) := by
  rw [← Finset.sum_fiberwise_of_maps_to (s := range X) (t := range Q) (g := fun x => x % Q)
    (fun x _ => Finset.mem_range.2 (Nat.mod_lt x hQ))]
  refine Finset.sum_congr rfl (fun r hr => ?_)
  have hr' := Finset.mem_range.1 hr
  have hmod : ∀ y, (Q * y + r) % Q = r := fun y => by
    rw [Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hr']
  have hdiv : ∀ y, (Q * y + r) / Q = y := fun y => by
    rw [Nat.add_comm, Nat.add_mul_div_left r y hQ, Nat.div_eq_of_lt hr', Nat.zero_add]
  symm
  refine Finset.sum_nbij' (fun y => Q * y + r) (fun x => x / Q) ?_ ?_ ?_ ?_ ?_
  · intro y hy
    simp only [Finset.mem_range, Finset.mem_filter] at hy ⊢
    exact ⟨(mem_class X Q r y hQ hr').1 hy, hmod y⟩
  · intro x hx
    simp only [Finset.mem_range, Finset.mem_filter] at hx ⊢
    have h := Nat.div_add_mod x Q
    rw [mem_class X Q r _ hQ hr']
    omega
  · intro y hy
    exact hdiv y
  · intro x hx
    simp only [Finset.mem_range, Finset.mem_filter] at hx
    have h := Nat.div_add_mod x Q
    show Q * (x / Q) + r = x
    omega
  · intro y hy
    rfl

theorem exists_class (F : ℕ → ℂ) (X Q : ℕ) (hQ : 0 < Q) (hQX : Q ≤ X) (δ : ℝ) (hδ : 0 < δ)
    (hS : δ * X ≤ ‖∑ x ∈ range X, F x‖) :
    ∃ r < Q, ∃ Y : ℕ, 1 ≤ Y ∧ (X : ℝ) ≤ 2 * Q * Y ∧ δ * Y ≤ ‖∑ y ∈ range Y, F (Q * y + r)‖ := by
  by_contra hne
  push Not at hne
  have hY1 : ∀ r < Q, 1 ≤ (X + Q - 1 - r) / Q ∧ (X : ℝ) ≤ 2 * Q * (((X + Q - 1 - r) / Q : ℕ) : ℝ) := by
    intro r hr
    have hk1 : 1 ≤ X / Q := Nat.div_pos hQX hQ
    have hkY : X / Q ≤ (X + Q - 1 - r) / Q := Nat.div_le_div_right (by omega)
    refine ⟨le_trans hk1 hkY, ?_⟩
    have h := Nat.div_add_mod X Q
    have hm := Nat.mod_lt X hQ
    have hQk : Q ≤ Q * (X / Q) := Nat.le_mul_of_pos_right Q hk1
    have hQY : Q * (X / Q) ≤ Q * ((X + Q - 1 - r) / Q) := Nat.mul_le_mul_left Q hkY
    have hn : X ≤ 2 * Q * ((X + Q - 1 - r) / Q) := by
      have : 2 * Q * ((X + Q - 1 - r) / Q) = Q * ((X + Q - 1 - r) / Q) + Q * ((X + Q - 1 - r) / Q) := by
        ring
      omega
    exact_mod_cast hn
  have hsumY : ∑ r ∈ range Q, (((X + Q - 1 - r) / Q : ℕ) : ℝ) = X := by
    have h := sum_classes (fun _ => (1 : ℂ)) X Q hQ
    simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one] at h
    have h' : (X : ℂ) = (((∑ r ∈ range Q, (X + Q - 1 - r) / Q : ℕ)) : ℂ) := by
      rw [h]; push_cast; rfl
    have h'' : X = ∑ r ∈ range Q, (X + Q - 1 - r) / Q := by exact_mod_cast h'
    have h3 := congrArg (Nat.cast (R := ℝ)) h''
    push_cast at h3
    exact h3.symm
  rw [sum_classes F X Q hQ] at hS
  have hlt : ‖∑ r ∈ range Q, ∑ y ∈ range ((X + Q - 1 - r) / Q), F (Q * y + r)‖ < δ * X := calc
    _ ≤ ∑ r ∈ range Q, ‖∑ y ∈ range ((X + Q - 1 - r) / Q), F (Q * y + r)‖ := norm_sum_le _ _
    _ < ∑ r ∈ range Q, δ * (((X + Q - 1 - r) / Q : ℕ) : ℝ) :=
        Finset.sum_lt_sum_of_nonempty ⟨0, Finset.mem_range.2 hQ⟩ (fun r hr =>
          hne r (Finset.mem_range.1 hr) _ (hY1 r (Finset.mem_range.1 hr)).1
            (hY1 r (Finset.mem_range.1 hr)).2)
    _ = δ * X := by rw [← Finset.mul_sum, hsumY]
  linarith

theorem int_of_dist_lt (x : ℝ) (M : ℕ) (hM : 0 < M) (h : ∃ z : ℤ, x * M = z)
    (hd : distInt x < 1 / (M : ℝ)) : ∃ z : ℤ, x = z := by
  by_contra hnot
  exact absurd (DigitSum.distInt_rat_ge x M hM h hnot) (not_le.2 hd)

theorem weyl3_eq (γ : ℕ → ℝ) (X : ℕ) :
    weyl 3 γ X = ∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3) := by
  unfold weyl
  refine Finset.sum_congr rfl (fun m _ => ?_)
  congr 1
  simp [Finset.sum_range_succ]

theorem weyl2_eq (γ : ℕ → ℝ) (X : ℕ) :
    weyl 2 γ X = ∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2) := by
  unfold weyl
  refine Finset.sum_congr rfl (fun m _ => ?_)
  congr 1
  simp [Finset.sum_range_succ]

set_option linter.constructorNameAsVariable false in
/-- `WeylTop.invTop` at `d = 3` with the exponents `(31, 10, 74, 26)` -/
theorem inv3 (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (h : δ * M ≤ ‖weyl 3 γ M‖) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 31 * δ⁻¹ ^ 10 ∧
      distInt (Q * γ 3) ≤ 2 ^ 74 * δ⁻¹ ^ 26 * ((M : ℝ)⁻¹) ^ 3 := by
  have h3 := invTop 3 (by norm_num)
  have ht := expo_table
  have hA : expA 3 = 31 := by unfold expA; rw [ht.2.2.1]
  have hE : expE 3 = 10 := by unfold expE; rw [ht.2.2.1]
  have hC : expC 3 = 74 := by unfold expC; rw [ht.2.2.1]
  have hF : expF 3 = 26 := by unfold expF; rw [ht.2.2.1]
  rw [hA, hE, hC, hF] at h3
  exact h3 γ M hM δ hδ hδ1 h

set_option linter.constructorNameAsVariable false in
/-- `WeylTop.invTop` at `d = 2` with the exponents `(6, 2, 16, 6)` -/
theorem inv2 (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (h : δ * M ≤ ‖weyl 2 γ M‖) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 6 * δ⁻¹ ^ 2 ∧
      distInt (Q * γ 2) ≤ 2 ^ 16 * δ⁻¹ ^ 6 * ((M : ℝ)⁻¹) ^ 2 := by
  have h2 := invTop 2 (by norm_num)
  have ht := expo_table
  have hA : expA 2 = 6 := by unfold expA; rw [ht.2.1]
  have hE : expE 2 = 2 := by unfold expE; rw [ht.2.1]
  have hC : expC 2 = 16 := by unfold expC; rw [ht.2.1]
  have hF : expF 2 = 6 := by unfold expF; rw [ht.2.1]
  rw [hA, hE, hC, hF] at h2
  exact h2 γ M hM δ hδ hδ1 h

set_option linter.constructorNameAsVariable false in
set_option maxRecDepth 20000 in
/-- stage 1 of the chain: the cubic coefficient -/
theorem es_stage1 (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * X ≤ ‖∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)‖)
    (M₃ : ℕ) (hM₃ : 0 < M₃) (h3 : ∃ z : ℤ, γ 3 * M₃ = z)
    (hX3 : 2 ^ 80 * δ⁻¹ ^ 26 * M₃ < (X : ℝ) ^ 3) :
    ∃ Q₃ : ℕ, 1 ≤ Q₃ ∧ (Q₃ : ℝ) ≤ 2 ^ 31 * δ⁻¹ ^ 10 ∧ ∃ z : ℤ, (Q₃ : ℝ) * γ 3 = z := by
  have hM₃' : (0 : ℝ) < M₃ := by exact_mod_cast hM₃
  have hδi : (0 : ℝ) < δ⁻¹ := inv_pos.2 hδ
  have h0 : (0 : ℝ) ≤ 2 ^ 80 * δ⁻¹ ^ 26 * M₃ :=
    mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg hδi.le 26)) hM₃'.le
  have hXpos : (0 : ℝ) < (X : ℝ) ^ 3 := lt_of_le_of_lt h0 hX3
  have hX1 : 1 ≤ X := by
    rcases Nat.eq_zero_or_pos X with h0 | h0
    · rw [h0] at hXpos; norm_num at hXpos
    · exact h0
  rw [← weyl3_eq] at hS
  obtain ⟨Q, hQ1, hQle, hQd⟩ := inv3 γ X hX1 δ hδ hδ1 hS
  refine ⟨Q, hQ1, hQle, ?_⟩
  obtain ⟨z, hz⟩ := h3
  apply int_of_dist_lt (Q * γ 3) M₃ hM₃ ⟨Q * z, by push_cast; rw [← hz]; ring⟩
  refine lt_of_le_of_lt hQd ?_
  rw [lt_div_iff₀ hM₃', inv_pow (X : ℝ) 3]
  have key : (2 : ℝ) ^ 74 * δ⁻¹ ^ 26 * M₃ < (X : ℝ) ^ 3 := by
    refine lt_of_le_of_lt ?_ hX3
    have : (2 : ℝ) ^ 74 ≤ 2 ^ 80 := by norm_num
    have hp : (0 : ℝ) ≤ δ⁻¹ ^ 26 * M₃ := by positivity
    nlinarith
  calc (2 : ℝ) ^ 74 * δ⁻¹ ^ 26 * ((X : ℝ) ^ 3)⁻¹ * M₃
      = (2 ^ 74 * δ⁻¹ ^ 26 * M₃) * ((X : ℝ) ^ 3)⁻¹ := by ring
    _ < (X : ℝ) ^ 3 * ((X : ℝ) ^ 3)⁻¹ := mul_lt_mul_of_pos_right key (inv_pos.2 hXpos)
    _ = 1 := mul_inv_cancel₀ hXpos.ne'

/-- the phase on the class `r` modulo `Q₃`, when `Q₃` clears the cubic coefficient -/
theorem phase_quad (γ : ℕ → ℝ) (Q r y : ℕ) (w3 : ℤ) (h3 : (Q : ℝ) * γ 3 = w3) :
    ee (γ 0 + γ 1 * ((Q * y + r : ℕ) : ℝ) + γ 2 * ((Q * y + r : ℕ) : ℝ) ^ 2
        + γ 3 * ((Q * y + r : ℕ) : ℝ) ^ 3)
      = ee ((γ 0 + γ 1 * r + γ 2 * (r : ℝ) ^ 2 + γ 3 * (r : ℝ) ^ 3)
          + (2 * γ 2 * Q * r + γ 1 * Q) * y + ((Q : ℝ) ^ 2 * γ 2) * (y : ℝ) ^ 2) := by
  have e : γ 0 + γ 1 * ((Q * y + r : ℕ) : ℝ) + γ 2 * ((Q * y + r : ℕ) : ℝ) ^ 2
        + γ 3 * ((Q * y + r : ℕ) : ℝ) ^ 3
      = ((γ 0 + γ 1 * r + γ 2 * (r : ℝ) ^ 2 + γ 3 * (r : ℝ) ^ 3)
          + (2 * γ 2 * Q * r + γ 1 * Q) * y + ((Q : ℝ) ^ 2 * γ 2) * (y : ℝ) ^ 2)
        + ((w3 * (Q ^ 2 * y ^ 3 + 3 * Q * r * y ^ 2 + 3 * r ^ 2 * y) : ℤ) : ℝ) := by
    push_cast
    rw [← h3]
    ring
  rw [e, ee_add, ee_intCast, mul_one]

/-- the arithmetic of stage 2, with the constants as atoms -/
theorem stage2_arith (K P X Q M : ℝ) (hK : 1 ≤ K) (hQ : 1 ≤ Q) (hQP : Q ≤ P) (hM : 1 ≤ M)
    (hX : 0 ≤ X) (hX2 : K * (4 * P ^ 2) * M < X ^ 2) :
    Q < X ∧ ∀ Y : ℝ, X ≤ 2 * Q * Y → K * M < Y ^ 2 := by
  have hP : 0 < P := by linarith
  have h2 : Q ^ 2 ≤ P ^ 2 := pow_le_pow_left₀ (by linarith) hQP 2
  have hKM : 1 ≤ K * M := one_le_mul_of_one_le_of_one_le hK hM
  have hP2 : 0 < P ^ 2 := by positivity
  have e1 : K * (4 * P ^ 2) * M = 4 * P ^ 2 * (K * M) := by ring
  rw [e1] at hX2
  constructor
  · have : Q ^ 2 < X ^ 2 := by nlinarith
    exact lt_of_pow_lt_pow_left₀ 2 hX this
  · intro Y hXY
    have h1 : X ^ 2 ≤ (2 * Q * Y) ^ 2 := pow_le_pow_left₀ hX hXY 2
    have h3 : (2 * Q * Y) ^ 2 ≤ 4 * P ^ 2 * Y ^ 2 := by
      have := mul_le_mul_of_nonneg_right h2 (sq_nonneg Y)
      nlinarith
    have : 4 * P ^ 2 * (K * M) < 4 * P ^ 2 * Y ^ 2 := by linarith
    exact lt_of_mul_lt_mul_left this (by positivity)

set_option linter.constructorNameAsVariable false in
set_option maxRecDepth 20000 in
/-- stage 2 of the chain: the quadratic coefficient, for one `Q₃` that clears the cubic one -/
theorem es_stage2 (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * X ≤ ‖∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)‖)
    (Q₃ : ℕ) (hQ₃ : 1 ≤ Q₃) (hQ₃le : (Q₃ : ℝ) ≤ 2 ^ 31 * δ⁻¹ ^ 10) (hz : ∃ z : ℤ, (Q₃ : ℝ) * γ 3 = z)
    (M₂ : ℕ) (hM₂ : 0 < M₂) (h2 : ∃ z : ℤ, (Q₃ : ℝ) ^ 2 * γ 2 * M₂ = z)
    (hX2 : 2 ^ 80 * δ⁻¹ ^ 26 * M₂ < (X : ℝ) ^ 2) :
    ∃ Q' : ℕ, 1 ≤ Q' ∧ (Q' : ℝ) ≤ 2 ^ 6 * δ⁻¹ ^ 2 ∧
      ∃ z : ℤ, (Q' : ℝ) * ((Q₃ : ℝ) ^ 2 * γ 2) = z := by
  obtain ⟨w3, hw3⟩ := hz
  obtain ⟨w2, hw2⟩ := h2
  have hM₂' : (1 : ℝ) ≤ M₂ := by exact_mod_cast hM₂
  have hQ₃' : (1 : ℝ) ≤ Q₃ := by exact_mod_cast hQ₃
  have hδi1 : 1 ≤ δ⁻¹ := (one_le_inv₀ hδ).2 hδ1
  have hK : (1 : ℝ) ≤ 2 ^ 16 * δ⁻¹ ^ 6 :=
    one_le_mul_of_one_le_of_one_le (by norm_num) (one_le_pow₀ hδi1)
  have hid : (2 : ℝ) ^ 80 * δ⁻¹ ^ 26 = 2 ^ 16 * δ⁻¹ ^ 6 * (4 * (2 ^ 31 * δ⁻¹ ^ 10) ^ 2) := by ring
  rw [hid] at hX2
  have ha := stage2_arith _ _ _ _ _ hK hQ₃' hQ₃le hM₂' (Nat.cast_nonneg X) hX2
  have hQX : Q₃ ≤ X := by exact_mod_cast ha.1.le
  obtain ⟨r, hr, Y, hY1, hXY, hcls⟩ := exists_class
    (fun x : ℕ => ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)) X Q₃ hQ₃ hQX δ hδ hS
  simp only [phase_quad γ Q₃ r _ w3 hw3] at hcls
  set γ' : ℕ → ℝ := fun i => if i = 0 then γ 0 + γ 1 * r + γ 2 * (r : ℝ) ^ 2 + γ 3 * (r : ℝ) ^ 3
    else if i = 1 then 2 * γ 2 * Q₃ * r + γ 1 * Q₃ else (Q₃ : ℝ) ^ 2 * γ 2 with hγ'
  have hw : weyl 2 γ' Y = ∑ y ∈ range Y, ee ((γ 0 + γ 1 * r + γ 2 * (r : ℝ) ^ 2 + γ 3 * (r : ℝ) ^ 3)
          + (2 * γ 2 * Q₃ * r + γ 1 * Q₃) * y + ((Q₃ : ℝ) ^ 2 * γ 2) * (y : ℝ) ^ 2) := by
    rw [weyl2_eq]; simp [γ']
  rw [← hw] at hcls
  obtain ⟨Q', hQ'1, hQ'le, hQ'd⟩ := inv2 γ' Y hY1 δ hδ hδ1 hcls
  have hγ'2 : γ' 2 = (Q₃ : ℝ) ^ 2 * γ 2 := by simp [γ']
  rw [hγ'2] at hQ'd
  refine ⟨Q', hQ'1, hQ'le, ?_⟩
  apply int_of_dist_lt ((Q' : ℝ) * ((Q₃ : ℝ) ^ 2 * γ 2)) M₂ hM₂
    ⟨Q' * w2, by push_cast; rw [← hw2]; ring⟩
  have hKM := ha.2 _ hXY
  have hY2 : (0 : ℝ) < (Y : ℝ) ^ 2 := by
    have : (1 : ℝ) ≤ Y := by exact_mod_cast hY1
    positivity
  have hM₂p : (0 : ℝ) < M₂ := by linarith
  refine lt_of_le_of_lt hQ'd ?_
  rw [lt_div_iff₀ hM₂p]
  generalize (2 : ℝ) ^ 16 * δ⁻¹ ^ 6 = K at *
  calc K * ((Y : ℝ)⁻¹) ^ 2 * M₂ = (K * M₂) / (Y : ℝ) ^ 2 := by rw [inv_pow]; ring
    _ < 1 := (div_lt_one hY2).2 hKM

/-- the phase on the class `ρ` modulo `Q`, when `Q` clears the cubic and quadratic coefficients -/
theorem phase_lin (γ : ℕ → ℝ) (Q ρ z : ℕ) (w3 w2 : ℤ) (h3 : (Q : ℝ) * γ 3 = w3)
    (h2 : (Q : ℝ) * γ 2 = w2) :
    ee (γ 0 + γ 1 * ((Q * z + ρ : ℕ) : ℝ) + γ 2 * ((Q * z + ρ : ℕ) : ℝ) ^ 2
        + γ 3 * ((Q * z + ρ : ℕ) : ℝ) ^ 3)
      = ee ((γ 0 + γ 1 * ρ + γ 2 * (ρ : ℝ) ^ 2 + γ 3 * (ρ : ℝ) ^ 3) + (Q * γ 1) * z) := by
  have e : γ 0 + γ 1 * ((Q * z + ρ : ℕ) : ℝ) + γ 2 * ((Q * z + ρ : ℕ) : ℝ) ^ 2
        + γ 3 * ((Q * z + ρ : ℕ) : ℝ) ^ 3
      = ((γ 0 + γ 1 * ρ + γ 2 * (ρ : ℝ) ^ 2 + γ 3 * (ρ : ℝ) ^ 3) + (Q * γ 1) * z)
        + ((w3 * (Q ^ 2 * z ^ 3 + 3 * Q * ρ * z ^ 2 + 3 * ρ ^ 2 * z)
            + w2 * (Q * z ^ 2 + 2 * ρ * z) : ℤ) : ℝ) := by
    push_cast
    rw [← h3, ← h2]
    ring
  rw [e, ee_add, ee_intCast, mul_one]

set_option linter.constructorNameAsVariable false in
set_option maxRecDepth 20000 in
/-- stage 3 of the chain: the linear coefficient -/
theorem es_stage3 (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * X ≤ ‖∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)‖)
    (Q : ℕ) (hQ : 1 ≤ Q) (hQle : (Q : ℝ) ≤ 2 ^ 68 * δ⁻¹ ^ 22)
    (hz3 : ∃ z : ℤ, (Q : ℝ) * γ 3 = z) (hz2 : ∃ z : ℤ, (Q : ℝ) * γ 2 = z)
    (M₁ : ℕ) (hM₁ : 0 < M₁) (h1 : ∃ z : ℤ, γ 1 * M₁ = z) (hX1 : 2 ^ 80 * δ⁻¹ ^ 26 * M₁ < (X : ℝ)) :
    ∃ z : ℤ, (Q : ℝ) * γ 1 = z := by
  obtain ⟨w3, hw3⟩ := hz3
  obtain ⟨w2, hw2⟩ := hz2
  obtain ⟨w1, hw1⟩ := h1
  have hM₁' : (1 : ℝ) ≤ M₁ := by exact_mod_cast hM₁
  have hQ' : (1 : ℝ) ≤ Q := by exact_mod_cast hQ
  have hδi1 : 1 ≤ δ⁻¹ := (one_le_inv₀ hδ).2 hδ1
  have hp22 : δ⁻¹ ^ 22 ≤ δ⁻¹ ^ 25 := pow_le_pow_right₀ hδi1 (by norm_num)
  have hp26 : δ⁻¹ ^ 26 = δ⁻¹ ^ 25 * δ⁻¹ := pow_succ _ _
  have hp25 : 1 ≤ δ⁻¹ ^ 25 := one_le_pow₀ hδi1
  have hδδ : δ * δ⁻¹ = 1 := mul_inv_cancel₀ hδ.ne'
  have h68 : (2 : ℝ) ^ 68 ≤ 2 ^ 80 := by norm_num
  have hB : (0 : ℝ) < 2 ^ 68 := by norm_num
  have h22 : (0 : ℝ) ≤ δ⁻¹ ^ 22 := pow_nonneg (inv_pos.2 hδ).le 22
  -- the arithmetic, with the constants as atoms
  have key : (Q : ℝ) < X ∧ (Q : ℝ) * M₁ < δ * X := by
    generalize (2 : ℝ) ^ 80 = A at *
    generalize (2 : ℝ) ^ 68 = B at *
    generalize δ⁻¹ ^ 26 = t26 at *
    generalize δ⁻¹ ^ 25 = t25 at *
    generalize δ⁻¹ ^ 22 = t22 at *
    generalize δ⁻¹ = e at *
    subst hp26
    have hBt : B * t22 ≤ A * t25 := mul_le_mul h68 hp22 (by linarith) (by linarith)
    have hAt : A * t25 ≤ A * (t25 * e) * M₁ := by
      have hA0 : 0 ≤ A * t25 := mul_nonneg (by linarith) (by linarith)
      have heM : 1 ≤ e * M₁ := one_le_mul_of_one_le_of_one_le hδi1 hM₁'
      calc A * t25 = A * t25 * 1 := (mul_one _).symm
        _ ≤ A * t25 * (e * M₁) := mul_le_mul_of_nonneg_left heM hA0
        _ = A * (t25 * e) * M₁ := by ring
    have hδX : A * t25 * M₁ < δ * X := by
      have := mul_lt_mul_of_pos_left hX1 hδ
      have e2 : δ * (A * (t25 * e) * M₁) = A * t25 * M₁ * (δ * e) := by ring
      rw [e2, hδδ, mul_one] at this
      exact this
    constructor
    · linarith
    · nlinarith
  have hQX : Q ≤ X := by exact_mod_cast key.1.le
  obtain ⟨ρ, hρ, Z, hZ1, hXZ, hcls⟩ := exists_class
    (fun x : ℕ => ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)) X Q hQ hQX δ hδ hS
  simp only [phase_lin γ Q ρ _ w3 w2 hw3 hw2] at hcls
  have lb := linear_sum_bound (γ 0 + γ 1 * ρ + γ 2 * (ρ : ℝ) ^ 2 + γ 3 * (ρ : ℝ) ^ 3) (Q * γ 1) Z
  have hd := distInt_nonneg ((Q : ℝ) * γ 1)
  have h1' : δ * Z * distInt ((Q : ℝ) * γ 1) ≤ 1 / 2 :=
    le_trans (mul_le_mul_of_nonneg_right hcls hd) lb
  have h2' : δ * X * distInt ((Q : ℝ) * γ 1) ≤ Q := by
    have := mul_le_mul_of_nonneg_left hXZ (mul_nonneg hδ.le hd)
    nlinarith
  apply int_of_dist_lt ((Q : ℝ) * γ 1) M₁ hM₁ ⟨Q * w1, by push_cast; rw [← hw1]; ring⟩
  have hM₁p : (0 : ℝ) < M₁ := by linarith
  rw [lt_div_iff₀ hM₁p]
  by_contra hcon
  push Not at hcon
  have := mul_le_mul_of_nonneg_left hcon (by positivity : (0 : ℝ) ≤ δ * X)
  nlinarith [key.2]

set_option linter.constructorNameAsVariable false in
set_option maxRecDepth 20000 in
/-- the chain cubic → quadratic → linear for rational coefficients (departure D2) -/
theorem es_chain (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * X ≤ ‖∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)‖)
    (M₃ M₂ : ℕ) (hM₃ : 0 < M₃) (hM₂ : 0 < M₂)
    (h3 : ∃ z : ℤ, γ 3 * M₃ = z) (hX3 : 2 ^ 80 * δ⁻¹ ^ 26 * M₃ < (X : ℝ) ^ 3)
    (h2 : ∀ Q₃ : ℕ, (∃ z : ℤ, (Q₃ : ℝ) * γ 3 = z) → ∃ z : ℤ, (Q₃ : ℝ) ^ 2 * γ 2 * M₂ = z)
    (hX2 : 2 ^ 80 * δ⁻¹ ^ 26 * M₂ < (X : ℝ) ^ 2) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 68 * δ⁻¹ ^ 22 ∧ (∃ z : ℤ, (Q : ℝ) * γ 3 = z) ∧
      (∃ z : ℤ, (Q : ℝ) * γ 2 = z) ∧
      ∀ M₁ : ℕ, 0 < M₁ → (∃ z : ℤ, γ 1 * M₁ = z) → 2 ^ 80 * δ⁻¹ ^ 26 * M₁ < (X : ℝ) →
        ∃ z : ℤ, (Q : ℝ) * γ 1 = z := by
  obtain ⟨Q₃, hQ₃1, hQ₃le, hz3⟩ := es_stage1 γ X δ hδ hδ1 hS M₃ hM₃ h3 hX3
  obtain ⟨Q', hQ'1, hQ'le, hz2⟩ :=
    es_stage2 γ X δ hδ hδ1 hS Q₃ hQ₃1 hQ₃le hz3 M₂ hM₂ (h2 Q₃ hz3) hX2
  obtain ⟨w3, hw3⟩ := hz3
  obtain ⟨w2, hw2⟩ := hz2
  have hQ1 : 1 ≤ Q' * Q₃ ^ 2 := le_trans (by norm_num) (Nat.mul_le_mul hQ'1 (Nat.one_le_pow 2 Q₃ hQ₃1))
  have hQle : ((Q' * Q₃ ^ 2 : ℕ) : ℝ) ≤ 2 ^ 68 * δ⁻¹ ^ 22 := by
    push_cast
    have hid : (2 : ℝ) ^ 68 * δ⁻¹ ^ 22 = 2 ^ 6 * δ⁻¹ ^ 2 * (2 ^ 31 * δ⁻¹ ^ 10) ^ 2 := by ring
    rw [hid]
    have hsq : (Q₃ : ℝ) ^ 2 ≤ (2 ^ 31 * δ⁻¹ ^ 10) ^ 2 := pow_le_pow_left₀ (Nat.cast_nonneg _) hQ₃le 2
    have hδi : 0 ≤ δ⁻¹ := (inv_pos.2 hδ).le
    exact mul_le_mul hQ'le hsq (sq_nonneg _) (mul_nonneg (by norm_num) (pow_nonneg hδi 2))
  have hz3' : ∃ z : ℤ, ((Q' * Q₃ ^ 2 : ℕ) : ℝ) * γ 3 = z :=
    ⟨Q' * Q₃ * w3, by push_cast; rw [← hw3]; ring⟩
  have hz2' : ∃ z : ℤ, ((Q' * Q₃ ^ 2 : ℕ) : ℝ) * γ 2 = z := ⟨w2, by push_cast; rw [← hw2]; ring⟩
  exact ⟨Q' * Q₃ ^ 2, hQ1, hQle, hz3', hz2', fun M₁ hM₁ h1 hX1 =>
    es_stage3 γ X δ hδ hδ1 hS _ hQ1 hQle hz3' hz2' M₁ hM₁ h1 hX1⟩

end Conj6
