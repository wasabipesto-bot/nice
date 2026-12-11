import DigitSumCore.Basic

/-!
# Finite Fourier analysis on digit strings (BLUEPRINT §3.3; PROOF Lemma 2.1, A2, D1)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `e(x)^k = e(kx)` -/
private theorem ee_pow_eq (x : ℝ) (k : ℕ) : ee x ^ k = ee ((k : ℝ) * x) := by
  induction k with
  | zero => simp [ee]
  | succ k ih => rw [pow_succ, ih, ← ee_add]; congr 1; push_cast; ring

private theorem ee_sum (s : Finset ℕ) (g : ℕ → ℝ) : ee (∑ i ∈ s, g i) = ∏ i ∈ s, ee (g i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [ee]
  | insert a s ha ih => rw [sum_insert ha, prod_insert ha, ee_add, ih]

private theorem natDvd_sub_iff {n a c : ℕ} (ha : a < n) (hc : c < n) :
    (n : ℤ) ∣ (a : ℤ) - c ↔ a = c := by
  constructor
  · intro h
    have := Int.eq_zero_of_abs_lt_dvd h (by rw [abs_lt]; constructor <;> omega)
    omega
  · rintro rfl; simp

/-- (A2) orthogonality on `ℤ/n` -/
theorem sum_ee_div (n : ℕ) (hn : 0 < n) (t : ℤ) :
    ∑ k ∈ range n, ee ((k : ℝ) * (t : ℝ) / n) = if (n : ℤ) ∣ t then (n : ℂ) else 0 := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have hk : ∀ k : ℕ, ee ((k : ℝ) * (t : ℝ) / n) = ee ((t : ℝ) / n) ^ k := by
    intro k; rw [ee_pow_eq]; congr 1; ring
  simp_rw [hk]
  split_ifs with hd
  · have h1 : ee ((t : ℝ) / n) = 1 := by
      obtain ⟨m, hm⟩ := hd
      rw [show (t : ℝ) / n = ((m : ℤ) : ℝ) by rw [hm]; push_cast; field_simp]
      exact ee_intCast m
    simp [h1]
  · have hne : ee ((t : ℝ) / n) ≠ 1 := by
      intro h1
      unfold ee at h1
      obtain ⟨m, hm⟩ := Complex.exp_eq_one_iff.mp h1
      apply hd
      refine ⟨m, ?_⟩
      have h2 : (((t : ℝ) / n : ℝ) : ℂ) = ((m : ℝ) : ℂ) := by
        have hpi : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := by
          simp [Real.pi_ne_zero, Complex.I_ne_zero]
        apply mul_left_cancel₀ hpi
        rw [hm]; push_cast; ring
      have h3 : (t : ℝ) / n = m := Complex.ofReal_injective h2
      have h4 : (t : ℝ) = n * m := by rw [← h3]; field_simp
      exact_mod_cast h4
    rw [geom_sum_eq hne]
    have : ee ((t : ℝ) / n) ^ n = 1 := by
      rw [ee_pow_eq, show (n : ℝ) * ((t : ℝ) / n) = ((t : ℤ) : ℝ) by field_simp]
      exact ee_intCast t
    simp [this]

private theorem sum_ee_nat (n a c : ℕ) (hn : 0 < n) (ha : a < n) (hc : c < n) :
    ∑ k ∈ range n, ee ((k : ℝ) * ((a : ℝ) - c) / n) = if a = c then (n : ℂ) else 0 := by
  have h := sum_ee_div n hn ((a : ℤ) - c)
  push_cast at h
  rw [h]
  by_cases hac : a = c <;> simp [hac, natDvd_sub_iff ha hc]

/-- Lemma 2.1 at frequency 0: the digit map is a bijection (via `finFunctionFinEquiv`). -/
theorem sum_digitProd {R : Type*} [CommSemiring R] (b w : ℕ) (f : ℕ → ℕ → R) :
    ∑ N ∈ range (b ^ w), ∏ i ∈ range w, f i (digit b i N)
      = ∏ i ∈ range w, ∑ a ∈ range b, f i a := by
  simp_rw [Finset.sum_range, Finset.prod_range]
  rw [Fintype.prod_sum]
  rw [← Equiv.sum_comp (finFunctionFinEquiv (m := b) (n := w))]
  refine Finset.sum_congr rfl fun g _ => Finset.prod_congr rfl fun i _ => ?_
  have := finFunctionFinEquiv_symm_apply_val (finFunctionFinEquiv g) i
  simp only [Equiv.symm_apply_apply] at this
  simp only [digit]
  rw [← this]

/-- Lemma 2.1: the transform of a digit product -/
theorem digitProd_transform (b w : ℕ) (f : ℕ → ℕ → ℂ) (x : ℝ) :
    ∑ N ∈ range (b ^ w), (∏ i ∈ range w, f i (digit b i N)) * ee (-(N : ℝ) * x)
      = ∏ i ∈ range w, ∑ a ∈ range b, f i a * ee (-(a : ℝ) * ((b : ℝ) ^ i * x)) := by
  rw [← sum_digitProd b w (fun i a => f i a * ee (-(a : ℝ) * ((b : ℝ) ^ i * x)))]
  refine Finset.sum_congr rfl fun N hN => ?_
  rw [Finset.prod_mul_distrib, ← ee_sum]
  congr 2
  have hN' : N < b ^ w := Finset.mem_range.mp hN
  have h := sum_digit_mul_pow hN'
  have h' : (N : ℝ) = ∑ i ∈ range w, (digit b i N : ℝ) * (b : ℝ) ^ i := by
    exact_mod_cast h.symm
  rw [h', neg_mul, Finset.sum_mul, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

/-- Lemma 2.1: inversion of a digit product -/
theorem digitProd_inversion {b w N : ℕ} (hb : 2 ≤ b) (hN : N < b ^ w) (f : ℕ → ℕ → ℂ) :
    ∏ i ∈ range w, f i (digit b i N)
      = ∑ h ∈ range (b ^ w),
          (∏ i ∈ range w, (b : ℂ)⁻¹ *
            ∑ a ∈ range b, f i a * ee (-(a : ℝ) * ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))))
          * ee ((h : ℝ) * N / (b : ℝ) ^ w) := by
  have hb0 : (b : ℂ) ≠ 0 := by exact_mod_cast (show b ≠ 0 by omega)
  have hbw : 0 < b ^ w := pow_pos (by omega) w
  simp_rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range]
  simp_rw [← digitProd_transform, mul_assoc, Finset.sum_mul, ← Finset.mul_sum]
  rw [Finset.sum_comm]
  have key : ∀ M ∈ range (b ^ w), ∑ h ∈ range (b ^ w),
      (∏ i ∈ range w, f i (digit b i M)) * ee (-(M : ℝ) * ((h : ℝ) / (b : ℝ) ^ w))
        * ee ((h : ℝ) * N / (b : ℝ) ^ w)
      = (∏ i ∈ range w, f i (digit b i M)) * (if N = M then ((b ^ w : ℕ) : ℂ) else 0) := by
    intro M hM
    simp_rw [mul_assoc]
    rw [← Finset.mul_sum]
    congr 1
    have hM' : M < b ^ w := Finset.mem_range.mp hM
    rw [← sum_ee_nat (b ^ w) N M hbw hN hM']
    refine Finset.sum_congr rfl fun h _ => ?_
    rw [← ee_add]; congr 1; push_cast; ring
  rw [Finset.sum_congr rfl key]
  simp_rw [mul_ite, mul_zero]
  rw [Finset.sum_ite_eq (range (b ^ w)) N]
  simp only [Finset.mem_range, hN, ↓reduceIte]
  push_cast
  rw [mul_comm (∏ i ∈ range w, f i (digit b i N)), ← mul_assoc, ← mul_pow,
    inv_mul_cancel₀ hb0, one_pow, one_mul]

/-- (D1) extraction of a coefficient from the values at the `n` points `k/n` -/
theorem coeff_extract (n : ℕ) (c : ℕ → ℂ) (E : ℝ) (hn : 0 < n)
    (h : ∀ k < n, ‖∑ v ∈ range n, c v * ee ((k : ℝ) * v / n)‖ ≤ E) (s : ℕ) (hs : s < n) :
    ‖c s‖ ≤ E := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have key : ∑ k ∈ range n, (∑ v ∈ range n, c v * ee ((k : ℝ) * v / n)) * ee ((k : ℝ) * (-(s : ℝ)) / n)
      = c s * n := by
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
    have : ∀ v ∈ range n, ∑ k ∈ range n, c v * ee ((k : ℝ) * v / n) * ee ((k : ℝ) * (-(s : ℝ)) / n)
        = c v * (if v = s then (n : ℂ) else 0) := by
      intro v hv
      simp_rw [mul_assoc, ← Finset.mul_sum]
      congr 1
      rw [← sum_ee_nat n v s hn (Finset.mem_range.mp hv) hs]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [← ee_add]; congr 1; ring
    rw [Finset.sum_congr rfl this]
    simp_rw [mul_ite, mul_zero]
    rw [Finset.sum_ite_eq' (range n) s]
    simp only [Finset.mem_range, hs, ↓reduceIte]
  have hle : ‖c s * n‖ ≤ n * E := by
    rw [← key]
    refine (norm_sum_le _ _).trans ?_
    calc ∑ k ∈ range n, ‖(∑ v ∈ range n, c v * ee ((k : ℝ) * v / n)) * ee ((k : ℝ) * (-(s : ℝ)) / n)‖
        ≤ ∑ k ∈ range n, E := by
          refine Finset.sum_le_sum fun k hk => ?_
          rw [norm_mul, norm_ee, mul_one]
          exact h k (Finset.mem_range.mp hk)
      _ = n * E := by simp
  rw [norm_mul, Complex.norm_natCast, mul_comm] at hle
  exact le_of_mul_le_mul_left hle hn'

end DigitSum
