import R6Check69N4D_1
import R6Check69N4D_2
import R6Check69N4D_3
import R6Check69N4D_4
import R6Check69N4D_5
import R6Check69N4D_6
import R6Check69N4D_7
import R6Check69N4D_8
import R6Check69N4D_9
import R6Check69N4D_10
import R6Check69N4D_11

/-!
# Round 6, leg 10 N4 (builder C): the shared class certificate `ClsCert pp69 cls69` (Mathlib-free)

From the eleven block theorems `n4blk_1` … `n4blk_11` (each `certBlock … = true` by `decide +kernel`).
-/

namespace F12S.R6.C69

set_option maxRecDepth 100000

/-- the shared certificate: one certificate per prime power of `pp`, aligned with `cls` -/
def ClsCert (pp : List (Nat × Nat × Nat)) (cls : List (List Nat)) : Prop :=
  cls.length = pp.length ∧ ∀ (i : Nat) (e : Nat × Nat × Nat), pp[i]? = some e →
    ∃ cl : List (Nat × List Nat), certQ e.1 e.2.1 cl (nthL cls i) = true

theorem nthT3_eq : ∀ (pp : List (Nat × Nat × Nat)) (i : Nat) (e : Nat × Nat × Nat), pp[i]? = some e → nthT3 pp i = e
  | [], _, _, h => by simp at h
  | a :: l, 0, e, h => by simp at h; simp [nthT3, h]
  | a :: l, i + 1, e, h => by simp at h; simp only [nthT3]; exact nthT3_eq l i e (by simpa using h)

theorem certBlock_spec (pp : List (Nat × Nat × Nat)) (cls : List (List Nat)) :
    ∀ (a : Nat) (L : List (List (Nat × List Nat))), certBlock pp cls a L = true → ∀ k, k < L.length →
      ∃ cl, certQ (nthT3 pp (a + k)).1 (nthT3 pp (a + k)).2.1 cl (nthL cls (a + k)) = true
  | a, [], _, k, hk => by simp at hk
  | a, cl :: L, h, k, hk => by
    simp only [certBlock, Bool.and_eq_true] at h
    cases k with
    | zero => exact ⟨cl, by simpa using h.1⟩
    | succ k =>
      obtain ⟨c, hc⟩ := certBlock_spec pp cls (Nat.add a 1) L h.2 k (by simp at hk; omega)
      exact ⟨c, by rw [show a + (k + 1) = Nat.add a 1 + k by simp [Nat.add_eq]; omega]; exact hc⟩

theorem pp69_len : pp69.length = 336 := by decide +kernel

theorem cls69_cert : ClsCert pp69 cls69 := by
  refine ⟨by decide +kernel, fun i e he => ?_⟩
  rw [← nthT3_eq pp69 i e he]
  have hi : i < 336 := by
    have := (List.getElem?_eq_some_iff.mp he).1; rw [pp69_len] at this; exact this
  have hb : ∀ (a : Nat) (L : List (List (Nat × List Nat))), certBlock pp69 cls69 a L = true → a ≤ i →
      i < a + L.length → ∃ cl, certQ (nthT3 pp69 i).1 (nthT3 pp69 i).2.1 cl (nthL cls69 i) = true := by
    intro a L h h1 h2
    have := certBlock_spec pp69 cls69 a L h (i - a) (by omega)
    rwa [show a + (i - a) = i by omega] at this
  by_cases h1 : i < 38
  · exact hb 0 _ n4blk_1 (by omega) (by simp only [List.length_cons, List.length_nil]; omega)
  by_cases h2 : i < 71
  · exact hb 38 _ n4blk_2 (by omega) (by simp only [List.length_cons, List.length_nil]; omega)
  by_cases h3 : i < 102
  · exact hb 71 _ n4blk_3 (by omega) (by simp only [List.length_cons, List.length_nil]; omega)
  by_cases h4 : i < 133
  · exact hb 102 _ n4blk_4 (by omega) (by simp only [List.length_cons, List.length_nil]; omega)
  by_cases h5 : i < 164
  · exact hb 133 _ n4blk_5 (by omega) (by simp only [List.length_cons, List.length_nil]; omega)
  by_cases h6 : i < 195
  · exact hb 164 _ n4blk_6 (by omega) (by simp only [List.length_cons, List.length_nil]; omega)
  by_cases h7 : i < 225
  · exact hb 195 _ n4blk_7 (by omega) (by simp only [List.length_cons, List.length_nil]; omega)
  by_cases h8 : i < 256
  · exact hb 225 _ n4blk_8 (by omega) (by simp only [List.length_cons, List.length_nil]; omega)
  by_cases h9 : i < 286
  · exact hb 256 _ n4blk_9 (by omega) (by simp only [List.length_cons, List.length_nil]; omega)
  by_cases h10 : i < 316
  · exact hb 286 _ n4blk_10 (by omega) (by simp only [List.length_cons, List.length_nil]; omega)
  by_cases h11 : i < 336
  · exact hb 316 _ n4blk_11 (by omega) (by simp only [List.length_cons, List.length_nil]; omega)
  omega

end F12S.R6.C69
