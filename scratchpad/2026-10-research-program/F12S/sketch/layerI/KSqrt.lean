import C62Check
open LayerI LayerI.C62
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 10
theorem p1 : (sumN 1 1 1 0 == 19529437422202830950362121495128855571381844312) = true := by decide +kernel
theorem p2 : (sumN 2 1 1 0 == 29703497438053219194916000792047414365129) = true := by decide +kernel
theorem p3 : (uN == 1609142712705709862091058282212280819174837978828) = true := by decide +kernel
theorem p4 : (D1N == 5902544224984048657841109027944451336693257850169) = true := by decide +kernel
