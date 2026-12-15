import Local
open Lumen.Ternary
-- referee A: restate what no_pair gives and print its axioms
#check @no_pair
example (a c : ℤ) (he : a % 3 = c % 3) (hn : a % 9 ≠ c % 9)
    (ha : a^3 % 243 ∈ slopes) (hc : c^3 % 243 ∈ slopes)
    (h₇ : (3*c-2*a)*a^2 % 243 ∈ slopes) (h₁ : (3*a-2*c)*c^2 % 243 ∈ slopes) : False :=
  no_pair a c he hn ha hc h₇ h₁
example : slopes.length = 28 := by decide
#print axioms no_pair
#print axioms root_table
#print axioms test
