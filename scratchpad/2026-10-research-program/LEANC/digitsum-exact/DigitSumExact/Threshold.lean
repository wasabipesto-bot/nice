import DigitSumExact.Defs

/-!
# The threshold B₀(d) (BLUEPRINT §3.16 `Threshold`; PROOF Lemma 7.4 (a), (b))
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- Lemma 7.4 (a): `φ_g(x) = x − 3g·ln(x + 4)` is strictly increasing on `[3g − 4, ∞)` -/
theorem phi_g_strictMono {g x y : ℝ} (hg : 10 ≤ g) (hx : 3 * g - 4 ≤ x) (hxy : x < y) :
    x - 3 * g * Real.log (x + 4) < y - 3 * g * Real.log (y + 4) := by
  have hx4 : 0 < x + 4 := by linarith
  have hy4 : 0 < y + 4 := by linarith
  have ht : 0 < (y + 4) / (x + 4) := div_pos hy4 hx4
  have ht1 : (y + 4) / (x + 4) ≠ 1 := by
    rw [Ne, div_eq_one_iff_eq hx4.ne']; intro h; linarith
  have hl := Real.log_lt_sub_one_of_pos ht ht1
  rw [Real.log_div hy4.ne' hx4.ne'] at hl
  have h1 : (y + 4) / (x + 4) - 1 = (y - x) / (x + 4) := by field_simp; ring
  rw [h1] at hl
  have h2 : 3 * g * ((y - x) / (x + 4)) ≤ y - x := by
    rw [mul_div_assoc', div_le_iff₀ hx4]; nlinarith
  have h3 : 3 * g * (Real.log (y + 4) - Real.log (x + 4)) < 3 * g * ((y - x) / (x + 4)) :=
    mul_lt_mul_of_pos_left hl (by linarith)
  linarith

/-- `φ_g(3g − 4) < 0` -/
private theorem phi_start {g : ℝ} (hg : 10 ≤ g) :
    3 * g - 4 - 3 * g * Real.log (3 * g - 4 + 4) < 0 := by
  have e : 3 * g - 4 + 4 = 3 * g := by ring
  rw [e]
  have hl : 1 < Real.log (3 * g) := by
    rw [Real.lt_log_iff_exp_lt (by linarith)]
    have := Real.exp_one_lt_d9; linarith
  nlinarith

private theorem phi_cont (g a c : ℝ) (ha : -4 < a) :
    ContinuousOn (fun x => x - 3 * g * Real.log (x + 4)) (Set.Icc a c) := by
  apply ContinuousOn.sub continuousOn_id
  apply ContinuousOn.mul continuousOn_const
  apply ContinuousOn.log (continuousOn_id.add continuousOn_const)
  intro x hx
  have := hx.1
  show x + 4 ≠ 0
  exact (by linarith : (0 : ℝ) < x + 4).ne'

/-- `φ_g` has a zero on `(3g − 4, ∞)` (at most `e^g − 4`) -/
private theorem phi_zero_exists {g : ℝ} (hg : 10 ≤ g) :
    ∃ c, 3 * g - 4 < c ∧ c - 3 * g * Real.log (c + 4) = 0 := by
  have hE := Real.pow_div_factorial_le_exp g (by linarith) 4
  have h24 : ((Nat.factorial 4 : ℕ) : ℝ) = 24 := by norm_num [Nat.factorial]
  rw [h24] at hE
  have hg2 : 100 ≤ g ^ 2 := by nlinarith
  have hE' : 3 * g ^ 2 + 4 ≤ Real.exp g := by
    nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ g ^ 2) (by linarith : (0 : ℝ) ≤ g ^ 2 - 100)]
  have hX : 3 * g - 4 ≤ Real.exp g - 4 := by nlinarith
  have hφX : 0 ≤ (Real.exp g - 4) - 3 * g * Real.log ((Real.exp g - 4) + 4) := by
    rw [sub_add_cancel, Real.log_exp]; nlinarith
  obtain ⟨c, hc, hc0⟩ :=
    intermediate_value_Icc hX (phi_cont g (3 * g - 4) (Real.exp g - 4) (by linarith))
      ⟨(phi_start hg).le, hφX⟩
  dsimp only at hc0
  refine ⟨c, ?_, hc0⟩
  rcases hc.1.lt_or_eq with h | h
  · exact h
  · exfalso; rw [← h] at hc0; linarith [phi_start hg]

