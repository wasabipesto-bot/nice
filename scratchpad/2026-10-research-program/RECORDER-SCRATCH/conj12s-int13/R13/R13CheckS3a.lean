import R13S3Root

/-! Check file of leg S3a (round 13). Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof
from named hypotheses, not a Lean proof of conjecture 12. -/

example {a y r : ℕ} (hy : Odd y) (hr : Odd r)
    (h : y ^ 3 % 2 ^ a = r ^ 3 % 2 ^ a) : y % 2 ^ a = r % 2 ^ a := F12S.R13.cube_root_unique hy hr h

#print axioms F12S.R13.cube_root_unique
