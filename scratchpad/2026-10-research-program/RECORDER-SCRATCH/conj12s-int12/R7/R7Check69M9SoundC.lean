import R7Check69M9SoundB
import R6Check69SoundF

/-!
# Round 7, leg 4: soundness of the row checker at `Mc`, part C: what `check69M` gives so far (builder F)

The conjuncts `sideM`, `constsM`, `chordsM`, `lines`, `elimM` of `Row.OKM Mc` from `check69M Mc`, with the tables
checked by `tabOK`. N6 is builder D's `lines_sound` (`R6Check69SoundF`) with `N12M Mc` for `N12` (it uses only the
positivity facts). The conjuncts `classes` (N4) and the budget (N5; at `Mc` it is `Row.budgetM`, through `Z₀`) are
returned as the Boolean checks: their soundness is round 6's (builders B, C, D; not written at the time of this
file) and, for N5, its port to `Mc`.
-/

set_option linter.unusedVariables false

namespace F12S.R7.C9

open F12S.R6 F12S.R6.Enc F12S.R6.C69 Real Finset

theorem lines_soundM (Mc : ℕ) (pp : List (ℕ × ℕ × ℕ)) (sq64 : List ℕ) (hsq : sq64OK sq64 = true) (tx ty : Tab69)
    (r : Row69) (fx : TabFacts tx) (fy : TabFacts ty) (hm : tabsMatch tx ty r = true) (h12 : N12M Mc pp r)
    (hd : dirsEq r.dirs (primAll 32) = true) (h6 : n6OK sq64 tx ty r = true) : (decode pp r).lines := by
  unfold n6OK at h6
  simp only [Bool.and_eq_true] at h6
  obtain ⟨hf, hl⟩ := h6
  obtain ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := h12.pos
  refine ⟨far_sound r ⟨hhn, hhd, hcn, hcd⟩ hf, ?_⟩
  intro D hD
  obtain ⟨j, e, hj, hL, hN, hL1, hL32, hN1, hN32, -, -, -, hcap⟩ := find_dec pp r hd D hD
  have := lineOK_sound sq64 hsq tx ty r fx fy hm e hL1 hL32 hN1 hN32 ⟨hhn, hhd, hcn, hcd⟩
    (linesAux_sound sq64 tx ty r r.dirs hl j e hj) D.2 hN.symm
  show 2 * (∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * |coef ((decode pp r).P.w : ℝ) ((decode pp r).P.h : ℝ) ((k : ℤ) * D.2)| *
      |coef ((decode pp r).P.p : ℝ) ((decode pp r).P.c : ℝ) ((k : ℤ) * D.1)| +
        4 / (5 * π ^ 4 * ((decode pp r).P.h : ℝ) * ((decode pp r).P.c : ℝ) * ((D.1 : ℝ) * |(D.2 : ℝ)|) ^ 2 * 64 ^ 2 * 8)) <
      ((decode pp r).mu : ℝ) * Real.sqrt ((Row.cap (decode pp r) D : ℝ) + 1)
  rw [hcap, ← hL]
  exact this

theorem check69M_sound_part (Mc : ℕ) (hMc : 16000000 ≤ Mc) (pp : List (ℕ × ℕ × ℕ)) (sq sq64 : List ℕ)
    (hsq64 : sq64OK sq64 = true) (cls : List (List ℕ)) (tx ty : Tab69) (r : Row69)
    (htx : tabOK sq tx = true) (hty : tabOK sq ty = true) (h : check69M Mc sq sq64 pp cls tx ty r = true) :
    Row.sideM Mc (decode pp r) ∧ Row.constsM Mc (decode pp r) ∧ Row.chordsM Mc (decode pp r) ∧
      (decode pp r).lines ∧ Row.elimM Mc (decode pp r) r.surv ∧
      n4OK cls r = true ∧ n5OK sq pp tx ty r = true := by
  unfold check69M at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨hm, hd⟩, h12, h3⟩, ⟨h4, h5⟩, h6, h7⟩ := h
  have N := n12M_sound Mc hMc pp r h12
  obtain ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := N.pos
  have hm' := hm
  unfold tabsMatch at hm'
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm'
  obtain ⟨⟨⟨hxw, hxwd⟩, hxh, hxhd⟩, ⟨hyw, hywd⟩, hyh, hyhd⟩ := hm'
  have fx := tabOK_sound sq tx (by rw [hxwd]; exact hwd) (by rw [hxh]; exact hhn) (by rw [hxhd]; exact hhd) htx
  have fy := tabOK_sound sq ty (by rw [hywd]; exact hpd) (by rw [hyh]; exact hcn) (by rw [hyhd]; exact hcd) hty
  exact ⟨N.side, N.consts, n3M_sound Mc pp sq64 hsq64 tx ty r fx fy hm N hd h3,
    lines_soundM Mc pp sq64 hsq64 tx ty r fx fy hm N hd h6, n7M_sound Mc pp r hd h7, h4, h5⟩

end F12S.R7.C9
