NEW = '''lemma l15_U_jP {P x T : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hod : ¬ Even x) (hT : 1 ≤ T)
    (k₀ : ℤ) {A τ : ℤ} (hτ1 : |τ| ≤ 300) (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ)
    (j : ℕ) (hj1 : 1 ≤ j) (hj15 : j ≤ 15) (hj8 : j ≠ 8) :
    ‖Ucube (8 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ ≤ 128 / (T : ℝ) ^ 2 := by
  have hP0 : 0 < P := hP.pos
  have hjP : j * P ≤ 15 * P := Nat.mul_le_mul_right P hj15
  have hjP1 : P ≤ j * P := Nat.le_mul_of_pos_left P hj1
  have L := lemma8 (m := 8 * P) (x := x) (T := T) (by omega) hx1 hT k₀ (h := j * P) (by omega)
    (by omega)
  dsimp only at L
  obtain ⟨-, -, L3, -⟩ := L
  have hg : Nat.gcd (8 * P) (j * P) = Nat.gcd 8 j * P := Nat.gcd_mul_right 8 P j
  have hd : Nat.gcd 8 j = 1 ∨ Nat.gcd 8 j = 2 ∨ Nat.gcd 8 j = 4 := by
    interval_cases j <;> first | exact absurd rfl hj8 | decide
  have hℓ : 8 * P / Nat.gcd (8 * P) (j * P) = 8 / Nat.gcd 8 j := by
    rw [hg]; exact Nat.mul_div_mul_right 8 _ hP0
  have hp : j * P / Nat.gcd (8 * P) (j * P) = j / Nat.gcd 8 j := by
    rw [hg]; exact Nat.mul_div_mul_right j _ hP0
  have he : Nat.gcd (8 / Nat.gcd 8 j) (x ^ 3) = 1 := by
    have h8 : Nat.Coprime 8 (x ^ 3) := by
      have : Nat.Coprime 2 x :=
        (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (fun h => hod (even_iff_two_dvd.mpr h))
      exact Nat.Coprime.pow_right 3 (by simpa using Nat.Coprime.pow_left 3 this)
    exact Nat.Coprime.coprime_dvd_left (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left 8 j)) h8
  rw [hℓ, hp, he, Nat.div_one] at L3
  have hr2 : (8 / Nat.gcd 8 j) % 2 = 0 := by rcases hd with h | h | h <;> rw [h]
  rw [if_pos hr2] at L3
  set p := j / Nat.gcd 8 j with hpdef
  set r := 8 / Nat.gcd 8 j with hrdef
  have hr1 : 1 ≤ r ∧ r ≤ 8 := by rcases hd with h | h | h <;> rw [hrdef, h] <;> norm_num
  have hp15 : p ≤ 15 := (Nat.div_le_self _ _).trans hj15
  -- θ ≥ 1/4
  set y : ℝ := (p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) + 1 / 2 with hy
  have hPr : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hy' : y = ((p : ℤ) * A : ℤ) + 1 / 2 + (p : ℝ) * τ / (8 * P) := by
    have : ((x : ℝ) ^ 3) = 8 * P * A + τ := by exact_mod_cast hrel
    rw [hy, this]; push_cast; field_simp; ring
  have hδ : |(p : ℝ) * τ / (8 * P)| ≤ 1 / 4 := by
    rw [abs_div, abs_mul, abs_of_nonneg (by positivity : (0:ℝ) ≤ p), abs_of_pos (by positivity : (0:ℝ) < 8 * P),
      div_le_iff₀ (by positivity)]
    have : ((p : ℝ)) ≤ 15 := by exact_mod_cast hp15
    have : |(τ : ℝ)| ≤ 300 := by exact_mod_cast hτ1
    nlinarith [abs_nonneg (τ : ℝ)]
  have hθ1 := o3_round_far _ hy' hδ
  have hθ2 : |y - round y| ≤ 1 / 2 := abs_sub_round y
  have hU := L3 (by linarith)
  have hsin := o3_sin_sq_half hθ1 hθ2
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  have hrr : (r : ℝ) ^ (3 / 2 : ℝ) ≤ 64 := by
    have h1 : (1 : ℝ) ≤ r := by exact_mod_cast hr1.1
    have h8 : (r : ℝ) ≤ 8 := by exact_mod_cast hr1.2
    calc (r : ℝ) ^ (3 / 2 : ℝ) ≤ (r : ℝ) ^ (2 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le h1 (by norm_num)
      _ = (r : ℝ) ^ 2 := Real.rpow_two _
      _ ≤ 64 := by nlinarith
  refine hU.trans ?_
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hT2 : 0 < (T : ℝ) ^ 2 := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hsin hT2.le]
'''