/-- F1: `x0 g` is the unique zero of `φ_g` on `(3g − 4, ∞)` -/
theorem x0_spec (g : ℝ) (hg : 10 ≤ g) : 3 * g - 4 < x0 g ∧ x0 g - 3 * g * Real.log (x0 g + 4) = 0 ∧
    ∀ y : ℝ, 3 * g - 4 < y → y - 3 * g * Real.log (y + 4) = 0 → y = x0 g := by
  obtain ⟨c, hc, hc0⟩ := phi_zero_exists hg
  have hleast : IsLeast {x : ℝ | 3 * g - 4 < x ∧ 0 ≤ x - 3 * g * Real.log (x + 4)} c := by
    refine ⟨⟨hc, hc0.ge⟩, ?_⟩
    rintro x ⟨hx, hx0⟩
    by_contra hlt
    rw [not_le] at hlt
    have := phi_g_strictMono hg hx.le hlt
    linarith
  have hx0 : x0 g = c := hleast.csInf_eq
  rw [hx0]
  refine ⟨hc, hc0, fun y hy hy0 => ?_⟩
  rcases lt_trichotomy y c with h | h | h
  · have := phi_g_strictMono hg hy.le h; linarith
  · exact h
  · have := phi_g_strictMono hg hc.le h; linarith

