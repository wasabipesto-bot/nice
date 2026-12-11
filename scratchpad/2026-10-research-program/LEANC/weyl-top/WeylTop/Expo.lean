import Mathlib

/-!
# The exponents of Theorem A (PROOF.md §0.2, Lemma 1.5)

`expo d = (a_d, e_d, c_d, f_d)`: `(0, 0, 0, 1)` at `d = 1` and, for `d ≥ 2`, the recursion of §0.2.
`⌈log₂ d⌉` is `Nat.clog 2 d`; the two ceilings of quotients by `d − 1` are natural-number ceiling
divisions `⌈/⌉`.  The truncated subtractions `x - a_d`, `x - e_d` inside the maxima agree with the
integer ones, because every maximum also contains a non-negative first entry.
`expo 0` is a junk value (Theorem A assumes `d ≥ 1`).
-/

namespace WeylTop

/-- the exponents `(a_d, e_d, c_d, f_d)` of Theorem A -/
def expo : ℕ → ℕ × ℕ × ℕ × ℕ
  | 0 => (0, 0, 0, 1)
  | 1 => (0, 0, 0, 1)
  | d + 2 =>
    let p := expo (d + 1)
    let a := p.1
    let e := p.2.1
    let c := p.2.2.1
    let f := p.2.2.2
    -- the new degree is `D = d + 2`, so `D - 1 = d + 1`
    let eD := 4 * e + 2
    let aD := 2 * a + 6 * e + 5 + Nat.clog 2 (d + 2)
    let fD := max (max (2 * f + 4 * e + 4) ((d + 2) * (4 * e + 4) - eD))
      (((d + 2) * (2 * f + 2 * e + 2)) ⌈/⌉ (d + 1) - eD)
    let cD := max (max (2 * a + 6 * e + 3 * f + c + 11) ((d + 2) * (2 * a + 6 * e + 11) - aD))
      (((d + 2) * (a + 3 * e + c + 3 * f + 6)) ⌈/⌉ (d + 1) - aD)
    (aD, eD, cD, fD)

/-- `a_d` -/
def expA (d : ℕ) : ℕ := (expo d).1
/-- `e_d` -/
def expE (d : ℕ) : ℕ := (expo d).2.1
/-- `c_d` -/
def expC (d : ℕ) : ℕ := (expo d).2.2.1
/-- `f_d` -/
def expF (d : ℕ) : ℕ := (expo d).2.2.2

/-! ## The recursion, component by component -/

theorem expo_one : expo 1 = (0, 0, 0, 1) := rfl

theorem expE_succ (d : ℕ) : expE (d + 2) = 4 * expE (d + 1) + 2 := rfl

theorem expA_succ (d : ℕ) :
    expA (d + 2) = 2 * expA (d + 1) + 6 * expE (d + 1) + 5 + Nat.clog 2 (d + 2) := rfl

theorem expF_succ (d : ℕ) :
    expF (d + 2) = max (max (2 * expF (d + 1) + 4 * expE (d + 1) + 4)
        ((d + 2) * (4 * expE (d + 1) + 4) - expE (d + 2)))
      (((d + 2) * (2 * expF (d + 1) + 2 * expE (d + 1) + 2)) ⌈/⌉ (d + 1) - expE (d + 2)) := rfl

theorem expC_succ (d : ℕ) :
    expC (d + 2) = max (max (2 * expA (d + 1) + 6 * expE (d + 1) + 3 * expF (d + 1) + expC (d + 1) + 11)
        ((d + 2) * (2 * expA (d + 1) + 6 * expE (d + 1) + 11) - expA (d + 2)))
      (((d + 2) * (expA (d + 1) + 3 * expE (d + 1) + expC (d + 1) + 3 * expF (d + 1) + 6)) ⌈/⌉ (d + 1)
        - expA (d + 2)) := rfl

/-! ## The inequalities used in the induction step (§1.1) -/

section step
variable (d : ℕ)

