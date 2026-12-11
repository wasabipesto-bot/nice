import DigitSumCore.Basic

/-!
# The size of `P(m)` and the reduction of Theorem C to `PolyData` (BLUEPRINT §3.14;
PROOF Lemma 10.1, §10.1, D7)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

theorem pow_sub_pow_le {m n : ℤ} (hn : 0 ≤ n) (hnm : n ≤ m) (i : ℕ) :
    m ^ i - n ^ i ≤ i * (m - n) * m ^ (i - 1) ∧ (m - n) * m ^ i ≤ m ^ (i + 1) - n ^ (i + 1) := by
  have hm : 0 ≤ m := hn.trans hnm
  have hmn : 0 ≤ m - n := by linarith
  induction i with
  | zero => simp
  | succ i ih =>
    obtain ⟨ih1, ih2⟩ := ih
    have hni : n ^ i ≤ m ^ i := pow_le_pow_left₀ hn hnm i
    have e1 : m ^ (i + 1) - n ^ (i + 1) = m * (m ^ i - n ^ i) + n ^ i * (m - n) := by ring
    have e2 : m ^ (i + 1 + 1) - n ^ (i + 1 + 1)
        = m * (m ^ (i + 1) - n ^ (i + 1)) + n ^ (i + 1) * (m - n) := by ring
    have hmi : m * ((i : ℤ) * (m - n) * m ^ (i - 1)) = (i : ℤ) * (m - n) * m ^ i := by
      cases i with
      | zero => simp
      | succ k => rw [Nat.add_sub_cancel, pow_succ]; ring
    constructor
    · rw [Nat.add_sub_cancel, e1]
      push_cast
      nlinarith [mul_le_mul_of_nonneg_left ih1 hm, mul_le_mul_of_nonneg_right hni hmn]
    · rw [e2]
      have hp : m ^ (i + 1) = m * m ^ i := pow_succ' m i
      have hA := mul_le_mul_of_nonneg_left ih2 hm
      have hB := mul_nonneg (pow_nonneg hn (i + 1)) hmn
      rw [hp] at hA ⊢
      nlinarith

/-- `P(x) = ℓ x^d + Σ_{i<d} γ_i x^i` -/
theorem eval_split {P : ℤ[X]} {d : ℕ} (hdeg : P.natDegree = d) (x : ℤ) :
    P.eval x = P.leadingCoeff * x ^ d + ∑ i ∈ range d, P.coeff i * x ^ i := by
  rw [eval_eq_sum_range, hdeg, Finset.sum_range_succ, Polynomial.leadingCoeff, hdeg]; ring

/-- `2 |Σ_{i<d} γ_i m^i| < m^d` when `|γ_i| ≤ H` and `m ≥ 2H + 1` -/
theorem low_sum_bound {P : ℤ[X]} {d H : ℕ} {m : ℤ} (hH : ∀ i < d, |P.coeff i| ≤ H)
    (hm : 2 * (H : ℤ) + 1 ≤ m) : 2 * |∑ i ∈ range d, P.coeff i * m ^ i| < m ^ d := by
  have hm0 : 0 ≤ m := by have : (0 : ℤ) ≤ H := Nat.cast_nonneg H; linarith
  have h1 : |∑ i ∈ range d, P.coeff i * m ^ i| ≤ (H : ℤ) * ∑ i ∈ range d, m ^ i := by
    rw [Finset.mul_sum]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i hi => ?_)
    rw [abs_mul, abs_of_nonneg (pow_nonneg hm0 i)]
    exact mul_le_mul_of_nonneg_right (hH i (mem_range.1 hi)) (pow_nonneg hm0 i)
  have hG : 0 ≤ ∑ i ∈ range d, m ^ i := Finset.sum_nonneg fun i _ => pow_nonneg hm0 i
  have h2 := geom_sum_mul m d
  nlinarith [mul_le_mul_of_nonneg_left (show 2 * (H : ℤ) ≤ m - 1 by linarith) hG]

