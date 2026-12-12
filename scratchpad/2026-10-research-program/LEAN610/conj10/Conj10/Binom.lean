import Mathlib

/-!
# `Conj10.Binom`: the binomial point probability without Wallis (BLUEPRINT-10 §6.9; Lemmas 8.1, 8.2; D8)

Milestone T4. Proved: `central_sq` (S0, from the scratch package).
-/

set_option linter.unusedVariables false

namespace Conj10

/-- D8 (a): `C(2m, m)²·4m ≥ 16ᵐ` -/
theorem central_sq (m : ℕ) (hm : 1 ≤ m) : 16 ^ m ≤ ((2 * m).choose m) ^ 2 * (4 * m) := by
  induction m, hm using Nat.le_induction with
  | base => decide
  | succ m hm ih =>
    have h := Nat.succ_mul_centralBinom_succ m
    rw [Nat.centralBinom_eq_two_mul_choose, Nat.centralBinom_eq_two_mul_choose] at h
    set c := (2 * m).choose m with hc
    set c' := (2 * (m + 1)).choose (m + 1) with hc'
    have h1 : (m + 1) * (c' ^ 2 * (4 * (m + 1))) = 4 * ((m + 1) * c') ^ 2 := by ring
    have h2 : 4 * ((m + 1) * c') ^ 2 = 16 * (2 * m + 1) ^ 2 * c ^ 2 := by rw [h]; ring
    have h3 : 16 * (4 * m * (m + 1)) * c ^ 2 ≤ 16 * (2 * m + 1) ^ 2 * c ^ 2 := by
      apply Nat.mul_le_mul_right; nlinarith
    have h4 : (m + 1) * 16 ^ (m + 1) ≤ 16 * (4 * m * (m + 1)) * c ^ 2 := by
      calc (m + 1) * 16 ^ (m + 1) = 16 * (m + 1) * 16 ^ m := by ring
        _ ≤ 16 * (m + 1) * (c ^ 2 * (4 * m)) := Nat.mul_le_mul_left _ ih
        _ = 16 * (4 * m * (m + 1)) * c ^ 2 := by ring
    exact Nat.le_of_mul_le_mul_left (by rw [h1, h2]; exact h4.trans h3) (by omega)


/-- D8 (b) for all `y ≤ m` (the left side may be negative) -/
theorem choose_ratio_aux (m : ℕ) : ∀ y : ℕ, y ≤ m →
    ((2 * m).choose m : ℤ) * ((m : ℤ) - (y : ℤ) ^ 2) ≤ ((2 * m).choose (m + y) : ℤ) * m := by
  intro y
  induction y with
  | zero => intro _; simp
  | succ y ih =>
    intro hy
    have ih' := ih (by omega)
    have hc := Nat.choose_succ_right_eq (2 * m) (m + y)
    have hsub : 2 * m - (m + y) = m - y := by omega
    rw [hsub] at hc
    have hcz : (((2 * m).choose (m + y + 1) : ℕ) : ℤ) * ((m : ℤ) + y + 1)
        = (((2 * m).choose (m + y) : ℕ) : ℤ) * ((m : ℤ) - y) := by
      have := congrArg (fun n : ℕ => (n : ℤ)) hc
      push_cast [Nat.cast_sub (by omega : y ≤ m)] at this
      linarith
    set c : ℤ := ((2 * m).choose m : ℤ) with hcdef
    set A : ℤ := ((2 * m).choose (m + y) : ℤ) with hA
    set A' : ℤ := ((2 * m).choose (m + y + 1) : ℤ) with hA'
    have hc0 : 0 ≤ c := by positivity
    have hmy : (0 : ℤ) ≤ (m : ℤ) - y := by
      have : (y : ℤ) ≤ m := by exact_mod_cast (by omega : y ≤ m)
      linarith
    have hpos : (0 : ℤ) < (m : ℤ) + y + 1 := by positivity
    have h1 : c * ((m : ℤ) - y ^ 2) * ((m : ℤ) - y) ≤ A * m * ((m : ℤ) - y) :=
      mul_le_mul_of_nonneg_right ih' hmy
    have hy3 : (0 : ℤ) ≤ (y : ℤ) ^ 3 + ((y : ℤ) + 1) ^ 3 := by positivity
    have h2 : c * ((m : ℤ) - ((y + 1 : ℕ) : ℤ) ^ 2) * ((m : ℤ) + y + 1)
        = c * ((m : ℤ) - y ^ 2) * ((m : ℤ) - y) - c * ((y : ℤ) ^ 3 + ((y : ℤ) + 1) ^ 3) := by
      push_cast; ring
    have h3 : 0 ≤ c * ((y : ℤ) ^ 3 + ((y : ℤ) + 1) ^ 3) := mul_nonneg hc0 hy3
    have h4 : A' * m * ((m : ℤ) + y + 1) = A * m * ((m : ℤ) - y) := by
      rw [mul_right_comm, hcz]; ring
    have key : c * ((m : ℤ) - ((y + 1 : ℕ) : ℤ) ^ 2) * ((m : ℤ) + y + 1)
        ≤ A' * m * ((m : ℤ) + y + 1) := by rw [h2, h4]; linarith
    have := le_of_mul_le_mul_right key hpos
    simpa [← add_assoc] using this

theorem choose_ratio (m y : ℕ) (hy : y ^ 2 ≤ m) :
    ((2 * m).choose m : ℤ) * ((m : ℤ) - (y : ℤ) ^ 2) ≤ ((2 * m).choose (m + y) : ℤ) * m := by
  apply choose_ratio_aux m y
  rcases Nat.eq_zero_or_pos y with h | h
  · omega
  · exact le_trans (Nat.le_self_pow (by norm_num) y) hy

/-- `C(2m, m) ≥ 4ᵐ/(2√m)` from `central_sq` -/
theorem central_ge (m : ℕ) (hm : 1 ≤ m) :
    (4 : ℝ) ^ m / (2 * Real.sqrt m) ≤ ((2 * m).choose m : ℝ) := by
  have hsq : (0 : ℝ) < Real.sqrt m := Real.sqrt_pos.2 (by exact_mod_cast hm)
  have h := central_sq m hm
  have hr : ((16 ^ m : ℕ) : ℝ) ≤ (((2 * m).choose m ^ 2 * (4 * m) : ℕ) : ℝ) := by exact_mod_cast h
  push_cast at hr
  have hs : (Real.sqrt m) ^ 2 = (m : ℝ) := Real.sq_sqrt (by positivity)
  have h2 : ((4 : ℝ) ^ m) ^ 2 ≤ (((2 * m).choose m : ℝ) * (2 * Real.sqrt m)) ^ 2 := by
    rw [← pow_mul, mul_comm m 2, pow_mul, mul_pow, mul_pow, hs]; norm_num; linarith
  have h3 : (4 : ℝ) ^ m ≤ ((2 * m).choose m : ℝ) * (2 * Real.sqrt m) :=
    (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by norm_num)).1 h2
  rw [div_le_iff₀ (by positivity)]; exact h3

