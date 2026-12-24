import R6Check69SoundI

/-!
# Round 6, leg 10 (builder D): the assembly `row_ok_of_pieces` / `row_ok_of_check`

The four facts not yet proved in my files enter as hypotheses in exactly the form of the helpers' theorems
(`NOTES-D.md`, "GOALS FOR B AND C"): `classes_sound` (builder C), `tail_sound` (builder B), `sumBd_eq` and
`bill_le` (split off for builder A; open).
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

/-- one row, from its per-piece kernel facts -/
theorem row_ok_of_pieces (pp : List (ℕ × ℕ × ℕ)) (sq sq64 : List ℕ) (cls : List (List ℕ)) (tx ty : Tab69)
    (r : Row69)
    (hsq : sqOK sq = true) (hsq64 : sq64OK sq64 = true) (htx : tabOK sq tx = true) (hty : tabOK sq ty = true)
    (htm : tabsMatch tx ty r = true) (hd : dirsEq r.dirs (primAll 32) = true) (h12 : n12OK r = true)
    (h3 : n3OK sq64 tx ty r = true) (h4 : n4OK cls r = true) (h5 : n5OK sq pp tx ty r = true)
    (h6 : n6OK sq64 tx ty r = true) (h7 : n7OK r = true)
    (hclasses : (∀ D ∈ boxDirs I₀, Row.Cd (decode pp r) D ≤ (decode pp r).θ) → n4OK cls r = true →
      (decode pp r).classes)
    (htail : TabFacts2 sq tx → TabFacts2 sq ty → qle (tailU tx ty r) (r.tailUb, D) = true →
      ∀ {Z : ℕ} {R : ℤ}, (decode pp r).Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
        outEx (decode pp r).P ((decode pp r).Z₀ : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ))
    (hB : ∑ D ∈ boxDirs I₀, ((Row.Bd (decode pp r) D : ℚ) : ℝ) = 2 * ((sumB r.dirs : ℕ) : ℝ) / ((D : ℕ) : ℝ))
    (hbill : ∑ q ∈ (Finset.Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q),
        max 0 (((Row.Hq (decode pp r) q : ℚ) : ℝ) - ((decode pp r).θ : ℝ)) * Real.logb 2 (q.minFac : ℝ) ≤
      ((billAux r.th r.H pp : ℕ) : ℝ) / (((D : ℕ) : ℝ) * 256)) :
    (decode pp r).OK r.surv := by
  have N := n12_sound pp r h12
  obtain ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := N.pos
  have hm' := htm
  unfold tabsMatch at hm'
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm'
  obtain ⟨⟨⟨hxw, hxwd⟩, hxh, hxhd⟩, ⟨hyw, hywd⟩, hyh, hyhd⟩ := hm'
  have fx := tabOK_sound sq tx (by rw [hxwd]; exact hwd) (by rw [hxh]; exact hhn) (by rw [hxhd]; exact hhd) htx
  have fy := tabOK_sound sq ty (by rw [hywd]; exact hpd) (by rw [hyh]; exact hcn) (by rw [hyhd]; exact hcd) hty
  have hch := chords_sound pp sq64 hsq64 tx ty r fx fy htm N hd h3
  have hC : ∀ D ∈ boxDirs I₀, Row.Cd (decode pp r) D ≤ (decode pp r).θ := fun D hD => (hch D hD).2.2.2.2.2
  have h5' := h5
  unfold n5OK at h5'
  simp only [forceN_eq, forceQ_eq, Bool.and_eq_true] at h5'
  exact ⟨N.side, N.consts, hch, hclasses hC h4,
    budget_sound pp sq hsq tx ty r fx fy htm N h5
      (fun hZ hR => htail (tabOK_sound2 sq tx htx) (tabOK_sound2 sq ty hty) h5'.1 hZ hR) hB hbill,
    lines_sound pp sq64 hsq64 tx ty r fx fy htm N hd h6, n7_sound pp r hd h7⟩

/-- the same from the whole check -/
theorem row_ok_of_check (pp : List (ℕ × ℕ × ℕ)) (sq sq64 : List ℕ) (cls : List (List ℕ)) (tx ty : Tab69)
    (r : Row69)
    (hsq : sqOK sq = true) (hsq64 : sq64OK sq64 = true) (htx : tabOK sq tx = true) (hty : tabOK sq ty = true)
    (h : check69 sq sq64 pp cls tx ty r = true)
    (hclasses : (∀ D ∈ boxDirs I₀, Row.Cd (decode pp r) D ≤ (decode pp r).θ) → n4OK cls r = true →
      (decode pp r).classes)
    (htail : TabFacts2 sq tx → TabFacts2 sq ty → qle (tailU tx ty r) (r.tailUb, D) = true →
      ∀ {Z : ℕ} {R : ℤ}, (decode pp r).Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
        outEx (decode pp r).P ((decode pp r).Z₀ : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ))
    (hB : ∑ D ∈ boxDirs I₀, ((Row.Bd (decode pp r) D : ℚ) : ℝ) = 2 * ((sumB r.dirs : ℕ) : ℝ) / ((D : ℕ) : ℝ))
    (hbill : ∑ q ∈ (Finset.Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q),
        max 0 (((Row.Hq (decode pp r) q : ℚ) : ℝ) - ((decode pp r).θ : ℝ)) * Real.logb 2 (q.minFac : ℝ) ≤
      ((billAux r.th r.H pp : ℕ) : ℝ) / (((D : ℕ) : ℝ) * 256)) :
    (decode pp r).OK r.surv := by
  unfold check69 at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨hm, hd⟩, h12, h3⟩, ⟨h4, h5⟩, h6, h7⟩ := h
  exact row_ok_of_pieces pp sq sq64 cls tx ty r hsq hsq64 htx hty hm hd h12 h3 h4 h5 h6 h7 hclasses htail hB hbill

end F12S.R6.C69
