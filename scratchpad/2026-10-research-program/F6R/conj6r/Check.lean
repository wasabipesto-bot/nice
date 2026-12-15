import F6R.Main
open F6R
#check @conj6constructive_from36
#check @prog_runs
#check @main_run
#check @compile_sound
#print axioms conj6constructive_from36
#print axioms compile_sound
#print axioms F6A.conj6_constructive
#eval prog.length
example : prog.length = 273 := by decide +kernel
#check @F6R.ediv_pair
#check @F6R.segOK_loop
#print axioms F6R.prog_checks
#print axioms F6R.cost_sum