theorem step_f1 : 2 * expF (d + 1) + 4 * expE (d + 1) + 4 ≤ expF (d + 2) := by
  rw [expF_succ]; omega

theorem step_c1 :
    2 * expA (d + 1) + 6 * expE (d + 1) + 3 * expF (d + 1) + expC (d + 1) + 11 ≤ expC (d + 2) := by
  rw [expC_succ]; omega

theorem step_ef2 : (d + 2) * (4 * expE (d + 1) + 4) ≤ expE (d + 2) + expF (d + 2) := by
  have := expF_succ d; omega

theorem step_ac2 : (d + 2) * (2 * expA (d + 1) + 6 * expE (d + 1) + 11) ≤ expA (d + 2) + expC (d + 2) := by
  have := expC_succ d; omega

theorem step_ef3 :
    (d + 2) * (2 * expE (d + 1) + 2 * expF (d + 1) + 2) ≤ (d + 1) * (expE (d + 2) + expF (d + 2)) := by
  have h1 := le_smul_ceilDiv (a := d + 1) (b := (d + 2) * (2 * expF (d + 1) + 2 * expE (d + 1) + 2))
    (by omega)
  rw [smul_eq_mul] at h1
  have h2 : ((d + 2) * (2 * expF (d + 1) + 2 * expE (d + 1) + 2)) ⌈/⌉ (d + 1) ≤
      expE (d + 2) + expF (d + 2) := by
    have := expF_succ d; omega
  calc (d + 2) * (2 * expE (d + 1) + 2 * expF (d + 1) + 2)
      = (d + 2) * (2 * expF (d + 1) + 2 * expE (d + 1) + 2) := by ring
    _ ≤ _ := h1
    _ ≤ _ := Nat.mul_le_mul_left _ h2

theorem step_ac3 :
    (d + 2) * (expA (d + 1) + 3 * expE (d + 1) + expC (d + 1) + 3 * expF (d + 1) + 6) ≤
      (d + 1) * (expA (d + 2) + expC (d + 2)) := by
  have h1 := le_smul_ceilDiv (a := d + 1)
    (b := (d + 2) * (expA (d + 1) + 3 * expE (d + 1) + expC (d + 1) + 3 * expF (d + 1) + 6)) (by omega)
  rw [smul_eq_mul] at h1
  have h2 : ((d + 2) * (expA (d + 1) + 3 * expE (d + 1) + expC (d + 1) + 3 * expF (d + 1) + 6)) ⌈/⌉ (d + 1)
      ≤ expA (d + 2) + expC (d + 2) := by
    have := expC_succ d; omega
  exact h1.trans (Nat.mul_le_mul_left _ h2)

end step

/-- `f_d ≥ d` for every `d ≥ 1`, from the recursion alone (used in the induction step). -/
theorem le_expF (d : ℕ) (hd : 1 ≤ d) : d ≤ expF d := by
  induction d with
  | zero => omega
  | succ n ih =>
    rcases n with _ | n
    · decide
    · have h1 := step_f1 n
      have h2 := ih (by omega)
      show n + 2 ≤ expF (n + 2)
      omega

/-! ## Lemma 1.5: closed forms, the table, the four properties -/

theorem expE_closed_aux (k : ℕ) : 3 * expE (k + 1) + 2 = 2 * 4 ^ k := by
  induction k with
  | zero => decide
  | succ k ih =>
    show 3 * expE (k + 2) + 2 = 2 * 4 ^ (k + 1)
    rw [expE_succ, pow_succ]
    omega

/-- Lemma 1.5(a): `e_d = (2/3)(4^(d−1) − 1)`, written without division. -/
theorem expE_closed (d : ℕ) (hd : 1 ≤ d) : 3 * expE d = 2 * (4 ^ (d - 1) - 1) := by
  obtain ⟨k, rfl⟩ : ∃ k, d = k + 1 := ⟨d - 1, by omega⟩
  have h := expE_closed_aux k
  have hp : 1 ≤ 4 ^ k := Nat.one_le_pow _ _ (by norm_num)
  rw [Nat.add_sub_cancel]
  omega

