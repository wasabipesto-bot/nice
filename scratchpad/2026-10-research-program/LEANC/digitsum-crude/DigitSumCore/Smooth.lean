import DigitSumCore.Dist

/-!
# Smooth denominators and the stabilisation index (BLUEPRINT §2.7, §3.8; PROOF Lemma 6.1, D5)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `b`-smooth rational: the reduced denominator divides a power of `b` -/
def BSmooth (b : ℕ) (q : ℚ) : Prop := ∃ i : ℕ, q.den ∣ b ^ i

/-- `Λ` is a stabilisation index for `b`-smooth denominators `≤ b^K` -/
def StabIndex (b K Λ : ℕ) : Prop := ∀ δ : ℕ, δ ≤ b ^ K → (∃ i, δ ∣ b ^ i) → δ ∣ b ^ Λ

/-- `x_J = J/(b − 1)` -/
noncomputable def xJ (b J : ℕ) : ℚ := (J : ℚ) / ((b : ℚ) - 1)

/-- if `q·n` is an integer (`0 < n`) then `den q ∣ n` -/
theorem den_dvd_of_mul_eq {q : ℚ} {n : ℕ} (hn : 0 < n) {z : ℤ} (h : q * n = z) : q.den ∣ n := by
  have hn' : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  have hq : q = (z : ℚ) / ((n : ℤ) : ℚ) := by
    rw [Int.cast_natCast, eq_div_iff hn']; exact h
  have hd := Rat.den_dvd z n
  rw [Rat.divInt_eq_div, ← hq] at hd
  exact_mod_cast hd

/-- if `den q ∣ n` then `q·n` is an integer -/
theorem mul_int_of_den_dvd {q : ℚ} {n : ℕ} (h : q.den ∣ n) : ∃ z : ℤ, q * n = z := by
  obtain ⟨k, rfl⟩ := h
  refine ⟨q.num * k, ?_⟩
  push_cast
  rw [← mul_assoc, Rat.mul_den_eq_num]

theorem coprime_pow_sub_one {b : ℕ} (hb : 2 ≤ b) (i : ℕ) : Nat.Coprime (b ^ i) (b - 1) :=
  Nat.Coprime.pow_left i ((Nat.coprime_self_sub_right (by omega : 1 ≤ b)).2 (Nat.coprime_one_right b))

theorem xJ_mul {b : ℕ} (hb : 2 ≤ b) (J : ℕ) : xJ b J * ((b - 1 : ℕ) : ℚ) = ((J : ℤ) : ℚ) := by
  have hb' : (b : ℚ) - 1 ≠ 0 := by
    have : (2 : ℚ) ≤ b := by exact_mod_cast hb
    intro h; linarith
  rw [Nat.cast_sub (by omega : 1 ≤ b), Nat.cast_one, xJ, Int.cast_natCast, div_mul_cancel₀ _ hb']

theorem xJ_fixed {b : ℕ} (hb : 2 ≤ b) (i J : ℕ) : ∃ z : ℤ, (b : ℚ) ^ i * xJ b J - xJ b J = z := by
  obtain ⟨k, hk⟩ := sub_dvd_pow_sub_pow (b : ℤ) 1 i
  refine ⟨J * k, ?_⟩
  have hb' : (b : ℚ) - 1 ≠ 0 := by
    have : (2 : ℚ) ≤ b := by exact_mod_cast hb
    intro h; linarith
  have hk' : (b : ℚ) ^ i - 1 = ((b : ℚ) - 1) * k := by
    have := congrArg (fun x : ℤ => (x : ℚ)) hk
    push_cast at this
    simpa using this
  calc (b : ℚ) ^ i * xJ b J - xJ b J = (J : ℚ) * (((b : ℚ) ^ i - 1) / ((b : ℚ) - 1)) := by
        unfold xJ; ring
    _ = ((J * k : ℤ) : ℚ) := by
        rw [hk', mul_div_cancel_left₀ _ hb']; push_cast; ring

/-- Lemma 6.1 (a) -/
theorem den_sub_xJ_dvd {b : ℕ} (hb : 2 ≤ b) (r : ℚ) (J : ℕ) :
    (r - xJ b J).den ∣ r.den * (b - 1) :=
  Nat.dvd_trans (Rat.sub_den_dvd _ _)
    (Nat.mul_dvd_mul_left _ (den_dvd_of_mul_eq (by omega) (xJ_mul hb J)))

/-- Lemma 6.1 (b), first half -/
theorem smooth_den_dvd {b : ℕ} {r : ℚ} {J : ℕ} (hb : 2 ≤ b) (h : BSmooth b (r - xJ b J)) :
    (r - xJ b J).den ∣ r.den := by
  obtain ⟨i, hi⟩ := h
  exact (Nat.Coprime.coprime_dvd_left hi (coprime_pow_sub_one hb i)).dvd_of_dvd_mul_right
    (den_sub_xJ_dvd hb r J)

/-- Lemma 6.1 (b) with an abstract stabilisation index -/
theorem smooth_stab {b K Λ i J : ℕ} {r : ℚ} (hb : 2 ≤ b) (hS : StabIndex b K Λ)
    (hr : r.den ≤ b ^ K) (h : BSmooth b (r - xJ b J)) (hi : Λ ≤ i) :
    ∃ z : ℤ, (b : ℚ) ^ i * (r - xJ b J) = z := by
  have h1 := smooth_den_dvd hb h
  have h2 : (r - xJ b J).den ≤ b ^ K := (Nat.le_of_dvd r.den_pos h1).trans hr
  have h3 := hS _ h2 h
  obtain ⟨z, hz⟩ := mul_int_of_den_dvd (Nat.dvd_trans h3 (Nat.pow_dvd_pow b hi))
  refine ⟨z, ?_⟩
  rw [mul_comm, ← hz]; push_cast; ring

/-- Lemma 6.1 (d) -/
theorem smooth_unique {b J J' : ℕ} {r : ℚ} (hb : 2 ≤ b) (hJ : J < b - 1) (hJ' : J' < b - 1)
    (h : BSmooth b (r - xJ b J)) (h' : BSmooth b (r - xJ b J')) : J = J' := by
  obtain ⟨i, hi⟩ := h
  obtain ⟨i', hi'⟩ := h'
  set u : ℚ := (r - xJ b J) - (r - xJ b J') with hu
  have hu1 : u.den ∣ b ^ (i + i') := by
    rw [pow_add]; exact Nat.dvd_trans (Rat.sub_den_dvd _ _) (Nat.mul_dvd_mul hi hi')
  have hu2 : u.den ∣ b - 1 := by
    apply den_dvd_of_mul_eq (z := (J' : ℤ) - J) (by omega)
    have e1 := xJ_mul hb J
    have e2 := xJ_mul hb J'
    rw [hu]; push_cast at e1 e2 ⊢
    linear_combination e2 - e1
  have hden : u.den = 1 :=
    Nat.Coprime.eq_one_of_dvd (Nat.Coprime.coprime_dvd_left hu1 (coprime_pow_sub_one hb _)) hu2
  have hnum := (Rat.den_eq_one_iff u).1 hden
  have hbq : (b : ℚ) - 1 ≠ 0 := by
    have : (2 : ℚ) ≤ b := by exact_mod_cast hb
    intro h; linarith
  have key : ((J' : ℚ) - J) = (u.num : ℚ) * ((b : ℚ) - 1) := by
    rw [hnum, hu]; unfold xJ; field_simp; ring
  have key' : (J' : ℤ) - J = u.num * ((b : ℤ) - 1) := by exact_mod_cast key
  have hJz : (J : ℤ) < (b : ℤ) - 1 := by omega
  have hJz' : (J' : ℤ) < (b : ℤ) - 1 := by omega
  rcases lt_trichotomy u.num 0 with hn | hn | hn
  · have : u.num * ((b : ℤ) - 1) ≤ -((b : ℤ) - 1) := by nlinarith
    omega
  · rw [hn] at key'; omega
  · have : u.num * ((b : ℤ) - 1) ≥ (b : ℤ) - 1 := by nlinarith
    omega

/-- Lemma 6.1 (c), first half -/
theorem not_smooth_dist {b J : ℕ} {r : ℚ} (hb : 2 ≤ b) (h : ¬ BSmooth b (r - xJ b J)) (i : ℕ) :
    1 / ((r.den : ℝ) * ((b : ℝ) - 1)) ≤ distInt ((b : ℝ) ^ i * ((r - xJ b J : ℚ) : ℝ)) := by
  set y : ℚ := r - xJ b J with hy
  obtain ⟨z, hz⟩ := mul_int_of_den_dvd (den_sub_xJ_dvd hb r J)
  have hq : 0 < r.den * (b - 1) := Nat.mul_pos r.den_pos (by omega)
  have hcast : ((r.den * (b - 1) : ℕ) : ℝ) = (r.den : ℝ) * ((b : ℝ) - 1) := by
    rw [Nat.cast_mul, Nat.cast_sub (by omega : 1 ≤ b), Nat.cast_one]
  rw [← hcast]
  apply distInt_rat_ge _ _ hq
  · refine ⟨b ^ i * z, ?_⟩
    have hz' : ((y * ((r.den * (b - 1) : ℕ) : ℚ) : ℚ) : ℝ) = ((z : ℚ) : ℝ) := by rw [hz]
    push_cast at hz' ⊢
    rw [mul_assoc, hz']
  · rintro ⟨n, hn⟩
    apply h
    refine ⟨i, den_dvd_of_mul_eq (z := n) (pow_pos (by omega) i) ?_⟩
    have : ((((b : ℚ) ^ i * y : ℚ)) : ℝ) = ((n : ℚ) : ℝ) := by push_cast; exact hn
    have := Rat.cast_injective this
    push_cast; rw [mul_comm]; exact this

theorem dist_mul_step {b : ℕ} {τ z : ℝ} (hb : 2 ≤ b) (hτ : τ ≤ 1 / ((b : ℝ) + 1))
    (h1 : distInt z < τ) (h2 : distInt (b * z) < τ) : distInt (b * z) = b * distInt z := by
  have hb' : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hτb : τ * ((b : ℝ) + 1) ≤ 1 := by rwa [le_div_iff₀ (by positivity)] at hτ
  have e1 : distInt z = |z - (round z : ℝ)| := rfl
  have e2 : distInt ((b : ℝ) * z) = |(b : ℝ) * z - (round ((b : ℝ) * z) : ℝ)| := rfl
  by_cases hk : round ((b : ℝ) * z) = (b : ℤ) * round z
  · rw [e2, e1, hk]; push_cast
    rw [← mul_sub, abs_mul, abs_of_nonneg (by positivity)]
  · exfalso
    have hk1 : (1 : ℝ) ≤ |(round ((b : ℝ) * z) : ℝ) - (b : ℝ) * (round z : ℝ)| := by
      have : (1 : ℤ) ≤ |round ((b : ℝ) * z) - (b : ℤ) * round z| :=
        Int.one_le_abs (sub_ne_zero.2 hk)
      exact_mod_cast this
    have h3 : |(round ((b : ℝ) * z) : ℝ) - (b : ℝ) * (round z : ℝ)| ≤
        distInt ((b : ℝ) * z) + (b : ℝ) * distInt z := by
      rw [e1, e2]
      calc |(round ((b : ℝ) * z) : ℝ) - (b : ℝ) * (round z : ℝ)|
          = |-((b : ℝ) * z - (round ((b : ℝ) * z) : ℝ)) + (b : ℝ) * (z - (round z : ℝ))| := by
            congr 1; ring
        _ ≤ |-((b : ℝ) * z - (round ((b : ℝ) * z) : ℝ))| + |(b : ℝ) * (z - (round z : ℝ))| :=
            abs_add_le _ _
        _ = _ := by rw [abs_neg, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ b)]
    have h4 : (b : ℝ) * distInt z < (b : ℝ) * τ := mul_lt_mul_of_pos_left h1 (by positivity)
    linarith

/-- Lemma 6.1 (c), the recurrence with `τ = 1/(b + 1)` -/
theorem not_smooth_recur {b K J : ℕ} {r : ℚ} (hb : 2 ≤ b) (hr : r.den ≤ b ^ K)
    (h : ¬ BSmooth b (r - xJ b J)) (i₀ : ℕ) :
    ∃ i, i₀ ≤ i ∧ i ≤ i₀ + K + 1 ∧
      1 / ((b : ℝ) + 1) ≤ distInt ((b : ℝ) ^ i * ((r - xJ b J : ℚ) : ℝ)) := by
  by_contra hcon
  push Not at hcon
  set y : ℝ := ((r - xJ b J : ℚ) : ℝ)
  have hb' : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have step : ∀ j, j ≤ K + 1 →
      distInt ((b : ℝ) ^ (i₀ + j) * y) = (b : ℝ) ^ j * distInt ((b : ℝ) ^ i₀ * y) := by
    intro j
    induction j with
    | zero => intro _; simp
    | succ j ih =>
      intro hj
      have e : (b : ℝ) ^ (i₀ + (j + 1)) * y = (b : ℝ) * ((b : ℝ) ^ (i₀ + j) * y) := by ring
      rw [e, dist_mul_step hb le_rfl (hcon _ (by omega) (by omega)) (by
        rw [← e]; exact hcon _ (by omega) (by omega)), ih (by omega)]
      ring
  have hlast := hcon (i₀ + (K + 1)) (by omega) (by omega)
  rw [step (K + 1) le_rfl] at hlast
  have h0 := not_smooth_dist hb h i₀
  have hden : (r.den : ℝ) ≤ (b : ℝ) ^ K := by exact_mod_cast hr
  have hdpos : (0 : ℝ) < (r.den : ℝ) * ((b : ℝ) - 1) := by
    have : (0 : ℝ) < r.den := by exact_mod_cast r.den_pos
    nlinarith
  have h0' : 1 ≤ distInt ((b : ℝ) ^ i₀ * y) * ((r.den : ℝ) * ((b : ℝ) - 1)) := by
    rwa [div_le_iff₀ hdpos] at h0
  have hle : (r.den : ℝ) * ((b : ℝ) - 1) ≤ (b : ℝ) ^ (K + 1) := by
    rw [pow_succ]
    exact mul_le_mul hden (by linarith) (by linarith) (by positivity)
  have hnn := distInt_nonneg ((b : ℝ) ^ i₀ * y)
  have h5 : 1 ≤ (b : ℝ) ^ (K + 1) * distInt ((b : ℝ) ^ i₀ * y) := by
    nlinarith [mul_le_mul_of_nonneg_left hle hnn]
  have h6 : 1 / ((b : ℝ) + 1) < 1 := by
    rw [div_lt_one (by positivity)]; linarith
  linarith

/-- D5, the induction: a divisor of a power of `b` below `2^n` divides `b^n` -/
theorem dvd_pow_of_lt_two_pow {b i : ℕ} (hb : 2 ≤ b) :
    ∀ n δ, δ ∣ b ^ i → δ < 2 ^ n → δ ∣ b ^ n := by
  intro n
  induction n with
  | zero =>
    intro δ h1 h2
    have : δ = 0 := by simpa using h2
    subst this
    rw [zero_dvd_iff] at h1
    exact absurd h1 (pow_ne_zero _ (by omega))
  | succ n ih =>
    intro δ h1 h2
    have hδ0 : δ ≠ 0 := by
      rintro rfl
      rw [zero_dvd_iff] at h1
      exact pow_ne_zero _ (by omega) h1
    by_cases hγ : Nat.gcd δ b = 1
    · have : δ = 1 := Nat.Coprime.eq_one_of_dvd (Nat.Coprime.pow_right i hγ) h1
      subst this; exact one_dvd _
    · have hγ2 : 2 ≤ Nat.gcd δ b := by
        have := Nat.gcd_pos_of_pos_left b (Nat.pos_of_ne_zero hδ0); omega
      obtain ⟨δ', hδ'⟩ := Nat.gcd_dvd_left δ b
      have h1' : δ' ∣ b ^ i := Nat.dvd_trans (Dvd.intro_left _ hδ'.symm) h1
      have hmul : 2 * δ' ≤ Nat.gcd δ b * δ' := Nat.mul_le_mul_right _ hγ2
      have h2' : δ' < 2 ^ n := by rw [pow_succ] at h2; omega
      have := ih δ' h1' h2'
      calc δ = Nat.gcd δ b * δ' := hδ'
        _ ∣ b * b ^ n := Nat.mul_dvd_mul (Nat.gcd_dvd_right δ b) this
        _ = b ^ (n + 1) := (pow_succ' b n).symm

/-- D5: a stabilisation index without `λ_b` -/
theorem stabIndex_log {b : ℕ} (hb : 2 ≤ b) (K : ℕ) : StabIndex b K (K * (Nat.log 2 b + 1)) := by
  intro δ hδ ⟨i, hi⟩
  rcases Nat.eq_zero_or_pos K with hK | hK
  · subst hK
    have hδ0 : δ ≠ 0 := by
      rintro rfl
      rw [zero_dvd_iff] at hi
      exact pow_ne_zero _ (by omega) hi
    have : δ = 1 := by simp at hδ; omega
    subst this; exact one_dvd _
  · apply dvd_pow_of_lt_two_pow hb _ δ hi
    have hb2 : b < 2 ^ (Nat.log 2 b + 1) := Nat.lt_pow_succ_log_self (by norm_num) b
    calc δ ≤ b ^ K := hδ
      _ < (2 ^ (Nat.log 2 b + 1)) ^ K := Nat.pow_lt_pow_left hb2 hK.ne'
      _ = 2 ^ (K * (Nat.log 2 b + 1)) := by rw [← pow_mul, mul_comm]

end DigitSum
