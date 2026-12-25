import R15Defs

/-!
# Round 15, leg W1 (`R15W1Three`): TD §7.2: the digit 3

PROVED leg of round 15 (`F12S/DESIGN-ROUND15.md` Part 3 and 5.2; the statement is frozen and untouched). NEW (no
model module): `Lumen.Address.high`/`low` give the window of the end; its field `disjoint` is
contradicted by the labels `27` (high: cube position `k = 2`, square address `3`) and `81` (low: `k = −2`, address `9`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- an integer label: `(M + 1)·(N mod D)/D = c` when `0 ≤ N < D` and `(M + 1)·N = r + D·c` with `0 ≤ r < D` -/
theorem w1_lab {M D N c r : ℤ} (hD : 0 < D) (hN0 : 0 ≤ N) (hND : N < D) (hr0 : 0 ≤ r) (hr : r < D)
    (hm1 : (M + 1) * N = r + D * c) : (M + 1) * (N % D) / D = c := by
  rw [Int.emod_eq_of_lt hN0 hND, hm1, Int.add_mul_ediv_left _ _ hD.ne', Int.ediv_eq_zero_of_lt hr0 hr,
    zero_add]

/-- W1 `three_end41` (TD §7.2, "For x = 3 the low labels D(−2) = y₈ = 81 and high labels D(2) = y₄ = 27 give
collisions"): the digit `3` has no end of length `E ≥ 11`, for every `m ≥ 100`. NEW in round 15 -/
theorem three_end41 {m E : ℕ} (hm : 100 ≤ m) (hE : 11 ≤ E) :
    ¬ KGe (m + 1) 3 E ∧ ¬ JGe (m + 1) 3 E := by
  have hm0 : 0 < m := by omega
  have hM : (100 : ℤ) ≤ m := by exact_mod_cast hm
  have hmR : (m : ℝ) ≠ 0 := by positivity
  have h2 : (100 : ℤ) * m ≤ (m : ℤ) ^ 2 := by nlinarith
  have h3 : (100 : ℤ) * (m : ℤ) ^ 2 ≤ (m : ℤ) ^ 3 := by nlinarith [sq_nonneg (m : ℤ)]
  constructor
  · -- high: the cube label at `k = 2` and the square label at `a = 3` are both `27`
    intro hK
    have w := Lumen.Address.high (by omega : 2 ≤ m) (by norm_num : 1 ≤ 3) (by omega : 3 < m)
      (by omega : 8 ≤ E) hK
    have hc : Lumen.Address.digit m (Lumen.Address.phase m 3 2 / m) = 27 := by
      have e1 : Lumen.Address.phase m 3 2 / m =
          ((27 * (m : ℤ) ^ 2 + 54 * m + 27 : ℤ) : ℝ) / ((m ^ 3 : ℕ) : ℝ) := by
        unfold Lumen.Address.phase
        push_cast
        field_simp
        ring
      rw [e1, Lumen.Address.rat_digit m (m ^ 3) _ (by positivity)]
      push_cast
      exact w1_lab (r := 81 * (m : ℤ) ^ 2 + 81 * m + 27) (by positivity) (by nlinarith) (by nlinarith)
        (by nlinarith) (by nlinarith) (by ring)
    have hs : Lumen.Address.square m 3 1 3 = 27 := by
      rw [Lumen.Address.square_eq hm0]
      push_cast
      exact w1_lab (r := 36 * (m : ℤ) + 9) (by positivity) (by nlinarith) (by nlinarith)
        (by nlinarith) (by nlinarith) (by ring)
    exact w.disjoint 3 2 (by norm_num) (by omega) (by norm_num) (by omega) (hc.trans hs.symm)
  · -- low: the cube label at `k = −2` and the square label at `a = 9` are both `81`
    intro hJ
    have w := Lumen.Address.low (by omega : 2 ≤ m) (by norm_num : 1 ≤ 3) (by omega : 3 < m) hJ
    have hc : Lumen.Address.digit m (Lumen.Address.phase m 3 (-2) / m) = 81 := by
      have e1 : Lumen.Address.phase m 3 (-2) / m =
          ((81 * (m : ℤ) ^ 2 - 54 * m + 27 : ℤ) : ℝ) / ((m ^ 3 : ℕ) : ℝ) := by
        unfold Lumen.Address.phase
        push_cast
        field_simp
        ring
      rw [e1, Lumen.Address.rat_digit m (m ^ 3) _ (by positivity)]
      push_cast
      exact w1_lab (r := 27 * (m : ℤ) ^ 2 - 27 * m + 27) (by positivity) (by nlinarith) (by nlinarith)
        (by nlinarith) (by nlinarith) (by ring)
    have hs : Lumen.Address.square m 3 (-1) 9 = 81 := by
      rw [Lumen.Address.square_eq hm0]
      push_cast
      exact w1_lab (r := 72 * (m : ℤ) - 9) (by positivity) (by nlinarith) (by nlinarith)
        (by nlinarith) (by nlinarith) (by ring)
    exact w.disjoint 9 (-2) (by norm_num) (by omega) (by omega) (by norm_num) (hc.trans hs.symm)

end F12S.R15
