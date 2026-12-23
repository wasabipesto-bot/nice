import R9Layer

/-!
# Round 9 design sketch, part 3: the field `c12_62` from the ledger (`R9Final`)

SKETCH FILE (`F12S/DESIGN-ROUND9.md` Part 2, group E). Hand-over chain (design §2.4):
long unit digit → `Small4`: D4, contradiction; otherwise B4 (`rounds_ok`, `first`, `link`) hands `R`, a primitive
line `(L, n)` with its small vectors and `r ≤ capOf last (L, |n|)`, so `1 ≤ cap` and the direction is listed;
`final_dirs` hands `hLN`; C7 hands `u₀ < r`, coprime; `cover` hands `(L, |n|, r, u₀) ∈ cases`; `cases_ok` hands
`Case62` (layer I), i.e. `lhs62 < w·a²`; C6 hands `w·a² ≤ lhs62`: contradiction.
Empty instances: `rounds = []` (`nonempty`), `cases = []` with a positive cap (`cover`), `progs = []`
(`progs_all`) each make the ledger false; all caps zero makes B4's conclusion false (the ledger then certifies that
no unit digit is long).
-/

namespace F12S.R9

/-- E1 `c12_62_of_ledger` -/
theorem c12_62_of_ledger {rounds : List Round62} {cases : List (ℕ × ℕ × ℕ × ℕ)} {progs : List Prog62}
    (hL : Ledger62 rounds cases progs) : Field62 := by
  sorry

end F12S.R9
