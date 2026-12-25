import R13A3Nest

/-! Check file of leg A3 (round 13). Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12. The `example` restates the frozen type of `R13Layer.lean`
verbatim. -/

open Finset

example {ι : Type*} (H : Finset ι) (a U : ι → ℝ) (ha : ∀ h ∈ H, 0 ≤ a h)
    (S : ℕ → ι → Prop) [∀ k, DecidablePred (S k)] (k₀ L : ℕ) (hkL : k₀ ≤ L) (u M : ℕ → ℝ) (Mtot : ℝ)
    (hu : ∀ k, k₀ ≤ k → k ≤ L → u (k + 1) ≤ u k) (hu0 : 0 ≤ u (L + 1))
    (hin : ∀ h ∈ H, U h ≤ u k₀)
    (hout : ∀ k, k₀ ≤ k → k ≤ L → ∀ h ∈ H, ¬ S k h → U h ≤ u (k + 1))
    (hM : ∀ k, k₀ ≤ k → k ≤ L → ∑ h ∈ H.filter (S k), a h ≤ M k)
    (htot : ∑ h ∈ H, a h ≤ Mtot) :
    ∑ h ∈ H, a h * U h ≤ ∑ k ∈ Finset.Icc k₀ L, (u k - u (k + 1)) * M k + u (L + 1) * Mtot :=
  F12S.R13.nest_sum H a U ha S k₀ L hkL u M Mtot hu hu0 hin hout hM htot

#print axioms F12S.R13.nest_sum
