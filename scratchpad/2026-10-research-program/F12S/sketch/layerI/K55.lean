import C55sProbe
open LayerI.C55s
set_option profiler true
set_option profiler.threshold 100
/-- kernel evaluation of the c12_55s 'interior' row's upper cost against its margin (probe; no soundness). -/
theorem k55_interior : check55 7 1 7 50 100 9 100 43 100 5 100 2 100000 = true := by decide +kernel
#print axioms k55_interior
