import R8NCheckSoundRow
import R8NYw

/-!
# Round 8, track N, leg N5: builder B's N5b statements discharge the hypotheses of `row_ok_of_checkN` (builder H)
-/

namespace F12S.R8.NC

open F12S.R6 F12S.R6.Enc F12S.R6.C69 F12S.R8 Real Finset

theorem outNB_holds : OutNB := fun {_x} hx {_Z₀} hZ0 {_A1 _V3 _UX _HX _UP _BX _BXS} hA1 hV3 hUX hHX hUP hBX hBXS {_Z} {_R} hZ hR =>
  NY.out_NB hx hZ0 hA1 hV3 hUX hHX hUP hBX hBXS hZ hR
theorem tabUp64_holds : TabUp64 := fun {_sq _t} f hhn hhd => NY.tab_up64 f hhn hhd
theorem tabBm64_holds : TabBm64 := fun {_sq _t} f hhn hhd => NY.tab_bm64 f hhn hhd
theorem tabBms64_holds : TabBms64 := fun {_sq _t} f hsq hhn hhd => NY.tab_bms64 f hsq hhn hhd
theorem axisLeG_holds : AxisLeG := fun {_Z _Z₀ _R} x y hx hy hZ hZ0 hR s => NY.axis_le_G x y hx hy hZ hZ0 hR s
theorem axisYNB_holds : AxisYNB := fun {_Z₀ _N0} hZ0 {_s _q} hs hN hq hq1 => NY.axisY_NB hZ0 hs hN hq hq1

/-- **N5's soundness, no open hypothesis** -/
theorem row_ok_of_checkN' (sq sq64 : List ℕ) (Yc : ℕ) (pp : List (ℕ × ℕ × ℕ)) (tab : List (List ℕ))
    (cls : List (List ℕ)) (hS : SharedN sq sq64 Yc pp tab cls)
    (tx ty : TabN) (t6 : Tab69) (r : RowNc)
    (hx : tabNOK (xP r.wn r.wd r.hn r.hd) sq tx = true) (hy : tabNOK (yP Yc) sq ty = true)
    (ht6 : tabOK sq t6 = true) (hlen : r.H.length = pp.length)
    (hc : checkNB sq sq64 pp Yc tx ty t6 r = true) (h4 : classesOKN cls r = true) :
    (decN pp r).side ∧ (decN pp r).chords ∧ (decN pp r).classes ∧ (decN pp r).budget ∧ (decN pp r).lines :=
  row_ok_of_checkN sq sq64 Yc pp tab cls hS tx ty t6 r hx hy ht6 hlen hc h4
    outNB_holds tabUp64_holds tabBm64_holds tabBms64_holds axisLeG_holds axisYNB_holds

end F12S.R8.NC
