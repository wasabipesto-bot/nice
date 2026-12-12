import KNice5.Classes
import NicenessConjectures.Statements

/-!
# KNice5.Feasible: Theorem F (BLUEPRINT-V §1.1, §5.2, departure V-D2)

Independent of `ladder`.
-/

set_option linter.unusedVariables false

open Finset

namespace KNice5

/-- the residue `r` of V-D2 with `r² + r³ ≡ k·(b(b−1)/2) (mod b − 1)` -/
theorem residue_exists {b k : ℕ} (hb : 4 ≤ b) (hpar : ¬ (b % 4 = 3 ∧ k % 2 = 1)) :
    ∃ r, r ^ 2 + r ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1] := by
  sorry

/-- Theorem F (a), the length half: a `k`-nice word has `kb` letters -/
theorem knice_len {b k n : ℕ} (hb : 2 ≤ b) (h : Niceness.KNice b k n) :
    Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b := by
  sorry

/-- Theorem F (a), the residue half -/
theorem knice_residue {b k n : ℕ} (hb : 2 ≤ b) (h : Niceness.KNice b k n) :
    n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1] := by
  sorry

/-- **Theorem F (a)**: a `k`-nice root witnesses feasibility -/
theorem knice_feasible {b k n : ℕ} (hb : 2 ≤ b) (h : Niceness.KNice b k n) :
    Niceness.KFeasible b k :=
  ⟨n, knice_len hb h, knice_residue hb h⟩

/-- the parity obstruction: `b ≡ 3 (mod 4)` and `k` odd exclude every root -/
theorem not_feasible_parity {b k : ℕ} (hb : 2 ≤ b) (h4 : b % 4 = 3) (hk : k % 2 = 1) (n : ℕ) :
    ¬ n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1] := by
  intro h
  have h2 : 2 ∣ b - 1 := by omega
  have h' := Nat.ModEq.of_dvd h2 h
  have hev : (n ^ 2 + n ^ 3) % 2 = 0 := by
    have e : n ^ 2 + n ^ 3 = n ^ 2 * (n + 1) := by ring
    rw [e, Nat.mul_mod, Nat.pow_mod]
    rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
    · simp [h0]
    · simp [h1, Nat.add_mod]
  have hodd : (k * (b * (b - 1) / 2)) % 2 = 1 := by
    obtain ⟨u, rfl⟩ : ∃ u, b = 4 * u + 3 := ⟨b / 4, by omega⟩
    have e : (4 * u + 3) * (4 * u + 3 - 1) / 2 = (4 * u + 3) * (2 * u + 1) := by
      rw [show 4 * u + 3 - 1 = 2 * (2 * u + 1) by omega,
        show (4 * u + 3) * (2 * (2 * u + 1)) = 2 * ((4 * u + 3) * (2 * u + 1)) by ring]
      exact Nat.mul_div_cancel_left _ (by norm_num)
    have o1 : (4 * u + 3) % 2 = 1 := by omega
    have o2 : (2 * u + 1) % 2 = 1 := by omega
    rw [e, Nat.mul_mod, Nat.mul_mod (4 * u + 3), o1, o2, hk]
  unfold Nat.ModEq at h'
  omega

/-- **Theorem F (c)**: the closed form of `KFeasible`, for every `b ≥ 64` and every `k` -/
theorem feasible_iff {b k : ℕ} (hb : 64 ≤ b) :
    Niceness.KFeasible b k ↔ k * b % 5 ≠ 1 ∧ ¬ (b % 4 = 3 ∧ k % 2 = 1) := by
  constructor
  · rintro ⟨n, hlen, hmod⟩
    refine ⟨?_, fun ⟨h4, hk⟩ => not_feasible_parity (by omega) h4 hk n hmod⟩
    have := len_sum_mod5 (n := n) (by omega : 2 ≤ b)
    rwa [hlen] at this
  · rintro ⟨h5, hpar⟩
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · exact ⟨0, by simp [Niceness.len], by simp [Nat.ModEq]⟩
    · obtain ⟨r, hr⟩ := residue_exists (by omega) hpar
      obtain ⟨N₁, M, w₂, w₃, C⟩ := class_exists hb h5 (by nlinarith)
      -- a root of the class in the residue class of `r` modulo `b − 1`
      have hb1 : 0 < b - 1 := by omega
      set t := (r + (b - 1) * N₁ - N₁) % (b - 1) with ht
      have htM : t < M := lt_of_lt_of_le (Nat.mod_lt _ hb1) (by have := C.hbM; omega)
      have hcong : N₁ + t ≡ r [MOD b - 1] := by
        unfold Nat.ModEq
        rw [ht, Nat.add_mod_mod]
        have h1 : N₁ ≤ (b - 1) * N₁ := Nat.le_mul_of_pos_left N₁ hb1
        rw [show N₁ + (r + (b - 1) * N₁ - N₁) = r + (b - 1) * N₁ by omega,
          Nat.add_mul_mod_self_left]
      refine ⟨N₁ + t, (C.mem _).2 ⟨by omega, by omega⟩, ?_⟩
      exact ((hcong.pow 2).add (hcong.pow 3)).trans hr

end KNice5
