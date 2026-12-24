import R12N1bTab

/-! Check file of leg L13 (N1b `tab_complete`): the frozen statement, restated and closed by the leg's theorem. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {d q t : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 9) (hadm : Adm d q t)
    (h5 : (44 / 100 : ℚ) ≤ S5q d q t) : (q, t) ∈ Tab d :=
  tab_complete hd hadm h5

#print axioms tab_complete

end F12S.R12
