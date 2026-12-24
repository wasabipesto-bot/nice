import Mathlib.Data.Nat.ModEq
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.Ring

/-!
# Round 13, leg S3a: `cube_root_unique` (NB §4, "a unique odd cube root modulo `P`")

`y³ − r³ = (y − r)·(y² + yr + r²)` and the second factor is odd for odd `y`, `r`, hence prime to `2^a`. Part of
`F12S/conj12s/`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S.R13

/-- S3a `cube_root_unique` (NB §4, "a unique odd cube root modulo `P`") -/
theorem cube_root_unique {a y r : ℕ} (hy : Odd y) (hr : Odd r)
    (h : y ^ 3 % 2 ^ a = r ^ 3 % 2 ^ a) : y % 2 ^ a = r % 2 ^ a := by
  have h1 : y ^ 3 ≡ r ^ 3 [MOD 2 ^ a] := h
  rw [Nat.modEq_iff_dvd] at h1
  have h1' : (2 : ℤ) ^ a ∣ ((r : ℤ) - y) * ((r : ℤ) ^ 2 + r * y + y ^ 2) := by
    have e : ((r ^ 3 : ℕ) : ℤ) - ((y ^ 3 : ℕ) : ℤ) = ((r : ℤ) - y) * ((r : ℤ) ^ 2 + r * y + y ^ 2) := by
      push_cast; ring
    rw [← e]
    exact_mod_cast h1
  obtain ⟨u, hu⟩ := hy
  obtain ⟨v, hv⟩ := hr
  have hc : IsCoprime ((2 : ℤ) ^ a) ((r : ℤ) ^ 2 + r * y + y ^ 2) := by
    apply IsCoprime.pow_left
    refine ⟨-(2 * (u : ℤ) ^ 2 + 2 * (v : ℤ) ^ 2 + 2 * u * v + 3 * u + 3 * v + 1), 1, ?_⟩
    rw [hu, hv]
    push_cast
    ring
  have h2 : (2 : ℤ) ^ a ∣ (r : ℤ) - y := hc.dvd_of_dvd_mul_right h1'
  have h3 : y ≡ r [MOD 2 ^ a] := Nat.modEq_iff_dvd.mpr (by exact_mod_cast h2)
  exact h3

end F12S.R13