theorem choose_near_central {m x d : ℕ} (hm : 1 ≤ m) (hd : 2 * d ^ 2 ≤ m) (h1 : m ≤ x + d)
    (h2 : x ≤ m + d) : (4 : ℝ) ^ m / (4 * Real.sqrt m) ≤ ((2 * m).choose x : ℝ) := by
  -- `C(2m, x) = C(2m, m + y)` with `y ≤ d`
  obtain ⟨y, hyd, hxy⟩ : ∃ y, y ≤ d ∧ (2 * m).choose x = (2 * m).choose (m + y) := by
    rcases le_or_gt m x with h | h
    · exact ⟨x - m, by omega, by congr 1; omega⟩
    · refine ⟨m - x, by omega, ?_⟩
      rw [← Nat.choose_symm (by omega : x ≤ 2 * m)]; congr 1; omega
  have hy2 : 2 * y ^ 2 ≤ m := le_trans (by gcongr) hd
  have hr := choose_ratio m y (by omega)
  have hrR : ((2 * m).choose m : ℝ) * ((m : ℝ) - (y : ℝ) ^ 2) ≤ ((2 * m).choose (m + y) : ℝ) * m := by
    exact_mod_cast hr
  have hy2R : 2 * (y : ℝ) ^ 2 ≤ m := by exact_mod_cast hy2
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm
  have hC0 : (0 : ℝ) ≤ ((2 * m).choose m : ℝ) := by positivity
  have hhalf : ((2 * m).choose m : ℝ) / 2 ≤ ((2 * m).choose (m + y) : ℝ) := by
    have : ((2 * m).choose m : ℝ) / 2 * m ≤ ((2 * m).choose (m + y) : ℝ) * m := by
      nlinarith
    exact le_of_mul_le_mul_right this hmR
  have hc := central_ge m hm
  rw [hxy]
  have hsq : (0 : ℝ) < Real.sqrt m := Real.sqrt_pos.2 hmR
  calc (4 : ℝ) ^ m / (4 * Real.sqrt m) = (4 : ℝ) ^ m / (2 * Real.sqrt m) / 2 := by
        field_simp; ring
    _ ≤ ((2 * m).choose m : ℝ) / 2 := by gcongr
    _ ≤ _ := hhalf

end Conj10
