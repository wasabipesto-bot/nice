import R15F1Tested
import R15C7Pairs
import R15Local
import R15Defs

/-!
# Round 15, F3 (`R15F3Short`): TD §8, the end test of the third row

FROZEN FILE (`F12S/DESIGN-ROUND15.md` Part 3). No placeholder of its own: `f3_short` and `end_short41` are
proved here from the frozen statements F1b `end_tested41` and C7 `pairs41`. The builder of the final chain copies
this file verbatim and recompiles it when the legs are DONE. NEW in round 15 (round 12 used residues modulo 512
and a digit sum; TD §8 uses the signed list modulo `2^i` of the contributed `Lumen.ThreeDyadic.short`). Part of a
Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- TD §8, "On reducing the necessary relations modulo 2^i, q = 1 allows ±3 and ±9, and q = 3 allows ±1": a
relation `qZ = mH + t` with `(q, |t|)` in the table of the third row puts `Z` in the signed list modulo `2^i` -/
theorem f3_short {i q : ℕ} {Z H t : ℤ} (hrel : (q : ℤ) * Z = ((3 * 2 ^ i : ℕ) : ℤ) * H + t)
    (hmem : (q, t.natAbs) ∈ Tab41 3) : Lumen.ThreeDyadic.short i Z := by
  simp [Tab41] at hmem
  have hb : ∀ s : ℕ, t.natAbs = s → t = s ∨ t = -(s : ℤ) := by
    intro s hs
    rcases Int.natAbs_eq t with h | h <;> rw [hs] at h
    · exact Or.inl h
    · exact Or.inr h
  rcases hmem with ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ <;>
    rcases hb _ h with ht | ht <;> push_cast at ht <;> subst ht <;> push_cast at hrel
  · exact ⟨3, by decide, Int.modEq_iff_dvd.mpr ⟨-3 * H, by linarith⟩⟩
  · exact ⟨-3, by decide, Int.modEq_iff_dvd.mpr ⟨-3 * H, by linarith⟩⟩
  · exact ⟨9, by decide, Int.modEq_iff_dvd.mpr ⟨-3 * H, by linarith⟩⟩
  · exact ⟨-9, by decide, Int.modEq_iff_dvd.mpr ⟨-3 * H, by linarith⟩⟩
  · exact ⟨1, by decide, Int.modEq_iff_dvd.mpr ⟨-H, by linarith⟩⟩
  · exact ⟨-1, by decide, Int.modEq_iff_dvd.mpr ⟨-H, by linarith⟩⟩

/-- F3 `end_short41` (TD §8, "Apply §5 to both ends"): an end of length `E` of `x = 3y` has `9y³` in the signed
list `±1, ±3, ±9` modulo `2^i`; from F1b, C7 (`Tab41 3`) and `f3_short` -/
theorem end_short41 {i x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row41 3 x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    Lumen.ThreeDyadic.short i (9 * (y : ℤ) ^ 3) := by
  obtain ⟨ε, A, lo, hi, hT⟩ := end_tested41 hi58 hrow hx1 hxm hend
  obtain ⟨q, H, t, hrel, hco, hmem⟩ := pairs41 hT (fun h => absurd h (by decide))
  have hZ : Zrow41 3 y = 9 * (y : ℤ) ^ 3 := by simp [Zrow41]
  rw [hZ] at hrel
  exact f3_short hrel hmem

end F12S.R15