/-- the usable form of `x₀(g) ≤ t` -/
theorem x0_le_iff {g : ℝ} (hg : 10 ≤ g) (t : ℝ) :
    x0 g ≤ t ↔ (3 * g - 4 < t ∧ 3 * g * Real.log (t + 4) ≤ t) := by
  obtain ⟨h1, h2, -⟩ := x0_spec g hg
  constructor
  · intro h
    refine ⟨by linarith, ?_⟩
    rcases h.lt_or_eq with h' | h'
    · have := phi_g_strictMono hg h1.le h'; linarith
    · rw [← h']; linarith
  · rintro ⟨ht, ht0⟩
    by_contra hlt
    rw [not_le] at hlt
    have := phi_g_strictMono hg ht.le hlt
    linarith

/-- N1: `e^{151/30} < 155` -/
private theorem exp_151_30 : Real.exp (151 / 30) < 155 := by
  have e5 : Real.exp 5 = Real.exp 1 ^ 5 := by rw [← Real.exp_nat_mul]; norm_num
  have h1 := Real.exp_one_lt_d9
  have h0 : 0 < Real.exp 1 := Real.exp_pos 1
  have he5 : Real.exp 5 < 2.7182818286 ^ 5 := by rw [e5]; gcongr
  have ha := Real.one_sub_le_exp_neg (1 / 30)
  have hb : Real.exp (1 / 30) * Real.exp (-(1 / 30)) = 1 := by rw [← Real.exp_add]; norm_num
  have hc : Real.exp (1 / 30) ≤ 30 / 29 := by
    nlinarith [mul_le_mul_of_nonneg_left ha (Real.exp_pos (1 / 30)).le]
  have e : Real.exp (151 / 30) = Real.exp 5 * Real.exp (1 / 30) := by
    rw [← Real.exp_add]; norm_num
  rw [e]
  calc Real.exp 5 * Real.exp (1 / 30) ≤ Real.exp 5 * (30 / 29) := by gcongr
    _ < 2.7182818286 ^ 5 * (30 / 29) := by gcongr
    _ < 155 := by norm_num

/-- Lemma 7.4 (a): `x₀(g) > 151` -/
theorem x0_gt (g : ℝ) (hg : 10 ≤ g) : 151 < x0 g := by
  obtain ⟨h1, h2, -⟩ := x0_spec g hg
  by_contra hle
  rw [not_lt] at hle
  rcases lt_or_ge (3 * g - 4) 151 with h | h
  · have hl : 151 / 30 < Real.log 155 := by
      rw [Real.lt_log_iff_exp_lt (by norm_num)]
      exact exp_151_30
    have hφ : 151 - 3 * g * Real.log (151 + 4) < 0 := by
      norm_num only
      nlinarith
    rcases hle.lt_or_eq with h' | h'
    · have := phi_g_strictMono hg h1.le h'; linarith
    · rw [h'] at h2; linarith
  · linarith

/-- `g_d ≥ 10` as a real number -/
theorem gE_ge_ten {d : ℕ} (hd : 2 ≤ d) : (10 : ℝ) ≤ gE d := by
  obtain ⟨h1, -, -, -⟩ := expo_props d hd
  have h : 10 ≤ gE d := h1
  exact_mod_cast h

/-- F2: the usable form of `b ≥ B₀(d)` -/
theorem B0_le_iff (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : 2 ≤ b) : B0 d ≤ b ↔
    ((3 * (gE d : ℝ) - 4 < Real.log b ∧ 3 * (gE d : ℝ) * Real.log (Real.log b + 4) ≤ Real.log b) ∧
      2 ^ (2 * expA d + expC d + 4) ≤ b ∧ (40 : ℝ) ≤ Real.log b) := by
  have hg := gE_ge_ten hd
  have hb0 : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have hc : ((2 : ℝ) ^ (2 * expA d + expC d + 4) ≤ b) ↔ 2 ^ (2 * expA d + expC d + 4) ≤ b := by
    constructor <;> intro h <;> exact_mod_cast h
  unfold B0
  rw [max_le_iff, max_le_iff, ← Real.le_log_iff_exp_le hb0, ← Real.le_log_iff_exp_le hb0,
    x0_le_iff hg, hc]

/-- Lemma 7.4 (b): (K) `G^{3g} ≤ b` with `G = ln b + 4`; `ln b > 151`, `2^151 ≤ b`; `L ≥ 2a + c + 4` -/
theorem K_of_B0 {d b : ℕ} (hd : 2 ≤ d) (hb : B0 d ≤ b) :
    (Real.log b + 4) ^ (3 * gE d) ≤ (b : ℝ) ∧ 151 < Real.log b ∧ 2 ^ 151 ≤ b ∧
      2 ^ (2 * expA d + expC d + 4) ≤ b := by
  have hg := gE_ge_ten hd
  have h40 : Real.exp 40 ≤ (b : ℝ) := le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hb
  have h41 := Real.add_one_le_exp 40
  have hb2 : 2 ≤ b := by
    have : (2 : ℝ) ≤ b := by linarith
    exact_mod_cast this
  have hb0 : (0 : ℝ) < b := by linarith
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := (B0_le_iff d hd b hb2).mp hb
  have hx0 : x0 (gE d) ≤ Real.log b := (x0_le_iff hg _).mpr ⟨h1, h2⟩
  have h151 : 151 < Real.log b := lt_of_lt_of_le (x0_gt _ hg) hx0
  refine ⟨?_, h151, ?_, h3⟩
  · have hG : 0 < Real.log b + 4 := by linarith
    rw [← Real.log_le_log_iff (pow_pos hG _) hb0, Real.log_pow]
    push_cast
    exact h2
  · have he : (2 : ℝ) ≤ Real.exp 1 := by linarith [Real.add_one_le_exp 1]
    have hR : (2 : ℝ) ^ 151 ≤ b := by
      calc (2 : ℝ) ^ 151 ≤ Real.exp 1 ^ 151 := by gcongr
        _ = Real.exp 151 := by rw [← Real.exp_nat_mul]; norm_num
        _ ≤ Real.exp (Real.log b) := Real.exp_le_exp.mpr h151.le
        _ = b := Real.exp_log hb0
    exact_mod_cast hR

end DigitSum
