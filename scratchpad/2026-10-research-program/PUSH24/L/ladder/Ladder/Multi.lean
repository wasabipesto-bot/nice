import Mathlib

/-!
# Ladder.Multi: the multinomial point probabilities without Stirling (J7)

Skeleton S0 (BLUEPRINT-L §2.2, §6). Statements as in the blueprint; `sorry` where not yet proved.
-/

set_option linter.unusedVariables false

open Finset

namespace Ladder

/-- the central multinomial probability `b!/((b/m)!^m m^b)` -/
noncomputable def Mcen (b m : ℕ) : ℝ :=
  (b.factorial : ℝ) / (((b / m).factorial : ℝ) ^ m * (m : ℝ) ^ b)

theorem pair_ge (a m i : ℕ) (hi : i + 1 < m) :
    a * (a + m) ≤ (a + 1 + i) * (a + 1 + (m - 1 - 1 - i)) := by
  obtain ⟨k, rfl⟩ : ∃ k, m = i + 2 + k := ⟨m - i - 2, by omega⟩
  have : i + 2 + k - 1 - 1 - i = k := by omega
  rw [this]; nlinarith

theorem prod_sq_ge (a m : ℕ) :
    (a * (a + m)) ^ (m - 1) ≤ (∏ i ∈ range (m - 1), (a + 1 + i)) ^ 2 := by
  have hrefl : ∏ i ∈ range (m - 1), (a + 1 + (m - 1 - 1 - i)) = ∏ i ∈ range (m - 1), (a + 1 + i) :=
    Finset.prod_range_reflect (fun i => a + 1 + i) (m - 1)
  rw [sq]
  nth_rewrite 2 [← hrefl]
  rw [← Finset.prod_mul_distrib]
  calc (a * (a + m)) ^ (m - 1) = ∏ _i ∈ range (m - 1), a * (a + m) := by simp
    _ ≤ ∏ i ∈ range (m - 1), (a + 1 + i) * (a + 1 + (m - 1 - 1 - i)) :=
        Finset.prod_le_prod fun i hi =>
          pair_ge a m i (by have := Finset.mem_range.1 hi; omega)

/-- `P(B)²·B^(m−1)` is nondecreasing in `B`, where `P(B) = (mB)!/(B!^m m^(mB))` -/
theorem central_mult_sq (m B : ℕ) (hm : 1 ≤ m) (hB : 1 ≤ B) :
    m.factorial ^ 2 * B.factorial ^ (2 * m) * m ^ (2 * (m * B))
      ≤ (m * B).factorial ^ 2 * B ^ (m - 1) * m ^ (2 * m) := by
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  induction B, hB using Nat.le_induction with
  | base => simp
  | succ B hB ih =>
    have hfac : ((k + 1) * (B + 1)).factorial
        = ((k + 1) * B).factorial *
          ((∏ i ∈ range k, ((k + 1) * B + 1 + i)) * ((k + 1) * B + (k + 1))) := by
      have h1 := Nat.factorial_mul_ascFactorial ((k + 1) * B) (k + 1)
      rw [Nat.ascFactorial_eq_prod_range, Finset.prod_range_succ] at h1
      rw [show (k + 1) * (B + 1) = (k + 1) * B + (k + 1) by ring, ← h1,
        show (k + 1) * B + 1 + k = (k + 1) * B + (k + 1) by ring]
    have hP := prod_sq_ge ((k + 1) * B) (k + 1)
    simp only [Nat.add_sub_cancel] at hP
    have hbase : ((k + 1) * B * ((k + 1) * B + (k + 1))) ^ k
        = (k + 1) ^ (2 * k) * B ^ k * (B + 1) ^ k := by
      rw [show (k + 1) * B * ((k + 1) * B + (k + 1)) = (k + 1) ^ 2 * B * (B + 1) by ring,
        mul_pow, mul_pow, ← pow_mul]
    have key : (k + 1).factorial ^ 2 * ((B + 1) ^ (2 * (k + 1)) * B.factorial ^ (2 * (k + 1)))
          * (k + 1) ^ (2 * ((k + 1) * (B + 1)))
        = ((k + 1).factorial ^ 2 * B.factorial ^ (2 * (k + 1)) * (k + 1) ^ (2 * ((k + 1) * B)))
          * ((B + 1) ^ (2 * (k + 1)) * (k + 1) ^ (2 * (k + 1))) := by ring
    have key2 : (((k + 1) * B).factorial ^ 2 * B ^ k * (k + 1) ^ (2 * (k + 1)))
          * ((B + 1) ^ (2 * (k + 1)) * (k + 1) ^ (2 * (k + 1)))
        = ((k + 1) * B).factorial ^ 2 * ((k + 1) * B * ((k + 1) * B + (k + 1))) ^ k
          * ((k + 1) * B + (k + 1)) ^ 2 * (B + 1) ^ k * (k + 1) ^ (2 * (k + 1)) := by
      rw [hbase]; ring
    rw [hfac, Nat.factorial_succ B, mul_pow, key]
    calc _ ≤ (((k + 1) * B).factorial ^ 2 * B ^ k * (k + 1) ^ (2 * (k + 1)))
          * ((B + 1) ^ (2 * (k + 1)) * (k + 1) ^ (2 * (k + 1))) := Nat.mul_le_mul_right _ ih
      _ = _ := key2
      _ ≤ ((k + 1) * B).factorial ^ 2 * (∏ i ∈ range k, ((k + 1) * B + 1 + i)) ^ 2
          * ((k + 1) * B + (k + 1)) ^ 2 * (B + 1) ^ k * (k + 1) ^ (2 * (k + 1)) := by gcongr
      _ = _ := by ring

