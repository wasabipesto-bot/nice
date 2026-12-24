import R6Check69SoundL
import R6Check69SoundN4
import R7Check69M9SoundC
import R7Check69M9SoundI
import R7Check69M9SoundT

/-!
# Round 7, leg C-R7 (builder C): one row at `Mc` — `row_okM_of_check`

The model is builder D's `row_ok_of_pieces` (`R6Check69SoundJ`): from the whole check `check69M Mc …`, F's
`check69M_sound_part` (side, consts, chords, lines, elim), C's `classes_sound` (N4, `M`-free), and the `Mc` forms
of N5: `budget_soundM` (with A's `sumBd_eq`, `bill_le`) and `tail_soundM`.
-/

namespace F12S.R7.C9

open F12S.R6 F12S.R6.Enc F12S.R6.C69 Real Finset

theorem row_okM_of_check (Mc : ℕ) (hMc : 16000000 ≤ Mc) (pp : List (ℕ × ℕ × ℕ)) (sq sq64 : List ℕ)
    (cls : List (List ℕ)) (tx ty : Tab69) (r : Row69) (hpp : PPFacts pp) (hcert : ClsCert pp cls)
    (hsq : sqOK sq = true) (hsq64 : sq64OK sq64 = true) (htx : tabOK sq tx = true) (hty : tabOK sq ty = true)
    (h : check69M Mc sq sq64 pp cls tx ty r = true) : Row.OKM Mc (decode pp r) r.surv := by
  obtain ⟨hs, hc, hch, hl, he, h4, h5⟩ := check69M_sound_part Mc hMc pp sq sq64 hsq64 cls tx ty r htx hty h
  unfold check69M at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨hm, hd⟩, h12, -⟩, -, -⟩ := h
  have N := n12M_sound Mc hMc pp r h12
  obtain ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := N.pos
  have hm' := hm
  unfold tabsMatch at hm'
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm'
  obtain ⟨⟨⟨hxw, hxwd⟩, hxh, hxhd⟩, ⟨hyw, hywd⟩, hyh, hyhd⟩ := hm'
  have fx := tabOK_sound sq tx (by rw [hxwd]; exact hwd) (by rw [hxh]; exact hhn) (by rw [hxhd]; exact hhd) htx
  have fy := tabOK_sound sq ty (by rw [hywd]; exact hpd) (by rw [hyh]; exact hcn) (by rw [hyhd]; exact hcd) hty
  have hC : ∀ D ∈ boxDirs I₀, Row.Cd (decode pp r) D ≤ (decode pp r).θ := fun D hD => (hch D hD).2.2.2.2.2
  have h5' := h5
  unfold n5OK at h5'
  simp only [forceN_eq, forceQ_eq, Bool.and_eq_true] at h5'
  exact ⟨hs, hc, hch, classes_sound pp cls r hpp hcert hd hC h4,
    budget_soundM Mc pp sq hsq tx ty r fx fy hm N h5
      (fun hZ hR => tail_soundM Mc pp sq r tx ty fx fy (tabOK_sound2 sq tx htx) (tabOK_sound2 sq ty hty) hsq hm N
        h5'.1 hZ hR)
      (sumBd_eq pp r hd) (bill_le pp r hpp (by rw [n4Aux_len _ _ _ _ h4, hcert.1])),
    hl, he⟩

end F12S.R7.C9
