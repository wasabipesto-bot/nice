import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.BigOperators.Intervals

/-!
# Round 13, leg A3: `nest_sum` (NB §2, "this telescopes") (`R13A3Nest`)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof
of conjecture 12. The statement is the frozen one of `sketch/round13/R13Layer.lean`, verbatim.

Proof: pointwise `U h ≤ Σ_{k₀ ≤ k ≤ L} (u k − u (k+1))·[h ∈ S k] + u (L+1)` (`a3_point`, induction on `L`; the
sets need not be nested), then multiply by `a h ≥ 0`, sum over `H` and exchange the sums. Helpers carry the
prefix `a3_`.
-/

namespace F12S.R13

open Finset

/-- the pointwise bound, by induction on `L` -/
lemma a3_point {ι : Type*} (S : ℕ → ι → Prop) [∀ k, DecidablePred (S k)] (k₀ : ℕ) (u : ℕ → ℝ)
    (U : ℝ) (h : ι) (hin : U ≤ u k₀) :
    ∀ L : ℕ, k₀ ≤ L → (∀ k, k₀ ≤ k → k ≤ L → u (k + 1) ≤ u k) →
      (∀ k, k₀ ≤ k → k ≤ L → ¬ S k h → U ≤ u (k + 1)) →
      U ≤ ∑ k ∈ Finset.Icc k₀ L, (if S k h then u k - u (k + 1) else 0) + u (L + 1) := by
  intro L hkL
  induction L, hkL using Nat.le_induction with
  | base =>
    intro _ hout
    rw [Finset.Icc_self, Finset.sum_singleton]
    by_cases hs : S k₀ h
    · simp only [hs, ite_true]; linarith
    · simp only [hs, ite_false]; linarith [hout k₀ le_rfl le_rfl hs]
  | succ L hL ih =>
    intro hu hout
    have ih' := ih (fun k h1 h2 => hu k h1 (by omega)) (fun k h1 h2 => hout k h1 (by omega))
    rw [Finset.sum_Icc_succ_top (by omega)]
    have hnn : 0 ≤ ∑ k ∈ Finset.Icc k₀ L, (if S k h then u k - u (k + 1) else 0) := by
      apply Finset.sum_nonneg
      intro k hk
      rw [Finset.mem_Icc] at hk
      split_ifs
      · linarith [hu k hk.1 (by omega)]
      · exact le_rfl
    by_cases hs : S (L + 1) h
    · simp only [hs, ite_true]; linarith
    · simp only [hs, ite_false]; linarith [hout (L + 1) (by omega) le_rfl hs]

/-- A3 `nest_sum` (NB §2, "this telescopes"): weights `a ≥ 0`, levels `u k₀ ≥ … ≥ u (L+1) ≥ 0`, `U ≤ u k₀`
everywhere and `U ≤ u (k+1)` outside `S k`. Sign conditions: `ha`, `hu`, `hu0`; `k₀ ≤ L` is needed -/
theorem nest_sum {ι : Type*} (H : Finset ι) (a U : ι → ℝ) (ha : ∀ h ∈ H, 0 ≤ a h)
    (S : ℕ → ι → Prop) [∀ k, DecidablePred (S k)] (k₀ L : ℕ) (hkL : k₀ ≤ L) (u M : ℕ → ℝ) (Mtot : ℝ)
    (hu : ∀ k, k₀ ≤ k → k ≤ L → u (k + 1) ≤ u k) (hu0 : 0 ≤ u (L + 1))
    (hin : ∀ h ∈ H, U h ≤ u k₀)
    (hout : ∀ k, k₀ ≤ k → k ≤ L → ∀ h ∈ H, ¬ S k h → U h ≤ u (k + 1))
    (hM : ∀ k, k₀ ≤ k → k ≤ L → ∑ h ∈ H.filter (S k), a h ≤ M k)
    (htot : ∑ h ∈ H, a h ≤ Mtot) :
    ∑ h ∈ H, a h * U h ≤ ∑ k ∈ Finset.Icc k₀ L, (u k - u (k + 1)) * M k + u (L + 1) * Mtot := by
  have step1 : ∑ h ∈ H, a h * U h ≤
      ∑ h ∈ H, a h * (∑ k ∈ Finset.Icc k₀ L, (if S k h then u k - u (k + 1) else 0) + u (L + 1)) := by
    apply Finset.sum_le_sum
    intro h hh
    apply mul_le_mul_of_nonneg_left _ (ha h hh)
    exact a3_point S k₀ u (U h) h (hin h hh) L hkL hu (fun k h1 h2 hs => hout k h1 h2 h hh hs)
  have step2 : ∑ h ∈ H, a h * (∑ k ∈ Finset.Icc k₀ L, (if S k h then u k - u (k + 1) else 0) + u (L + 1)) =
      ∑ k ∈ Finset.Icc k₀ L, (u k - u (k + 1)) * ∑ h ∈ H.filter (S k), a h +
        u (L + 1) * ∑ h ∈ H, a h := by
    simp only [mul_add, Finset.sum_add_distrib, Finset.mul_sum]
    congr 1
    · rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro k _
      rw [Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro h _
      split_ifs <;> ring
    · apply Finset.sum_congr rfl
      intro h _
      ring
  have step3 : ∑ k ∈ Finset.Icc k₀ L, (u k - u (k + 1)) * ∑ h ∈ H.filter (S k), a h ≤
      ∑ k ∈ Finset.Icc k₀ L, (u k - u (k + 1)) * M k := by
    apply Finset.sum_le_sum
    intro k hk
    rw [Finset.mem_Icc] at hk
    exact mul_le_mul_of_nonneg_left (hM k hk.1 hk.2) (by linarith [hu k hk.1 hk.2])
  have step4 : u (L + 1) * ∑ h ∈ H, a h ≤ u (L + 1) * Mtot := mul_le_mul_of_nonneg_left htot hu0
  linarith

end F12S.R13
