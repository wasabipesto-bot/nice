import R6Check69SoundT
import R6Check69SoundG

/-!
# Round 6: the bridge from builder D's table facts to the tail lemma (`R6Check69SoundT2`), builder B

`tailTab_of_facts : TabFacts t → TabFacts2 sq t → sqOK sq = true → TailTab sq t` (index and `getD`/`!` conversions),
and builder D's `tail_sound` with his exact statement (goals section of `NOTES-D.md`, CHANGED 18:31 UTC), as a
corollary of `tail_sound_tab`. Round 7 at any scale: `tail_core` with the same bridge.
-/

set_option linter.unusedVariables false

namespace F12S.R6.C69

open Real Finset F12S F12S.R6 F12S.R6.Enc

theorem tl_getD_eq {l : List ℕ} {i : ℕ} (hi : i < l.length) : l.getD i 0 = l[i]! := by
  rw [List.getD_eq_getElem _ _ hi, getElem!_pos l i hi]

theorem tailTab_of_facts (sq : List ℕ) (t : Tab69) (f : TabFacts t) (g : TabFacts2 sq t)
    (hsq : sqOK sq = true) : TailTab sq t := by
  unfold sqOK at hsq
  simp only [Bool.and_eq_true, Nat.beq_eq] at hsq
  have hl : sq.length = 4096 := by rw [← lenN_eq]; exact hsq.1
  refine ⟨f.len, f.col, g.sxq, g.sx33, f.sx, g.bmlen, g.bmslen, ?_, ?_, g.sbm, g.sbms⟩
  · intro b j hb hj
    have hidx : 32 * b + j < (t.xs.drop 32).length := by rw [List.length_drop, f.len]; omega
    have h := g.bm (32 * b + j) hidx
    have hdiv : (32 * b + j) / 32 = b := by omega
    rw [hdiv, tl_getD_eq (by rw [g.bmlen]; exact hb), List.getElem_drop] at h
    have hx : 32 + (32 * b + j) < t.xs.length := by rw [f.len]; omega
    rw [show 32 + 32 * b + j = 32 + (32 * b + j) by ring, getElem!_pos t.xs _ hx]
    exact h
  · intro b j hb hj
    have hzl : (List.zipWith (· * ·) t.xs sq).length = 4096 := by simp [f.len, hl]
    have hidx : 32 * b + j < ((List.zipWith (· * ·) t.xs sq).drop 32).length := by
      rw [List.length_drop, hzl]; omega
    have h := g.bms (32 * b + j) hidx
    have hdiv : (32 * b + j) / 32 = b := by omega
    rw [hdiv, tl_getD_eq (by rw [g.bmslen]; exact hb), List.getElem_drop, List.getElem_zipWith] at h
    have hx : 32 + (32 * b + j) < t.xs.length := by rw [f.len]; omega
    have hq : 32 + (32 * b + j) < sq.length := by rw [hl]; omega
    rw [show 32 + 32 * b + j = 32 + (32 * b + j) by ring, getElem!_pos t.xs _ hx, getElem!_pos sq _ hq]
    exact h

/-- **Builder D's `tail_sound`, exact statement.** -/
theorem tail_sound (pp : List (ℕ × ℕ × ℕ)) (sq : List ℕ) (r : Row69) (tx ty : Tab69)
    (fx : TabFacts tx) (fy : TabFacts ty) (gx : TabFacts2 sq tx) (gy : TabFacts2 sq ty) (hsq : sqOK sq = true)
    (hm : tabsMatch tx ty r = true) (h12 : N12 pp r)
    (ht : qle (tailU tx ty r) (r.tailUb, D) = true) :
    ∀ {Z : ℕ} {R : ℤ}, (decode pp r).Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
      outEx (decode pp r).P ((decode pp r).Z₀ : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ) :=
  tail_sound_tab pp sq r tx ty (tailTab_of_facts sq tx fx gx hsq) (tailTab_of_facts sq ty fy gy hsq) hsq hm h12 ht

end F12S.R6.C69