theorem Mcen_pos {b m : ℕ} (hm : 1 ≤ m) : 0 < Mcen b m := by
  unfold Mcen
  have h1 : (0 : ℝ) < (b.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos b
  have h2 : (0 : ℝ) < ((b / m).factorial : ℝ) := by exact_mod_cast Nat.factorial_pos _
  have h3 : (0 : ℝ) < (m : ℝ) := by exact_mod_cast (by omega : 0 < m)
  positivity

theorem Mcen_sq_lower {b m : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b) :
    ((m.factorial : ℝ) / (m : ℝ) ^ m) ^ 2 / (((b / m : ℕ) : ℝ)) ^ (m - 1) ≤ Mcen b m ^ 2 := by
  obtain ⟨B, rfl⟩ := hmb
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B (by omega)
  have hB : 1 ≤ B := by
    rcases Nat.eq_zero_or_pos B with h | h
    · subst h; simp at hb
    · exact h
  unfold Mcen
  rw [hdiv]
  have key := central_mult_sq m B hm hB
  have keyR : ((m.factorial : ℝ)) ^ 2 * (B.factorial : ℝ) ^ (2 * m) * (m : ℝ) ^ (2 * (m * B))
      ≤ ((m * B).factorial : ℝ) ^ 2 * (B : ℝ) ^ (m - 1) * (m : ℝ) ^ (2 * m) := by
    exact_mod_cast key
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hB0 : (0 : ℝ) < B := by exact_mod_cast hB
  have hBf : (0 : ℝ) < (B.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos B
  have e1 : ((B.factorial : ℝ) ^ m * (m : ℝ) ^ (m * B)) ^ 2
      = (B.factorial : ℝ) ^ (2 * m) * (m : ℝ) ^ (2 * (m * B)) := by
    rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm m 2, mul_comm (m * B) 2]
  have e2 : ((m : ℝ) ^ m) ^ 2 = (m : ℝ) ^ (2 * m) := by rw [← pow_mul, mul_comm]
  rw [div_pow, div_pow, div_div, div_le_div_iff₀ (by positivity) (by positivity), e1, e2]
  calc (m.factorial : ℝ) ^ 2 * ((B.factorial : ℝ) ^ (2 * m) * (m : ℝ) ^ (2 * (m * B)))
      = (m.factorial : ℝ) ^ 2 * (B.factorial : ℝ) ^ (2 * m) * (m : ℝ) ^ (2 * (m * B)) := by ring
    _ ≤ ((m * B).factorial : ℝ) ^ 2 * (B : ℝ) ^ (m - 1) * (m : ℝ) ^ (2 * m) := keyR
    _ = ((m * B).factorial : ℝ) ^ 2 * ((m : ℝ) ^ (2 * m) * (B : ℝ) ^ (m - 1)) := by ring

theorem Mcen_lower {b m : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b) :
    (m.factorial : ℝ) / (m : ℝ) ^ m / Real.sqrt ((b : ℝ) ^ (m - 1)) ≤ Mcen b m := by
  have h := Mcen_sq_lower hm hmb hb
  have hP := (Mcen_pos (b := b) hm).le
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb
  have hBb : (((b / m : ℕ)) : ℝ) ≤ b := by exact_mod_cast Nat.div_le_self b m
  have hB0 : (0 : ℝ) < ((b / m : ℕ) : ℝ) := by
    exact_mod_cast Nat.div_pos (Nat.le_of_dvd hb hmb) (by omega)
  have hs : 0 < Real.sqrt ((b : ℝ) ^ (m - 1)) := Real.sqrt_pos.2 (by positivity)
  have h2 : ((m.factorial : ℝ) / (m : ℝ) ^ m / Real.sqrt ((b : ℝ) ^ (m - 1))) ^ 2
      ≤ Mcen b m ^ 2 := by
    rw [div_pow _ (Real.sqrt _), Real.sq_sqrt (by positivity)]
    refine le_trans ?_ h
    exact div_le_div_of_nonneg_left (by positivity) (by positivity)
      (pow_le_pow_left₀ hB0.le hBb _)
  exact (pow_le_pow_iff_left₀ (by positivity) hP two_ne_zero).1 h2

theorem Mcen_ge_pow {b m : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : m ^ 2 ≤ b) :
    1 / (b : ℝ) ^ m ≤ Mcen b m := by
  have hb0 : 0 < b := lt_of_lt_of_le (by positivity) hb
  have h := Mcen_sq_lower hm hmb hb0
  have hP := (Mcen_pos (b := b) hm).le
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb0
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast hb0
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hBb : (((b / m : ℕ)) : ℝ) ≤ b := by exact_mod_cast Nat.div_le_self b m
  have hB0 : (0 : ℝ) < ((b / m : ℕ) : ℝ) := by
    exact_mod_cast Nat.div_pos (Nat.le_of_dvd hb0 hmb) (by omega)
  have hf : (1 : ℝ) ≤ (m.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos m
  have hmb2 : (m : ℝ) ^ 2 ≤ b := by exact_mod_cast hb
  have h2 : (1 / (b : ℝ) ^ m) ^ 2 ≤ Mcen b m ^ 2 := by
    refine le_trans ?_ h
    rw [div_pow, div_pow, div_div, one_pow, div_le_div_iff₀ (by positivity) (by positivity)]
    have e1 : ((m : ℝ) ^ m) ^ 2 = ((m : ℝ) ^ 2) ^ m := by rw [← pow_mul, ← pow_mul, mul_comm]
    have h3 : ((m : ℝ) ^ m) ^ 2 ≤ (b : ℝ) ^ m := by
      rw [e1]; exact pow_le_pow_left₀ (by positivity) hmb2 m
    have h4 : (((b / m : ℕ)) : ℝ) ^ (m - 1) ≤ (b : ℝ) ^ m :=
      (pow_le_pow_left₀ hB0.le hBb _).trans (pow_le_pow_right₀ hb1 (by omega))
    have h5 : (1 : ℝ) ≤ (m.factorial : ℝ) ^ 2 := by nlinarith
    calc 1 * (((m : ℝ) ^ m) ^ 2 * (((b / m : ℕ)) : ℝ) ^ (m - 1))
        ≤ 1 * ((b : ℝ) ^ m * (b : ℝ) ^ m) := by gcongr
      _ = 1 * ((b : ℝ) ^ m) ^ 2 := by ring
      _ ≤ (m.factorial : ℝ) ^ 2 * ((b : ℝ) ^ m) ^ 2 := by gcongr
  exact (pow_le_pow_iff_left₀ (by positivity) hP two_ne_zero).1 h2

/-- the exact ratio of a shifted multinomial probability to the central one -/
theorem mult_ratio {b m E : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (v : ℕ → ℕ)
    (hv : ∑ c ∈ range m, v c = E) (hE : m * E ≤ b) :
    (Nat.multinomial (range m) (fun c => b / m - v c) : ℝ) / (m : ℝ) ^ (b - E)
        * (b.descFactorial E : ℝ)
      = Mcen b m * ((m : ℝ) ^ E * ∏ c ∈ range m, ((b / m).descFactorial (v c) : ℝ)) := by
  obtain ⟨B, rfl⟩ := hmb
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B (by omega)
  unfold Mcen
  rw [hdiv]
  have hEB : E ≤ B := Nat.le_of_mul_le_mul_left hE (by omega)
  have hvc : ∀ c ∈ range m, v c ≤ B := fun c hc =>
    (hv ▸ Finset.single_le_sum (f := v) (fun i _ => Nat.zero_le _) hc).trans hEB
  have hEb : E ≤ m * B := le_trans (Nat.le_mul_of_pos_left E (by omega)) hE
  -- the sum of the shifted vector
  have hsum : ∑ c ∈ range m, (B - v c) = m * B - E := by
    have h1 : ∑ c ∈ range m, (B - v c) + ∑ c ∈ range m, v c = m * B := by
      rw [← Finset.sum_add_distrib]
      rw [Finset.sum_congr rfl (fun c hc => Nat.sub_add_cancel (hvc c hc))]
      simp
    omega
  -- the three factorial identities
  have h1 := Nat.multinomial_spec (range m) (fun c => B - v c)
  rw [hsum] at h1
  have h2 : (∏ c ∈ range m, (B - v c).factorial) * ∏ c ∈ range m, B.descFactorial (v c)
      = B.factorial ^ m := by
    rw [← Finset.prod_mul_distrib,
      Finset.prod_congr rfl (fun c hc => Nat.factorial_mul_descFactorial (hvc c hc))]
    simp
  have h3 := Nat.factorial_mul_descFactorial hEb
  have hpow : (m : ℝ) ^ (m * B) = (m : ℝ) ^ (m * B - E) * (m : ℝ) ^ E := by
    rw [← pow_add, Nat.sub_add_cancel hEb]
  have h1R : ((∏ c ∈ range m, (B - v c).factorial : ℕ) : ℝ)
      * (Nat.multinomial (range m) (fun c => B - v c) : ℝ) = ((m * B - E).factorial : ℝ) := by
    exact_mod_cast h1
  have h2R : ((∏ c ∈ range m, (B - v c).factorial : ℕ) : ℝ)
      * ∏ c ∈ range m, ((B.descFactorial (v c) : ℕ) : ℝ) = (B.factorial : ℝ) ^ m := by
    exact_mod_cast h2
  have h3R : ((m * B - E).factorial : ℝ) * ((m * B).descFactorial E : ℝ)
      = ((m * B).factorial : ℝ) := by exact_mod_cast h3
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hF0 : (0 : ℝ) < ((∏ c ∈ range m, (B - v c).factorial : ℕ) : ℝ) := by
    exact_mod_cast Finset.prod_pos fun c _ => Nat.factorial_pos _
  have hBf : (0 : ℝ) < (B.factorial : ℝ) ^ m := by
    exact pow_pos (by exact_mod_cast Nat.factorial_pos B) m
  rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_eq_div_iff (by positivity) (by positivity)]
  rw [← h3R, ← h1R, ← h2R, hpow]
  ring

/-- the edge shift: a multinomial point probability `E` digits short of the centre -/
theorem mult_shift {b m E : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b) (v : ℕ → ℕ)
    (hv : ∑ c ∈ range m, v c = E) (hE : m * E ≤ b) :
    Mcen b m * (1 - ((m * E ^ 2 : ℕ) : ℝ) / b)
        ≤ (Nat.multinomial (range m) (fun c => b / m - v c) : ℝ) / (m : ℝ) ^ (b - E) ∧
      (Nat.multinomial (range m) (fun c => b / m - v c) : ℝ) / (m : ℝ) ^ (b - E)
        * (1 - ((E ^ 2 : ℕ) : ℝ) / b) ≤ Mcen b m := by
  have hratio := mult_ratio hm hmb v hv hE
  have hP0 : 0 < Mcen b m := Mcen_pos hm
  obtain ⟨B, rfl⟩ := hmb
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B (by omega)
  rw [hdiv] at hratio ⊢
  have hEB : E ≤ B := Nat.le_of_mul_le_mul_left hE (by omega)
  have hvc : ∀ c ∈ range m, v c ≤ E := fun c hc =>
    hv ▸ Finset.single_le_sum (f := v) (fun i _ => Nat.zero_le _) hc
  have hEb : E ≤ m * B := le_trans (Nat.le_mul_of_pos_left E (by omega)) hE
  -- natural-number bounds for the product of falling factorials
  have hlow : (B - E) ^ E ≤ ∏ c ∈ range m, B.descFactorial (v c) := by
    calc (B - E) ^ E = ∏ c ∈ range m, (B - E) ^ v c := by
          rw [Finset.prod_pow_eq_pow_sum, hv]
      _ ≤ ∏ c ∈ range m, B.descFactorial (v c) := Finset.prod_le_prod fun c hc =>
          (Nat.pow_le_pow_left (by have := hvc c hc; omega) _).trans
            (Nat.pow_sub_le_descFactorial B (v c))
  have hupp : ∏ c ∈ range m, B.descFactorial (v c) ≤ B ^ E := by
    calc ∏ c ∈ range m, B.descFactorial (v c) ≤ ∏ c ∈ range m, B ^ v c :=
          Finset.prod_le_prod fun c _ => Nat.descFactorial_le_pow B (v c)
      _ = B ^ E := by rw [Finset.prod_pow_eq_pow_sum, hv]
  have hd1 : (m * B).descFactorial E ≤ (m * B) ^ E := Nat.descFactorial_le_pow _ _
  have hd2 : (m * B - E) ^ E ≤ (m * B).descFactorial E :=
    (Nat.pow_le_pow_left (by omega) _).trans (Nat.pow_sub_le_descFactorial _ _)
  -- the same in ℝ
  set Py : ℝ := (Nat.multinomial (range m) (fun c => B - v c) : ℝ) / (m : ℝ) ^ (m * B - E)
    with hPy
  set P : ℝ := Mcen (m * B) m with hP
  set Dd : ℝ := ∏ c ∈ range m, ((B.descFactorial (v c) : ℕ) : ℝ) with hDd
  set dE : ℝ := ((m * B).descFactorial E : ℝ) with hdE
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hPy0 : 0 ≤ Py := by rw [hPy]; positivity
  have hbb : (0 : ℝ) < ((m * B : ℕ) : ℝ) := by exact_mod_cast hb
  set bb : ℝ := ((m * B : ℕ) : ℝ) with hbbdef
  have hlowR : ((B : ℝ) - E) ^ E ≤ Dd := by
    have : (((B - E) ^ E : ℕ) : ℝ) ≤ ((∏ c ∈ range m, B.descFactorial (v c) : ℕ) : ℝ) := by
      exact_mod_cast hlow
    rw [hDd]; push_cast [Nat.cast_sub hEB] at this ⊢; exact this
  have huppR : Dd ≤ (B : ℝ) ^ E := by
    have : ((∏ c ∈ range m, B.descFactorial (v c) : ℕ) : ℝ) ≤ ((B ^ E : ℕ) : ℝ) := by
      exact_mod_cast hupp
    rw [hDd]; push_cast at this ⊢; exact this
  have hd1R : dE ≤ bb ^ E := by rw [hdE, hbbdef]; exact_mod_cast hd1
  have hd2R : (bb - E) ^ E ≤ dE := by
    have : (((m * B - E) ^ E : ℕ) : ℝ) ≤ (((m * B).descFactorial E : ℕ) : ℝ) := by
      exact_mod_cast hd2
    rw [hdE, hbbdef]; push_cast [Nat.cast_sub hEb] at this ⊢; exact this
  have hbbm : bb = (m : ℝ) * B := by rw [hbbdef]; push_cast; ring
  have hEbb : (E : ℝ) ≤ bb := by rw [hbbdef]; exact_mod_cast hEb
  have hmEbb : (m : ℝ) * E ≤ bb := by rw [hbbdef]; exact_mod_cast hE
  have hEBR : (E : ℝ) ≤ B := by exact_mod_cast hEB
  have hbE : (0 : ℝ) < bb ^ E := pow_pos hbb E
  constructor
  · -- lower bound
    have hbern := one_add_mul_le_pow (a := -((m : ℝ) * E / bb))
      (by rw [neg_le_neg_iff, div_le_iff₀ hbb]; linarith) E
    have h1 : (bb - m * E) ^ E ≤ (m : ℝ) ^ E * Dd := by
      calc (bb - m * E) ^ E = (m : ℝ) ^ E * ((B : ℝ) - E) ^ E := by
            rw [← mul_pow, hbbm]; ring
        _ ≤ (m : ℝ) ^ E * Dd := mul_le_mul_of_nonneg_left hlowR (by positivity)
    have h2 : P * (bb - m * E) ^ E ≤ Py * bb ^ E := by
      calc P * (bb - m * E) ^ E ≤ P * ((m : ℝ) ^ E * Dd) :=
            mul_le_mul_of_nonneg_left h1 hP0.le
        _ = Py * dE := hratio.symm
        _ ≤ Py * bb ^ E := mul_le_mul_of_nonneg_left hd1R hPy0
    have h3 : (bb - m * E) ^ E = (1 + -((m : ℝ) * E / bb)) ^ E * bb ^ E := by
      rw [← mul_pow]; congr 1; field_simp; ring
    have h4 : P * (1 + -((m : ℝ) * E / bb)) ^ E ≤ Py := by
      rw [h3, ← mul_assoc] at h2
      exact le_of_mul_le_mul_right h2 hbE
    have h5 : (1 : ℝ) - ((m * E ^ 2 : ℕ) : ℝ) / bb = 1 + (E : ℝ) * -((m : ℝ) * E / bb) := by
      push_cast; field_simp; ring
    rw [h5]
    exact (mul_le_mul_of_nonneg_left hbern hP0.le).trans h4
  · -- upper bound
    have hbern := one_add_mul_le_pow (a := -((E : ℝ) / bb))
      (by rw [neg_le_neg_iff, div_le_iff₀ hbb]; linarith) E
    have h1 : (m : ℝ) ^ E * Dd ≤ bb ^ E := by
      calc (m : ℝ) ^ E * Dd ≤ (m : ℝ) ^ E * (B : ℝ) ^ E :=
            mul_le_mul_of_nonneg_left huppR (by positivity)
        _ = bb ^ E := by rw [← mul_pow, hbbm]
    have h2 : Py * (bb - E) ^ E ≤ P * bb ^ E := by
      calc Py * (bb - E) ^ E ≤ Py * dE := mul_le_mul_of_nonneg_left hd2R hPy0
        _ = P * ((m : ℝ) ^ E * Dd) := hratio
        _ ≤ P * bb ^ E := mul_le_mul_of_nonneg_left h1 hP0.le
    have h3 : (bb - E) ^ E = (1 + -((E : ℝ) / bb)) ^ E * bb ^ E := by
      rw [← mul_pow]; congr 1; field_simp; ring
    have h4 : Py * (1 + -((E : ℝ) / bb)) ^ E ≤ P := by
      rw [h3, ← mul_assoc] at h2
      exact le_of_mul_le_mul_right h2 hbE
    have h5 : (1 : ℝ) - ((E ^ 2 : ℕ) : ℝ) / bb = 1 + (E : ℝ) * -((E : ℝ) / bb) := by
      push_cast; field_simp; ring
    rw [h5]
    exact (mul_le_mul_of_nonneg_left hbern hPy0).trans h4

end Ladder
