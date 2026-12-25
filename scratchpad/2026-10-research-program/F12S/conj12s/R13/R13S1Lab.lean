import Labels
import R13S0Eq

/-!
# Round 13, leg S1: the checker's four labels are the package's digits (`R13S1Lab`)

Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean
proof of conjecture 12. Design: `F12S/DESIGN-ROUND13.md`, leg S1 (NB §1, the digits as floors).

From the package's `rat_digit` (through `cube_eq`, `lab_eq_rho` and `square_eq`) and leg S0's `s0_lab*`.
Helpers carry the prefix `s1_`.
-/

namespace F12S.R13

open Lumen.Address F12S F12S.C70

/-- the cast of the checker's outer floor -/
theorem s1_cast (A B C : ℕ) : (((A * (B % C)) / C : ℕ) : ℤ) = (A : ℤ) * ((B : ℤ) % (C : ℤ)) / (C : ℤ) := by
  push_cast; rfl

/-- `C(k, 2)` in `ℕ` and in `ℤ` -/
theorem s1_tri (k : ℕ) : ((k * (k - 1) / 2 : ℕ) : ℤ) = (k : ℤ) * ((k : ℤ) - 1) / 2 := by
  rcases k with _ | k
  · simp
  · rw [Nat.add_sub_cancel]
    push_cast
    ring_nf

/-- S1 `labC_sound`: the checker's cube label at a position `k ≥ 0` is the package's cube digit -/
theorem labC_sound {m : ℕ} (hm : 0 < m) (x k : ℕ) :
    ((R13K.labC m x k : ℕ) : ℤ) = digit m (phase m x (k : ℤ) / m) := by
  rw [cube_eq hm, lab_eq_rho _ _ _ (by exact_mod_cast hm), s0_labC, s1_cast]
  unfold rho
  have hB : ((x * x * x * (m * m * (k * (k - 1) / 2) + m * k + 1) : ℕ) : ℤ) =
      (x : ℤ) ^ 3 * ((m : ℤ) ^ 2 * ((k : ℤ) * ((k : ℤ) - 1) / 2) + (m : ℤ) * k + 1) := by
    rw [Nat.cast_mul, Nat.cast_add, Nat.cast_add, Nat.cast_mul (m * m), s1_tri]
    push_cast
    ring
  rw [hB]
  push_cast
  ring_nf

/-- S1 `labCn_sound`: the same at the position `−n` -/
theorem labCn_sound {m : ℕ} (hm : 0 < m) (x n : ℕ) :
    ((R13K.labCn m x n : ℕ) : ℤ) = digit m (phase m x (-(n : ℤ)) / m) := by
  rw [cube_eq hm, lab_eq_rho _ _ _ (by exact_mod_cast hm), s0_labCn, s1_cast]
  unfold rho
  have h1 : n ≤ n * (n + 1) / 2 := by
    rw [Nat.le_div_iff_mul_le (by norm_num)]
    rcases n with _ | n
    · simp
    · nlinarith
  have h2 : n ≤ m * (n * (n + 1) / 2) := le_trans h1 (Nat.le_mul_of_pos_left _ hm)
  have hle : m * n ≤ m * m * (n * (n + 1) / 2) := by
    calc m * n ≤ m * (m * (n * (n + 1) / 2)) := Nat.mul_le_mul_left _ h2
      _ = m * m * (n * (n + 1) / 2) := by ring
  have hB : ((x * x * x * (m * m * (n * (n + 1) / 2) - m * n + 1) : ℕ) : ℤ) =
      (x : ℤ) ^ 3 * ((m : ℤ) ^ 2 * ((n : ℤ) * ((n : ℤ) + 1) / 2) - (m : ℤ) * n + 1) := by
    rw [Nat.cast_mul, Nat.cast_add, Nat.cast_sub hle]
    push_cast
    ring
  have hneg : (-(n : ℤ)) * (-(n : ℤ) - 1) = (n : ℤ) * ((n : ℤ) + 1) := by ring
  rw [hB, hneg]
  push_cast
  ring_nf

/-- S1 `labS_sound`: the checker's square label of the high end is the package's `square m x 1` -/
theorem labS_sound {m : ℕ} (hm : 0 < m) (x a : ℕ) :
    ((R13K.labS m x a : ℕ) : ℤ) = square m x 1 (a : ℤ) := by
  rw [square_eq hm, s0_labS, s1_cast]
  push_cast
  ring_nf

/-- S1 `labSn_sound`: the checker's square label of the low end is the package's `square m x (−1)`; `1 ≤ a` is
needed (at `a = 0` the truncated subtraction `m·a − 1` is `0`) -/
theorem labSn_sound {m : ℕ} (hm : 0 < m) (x a : ℕ) (ha : 1 ≤ a) :
    ((R13K.labSn m x a : ℕ) : ℤ) = square m x (-1) (a : ℤ) := by
  rw [square_eq hm, s0_labSn, s1_cast]
  have hle : 1 ≤ m * a := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero hm.ne' (by omega))
  rw [Nat.cast_mul (x * x), Nat.cast_sub hle]
  push_cast
  ring_nf

end F12S.R13
