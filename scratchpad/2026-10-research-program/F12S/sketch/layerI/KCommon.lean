import C62Check
open LayerI.C62
set_option profiler true
set_option profiler.threshold 100
theorem common_u : (uN == 1609142712705709862091058282212280819174837978828) = true := by decide +kernel
theorem common_D1 : (D1N == 5902544224984048657841109027944451336693257850169) = true := by decide +kernel
theorem common_K : (KN == 1059150093914274960315879277582728362917444411595) = true := by decide +kernel
