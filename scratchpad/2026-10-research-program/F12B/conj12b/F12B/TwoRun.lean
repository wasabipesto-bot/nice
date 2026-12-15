import F12B.Junctions

/-!
# F12B.TwoRun: the digits of the square and the cube of a two-run number (PROOF §2 and the
coefficients of §5; CHECK-A "§2: digit formula", experiment 1)
-/

namespace F12B

open Finset

/-- the lengths of `n²` and `n³` -/
theorem tworun_len {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    2 * (u + v) - 1 ≤ Niceness.len b (n ^ 2) ∧ Niceness.len b (n ^ 2) ≤ 2 * (u + v) ∧
    3 * (u + v) - 2 ≤ Niceness.len b (n ^ 3) ∧ Niceness.len b (n ^ 3) ≤ 3 * (u + v) :=
  ⟨F12.len_sq_ge hb (by omega) hT.2.1, F12.len_sq_le hb hT.2.2,
    F12.len_cu_ge hb (by omega) hT.2.1, F12.len_cu_le hb hT.2.2⟩

theorem tworun_exp2 {b n u v a c : ℕ} (hT : TwoRun b n u v a c) :
    ((b : ℤ) - 1) ^ 2 * ((n ^ 2 : ℕ) : ℤ) = ∑ t, jz2 a c t * (b : ℤ) ^ je2 u v t := by
  have h := hT.1
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, je2, jz2, Matrix.cons_val_zero,
    Matrix.cons_val_succ]
  push_cast
  linear_combination (((b : ℤ) - 1) * n + ((a : ℤ) * (b : ℤ) ^ (u + v)
    - ((a : ℤ) - c) * (b : ℤ) ^ v - c)) * h

theorem tworun_exp3 {b n u v a c : ℕ} (hT : TwoRun b n u v a c) :
    ((b : ℤ) - 1) ^ 3 * ((n ^ 3 : ℕ) : ℤ) = ∑ t, jz3 a c t * (b : ℤ) ^ je3 u v t := by
  have h := hT.1
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, je3, jz3, Matrix.cons_val_zero,
    Matrix.cons_val_succ]
  push_cast
  linear_combination ((((b : ℤ) - 1) * n) ^ 2 + ((b : ℤ) - 1) * n * ((a : ℤ) * (b : ℤ) ^ (u + v)
    - ((a : ℤ) - c) * (b : ℤ) ^ v - c) + ((a : ℤ) * (b : ℤ) ^ (u + v)
    - ((a : ℤ) - c) * (b : ℤ) ^ v - c) ^ 2) * h

theorem jz2_abs {b a c : ℕ} (ha : a < b) (hc : c < b) :
    ∑ t, |jz2 (a : ℤ) (c : ℤ) t| ≤ (2 * ((b : ℤ) - 1)) ^ 2 := by
  have hd : (a : ℤ) + c + |(c : ℤ) - a| ≤ 2 * ((b : ℤ) - 1) := by
    rcases abs_cases ((c : ℤ) - a) with ⟨h1, _⟩ | ⟨h1, _⟩ <;> omega
  have h0 : (0 : ℤ) ≤ (a : ℤ) + c + |(c : ℤ) - a| := by positivity
  have hsq := pow_le_pow_left₀ h0 hd 2
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, jz2, Matrix.cons_val_zero,
    Matrix.cons_val_succ, abs_mul, abs_pow, abs_neg, Nat.abs_cast, abs_two]
  nlinarith [hsq]

