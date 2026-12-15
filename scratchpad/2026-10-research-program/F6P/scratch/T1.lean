import F6P.Probe
open Niceness
set_option maxRecDepth 2000
example : True := by
  have h1 : 29 ≤ 35 := by norm_num
  have h2 : ¬ 4 ∣ 35 := by norm_num
  have := F6X.conj6_constructive_29 35 h1 h2
  trivial
example : F6A.root 35 ∈ I (2 ^ 35) := by
  have := F6X.conj6_constructive_29 35 (by norm_num) (by norm_num)
  exact this.1
example : F6A.root 35 ∈ I (2 ^ 35) := (F6X.conj6_constructive_29 35 (by norm_num) (by norm_num)).1
