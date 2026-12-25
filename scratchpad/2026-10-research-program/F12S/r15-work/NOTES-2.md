# Round 15, builder 2: notes

Package `conj12s`: a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12. Legs of builder 2: K5a scalars (first action), K3, K4, K5, V3, K5a.

Started 00:50 UTC (round start). Notes created 00:52:27 UTC (date -u). Hold file on eventeo:
`~/research/keep-up.f12s-r15-b2` (created 00:51:02 UTC, date -u on eventeo). No background process launched
so far (PID file: none).

## Plan of K5a (helper modules, to be inserted before `R15K5aSetup` in the final chain)

- `R15K5aScal` (import `R15Defs`): the six scalar facts per row with TD's constants (cube room c = .115 / .08,
  |δ(0)| < .983 / .5, drift .00031 / .003, cA + 2cB ≤ .9837, the arc N₀·.0163 − 8 > 4lR, the square room).
- `R15K5aLem` (imports `R12K5aLem`, `R15Defs`): `k5a_sq`, `k5a_delta0`, `k5a_room`, `k5a_match` generalised to the
  step `Y` (`x² = g·Y`, `Y = w·y²`) and to rational parameters.