theorem two_H_lt {d H m : ℕ} (hd : 2 ≤ d) (hH1 : 1 ≤ H) (hm : (d * H) ^ 2 ≤ m) :
    2 * (H : ℤ) + 1 ≤ (m : ℤ) := by
  have h1 : 2 * H ≤ d * H := Nat.mul_le_mul_right H hd
  have h2 : (2 * H) ^ 2 ≤ (d * H) ^ 2 := Nat.pow_le_pow_left h1 2
  have : 2 * H + 1 ≤ m := by nlinarith
  exact_mod_cast this

/-- Lemma 10.1 (b) -/
theorem poly_size {P : ℤ[X]} {d H m : ℕ} (hdeg : P.natDegree = d) (hd : 2 ≤ d)
    (hlead : 0 < P.leadingCoeff) (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (hm : (d * H) ^ 2 ≤ m) :
    P.leadingCoeff * (m : ℤ) ^ d ≤ 2 * P.eval (m : ℤ) ∧
      P.eval (m : ℤ) < 2 * P.leadingCoeff * (m : ℤ) ^ d := by
  have hmZ := two_H_lt hd hH1 hm
  have hL := low_sum_bound hH hmZ (d := d)
  rw [eval_split hdeg]
  have hmd : (1 : ℤ) ≤ (m : ℤ) ^ d := one_le_pow₀ (by linarith)
  have hl1 : (1 : ℤ) ≤ P.leadingCoeff := hlead
  have hX := mul_le_mul_of_nonneg_right hl1 (show (0 : ℤ) ≤ (m : ℤ) ^ d by positivity)
  set L := ∑ i ∈ range d, P.coeff i * (m : ℤ) ^ i
  constructor <;> nlinarith [neg_abs_le L, le_abs_self L, abs_nonneg L]

/-- Lemma 10.1 (a) (D7) -/
theorem poly_mono {P : ℤ[X]} {d H m : ℕ} (hdeg : P.natDegree = d) (hd : 2 ≤ d)
    (hlead : 0 < P.leadingCoeff) (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (hm : (d * H) ^ 2 ≤ m) (n : ℕ) (hnm : n ≤ m) : P.eval (n : ℤ) ≤ P.eval (m : ℤ) := by
  have hmZ := two_H_lt hd hH1 hm
  have hn0 : (0 : ℤ) ≤ n := Nat.cast_nonneg n
  have hnmZ : (n : ℤ) ≤ m := by exact_mod_cast hnm
  have hm1 : (1 : ℤ) ≤ m := by have : (0 : ℤ) ≤ H := Nat.cast_nonneg H; linarith
  have hmn : (0 : ℤ) ≤ (m : ℤ) - n := by linarith
  have hHZ : (0 : ℤ) ≤ H := Nat.cast_nonneg H
  set W : ℤ := ((m : ℤ) - n) * (m : ℤ) ^ (d - 2) with hW
  have hW0 : 0 ≤ W := mul_nonneg hmn (pow_nonneg (by linarith) _)
  -- each low term
  have hterm : ∀ i ∈ range d, -((H : ℤ) * (((d : ℤ) - 1) * W))
      ≤ P.coeff i * ((m : ℤ) ^ i - (n : ℤ) ^ i) := by
    intro i hi
    have hid := mem_range.1 hi
    obtain ⟨hp1, -⟩ := pow_sub_pow_le hn0 hnmZ i
    have hpos : (0 : ℤ) ≤ (m : ℤ) ^ i - (n : ℤ) ^ i :=
      sub_nonneg.2 (pow_le_pow_left₀ hn0 hnmZ i)
    have hpow : (m : ℤ) ^ (i - 1) ≤ (m : ℤ) ^ (d - 2) := pow_le_pow_right₀ hm1 (by omega)
    have hi' : (i : ℤ) ≤ (d : ℤ) - 1 := by omega
    have hbd : (i : ℤ) * ((m : ℤ) - n) * (m : ℤ) ^ (i - 1) ≤ ((d : ℤ) - 1) * W := by
      rw [hW]
      have := mul_le_mul hi' (mul_le_mul_of_nonneg_left hpow hmn)
        (mul_nonneg hmn (pow_nonneg (by linarith) _)) (by linarith)
      linarith [this]
    have hc := hH i hid
    have h3 : -((H : ℤ) * ((m : ℤ) ^ i - (n : ℤ) ^ i)) ≤ P.coeff i * ((m : ℤ) ^ i - (n : ℤ) ^ i) := by
      have := neg_abs_le (P.coeff i)
      nlinarith [mul_le_mul_of_nonneg_right hc hpos, mul_le_mul_of_nonneg_right this hpos]
    nlinarith [mul_le_mul_of_nonneg_left (hp1.trans hbd) hHZ]
  have hsum := Finset.sum_le_sum hterm
  rw [Finset.sum_const, card_range, nsmul_eq_mul] at hsum
  -- the top term
  obtain ⟨-, hp2⟩ := pow_sub_pow_le hn0 hnmZ (d - 1)
  have hd1 : d - 1 + 1 = d := by omega
  rw [hd1] at hp2
  have hmd : (m : ℤ) ^ (d - 1) = (m : ℤ) * (m : ℤ) ^ (d - 2) := by
    rw [← pow_succ']; congr 1; omega
  have hl1 : (1 : ℤ) ≤ P.leadingCoeff := hlead
  have htop : ((m : ℤ) - n) * (m : ℤ) ^ (d - 1)
      ≤ P.leadingCoeff * ((m : ℤ) ^ d - (n : ℤ) ^ d) := by
    have hpos : (0 : ℤ) ≤ (m : ℤ) ^ d - (n : ℤ) ^ d := sub_nonneg.2 (pow_le_pow_left₀ hn0 hnmZ d)
    nlinarith [mul_le_mul_of_nonneg_right hl1 hpos]
  rw [hmd] at htop
  -- m ≥ d (d − 1) H
  have hbig : (d : ℤ) * ((H : ℤ) * ((d : ℤ) - 1)) ≤ m := by
    have h1 : ((d * H) ^ 2 : ℕ) ≤ m := hm
    have h2 : ((d : ℤ) * H) ^ 2 ≤ (m : ℤ) := by exact_mod_cast h1
    have hd2 : (2 : ℤ) ≤ d := by exact_mod_cast hd
    have hH1' : (1 : ℤ) ≤ H := by exact_mod_cast hH1
    nlinarith [mul_nonneg (show (0:ℤ) ≤ d by linarith) hHZ]
  have hdiff : P.eval (m : ℤ) - P.eval (n : ℤ)
      = P.leadingCoeff * ((m : ℤ) ^ d - (n : ℤ) ^ d)
        + ∑ i ∈ range d, P.coeff i * ((m : ℤ) ^ i - (n : ℤ) ^ i) := by
    rw [eval_split hdeg, eval_split hdeg, mul_sub]
    simp only [mul_sub, Finset.sum_sub_distrib]; ring
  have hfin : 0 ≤ W * ((m : ℤ) - (d : ℤ) * ((H : ℤ) * ((d : ℤ) - 1))) :=
    mul_nonneg hW0 (by linarith)
  have : ((m : ℤ) - n) * ((m : ℤ) * (m : ℤ) ^ (d - 2)) = (m : ℤ) * W := by rw [hW]; ring
  nlinarith

/-- §10.1: the hypotheses of Theorem C give `PolyData` with `κ₀ = 1` -/
theorem polyData_C {P : ℤ[X]} {d b a' H m m₁ w : ℕ} (hd : 2 ≤ d) (hb : 2 ≤ b)
    (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff) (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a') (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (hm : (d * H) ^ 2 ≤ m) (hm₁ : m₁ ≤ 1)
    (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length) :
    PolyData b w d a' 1 P (m₁ : ℤ) m := by
  have hmZ := two_H_lt hd hH1 hm
  have hHZ : (0 : ℤ) ≤ H := Nat.cast_nonneg H
  set N := (P.eval (m : ℤ)).toNat with hNdef
  have hN : (N : ℤ) = P.eval (m : ℤ) := Int.toNat_of_nonneg (hpos m)
  have hlt : N < b ^ w := by rw [hw]; exact Nat.lt_base_pow_length_digits (by omega)
  have hltZ : P.eval (m : ℤ) < (b : ℤ) ^ w := by rw [← hN]; exact_mod_cast hlt
  obtain ⟨hs1, hs2⟩ := poly_size hdeg hd hlead hH1 hH hm
  refine ⟨hdeg, hlead, ha', ?_, ?_⟩
  · intro t ht
    have hcast : ((m₁ : ℕ) : ℤ) + (t : ℤ) = ((m₁ + t : ℕ) : ℤ) := by push_cast; ring
    rw [hcast]
    refine ⟨hpos _, lt_of_le_of_lt ?_ hltZ⟩
    exact poly_mono hdeg hd hlead hH1 hH hm _ (by omega)
  · have hmd : (1 : ℤ) ≤ (m : ℤ) ^ d := one_le_pow₀ (by linarith)
    have hl1 : (1 : ℤ) ≤ P.leadingCoeff := hlead
    have hPpos : 0 < P.eval (m : ℤ) := by nlinarith
    have hN0 : N ≠ 0 := by omega
    have h1 : b ^ w ≤ b * N := by rw [hw]; exact Nat.base_pow_length_digits_le b N (by omega) hN0
    have h1Z : (b : ℤ) ^ w ≤ (b : ℤ) * P.eval (m : ℤ) := by rw [← hN]; exact_mod_cast h1
    have hb0 : (0 : ℤ) ≤ b := Nat.cast_nonneg b
    nlinarith [mul_le_mul_of_nonneg_left hs2.le hb0]

/-- the count over `I = {m₁, …, m₁ + m − 1}` is `m · Pr` -/
theorem count_eq {P : ℤ[X]} {b w d a' κ₀ m₁ m : ℕ} (hb : 2 ≤ b)
    (PD : PolyData b w d a' κ₀ P (m₁ : ℤ) m) (s : ℤ) :
    ((((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
        ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
      = m * prob m (fun t => (sP b w P m₁ t : ℤ) = s) := by
  have key : ∀ t < m, sP b w P (m₁ : ℤ) t = (Nat.digits b (P.eval ((m₁ + t : ℕ) : ℤ)).toNat).sum := by
    intro t ht
    unfold sP pval
    rw [Nat.cast_add]
    apply dsum_eq_digits_sum hb
    have h := PD.range t ht
    have : (((P.eval ((m₁ : ℤ) + (t : ℤ))).toNat : ℕ) : ℤ) < (b : ℤ) ^ w := by
      rw [Int.toNat_of_nonneg h.1]; exact h.2
    exact_mod_cast this
  have hcard : ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
        ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
      = ((range m).filter fun t => (sP b w P m₁ t : ℤ) = s).card := by
    apply Finset.card_nbij' (fun n => n - m₁) (fun t => m₁ + t)
    · intro n hn
      simp only [Finset.mem_coe, mem_filter, mem_Ico, mem_range] at hn ⊢
      refine ⟨by omega, ?_⟩
      rw [key _ (by omega), show m₁ + (n - m₁) = n by omega]; exact hn.2
    · intro t ht
      simp only [Finset.mem_coe, mem_filter, mem_Ico, mem_range] at ht ⊢
      refine ⟨by omega, ?_⟩
      rw [← key _ ht.1]; exact ht.2
    · intro n hn
      simp only [Finset.mem_coe, mem_filter, mem_Ico] at hn
      show m₁ + (n - m₁) = n; omega
    · intro t _
      show m₁ + t - m₁ = t; omega
  rw [hcard]
  unfold prob
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simp
  · have : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
    field_simp

end DigitSum
