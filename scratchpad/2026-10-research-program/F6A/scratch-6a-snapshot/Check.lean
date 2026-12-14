import F6A
open F6A
-- the final statements, as they compile
#check @conj6_constructive
#check @conj6_family
#check @theoremT
-- the compositions proved in the scratch package depend on `sorryAx` only through the lemmas of the legs
#print axioms conj6_constructive
#print axioms dig_of_approx
#print axioms pow_b_mod_cube
-- his definitions, literally
example (b : ℕ) : Niceness.I b = (Finset.range (b ^ ((b - 2) / 5 + 1))).filter
    (fun n => (Nat.digits b (n ^ 2)).length + (Nat.digits b (n ^ 3)).length = b) := rfl
example (b n : ℕ) : Niceness.distinctLetters b n
    = (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).toFinset.card := rfl
