import WeylTop
set_option pp.all false
#print axioms WeylTop.top_coefficient_inverse
#print axioms WeylTop.expE_closed
#print axioms WeylTop.expF_closed
#print axioms WeylTop.expo_table
#print axioms WeylTop.expo_props
#check @WeylTop.top_coefficient_inverse
#check @WeylTop.expE_closed
#check @WeylTop.expF_closed
#check @WeylTop.expo_table
#check @WeylTop.expo_props
#print WeylTop.distInt
#print WeylTop.expA
#print WeylTop.expE
#print WeylTop.expC
#print WeylTop.expF
-- parse checks with explicit parentheses
set_option pp.parens true in
#check @WeylTop.top_coefficient_inverse
set_option pp.parens true in
#check @WeylTop.expF_succ
set_option pp.parens true in
#check @WeylTop.expC_succ
-- `⌈/⌉` on ℕ is the ceiling of the quotient
example (x y : ℕ) (hy : 0 < y) : x ⌈/⌉ y = (x + y - 1) / y := Nat.ceilDiv_eq_add_pred_div x y
-- `distInt` at half-integers is 1/2 (both signs) and is the distance to the nearest integer
example : WeylTop.distInt (1/2) = 1/2 := by
  unfold WeylTop.distInt; norm_num [round_eq]
example : WeylTop.distInt (-1/2) = 1/2 := by
  unfold WeylTop.distInt; norm_num [round_eq]
example (x : ℝ) (z : ℤ) : WeylTop.distInt x ≤ |x - z| := WeylTop.distInt_le x z
-- `Nat.clog 2 d` is the least k with d ≤ 2^k
#eval (List.range 10).map (fun d => (d, Nat.clog 2 d))
#eval (List.range 8).map WeylTop.expo
