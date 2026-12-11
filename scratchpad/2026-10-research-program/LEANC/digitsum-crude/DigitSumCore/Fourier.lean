import DigitSumCore.Basic

/-!
# Finite Fourier analysis on digit strings (BLUEPRINT §3.3; PROOF Lemma 2.1, A2, D1)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- (A2) orthogonality on `ℤ/n` -/
theorem sum_ee_div (n : ℕ) (hn : 0 < n) (t : ℤ) :
    ∑ k ∈ range n, ee ((k : ℝ) * (t : ℝ) / n) = if (n : ℤ) ∣ t then (n : ℂ) else 0 := sorry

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
      = ∏ i ∈ range w, ∑ a ∈ range b, f i a * ee (-(a : ℝ) * ((b : ℝ) ^ i * x)) := sorry

/-- Lemma 2.1: inversion of a digit product -/
theorem digitProd_inversion {b w N : ℕ} (hb : 2 ≤ b) (hN : N < b ^ w) (f : ℕ → ℕ → ℂ) :
    ∏ i ∈ range w, f i (digit b i N)
      = ∑ h ∈ range (b ^ w),
          (∏ i ∈ range w, (b : ℂ)⁻¹ *
            ∑ a ∈ range b, f i a * ee (-(a : ℝ) * ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))))
          * ee ((h : ℝ) * N / (b : ℝ) ^ w) := sorry

/-- (D1) extraction of a coefficient from the values at the `n` points `k/n` -/
theorem coeff_extract (n : ℕ) (c : ℕ → ℂ) (E : ℝ) (hn : 0 < n)
    (h : ∀ k < n, ‖∑ v ∈ range n, c v * ee ((k : ℝ) * v / n)‖ ≤ E) (s : ℕ) (hs : s < n) :
    ‖c s‖ ≤ E := sorry

end DigitSum
