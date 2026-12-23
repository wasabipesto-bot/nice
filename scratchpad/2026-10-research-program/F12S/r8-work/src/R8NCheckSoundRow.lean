import R8NCheckSoundBudget
import R8NCheckSoundLines

/-!
# Round 8, track N, leg N5: the five fields of a row's `OK` from the checks (builder H)

`row_ok_of_checkN`: the shared checks (`sqOK sq`, `sq64OK sq64`, `ycOK Yc`, `ppOKN pp`, the two `TabN` tables
`tx`, `ty` and the round-6 table `t6`, the class certificate `ClsCertN tab pp cls` with `pidxCheckN tab`), the
per-row checks `checkNB … r = true` and `classesOKN cls r = true`, and builder B's N5b statements (explicit
hypotheses `OutNB`, `TabUp64`, `TabBm64`, `TabBms64`, `AxisLeG`, `AxisYNB`) give
`r.side ∧ r.chords ∧ r.classes ∧ r.budget ∧ r.lines` for `decN pp r`.
-/

namespace F12S.R8.NC

open F12S.R6 F12S.R6.Enc F12S.R6.C69 F12S.R8 Real Finset

/-- the shared, row-independent facts -/
structure SharedN (sq sq64 : List ℕ) (Yc : ℕ) (pp : List (ℕ × ℕ × ℕ)) (tab : List (List ℕ))
    (cls : List (List ℕ)) : Prop where
  hsq : sqOK sq = true
  hsq64 : sq64OK sq64 = true
  hyc : ycOK Yc = true
  hpp : PPFactsN pp
  htab : pidxCheckN tab = true
  hlenP : (primAllN 64).length ≤ 4095
  hcert : ClsCertN tab pp cls

-- **N5's soundness**: every field of a row's `OK` from the Boolean checks
set_option maxRecDepth 100000 in
theorem row_ok_of_checkN (sq sq64 : List ℕ) (Yc : ℕ) (pp : List (ℕ × ℕ × ℕ)) (tab : List (List ℕ))
    (cls : List (List ℕ)) (hS : SharedN sq sq64 Yc pp tab cls)
    (tx ty : TabN) (t6 : Tab69) (r : RowNc)
    (hx : tabNOK (xP r.wn r.wd r.hn r.hd) sq tx = true) (hy : tabNOK (yP Yc) sq ty = true)
    (ht6 : tabOK sq t6 = true) (hlen : r.H.length = pp.length)
    (hc : checkNB sq sq64 pp Yc tx ty t6 r = true) (h4 : classesOKN cls r = true)
    (hout : OutNB) (hup : TabUp64) (hbm : TabBm64) (hbms : TabBms64) (hAx : AxisLeG) (hAy : AxisYNB) :
    (decN pp r).side ∧ (decN pp r).chords ∧ (decN pp r).classes ∧ (decN pp r).budget ∧ (decN pp r).lines := by
  unfold checkNB at hc
  simp only [Bool.and_eq_true] at hc
  obtain ⟨⟨⟨hd, hs⟩, hcert, hch⟩, hli, hbu⟩ := hc
  obtain ⟨hside, hwd, hhd, hhn, hbS, hmu, hZ⟩ := side_soundN pp r hs
  rw [forceN_eq] at hcert
  have hC := cert_soundN r (by omega) hcert
  have hwdR : (0 : ℕ) < r.wd := hwd
  have fx : TabNF (fun n : ℤ => |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) n|) sq tx :=
    tabN_sound _ _ (xP_sound r.wn r.wd r.hn r.hd hwd hhn hhd) sq tx hx
  have fy : TabNF (Ycoef aNB) sq ty := tabN_sound _ _ (yP_sound Yc hS.hyc) sq ty hy
  have hchords := chords_soundN pp sq64 hS.hsq64 sq tx ty r fx fy hbS hZ hC.iZ hd hch
  have hCθ : ∀ D ∈ boxDirs INB, RowNB.Cd (decN pp r) D ≤ (decN pp r).θ := fun D hD => (hchords D hD).2.2.2.2.2
  refine ⟨hside, hchords, classes_soundN hS.htab hS.hlenP pp cls r hS.hpp hS.hcert hd hCθ h4,
    budget_soundN pp hS.hpp sq hS.hsq t6 ht6 r hwd hhd hhn hbS hZ hC hd hlen hbu hout hup hbm hbms hAx hAy,
    lines_soundN pp sq64 hS.hsq64 Yc hS.hyc sq tx ty r fx fy hwd hhd hhn hmu hd hli⟩

end F12S.R8.NC