theorem jz3_abs {b a c : ℕ} (ha : a < b) (hc : c < b) :
    ∑ t, |jz3 (a : ℤ) (c : ℤ) t| ≤ (2 * ((b : ℤ) - 1)) ^ 3 := by
  have hd : (a : ℤ) + c + |(c : ℤ) - a| ≤ 2 * ((b : ℤ) - 1) := by
    rcases abs_cases ((c : ℤ) - a) with ⟨h1, _⟩ | ⟨h1, _⟩ <;> omega
  have h0 : (0 : ℤ) ≤ (a : ℤ) + c + |(c : ℤ) - a| := by positivity
  have hcu := pow_le_pow_left₀ h0 hd 3
  have h3 : |(3 : ℤ)| = 3 := abs_of_pos (by norm_num)
  have h6 : |(6 : ℤ)| = 6 := abs_of_pos (by norm_num)
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, jz3, Matrix.cons_val_zero,
    Matrix.cons_val_succ, abs_mul, abs_pow, abs_neg, Nat.abs_cast, h3, h6]
  nlinarith [hcu]

/-- **the square digit at a position 3 above the last junction** is the label `sLab`, or the
phase vanishes (then `m ∣ X`, the label is `0` and the digit is `0` or `b - 1`) -/
theorem sq_dig {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hfree : ∀ t, je2 u v t ≤ k → je2 u v t + 3 ≤ k) :
    Niceness.dig b (n ^ 2) k = sLab b (X2 u v a c k) (U2 u v a c k) k ∨
      (Niceness.dig b (n ^ 2) k = b - 1 ∧ sLab b (X2 u v a c k) (U2 u v a c k) k = 0 ∧
        ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c k) := by
  have hcast : ((b - 1 : ℕ) : ℤ) = (b : ℤ) - 1 := by omega
  obtain ⟨h1, h2⟩ := dig_of_junctions (N := n ^ 2) (p := 2) hb (Or.inl rfl) (je2 u v)
    (jz2 a c) (tworun_exp2 hT) (jz2_abs ha hc) (fun t ht => by have := hfree t ht; omega)
  have hmod := Zhi_mod_sq (b - 1) (je2 u v) (jz2 a c) k
  rw [show b - 1 + 1 = b by omega] at hmod
  by_cases hd : ((b : ℤ) - 1) ^ 2 ∣ Zhi b (je2 u v) (jz2 a c) k
  · have hs : (((b - 1 : ℕ) : ℤ)) ^ 2 ∣ sY (b - 1) (X2 u v a c k) (U2 u v a c k) k := by
      have e : sY (b - 1) (X2 u v a c k) (U2 u v a c k) k
          = Zhi b (je2 u v) (jz2 a c) k
            - (Zhi b (je2 u v) (jz2 a c) k
              - sY (b - 1) (JX (je2 u v) (jz2 a c) k) (JU (je2 u v) (jz2 a c) k) k) := by
        unfold X2 U2; ring
      rw [e]
      exact dvd_sub (hcast ▸ hd) hmod
    have hl : sLab b (X2 u v a c k) (U2 u v a c k) k = 0 := bdig_zero hs
    rcases h2 hd with h | h
    · left; rw [h, hl]
    · right
      refine ⟨h, hl, ?_⟩
      -- the zero phase forces `m ∣ X` (as in `sLab_zero_phase`)
      have hs1 : ((b - 1 : ℕ) : ℤ) ∣ sY (b - 1) (X2 u v a c k) (U2 u v a c k) k :=
        dvd_trans (dvd_pow_self _ two_ne_zero) hs
      have e : X2 u v a c k = sY (b - 1) (X2 u v a c k) (U2 u v a c k) k
          - ((b - 1 : ℕ) : ℤ) * (U2 u v a c k - ((k : ℤ) + 1) * X2 u v a c k) := by
        unfold sY; ring
      rw [e]
      exact dvd_sub hs1 (dvd_mul_right _ _)
  · left
    rw [h1 hd]
    exact bdig_congr hmod