theorem expE_ge_two (n : ℕ) : 2 ≤ expE (n + 2) := by rw [expE_succ]; omega

/-- Lemma 1.5(b) with `d = n + 2`; in the step the second entry of the maximum is the largest. -/
theorem expF_closed_aux (n : ℕ) : expF (n + 2) = (n + 1) * expE (n + 2) + 2 * (n + 2) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have ih' : expF (n + 1 + 1) = (n + 1) * expE (n + 1 + 1) + 2 * (n + 2) := ih
    have he : 2 ≤ expE (n + 1 + 1) := expE_ge_two n
    rw [expF_succ (n + 1), expE_succ (n + 1)]
    generalize expF (n + 1 + 1) = f at *
    generalize expE (n + 1 + 1) = e at *
    subst ih'
    have h2 : (n + 1 + 2) * (4 * e + 4) - (4 * e + 2) = (n + 1 + 1) * (4 * e + 2) + 2 * (n + 1 + 2) := by
      apply Nat.sub_eq_of_eq_add; ring
    have h1 : 2 * ((n + 1) * e + 2 * (n + 2)) + 4 * e + 4 ≤
        (n + 1 + 1) * (4 * e + 2) + 2 * (n + 1 + 2) := by
      nlinarith [Nat.zero_le (n * e)]
    have hin : 2 * ((n + 1) * e + 2 * (n + 2)) + 2 * e + 2 ≤ (n + 1 + 1) * (4 * e + 4) := by
      nlinarith [Nat.zero_le (n * e)]
    have h3 : ((n + 1 + 2) * (2 * ((n + 1) * e + 2 * (n + 2)) + 2 * e + 2)) ⌈/⌉ (n + 1 + 1) ≤
        (n + 1 + 2) * (4 * e + 4) := by
      rw [ceilDiv_le_iff_le_mul (by omega)]
      calc (n + 1 + 2) * (2 * ((n + 1) * e + 2 * (n + 2)) + 2 * e + 2)
          ≤ (n + 1 + 2) * ((n + 1 + 1) * (4 * e + 4)) := Nat.mul_le_mul_left _ hin
        _ = (n + 1 + 1) * ((n + 1 + 2) * (4 * e + 4)) := by ring
    omega

/-- Lemma 1.5(b): `f_d = (d − 1)e_d + 2d` for `d ≥ 2`. -/
theorem expF_closed (d : ℕ) (hd : 2 ≤ d) : expF d = (d - 1) * expE d + 2 * d := by
  obtain ⟨n, rfl⟩ : ∃ n, d = n + 2 := ⟨d - 2, by omega⟩
  rw [expF_closed_aux n, show n + 2 - 1 = n + 1 by omega]

/-- The table of §0.2 for `d ≤ 6`. -/
theorem expo_table :
    expo 1 = (0, 0, 0, 1) ∧ expo 2 = (6, 2, 16, 6) ∧ expo 3 = (31, 10, 74, 26) ∧
    expo 4 = (129, 42, 403, 134) ∧ expo 5 = (518, 170, 2087, 690) ∧
    expo 6 = (2064, 682, 10338, 3422) := by
  refine ⟨rfl, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- Lemma 1.5(c): the four properties for `d ≥ 2` (`g_d := 2e_d + f_d`). -/
theorem expo_props (d : ℕ) (hd : 2 ≤ d) :
    10 ≤ 2 * expE d + expF d ∧ expE d ≤ expF d ∧ d ≤ expF d ∧ 8 ≤ expE d + expF d := by
  obtain ⟨n, rfl⟩ : ∃ n, d = n + 2 := ⟨d - 2, by omega⟩
  have hf := expF_closed_aux n
  have he := expE_ge_two n
  have hne : (n + 1) * expE (n + 2) = n * expE (n + 2) + expE (n + 2) := by ring
  rw [hne] at hf
  omega

end WeylTop
