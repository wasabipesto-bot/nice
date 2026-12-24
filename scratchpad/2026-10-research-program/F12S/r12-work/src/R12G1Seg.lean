import R12Defs
import Windows
import F12S.C70.Bridge

/-!
# Round 12, leg L1: G0 `phase_Fq`, G1 `seg_high`, G2 `seg_low` (`R12G1Seg`)

ND (1) for the ends, and XII5 Lemmas 1, 2 at an end as a `Seg`: the window (`Window.high`, `Window.low`) gives
`disjoint` and `win`; the cube–cube distinctness comes from `C70.highOK_inj`, `C70.lowOK_inj` through `cube_eq`.
Helpers carry the prefix `g1_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- G0 `phase_Fq` (ND (1) for ends): `X = x³`, `W = 0`, `η = 1`, constant `X/m²` -/
theorem phase_Fq (m x : ℕ) (k : ℤ) :
    phase m x k = Fq m ((x : ℤ) ^ 3) 0 1 ((((x : ℤ) ^ 3 : ℤ) : ℝ) / (m : ℝ) ^ 2) k := by
  unfold phase Fq
  push_cast
  ring

/-- distinct labels on `lo … hi` give distinct cube digits of the end phase there -/
theorem g1_cinj_of {m x : ℕ} (hm : 0 < m) {lo hi : ℤ}
    (hne : ∀ i j : ℤ, lo ≤ i → i < j → j ≤ hi → C70.lab m ((x : ℤ) ^ 3) i ≠ C70.lab m ((x : ℤ) ^ 3) j) :
    ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (phase m x k / m) = digit m (phase m x k' / m) → k = k' := by
  intro k k' h1 h2 h3 h4 he
  rw [cube_eq hm, cube_eq hm] at he
  rcases lt_trichotomy k k' with h | h | h
  · exact absurd he (hne k k' h1 h h4)
  · exact h
  · exact absurd he.symm (hne k' k h3 h h2)

/-- G1 `seg_high` (XII5 Lemmas 1, 2 at a high end: `Window.high` with the cube–cube distinctness of
`C70.Bridge.highOK_inj`) -/
theorem seg_high {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E) (h : KGe (m + 1) x E) :
    Seg m x E 1 1 (phase m x) 2 ((E : ℤ) - 5) := by
  have w := Lumen.Address.high hm hx1 hxm hE h
  refine ⟨w.disjoint, ⟨2, (E : ℤ) - 5, w⟩, ?_⟩
  rcases h with h | ⟨u, hu, -, hh⟩
  · omega
  have hz3 : lead0 (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) ≤ 2 := by
    unfold lead0; split_ifs <;> omega
  apply g1_cinj_of (by omega)
  intro i j hi hij hj
  exact C70.highOK_inj m x u hm hx1 hxm hh i j (by omega) hij (by omega)

/-- G2 `seg_low` (the same at a low end: `Window.low` with `C70.Bridge.lowOK_inj`) -/
theorem seg_low {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (h : JGe (m + 1) x E) :
    Seg m x E (-1) 3 (phase m x) (-(E : ℤ)) (-1) := by
  have w := Lumen.Address.low hm hx1 hxm h
  refine ⟨w.disjoint, ⟨_, _, w⟩, ?_⟩
  obtain ⟨v, hv, -, hl⟩ := h
  apply g1_cinj_of (by omega)
  intro i j hi hij hj
  exact C70.lowOK_inj m x v hm hx1 hxm hl i j (by omega) hij hj

end F12S.R12