/-- **the cube digit at a position 4 above the last junction** is the label `qLab`, or the phase
vanishes -/
theorem cube_dig {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hfree : ∀ t, je3 u v t ≤ k → je3 u v t + 4 ≤ k) :
    Niceness.dig b (n ^ 3) k
        = qLab b (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k ∨
      (Niceness.dig b (n ^ 3) k = b - 1 ∧
        qLab b (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k = 0 ∧
        ((b - 1 : ℕ) : ℤ) ∣ X3 u v a c k) := by
  have hcast : ((b - 1 : ℕ) : ℤ) = (b : ℤ) - 1 := by omega
  obtain ⟨h1, h2⟩ := dig_of_junctions (N := n ^ 3) (p := 3) hb (Or.inr rfl) (je3 u v)
    (jz3 a c) (tworun_exp3 hT) (jz3_abs ha hc) (fun t ht => by have := hfree t ht; omega)
  have hmod := Zhi_mod_cube (b - 1) (je3 u v) (jz3 a c) k
  rw [show b - 1 + 1 = b by omega] at hmod
  by_cases hd : ((b : ℤ) - 1) ^ 3 ∣ Zhi b (je3 u v) (jz3 a c) k
  · have hs : (((b - 1 : ℕ) : ℤ)) ^ 3
        ∣ qY (b - 1) (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k := by
      have e : qY (b - 1) (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k
          = Zhi b (je3 u v) (jz3 a c) k
            - (Zhi b (je3 u v) (jz3 a c) k
              - qY (b - 1) (JX (je3 u v) (jz3 a c) k) (JU (je3 u v) (jz3 a c) k)
                (JA (je3 u v) (jz3 a c) k)
                (-(JU (je3 u v) (jz3 a c) k - 2 * JX (je3 u v) (jz3 a c) k)) k) := by
        unfold B3 X3 U3 A3; ring
      rw [e]
      exact dvd_sub (hcast ▸ hd) hmod
    have hl : qLab b (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k = 0 :=
      bdig_zero hs
    rcases h2 hd with h | h
    · left; rw [h, hl]
    · right
      refine ⟨h, hl, ?_⟩
      -- the zero phase forces `m ∣ X` (as in `qLab_zero_phase`)
      have hs1 : ((b - 1 : ℕ) : ℤ)
          ∣ qY (b - 1) (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k :=
        dvd_trans (dvd_pow_self _ (by norm_num)) hs
      have e : X3 u v a c k
          = qY (b - 1) (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k
            - ((b - 1 : ℕ) : ℤ) * (U3 u v a c k - ((k : ℤ) + 1) * X3 u v a c k)
            - ((b - 1 : ℕ) : ℤ) ^ 2 * (A3 u v a c k + B3 u v a c k * k
              + X3 u v a c k * ((k.choose 2 : ℕ) : ℤ)) := by
        unfold qY; ring
      rw [e]
      exact dvd_sub (dvd_sub hs1 (dvd_mul_right _ _))
        (Dvd.dvd.mul_right (dvd_pow_self _ two_ne_zero) _)
  · left
    rw [h1 hd]
    exact bdig_congr hmod

/-- a vanishing phase forces `m ∣ X` (so blocks with `m ∤ X` have no zero phase) -/
theorem sLab_zero_phase {b : ℕ} (X U : ℤ) (k : ℕ)
    (h : (((b - 1 : ℕ) : ℤ)) ^ 2 ∣ sY (b - 1) X U k) : ((b - 1 : ℕ) : ℤ) ∣ X := by
  have h1 : ((b - 1 : ℕ) : ℤ) ∣ sY (b - 1) X U k := dvd_trans (dvd_pow_self _ two_ne_zero) h
  have e : X = sY (b - 1) X U k - ((b - 1 : ℕ) : ℤ) * (U - ((k : ℤ) + 1) * X) := by
    unfold sY; ring
  rw [e]
  exact dvd_sub h1 (dvd_mul_right _ _)

theorem qLab_zero_phase {b : ℕ} (X U α β : ℤ) (k : ℕ)
    (h : (((b - 1 : ℕ) : ℤ)) ^ 3 ∣ qY (b - 1) X U α β k) : ((b - 1 : ℕ) : ℤ) ∣ X := by
  have h1 : ((b - 1 : ℕ) : ℤ) ∣ qY (b - 1) X U α β k :=
    dvd_trans (dvd_pow_self _ (by norm_num)) h
  have e : X = qY (b - 1) X U α β k - ((b - 1 : ℕ) : ℤ) * (U - ((k : ℤ) + 1) * X)
      - ((b - 1 : ℕ) : ℤ) ^ 2 * (α + β * k + X * ((k.choose 2 : ℕ) : ℤ)) := by
    unfold qY; ring
  rw [e]
  exact dvd_sub (dvd_sub h1 (dvd_mul_right _ _))
    (Dvd.dvd.mul_right (dvd_pow_self _ two_ne_zero) _)

/-! ### The coefficient `X` on the intervals that the proof names (PROOF §5) -/

theorem X2_top {u v a c k : ℕ} (h1 : (u + v) + v ≤ k) (h2 : k < 2 * (u + v)) :
    X2 u v a c k = (a : ℤ) ^ 2 := by
  have e0 : k < 2 * (u + v) := by omega
  have e1 : ¬ k < (u + v) + v := by omega
  have e2 : ¬ k < 2 * v := by omega
  have e3 : ¬ k < u + v := by omega
  have e4 : ¬ k < v := by omega
  simp [X2, JX, Fin.sum_univ_succ, je2, jz2, e0, e1, e2, e3, e4]

theorem X2_bot {u v a c k : ℕ} (h : k < v) : X2 u v a c k = -(c : ℤ) ^ 2 := by
  have e0 : k < 2 * (u + v) := by omega
  have e1 : k < (u + v) + v := by omega
  have e2 : k < 2 * v := by omega
  have e3 : k < u + v := by omega
  have e4 : k < v := by omega
  simp [X2, JX, Fin.sum_univ_succ, je2, jz2, e0, e1, e2, e3, e4]
  ring

theorem X3_top {u v a c k : ℕ} (h1 : 2 * (u + v) + v ≤ k) (h2 : k < 3 * (u + v)) :
    X3 u v a c k = (a : ℤ) ^ 3 := by
  have e0 : k < 3 * (u + v) := by omega
  have e1 : ¬ k < 2 * (u + v) + v := by omega
  have e2 : ¬ k < (u + v) + 2 * v := by omega
  have e3 : ¬ k < 3 * v := by omega
  have e4 : ¬ k < 2 * (u + v) := by omega
  have e5 : ¬ k < (u + v) + v := by omega
  have e6 : ¬ k < 2 * v := by omega
  have e7 : ¬ k < u + v := by omega
  have e8 : ¬ k < v := by omega
  simp [X3, JX, Fin.sum_univ_succ, je3, jz3, e0, e1, e2, e3, e4, e5, e6, e7, e8]

theorem X3_bot {u v a c k : ℕ} (h : k < v) : X3 u v a c k = (c : ℤ) ^ 3 := by
  have e0 : k < 3 * (u + v) := by omega
  have e1 : k < 2 * (u + v) + v := by omega
  have e2 : k < (u + v) + 2 * v := by omega
  have e3 : k < 3 * v := by omega
  have e4 : k < 2 * (u + v) := by omega
  have e5 : k < (u + v) + v := by omega
  have e6 : k < 2 * v := by omega
  have e7 : k < u + v := by omega
  have e8 : k < v := by omega
  simp [X3, JX, Fin.sum_univ_succ, je3, jz3, e0, e1, e2, e3, e4, e5, e6, e7, e8]
  ring

/-- `X₁ = c²(3a - 2c)` on `[v, v + min u v)` -/
theorem X3_mid_lo {u v a c k : ℕ} (h1 : v ≤ k) (h2 : k < v + min u v) :
    X3 u v a c k = (c : ℤ) ^ 2 * (3 * a - 2 * c) := by
  have e0 : k < 3 * (u + v) := by omega
  have e1 : k < 2 * (u + v) + v := by omega
  have e2 : k < (u + v) + 2 * v := by omega
  have e3 : k < 3 * v := by omega
  have e4 : k < 2 * (u + v) := by omega
  have e5 : k < (u + v) + v := by omega
  have e6 : k < 2 * v := by omega
  have e7 : k < u + v := by omega
  have e8 : ¬ k < v := by omega
  simp [X3, JX, Fin.sum_univ_succ, je3, jz3, e0, e1, e2, e3, e4, e5, e6, e7, e8]
  ring

/-- `X₇ = a²(3c - 2a)` on `[2L + v - min u v, 2L + v)` -/
theorem X3_mid_hi {u v a c k : ℕ} (h1 : 2 * (u + v) + v ≤ k + min u v)
    (h2 : k < 2 * (u + v) + v) : X3 u v a c k = (a : ℤ) ^ 2 * (3 * c - 2 * a) := by
  have e0 : k < 3 * (u + v) := by omega
  have e1 : k < 2 * (u + v) + v := by omega
  have e2 : ¬ k < (u + v) + 2 * v := by omega
  have e3 : ¬ k < 3 * v := by omega
  have e4 : ¬ k < 2 * (u + v) := by omega
  have e5 : ¬ k < (u + v) + v := by omega
  have e6 : ¬ k < 2 * v := by omega
  have e7 : ¬ k < u + v := by omega
  have e8 : ¬ k < v := by omega
  simp [X3, JX, Fin.sum_univ_succ, je3, jz3, e0, e1, e2, e3, e4, e5, e6, e7, e8]
  ring

/-- short low run (`3v < L`): the gap `[3v, L)` -/
theorem X3_gap_hi1 {u v a c k : ℕ} (h1 : 3 * v ≤ k) (h2 : k < u + v) :
    X3 u v a c k = (a : ℤ) ^ 3 := by
  have e0 : k < 3 * (u + v) := by omega
  have e1 : k < 2 * (u + v) + v := by omega
  have e2 : k < (u + v) + 2 * v := by omega
  have e3 : ¬ k < 3 * v := by omega
  have e4 : k < 2 * (u + v) := by omega
  have e5 : k < (u + v) + v := by omega
  have e6 : ¬ k < 2 * v := by omega
  have e7 : k < u + v := by omega
  have e8 : ¬ k < v := by omega
  simp [X3, JX, Fin.sum_univ_succ, je3, jz3, e0, e1, e2, e3, e4, e5, e6, e7, e8]
  ring

/-- short low run: the gap `[L + 2v, 2L)` -/
theorem X3_gap_hi2 {u v a c k : ℕ} (h1 : (u + v) + 2 * v ≤ k) (h2 : k < 2 * (u + v)) :
    X3 u v a c k = -(2 * (a : ℤ) ^ 3) := by
  have e0 : k < 3 * (u + v) := by omega
  have e1 : k < 2 * (u + v) + v := by omega
  have e2 : ¬ k < (u + v) + 2 * v := by omega
  have e3 : ¬ k < 3 * v := by omega
  have e4 : k < 2 * (u + v) := by omega
  have e5 : ¬ k < (u + v) + v := by omega
  have e6 : ¬ k < 2 * v := by omega
  have e7 : ¬ k < u + v := by omega
  have e8 : ¬ k < v := by omega
  simp [X3, JX, Fin.sum_univ_succ, je3, jz3, e0, e1, e2, e3, e4, e5, e6, e7, e8]
  ring

/-- short high run (`2u < v`): the gap `[v + u, 2v)` -/
theorem X3_gap_lo1 {u v a c k : ℕ} (h1 : v + u ≤ k) (h2 : k < 2 * v) :
    X3 u v a c k = -(2 * (c : ℤ) ^ 3) := by
  have e0 : k < 3 * (u + v) := by omega
  have e1 : k < 2 * (u + v) + v := by omega
  have e2 : k < (u + v) + 2 * v := by omega
  have e3 : k < 3 * v := by omega
  have e4 : k < 2 * (u + v) := by omega
  have e5 : k < (u + v) + v := by omega
  have e6 : k < 2 * v := by omega
  have e7 : ¬ k < u + v := by omega
  have e8 : ¬ k < v := by omega
  simp [X3, JX, Fin.sum_univ_succ, je3, jz3, e0, e1, e2, e3, e4, e5, e6, e7, e8]
  ring

/-- short high run: the gap `[2L, 3v)` -/
theorem X3_gap_lo2 {u v a c k : ℕ} (h1 : 2 * (u + v) ≤ k) (h2 : k < 3 * v) :
    X3 u v a c k = (c : ℤ) ^ 3 := by
  have e0 : k < 3 * (u + v) := by omega
  have e1 : k < 2 * (u + v) + v := by omega
  have e2 : k < (u + v) + 2 * v := by omega
  have e3 : k < 3 * v := by omega
  have e4 : ¬ k < 2 * (u + v) := by omega
  have e5 : ¬ k < (u + v) + v := by omega
  have e6 : ¬ k < 2 * v := by omega
  have e7 : ¬ k < u + v := by omega
  have e8 : ¬ k < v := by omega
  simp [X3, JX, Fin.sum_univ_succ, je3, jz3, e0, e1, e2, e3, e4, e5, e6, e7, e8]
  ring

/-- the ten cube coefficients `jz3 t` as cubic forms in the monomials `a³, a²c, ac², c³` -/
theorem xv_jz3_split (a c : ℤ) (t : Fin 10) :
    jz3 a c t = (![1, -3, 3, -1, 0, 0, 0, 0, 0, 0] : Fin 10 → ℤ) t * a ^ 3
      + (![0, 3, -6, 3, -3, 6, -3, 0, 0, 0] : Fin 10 → ℤ) t * (a ^ 2 * c)
      + (![0, 0, 3, -3, 0, -6, 6, 3, -3, 0] : Fin 10 → ℤ) t * (a * c ^ 2)
      + (![0, 0, 0, 1, 0, 0, -3, 0, 3, -1] : Fin 10 → ℤ) t * c ^ 3 := by
  fin_cases t <;> simp [jz3] <;> ring

/-- `|[P] x| ≤ |x|` -/
theorem xv_abs_ite_le (P : Prop) [Decidable P] (x : ℤ) : |(if P then x else 0)| ≤ |x| := by
  split_ifs <;> simp

/-- every cube coefficient is a cubic form in `a`, `c` with absolute coefficient sum at most 64 -/
theorem X3_form (u v a c k : ℕ) :
    ∃ x₀ x₁ x₂ x₃ : ℤ, X3 u v a c k
        = x₀ * (a : ℤ) ^ 3 + x₁ * ((a : ℤ) ^ 2 * c) + x₂ * ((a : ℤ) * (c : ℤ) ^ 2) + x₃ * (c : ℤ) ^ 3 ∧
      |x₀| + |x₁| + |x₂| + |x₃| ≤ 64 := by
  refine ⟨∑ t, if k < je3 u v t then (![1, -3, 3, -1, 0, 0, 0, 0, 0, 0] : Fin 10 → ℤ) t else 0,
    ∑ t, if k < je3 u v t then (![0, 3, -6, 3, -3, 6, -3, 0, 0, 0] : Fin 10 → ℤ) t else 0,
    ∑ t, if k < je3 u v t then (![0, 0, 3, -3, 0, -6, 6, 3, -3, 0] : Fin 10 → ℤ) t else 0,
    ∑ t, if k < je3 u v t then (![0, 0, 0, 1, 0, 0, -3, 0, 3, -1] : Fin 10 → ℤ) t else 0, ?_, ?_⟩
  · simp only [X3, JX, Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun t _ => ?_)
    split_ifs
    · exact xv_jz3_split _ _ t
    · ring
  · have hb : ∀ w : Fin 10 → ℤ,
        |∑ t, if k < je3 u v t then w t else 0| ≤ ∑ t, |w t| := fun w =>
      (Finset.abs_sum_le_sum_abs _ _).trans
        (Finset.sum_le_sum fun t _ => xv_abs_ite_le _ _)
    refine (add_le_add (add_le_add (add_le_add (hb _) (hb _)) (hb _)) (hb _)).trans ?_
    simp [Fin.sum_univ_succ]

end F12B
