import R15S1Seg
import R15S2Seg
import R15C7Pairs
import R15F3Short
import R15Local
import R15Defs

/-!
# Round 15, F4 (`R15F4Int`): TD §8, the two interior tests

FROZEN FILE (`F12S/DESIGN-ROUND15.md` Part 3). No placeholder of its own: `f4_middle41` and `interior41` are
proved here from the frozen statements S1 `seg_x1_41`, S2 `seg_x7_41`, C7 `pairs41` and `f3_short` (the route of
round 12's `R12F4Int`). The builder of the final chain copies this file verbatim and recompiles it when the legs
are DONE. Part of a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- `middle a c = 9a²(3c − 2a)` is an odd multiple of three for odd `a`, `c` -/
theorem f4_middle41 {a c : ℕ} (ha : Odd a) (hc : Odd c) :
    Odd (Lumen.ThreeDyadic.middle (a : ℤ) (c : ℤ)) ∧ (3 : ℤ) ∣ Lumen.ThreeDyadic.middle (a : ℤ) (c : ℤ) := by
  unfold Lumen.ThreeDyadic.middle
  obtain ⟨a', rfl⟩ := ha
  obtain ⟨c', rfl⟩ := hc
  have ha' : Odd ((2 * a' + 1 : ℕ) : ℤ) := ⟨a', by push_cast; ring⟩
  have hc' : Odd ((2 * c' + 1 : ℕ) : ℤ) := ⟨c', by push_cast; ring⟩
  refine ⟨((show Odd (9 : ℤ) from ⟨4, by norm_num⟩).mul ha'.pow).mul
    (((show Odd (3 : ℤ) from ⟨1, by norm_num⟩).mul hc').sub_even (even_two_mul _)), ?_⟩
  exact ⟨3 * ((2 * a' + 1 : ℕ) : ℤ) ^ 2 * (3 * ((2 * c' + 1 : ℕ) : ℤ) - 2 * ((2 * a' + 1 : ℕ) : ℤ)), by ring⟩

/-- F4 `interior41` (TD §8, "Apply §5 … to both interiors of §1"): `Z₇ = 9A²(3C − 2A)` and `Z₁ = 9C²(3A − 2C)`
are in the signed list `±1, ±3, ±9` modulo `2^i`; from S2, S1, C7 with `d = 3` and `f3_short` -/
theorem interior41 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 3 * 2 ^ i) (hCm : 3 * C < 3 * 2 ^ i)
    (hd : Nat.digits (3 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (3 * 2 ^ i + 1) n)
    (hEu : E41 (3 * 2 ^ i) ≤ u) (hEv : E41 (3 * 2 ^ i) ≤ v) :
    Lumen.ThreeDyadic.short i (Lumen.ThreeDyadic.middle (A : ℤ) (C : ℤ)) ∧
      Lumen.ThreeDyadic.short i (Lumen.ThreeDyadic.middle (C : ℤ) (A : ℤ)) := by
  have hA1 : 1 ≤ 3 * A := by
    obtain ⟨k, hk⟩ := hA
    omega
  -- one segment: `Seg` to `Tested41` to C7, then the reduction modulo `2^i`
  have key : ∀ (Z c₁ : ℤ) (c₀ : ℝ) (lo hi : ℤ), Odd Z → (3 : ℤ) ∣ Z → (27 : ℤ) ∣ c₁ →
      lo + (E41 (3 * 2 ^ i) : ℤ) - 7 ≤ hi →
      Seg (3 * 2 ^ i) (3 * A) (E41 (3 * 2 ^ i)) 1 1 (Fq (3 * 2 ^ i) (3 * Z) c₁ (-1) c₀) lo hi →
      Lumen.ThreeDyadic.short i Z := by
    intro Z c₁ c₀ lo hi hZo hZ3 hc hlen hS
    have hT : Tested41 i (3 * 2 ^ i) 3 (3 * Z) Z (3 * A) 1 1 c₁ (-1) c₀ lo hi :=
      ⟨hi58, rfl, Or.inr ⟨rfl, hZ3⟩, hZo, by norm_num, hA1, hAm, Or.inl rfl, Or.inr rfl,
        (by norm_num : ((3 : ℕ) : ℤ) ∣ 27).trans hc, hlen, hS⟩
    obtain ⟨q, H, t, hrel, hco, hmem⟩ := pairs41 hT (fun h => absurd h (by decide))
    exact f3_short hrel hmem
  obtain ⟨c₁, c₀, hc, hS1⟩ := seg_x1_41 hi58 hA hC hAC hAm hCm hd hN hEu hEv
  obtain ⟨c₇, c₀', hc7, hS7⟩ := seg_x7_41 hi58 hA hC hAC hAm hCm hd hN hEu hEv
  obtain ⟨h7o, h73⟩ := f4_middle41 hA hC
  obtain ⟨h1o, h13⟩ := f4_middle41 hC hA
  constructor
  · have hX : (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) = 3 * Lumen.ThreeDyadic.middle A C := by
      unfold Lumen.ThreeDyadic.middle; ring
    rw [hX] at hS7
    exact key _ c₇ c₀' _ _ h7o h73 hc7 (by omega) hS7
  · have hX : (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) = 3 * Lumen.ThreeDyadic.middle C A := by
      unfold Lumen.ThreeDyadic.middle; ring
    rw [hX] at hS1
    exact key _ c₁ c₀ _ _ h1o h13 hc (by omega) hS1

end F12S.R15
