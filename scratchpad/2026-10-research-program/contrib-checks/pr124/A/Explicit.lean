import LemmaC
/- Referee A, PR 124: Lemma C restated with every definition written out (no `tent`, `phase`, `rho`),
   with the coprimality as Int.gcd a r = 1, to show the Lean statement is the paper's formula. -/
open Finset

theorem refA_lemmaC_explicit (r T : ℕ) (hr : 0 < r) (ht : 0 < T) (a : ℤ) (ha : Int.gcd a r = 1)
    (θ β γ : ℝ) (n : ℤ) (hθ : θ = (a : ℝ) / r + n) (k₀ : ℤ) :
    ‖∑ κ ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
        ((((T : ℝ) - |(κ : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) *
          Complex.exp (2 * Real.pi * Complex.I *
            ((θ * ((((k₀ + κ : ℤ) : ℝ)) * (((k₀ + κ : ℤ) : ℝ) - 1) / 2)
              + β * ((k₀ + κ : ℤ) : ℝ) + γ : ℝ) : ℂ))‖ ≤
      (if T ≤ r then Real.sqrt r / T
       else 1 / Real.sqrt r + (r : ℝ) * Real.sqrt r / (4 * (T : ℝ) ^ 2)) :=
  Lumen.Fejer.lemmaC r T hr ht a (Int.isCoprime_iff_gcd_eq_one.mpr ha) θ β γ ⟨n, hθ⟩ k₀

#print axioms refA_lemmaC_explicit
